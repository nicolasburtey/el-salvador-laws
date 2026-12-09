#!/usr/bin/env bash
set -euo pipefail

echo "1. Checking Lean source files (outside comments) for sorry, admit, native_decide, or custom axioms..."
python3 - <<'EOF'
import re, sys
from pathlib import Path

bad = []
paths = list(Path("EsLaw").rglob("*.lean")) + [Path("EsLaw.lean")]
if Path("EsLawNational").exists():
    paths += list(Path("EsLawNational").rglob("*.lean"))
if Path("EsLawNational.lean").exists():
    paths.append(Path("EsLawNational.lean"))
for p in sorted(paths):
    text = p.read_text(encoding="utf-8")
    # Strip block comments /- ... -/ and line comments -- ...
    stripped = re.sub(r"/-.*?-/", "", text, flags=re.S)
    stripped = re.sub(r"--[^\n]*", "", stripped)
    # Strip string literals so quoted legal text isn't checked
    stripped = re.sub(r'"(?:\\.|[^"\\])*"', '""', stripped)
    for m in re.finditer(r"\b(sorry|admit|native_decide|axiom)\b", stripped):
        bad.append((str(p), m.group(1)))

if bad:
    for f, tok in bad:
        print(f"FORBIDDEN: {f}: {tok}")
    sys.exit(1)
print("OK: Zero sorry, zero admit, zero native_decide, zero custom axioms.")
EOF

echo "2. Verifying Lean kernel axioms on core theorems..."
lake env lean --stdin <<'EOF'
import EsLaw
#print axioms EsLaw.Refs.LB.validRefs_sound
#print axioms EsLaw.Refs.LBI.validRefs_sound
#print axioms EsLaw.Faults.Mechanical.faults_ok
#print axioms EsLaw.Faults.Mechanical.faults_all_proved
#print axioms EsLaw.Semantics.lesfgd_art18_a_i_vacuous
#print axioms EsLaw.Semantics.lbi_solvent_bank_fails_lb_12pct
#print axioms EsLaw.Semantics.lpb_art3_contradicts_lb_art10
#print axioms EsLaw.Semantics.pre_dollarization_thresholds_inexact
#print axioms EsLaw.Semantics.confirmedFaults_ok
#print axioms EsLaw.BillLint.LBArt10Repeal.original_bill_fault_count
#print axioms EsLaw.BillLint.LBArt10Repeal.revised_bill_clean
EOF

if [ -f EsLawNational.lean ]; then
  echo "3. Verifying Lean kernel axioms on nationwide & domain Hohfeldian semantic theorems..."
  lake env lean --stdin <<'EOF'
import EsLawNational.Semantics.NationalConflicts
import EsLawNational.Norms.Crypto
import EsLawNational.Norms.Tax
import EsLawNational.Norms.Penal
import EsLawNational.Norms.Labor
#print axioms EsLaw.Hohfeld.correlative_involutive
#print axioms EsLaw.Hohfeld.juralConflict_symm
#print axioms EsLawNational.Semantics.doctrina_legal_threshold_conflict
#print axioms EsLawNational.Semantics.fosofamilia_art2_coverage_gap
#print axioms EsLawNational.Semantics.mype_vs_fosofamilia_classification_conflict
#print axioms EsLawNational.Semantics.datos_personales_scope_conflict
#print axioms EsLawNational.Semantics.consentimiento_informado_ontological_conflict
#print axioms EsLawNational.Semantics.codigo_penal_ip_safe_harbor_broken
#print axioms EsLawNational.Semantics.municipal_tax_penal_code_435_nonexistent
#print axioms EsLawNational.Semantics.nationalSemanticFaults_ok
#print axioms EsLawNational.Norms.Crypto.cryptoNorms_ok
#print axioms EsLawNational.Norms.Crypto.ley_bitcoin_art1_hohfeld_contradiction
#print axioms EsLawNational.Norms.Crypto.ley_bitcoin_art13_contradicts_art7_and_art12
#print axioms EsLawNational.Norms.Crypto.ley_bitcoin_art14_cites_derogated_art8
#print axioms EsLawNational.Norms.Crypto.lead_vs_bitcoin_tax_asymmetry
#print axioms EsLawNational.Norms.Tax.taxNorms_ok
#print axioms EsLawNational.Norms.Tax.lir_art37_tramo2_cliff_nonmonotonic
#print axioms EsLawNational.Norms.Tax.lir_art37_tramo3_cliff_nonmonotonic
#print axioms EsLawNational.Norms.Tax.lir_art41_corporate_cliff_nonmonotonic
#print axioms EsLawNational.Norms.Tax.lir_art37_repaired_continuous_monotonic
#print axioms EsLawNational.Norms.Penal.penalNorms_ok
#print axioms EsLawNational.Norms.Penal.cp_art66_non_necessary_accomplice_empty_interval
#print axioms EsLawNational.Norms.Penal.cp_art66_necessary_accomplice_empty_interval
#print axioms EsLawNational.Norms.Penal.cp_reform90_perpetual_sentencing_gaps
#print axioms EsLawNational.Norms.Penal.cpp_art32_prescription_bounded
#print axioms EsLawNational.Norms.Labor.laborNorms_ok
#print axioms EsLawNational.Norms.Labor.ct_art169_fuerza_mayor_conflicts_cn_art38_6
#print axioms EsLawNational.Norms.Labor.ct_art198_aguinaldo_partition_monotone
#print axioms EsLawNational.Norms.Labor.ct_art58_severance_cap_dominates_high_earners
#print axioms EsLawNational.Norms.Labor.labor_wage_bitcoin_refusal_hohfeld
EOF
fi
