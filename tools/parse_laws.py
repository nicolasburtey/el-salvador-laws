#!/usr/bin/env python3
"""Parse extracted El Salvador banking & financial law texts into structured JSON.

Produces build/laws/<id>.json for each consolidated statute in laws/manifest.json,
including:
  - Cleaned verbatim article texts
  - Article statuses (inForce, derogated, transitorio)
  - Subdivisions (literales a), b), ..., numerales 1), 2), ..., romanos I., II., ...)
  - Intra-law and inter-law cross-references with verbatim quote snippets
  - Explicit statutory repeal metadata (e.g. LESFGD Art. 120 repealing LB Titles IV & VI)
"""

from __future__ import annotations

import json
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "manifest.json"
TXT_DIR = ROOT / "laws" / "txt"
OUT_DIR = ROOT / "build" / "laws"

# Categories that are standalone consolidated codes (exclude standalone amending decrees)
AMENDING_IDS = {
    "ley_bancos_asamblea",
    "reforma_activos_digitales_781",
    "reforma_ley_bitcoin_199",
}

# Known cross-statute statutory repeals enacted by later laws in our corpus
# LESFGD Art. 120 (D.L. 2024/2025): "Deróganse los Títulos Cuarto y Sexto de la Ley de Bancos...
# asimismo, se deroga el artículo 49-A de la Ley Orgánica del Banco Central de Reserva."
def cross_statute_repeal_reason(law_code: str, num: str) -> str | None:
    if law_code == "LB":
        m = re.match(r"^(\d+)", num)
        if m:
            base = int(m.group(1))
            if 75 <= base <= 112:
                return "LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos)"
            if 153 <= base <= 183:
                return "LESFGD Art. 120 (deroga Título Sexto de la Ley de Bancos)"
    if law_code == "LOBCR" and num == "49-A":
        return "LESFGD Art. 120 (deroga Art. 49-A de la Ley Orgánica del BCR)"
    return None

# Map canonical law names (normalized, accent-stripped, lowercase) -> law code in our corpus
LAW_NAME_PATTERNS: list[tuple[re.Pattern[str], str]] = [
    (re.compile(r"ley\s+de\s+bancos\s+de\s+inversi[oó]n", re.I), "LBI"),
    (re.compile(r"ley\s+de\s+bancos\s+cooperativos(?:\s+y\s+sociedades\s+de\s+ahorro\s+y\s+cr[eé]dito)?", re.I), "LBCSAC"),
    (re.compile(r"ley\s+de\s+supervisi[oó]n\s+y\s+regulaci[oó]n\s+del\s+sistema\s+financiero", re.I), "LSRSF"),
    (re.compile(r"ley\s+org[aá]nica\s+del\s+banco\s+central\s+de\s+reserva(?:\s+de\s+el\s+salvador)?", re.I), "LOBCR"),
    (re.compile(r"ley\s+para\s+la\s+estabilidad\s+del\s+sistema\s+financiero\s+y\s+garant[ií]a\s+de\s+dep[oó]sitos", re.I), "LESFGD"),
    (re.compile(r"ley\s+para\s+facilitar\s+la\s+inclusi[oó]n\s+financiera", re.I), "LFIF"),
    (re.compile(r"ley\s+de\s+integraci[oó]n\s+monetaria", re.I), "LIM"),
    (re.compile(r"ley\s+contra\s+la\s+usura", re.I), "LCU"),
    (re.compile(r"ley\s+del\s+sistema\s+de\s+tarjetas\s+de\s+cr[eé]dito", re.I), "LSTC"),
    (re.compile(r"ley\s+de\s+regulaci[oó]n\s+de\s+los\s+servicios\s+de\s+informaci[oó]n\s+sobre\s+el\s+historial\s+de\s+cr[eé]dito", re.I), "LRSIHC"),
    (re.compile(r"ley\s+del?\s+mercado\s+de\s+valores", re.I), "LMV"),
    (re.compile(r"ley\s+de\s+anotaciones\s+electr[oó]nicas\s+de\s+valores\s+en\s+cuenta", re.I), "LAEVC"),
    (re.compile(r"ley\s+de\s+titularizaci[oó]n\s+de\s+activos", re.I), "LTA"),
    (re.compile(r"ley\s+de\s+fondos\s+de\s+inversi[oó]n", re.I), "LFI"),
    (re.compile(r"ley\s+de\s+arrendamiento\s+financiero", re.I), "LAF"),
    (re.compile(r"ley\s+de\s+casas\s+de\s+cambio(?:\s+de\s+moneda\s+extranjera)?", re.I), "LCCME"),
    (re.compile(r"ley\s+del\s+sistema\s+de\s+garant[ií]as\s+rec[ií]procas", re.I), "LSGR"),
    (re.compile(r"ley\s+de\s+saneamiento\s+y\s+fortalecimiento\s+de\s+(?:los\s+)?bancos", re.I), "LSFB"),
    (re.compile(r"ley\s+de\s+privatizaci[oó]n\s+de\s+(?:los\s+)?bancos", re.I), "LPB"),
    (re.compile(r"ley\s+de\s+instituciones\s+de\s+cr[eé]dito\s+y\s+organizaciones\s+auxiliares", re.I), "LICOA"),
    (re.compile(r"ley\s+de\s+sociedades\s+de\s+seguros", re.I), "LSS"),
    (re.compile(r"ley\s+de\s+emisi[oó]n\s+de\s+activos\s+digitales", re.I), "LEAD"),
    (re.compile(r"ley\s+de\s+bancos(?!\s+de\s+inversi[oó]n|\s+cooperativos|\s+y\s+financieras)", re.I), "LB"),
    (re.compile(r"constituci[oó]n(?:\s+de\s+la\s+rep[uú]blica)?", re.I), "CN"),
]

