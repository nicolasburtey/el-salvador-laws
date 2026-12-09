#!/usr/bin/env python3
"""Generate domain-sharded Lean 4 modules for the ENTIRE national corpus of El Salvador.

Architecture (designed for fast parallel `lake build` across 1,000+ statutes / 40,000+ articles):
  - EsLawNational/Laws/<Shard>.lean     (BucketIndex + Art defs, ~600-1200 articles per shard)
  - EsLawNational/Refs/<Shard>.lean     (validRefs + kernel-proved `validRefs_ok` & `validRefs_sound`)
  - EsLawNational/Faults/<Shard>.lean   (kernel-proved structural faults + `faults_ok`, `faults_all_proved`)
  - EsLawNational/Outdated.lean         (summary of stale-institution, repealed-law, pre-dollarization refs)
  - EsLawNational.lean                  (root import)
  - results/national/faults.csv, summary.json, by_domain.json, top_statutes.json
"""

from __future__ import annotations

import csv
import hashlib
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD_LAWS = ROOT / "build" / "national" / "laws"
NAT_LEAN = ROOT / "EsLawNational"
RESULTS_DIR = ROOT / "results" / "national"

ALPHA_NO_ENYE = "abcdefghijklmnopqrstuvwxyz"
SHARD_ART_TARGET = 1200

# Nationwide outdated institutions, repealed major codes/laws, and pre-dollarization colones
STALE_PATTERNS: list[tuple[str, re.Pattern[str], str, str]] = [
    (
        "supersededLawRef",
        re.compile(r"\bC[óo]digo\s+de\s+Procedimientos\s+Civiles\b", re.I),
        "Código de Procedimientos Civiles (1881)",
        "Repealed by Código Procesal Civil y Mercantil (2010)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+Procedimientos\s+Mercantiles\b", re.I),
        "Ley de Procedimientos Mercantiles (1973)",
        "Repealed by Código Procesal Civil y Mercantil (2010)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+Casaci[óo]n\b", re.I),
        "Ley de Casación (1953)",
        "Repealed by Código Procesal Civil y Mercantil (2010)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+la\s+Jurisdicci[óo]n\s+Contencioso\s+Administrativa\b", re.I),
        "Ley de la Jurisdicción Contencioso Administrativa (1978 — check vs 2017 LJCA)",
        "Replaced by new LJCA (D.L. 760/2017)",
    ),
    (
        "staleInstitution",
        re.compile(r"\bSuperintendencia\s+de\s+Valores\b", re.I),
        "Superintendencia de Valores",
        "Merged into SSF (LSRSF D.L. 592/2011)",
    ),
    (
        "staleInstitution",
        re.compile(r"\bSuperintendencia\s+de\s+Pensiones\b", re.I),
        "Superintendencia de Pensiones",
        "Merged into SSF (LSRSF D.L. 592/2011)",
    ),
    (
        "staleInstitution",
        re.compile(r"\bPolic[íi]a\s+de\s+Hacienda\b|\bGuardia\s+Nacional\b|\bPolic[íi]a\s+Nacional\b(?!\s+Civil)", re.I),
        "Pre-1992 security body (Guardia Nacional / Policía de Hacienda / Policía Nacional)",
        "Dissolved by 1992 Peace Accords; replaced by Policía Nacional Civil (PNC)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Org[aá]nica\s+de\s+la\s+Superintendencia\s+del\s+Sistema\s+Financiero\b", re.I),
        "Ley Orgánica de la SSF (D.L. 628/1990)",
        "Repealed by LSRSF Art. 121 (2011)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+Bancos\s+y\s+Financieras\b", re.I),
        "Ley de Bancos y Financieras (D.L. 765/1991)",
        "Repealed by Ley de Bancos (1999)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+Contra\s+el\s+Lavado\s+de\s+Dinero\s+y\s+de\s+Activos\b", re.I),
        "Ley Contra el Lavado de Dinero y de Activos (1998)",
        "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    ),
    (
        "supersededLawRef",
        re.compile(r"\bLey\s+de\s+Adquisiciones\s+y\s+Contrataciones\s+de\s+la\s+Administraci[óo]n\s+P[úu]blica\b|\bLACAP\b", re.I),
        "LACAP (Ley de Adquisiciones y Contrataciones de la Administración Pública, 2000)",
        "Repealed by Ley de Compras Públicas (LCP, D.L. 652/2023)",
    ),
    (
        "preDollarizationFigure",
        re.compile(r"\b(?:\d[\d,\.]*\s+)?(?:millones\s+de\s+|mil\s+)?colones\b", re.I),
        "Monetary amount denominated in Colones (SVC)",
        "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    ),
]


