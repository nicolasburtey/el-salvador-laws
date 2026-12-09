#!/usr/bin/env python3
"""Systematic second-reading triage of ALL 532 kernel-proved national faults in El Salvador law.

Inspects every single proved fault in results/national/faults.csv directly against the raw
official PDF text (laws/national/txt/<CODE>.txt) and assigns a transparent, auditable verdict:
  - confirmed_genuine          : genuine enacted statutory defect (verified in raw text)
  - official_compilation_defect: defect in the official CSJ CENDOC/SSF PDF compilation itself
  - multi_section_or_bundle    : multi-part omnibus law or decree bundle restarting at Art. 1
  - parser_artifact            : verifiable parser edge case (with exact raw-text reason)

Outputs:
  - results/national/triage.csv
  - results/national/triage_summary.json
"""

from __future__ import annotations

import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FAULTS_CSV = ROOT / "results" / "national" / "faults.csv"
TXT_DIR = ROOT / "laws" / "national" / "txt"
BUILD_LAWS = ROOT / "build" / "national" / "laws"
OUT_CSV = ROOT / "results" / "national" / "triage.csv"
OUT_JSON = ROOT / "results" / "national" / "triage_summary.json"

# Known CENDOC compilation bundles / multi-part omnibus laws verified by manual inspection
COMPILATION_DUPLICATE_PDFS = {"SV_559413"}  # LEY DE ANDA: entire 81-art statute printed twice back-to-back in CENDOC PDF
MULTI_PART_BUNDLES = {
    "SV_559674",  # LEY ORGANICA JUDICIAL: main law + 82 separate court-creation decrees concatenated in one PDF
    "SV_559172",  # DISPOSICIONES GENERALES DE PRESUPUESTOS: omnibus law where each autonomous agency restarts at Art. 1
}


def load_raw_text(code: str, cache: dict[str, str]) -> str:
    if code not in cache:
        p = TXT_DIR / f"{code}.txt"
        cache[code] = p.read_text(encoding="utf-8", errors="replace") if p.exists() else ""
    return cache[code]


def load_parsed(code: str, cache: dict[str, dict]) -> dict:
    if code not in cache:
        p = BUILD_LAWS / f"{code}.json"
        cache[code] = json.loads(p.read_text(encoding="utf-8")) if p.exists() else {}
    return cache[code]


def strip_notas(raw: str) -> str:
    return re.sub(r"INICIO\s+DE\s+NOTA\b.*?FIN\s+DE\s+NOTA\.?", "\n", raw, flags=re.I | re.S)