# External statutes NOT in our corpus (must NOT be misattributed as self-law refs!)
EXTERNAL_LAW_RE = re.compile(
    r"(?:c[oó]digo\s+(?:de\s+comercio|civil|penal|procesal|tributario|de\s+trabajo|de\s+familia|de\s+salud)"
    r"|ley\s+(?:de\s+procedimientos|del\s+notariado|org[aá]nica\s+de\s+la\s+superintendencia|contra\s+el\s+lavado"
    r"|de\s+impuesto|de\s+protecci[oó]n\s+al\s+consumidor|del\s+sistema\s+de\s+ahorro\s+para\s+pensiones"
    r"|integral\s+del\s+sistema\s+de\s+pensiones|de\s+intermediarios\s+financieros\s+no\s+bancarios"
    r"|de\s+bancos\s+y\s+financieras|general\s+de\s+asociaciones\s+cooperativas"
    r"|de\s+la\s+jurisdicci[oó]n\s+contencioso|de\s+acceso\s+a\s+la\s+informaci[oó]n"
    r"|de\s+extinci[oó]n\s+de\s+dominio|de\s+firma\s+electr[oó]nica|de\s+garant[ií]as\s+mobiliarias"
    r"|de\s+lavado\s+de\s+dinero|de\s+reestructuraci[oó]n|de\s+creaci[oó]n|del\s+registro"
    r"|de\s+comercio|de\s+contrataci[oó]n|del\s+banco\s+de\s+desarrollo|del\s+sistema\s+financiero\s+para\s+fomento"
    r"|de\s+medios\s+de\s+pago|de\s+sociedades\s+de\s+garant[ií]a|org[aá]nica\s+judicial|de\s+etica|de\s+[eé]tica"
    r"|especial\s+contra\s+actos\s+de\s+terrorismo|general\s+tributaria|del\s+impuesto"
    r"|de\s+las\s+cajas\s+de\s+cr[eé]dito|de\s+bolsas\s+de\s+productos"
    r"|ley\s+reguladora|ley\s+transitoria|ley\s+general\s+de\s+presupuesto|ley\s+de\s+administraci[oó]n\s+financiera)"
    r"|su\s+ley\s+org[aá]nica|respectiva\s+ley\s+org[aá]nica|reglamento\s+de\s+la\s+ley|decreto\s+legislativo\s+n[°ºo\.])",
    re.I,
)


