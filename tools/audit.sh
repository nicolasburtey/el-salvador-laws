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