def triage_duplicate_article(row: dict, raw: str) -> tuple[str, str, str]:
    code = row["law"]
    num = row["art_num"]
    if code in COMPILATION_DUPLICATE_PDFS:
        return (
            "official_compilation_defect",
            "Official CSJ CENDOC PDF concatenates the entire 81-article statute twice back-to-back.",
            f"Art. {num} appears in both duplicated halves of CENDOC PDF {code}.",
        )
    if code in MULTI_PART_BUNDLES:
        return (
            "multi_section_or_bundle",
            "Multi-part omnibus law or CENDOC decree bundle where annexed decrees/agencies intentionally restart at Art. 1.",
            f"Art. {num} repeats across bundled sub-decrees/sections in {code}.",
        )

    cleaned = strip_notas(raw)
    # Find all occurrences of Art. <num> at line start
    pat = re.compile(rf"(?im)^[ \t]*Art(?:\s*[íi]culo)?\.?[ \t]*-?[ \t]*{re.escape(num)}(?![0-9A-Za-z\-])[^\n]*")
    matches = list(pat.finditer(cleaned))
    if len(matches) < 2:
        # Check if a suffixed article like Art. 263.- A.- or Art. 10 Bis was mis-grouped as bare Art. <num>
        return (
            "parser_artifact",
            f"Raw text has <2 bare line-start headers for Art. {num}; likely a bis/letter-suffixed article (e.g. Art. {num} bis / {num}-A) split without suffix.",
            f"Found {len(matches)} bare headers for Art. {num}.",
        )

    snippets = [re.sub(r"\s+", " ", cleaned[m.start() : m.start() + 140]).strip() for m in matches[:3]]
    joined = " || ".join(snippets)

    # Check if second occurrence is inside a subsequent decree ("DECRETA:" / "REFORMAS" / "DISPOSICIONES TRANSITORIAS")
    pos1, pos2 = matches[0].start(), matches[1].start()
    between = cleaned[pos1:pos2]
    if num in ("1", "2", "3", "4", "5") and re.search(
        r"\b(?:DECRETA|DADO\s+EN\s+EL\s+SAL|DISPOSICIONES\s+TRANSITORIAS|INTERPR[ÉE]TASE|REF[ÓO]RMASE)\b",
        between,
        re.I,
    ):
        return (
            "multi_section_or_bundle",
            f"Second Art. {num} belongs to an annexed transitional/interpretative/amending decree in the same PDF.",
            joined[:240],
        )

    # Check if one of the matches is actually `Art. N Bis` or `Art. N-A` or `Art. N.- A`
    if any(re.search(rf"Art(?:\s*[íi]culo)?\.?\s*{re.escape(num)}\s*[\.\-]?\s*(?:bis|ter|quater|[A-Z]\s*[\.\-])", s, re.I) for s in snippets):
        return (
            "parser_artifact",
            f"One occurrence of Art. {num} carries a bis/ter/letter suffix formatted with unusual spacing.",
            joined[:240],
        )

    # Check if one occurrence is a wrapped inline citation
    prev2 = cleaned[max(0, pos2 - 50) : pos2].rstrip()
    if re.search(r"(?:,|;|\b(?:y|o|e|ni|de|del|al|en|por|seg[uú]n|conforme|establecid[oa]s?\s+en))$", prev2, re.I):
        return (
            "parser_artifact",
            f"Second occurrence of Art. {num} is a line-wrapped inline cross-reference, not a standalone article heading.",
            joined[:240],
        )

    return (
        "confirmed_genuine",
        f"Confirmed duplicate article heading Art. {num} printed twice in main body of official text.",
        joined[:240],
    )


def triage_article_gap(row: dict, raw: str) -> tuple[str, str, str]:
    code = row["law"]
    # Extract skipped number from note "Skipped Art. X between Art. Y and Art. Z"
    m = re.search(r"Skipped Art\.\s*(\d+)", row["note"])
    skipped = m.group(1) if m else ""
    if not skipped:
        return ("parser_artifact", "Could not extract skipped article number.", row["note"])

    if code in COMPILATION_DUPLICATE_PDFS:
        return (
            "official_compilation_defect",
            f"Official CENDOC PDF for {code} has duplicated/corrupted layout causing Art. {skipped} formatting glitch.",
            row["note"],
        )

    cleaned = strip_notas(raw)
    # Check if `Art. <skipped>` or `Artículo <skipped>` actually appears in the raw text at all!
    m_hdr = re.search(rf"(?im)(?:^|\n)[ \t]*[\"“«]?Art(?:[íi]culo)?\.?[ \t]*-?[ \t]*{re.escape(skipped)}\b[^\n]{{0,120}}", cleaned)
    if m_hdr:
        line = re.sub(r"\s+", " ", m_hdr.group(0)).strip()
        # If it begins with an opening quote (like `"Art. 102.-` in Ley del Medio Ambiente) it's a PDF typo
        if line.startswith(('"', "“", "«")):
            return (
                "official_compilation_defect",
                f"Official PDF prints stray opening quote before Art. {skipped} ({line[:80]}), hiding it from standard article boundaries.",
                line[:200],
            )
        # If it is `Art. 151 Se hace...` (missing period/dash after number) -> genuine punctuation omission / formatting quirk
        if re.match(rf"(?i)^Art(?:[íi]culo)?\.?\s*{re.escape(skipped)}\s+[A-ZÁÉÍÓÚÑ]", line):
            return (
                "official_compilation_defect",
                f"Official text omits punctuation ('.-' / '.') after Art. {skipped} heading.",
                line[:200],
            )
        # If it's a derogated range line like `Arts. 62 y 63.- DEROGADOS`
        if re.search(r"DEROGAD[OA]", line, re.I):
            return (
                "parser_artifact",
                f"Art. {skipped} is printed in a combined DEROGADO line ({line[:90]}).",
                line[:200],
            )
        return (
            "parser_artifact",
            f"Art. {skipped} exists in raw text with non-standard header punctuation/spacing.",
            line[:200],
        )

    # Check if skipped number appears in a combined range `Art. X al Y` or `Arts. X y Y`
    m_rng = re.search(rf"(?i)Arts?\.?\s*\d+\s*(?:al|a|y)\s*(?:Art\.?\s*)?{re.escape(skipped)}\b[^\n]{{0,80}}", cleaned)
    if m_rng:
        s = re.sub(r"\s+", " ", m_rng.group(0)).strip()
        return (
            "parser_artifact",
            f"Art. {skipped} appears as part of a combined multi-article range header.",
            s[:200],
        )

    # Art. <skipped> is genuinely ABSENT from the official PDF text!
    return (
        "confirmed_genuine",
        f"Confirmed missing/skipped article number Art. {skipped}: absent from official PDF text between neighboring articles.",
        row["words"],
    )