def strip_accents(s: str) -> str:
    return "".join(
        c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn"
    )


def clean_pdf_text(raw: str) -> str:
    """Remove Assembleia/SSF running headers, footers, page numbers, and form feeds."""
    # Truncate at official legislative signature block / reform footnotes
    for marker in [
        r"(?m)^\s*DADO\s+EN\s+EL\s+SAL[ÓO]N\s+(?:AZUL|DE\s+SESIONES)",
        r"(?m)^\s*REFORMAS\s*:",
        r"(?m)^\s*FIN\s+DE\s+LEY",
    ]:
        m = re.search(marker, raw, re.I)
        if m and m.start() > len(raw) * 0.45:
            raw = raw[: m.start()]
            break

    lines = raw.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    cleaned: list[str] = []
    for line in lines:
        s = line.replace("\f", "").strip()
        if not s:
            cleaned.append("")
            continue
        # Running headers / footers from Asamblea Legislativa & SSF
        if re.match(r"^ASAMBLEA\s+LEGISLATIVA\s*[-–—]\s*REP[ÚU]BLICA\s+DE\s+EL\s+SALVADOR$", s, re.I):
            continue
        if re.match(r"^[ÍI]NDICE\s+LEGISLATIVO$", s, re.I):
            continue
        if re.match(r"^_{10,}$", s):
            continue
        if re.match(r"^-{10,}$", s):
            continue
        if re.match(r"^\d{1,3}$", s):
            # Isolated page number
            continue
        if re.match(r"^P[áa]gina\s+\d+(\s+de\s+\d+)?$", s, re.I):
            continue
        if re.match(r"^DIARIO\s+OFICIAL\b.*TOMO\b", s, re.I):
            continue
        cleaned.append(line.replace("\f", ""))

    text = "\n".join(cleaned)
    text = re.sub(r"\n{3,}", "\n\n", text)
    return text


def normalize_art_num(raw_num: str) -> str:
    s = raw_num.strip()
    s = re.sub(r"[\.\-–—:º°\s]+$", "", s)
    s = re.sub(r"\.?\s*-\s*", "-", s)
    s = re.sub(r"\s+", "-", s)
    # Remove leading zeros like 01 -> 1
    m = re.match(r"^0*(\d+)(.*)$", s)
    if m:
        s = m.group(1) + m.group(2).upper()
    return s


# Matches start of an article at line beginning (never inside opening quotes like `"Art. 51.-`):
# Art. 1.- / Art.2.- / Art.- 100.- / ART. 28.- / Artículo 1.- / Art ículo 36.- / Art. 64-A.- / Art. 24.-B.- / Art. 60-A Las casas...
# Plain integer articles MUST be followed by `.` / `-` / `–` / `—` / `:` so wrapped inline citations
# like "Art. 23\n..." or "Art. 1334 del Código" are NEVER misparsed as article headers.
ART_HEADER_RE = re.compile(
    r"(?im)^[ \t]*(?:Art(?:\s*[íi]culo)?\.?)[ \t]*-?[ \t]*"
    r"(\d+(?:(?:-[A-Za-z](?![A-Za-z])|\.-?[A-Za-z](?=[ \t]*[\.\-–—])|[ \t]+(?:bis|ter|quater)\b)[º°]?[ \t]*(?:[\.\-–—:][ \t]*[-–—]?|[ \t]+(?=[A-ZÁÉÍÓÚÑ]))|[º°]?[ \t]*[\.\-–—:][ \t]*[-–—]?))[ \t]*(.*)"
)


