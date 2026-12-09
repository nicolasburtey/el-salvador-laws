#!/usr/bin/env python3
"""Generate Lean 4 modules and formal verification certificates from parsed El Salvador laws.

Outputs:
  - EsLaw/Laws/<Code>.lean        (Article structures, LawIndex, validRefs + kernel theorem)
  - EsLaw/Structure.lean          (imports all 25 statutes)
  - EsLaw/Faults/Mechanical.lean  (kernel-proved structural faults + theorems)
  - EsLaw/Faults/Outdated.lean    (stale institutions, repealed law refs, pre-dollarization colones)
  - EsLaw/Faults.lean
  - EsLaw.lean
  - results/faults.csv, results/summary.json
"""

from __future__ import annotations

import csv
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD_LAWS = ROOT / "build" / "laws"
ESLAW_DIR = ROOT / "EsLaw"
LAWS_LEAN_DIR = ESLAW_DIR / "Laws"
FAULTS_LEAN_DIR = ESLAW_DIR / "Faults"
RESULTS_DIR = ROOT / "results"

# Spanish alphabet order for literales (note: Salvadoran laws occasionally omit ñ/ch/ll, so
# we only check standard a..z gaps excluding ñ to avoid false positives on ñ!)
ALPHA_NO_ENYE = "abcdefghijklmnopqrstuvwxyz"

# Stale / repealed institutions & laws to scan in LIVE articles (excluding repealing/transitional clauses)
STALE_PATTERNS: list[tuple[str, re.Pattern[str], str, str]] = [
    (
        "staleInstitution",
        re.compile(r"\bSuperintendencia\s+de\s+Valores\b", re.I),
        "Superintendencia de Valores",
        "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    ),
    (
        "staleInstitution",
        re.compile(r"\bSuperintendencia\s+de\s+Pensiones\b", re.I),
        "Superintendencia de Pensiones",
        "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Org[aá]nica\s+de\s+la\s+Superintendencia\s+del\s+Sistema\s+Financiero\b", re.I),
        "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)",
        "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Org[aá]nica\s+de\s+la\s+Superintendencia\s+de\s+Valores\b", re.I),
        "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)",
        "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Org[aá]nica\s+de\s+la\s+Superintendencia\s+de\s+Pensiones\b", re.I),
        "Ley Orgánica de la Superintendencia de Pensiones (D.L. 926/1996)",
        "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+Bancos\s+y\s+Financieras\b", re.I),
        "Ley de Bancos y Financieras (D.L. 765/1991)",
        "Repealed by Ley de Bancos (D.L. 697, 1999)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Contra\s+el\s+Lavado\s+de\s+Dinero\s+y\s+de\s+Activos\b", re.I),
        "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)",
        "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    ),
    (
        "preDollarizationFigure",
        re.compile(r"\b(?:\d[\d,\.]*\s+)?(?:millones\s+de\s+|mil\s+)?colones\b", re.I),
        "Monetary amount denominated in Colones (SVC)",
        "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    ),
]


def lean_str(s: str) -> str:
    """Escape a Python string as a Lean 4 double-quoted string literal."""
    s = s.replace("\\", "\\\\")
    s = s.replace('"', '\\"')
    s = s.replace("\n", "\\n")
    s = s.replace("\r", "")
    s = s.replace("\t", " ")
    return f'"{s}"'


def lean_char(ch: str) -> str:
    if ch == "\\":
        return "'\\\\'"
    if ch == "'":
        return "'\\''"
    if ch == "\n":
        return "'\\n'"
    if ch == "\r":
        return "'\\r'"
    if ch == "\t":
        return "'\\t'"
    return f"'{ch}'"


def lean_ident(num: str) -> str:
    """Convert an article number like '64-A' or '197-BIS' into a valid Lean identifier."""
    clean = re.sub(r"[^A-Za-z0-9_]", "_", num)
    return f"art_{clean}"


