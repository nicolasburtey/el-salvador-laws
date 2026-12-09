#!/usr/bin/env python3
"""
Build the static data bundles for the interactive El Salvador Law Formal Verification Explorer (docs/).

Reads verified Lean 4 sources, triage results, semantic overlap tables, and official manifests,
and emits compact JSON bundles in docs/data/ ready for GitHub Pages or local static serving.
"""

from __future__ import annotations

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DOCS_DATA = ROOT / "docs" / "data"
GITHUB_REPO = "https://github.com/nicolasburtey/el-salvador-laws"
GITHUB_BLOB = f"{GITHUB_REPO}/blob/main"


def index_lean_fault_blocks(paths: list[Path]) -> dict[str, dict]:
    """Scan Lean fault files and map fault id -> {file, start_line, end_line, theorem, snippet}."""
    result: dict[str, dict] = {}
    id_re = re.compile(r'id\s*:=\s*"([^"]+)"')
    def_re = re.compile(r'^def\s+(f_\w+)\s*:\s*Fault\s*:=')
    thm_re = re.compile(r'^theorem\s+(f_\w+_ok)\b')

    for p in paths:
        if not p.exists():
            continue
        rel = p.relative_to(ROOT).as_posix()
        lines = p.read_text(encoding="utf-8").splitlines()
        i = 0
        while i < len(lines):
            m_def = def_re.match(lines[i])
            if m_def:
                start = i
                end = i
                fid = None
                thm = None
                for j in range(i, min(i + 25, len(lines))):
                    m_id = id_re.search(lines[j])
                    if m_id:
                        fid = m_id.group(1)
                    m_thm = thm_re.match(lines[j])
                    if m_thm:
                        thm = m_thm.group(1)
                        end = j
                        break
                if fid:
                    snippet = "\n".join(lines[start : end + 1])
                    result[fid] = {
                        "file": rel,
                        "start_line": start + 1,
                        "end_line": end + 1,
                        "theorem": thm or f"{m_def.group(1)}_ok",
                        "github_url": f"{GITHUB_BLOB}/{rel}#L{start + 1}-L{end + 1}",
                        "snippet": snippet,
                    }
                i = end + 1
            else:
                i += 1
    return result


def index_lean_statute_modules() -> dict[str, dict]:
    """Map national statute code (SV_xxx / CN) -> {file, line, github_url}."""
    out: dict[str, dict] = {}
    ns_re = re.compile(r'^namespace\s+EsLawNational\.([A-Za-z0-9_]+)\b')
    for p in sorted((ROOT / "EsLawNational" / "Laws").glob("*.lean")):
        rel = p.relative_to(ROOT).as_posix()
        for idx, line in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
            m = ns_re.match(line)
            if m:
                code = m.group(1)
                out[code] = {
                    "file": rel,
                    "line": idx,
                    "github_url": f"{GITHUB_BLOB}/{rel}#L{idx}",
                }
    return out


def extract_lean_snippet(rel_path: str, start_line: int, end_line: int) -> dict:
    p = ROOT / rel_path
    lines = p.read_text(encoding="utf-8").splitlines()
    snippet = "\n".join(lines[start_line - 1 : end_line])
    return {
        "file": rel_path,
        "start_line": start_line,
        "end_line": end_line,
        "github_url": f"{GITHUB_BLOB}/{rel_path}#L{start_line}-L{end_line}",
        "snippet": snippet,
    }