def parse_subdivisions(body: str) -> list[dict]:
    """Extract top-level subdivisions (literales a), b), a., ..., numerales 1), 2), ..., romanos I., II.)."""
    subs: list[dict] = []
    # Asamblea/SSF PDFs often place `a)` on its own line followed by blank line + body text.
    # Use negative lookahead so stacked markers `c)\n\nd)` don't consume `d)` as `c)`'s preview.
    lit_re = re.compile(
        r"(?m)^[ \t]*([a-zñ])[\)\.](?:[ \t]+([^\n]+)|[ \t]*\n+(?:[ \t]*(?![a-zñ][\)\.](?:[ \t]|$))([^\n]+))?)"
    )
    num_re = re.compile(
        r"(?m)^[ \t]*(\d{1,2})[\)\.-](?:[ \t]+([^\n]+)|[ \t]*\n+(?:[ \t]*(?!\d{1,2}[\)\.-](?:[ \t]|$))([^\n]+))?)"
    )
    rom_re = re.compile(
        r"(?m)^[ \t]*(X{0,2}(?:IX|IV|V?I{1,3})|V|X)[\.\)](?:[ \t]+([^\n]+)|[ \t]*\n+(?:[ \t]*([^\n]+))?)"
    )

    candidates: list[tuple[int, str, str, str]] = []
    for m in lit_re.finditer(body):
        preview = (m.group(2) or m.group(3) or "").strip()
        # For `a.` style markers (dot instead of paren), accept if standalone label line,
        # starts with capital, or doubled typo like `b. b) Que...` (LPB Art. 3)
        is_dot = m.group(0).strip().startswith(m.group(1) + ".")
        if is_dot and preview and not re.match(r"^(?:[A-ZÁÉÍÓÚÑ¿¡]|[a-zñ]\)\s+[A-ZÁÉÍÓÚÑ])", preview):
            continue
        candidates.append((m.start(), "lit", m.group(1).lower(), preview))
    for m in num_re.finditer(body):
        preview = (m.group(2) or m.group(3) or "").strip()
        if re.match(r"^D\.L\.", preview, re.I):
            continue
        candidates.append((m.start(), "num", m.group(1), preview))
    for m in rom_re.finditer(body):
        val = m.group(1).upper()
        preview = (m.group(2) or m.group(3) or "").strip()
        if len(preview) >= 8:
            candidates.append((m.start(), "rom", val, preview))

    candidates.sort(key=lambda x: x[0])

    # Only keep sequences that start cleanly or have >=2 items of that kind
    kind_counts: dict[str, int] = {}
    for _, k, _, _ in candidates:
        kind_counts[k] = kind_counts.get(k, 0) + 1

    for pos, kind, label, preview in candidates:
        if kind_counts[kind] < 2 and label not in ("a", "1", "I"):
            continue
        status = "inForce"
        if re.match(r"^(?:LITERAL\s+|NUMERAL\s+)?DEROGAD[OA]\b", preview, re.I):
            status = "derogated"
        path = f"{kind}:{label}"
        subs.append(
            {
                "path": path,
                "kind": kind,
                "label": label,
                "status": status,
                "preview": preview[:120],
            }
        )
    return subs


def detect_article_status(law_code: str, num: str, body: str) -> tuple[str, str]:
    """Determine if an article is inForce, derogated, or transitorio."""
    stripped = re.sub(r"\(\d+\)", "", body).strip()
    # Explicit printed derogation (whole article derogated)
    if re.match(r"^(?:ART[ÍI]CULO\s+)?DEROGAD[OA]\b", stripped, re.I):
        return "derogated", "Explicitly marked DEROGADO in official text"
    if len(stripped) < 90 and re.search(r"\bDEROGAD[OA]\b", stripped, re.I) and not re.search(r"\bINCISO\b|\bLITERAL\b", stripped, re.I):
        return "derogated", "Explicitly marked DEROGADO in official text"
    # Cross-statute repeal enacted by later law in our corpus (e.g., LESFGD Art. 120)
    repeal_reason = cross_statute_repeal_reason(law_code, num)
    if repeal_reason is not None:
        return "derogated", repeal_reason
    # Transitorio article
    if re.search(r"\bTRANSITORI[OA]\b", stripped[:120], re.I):
        return "transitorio", ""
    return "inForce", ""