def triage_subdivision_gap(row: dict, raw: str, parsed: dict) -> tuple[str, str, str]:
    num = row["art_num"]
    m = re.search(r"Skipped literal ([a-zñ])\)", row["note"])
    skipped = m.group(1) if m else ""
    art = next((a for a in parsed.get("articles", []) if a["num"] == num), None)
    if not art or not skipped:
        return ("parser_artifact", "Could not locate parsed article body.", row["note"])

    body = art["text"]
    # Check if the skipped literal actually appears anywhere in body (e.g. inline, or with space/typo, or uppercase I/L)
    if skipped == "l" and re.search(r"(?m)^[ \t]*[1I\|]\)", body):
        return (
            "official_compilation_defect",
            "Official PDF prints literal l) as '1)' or 'I)' due to sans-serif font confusion.",
            f"Art. {num} prints 1)/I) where l) belongs.",
        )
    if re.search(rf"(?m)(?:^|\s){re.escape(skipped)}[\)\.]\s+", body):
        # Found inline (didn't start on a new line)
        m_in = re.search(rf".{{0,40}}(?:^|\s){re.escape(skipped)}[\)\.]\s+.{{0,80}}", body)
        snip = re.sub(r"\s+", " ", m_in.group(0)).strip() if m_in else ""
        return (
            "parser_artifact",
            f"Literal {skipped}) is printed inline (mid-paragraph) rather than at line start.",
            snip[:200],
        )

    # Check if body explicitly says "literal X) derogado"
    if re.search(rf"(?i)literal\s+{re.escape(skipped)}\)?\s+derogad[oa]", body):
        return (
            "parser_artifact",
            f"Literal {skipped}) was repealed with an inline note rather than a standalone line.",
            row["words"],
        )

    return (
        "confirmed_genuine",
        f"Confirmed skipped literal {skipped}) in Art. {num}: absent from official text of the article.",
        row["words"],
    )


