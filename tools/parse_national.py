#!/usr/bin/env python3
"""Nationwide parallel statutory parser for ALL Vigente laws of El Salvador.

Reads:  laws/national_manifest.json + laws/national/txt/<CODE>.txt
Writes: build/national/laws/<CODE>.json + build/national/parse_summary.json
"""

from __future__ import annotations

import json
import os
import re
import sys
import unicodedata
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "national_manifest.json"
TXT_DIR = ROOT / "laws" / "national" / "txt"
OUT_DIR = ROOT / "build" / "national" / "laws"

# Global law name matcher initialized in worker / main
LAW_NAME_LIST: list[tuple[str, str]] = []  # (norm_name, code), sorted longest-first
LAW_LOOKUP_RE: re.Pattern[str] | None = None
NORM_TO_CODE: dict[str, str] = {}

# Known repealed / external codes & instruments NOT in Vigente corpus
KNOWN_EXTERNAL_RE = re.compile(
    r"(?:c[oó]digo\s+(?:de\s+procedimientos\s+civiles|de\s+instrucci[oó]n\s+criminal)"
    r"|ley\s+(?:org[aá]nica\s+de\s+la\s+superintendencia\s+(?:del\s+sistema\s+financiero|de\s+valores|de\s+pensiones)"
    r"|de\s+procedimientos\s+mercantiles|de\s+bancos\s+y\s+financieras"
    r"|contra\s+el\s+lavado\s+de\s+dinero\s+y\s+de\s+activos"
    r"|de\s+casaci[oó]n|de\s+infracciones|de\s+impuesto\s+de\s+papel\s+sellado)"
    r"|su\s+ley\s+org[aá]nica|respectiva\s+ley\s+org[aá]nica|reglamento\s+(?:de\s+la\s+ley|general|interno|especial)"
    r"|decreto\s+(?:legislativo|ejecutivo)\s+n[°ºo\.]|ordenanza\s+municipal|convenio\s+|tratado\s+)",
    re.I,
)

# Article header regex (refined across ALL 1,066 El Salvador statutes):
# Handles `Art. 263.- A.-`, `Art. 348 -A.-`, `Art. 16- A.-`, `Art. 502-AA.-`, `Art. 60-A Las casas`
# while NEVER eating `Art. 108.- A PARTIR` (letter suffix only allowed when followed by `.`/`-` or bare uppercase word after `-A` without `.-` before it).
ART_HEADER_RE = re.compile(
    r"(?im)^[ \t]*(?:Art(?:\s*[íi]culo)?\.?)[ \t]*-?[ \t]*"
    r"(\d+(?:(?:[ \t]*-[ \t]*[A-Za-z]{1,2}(?![A-Za-z])|\.[ \t]*-[ \t]*[A-Za-z]{1,2}(?=[ \t]*[\.\-–—])|[ \t]+(?:bis|ter|quater)\b)[º°]?[ \t]*(?:[\.\-–—:][ \t]*[-–—]?|[ \t]+(?=[A-ZÁÉÍÓÚÑ]))|[º°]?[ \t]*[\.\-–—:][ \t]*[-–—]?))[ \t]*(.*)"
)

ART_REF_RE = re.compile(
    r"\b(?:art[íi]culos?|Arts?\.?)\s+"
    r"((?:\d{1,3},\d{3}|\d{1,4})(?:\s*-\s*[A-Za-z]{1,2}(?![A-Za-z])|\s+bis|\s+ter)?"
    r"(?:\s*,\s*(?:\d{1,3},\d{3}|\d{1,4})(?:\s*-\s*[A-Za-z]{1,2}(?![A-Za-z])|\s+bis|\s+ter)?)*"
    r"(?:\s+y\s+(?:\d{1,3},\d{3}|\d{1,4})(?:\s*-\s*[A-Za-z]{1,2}(?![A-Za-z])|\s+bis|\s+ter)?)?)",
    re.I,
)