def find_target_law(context_after: str, self_code: str) -> str | None:
    """Inspect the text immediately after an article citation to determine which statute it names.

    Returns:
      - a law code in our corpus (e.g. 'LB', 'LSRSF', 'CN')
      - 'EXTERNAL' if it explicitly names an external law outside our corpus
      - self_code if it refers to 'esta ley', 'la presente ley', or has no external qualifier
    """
    window = context_after[:180]
    # Explicit self-law qualifiers take priority if they appear immediately
    m_self = re.search(r"\b(?:de\s+)?(?:esta|la\s+presente)\s+ley\b", window[:80], re.I)
    m_ext = EXTERNAL_LAW_RE.search(window[:120])

    # Find earliest named corpus law in window
    best_corpus: tuple[int, str] | None = None
    for pat, code in LAW_NAME_PATTERNS:
        m = pat.search(window[:140])
        if m:
            if best_corpus is None or m.start() < best_corpus[0]:
                best_corpus = (m.start(), code)

    # Check if there's a sentence boundary before the law name
    def before_sentence_end(pos: int) -> bool:
        chunk = window[:pos]
        # Stop at period followed by space+uppercase, or semicolon
        return not bool(re.search(r"(?:\.\s+[A-ZÁÉÍÓÚÑ]|;)", chunk))

    candidates: list[tuple[int, str]] = []
    if m_self and before_sentence_end(m_self.start()):
        candidates.append((m_self.start(), self_code))
    if best_corpus and before_sentence_end(best_corpus[0]):
        candidates.append(best_corpus)
    if m_ext and before_sentence_end(m_ext.start()):
        candidates.append((m_ext.start(), "EXTERNAL"))

    if candidates:
        candidates.sort(key=lambda x: x[0])
        return candidates[0][1]

    # Check if the sentence says "del Código..." / "de la Ley..." right after
    if re.match(r"^\s*(?:,?\s*(?:inciso|literal|numeral|romano)[^,\.;]{0,40})?\s*(?:de\s+la\s+Ley|del\s+C[óo]digo|del\s+Reglamento)", window, re.I):
        return "EXTERNAL"

    return self_code


# Match single or multi-article citations:
# "artículo 47", "Art. 64-A", "artículos 15 y 16", "artículos 15, 16 y 17", "Art. 10 literal b)"
ART_REF_RE = re.compile(
    r"\b(?:art[íi]culos?|Arts?\.?)\s+"
    r"(\d+(?:-[A-Za-z]+|\s+bis|\s+ter)?"
    r"(?:\s*,\s*\d+(?:-[A-Za-z]+|\s+bis|\s+ter)?)*"
    r"(?:\s+y\s+\d+(?:-[A-Za-z]+|\s+bis|\s+ter)?)?)",
    re.I,
)

# Match literal/numeral immediately preceding "del artículo X": e.g. "literal b) del artículo 10"
PRE_SUB_RE = re.compile(
    r"(?:literal(?:es)?\s+([a-zñ])\)|numeral\s+(\d{1,2})\))\s+del\s+$",
    re.I,
)
# Match literal/numeral immediately after "artículo X": e.g. "artículo 10, literal b)"
POST_SUB_RE = re.compile(
    r"^\s*,?\s*(?:literal\s+([a-zñ])\)|numeral\s+(\d{1,2})\))",
    re.I,
)


def is_amending_or_repealing_article(body: str) -> bool:
    """True when the article is an amending/repealing clause (Sustitúyese, Refórmase, Derógase, Adiciónase)
    rather than a substantive cross-reference."""
    head = body[:180]
    return bool(
        re.search(
            r"^(?:Der[oó]g(?:ase|anse)|Sustit[uú]y(?:ese|anse)|Ref[oó]rm(?:ase|anse)|Adici[oó]n(?:ase|anse)|Interc[aá]l(?:ase|anse)|Modif[ií]c(?:ase|anse))\b",
            head.strip(),
            re.I,
        )
    )


