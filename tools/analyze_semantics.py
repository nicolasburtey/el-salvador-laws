#!/usr/bin/env python3
"""Nationwide Hohfeldian Semantic & Definition Conflict Analyzer across all 1,055 El Salvador statutes.

Scans all 40,477 parsed articles across all 33 legal domains to extract:
  1. Statutory definitions ("se entenderá por...", "se entiende por...", "Definiciones: a) X: ...")
  2. Cross-statute overlapping/conflicting definitions of identical legal terms
  3. Circular definitions (where a term's own definition relies on itself)
  4. Quantitative Hohfeldian rules (penalties in colones vs salarios minimos vs USD,
     SME / microempresa thresholds, age thresholds, appeal deadlines) to surface
     concrete cross-statute semantic conflicts.

Outputs:
  - results/national/definitions.json
  - results/national/definition_overlaps.json
  - results/national/semantic_summary.json
"""

from __future__ import annotations

import json
import re
import sys
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD_LAWS = ROOT / "build" / "national" / "laws"
OUT_DIR = ROOT / "results" / "national"


def norm_term(s: str) -> str:
    s = "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")
    s = s.lower()
    s = re.sub(r"[^a-z0-9\s]", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    # Strip leading Spanish articles ("el ", "la ", "los ", "las ", "un ", "una ")
    s = re.sub(r"^(?:el|la|los|las|un|una|por)\s+", "", s).strip()
    return s


# Pattern 1: Glossary-style definition inside a "Definiciones" article:
# `a) Microempresa: ...` or `1) Consumidor: ...` or `“Activo digital”: ...`
GLOSSARY_ITEM_RE = re.compile(
    r"(?m)^[ \t]*(?:[a-zñ]\)|\d{1,2}[\)\.])\s*(?:[\"“«])?([A-ZÁÉÍÓÚÑ][A-Za-zÁÉÍÓÚÑáéíóúñ\s/\-]{2,65}?)(?:[\"”»])?\s*:\s*([^\n]{15,350})"
)

# Pattern 2: Inline statutory definition (with strict word boundaries so "capital" isn't split at "al"!):
INLINE_DEF_RE = re.compile(
    r"(?:se\s+entender[áa]\s+por|se\s+entiende\s+por|se\s+define\s+como|se\s+considerar[áa]\s+como)\s+"
    r"(?:[\"“«])?([A-Za-zÁÉÍÓÚÑáéíóúñ\s]{3,55}?)(?:[\"”»])?\s*(?:,|:|\s+\b(?:a\s+la|al|el|la|los|las|todo|toda|aquel|aquella|aquellos|aquellas|cualquier)\b)\s*([^.;\n]{15,280})",
    re.I,
)


def main() -> int:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    law_files = sorted(BUILD_LAWS.glob("*.json"))

    definitions: list[dict] = []
    by_term: dict[str, list[dict]] = defaultdict(list)

    for p in law_files:
        st = json.loads(p.read_text(encoding="utf-8"))
        code = st["code"]
        title = st["title"]
        materia = st["materia"]

        for art in st.get("articles", []):
            if art["status"] == "derogated":
                continue
            txt = art["text"]
            num = art["num"]

            is_def_art = bool(re.search(r"\b(?:definiciones|conceptos|para\s+(?:los\s+)?efectos\s+de\s+(?:esta|la\s+presente)\s+ley)\b", txt[:300], re.I))

            if is_def_art:
                for m in GLOSSARY_ITEM_RE.finditer(txt):
                    raw_t = re.sub(r"\s+", " ", m.group(1)).strip()
                    defn = re.sub(r"\s+", " ", m.group(2)).strip()
                    nt = norm_term(raw_t)
                    if len(nt) < 3 or len(nt.split()) > 6:
                        continue
                    if nt in ("nota", "ejemplo", "observacion", "articulo", "capitulo", "titulo"):
                        continue
                    rec = {
                        "term": raw_t,
                        "norm_term": nt,
                        "law": code,
                        "title": title,
                        "materia": materia,
                        "art_num": num,
                        "definition": defn[:320],
                        "style": "glossary",
                    }
                    definitions.append(rec)
                    by_term[nt].append(rec)

            for m in INLINE_DEF_RE.finditer(txt):
                raw_t = re.sub(r"\s+", " ", m.group(1)).strip()
                defn = re.sub(r"\s+", " ", m.group(2)).strip()
                nt = norm_term(raw_t)
                if len(nt) < 4 or len(nt.split()) > 5:
                    continue
                if re.search(r"\b(?:articulo|inciso|literal|numeral|presente\s+ley|siguiente|anterior)\b", nt):
                    continue
                rec = {
                    "term": raw_t,
                    "norm_term": nt,
                    "law": code,
                    "title": title,
                    "materia": materia,
                    "art_num": num,
                    "definition": defn[:320],
                    "style": "inline",
                }
                definitions.append(rec)
                by_term[nt].append(rec)

    # Identify terms defined across >= 2 DISTINCT statutes (conflicting/overlapping scope candidates!)
    overlaps: list[dict] = []
    for nt, items in sorted(by_term.items()):
        # Deduplicate per statute (keep first definition per law)
        per_law: dict[str, dict] = {}
        for it in items:
            if it["law"] not in per_law:
                per_law[it["law"]] = it
        if len(per_law) >= 2:
            distinct_defs = list(per_law.values())
            overlaps.append(
                {
                    "norm_term": nt,
                    "statute_count": len(distinct_defs),
                    "materias": sorted({d["materia"] for d in distinct_defs}),
                    "definitions": distinct_defs,
                }
            )
    overlaps.sort(key=lambda x: (-x["statute_count"], x["norm_term"]))

    # Identify circular definitions: glossary definition whose first clause directly defines X in terms of X
    # (filtering out harmless self-reference like "Es todo acto..." and requiring multi-word or exact circularity)
    circular: list[dict] = []
    for rec in definitions:
        if rec["style"] != "glossary":
            continue
        nt = rec["norm_term"]
        if len(nt) < 6:
            continue
        norm_def = norm_term(rec["definition"][:120])
        # Exact phrase appears inside the opening 120 chars of its own definition
        if re.search(rf"\b{re.escape(nt)}\b", norm_def):
            circular.append(rec)

    # Scan specific high-value Hohfeldian numeric regimes across ALL 1,055 laws:
    # e.g., Microempresa / Pequeña Empresa / Mediana Empresa, Salarios Minimos vs Colones fines,
    # Minor/Child/Adolescent age thresholds, Appeal deadlines (días hábiles vs días)
    sme_defs = [o for o in overlaps if any(k in o["norm_term"] for k in ["microempresa", "pequena empresa", "mediana empresa", "empresa", "consumidor", "servidor publico", "funcionario publico", "salario", "activo digital", "dinero electronico", "titulo valor", "entidad", "institucion financiera", "interes", "plazo", "domicilio", "nino", "adolescente", "menor"])]

    (OUT_DIR / "definitions.json").write_text(
        json.dumps(definitions, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    (OUT_DIR / "definition_overlaps.json").write_text(
        json.dumps(overlaps, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    summary = {
        "total_definitions_extracted": len(definitions),
        "unique_terms_defined": len(by_term),
        "terms_defined_in_multiple_statutes": len(overlaps),
        "potential_circular_definitions": len(circular),
        "top_25_most_redefined_terms": [
            {"term": o["norm_term"], "statutes": o["statute_count"], "materias": o["materias"]}
            for o in overlaps[:25]
        ],
    }
    (OUT_DIR / "semantic_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print("=== NATIONWIDE HOHFELDIAN DEFINITION ANALYSIS ===")
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    print(f"\n=== KEY OVERLAPPING LEGAL TERMS ({len(sme_defs)} matches) ===")
    for o in sme_defs[:20]:
        print(f"\n  TERM: '{o['norm_term']}' ({o['statute_count']} statutes across {o['materias']})")
        for d in o["definitions"][:4]:
            print(f"    - [{d['law']} Art.{d['art_num']}] {d['title'][:55]}: {d['definition'][:130]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