def load_json(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


def build_all() -> None:
    DOCS_DATA.mkdir(parents=True, exist_ok=True)

    # 1. Load manifests & summaries
    nat_manifest = load_json(ROOT / "laws" / "national_manifest.json")
    bank_manifest = load_json(ROOT / "laws" / "manifest.json")
    nat_summary = load_json(ROOT / "results" / "national" / "summary.json")
    triage_summary = load_json(ROOT / "results" / "national" / "triage_summary.json")
    sem_summary = load_json(ROOT / "results" / "national" / "semantic_summary.json")
    bank_summary = load_json(ROOT / "results" / "summary.json")
    overlaps_raw = load_json(ROOT / "results" / "national" / "definition_overlaps.json")

    nat_by_code = {item["code"]: item for item in nat_manifest}
    bank_by_code = {item["code"]: item for item in bank_manifest}

    # 2. Index Lean proof snippets & statute locations
    nat_fault_files = sorted((ROOT / "EsLawNational" / "Faults").glob("*.lean"))
    lean_faults = index_lean_fault_blocks(
        nat_fault_files + [ROOT / "EsLaw" / "Faults" / "Mechanical.lean"]
    )
    lean_statutes = index_lean_statute_modules()

    # 3. Load national triage + faults
    triage_by_id: dict[str, dict] = {}
    with (ROOT / "results" / "national" / "triage.csv").open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            triage_by_id[row["id"]] = row

    nat_proved_faults: list[dict] = []
    nat_outdated_faults: list[dict] = []
    proved_counts_by_law: Counter[str] = Counter()
    genuine_counts_by_law: Counter[str] = Counter()
    outdated_counts_by_law: Counter[str] = Counter()

    with (ROOT / "results" / "national" / "faults.csv").open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            fid = row["id"]
            law = row["law"]
            meta = nat_by_code.get(law, {})
            proved = row["proved"].lower() == "true"
            base = {
                "id": fid,
                "suite": "national",
                "family": row["family"],
                "kind": row["kind"],
                "proved": proved,
                "materia": row["materia"],
                "law": law,
                "title": row["title"],
                "art_num": row["art_num"],
                "note": row["note"],
                "words": row["words"],
                "pdf_url": meta.get("pdf_url", ""),
                "fecha_do": meta.get("fecha_do", ""),
                "decreto": meta.get("decreto", ""),
                "statute_lean_url": lean_statutes.get(law, {}).get("github_url", ""),
            }
            if proved:
                t = triage_by_id.get(fid, {})
                verdict = t.get("verdict", "unclassified")
                base["verdict"] = verdict
                base["reason"] = t.get("reason", "")
                base["raw_evidence"] = t.get("raw_evidence", "")
                lf = lean_faults.get(fid)
                if lf:
                    base["lean"] = lf
                nat_proved_faults.append(base)
                proved_counts_by_law[law] += 1
                if verdict == "confirmed_genuine":
                    genuine_counts_by_law[law] += 1
            else:
                base["verdict"] = "outdated_flag"
                base["reason"] = "Heuristic outdated-provision check (stale institution, superseded statute, or pre-dollarization SVC figure)."
                base["raw_evidence"] = row["words"]
                nat_outdated_faults.append(base)
                outdated_counts_by_law[law] += 1

    # 4. Load banking suite faults
    banking_faults: list[dict] = []
    with (ROOT / "results" / "faults.csv").open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            fid = row["id"]
            law = row["law"]
            meta = bank_by_code.get(law, {})
            proved = row["proved"].lower() == "true"
            rec = {
                "id": fid,
                "suite": "banking",
                "family": row["family"],
                "kind": row["kind"],
                "proved": proved,
                "materia": "Bancaria (SSF Suite)",
                "law": law,
                "title": meta.get("title", law),
                "art_num": row["art_num"],
                "note": row["note"],
                "words": row["words"],
                "pdf_url": meta.get("url", ""),
                "fecha_do": meta.get("decreto", ""),
                "decreto": meta.get("decreto", ""),
                "verdict": "confirmed_genuine" if proved else "outdated_flag",
                "reason": (
                    "Verified by Lean 4 kernel against the 25-statute SSF / Asamblea banking corpus."
                    if proved
                    else "Flagged pre-dollarization colones figure, stale institution, or superseded statute in banking suite."
                ),
                "raw_evidence": row["words"],
                "statute_lean_url": f"{GITHUB_BLOB}/EsLaw/Laws/{law}.lean",
            }
            lf = lean_faults.get(fid)
            if lf:
                rec["lean"] = lf
            banking_faults.append(rec)

    # 5. Build formal semantic conflicts & interactive theorems payload
    theorems = [
        {
            "id": "thm-nat-01",
            "suite": "national",
            "name": "doctrina_legal_threshold_conflict",
            "title": "Conflicting Supreme Court Precedent Thresholds (5 vs. 3 Rulings)",
            "category": "Conflicting Definition",
            "severity": "high",
            "domains": ["Laboral", "Tributaria", "Penal", "Civil y Mercantil"],
            "statutes": [
                {"code": "SV_558816", "label": "Código de Trabajo Art. 588", "pdf_url": nat_by_code.get("SV_558816", {}).get("pdf_url", "")},
                {"code": "SV_558821", "label": "Código Tributario Art. 5", "pdf_url": nat_by_code.get("SV_558821", {}).get("pdf_url", "")},
                {"code": "SV_563879", "label": "Código Procesal Penal Art. 478", "pdf_url": nat_by_code.get("SV_563879", {}).get("pdf_url", "")},
                {"code": "SV_564928", "label": "CPCM Art. 522", "pdf_url": nat_by_code.get("SV_564928", {}).get("pdf_url", "")},
            ],
            "summary": "Código de Trabajo Art. 588 requires 5 uniform cassation rulings to form binding 'doctrina legal', whereas Tax, Criminal, and Civil/Commercial procedural codes require only 3 uniform rulings.",
            "impact": "When 3 or 4 uniform Supreme Court rulings exist, identical precedent is binding in Tax, Criminal, and Civil/Commercial litigation yet non-binding in Labor litigation.",
            "witness": "n = 4 uniform rulings: satisfies doctrinaLegalGeneral 4 (4 ≥ 3) ∧ ¬ doctrinaLegalLaboral 4 (¬ 4 ≥ 5).",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 57, 68),
            "playground": None,
        },
        {
            "id": "thm-nat-02",
            "suite": "national",
            "name": "fosofamilia_art2_coverage_gap",
            "title": "Literal (50, 51) Minimum-Wage Dead Zone in Ley FOSOFAMILIA Art. 2",
            "category": "Numeric Coverage Gap",
            "severity": "high",
            "domains": ["Economía"],
            "statutes": [
                {"code": "SV_559284", "label": "Ley FOSOFAMILIA Art. 2", "pdf_url": nat_by_code.get("SV_559284", {}).get("pdf_url", "")},
            ],
            "summary": "Ley FOSOFAMILIA Art. 2 defines microempresa as credit ≤ 50 minimum wages and pequeña empresa as credit from 51 to 112 minimum wages — omitting the entire open interval (50, 51).",
            "impact": "Any enterprise credit strictly between 50 and 51 minimum wages (e.g., 50.5 minimum wages) falls outside both statutory brackets.",
            "witness": "c = 50.5 minimum wages (505 tenths): ¬ fosofamiliaMicro 505 ∧ ¬ fosofamiliaPequena 505.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 72, 86),
            "playground": "fosofamilia",
        },
        {
            "id": "thm-nat-03",
            "suite": "national",
            "name": "mype_vs_fosofamilia_classification_conflict",
            "title": "Cross-Statute SME Classification Conflict (Ley MYPE vs. Ley FOSOFAMILIA)",
            "category": "Conflicting Definition",
            "severity": "medium",
            "domains": ["Economía"],
            "statutes": [
                {"code": "SV_683875", "label": "Ley MYPE Art. 3", "pdf_url": nat_by_code.get("SV_683875", {}).get("pdf_url", "")},
                {"code": "SV_559284", "label": "Ley FOSOFAMILIA Art. 2", "pdf_url": nat_by_code.get("SV_559284", {}).get("pdf_url", "")},
            ],
            "summary": "Ley MYPE Art. 3 classifies enterprises by annual gross sales and employee headcount, while Ley FOSOFAMILIA Art. 2 classifies purely by credit size.",
            "impact": "A 2-worker business with 40 SM annual sales taking a 60 SM equipment loan is legally a 'microempresa' under Ley MYPE yet simultaneously a 'pequeña empresa' under Ley FOSOFAMILIA.",
            "witness": "sales = 40 SM, workers = 2, credit = 60 SM.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 88, 105),
            "playground": None,
        },
        {
            "id": "thm-nat-04",
            "suite": "national",
            "name": "datos_personales_scope_conflict",
            "title": "Bidirectional Scope Conflict on 'Datos Personales' (2024 LPDP vs. Cybercrime Law)",
            "category": "Conflicting Definition",
            "severity": "high",
            "domains": ["Administrativa", "Economía", "Penal"],
            "statutes": [
                {"code": "SV_1074702", "label": "Ley de Protección de Datos Personales Art. 4 (2024)", "pdf_url": nat_by_code.get("SV_1074702", {}).get("pdf_url", "")},
                {"code": "SV_748404", "label": "Ley Especial contra Delitos Informáticos Art. 3(m)", "pdf_url": nat_by_code.get("SV_748404", {}).get("pdf_url", "")},
                {"code": "SV_736766", "label": "Ley de Firma Electrónica Art. 3(f)", "pdf_url": nat_by_code.get("SV_736766", {}).get("pdf_url", "")},
            ],
            "summary": "The 2024 LPDP covers ANY identifiable information of NATURAL persons only (public or private), while the Cybercrime Law covers PRIVATE information of ANY person (natural OR legal).",
            "impact": "Public data of individuals is protected under LPDP but outside Cybercrime Art. 3(m), whereas private corporate data is covered under Cybercrime Art. 3(m) but outside LPDP.",
            "witness": "Dual witnesses proved by rfl: {natural=true, private=false} and {natural=false, private=true}.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 110, 137),
            "playground": "datos_personales",
        },
        {
            "id": "thm-nat-05",
            "suite": "national",
            "name": "consentimiento_informado_ontological_conflict",
            "title": "3-Way Ontological Divergence on 'Consentimiento Informado' in Health Law",
            "category": "Conflicting Definition",
            "severity": "medium",
            "domains": ["Salud"],
            "statutes": [
                {"code": "SV_1010410", "label": "Ley de Trasplantes Art. 4(10)", "pdf_url": nat_by_code.get("SV_1010410", {}).get("pdf_url", "")},
                {"code": "SV_752447", "label": "Ley de Derechos de los Pacientes Art. 9(l)", "pdf_url": nat_by_code.get("SV_752447", {}).get("pdf_url", "")},
                {"code": "SV_956030", "label": "Ley Nacer con Cariño Art. 4(9)", "pdf_url": nat_by_code.get("SV_956030", {}).get("pdf_url", "")},
            ],
            "summary": "Three live Health statutes define the identical legal concept as three distinct ontologies: a volitional decision, a written document, and a continuous process (plus a drafting typo 'asignado' instead of 'firmado' in Ley Nacer con Cariño Art. 4(9)).",
            "impact": "Creates ambiguity in medical malpractice and clinical compliance over whether consent requires a specific document artifact or ongoing documented dialogue.",
            "witness": "Pairwise inequality across all 3 ontologies proved via decide.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 141, 157),
            "playground": None,
        },
        {
            "id": "thm-nat-06",
            "suite": "national",
            "name": "codigo_penal_ip_safe_harbor_broken",
            "title": "Broken Criminal Safe-Harbor in Código Penal Arts. 227-A & 227-B",
            "category": "Broken Criminal Safe-Harbor",
            "severity": "critical",
            "domains": ["Penal", "Registral"],
            "statutes": [
                {"code": "SV_558819", "label": "Código Penal Arts. 227-A & 227-B", "pdf_url": nat_by_code.get("SV_558819", {}).get("pdf_url", "")},
                {"code": "SV_1064283", "label": "Ley de Propiedad Intelectual (2024)", "pdf_url": nat_by_code.get("SV_1064283", {}).get("pdf_url", "")},
            ],
            "summary": "Código Penal Arts. 227-A & 227-B carve out felony safe-harbor exceptions by citing Arts. 85-D and 85-E of the repealed IP Law. Proved directly against the 2024 Ley de Propiedad Intelectual index: neither 85-D nor 85-E exists.",
            "impact": "Criminal statutory defenses for legitimate technical/archival circumvention now point to nonexistent article numbers in the live 2024 IP statute.",
            "witness": "SV_1064283.bindex.hasNum \"85-D\" = false ∧ SV_1064283.bindex.hasNum \"85-E\" = false.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 161, 167),
            "playground": None,
        },
        {
            "id": "thm-nat-07",
            "suite": "national",
            "name": "municipal_tax_penal_code_435_nonexistent",
            "title": "Live Municipal Tax Laws Pointing to Nonexistent Penal Code Art. 435",
            "category": "Dangling Criminal Penalty",
            "severity": "high",
            "domains": ["Tributaria", "Penal"],
            "statutes": [
                {"code": "SV_558819", "label": "Código Penal (1998, max Art. 409)", "pdf_url": nat_by_code.get("SV_558819", {}).get("pdf_url", "")},
            ],
            "summary": "Multiple live municipal tax statutes (e.g., Chirilagua Art. 29, Santa Rosa de Lima Art. 30) sanction tax offenses via 'Art. 435 del Código Penal', a provision from the repealed 1973 Penal Code. The current 1998 Penal Code ends at Art. 409.",
            "impact": "Criminal penalty remissions in municipal tax statutes fail nullum crimen / legality checks by citing an article number beyond the end of the Penal Code.",
            "witness": "SV_558819.bindex.hasNum \"409\" = true ∧ SV_558819.bindex.hasNum \"435\" = false.",
            "lean": extract_lean_snippet("EsLawNational/Semantics/NationalConflicts.lean", 169, 176),
            "playground": None,
        },
        {
            "id": "thm-bank-01",
            "suite": "banking",
            "name": "lesfgd_art18_a_i_vacuous",
            "title": "Mathematically Vacuous Bank Recovery Trigger in LESFGD Art. 18(a)(i)",
            "category": "Impossible / Vacuous Rule",
            "severity": "critical",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LESFGD", "label": "LESFGD Art. 18(a)(i) (2024/2025)", "pdf_url": bank_by_code.get("LESFGD", {}).get("url", "")},
            ],
            "summary": "LESFGD Art. 18(a)(i) triggers bank recovery when 'fondo patrimonial REQUERIDO / activos ponderados < mínimo requerido'. Because required capital is by definition ≥ minimum required, this inequality is mathematically FALSE for every bank in the universe.",
            "impact": "Read literally, the primary capital-adequacy recovery trigger in El Salvador's newest systemic stability statute can never fire; it omitted substituting actual 'fondo patrimonial'.",
            "witness": "∀ rwa pasivos minCap minPct : Nat, ¬ (100 * requiredFondoPatrimonial ... < minPct * rwa).",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 53, 76),
            "playground": "banking_solvency",
        },
        {
            "id": "thm-bank-02",
            "suite": "banking",
            "name": "lbi_solvent_bank_fails_lb_12pct",
            "title": "Solvency Regime Divergence: Investment Banks (8%) vs. Commercial Banks (12%)",
            "category": "Prudential Invariant",
            "severity": "medium",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LBI", "label": "Ley de Bancos de Inversión Art. 24 (2025)", "pdf_url": bank_by_code.get("LBI", {}).get("url", "")},
                {"code": "LB", "label": "Ley de Bancos Art. 41", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
            ],
            "summary": "Proves existence of a well-capitalized Investment Bank under the Aug 2025 LBI Art. 24 ($50M capital, 10% RWA ratio, 8.33% leverage) that fails the 12% RWA floor of Ley de Bancos Art. 41.",
            "impact": "Quantifies the exact 400 bps prudential gap during the 3-year startup window of Investment Banks.",
            "witness": "FP = $50M, RWA = $500M (10%), Pasivos = $600M (8.33%).",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 78, 93),
            "playground": "banking_solvency",
        },
        {
            "id": "thm-bank-03",
            "suite": "banking",
            "name": "lb_art41_leverage_dominates_rwa",
            "title": "7% Leverage Floor Dominance Theorem in Ley de Bancos Art. 41",
            "category": "Prudential Invariant",
            "severity": "info",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LB", "label": "Ley de Bancos Art. 41", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
            ],
            "summary": "Whenever a commercial bank's risk-weighted assets are ≤ 7/12 (58.33%) of total liabilities (e.g., high sovereign/BCR 0%-weighted holdings), satisfying the 7% leverage floor mathematically guarantees the 12% RWA ratio.",
            "impact": "Identifies the exact balance-sheet boundary where the leverage constraint becomes strictly binding over Basel-style RWA weighting.",
            "witness": "12 * RWA ≤ 7 * Pasivos ∧ 100 * FP ≥ 7 * Pasivos → 100 * FP ≥ 12 * RWA.",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 95, 103),
            "playground": None,
        },
        {
            "id": "thm-bank-04",
            "suite": "banking",
            "name": "lb_art197_max_exposure_needs_10pct_fp_collateral",
            "title": "Single-Borrower Lending Limit & Collateral Invariant (LB Art. 197)",
            "category": "Prudential Invariant",
            "severity": "info",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LB", "label": "Ley de Bancos Art. 197", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
            ],
            "summary": "Proves that under LB Art. 197, any single-borrower exposure exceeding 15% of Fondo Patrimonial requires strictly positive eligible collateral, and at the 25% ceiling collateral must cover at least 10% of Fondo Patrimonial.",
            "impact": "Formal machine-checked compliance invariant for credit concentration supervision.",
            "witness": "lbArt197Compliant fp exp col ∧ 100 * exp = 25 * fp → 100 * col ≥ 10 * fp.",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 110, 132),
            "playground": None,
        },
        {
            "id": "thm-bank-05",
            "suite": "banking",
            "name": "lpb_art3_contradicts_lb_art10",
            "title": "Direct Normative Contradiction: LPB Art. 3 (5% Cap) vs. LB Art. 10 (≥51%)",
            "category": "Normative Contradiction",
            "severity": "high",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LPB", "label": "Ley de Privatización de Bancos Art. 3", "pdf_url": bank_by_code.get("LPB", {}).get("url", "")},
                {"code": "LB", "label": "Ley de Bancos Art. 10", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
            ],
            "summary": "LPB Art. 3 — still listed as active law on SSF's official portal — caps any single shareholder at 5% of bank shares, directly contradicting LB Art. 10's ≥51% qualifying bank ownership structure.",
            "impact": "Demonstrates an unrepealed statutory contradiction on the banking regulator's own live portal.",
            "witness": "∀ pct : Nat, ¬ (lpbArt3Allowed pct ∧ lbArt10MajoritySingleOwner pct).",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 136, 152),
            "playground": None,
        },
        {
            "id": "thm-bank-06",
            "suite": "banking",
            "name": "pre_dollarization_thresholds_inexact",
            "title": "Pre-Dollarization Colones Figures Never Convert to Exact USD Cents",
            "category": "Arithmetic Inconsistency",
            "severity": "medium",
            "domains": ["Bancaria", "Tributaria"],
            "statutes": [
                {"code": "LIM", "label": "Ley de Integración Monetaria Art. 1 (₡8.75 = $1)", "pdf_url": bank_by_code.get("LIM", {}).get("url", "")},
                {"code": "LB", "label": "Ley de Bancos Arts. 36, 56(j), 188", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
            ],
            "summary": "Because LIM Art. 1 fixes USD/SVC at 8.75 = 35/4 (prime factor 7), none of the power-of-10 colones thresholds still printed in live laws (₡100M, ₡25M, ₡1M, ₡20k) equals an exact integer number of USD cents.",
            "impact": "Over 502 live nationwide statutory provisions still quote colones thresholds that produce infinite repeating decimals in USD.",
            "witness": "₡100,000,000 = US$11,428,571.428571... (exactUsdCents = false).",
            "lean": extract_lean_snippet("EsLaw/Semantics/BankingLogic.lean", 156, 173),
            "playground": None,
        },
        {
            "id": "thm-bill-01",
            "suite": "bill_lint",
            "name": "original_bill_fault_count & revised_bill_clean",
            "title": "Live Legislative Bill Linter: March 2026 Repeal of Ley de Bancos Art. 10",
            "category": "Bill Linting (Verified Live)",
            "severity": "critical",
            "domains": ["Bancaria"],
            "statutes": [
                {"code": "LB", "label": "Ley de Bancos Arts. 10, 13, 189", "pdf_url": bank_by_code.get("LB", {}).get("url", "")},
                {"code": "LBCSAC", "label": "Ley de Bancos Cooperativos Art. 157", "pdf_url": bank_by_code.get("LBCSAC", {}).get("url", "")},
            ],
            "summary": "Models the real March 2026 legislative repeal of LB Art. 10. Without conforming edits, Lean's linter flags 4 broken references across LB & LBCSAC — which CENDOC's live 2026 consolidated PDF later confirmed occurred in reality! Adding 4 conforming edits proves lintBill revisedBill = [].",
            "impact": "Shows how a Lean 4 statutory CI check prevents broken cross-references before legislative enactment.",
            "witness": "(lintBill originalBill).length = 4; lintBill revisedBill = [].",
            "lean": extract_lean_snippet("EsLaw/BillLint/LBArt10Repeal.lean", 124, 133),
            "playground": "bill_lint",
        },
    ]

    # 6. Build overlaps payload (compact, sorted by interestingness & statute count)
    overlaps = []
    # Highlight our formally analyzed terms first, then sort by statute_count desc
    featured_terms = {
        "datos personales",
        "doctrina legal",
        "consentimiento informado",
        "mora",
        "licencia",
        "control",
        "usuario",
        "agencia",
        "acto administrativo",
        "documento electronico",
        "titular",
        "prevencion",
    }
    for item in overlaps_raw:
        defs = []
        seen_laws = set()
        for d in item["definitions"]:
            key = (d["law"], d["art_num"])
            if key in seen_laws:
                continue
            seen_laws.add(key)
            meta = nat_by_code.get(d["law"], {})
            defs.append({
                "law": d["law"],
                "title": d["title"],
                "materia": d["materia"],
                "art_num": d["art_num"],
                "definition": d["definition"],
                "style": d.get("style", ""),
                "pdf_url": meta.get("pdf_url", ""),
            })
        overlaps.append({
            "term": item["norm_term"],
            "statute_count": item["statute_count"],
            "materias": item["materias"],
            "featured": item["norm_term"] in featured_terms,
            "definitions": defs,
        })

    # 7. Build searchable 1,055-statute catalog
    statutes = []
    for item in nat_manifest:
        code = item["code"]
        if code not in lean_statutes and proved_counts_by_law[code] == 0:
            # Still include all 1,066 downloaded statutes, marking whether modeled in Lean
            modeled = False
        else:
            modeled = True
        statutes.append({
            "code": code,
            "title": item["title"],
            "materia": item["materia"],
            "tipo_origen": item.get("tipo_origen", ""),
            "fecha_do": item.get("fecha_do", ""),
            "decreto": item.get("decreto", ""),
            "pdf_url": item.get("pdf_url", ""),
            "modeled": modeled,
            "lean_url": lean_statutes.get(code, {}).get("github_url", ""),
            "proved_faults": proved_counts_by_law[code],
            "genuine_faults": genuine_counts_by_law[code],
            "outdated_faults": outdated_counts_by_law[code],
        })

    # 8. Build overview payload
    overview = {
        "generated_note": "Built from Lean 4.35.0 verified El Salvador statutory corpus (0 sorry, 0 native_decide, 0 custom axioms).",
        "github_repo": GITHUB_REPO,
        "kpis": {
            "statutes_modeled": nat_summary["statutes_modeled"],
            "statutes_downloaded": len(nat_manifest),
            "domains": nat_summary["domains"],
            "lean_shards": nat_summary["lean_shards"],
            "articles": nat_summary["articles"],
            "derogated_articles": nat_summary["derogated_articles"],
            "subdivisions": nat_summary["subdivisions"],
            "valid_refs_proved": nat_summary["valid_refs_proved"],
            "mechanical_faults_proved": nat_summary["mechanical_faults_proved"],
            "confirmed_genuine": triage_summary["by_verdict"]["confirmed_genuine"],
            "official_compilation_defect": triage_summary["by_verdict"]["official_compilation_defect"],
            "multi_section_or_bundle": triage_summary["by_verdict"]["multi_section_or_bundle"],
            "parser_artifact": triage_summary["by_verdict"]["parser_artifact"],
            "outdated_flagged": nat_summary["outdated_faults_flagged"],
            "definitions_extracted": sem_summary["total_definitions_extracted"],
            "overlapping_terms": sem_summary["terms_defined_in_multiple_statutes"],
            "formal_theorems": len(theorems),
            "banking_statutes": bank_summary["statutes"],
            "banking_proved_faults": bank_summary["mechanical_faults_proved"],
            "banking_valid_refs": bank_summary["valid_refs_proved"],
            "lake_jobs": 213,
        },
        "triage_by_verdict": triage_summary["by_verdict"],
        "triage_by_kind_and_verdict": triage_summary["by_kind_and_verdict"],
        "confirmed_genuine_by_materia": triage_summary["confirmed_genuine_by_materia"],
        "proved_by_materia": nat_summary["proved_by_materia"],
        "outdated_by_kind": {
            k: nat_summary["by_kind"][k]
            for k in ("preDollarizationFigure", "supersededLawRef", "staleInstitution")
        },
    }

    # Write JSON bundles
    def write_json(name: str, obj) -> None:
        path = DOCS_DATA / name
        text = json.dumps(obj, ensure_ascii=False, separators=(",", ":"))
        path.write_text(text, encoding="utf-8")
        print(f"Wrote {path.relative_to(ROOT)} ({len(text) / 1024:.1f} KB)")

    write_json("overview.json", overview)
    write_json("faults_national_proved.json", nat_proved_faults)
    write_json("faults_national_outdated.json", nat_outdated_faults)
    write_json("faults_banking.json", banking_faults)
    write_json("semantics.json", theorems)
    write_json("overlaps.json", overlaps)
    write_json("statutes.json", statutes)


if __name__ == "__main__":
    build_all()