def extract_refs(law_code: str, art_num: str, body: str) -> list[dict]:
    """Extract structured cross-references from an article's body."""
    if is_amending_or_repealing_article(body):
        return []
    refs: list[dict] = []
    seen: set[tuple[str, str, str]] = set()

    # Strip editorial DEROGADOS range notes like "ARTICULO 236 AL ARTICULO 254: DEROGADOS."
    body_unquoted = re.sub(
        r"ART[ÍI]CULO\s+\d+\s+AL\s+ART[ÍI]CULO\s+\d+\s*:\s*DEROGAD[OA]S[^\n]*",
        " ",
        body,
        flags=re.I,
    )
    # Strip quoted replacement text (e.g. `"Art. 51.- ..."`) inside amending articles
    body_unquoted = re.sub(r'["“«][^"”»]{20,}["”»]', " ", body_unquoted)

    for m in ART_REF_RE.finditer(body_unquoted):
        raw_span = m.group(1)
        start, end = m.start(), m.end()
        before = body_unquoted[max(0, start - 60) : start]
        after = body_unquoted[end : min(len(body_unquoted), end + 200)]

        # Skip legislative amendment/repeal phrasing
        if re.search(r"\b(?:decreto\s+legislativo|diario\s+oficial|der[oó]g(?:ase|anse)|sustit[uú]y(?:ese|anse)|ref[oó]rm(?:ase|anse))\b", before, re.I):
            continue
        if re.search(r"^\s*de\s+(?:ese|dicho|aquel|su|la\s+referida|las\s+leyes|los\s+c[óo]digos|esa\s+ley)", after, re.I):
            continue

        target_law = find_target_law(after, law_code)
        if target_law is None or target_law == "EXTERNAL":
            continue

        # Check for subdivision qualifier (literal / numeral)
        sub_path = ""
        nums = [
            normalize_art_num(x)
            for x in re.findall(r"\d+(?:-[A-Za-z]+|\s+bis|\s+ter)?", raw_span, re.I)
        ]
        if len(nums) == 1:
            pm = PRE_SUB_RE.search(before)
            am = POST_SUB_RE.search(after)
            if pm:
                if pm.group(1):
                    sub_path = f"lit:{pm.group(1).lower()}"
                elif pm.group(2):
                    sub_path = f"num:{pm.group(2)}"
            elif am:
                if am.group(1):
                    sub_path = f"lit:{am.group(1).lower()}"
                elif am.group(2):
                    sub_path = f"num:{am.group(2)}"

        snippet = re.sub(r"\s+", " ", body_unquoted[max(0, start - 35) : min(len(body_unquoted), end + 65)]).strip()

        for target_num in nums:
            if target_num.isdigit() and int(target_num) > 500:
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
                    "raw": m.group(0),
                    "quote": snippet,
                    "is_self": (target_law == law_code and target_num == art_num),
                }
            )
    return refs