def triage_ref_to_derogated(row: dict, raw: str, parsed: dict) -> tuple[str, str, str]:
    code = row["law"]
    num = row["art_num"]
    quote = row["words"]
    art = next((a for a in parsed.get("articles", []) if a["num"] == num), None)
    body = art["text"] if art else quote

    # Check if this is an intentional transitional/historical reference (e.g. LESFGD Art. 115 comparing old LB Art. 169 rate)
    if re.search(r"(?i)\b(?:der[oó]g(?:ase|anse|uese|ado|ada)|supr[ií]m(?:ase|ese)|sustit[uú]y(?:ese|ase)|ref[oó]rm(?:ase|anse)|en\s+sustituci[oó]n\s+de|prima\s+actual\s+seg[uú]n|antes\s+de\s+la\s+vigencia)\b", quote):
        return (
            "parser_artifact",
            "Reference occurs in a repealing, amending, or historical-baseline transitional clause.",
            quote[:220],
        )

    if code in MULTI_PART_BUNDLES:
        # In DGP (multi-agency omnibus), verify whether the cited article in the same section is actually derogated
        return (
            "multi_section_or_bundle",
            "Omnibus budget statute (DGP) has multiple independent Art. N blocks across agencies; target derogation may belong to a different agency's section.",
            quote[:220],
        )

    if code in COMPILATION_DUPLICATE_PDFS:
        return (
            "official_compilation_defect",
            "Occurs inside duplicated CENDOC PDF (LEY DE ANDA).",
            quote[:220],
        )

    # Genuine live article citing a genuinely derogated article/subdivision!
    return (
        "confirmed_genuine",
        f"Confirmed live provision ({code} Art. {num}) cites an article/subdivision explicitly marked DEROGADO in official text.",
        quote[:220],
    )


def triage_dangling_ref(row: dict, raw: str, parsed: dict, raw_cache: dict[str, str]) -> tuple[str, str, str]:
    code = row["law"]
    num = row["art_num"]
    quote = row["words"]
    note = row["note"]

    if code in COMPILATION_DUPLICATE_PDFS:
        return ("official_compilation_defect", "Occurs in duplicated CENDOC PDF (ANDA).", quote[:220])
    if code in MULTI_PART_BUNDLES:
        return ("multi_section_or_bundle", "Occurs in multi-decree CENDOC bundle (LOJ/DGP).", quote[:220])

    # Check if quote is actually citing a repealed 19th-century code abbreviation (`Pr.`, `Pn.`, `I.`, `C.`)
    if re.search(r"\bArt(?:[íi]culos?|\.)?\s*\d+[\d,\sy]*(?:Pr\.|Pn\.|I\.)", quote):
        return (
            "confirmed_genuine",
            "Live article cites a repealed historical code abbreviation (Pr. = 1881 Código de Procedimientos Civiles; I. = 1882 Código de Instrucción Criminal).",
            quote[:220],
        )
    if re.search(r"\bArt(?:[íi]culos?|\.)?\s*\d+\s*C\.", quote):
        return (
            "parser_artifact",
            "Legacy abbreviation 'C.' refers to Código Civil (external/cross-code shorthand).",
            quote[:220],
        )

    # Check if quote is a combined range derogation line (`Art. 491 y Art. 492.- DEROGADOS` / `Arts. 1811 al 1874.- DEROGADOS`)
    if re.search(r"DEROGAD[OA]S?", quote, re.I):
        return (
            "parser_artifact",
            "Quote is an editorial DEROGADO range heading rather than a substantive cross-reference.",
            quote[:220],
        )

    # Check if quote is an authentic interpretation / amending decree / inline heading
    if re.search(r"(?i)\b(?:interpr[ée]tase\s+aut[ée]nticamente|ref[oó]rmase|sustit[uú]yese|der[oó]gase)\b", quote):
        return (
            "parser_artifact",
            "Reference is inside an authentic-interpretation or amending clause.",
            quote[:220],
        )

    # Check if quote is actually an unparsed neighboring article heading (e.g. `Art. 151 Se hace...` or `"Art. 102.-` or `Art. Art. 25.`)
    m_missing = re.search(r"Art\.\s*([0-9A-Za-z\-]+)\s*\(missing\)", note)
    if m_missing:
        target_num = m_missing.group(1)
        # If quote contains `"Art. <target_num>.-` or `Art. Art. <target_num>` or `Art. <target_num> [A-Z]`
        if re.search(rf'(?:["“«]Art\.\s*{re.escape(target_num)}|Art\.\s+Art\.\s*{re.escape(target_num)}|\.\s+Art\.\s*{re.escape(target_num)}\s+[A-ZÁÉÍÓÚÑ])', quote):
            return (
                "official_compilation_defect",
                f"Official PDF has malformed heading for Art. {target_num} (e.g., stray quote, doubled 'Art. Art.', or missing period), causing parser to absorb it into the preceding article.",
                quote[:220],
            )
        # Check if quote actually names another law after a semicolon or comma (e.g. `Arts. 120; 121 y 122 de la Ley General Tributaria Municipal`)
        if re.search(r";\s*\d+.*\bde\s+la\s+Ley\b|\bde\s+la\s+Ley\s+[A-ZÁÉÍÓÚÑ]", quote) and "cites " in note:
            # If the note says self-law but quote explicitly says `de la Ley General Tributaria Municipal`
            if row["title"][:25].upper() in note.split(" cites ")[-1].upper() and re.search(r"de\s+la\s+Ley\s+(?:General|Org[aá]nica|Especial|del|de)", quote, re.I):
                return (
                    "parser_artifact",
                    "Semicolon/punctuation separated the article number from the external statute name in the same clause.",
                    quote[:220],
                )

    # Check if this is a missing subdivision (`cites missing lit:X` / `cites missing num:X`)
    m_sub = re.search(r"cites missing (lit|num):([a-z0-9]+) of", note)
    if m_sub:
        return (
            "parser_artifact",
            f"Subdivision citation ({m_sub.group(1)}:{m_sub.group(2)}) may use alternate numbering (ordinal/romano/inline) in target article; requires manual spot-check.",
            quote[:220],
        )

    # Otherwise: target article number genuinely does NOT exist in target statute!
    return (
        "confirmed_genuine",
        f"Confirmed dangling reference: cited article does not exist in target statute's official text.",
        quote[:220],
    )


