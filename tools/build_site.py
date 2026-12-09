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
        # --- Crypto & Digital Assets (Hohfeldian Norm Formalization) ---
        {
            "id": "thm-crypto-01",
            "suite": "crypto",
            "name": "ley_bitcoin_art1_hohfeld_contradiction",
            "title": "Internal Hohfeldian Contradiction in Reformed Ley Bitcoin Art. 1 (Jan 2025)",
            "category": "Hohfeldian Jural Opposite",
            "severity": "critical",
            "domains": ["Economía", "Crypto"],
            "statutes": [
                {"code": "SV_947699", "label": "Ley Bitcoin Art. 1 (D.L. 199, Jan 29, 2025)", "pdf_url": nat_by_code.get("SV_947699", {}).get("pdf_url", "")},
            ],
            "summary": "D.L. 199 (Jan 29, 2025) amended Ley Bitcoin Art. 1 to state 'poder liberatorio ilimitado, con aceptación voluntaria' in a single sentence. In Hohfeld's jural algebra, unlimited liberatory power confers a unilateral Power on the debtor (Liability on creditor), while voluntary acceptance confers an Immunity on the creditor — exact jural opposites.",
            "impact": "Proves a structural contradiction inside the core operative clause of El Salvador's reformed Bitcoin Law.",
            "witness": "juralConflict lbArt1LiberatoryPower lbArt1VoluntaryImmunity = true (correlative .power = .liability = opposite .immunity).",
            "lean": extract_lean_snippet("EsLawNational/Norms/Crypto.lean", 132, 139),
            "playground": None,
        },
        {
            "id": "thm-crypto-02",
            "suite": "crypto",
            "name": "ley_bitcoin_art13_contradicts_art7_and_art12",
            "title": "Unamended Ley Bitcoin Art. 13 Contradicts Reformed Arts. 7 & 12",
            "category": "Hohfeldian Conflict",
            "severity": "high",
            "domains": ["Economía", "Crypto"],
            "statutes": [
                {"code": "SV_947699", "label": "Ley Bitcoin Arts. 7, 12, 13", "pdf_url": nat_by_code.get("SV_947699", {}).get("pdf_url", "")},
            ],
            "summary": "Unamended Art. 13 permits ALL pre-Sept-2021 USD obligations to be paid in Bitcoin, whereas Jan 2025 reformed Art. 7 strictly restricts Bitcoin acceptance to natural persons and 100%-private legal entities (excluding State and mixed public-private entities).",
            "impact": "Debts owed to State or mixed public-private creditors predating Sept 2021 are simultaneously payable in BTC under Art. 13 and barred from BTC acceptance under Arts. 7 & 12.",
            "witness": "CreditorType.stateEntity: payableInBitcoinArt13 true = true ∧ mayAcceptBitcoinArt7 .stateEntity = false.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Crypto.lean", 151, 168),
            "playground": None,
        },
        {
            "id": "thm-crypto-03",
            "suite": "crypto",
            "name": "ley_bitcoin_art14_cites_derogated_art8",
            "title": "Ley Bitcoin Art. 14 Still Mandates BANDESAL Convertibility for Repealed Art. 8",
            "category": "Broken Post-Reform Citation",
            "severity": "high",
            "domains": ["Economía", "Crypto"],
            "statutes": [
                {"code": "SV_947699", "label": "Ley Bitcoin Arts. 8 (DEROGADO) & 14", "pdf_url": nat_by_code.get("SV_947699", {}).get("pdf_url", "")},
                {"code": "SV_956426", "label": "Ley de Creación del Fideicomiso Bitcoin (Vigente)", "pdf_url": nat_by_code.get("SV_956426", {}).get("pdf_url", "")},
            ],
            "summary": "Proved directly against CENDOC's live 2026 SV_947699 index: D.L. 199 (Jan 29, 2025) repealed Arts. 4, 8, and 9, yet left Art. 14 active — still obligating the State via BANDESAL to guarantee instant BTC→USD convertibility for 'las alternativas provistas por el Estado mencionadas en el artículo 8'.",
            "impact": "Leaves both Ley Bitcoin Art. 14 and the entire FIDEBITCOIN statute (SV_956426) anchored to a repealed State wallet mandate.",
            "witness": "SV_947699.art_14.status = .inForce ∧ SV_947699.art_8.status = .derogated.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Crypto.lean", 170, 179),
            "playground": None,
        },
        {
            "id": "thm-crypto-04",
            "suite": "crypto",
            "name": "lead_vs_bitcoin_tax_asymmetry",
            "title": "Tax Asymmetry: LEAD Art. 36(b) Digital Assets vs. Ley Bitcoin Art. 5",
            "category": "Tax & Regulatory Asymmetry",
            "severity": "medium",
            "domains": ["Economía", "Tributaria", "Crypto"],
            "statutes": [
                {"code": "SV_1004943", "label": "Ley de Emisión de Activos Digitales (LEAD) Arts. 4(b) & 36(b)", "pdf_url": nat_by_code.get("SV_1004943", {}).get("pdf_url", "")},
                {"code": "SV_947699", "label": "Ley Bitcoin Art. 5", "pdf_url": nat_by_code.get("SV_947699", {}).get("pdf_url", "")},
            ],
            "summary": "Non-legal-tender digital assets under LEAD Art. 36(b) enjoy explicit exemption from capital gains, ordinary income ('renta ordinaria'), and IVA, while LEAD Art. 4(b) carves legal-tender goods/services Bitcoin exchange out of LEAD, leaving only Ley Bitcoin Art. 5's capital-gains exemption.",
            "impact": "Creates a counterintuitive statutory asymmetry where regulated alt-tokens enjoy broader explicit tax immunities than Bitcoin in commercial exchanges.",
            "witness": "exemptOrdinaryIncome: LEAD = true, Bitcoin payment = false; exemptIVA: LEAD = true, Bitcoin payment = false.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Crypto.lean", 193, 210),
            "playground": None,
        },
        # --- Tax Law (Hohfeldian & Exact Cent-Level Arithmetic Proofs) ---
        {
            "id": "thm-tax-01",
            "suite": "tax",
            "name": "lir_art37_tramo2_cliff_nonmonotonic",
            "title": "2025 Income Tax Cliff in LIR Art. 37 (Tramo I→II): +$0.01 Gross Costs $212.12 Tax!",
            "category": "Non-Monotonic Tax Cliff",
            "severity": "critical",
            "domains": ["Tributaria"],
            "statutes": [
                {"code": "SV_559356", "label": "Ley de Impuesto sobre la Renta Art. 37 (D.L. 293, Apr 30, 2025)", "pdf_url": nat_by_code.get("SV_559356", {}).get("pdf_url", "")},
            ],
            "summary": "On April 30, 2025, D.L. 293 raised the personal income tax exemption in LIR Art. 37 from $4,064.00 to $6,600.00 — but forgot to zero out Tramo II's pre-2025 $212.12 fixed quota ('cuota fija'). Earning $0.01 more ($6,600.00 → $6,600.01) raises tax from $0.00 to $212.12!",
            "impact": "Creates a 2,121,200% marginal tax cliff where earning 1 cent more slashes net take-home pay by $212.11.",
            "witness": "afterTax($6,600.00) = $6,600.00 > afterTax($6,600.01) = $6,387.89 (-$212.11).",
            "lean": extract_lean_snippet("EsLawNational/Norms/Tax.lean", 97, 121),
            "playground": "tax_cliff",
        },
        {
            "id": "thm-tax-02",
            "suite": "tax",
            "name": "lir_art37_tramo3_cliff_nonmonotonic",
            "title": "Second 2025 Tax Cliff in LIR Art. 37 (Tramo II→III): +$0.01 Gross Costs $253.60 Tax!",
            "category": "Non-Monotonic Tax Cliff",
            "severity": "critical",
            "domains": ["Tributaria"],
            "statutes": [
                {"code": "SV_559356", "label": "Ley de Impuesto sobre la Renta Art. 37 (D.L. 293, Apr 30, 2025)", "pdf_url": nat_by_code.get("SV_559356", {}).get("pdf_url", "")},
            ],
            "summary": "D.L. 293 also left Tramo III's $720.00 fixed quota unadjusted after shifting Tramo II's base from $4,064 to $6,600. At $9,142.86, tax is $466.40; at $9,142.87, tax jumps instantaneously to $720.00.",
            "impact": "Earning 1 extra cent at $9,142.86 reduces a Salvadoran worker's net after-tax income by $253.59 (a 2,535,900% marginal cliff).",
            "witness": "tax($9,142.86) = $466.40 vs tax($9,142.87) = $720.00; net drops by $253.59.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Tax.lean", 122, 131),
            "playground": "tax_cliff",
        },
        {
            "id": "thm-tax-03",
            "suite": "tax",
            "name": "lir_art41_corporate_cliff_nonmonotonic",
            "title": "$7,500 Corporate Tax Notch Cliff in LIR Art. 41 at $150,000.01",
            "category": "Non-Monotonic Tax Cliff",
            "severity": "high",
            "domains": ["Tributaria"],
            "statutes": [
                {"code": "SV_559356", "label": "Ley de Impuesto sobre la Renta Art. 41", "pdf_url": nat_by_code.get("SV_559356", {}).get("pdf_url", "")},
            ],
            "summary": "LIR Art. 41 taxes corporate income ≤ $150,000 at 25% ($37,500), but flips the ENTIRE taxable income — not just the excess — to 30% ($45,000) at $150,000.01.",
            "impact": "Earning $0.01 of extra profit above $150,000 destroys $7,499.99 of after-tax corporate profit (75,000,000% marginal rate).",
            "witness": "corpAfterTax($150,000.00) = $112,500.00 > corpAfterTax($150,000.01) = $105,000.01.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Tax.lean", 137, 155),
            "playground": "tax_cliff",
        },
        {
            "id": "thm-tax-04",
            "suite": "tax",
            "name": "lir_art37_repaired_continuous_monotonic",
            "title": "Constructive Legislative Fix: Repaired LIR Art. 37 Proved Globally Monotone",
            "category": "Verified Legislative Patch",
            "severity": "info",
            "domains": ["Tributaria"],
            "statutes": [
                {"code": "SV_559356", "label": "Ley de Impuesto sobre la Renta Art. 37 (Proposed Patch)", "pdf_url": nat_by_code.get("SV_559356", {}).get("pdf_url", "")},
            ],
            "summary": "Keeping D.L. 293's exact brackets ($6,600 / $9,142.86 / $22,857.14) and marginal rates (0% / 10% / 20% / 30%) while correcting the three fixed quotas to ($0.00, $254.28, $2,997.14) is formally proved in Lean 4 to restore global after-tax monotonicity for EVERY income pair x ≤ y.",
            "impact": "Provides an exact, machine-checked drop-in legislative patch to eliminate both D.L. 293 cliffs.",
            "witness": "∀ x y : Nat, x ≤ y → lirArt37RepairedAfterTax x ≤ lirArt37RepairedAfterTax y.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Tax.lean", 164, 184),
            "playground": "tax_cliff",
        },
        # --- Penal Law (Hohfeldian & Sentencing Interval Proofs) ---
        {
            "id": "thm-penal-01",
            "suite": "penal",
            "name": "cp_art66_non_necessary_accomplice_empty_interval",
            "title": "Empty Sentencing Interval [min, max/2] in Código Penal Art. 66 (68 Live Crimes!)",
            "category": "Impossible / Empty Penalty Interval",
            "severity": "critical",
            "domains": ["Penal"],
            "statutes": [
                {"code": "SV_558819", "label": "Código Penal Arts. 66, 161, 166, 207", "pdf_url": nat_by_code.get("SV_558819", {}).get("pdf_url", "")},
            ],
            "summary": "Código Penal Art. 66 mandates that non-necessary accomplices (Art. 36(2)) receive a sentence between the statutory minimum and half the maximum ([min, max/2]). Whenever max < 2·min — true for 68 live Penal Code offenses (e.g., Art. 161 Agresión Sexual 10–15 yr → [10, 7.5]) — the interval is mathematically empty (∅).",
            "impact": "No real or integer sentence satisfies the statutory formula on 68 live Salvadoran criminal offenses.",
            "witness": "∀ minM maxM, maxM < 2 * minM → ∀ s, ¬ (minM ≤ s ∧ 2 * s ≤ maxM).",
            "lean": extract_lean_snippet("EsLawNational/Norms/Penal.lean", 112, 136),
            "playground": "penal_art66",
        },
        {
            "id": "thm-penal-02",
            "suite": "penal",
            "name": "cp_art66_necessary_accomplice_empty_interval",
            "title": "Empty Sentencing Interval [min, 2/3·max] EVEN for Necessary Accomplices (10 Live Crimes!)",
            "category": "Impossible / Empty Penalty Interval",
            "severity": "critical",
            "domains": ["Penal"],
            "statutes": [
                {"code": "SV_558819", "label": "Código Penal Arts. 66, 207 (Hurto), 325 (Peculado), 346", "pdf_url": nat_by_code.get("SV_558819", {}).get("pdf_url", "")},
            ],
            "summary": "Whenever 2·max < 3·min — holding for 10 live Penal Code offenses including Art. 325 Peculado (12–15 yr → [12, 10]), Art. 207 Hurto (6–8 yr → [6, 5.33]), and Art. 346 Armas de Guerra (15–20 yr → [15, 13.33]) — EVEN the necessary-accomplice interval [min, 2/3·max] is mathematically empty!",
            "impact": "Sentencing courts cannot obey the literal text of Art. 66 for either necessary or non-necessary accomplices in Peculado, Hurto, and Weapons offenses.",
            "witness": "Art. 325 Peculado (144–180 mo): ∀ s, ¬ (144 ≤ s ∧ 3 * s ≤ 360).",
            "lean": extract_lean_snippet("EsLawNational/Norms/Penal.lean", 140, 155),
            "playground": "penal_art66",
        },
        {
            "id": "thm-penal-03",
            "suite": "penal",
            "name": "cp_reform90_perpetual_sentencing_gaps",
            "title": "2026 Reform (90) Left Life-Imprisonment Sentencing Undefined in Arts. 66 & 69",
            "category": "Statutory Omission (Nulla Poena)",
            "severity": "high",
            "domains": ["Penal", "Constitucional"],
            "statutes": [
                {"code": "SV_558819", "label": "Código Penal Arts. 66, 68, 69, 92-B, 128 (Reform 90)", "pdf_url": nat_by_code.get("SV_558819", {}).get("pdf_url", "")},
                {"code": "CN", "label": "Constitución Art. 27 (May 2026 Reform 32)", "pdf_url": nat_by_code.get("CN", {}).get("pdf_url", "")},
            ],
            "summary": "2026 Reform (90) introduced prisión perpetua (no finite min/max) and patched Art. 68 (attempt via Art. 92-B) and Art. 66 for necessary accomplices only — completely omitting rules for non-necessary accomplices (Art. 66 / Art. 36(2)) and avoidable mistake of law (Art. 69, '1/3 of min to 1/3 of max').",
            "impact": "Leaves judges without a statutory formula for non-necessary accomplices or avoidable-mistake defenses on homicide and rape charges.",
            "witness": "art66NonNecessaryAccomplicePenalty (.perpetual 360) = none ∧ art69AvoidableMistakePenalty (.perpetual 360) = none.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Penal.lean", 162, 188),
            "playground": "penal_art66",
        },
        {
            "id": "thm-penal-04",
            "suite": "penal",
            "name": "cpp_art32_prescription_bounded",
            "title": "Soundness Invariant: Criminal Statute of Limitations Strictly Bounded in [3, 15] Years",
            "category": "Soundness Invariant",
            "severity": "info",
            "domains": ["Penal"],
            "statutes": [
                {"code": "SV_563879", "label": "Código Procesal Penal Art. 32(1)", "pdf_url": nat_by_code.get("SV_563879", {}).get("pdf_url", "")},
            ],
            "summary": "Proves that under CPP Art. 32(1), for every finite-imprisonment offense, the statutory prescription period is cleanly clamped within [3, 15] years.",
            "impact": "Machine-checked procedural immunity bound verified for all natural-number maximum prison terms.",
            "witness": "∀ maxPrisonYears : Nat, 3 ≤ cppArt32PrescriptionYears maxPrisonYears ≤ 15.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Penal.lean", 192, 203),
            "playground": None,
        },
        # --- Labor Law (Hohfeldian Constitutional & Statutory Proofs) ---
        {
            "id": "thm-labor-01",
            "suite": "labor",
            "name": "ct_art169_fuerza_mayor_conflicts_cn_art38_6",
            "title": "Constitutional vs. Labor Code Conflict on Fuerza Mayor Overtime Surcharge",
            "category": "Hohfeldian Constitutional Conflict",
            "severity": "high",
            "domains": ["Laboral", "Constitucional"],
            "statutes": [
                {"code": "CN", "label": "Constitución Art. 38 ord. 6º", "pdf_url": nat_by_code.get("CN", {}).get("pdf_url", "")},
                {"code": "SV_558816", "label": "Código de Trabajo Art. 169", "pdf_url": nat_by_code.get("SV_558816", {}).get("pdf_url", "")},
            ],
            "summary": "Constitución Art. 38 ord. 6º exempts fuerza mayor from daily hour caps while unconditionally commanding that overtime be paid with a surcharge ('Las horas extraordinarias... serán remunerados con recargo'). Código de Trabajo Art. 169 para 2 strips that surcharge ('se remunerarán solamente con salario básico').",
            "impact": "Proves a direct Hohfeldian ClaimRight-vs-Privilege collision between the Constitution and the Labor Code.",
            "witness": "juralConflict cnArt38OvertimeSurchargeRight ctArt169FuerzaMayorNoSurcharge = true.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Labor.lean", 147, 154),
            "playground": None,
        },
        {
            "id": "thm-labor-02",
            "suite": "labor",
            "name": "ct_art198_aguinaldo_partition_monotone",
            "title": "Positive Soundness Invariant: Aguinaldo Tenure Brackets Are Gap-Free & Monotone",
            "category": "Soundness Invariant",
            "severity": "info",
            "domains": ["Laboral"],
            "statutes": [
                {"code": "SV_558816", "label": "Código de Trabajo Arts. 197, 198 & 200", "pdf_url": nat_by_code.get("SV_558816", {}).get("pdf_url", "")},
            ],
            "summary": "Unlike Ley FOSOFAMILIA Art. 2's (50, 51) dead zone, Código de Trabajo Art. 198's Aguinaldo scale ([1, 3) → 15d, [3, 10) → 19d, ≥ 10 → 21d) is formally proved exhaustive, disjoint, and globally monotone.",
            "impact": "Demonstrates formal verification confirming well-drafted statutory brackets as well as catching broken ones.",
            "witness": "∀ y1 y2, y1 ≤ y2 → aguinaldoDays y1 ≤ aguinaldoDays y2.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Labor.lean", 160, 176),
            "playground": None,
        },
        {
            "id": "thm-labor-03",
            "suite": "labor",
            "name": "ct_art58_severance_cap_dominates_high_earners",
            "title": "4× Minimum-Wage Severance Cap Dominance in Código de Trabajo Art. 58",
            "category": "Statutory Cap Invariant",
            "severity": "medium",
            "domains": ["Laboral"],
            "statutes": [
                {"code": "SV_558816", "label": "Código de Trabajo Art. 58", "pdf_url": nat_by_code.get("SV_558816", {}).get("pdf_url", "")},
            ],
            "summary": "Proves that for every worker earning > 4× the legal minimum daily wage with ≥ 1 year of tenure, Art. 58's 4× salary cap strictly dominates and reduces severance below the general '30 days of basic salary per year' entitlement.",
            "impact": "Formalizes the exact statutory ceiling governing severance liabilities across Salvadoran employment contracts.",
            "witness": "∀ d m y, y ≥ 1 → d > 4*m → ctArt58CappedSeverance d m y < uncappedSeverance d y.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Labor.lean", 182, 206),
            "playground": None,
        },
        {
            "id": "thm-labor-04",
            "suite": "labor",
            "name": "labor_wage_bitcoin_refusal_hohfeld",
            "title": "Cross-Domain Labor × Crypto Conflict: Employers Cannot Force Wages in Bitcoin",
            "category": "Hohfeldian Cross-Domain Conflict",
            "severity": "high",
            "domains": ["Laboral", "Economía", "Crypto"],
            "statutes": [
                {"code": "SV_558816", "label": "Código de Trabajo Art. 120", "pdf_url": nat_by_code.get("SV_558816", {}).get("pdf_url", "")},
                {"code": "SV_947699", "label": "Ley Bitcoin Arts. 1 & 7 (Jan 2025 Reform)", "pdf_url": nat_by_code.get("SV_947699", {}).get("pdf_url", "")},
                {"code": "CN", "label": "Constitución Art. 38 ord. 4º", "pdf_url": nat_by_code.get("CN", {}).get("pdf_url", "")},
            ],
            "summary": "Although CN Art. 38(4) and CT Art. 120 require wages to be paid in 'moneda de curso legal' and Ley Bitcoin Art. 1 still calls Bitcoin 'curso legal', reformed Art. 7 grants every natural person (worker) a Hohfeldian Immunity against involuntary Bitcoin acceptance.",
            "impact": "Any employer claim of unilateral power to pay wages in Bitcoin triggers a formal Hohfeldian juralConflict against the worker's statutory immunity.",
            "witness": "juralConflict employerClaimedBitcoinWagePower lbArt7WorkerBitcoinImmunity = true.",
            "lean": extract_lean_snippet("EsLawNational/Norms/Labor.lean", 208, 214),
            "playground": None,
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
            "lake_jobs": 218,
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