def bucket_key_py(s: str) -> int:
    """Exact mirror of EsLaw.bucketKey in Lean 4."""
    acc = 0
    for ch in s:
        acc = (acc * 31 + ord(ch)) % 64
    return acc


def lean_str(s: str) -> str:
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "").replace("\t", " ")
    return f'"{s}"'


def lean_ident(num: str) -> str:
    return "art_" + re.sub(r"[^A-Za-z0-9_]", "_", num)


def status_lean(st: str) -> str:
    return {
        "inForce": ".inForce",
        "derogated": ".derogated",
        "reserved": ".reserved",
        "transitorio": ".transitorio",
    }.get(st, ".unknown")


def fault_id(kind: str, site_id: str, extra: str) -> str:
    h = hashlib.sha256(f"{kind}|{site_id}|{extra}".encode("utf-8")).hexdigest()[:12]
    return f"sv-{h}"


def main() -> int:
    for sub in ("Laws", "Refs", "Faults"):
        d = NAT_LEAN / sub
        d.mkdir(parents=True, exist_ok=True)
        # Clean stale generated files from previous runs
        for old in d.glob("*.lean"):
            old.unlink()
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)

    # Load all parsed statutes that have >= 1 article
    statutes: dict[str, dict] = {}
    for p in sorted(BUILD_LAWS.glob("*.json")):
        d = json.loads(p.read_text(encoding="utf-8"))
        if d.get("article_count", 0) > 0:
            statutes[d["code"]] = d

    print(f"Loaded {len(statutes)} parsed national statutes with articles.")

    # Assign each statute to a shard by domain_slug (chunking huge domains to ~SHARD_ART_TARGET arts)
    by_domain: dict[str, list[dict]] = defaultdict(list)
    for code, st in sorted(statutes.items()):
        by_domain[st["domain_slug"]].append(st)

    shards: dict[str, list[dict]] = {}
    law_to_shard: dict[str, str] = {}

    for dom, sts in sorted(by_domain.items()):
        sts.sort(key=lambda x: x["code"])
        total_dom_arts = sum(len(s["articles"]) for s in sts)
        if total_dom_arts <= SHARD_ART_TARGET * 1.4:
            shard_name = dom
            shards[shard_name] = sts
            for s in sts:
                law_to_shard[s["code"]] = shard_name
        else:
            part = 1
            cur: list[dict] = []
            cur_arts = 0
            for s in sts:
                n = len(s["articles"])
                if cur and cur_arts + n > SHARD_ART_TARGET:
                    sname = f"{dom}_{part}"
                    shards[sname] = cur
                    for x in cur:
                        law_to_shard[x["code"]] = sname
                    part += 1
                    cur = []
                    cur_arts = 0
                cur.append(s)
                cur_arts += n
            if cur:
                sname = f"{dom}_{part}"
                shards[sname] = cur
                for x in cur:
                    law_to_shard[x["code"]] = sname

    print(f"Organized into {len(shards)} balanced Lean shards across {len(by_domain)} legal domains.")

    # Build global article lookup & duplicate counters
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

    # 1) Emit EsLawNational/Laws/<Shard>.lean
    for sname, sts in sorted(shards.items()):
        lines = [
            "import EsLaw.Kernel.Basic",
            "",
            f"/-! # El Salvador National Statutes — Shard `{sname}` ({len(sts)} statutes) -/",
            "",
            "open EsLaw",
            "",
        ]
        for st in sts:
            code = st["code"]
            lines.append(f"namespace EsLawNational.{code}")
            # Build 64-bucket index
            bmap: dict[int, list[str]] = defaultdict(list)
            for a in st["articles"]:
                bmap[bucket_key_py(a["num"])].append(a["num"])
            b_entries = []
            for k in sorted(bmap):
                vals = ", ".join(lean_str(x) for x in bmap[k])
                b_entries.append(f"({k}, [{vals}])")
            lines.append("def bindex : BucketIndex := {")
            lines.append(f"  law := {lean_str(code)},")
            lines.append(f"  title := {lean_str(st['title'][:100])},")
            lines.append(f"  buckets := [{', '.join(b_entries)}]")
            lines.append("}")
            for ident, art in law_art_defs[code]:
                subs_items = ", ".join(
                    f"({lean_str(s['path'])}, {status_lean(s['status'])})" for s in art["subs"]
                )
                lines.append(
                    f"def {ident} : Art := {{ law := {lean_str(code)}, num := {lean_str(art['num'])}, "
                    f"id := {lean_str(art['id'])}, status := {status_lean(art['status'])}, subs := [{subs_items}] }}"
                )
            lines.append(f"end EsLawNational.{code}")
            lines.append("")
        (NAT_LEAN / "Laws" / f"{sname}.lean").write_text("\n".join(lines), encoding="utf-8")

    # 2) Run nationwide structural & cross-reference checks, grouped by shard
    valid_refs_by_shard: dict[str, list[tuple[dict, dict, str, int | None, str]]] = defaultdict(list)
    faults_by_shard: dict[str, list[dict]] = defaultdict(list)
    all_faults: list[dict] = []
    outdated_rows: list[dict] = []

    for code, st in sorted(statutes.items()):
        sname = law_to_shard[code]
        title = st["title"]
        materia = st["materia"]

        # Skip pure amending decrees (titles starting with "REFORMA..." / "DECRETO QUE REFORMA...")
        # from numbering-gap and duplicate-article checks because they only contain Art. 1, Art. 2...
        is_amendment_title = bool(re.match(r"^(?:REFORMAS?\s+A|DECRETO\s+(?:QUE\s+)?REFORMA)", title, re.I))

        # (a) Duplicate articles (flag only when a statute has >= 5 articles and same number repeats)
        if not is_amendment_title:
            seen_dup: set[str] = set()
            for ident, art in law_art_defs[code]:
                num = art["num"]
                if law_num_counts[code][num] >= 2 and num not in seen_dup:
                    seen_dup.add(num)
                    f = {
                        "id": fault_id("duplicateArticle", f"{code}/{num}", "dup"),
                        "kind": "duplicateArticle",
                        "family": "numbering",
                        "proved": True,
                        "law": code,
                        "title": title,
                        "materia": materia,
                        "shard": sname,
                        "art_num": num,
                        "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                        "words": f"Art. {num} appears {law_num_counts[code][num]} times in {title[:80]}",
                        "evidence_lean": f".duplicateBucketArt {lean_str(num)} EsLawNational.{code}.bindex",
                        "note": f"Duplicate article Art. {num} in {title[:80]} ({code})",
                        "needed_shards": {sname},
                    }
                    faults_by_shard[sname].append(f)
                    all_faults.append(f)

            # (b) Integer article gaps (N and N+2 exist, N+1 missing)
            int_nums = sorted({int(a["num"]) for a in st["articles"] if a["num"].isdigit()})
            int_set = set(int_nums)
            for n in int_nums:
                if (n + 1) not in int_set and (n + 2) in int_set:
                    art_n = art_lookup[(code, str(n))]
                    f = {
                        "id": fault_id("articleGap", f"{code}/{n}", f"skip-{n+1}"),
                        "kind": "articleGap",
                        "family": "numbering",
                        "proved": True,
                        "law": code,
                        "title": title,
                        "materia": materia,
                        "shard": sname,
                        "art_num": str(n),
                        "site_lean": f"{{ art := EsLawNational.{code}.{art_n['_lean_ident']}, path := \"\", idx := none }}",
                        "words": f"Art. {n} is followed by Art. {n+2}; Art. {n+1} is missing",
                        "evidence_lean": f".bucketArtGap EsLawNational.{code}.bindex {lean_str(str(n))} {lean_str(str(n+1))} {lean_str(str(n+2))}",
                        "note": f"Skipped Art. {n+1} between Art. {n} and Art. {n+2} in {title[:80]} ({code})",
                        "needed_shards": {sname},
                    }
                    faults_by_shard[sname].append(f)
                    all_faults.append(f)

        # (c) Subdivision gaps (literales) & Cross-references & Outdated checks
        for ident, art in law_art_defs[code]:
            if art["status"] == "derogated":
                continue

            # Literal gaps
            lits = [s["label"] for s in art["subs"] if s["kind"] == "lit"]
            if len(lits) >= 2 and len(lits) == len(set(lits)):
                lit_set = set(lits)
                for idx_c in range(len(ALPHA_NO_ENYE) - 2):
                    b, sk, af = ALPHA_NO_ENYE[idx_c], ALPHA_NO_ENYE[idx_c + 1], ALPHA_NO_ENYE[idx_c + 2]
                    if b in lit_set and sk not in lit_set and af in lit_set:
                        f = {
                            "id": fault_id("subdivisionGap", art["id"], f"lit:{sk}"),
                            "kind": "subdivisionGap",
                            "family": "numbering",
                            "proved": True,
                            "law": code,
                            "title": title,
                            "materia": materia,
                            "shard": sname,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                            "words": f"Art. {art['num']} has literal {b}) and {af}) but skips literal {sk})",
                            "evidence_lean": f".subGap EsLawNational.{code}.{ident} {lean_str('lit:' + b)} {lean_str('lit:' + sk)} {lean_str('lit:' + af)}",
                            "note": f"Skipped literal {sk}) between {b}) and {af}) in {title[:70]} Art. {art['num']}",
                            "needed_shards": {sname},
                        }
                        faults_by_shard[sname].append(f)
                        all_faults.append(f)

            # Cross-references
            for ref in art["refs"]:
                dst_law = ref["dst_law"]
                dst_num = ref["dst_num"]
                dst_sub = ref["dst_sub"]
                quote = ref["quote"]
                if dst_law not in statutes:
                    continue
                dst_shard = law_to_shard[dst_law]
                dst_title = statutes[dst_law]["title"]
                dst_art = art_lookup.get((dst_law, dst_num))

                if dst_art is None:
                    f = {
                        "id": fault_id("danglingRef", art["id"], f"{dst_law}/{dst_num}"),
                        "kind": "danglingRef",
                        "family": "reference",
                        "proved": True,
                        "law": code,
                        "title": title,
                        "materia": materia,
                        "shard": sname,
                        "art_num": art["num"],
                        "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                        "words": quote,
                        "evidence_lean": f".notInBucket {lean_str(dst_num)} EsLawNational.{dst_law}.bindex",
                        "note": f"{title[:50]} Art. {art['num']} cites {dst_title[:50]} Art. {dst_num} (missing)",
                        "needed_shards": {sname, dst_shard},
                    }
                    faults_by_shard[sname].append(f)
                    all_faults.append(f)
                    continue

                if dst_art["status"] == "derogated":
                    f = {
                        "id": fault_id("refToDerogated", art["id"], f"{dst_law}/{dst_num}"),
                        "kind": "refToDerogated",
                        "family": "reference",
                        "proved": True,
                        "law": code,
                        "title": title,
                        "materia": materia,
                        "shard": sname,
                        "art_num": art["num"],
                        "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                        "words": quote,
                        "evidence_lean": f".inactive EsLawNational.{dst_law}.{dst_art['_lean_ident']} \"\"",
                        "note": f"{title[:50]} Art. {art['num']} cites derogated {dst_title[:50]} Art. {dst_num}",
                        "needed_shards": {sname, dst_shard},
                    }
                    faults_by_shard[sname].append(f)
                    all_faults.append(f)
                    continue

                if dst_sub:
                    sub_idx = dst_art["_sub_idx"].get(dst_sub)
                    if sub_idx is None:
                        f = {
                            "id": fault_id("danglingRef", art["id"], f"{dst_law}/{dst_num}/{dst_sub}"),
                            "kind": "danglingRef",
                            "family": "reference",
                            "proved": True,
                            "law": code,
                            "title": title,
                            "materia": materia,
                            "shard": sname,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                            "words": quote,
                            "evidence_lean": f".missingSub EsLawNational.{dst_law}.{dst_art['_lean_ident']} {lean_str(dst_sub)}",
                            "note": f"{title[:50]} Art. {art['num']} cites missing {dst_sub} of {dst_title[:50]} Art. {dst_num}",
                            "needed_shards": {sname, dst_shard},
                        }
                        faults_by_shard[sname].append(f)
                        all_faults.append(f)
                        continue
                    if dst_art["subs"][sub_idx]["status"] == "derogated":
                        f = {
                            "id": fault_id("refToDerogated", art["id"], f"{dst_law}/{dst_num}/{dst_sub}"),
                            "kind": "refToDerogated",
                            "family": "reference",
                            "proved": True,
                            "law": code,
                            "title": title,
                            "materia": materia,
                            "shard": sname,
                            "art_num": art["num"],
                            "site_lean": f"{{ art := EsLawNational.{code}.{ident}, path := \"\", idx := none }}",
                            "words": quote,
                            "evidence_lean": f".inactive EsLawNational.{dst_law}.{dst_art['_lean_ident']} {lean_str(dst_sub)}",
                            "note": f"{title[:50]} Art. {art['num']} cites derogated {dst_sub} of {dst_title[:50]} Art. {dst_num}",
                            "needed_shards": {sname, dst_shard},
                        }
                        faults_by_shard[sname].append(f)
                        all_faults.append(f)
                        continue
                    valid_refs_by_shard[sname].append((art, dst_art, dst_sub, sub_idx, quote))
                else:
                    valid_refs_by_shard[sname].append((art, dst_art, "", None, quote))

            # Outdated checks (skip explicit repealing/transitional clauses & Ley de Integracion Monetaria for colones)
            txt = art["text"]
            if not re.search(r"\b(?:der[oó]gase|der[oó]ganse|cuando\s+en\s+otras\s+(?:leyes|disposiciones))\b", txt[:260], re.I):
                for kind, pat, entity, replacement in STALE_PATTERNS:
                    if kind == "preDollarizationFigure" and "INTEGRACION MONETARIA" in title.upper():
                        continue
                    m = pat.search(txt)
                    if m:
                        s_i = max(0, m.start() - 35)
                        e_i = min(len(txt), m.end() + 55)
                        snippet = re.sub(r"\s+", " ", txt[s_i:e_i]).strip()
                        outdated_rows.append(
                            {
                                "id": fault_id(kind, art["id"], entity),
                                "kind": kind,
                                "family": "outdated",
                                "proved": False,
                                "law": code,
                                "title": title,
                                "materia": materia,
                                "art_num": art["num"],
                                "note": f"{title[:55]} Art. {art['num']} cites {entity} ({replacement})",
                                "words": snippet[:200],
                            }
                        )

    # 3) Emit EsLawNational/Refs/<Shard>.lean
    ref_shards = []
    total_valid_refs = 0
    for sname in sorted(shards):
        refs = valid_refs_by_shard[sname]
        total_valid_refs += len(refs)
        needed = sorted({sname} | {law_to_shard[dst["law"]] for _, dst, _, _, _ in refs})
        rlines = ["import EsLaw.Kernel.Basic"] + [f"import EsLawNational.Laws.{s}" for s in needed]
        rlines += [
            "",
            "open EsLaw",
            "",
            f"namespace EsLawNational.Refs.{sname}",
            "",
            "set_option maxRecDepth 20000",
            "set_option maxHeartbeats 1000000",
            "",
        ]
        # Chunk refs into batches of 150 so `by decide` is blazingly fast even for huge shards!
        batch_names = []
        for b_idx in range(0, max(1, len(refs)), 150):
            batch = refs[b_idx : b_idx + 150]
            bname = f"batch_{b_idx // 150}"
            batch_names.append(bname)
            rlines.append(f"def {bname} : List Ref := [")
            for idx_r, (src_art, dst_art, dst_sub, sub_idx, quote) in enumerate(batch):
                idx_expr = "none" if sub_idx is None else f"some {sub_idx}"
                comma = "," if idx_r + 1 < len(batch) else ""
                rlines.append(
                    f"  {{ src := {{ art := EsLawNational.{src_art['law']}.{src_art['_lean_ident']}, path := \"\", idx := none }}, "
                    f"dst := {{ art := EsLawNational.{dst_art['law']}.{dst_art['_lean_ident']}, path := {lean_str(dst_sub)}, idx := {idx_expr} }}, "
                    f"quote := {lean_str(quote[:120])} }}{comma}"
                )
            rlines.append("]")
            rlines.append(f"theorem {bname}_ok : {bname}.all Ref.ok = true := by decide")
            rlines.append("")

        rlines += [
            f"def validRefs : List Ref := {' ++ '.join(batch_names)}",
            "",
            "theorem validRefs_ok : validRefs.all Ref.ok = true := by",
            "  simp [validRefs" + "".join(f", {bn}_ok" for bn in batch_names) + "]",
            "",
            "theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=",
            "  Ref.all_sound validRefs_ok",
            "",
            f"end EsLawNational.Refs.{sname}",
            "",
        ]
        (NAT_LEAN / "Refs" / f"{sname}.lean").write_text("\n".join(rlines), encoding="utf-8")
        ref_shards.append(sname)

    # 4) Emit EsLawNational/Faults/<Shard>.lean
    fault_shards = []
    for sname in sorted(shards):
        flist = faults_by_shard[sname]
        needed = sorted({sname} | {ns for f in flist for ns in f["needed_shards"]})
        flines = ["import EsLaw.Kernel.Fault"] + [f"import EsLawNational.Laws.{s}" for s in needed]
        flines += [
            "",
            "open EsLaw",
            "",
            f"namespace EsLawNational.Faults.{sname}",
            "",
            "set_option maxRecDepth 20000",
            "set_option maxHeartbeats 1000000",
            "",
        ]
        fnames = []
        for idx_f, f in enumerate(flist):
            fn = f"f_{idx_f:04d}"
            fnames.append(fn)
            flines.append(f"def {fn} : Fault := {{")
            flines.append(f"  id := {lean_str(f['id'])},")
            flines.append(f"  kind := .{f['kind']},")
            flines.append(f"  site := {f['site_lean']},")
            flines.append(f"  words := {lean_str(f['words'][:180])},")
            flines.append(f"  evidence := {f['evidence_lean']},")
            flines.append(f"  note := {lean_str(f['note'][:180])}")
            flines.append("}")
            flines.append(f"theorem {fn}_ok : {fn}.ok = true := by decide")
            flines.append("")

        flines += [
            f"def faults : List Fault := [{', '.join(fnames)}]",
            "",
            "theorem faults_ok : faults.all Fault.ok = true := by",
            "  simp [faults" + "".join(f", {fn}_ok" for fn in fnames) + "]",
            "",
            "theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide",
            "",
            f"end EsLawNational.Faults.{sname}",
            "",
        ]
        (NAT_LEAN / "Faults" / f"{sname}.lean").write_text("\n".join(flines), encoding="utf-8")
        fault_shards.append(sname)

    # 5) Emit EsLawNational.lean root module
    root_lines = (
        ["import EsLaw.Kernel.Basic", "import EsLaw.Kernel.Fault"]
        + [f"import EsLawNational.Laws.{s}" for s in sorted(shards)]
        + [f"import EsLawNational.Refs.{s}" for s in ref_shards]
        + [f"import EsLawNational.Faults.{s}" for s in fault_shards]
        + ["import EsLawNational.Semantics.NationalConflicts"]
    )
    (ROOT / "EsLawNational.lean").write_text("\n".join(root_lines) + "\n", encoding="utf-8")

    # 6) Export CSV & JSON summaries
    combined = all_faults + outdated_rows
    with (RESULTS_DIR / "faults.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["id", "family", "kind", "proved", "materia", "law", "title", "art_num", "note", "words"])
        for f in combined:
            w.writerow(
                [
                    f["id"],
                    f["family"],
                    f["kind"],
                    "true" if f["proved"] else "false",
                    f["materia"],
                    f["law"],
                    f["title"][:120],
                    f["art_num"],
                    f["note"][:220],
                    f["words"][:220],
                ]
            )

    by_kind = Counter(f["kind"] for f in combined)
    by_family = Counter(f["family"] for f in combined)
    by_materia = Counter(f["materia"] for f in combined)
    proved_by_kind = Counter(f["kind"] for f in all_faults)
    proved_by_materia = Counter(f["materia"] for f in all_faults)
    proved_by_statute = Counter((f["law"], f["title"]) for f in all_faults)

    summary = {
        "statutes_modeled": len(statutes),
        "domains": len(by_domain),
        "lean_shards": len(shards),
        "articles": sum(len(s["articles"]) for s in statutes.values()),
        "derogated_articles": sum(1 for s in statutes.values() for a in s["articles"] if a["status"] == "derogated"),
        "subdivisions": sum(len(a["subs"]) for s in statutes.values() for a in s["articles"]),
        "valid_refs_proved": total_valid_refs,
        "mechanical_faults_proved": len(all_faults),
        "outdated_faults_flagged": len(outdated_rows),
        "proved_by_kind": dict(proved_by_kind),
        "by_family": dict(by_family),
        "by_kind": dict(by_kind),
        "proved_by_materia": dict(proved_by_materia.most_common()),
        "all_by_materia": dict(by_materia.most_common()),
        "top_statutes_proved_faults": [
            {"code": c, "title": t, "faults": n} for (c, t), n in proved_by_statute.most_common(30)
        ],
    }
    (RESULTS_DIR / "summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print("\n=== NATIONWIDE LEAN GENERATION SUMMARY ===")
    print(json.dumps({k: v for k, v in summary.items() if k != "top_statutes_proved_faults"}, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