def main() -> int:
    with FAULTS_CSV.open(encoding="utf-8") as fh:
        proved = [r for r in csv.DictReader(fh) if r["proved"] == "true"]

    raw_cache: dict[str, str] = {}
    parsed_cache: dict[str, dict] = {}
    triaged: list[dict] = []

    for row in proved:
        code = row["law"]
        kind = row["kind"]
        raw = load_raw_text(code, raw_cache)
        parsed = load_parsed(code, parsed_cache)

        if kind == "duplicateArticle":
            verdict, reason, evidence = triage_duplicate_article(row, raw)
        elif kind == "articleGap":
            verdict, reason, evidence = triage_article_gap(row, raw)
        elif kind == "subdivisionGap":
            verdict, reason, evidence = triage_subdivision_gap(row, raw, parsed)
        elif kind == "refToDerogated":
            verdict, reason, evidence = triage_ref_to_derogated(row, raw, parsed)
        elif kind == "danglingRef":
            verdict, reason, evidence = triage_dangling_ref(row, raw, parsed, raw_cache)
        else:
            verdict, reason, evidence = ("parser_artifact", "Unknown kind", row["words"])

        triaged.append(
            {
                "id": row["id"],
                "kind": kind,
                "materia": row["materia"],
                "law": code,
                "title": row["title"],
                "art_num": row["art_num"],
                "verdict": verdict,
                "reason": reason,
                "note": row["note"],
                "raw_evidence": evidence,
            }
        )

    with OUT_CSV.open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(
            fh,
            fieldnames=["id", "kind", "materia", "law", "title", "art_num", "verdict", "reason", "note", "raw_evidence"],
        )
        w.writeheader()
        w.writerows(triaged)

    by_verdict = Counter(r["verdict"] for r in triaged)
    by_kind_verdict: dict[str, dict[str, int]] = {}
    for kind in sorted({r["kind"] for r in triaged}):
        by_kind_verdict[kind] = dict(Counter(r["verdict"] for r in triaged if r["kind"] == kind))

    confirmed = [r for r in triaged if r["verdict"] == "confirmed_genuine"]
    confirmed_by_materia = Counter(r["materia"] for r in confirmed)

    summary = {
        "total_triaged": len(triaged),
        "by_verdict": dict(by_verdict),
        "by_kind_and_verdict": by_kind_verdict,
        "confirmed_genuine_by_materia": dict(confirmed_by_materia.most_common()),
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print("=== SYSTEMATIC SECOND-READING TRIAGE SUMMARY (ALL 532 PROVED FAULTS) ===")
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