def fault_id(kind: str, site_id: str, extra: str) -> str:
    h = hashlib.sha256(f"{kind}|{site_id}|{extra}".encode("utf-8")).hexdigest()[:12]
    return f"es-{h}"


def status_lean(st: str) -> str:
    return {
        "inForce": ".inForce",
        "derogated": ".derogated",
        "reserved": ".reserved",
        "transitorio": ".transitorio",
    }.get(st, ".unknown")


def parens_unbalanced_py(s: str) -> bool:
    """Exact mirror of EsLaw.parensUnbalanced in Lean."""
    q: str | None = None
    d = 0
    for c in s:
        if q is not None:
            if c == q:
                q = None
        else:
            if c == "“":
                q = "”"
            elif c == "«":
                q = "»"
            elif c == '"':
                q = '"'
            elif c == "(":
                d += 1
            elif c == ")":
                if d == 0:
                    return True
                d -= 1
    return d != 0


def main() -> int:
    LAWS_LEAN_DIR.mkdir(parents=True, exist_ok=True)
    FAULTS_LEAN_DIR.mkdir(parents=True, exist_ok=True)
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)

    # Load all parsed statutes
    law_files = sorted(BUILD_LAWS.glob("*.json"))
    statutes: dict[str, dict] = {}
    for p in law_files:
        data = json.loads(p.read_text(encoding="utf-8"))
        statutes[data["code"]] = data

    # Build lookup tables:
    # For each statute: map article num -> (lean_def_name, article_dict, sub_index_map)
    # Note: if an article number appears twice (duplicate!), give second one `_dup2` Lean identifier
    # so all articles exist in Lean AND `index.nums` faithfully records the duplicate!
    art_lookup: dict[tuple[str, str], dict] = {}
    law_art_defs: dict[str, list[tuple[str, dict]]] = {}
    law_num_counts: dict[str, Counter[str]] = {}

    for code, st in statutes.items():
        counts: Counter[str] = Counter()
        defs: list[tuple[str, dict]] = []
        for art in st["articles"]:
            num = art["num"]
            counts[num] += 1
            ident = lean_ident(num) if counts[num] == 1 else f"{lean_ident(num)}_dup{counts[num]}"
            art["_lean_ident"] = ident
            # Build subdivision index map (first occurrence)
            sub_idx: dict[str, int] = {}
            for idx, sub in enumerate(art["subs"]):
                if sub["path"] not in sub_idx:
                    sub_idx[sub["path"]] = idx
            art["_sub_idx"] = sub_idx
            defs.append((ident, art))
            if (code, num) not in art_lookup:
                art_lookup[(code, num)] = art
        law_art_defs[code] = defs
        law_num_counts[code] = counts

    # Collect valid refs per statute & faults globally
    valid_refs_by_law: dict[str, list[tuple[dict, dict, str, int | None, str]]] = {
        c: [] for c in statutes
    }
    mechanical_faults: list[dict] = []
    outdated_faults: list[dict] = []

    # 1) Check numbering faults (duplicate articles, article gaps, subdivision gaps)
    for code, st in sorted(statutes.items()):
        # Duplicate articles
        seen_dup_arts: set[str] = set()
        for ident, art in law_art_defs[code]:
            num = art["num"]
            if law_num_counts[code][num] >= 2 and num not in seen_dup_arts:
                seen_dup_arts.add(num)
                mechanical_faults.append(
                    {
                        "id": fault_id("duplicateArticle", f"{code}/{num}", "dup"),
                        "kind": "duplicateArticle",
                        "family": "numbering",
                        "proved": True,
                        "law": code,
                        "art_num": num,
                        "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                        "words": f"Art. {num} appears {law_num_counts[code][num]} times in {code}",
                        "evidence_lean": f".duplicateArt {lean_str(num)} {code}.index",
                        "note": f"Duplicate article designation Art. {num} in {st['short_title']}",
                    }
                )

        # Integer article gaps (only consecutive integer gaps N, N+2 where N+1 is completely absent)
        int_nums = sorted(
            {int(a["num"]) for a in st["articles"] if a["num"].isdigit()}
        )
        int_set = set(int_nums)
        for n in int_nums:
            if (n + 1) not in int_set and (n + 2) in int_set:
                # Attach site to article n
                art_n = art_lookup[(code, str(n))]
                mechanical_faults.append(
                    {
                        "id": fault_id("articleGap", f"{code}/{n}", f"skip-{n+1}"),
                        "kind": "articleGap",
                        "family": "numbering",
                        "proved": True,
                        "law": code,
                        "art_num": str(n),
                        "site_lean": f"{{ art := {code}.{art_n['_lean_ident']}, path := \"\", idx := none }}",
                        "words": f"Art. {n} is followed by Art. {n+2}; Art. {n+1} is missing",
                        "evidence_lean": f".artGap {code}.index {lean_str(str(n))} {lean_str(str(n+1))} {lean_str(str(n+2))}",
                        "note": f"Skipped article number Art. {n+1} between Art. {n} and Art. {n+2} in {st['short_title']}",
                    }
                )

        # Subdivision gaps (literales a..z skipping a single letter) & unbalanced parentheses
        for ident, art in law_art_defs[code]:
            if art["status"] == "derogated":
                continue

            # Check literal gaps when literales appear once each (monotonic list)
            lits = [s["label"] for s in art["subs"] if s["kind"] == "lit"]
            if len(lits) >= 2 and len(lits) == len(set(lits)):
                lit_set = set(lits)
                for idx_c in range(len(ALPHA_NO_ENYE) - 2):
                    b, sk, af = (
                        ALPHA_NO_ENYE[idx_c],
                        ALPHA_NO_ENYE[idx_c + 1],
                        ALPHA_NO_ENYE[idx_c + 2],
                    )
                    if b in lit_set and sk not in lit_set and af in lit_set:
                        # Skip known Spanish convention skipping 'ñ' (already excluded) and 'w'
                        mechanical_faults.append(
                            {
                                "id": fault_id("subdivisionGap", art["id"], f"lit:{sk}"),
                                "kind": "subdivisionGap",
                                "family": "numbering",
                                "proved": True,
                                "law": code,
                                "art_num": art["num"],
                                "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                                "words": f"Art. {art['num']} has literal {b}) and {af}) but skips literal {sk})",
                                "evidence_lean": f".subGap {code}.{ident} {lean_str('lit:' + b)} {lean_str('lit:' + sk)} {lean_str('lit:' + af)}",
                                "note": f"Skipped literal {sk}) between {b}) and {af}) in {art['id']}",
                            }
                        )

            # Check unbalanced parentheses in cleaned article text (excluding list markers like `a)` / `1)` / `ii)` / `aa)`
            # NOT preceded by `(` or `-`, so `(1)` and `(N-4)` remain balanced!).
            prose_lines = []
            for ln in art["text"].splitlines():
                stripped = re.sub(r"^[ \t]*(?:[A-Za-zñÑ]{1,2}|\d{1,2}|[ivxIVX]{1,4})\)[ \t]*", "", ln)
                stripped = re.sub(r"\b(?:literal(?:es)?|numeral(?:es)?|inciso(?:s)?|letra)\s+[A-Za-zñÑ0-9]+\)", "", stripped, flags=re.I)
                stripped = re.sub(r"(?<![(\-\.,\d])\b(?:[A-Za-zñÑ]{1,2}|[ivxIVX]{1,4}|\d{1,2})\)", " ", stripped)
                prose_lines.append(stripped)
            prose_clean = " ".join(prose_lines)
            prose_clean = re.sub(r"\s+", " ", prose_clean).strip()
            if parens_unbalanced_py(prose_clean):
                # Split on sentence-ending punctuation followed by whitespace+uppercase (never inside `0.15%`!)
                sentences = re.split(r"(?<=[.;])\s+(?=[A-ZÁÉÍÓÚÑ])", prose_clean)
                bad_span = next((s for s in sentences if parens_unbalanced_py(s) and len(s) <= 280), None)
                if bad_span is None and len(prose_clean) <= 280:
                    bad_span = prose_clean
                if bad_span is not None:
                    mechanical_faults.append(
                        {
                            "id": fault_id("unbalancedParens", art["id"], "parens"),
                            "kind": "unbalancedParens",
                            "family": "wording",
                            "proved": True,
                            "law": code,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                            "words": bad_span,
                            "parens_chars": list(bad_span),
                            "note": f"Unbalanced parentheses in {art['id']}",
                        }
                    )

    # 2) Check all cross-references (sound -> validRefs; broken -> kernel-proved faults!)
    for code, st in sorted(statutes.items()):
        for ident, art in law_art_defs[code]:
            if art["status"] == "derogated":
                continue
            for ref in art["refs"]:
                dst_law = ref["dst_law"]
                dst_num = ref["dst_num"]
                dst_sub = ref["dst_sub"]
                quote = ref["quote"]

                if dst_law not in statutes:
                    continue

                # Check if destination article exists in dst_law
                dst_art = art_lookup.get((dst_law, dst_num))
                if dst_art is None:
                    # Proved dangling reference: article number does not exist in target statute!
                    mechanical_faults.append(
                        {
                            "id": fault_id("danglingRef", art["id"], f"{dst_law}/{dst_num}"),
                            "kind": "danglingRef",
                            "family": "reference",
                            "proved": True,
                            "law": code,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                            "words": quote,
                            "evidence_lean": f".notInLaw {lean_str(dst_num)} {dst_law}.index",
                            "note": f"{art['id']} cites {dst_law} Art. {dst_num}, which does not exist in {dst_law}",
                        }
                    )
                    continue

                # Check if destination article is derogated
                if dst_art["status"] == "derogated":
                    reason = dst_art.get("status_reason") or "derogated"
                    mechanical_faults.append(
                        {
                            "id": fault_id("refToDerogated", art["id"], f"{dst_law}/{dst_num}"),
                            "kind": "refToDerogated",
                            "family": "reference",
                            "proved": True,
                            "law": code,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                            "words": quote,
                            "evidence_lean": f".inactive {dst_law}.{dst_art['_lean_ident']} \"\"",
                            "note": f"{art['id']} cites {dst_law} Art. {dst_num}, which is derogated ({reason})",
                        }
                    )
                    continue

                # If a specific subdivision (literal/numeral) was cited, verify it!
                if dst_sub:
                    sub_idx = dst_art["_sub_idx"].get(dst_sub)
                    if sub_idx is None:
                        mechanical_faults.append(
                            {
                                "id": fault_id("danglingRef", art["id"], f"{dst_law}/{dst_num}/{dst_sub}"),
                                "kind": "danglingRef",
                                "family": "reference",
                                "proved": True,
                                "law": code,
                                "art_num": art["num"],
                                "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                                "words": quote,
                                "evidence_lean": f".missingSub {dst_law}.{dst_art['_lean_ident']} {lean_str(dst_sub)}",
                                "note": f"{art['id']} cites {dst_sub} of {dst_law} Art. {dst_num}, which is not present in {dst_law} Art. {dst_num}",
                            }
                        )
                        continue
                    sub_obj = dst_art["subs"][sub_idx]
                    if sub_obj["status"] == "derogated":
                        mechanical_faults.append(
                            {
                                "id": fault_id("refToDerogated", art["id"], f"{dst_law}/{dst_num}/{dst_sub}"),
                                "kind": "refToDerogated",
                                "family": "reference",
                                "proved": True,
                                "law": code,
                                "art_num": art["num"],
                                "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                                "words": quote,
                                "evidence_lean": f".inactive {dst_law}.{dst_art['_lean_ident']} {lean_str(dst_sub)}",
                                "note": f"{art['id']} cites derogated {dst_sub} of {dst_law} Art. {dst_num}",
                            }
                        )
                        continue
                    valid_refs_by_law[code].append((art, dst_art, dst_sub, sub_idx, quote))
                else:
                    valid_refs_by_law[code].append((art, dst_art, "", None, quote))

    # 3) Check outdated / stale institutional & superseded-law references in LIVE articles
    # Skip historical statutes (LICOA 1970, LPB 1990, LSFB 1990) for colones / pre-2011 checks where appropriate,
    # and skip explicit repealing/transitional articles ("Derógase...", "Cuando en otras leyes se haga referencia...")
    for code, st in sorted(statutes.items()):
        for ident, art in law_art_defs[code]:
            if art["status"] == "derogated":
                continue
            txt = art["text"]
            # Skip explicit repeal / substitution / historical-reference clauses
            if re.search(r"\b(?:der[oó]gase|der[oó]ganse|cuando\s+en\s+otras\s+(?:leyes|disposiciones)|en\s+sustituci[oó]n\s+de)\b", txt[:260], re.I):
                continue
            # For Ley de Integracion Monetaria itself, talking about colones IS the subject of the law!
            for kind, pat, entity, replacement in STALE_PATTERNS:
                if kind == "preDollarizationFigure" and code in ("LIM", "LPB", "LSFB", "LICOA"):
                    continue
                m = pat.search(txt)
                if m:
                    s_idx = max(0, m.start() - 40)
                    e_idx = min(len(txt), m.end() + 60)
                    snippet = re.sub(r"\s+", " ", txt[s_idx:e_idx]).strip()
                    outdated_faults.append(
                        {
                            "id": fault_id(kind, art["id"], entity),
                            "kind": kind,
                            "family": "outdated",
                            "proved": False,
                            "law": code,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := {code}.{ident}, path := \"\", idx := none }}",
                            "words": snippet,
                            "evidence_lean": f".staleEntity {lean_str(entity)} {lean_str(replacement)}",
                            "note": f"{art['id']} still refers to {entity} ({replacement})",
                        }
                    )

    # 4) Emit EsLaw/Laws/<Code>.lean for each statute
    # First emit all article/index definitions in EsLaw/Laws/<Code>.lean (without cross-law imports to avoid cycles!),
    # then emit EsLaw/Refs/<Code>.lean (importing all needed statutes) so cyclic cross-law citations work cleanly!
    REFS_LEAN_DIR = ESLAW_DIR / "Refs"
    REFS_LEAN_DIR.mkdir(parents=True, exist_ok=True)

    for code, st in sorted(statutes.items()):
        lines = [
            "import EsLaw.Kernel.Basic",
            "",
            f"/-! # {st['title']} ({code}) — {st['decreto']} -/",
            "",
            f"namespace EsLaw.{code}",
            "",
        ]
        # Emit LawIndex
        nums_lean = ", ".join(lean_str(a["num"]) for a in st["articles"])
        lines.append("def index : LawIndex := {")
        lines.append(f"  law := {lean_str(code)},")
        lines.append(f"  title := {lean_str(st['short_title'])},")
        lines.append(f"  nums := [{nums_lean}]")
        lines.append("}")
        lines.append("")

        # Emit each Art
        for ident, art in law_art_defs[code]:
            subs_items = ", ".join(
                f"({lean_str(s['path'])}, {status_lean(s['status'])})"
                for s in art["subs"]
            )
            lines.append(
                f"def {ident} : Art := {{ law := {lean_str(code)}, num := {lean_str(art['num'])}, "
                f"id := {lean_str(art['id'])}, status := {status_lean(art['status'])}, subs := [{subs_items}] }}"
            )

        lines.append("")
        lines.append(f"end EsLaw.{code}")
        lines.append("")
        (LAWS_LEAN_DIR / f"{code}.lean").write_text("\n".join(lines), encoding="utf-8")

    # Emit EsLaw/Structure.lean
    struct_lines = [f"import EsLaw.Laws.{c}" for c in sorted(statutes)]
    (ESLAW_DIR / "Structure.lean").write_text("\n".join(struct_lines) + "\n", encoding="utf-8")

    # Emit EsLaw/Refs/<Code>.lean with kernel-proved `validRefs_ok`
    ref_modules = []
    total_valid_refs = 0
    for code in sorted(statutes):
        refs = valid_refs_by_law[code]
        total_valid_refs += len(refs)
        needed_laws = sorted({code} | {dst["law"] for _, dst, _, _, _ in refs})
        rlines = ["import EsLaw.Kernel.Basic"] + [f"import EsLaw.Laws.{c}" for c in needed_laws]
        rlines += [
            "",
            f"namespace EsLaw.Refs.{code}",
            "",
            "def validRefs : List Ref := [",
        ]
        for idx_r, (src_art, dst_art, dst_sub, sub_idx, quote) in enumerate(refs):
            idx_expr = "none" if sub_idx is None else f"some {sub_idx}"
            comma = "," if idx_r + 1 < len(refs) else ""
            rlines.append(
                f"  {{ src := {{ art := EsLaw.{code}.{src_art['_lean_ident']}, path := \"\", idx := none }}, "
                f"dst := {{ art := EsLaw.{dst_art['law']}.{dst_art['_lean_ident']}, path := {lean_str(dst_sub)}, idx := {idx_expr} }}, "
                f"quote := {lean_str(quote[:140])} }}{comma}"
            )
        rlines += [
            "]",
            "",
            "theorem validRefs_ok : validRefs.all Ref.ok = true := by decide",
            "",
            "theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=",
            "  Ref.all_sound validRefs_ok",
            "",
            f"end EsLaw.Refs.{code}",
            "",
        ]
        (REFS_LEAN_DIR / f"{code}.lean").write_text("\n".join(rlines), encoding="utf-8")
        ref_modules.append(code)

    (ESLAW_DIR / "Refs.lean").write_text(
        "\n".join(f"import EsLaw.Refs.{c}" for c in ref_modules) + "\n", encoding="utf-8"
    )

    # Emit EsLaw/Faults/Mechanical.lean
    mlines = [
        "import EsLaw.Kernel.Fault",
        "import EsLaw.Structure",
        "",
        "/-! # Kernel-Proved Structural Faults in El Salvador Banking & Financial Law -/",
        "",
        "set_option maxRecDepth 20000",
        "set_option maxHeartbeats 1000000",
        "",
        "namespace EsLaw.Faults.Mechanical",
        "",
    ]
    fault_names = []
    for idx_f, f in enumerate(mechanical_faults):
        fname = f"f_{idx_f:03d}"
        fault_names.append((fname, "parens_chars" in f))
        if "parens_chars" in f:
            chars_lean = ", ".join(lean_char(c) for c in f["parens_chars"])
            ev_lean = f".parens [{chars_lean}]"
        else:
            ev_lean = f["evidence_lean"]
        site_q = re.sub(r"\b([A-Z0-9_]+)\.(art_[A-Za-z0-9_]+)", r"EsLaw.\1.\2", f["site_lean"])
        ev_q = re.sub(r"\b([A-Z0-9_]+)\.(art_[A-Za-z0-9_]+|index)\b", r"EsLaw.\1.\2", ev_lean)
        mlines.append(f"def {fname} : Fault := {{")
        mlines.append(f"  id := {lean_str(f['id'])},")
        mlines.append(f"  kind := .{f['kind']},")
        mlines.append(f"  site := {site_q},")
        mlines.append(f"  words := {lean_str(f['words'])},")
        mlines.append(f"  evidence := {ev_q},")
        mlines.append(f"  note := {lean_str(f['note'])}")
        mlines.append("}")
        mlines.append(f"theorem {fname}_ok : {fname}.ok = true := by decide")
        if "parens_chars" in f:
            mlines.append(f"theorem {fname}_counted : {fname}.counted := rfl")
        mlines.append("")

    all_names = ", ".join(fn for fn, _ in fault_names)
    mlines += [
        f"def faults : List Fault := [{all_names}]",
        "",
        "theorem faults_ok : faults.all Fault.ok = true := by",
        "  simp [faults" + "".join(f", {fn}_ok" for fn, _ in fault_names) + "]",
        "",
        "theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide",
        "",
        "end EsLaw.Faults.Mechanical",
        "",
    ]
    (FAULTS_LEAN_DIR / "Mechanical.lean").write_text("\n".join(mlines), encoding="utf-8")

    # Emit EsLaw/Faults/Outdated.lean
    olines = [
        "import EsLaw.Kernel.Fault",
        "import EsLaw.Structure",
        "",
        "/-! # Outdated Institutional, Repealed-Law, and Pre-Dollarization References -/",
        "",
        "namespace EsLaw.Faults.Outdated",
        "",
        "def faults : List Fault := [",
    ]
    for idx_f, f in enumerate(outdated_faults):
        comma = "," if idx_f + 1 < len(outdated_faults) else ""
        site_q = re.sub(r"\b([A-Z0-9_]+)\.(art_[A-Za-z0-9_]+)", r"EsLaw.\1.\2", f["site_lean"])
        olines.append("  {")
        olines.append(f"    id := {lean_str(f['id'])},")
        olines.append(f"    kind := .{f['kind']},")
        olines.append(f"    site := {site_q},")
        olines.append(f"    words := {lean_str(f['words'])},")
        olines.append(f"    evidence := {f['evidence_lean']},")
        olines.append(f"    note := {lean_str(f['note'])}")
        olines.append(f"  }}{comma}")
    olines += [
        "]",
        "",
        "theorem faults_ok : faults.all Fault.ok = true := by decide",
        "",
        "end EsLaw.Faults.Outdated",
        "",
    ]
    (FAULTS_LEAN_DIR / "Outdated.lean").write_text("\n".join(olines), encoding="utf-8")

    # Emit EsLaw/Faults.lean and EsLaw.lean
    (ESLAW_DIR / "Faults.lean").write_text(
        "import EsLaw.Faults.Mechanical\nimport EsLaw.Faults.Outdated\n",
        encoding="utf-8",
    )
    (ROOT / "EsLaw.lean").write_text(
        "\n".join(
            [
                "import EsLaw.Kernel.Basic",
                "import EsLaw.Kernel.Fault",
                "import EsLaw.Kernel.Norm",
                "import EsLaw.Structure",
                "import EsLaw.Refs",
                "import EsLaw.Faults",
                "import EsLaw.Semantics.BankingLogic",
                "import EsLaw.BillLint.LBArt10Repeal",
            ]
        )
        + "\n",
        encoding="utf-8",
    )

    # Export CSV and JSON summary
    all_faults = mechanical_faults + outdated_faults
    with (RESULTS_DIR / "faults.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["id", "family", "kind", "proved", "law", "art_num", "note", "words"])
        for f in all_faults:
            w.writerow(
                [
                    f["id"],
                    f["family"],
                    f["kind"],
                    "true" if f["proved"] else "false",
                    f["law"],
                    f["art_num"],
                    f["note"],
                    f["words"][:240],
                ]
            )

    by_kind = Counter(f["kind"] for f in all_faults)
    by_family = Counter(f["family"] for f in all_faults)
    by_law = Counter(f["law"] for f in all_faults)
    summary = {
        "statutes": len(statutes),
        "articles": sum(len(st["articles"]) for st in statutes.values()),
        "derogated_articles": sum(
            1 for st in statutes.values() for a in st["articles"] if a["status"] == "derogated"
        ),
        "subdivisions": sum(
            len(a["subs"]) for st in statutes.values() for a in st["articles"]
        ),
        "valid_refs_proved": total_valid_refs,
        "mechanical_faults_proved": len(mechanical_faults),
        "outdated_faults_flagged": len(outdated_faults),
        "by_family": dict(by_family),
        "by_kind": dict(by_kind),
        "by_law": dict(by_law),
    }
    (RESULTS_DIR / "summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print("=== GENERATION SUMMARY ===")
    print(json.dumps(summary, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