def parse_statute(entry: dict) -> dict:
    law_id = entry["id"]
    code = entry["code"]
    raw_text = (TXT_DIR / f"{law_id}.txt").read_text(encoding="utf-8")
    cleaned = clean_pdf_text(raw_text)

    # Locate the enacting clause ("DECRETA") so CONSIDERANDO mentions aren't misread as articles.
    start_pos = 0
    m_decreta = re.search(r"\bDECRETA\b", cleaned)
    if m_decreta and m_decreta.start() < len(cleaned) * 0.35:
        start_pos = m_decreta.end()
    body_text = cleaned[start_pos:]

    # Only skip `"Art. ..."` when it is inside a quoted amending clause (including multi-article
    # substitution blocks like LIM Arts. 17-22)
    amending_quote_spans: list[tuple[int, int]] = []
    for qm in re.finditer(
        r'(?:por\s+el\s+siguiente|siguiente\s+art[íi]culo|siguientes\s+art[íi]culos|siguiente\s+inciso|de\s+la\s+manera\s+siguiente)\s*:\s*\n*\s*["“«][^"”»]{10,8000}["”»]',
        body_text,
        re.I,
    ):
        amending_quote_spans.append((qm.start(), qm.end()))
    # Also skip any `Art.` block inside an explicit `"Art. ..."` line-opening quote
    for qm in re.finditer(r'(?m)^[ \t]*["“«]Art\.[^"”»]{10,4000}["”»]', body_text, re.I):
        amending_quote_spans.append((qm.start(), qm.end()))

    def in_quote(pos: int) -> bool:
        return any(s <= pos < e for s, e in amending_quote_spans)

    def is_wrapped_inline_citation(pos: int) -> bool:
        """Skip `ARTÍCULO 112-A.` when previous line ends in a preposition like `EN EL` / `DEL` / `AL`."""
        prev = body_text[max(0, pos - 40) : pos].rstrip()
        return bool(re.search(r"\b(?:en\s+el|del|al|el|los|las|seg[uú]n\s+el|conforme\s+al)$", prev, re.I))

    matches = [
        m
        for m in ART_HEADER_RE.finditer(body_text)
        if not in_quote(m.start()) and not is_wrapped_inline_citation(m.start())
    ]
    articles: list[dict] = []
    for i, m in enumerate(matches):
        raw_num = m.group(1)
        num = normalize_art_num(raw_num)
        first_line = m.group(2).strip()
        seg_start = m.end()
        seg_end = matches[i + 1].start() if i + 1 < len(matches) else len(body_text)
        rest = body_text[seg_start:seg_end].strip()
        full_body = (first_line + "\n" + rest).strip() if rest else first_line

        # Look slightly backwards for an article title/rubric (e.g. "Objeto y Alcance de la Ley")
        pre_chunk = body_text[max(0, m.start() - 180) : m.start()].strip().splitlines()
        heading = ""
        if pre_chunk:
            cand = pre_chunk[-1].strip()
            if (
                cand
                and len(cand) < 110
                and not cand.endswith(".")
                and not re.match(r"^(?:T[ÍI]TULO|CAP[ÍI]TULO|SECCI[ÓO]N)\b", cand, re.I)
            ):
                heading = cand

        status, status_reason = detect_article_status(code, num, full_body)
        subs = parse_subdivisions(full_body) if status != "derogated" else []
        refs = extract_refs(code, num, full_body) if status != "derogated" else []

        articles.append(
            {
                "law": code,
                "num": num,
                "id": f"{code}/{num}",
                "heading": heading,
                "status": status,
                "status_reason": status_reason,
                "subs": subs,
                "refs": refs,
                "text": full_body,
            }
        )

    return {
        "id": law_id,
        "code": code,
        "title": entry["title"],
        "short_title": entry["short_title"],
        "category": entry["category"],
        "decreto": entry["decreto"],
        "source": entry["source"],
        "url": entry["url"],
        "article_count": len(articles),
        "articles": articles,
    }


def main() -> int:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))

    total_arts = 0
    total_subs = 0
    total_refs = 0
    total_derog = 0
    parsed_summary = []

    for entry in manifest:
        if entry["id"] in AMENDING_IDS:
            continue
        parsed = parse_statute(entry)
        out_path = OUT_DIR / f"{entry['id']}.json"
        out_path.write_text(json.dumps(parsed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

        n_arts = len(parsed["articles"])
        n_subs = sum(len(a["subs"]) for a in parsed["articles"])
        n_refs = sum(len(a["refs"]) for a in parsed["articles"])
        n_derog = sum(1 for a in parsed["articles"] if a["status"] == "derogated")
        total_arts += n_arts
        total_subs += n_subs
        total_refs += n_refs
        total_derog += n_derog
        parsed_summary.append(
            {
                "id": entry["id"],
                "code": entry["code"],
                "articles": n_arts,
                "derogated": n_derog,
                "subdivisions": n_subs,
                "refs": n_refs,
            }
        )
        print(
            f"{entry['code']:8s} {entry['id']:36s} | arts:{n_arts:4d} (derog:{n_derog:3d}) | subs:{n_subs:4d} | refs:{n_refs:4d}"
        )

    (ROOT / "build" / "parse_summary.json").write_text(
        json.dumps(parsed_summary, indent=2) + "\n", encoding="utf-8"
    )
    print(
        f"\nTOTAL: {len(parsed_summary)} statutes | {total_arts} articles ({total_derog} derogated) | {total_subs} subdivisions | {total_refs} cross-references"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