PRE_SUB_RE = re.compile(r"(?:literal(?:es)?\s+([a-zñ])\)|numeral\s+(\d{1,2})\))\s+del\s+$", re.I)
POST_SUB_RE = re.compile(r"^\s*,?\s*(?:literal\s+([a-zñ])\)|numeral\s+(\d{1,2})\))", re.I)


def norm_title(s: str) -> str:
    s = "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")
    s = s.lower()
    s = re.sub(r"[^a-z0-9\s]", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    return s


def build_law_name_index(manifest: list[dict]) -> tuple[dict[str, str], list[str]]:
    """Build normalized-title -> code map from ALL 1,066 Vigente statutes."""
    mapping: dict[str, str] = {}

    # Always register Constitution aliases
    mapping["constitucion de la republica de el salvador"] = "CN"
    mapping["constitucion de la republica"] = "CN"
    mapping["constitucion politica"] = "CN"
    mapping["constitucion"] = "CN"

    for entry in manifest:
        code = entry["code"]
        t = norm_title(entry["title"])
        if not t:
            continue
        # Only register actual Codes and Laws (skip transient decrees like "decreto que establece...")
        if not (t.startswith("codigo ") or t.startswith("ley ")):
            continue
        # Skip amendments titled "reformas a..."
        if t.startswith("reforma"):
            continue
        # Keep shortest/canonical statute if duplicate normalized title
        if t not in mapping:
            mapping[t] = code
        # Also register variant without trailing "de la republica de el salvador" / "de el salvador"
        for suffix in [
            " de la republica de el salvador",
            " de el salvador",
            " en el salvador",
        ]:
            if t.endswith(suffix) and len(t) - len(suffix) >= 12:
                short_t = t[: -len(suffix)].strip()
                if short_t not in mapping:
                    mapping[short_t] = code

    # Sort longest-first so e.g. "codigo procesal penal" beats "codigo penal"
    keys = sorted(mapping.keys(), key=len, reverse=True)
    return mapping, keys


def init_worker(mapping: dict[str, str], keys: list[str]) -> None:
    global NORM_TO_CODE, LAW_LOOKUP_RE
    NORM_TO_CODE = mapping
    # Build single compiled regex matching any known national statute name
    # Filter to keys >= 10 chars (plus "constitucion") to avoid short false matches
    filtered = [k for k in keys if len(k) >= 10 or k == "constitucion"]
    pattern = r"\b(?:" + "|".join(re.escape(k) for k in filtered) + r")\b"
    LAW_LOOKUP_RE = re.compile(pattern)


def normalize_art_num(raw_num: str) -> str:
    s = raw_num.strip().replace(",", "")
    s = re.sub(r"[\.\-–—:º°\s]+$", "", s)
    s = re.sub(r"\.?\s*-\s*", "-", s)
    s = re.sub(r"\s+", "-", s)
    m = re.match(r"^0*(\d+)(.*)$", s)
    if m:
        s = m.group(1) + m.group(2).upper()
    return s


def clean_pdf_text(raw: str) -> str:
    # 1. Strip CENDOC editorial `INICIO DE NOTA ... FIN DE NOTA` blocks (which quote entire
    # separate transitional decrees with their own Art. 1..N and DADO EN EL SALON AZUL!)
    raw = re.sub(r"INICIO\s+DE\s+NOTA\b.*?FIN\s+DE\s+NOTA\.?", "\n", raw, flags=re.I | re.S)

    # 2. Cut at official legislative closing block near the end (past 70% of remaining text)
    best_cut: int | None = None
    for marker, min_frac in [
        (r"(?m)^\s*DADO\s+EN\s+EL\s+SAL[ÓO]N\s+(?:AZUL|DE\s+SESIONES)", 0.70),
        (r"(?m)^\s*DADO\s+EN\s+CASA\s+PRESIDENCIAL", 0.70),
        (r"(?m)^\s*FIN\s+DE\s+LEY", 0.70),
        (r"(?m)^\s*REFORMAS\s*:", 0.80),
    ]:
        m = re.search(marker, raw, re.I)
        if m and m.start() > len(raw) * min_frac:
            if best_cut is None or m.start() < best_cut:
                best_cut = m.start()
    if best_cut is not None:
        raw = raw[:best_cut]

    lines = raw.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    cleaned: list[str] = []
    for line in lines:
        s = line.replace("\f", "").strip()
        if not s:
            cleaned.append("")
            continue
        if re.match(r"^ASAMBLEA\s+LEGISLATIVA\s*[-–—]\s*REP[ÚU]BLICA\s+DE\s+EL\s+SALVADOR$", s, re.I):
            continue
        if re.match(r"^[ÍI]NDICE\s+LEGISLATIVO$", s, re.I):
            continue
        if re.match(r"^CENTRO\s+DE\s+DOCUMENTACI[ÓO]N\s+JUDICIAL", s, re.I):
            continue
        if re.match(r"^CORTE\s+SUPREMA\s+DE\s+JUSTICIA", s, re.I):
            continue
        if re.match(r"^_{10,}$", s) or re.match(r"^-{10,}$", s):
            continue
        if re.match(r"^\d{1,4}$", s):
            continue
        if re.match(r"^P[áa]gina\s+\d+(\s+de\s+\d+)?$", s, re.I):
            continue
        if re.match(r"^DIARIO\s+OFICIAL\b.*TOMO\b", s, re.I):
            continue
        cleaned.append(line.replace("\f", ""))

    text = "\n".join(cleaned)
    return re.sub(r"\n{3,}", "\n\n", text)


def parse_subdivisions(body: str) -> list[dict]:
    subs: list[dict] = []
    # Match a)..z) AND handle sans-serif typist substitution `I)` for `l)` after `k)`
    lit_re = re.compile(
        r"(?m)^[ \t]*([a-zñI])[\)\.](?:[ \t]+([^\n]+)|[ \t]*\n+(?:[ \t]*(?![a-zñI][\)\.](?:[ \t]|$))([^\n]+))?)"
    )
    num_re = re.compile(
        r"(?m)^[ \t]*(\d{1,2})[\)\.-](?:[ \t]+([^\n]+)|[ \t]*\n+(?:[ \t]*(?!\d{1,2}[\)\.-](?:[ \t]|$))([^\n]+))?)"
    )

    candidates: list[tuple[int, str, str, str]] = []
    seen_k = False
    for m in lit_re.finditer(body):
        raw_lbl = m.group(1)
        preview = (m.group(2) or m.group(3) or "").strip()
        is_dot = m.group(0).strip().startswith(raw_lbl + ".")
        if raw_lbl == "I":
            # Only treat uppercase `I)` as lowercase `l)` when `k)` was already seen in this article!
            if not seen_k or is_dot:
                continue
            lbl = "l"
        else:
            lbl = raw_lbl.lower()
            if lbl == "k":
                seen_k = True
        if is_dot and preview and not re.match(r"^(?:[A-ZÁÉÍÓÚÑ¿¡]|[a-zñ]\)\s+[A-ZÁÉÍÓÚÑ])", preview):
            continue
        candidates.append((m.start(), "lit", lbl, preview))
    for m in num_re.finditer(body):
        preview = (m.group(2) or m.group(3) or "").strip()
        if re.match(r"^D\.L\.", preview, re.I):
            continue
        candidates.append((m.start(), "num", m.group(1), preview))

    candidates.sort(key=lambda x: x[0])
    kind_counts: dict[str, int] = {}
    for _, k, _, _ in candidates:
        kind_counts[k] = kind_counts.get(k, 0) + 1

    for _, kind, label, preview in candidates:
        if kind_counts[kind] < 2 and label not in ("a", "1"):
            continue
        status = "inForce"
        if re.match(r"^(?:LITERAL\s+|NUMERAL\s+)?DEROGAD[OA]\b", preview, re.I):
            status = "derogated"
        subs.append(
            {
                "path": f"{kind}:{label}",
                "kind": kind,
                "label": label,
                "status": status,
            }
        )
    return subs


def detect_article_status(body: str) -> tuple[str, str]:
    stripped = re.sub(r"\(\d+\)", "", body).strip()
    if re.match(r"^(?:ART[ÍI]CULO\s+)?DEROGAD[OA]\b", stripped, re.I):
        return "derogated", "Explicitly marked DEROGADO in official text"
    if (
        len(stripped) < 100
        and re.search(r"\bDEROGAD[OA]\b", stripped, re.I)
        and not re.search(r"\b(?:INCISO|LITERAL|NUMERAL|PARRAFO|P[ÁA]RRAFO)\b", stripped, re.I)
    ):
        return "derogated", "Explicitly marked DEROGADO in official text"
    if re.search(r"\bTRANSITORI[OA]\b", stripped[:120], re.I):
        return "transitorio", ""
    return "inForce", ""


def is_amending_or_repealing_article(body: str) -> bool:
    head = body[:280].strip()
    return bool(
        re.search(
            r"(?:^(?:Der[oó]g(?:ase|anse|uese|uense)|Sustit[uú]y(?:ese|anse)|Ref[oó]rm(?:ase|anse)|Adici[oó]n(?:ase|anse)|Interc[aá]l(?:ase|anse)|Modif[ií]c(?:ase|anse)|Supr[ií]m(?:ase|anse))\b"
            r"|\b(?:quedan?\s+derogad[oa]s?|se\s+derogan?\s+(?:expresamente\s+)?(?:el|los|las)|der[oó]g(?:ase|anse|uese|uense)\s+(?:el|los|las))\b)",
            head,
            re.I,
        )
    )


def find_target_law(context_before: str, context_after: str, self_code: str) -> str | None:
    window = context_after[:180]
    m_stop = re.search(r"(?:\.\s+[A-ZÁÉÍÓÚÑ]|;)", window)
    clause = window[: m_stop.start()] if m_stop else window

    # Old code abbreviations right after article number:
    # `Art. 1582 C.` -> Código Civil (SV_558804); `Pr.`, `Pn.`, `I.` (1882 Código de Instrucción Criminal) -> EXTERNAL
    if re.match(r"^\s*C\.(?:\b|[^a-zA-Z])", clause):
        return NORM_TO_CODE.get("codigo civil", "EXTERNAL")
    if re.match(r"^\s*(?:Pr\.|Pn\.|I\.|Pr\.?\s*Pn\.|Pr\.?\s*C\.|C\.?\s*C\.|Com\.|Tr\.)(?:\b|[^a-zA-Z])", clause):
        return "EXTERNAL"
    # Back-references to another decree/law just mentioned: `del referido Decreto`, `del decreto n.° 927`, `antes mencionado`
    if re.match(
        r"^\s*(?:,?\s*(?:inciso|literal|numeral)[^,\.;]{0,30})?\s*(?:del\s+(?:referido|citado|mencionado)?\s*decreto|antes\s+mencionad[oa]|del\s+mismo\s+decreto|de\s+dicho\s+decreto)",
        clause,
        re.I,
    ):
        return "EXTERNAL"

    m_self = re.search(r"\b(?:de\s+)?(?:esta|la\s+presente|este|el\s+presente)\s+(?:ley|c[oó]digo|decreto)\b", clause[:90], re.I)
    m_ext = KNOWN_EXTERNAL_RE.search(clause[:140])

    norm_clause = norm_title(clause[:150])
    m_nat = LAW_LOOKUP_RE.search(norm_clause) if LAW_LOOKUP_RE else None

    candidates: list[tuple[int, str]] = []
    if m_self:
        candidates.append((m_self.start(), self_code))
    if m_nat:
        candidates.append((m_nat.start(), NORM_TO_CODE[m_nat.group(0)]))
    if m_ext:
        candidates.append((m_ext.start(), "EXTERNAL"))

    if candidates:
        candidates.sort(key=lambda x: x[0])
        return candidates[0][1]

    if re.search(r"\b(?:de\s+la\s+ley|del\s+c[oó]digo|del\s+reglamento|de\s+dicha\s+ley|de\s+dicho\s+c[oó]digo|de\s+esa\s+ley|de\s+ese\s+c[oó]digo)\b", clause[:120], re.I):
        return "EXTERNAL"

    # Also check immediately BEFORE the citation within the same sentence
    # (e.g. "como prescribe el Código Civil en los artículos 50 y 51")
    before_clause = re.split(r"(?:\.\s+|;)", context_before[-130:])[-1]
    if KNOWN_EXTERNAL_RE.search(before_clause):
        return "EXTERNAL"
    if LAW_LOOKUP_RE:
        norm_before = norm_title(before_clause)
        mb = LAW_LOOKUP_RE.search(norm_before)
        if mb:
            return NORM_TO_CODE[mb.group(0)]
    if re.search(r"\b(?:decreto\s+(?:legislativo|ejecutivo)\s+n[°ºo\.]|d\.?\s*l\.?\s*n[°ºo\.])\b", before_clause, re.I):
        return "EXTERNAL"

    return self_code


def extract_refs(law_code: str, art_num: str, body: str) -> list[dict]:
    if is_amending_or_repealing_article(body):
        return []
    refs: list[dict] = []
    seen: set[tuple[str, str, str]] = set()

    # Strip editorial DEROGADOS range notes like:
    # "ARTICULO 236 AL ARTICULO 254: DEROGADOS." / "Del Art. 27 al Art. 39.- DEROGADO." / "Art. 94 al Art. 96.- DEROGADOS."
    body_unquoted = re.sub(
        r"(?:DEL\s+)?ART(?:[ÍI]CULO)?\.?\s*\d+\.?\s+AL\s+ART(?:[ÍI]CULO)?\.?\s*\d+\s*[\.\-–—:]+\s*DEROGAD[OA]S?[^\n]*",
        " ",
        body,
        flags=re.I,
    )
    body_unquoted = re.sub(r'["“«][^"”»]{20,}["”»]', " ", body_unquoted)

    for m in ART_REF_RE.finditer(body_unquoted):
        raw_span = m.group(1)
        start, end = m.start(), m.end()
        before = body_unquoted[max(0, start - 135) : start]
        after = body_unquoted[end : min(len(body_unquoted), end + 200)]

        if re.search(
            r"\b(?:decreto\s+legislativo|diario\s+oficial|der[oó]g(?:ase|anse|uese)|sustit[uú]y(?:ese|anse)|ref[oó]rm(?:ase|anse)|adici[oó]n(?:ase|anse))\b",
            before[-70:],
            re.I,
        ):
            continue
        if re.search(r"^\s*de\s+(?:ese|dicho|aquel|su|la\s+referida|las\s+leyes|los\s+c[oó]digos|esa\s+ley)", after, re.I):
            continue

        target_law = find_target_law(before, after, law_code)
        if target_law is None or target_law == "EXTERNAL":
            continue

        sub_path = ""
        nums = [
            normalize_art_num(x)
            for x in re.findall(r"(?:\d{1,3},\d{3}|\d{1,4})(?:\s*-\s*[A-Za-z]{1,2}(?![A-Za-z])|\s+bis|\s+ter)?", raw_span, re.I)
        ]
        if len(nums) == 1:
            pm = PRE_SUB_RE.search(before)
            am = POST_SUB_RE.search(after)
            if pm:
                sub_path = f"lit:{pm.group(1).lower()}" if pm.group(1) else f"num:{pm.group(2)}"
            elif am:
                sub_path = f"lit:{am.group(1).lower()}" if am.group(1) else f"num:{am.group(2)}"

        snippet = re.sub(r"\s+", " ", body_unquoted[max(0, start - 35) : min(len(body_unquoted), end + 65)]).strip()

        for target_num in nums:
            if target_num.isdigit() and int(target_num) > 2500:
                continue
            key = (target_law, target_num, sub_path)
            if key in seen:
                continue
            seen.add(key)
            refs.append(
                {
                    "dst_law": target_law,
                    "dst_num": target_num,
                    "dst_sub": sub_path,
                    "quote": snippet[:160],
                }
            )
    return refs


def parse_one(entry: dict) -> dict:
    code = entry["code"]
    txt_path = TXT_DIR / f"{code}.txt"
    if not txt_path.exists():
        return {"code": code, "status": "missing_txt", "articles": []}

    raw_text = txt_path.read_text(encoding="utf-8", errors="replace")
    if len(raw_text.strip()) < 200:
        return {"code": code, "status": "scan_or_empty", "articles": []}

    cleaned = clean_pdf_text(raw_text)
    start_pos = 0
    m_decreta = re.search(r"\bDECRETA\b", cleaned)
    if m_decreta and m_decreta.start() < len(cleaned) * 0.40:
        start_pos = m_decreta.end()
    body_text = cleaned[start_pos:]

    amending_quote_spans: list[tuple[int, int]] = []
    for qm in re.finditer(
        r'(?:por\s+el\s+siguiente|siguiente\s+art[íi]culo|siguientes\s+art[íi]culos|siguiente\s+inciso|de\s+la\s+manera\s+siguiente)\s*:\s*\n*\s*["“«][^"”»]{10,8000}["”»]',
        body_text,
        re.I,
    ):
        amending_quote_spans.append((qm.start(), qm.end()))
    for qm in re.finditer(r'(?m)^[ \t]*["“«]Art\.[^"”»]{10,4000}["”»]', body_text, re.I):
        amending_quote_spans.append((qm.start(), qm.end()))

    def in_quote(pos: int) -> bool:
        return any(s <= pos < e for s, e in amending_quote_spans)

    def is_wrapped_inline_citation(pos: int) -> bool:
        prev = body_text[max(0, pos - 40) : pos].rstrip()
        return bool(re.search(r"\b(?:en\s+el|del|al|el|los|las|seg[uú]n\s+el|conforme\s+al|por\s+el|de\s+los)$", prev, re.I))

    matches = [
        m
        for m in ART_HEADER_RE.finditer(body_text)
        if not in_quote(m.start()) and not is_wrapped_inline_citation(m.start())
    ]

    # If a major Code starts with a brief promulgation decree (Art. 1..K, K <= 6) and then
    # resets to Art. 1, Art. 2 for the main Code body (> 15 articles after reset), drop the promulgation preamble.
    if len(matches) > 20:
        for idx_m in range(1, min(8, len(matches) - 2)):
            if (
                normalize_art_num(matches[idx_m].group(1)) == "1"
                and normalize_art_num(matches[idx_m + 1].group(1)) == "2"
            ):
                matches = matches[idx_m:]
                break

    # ONLY truncate a concatenated duplicate copy of the SAME statute (like ANDA) when
    # Art. 1, Art. 2, Art. 3 restart after >= 12 articles AND Art. 1's opening text matches!
    if len(matches) >= 16:
        art1_prefix = matches[0].group(2).strip()[:35].lower()
        for idx_m in range(12, len(matches) - 2):
            if (
                normalize_art_num(matches[idx_m].group(1)) == "1"
                and normalize_art_num(matches[idx_m + 1].group(1)) == "2"
                and normalize_art_num(matches[idx_m + 2].group(1)) == "3"
            ):
                cur_prefix = matches[idx_m].group(2).strip()[:35].lower()
                # Either duplicated PDF body OR appended transitional decree past 75% of articles
                if (art1_prefix and cur_prefix == art1_prefix) or (idx_m > len(matches) * 0.75):
                    matches = matches[:idx_m]
                    break

    articles: list[dict] = []
    for i, m in enumerate(matches):
        num = normalize_art_num(m.group(1))
        first_line = m.group(2).strip()
        seg_start = m.end()
        seg_end = matches[i + 1].start() if i + 1 < len(matches) else len(body_text)
        rest = body_text[seg_start:seg_end].strip()
        full_body = (first_line + "\n" + rest).strip() if rest else first_line

        status, status_reason = detect_article_status(full_body)
        subs = parse_subdivisions(full_body) if status != "derogated" else []
        refs = extract_refs(code, num, full_body) if status != "derogated" else []

        articles.append(
            {
                "law": code,
                "num": num,
                "id": f"{code}/{num}",
                "status": status,
                "status_reason": status_reason,
                "subs": subs,
                "refs": refs,
                "text": full_body,
            }
        )

    out_obj = {
        "code": code,
        "id": entry["id"],
        "doc_id": entry["doc_id"],
        "title": entry["title"],
        "materia": entry["materia"],
        "materias": entry["materias"],
        "domain_slug": entry["domain_slug"],
        "fecha_do": entry.get("fecha_do", ""),
        "decreto": entry.get("decreto", ""),
        "pdf_url": entry["pdf_url"],
        "article_count": len(articles),
        "articles": articles,
    }
    (OUT_DIR / f"{code}.json").write_text(
        json.dumps(out_obj, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    return {
        "code": code,
        "title": entry["title"],
        "domain_slug": entry["domain_slug"],
        "materia": entry["materia"],
        "status": "ok" if articles else "no_articles",
        "articles": len(articles),
        "derogated": sum(1 for a in articles if a["status"] == "derogated"),
        "subdivisions": sum(len(a["subs"]) for a in articles),
        "refs": sum(len(a["refs"]) for a in articles),
    }


def main() -> int:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    mapping, keys = build_law_name_index(manifest)
    print(f"Built nationwide law-name resolver with {len(mapping)} canonical titles/aliases.")
    print(f"Parsing {len(manifest)} statutes in parallel...")

    workers = min(12, os.cpu_count() or 4)
    summary = []
    with ProcessPoolExecutor(max_workers=workers, initializer=init_worker, initargs=(mapping, keys)) as pool:
        futs = {pool.submit(parse_one, entry): entry for entry in manifest}
        for idx, fut in enumerate(as_completed(futs), 1):
            summary.append(fut.result())
            if idx % 200 == 0 or idx == len(manifest):
                print(f"  Parsed {idx}/{len(manifest)} statutes...")

    summary.sort(key=lambda r: (r.get("domain_slug", ""), r["code"]))
    (ROOT / "build" / "national" / "parse_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    with_arts = [s for s in summary if s.get("articles", 0) > 0]
    scans = [s for s in summary if s["status"] == "scan_or_empty"]
    no_arts = [s for s in summary if s["status"] == "no_articles"]
    tot_arts = sum(s.get("articles", 0) for s in summary)
    tot_derog = sum(s.get("derogated", 0) for s in summary)
    tot_subs = sum(s.get("subdivisions", 0) for s in summary)
    tot_refs = sum(s.get("refs", 0) for s in summary)

    print(
        f"\nNATIONWIDE PARSE COMPLETE:\n"
        f"  Statutes with parsed articles : {len(with_arts)} / {len(manifest)}\n"
        f"  Scanned / non-text PDFs       : {len(scans)}\n"
        f"  Text decrees with 0 articles  : {len(no_arts)}\n"
        f"  Total articles                : {tot_arts:,d} ({tot_derog:,d} derogated)\n"
        f"  Total subdivisions            : {tot_subs:,d}\n"
        f"  Total cross-references        : {tot_refs:,d}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
