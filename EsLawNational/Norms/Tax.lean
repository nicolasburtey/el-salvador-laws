import EsLaw.Kernel.Basic
import EsLaw.Kernel.Norm
import EsLaw.Kernel.Hohfeld
import EsLawNational.Laws.Tributaria_1

/-!
# Hohfeldian & Arithmetic Formalization: El Salvador Tax Law (*Tributaria*)

Formalizes core fiscal duties/powers and proves **exact cent-level arithmetic defects**
in El Salvador's live Tax Code and Income Tax Law:
- **Ley de Impuesto sobre la Renta — LIR** (`SV_559356`, as reformed by **D.L. No. 293, April 30, 2025**)
- **Código Tributario** (`SV_558821`, D.L. 230/2000)
- **Ley de IVA** (`SV_559349`, D.L. 296/1992)

### Headline Formal Findings (Exact Integer-Cent Proofs)
1. **`lir_art37_tramo2_cliff_nonmonotonic`**: D.L. 293 (Apr 30, 2025) raised the personal income
   tax exemption in `LIR Art. 37` from `$4,064.00` to `$6,600.00`, **forgetting to zero Tramo II's
   `$212.12` fixed quota (`cuota fija`)**. Earning `$0.01` more (`$6,600.00 → $6,600.01`) raises tax
   by **`+$212.12`**, slashing net take-home income by **`$212.11`** (a 2,121,200% marginal cliff!).
2. **`lir_art37_tramo3_cliff_nonmonotonic`**: D.L. 293 also left Tramo III's `$720.00` fixed quota
   unchanged, so earning `$0.01` more at `$9,142.86 → $9,142.87` jumps tax from **`$466.40` to
   `$720.00`**, cutting net income by **`$253.59`**!
3. **`lir_art41_corporate_cliff_nonmonotonic`**: Under `LIR Art. 41`, exceeding `$150,000.00` by
   `$0.01` flips the *entire* corporate taxable income from 25% (`$37,500.00`) to 30% (`$45,000.00`),
   destroying **`$7,499.99`** of net profit!
4. **`lir_art37_repaired_continuous_monotonic`**: Constructive legislative fix proving that updating
   the `Art. 37` fixed quotas to `($0.00, $254.29, $2,997.14)` restores global after-tax monotonicity
   for **every** taxable income `x ≤ y`!

All theorems compile cleanly with zero `sorry`, zero `native_decide`, and standard axioms only.
-/

namespace EsLawNational.Norms.Tax

open EsLaw
open EsLaw.Hohfeld

/-! ## 1. Hohfeldian Fiscal Norm Registry -/

def lirArt37PersonalDuty : HohfeldNorm := {
  id := "sv-hoh-tax-001",
  loc := { art := EsLawNational.SV_559356.art_37, path := "", idx := none },
  holder := "DomiciledNaturalPerson",
  counterparty := "DGII_Hacienda",
  pos := .duty,
  act := "pay_personal_income_tax_per_art37_table",
  quote := "El Impuesto sobre la Renta para las personas naturales, sucesiones y fideicomisos domiciliados, se calculará de conformidad a la tabla"
}

def lirArt41CorporateDuty : HohfeldNorm := {
  id := "sv-hoh-tax-002",
  loc := { art := EsLawNational.SV_559356.art_41, path := "", idx := none },
  holder := "LegalEntityTaxpayer",
  counterparty := "DGII_Hacienda",
  pos := .duty,
  act := "pay_corporate_income_tax_25_or_30_pct",
  quote := "calcularán su impuesto aplicando a su renta imponible la tasa del treinta por ciento (30%); se exceptúan los sujetos pasivos que hayan obtenido rentas gravadas menores o iguales a ciento cincuenta mil dólares (US$150,000), los cuales aplicarán la tasa del veinticinco por ciento (25%)."
}

def ivaArt54RateDuty : HohfeldNorm := {
  id := "sv-hoh-tax-003",
  loc := { art := EsLawNational.SV_559349.art_54, path := "", idx := none },
  holder := "IVATaxpayer",
  counterparty := "DGII_Hacienda",
  pos := .duty,
  act := "collect_and_remit_13pct_iva",
  quote := "La tasa del impuesto es el trece por ciento aplicable sobre la base imponible."
}

def ctArt5DoctrinaLegalRight : HohfeldNorm := {
  id := "sv-hoh-tax-004",
  loc := { art := EsLawNational.SV_558821.art_5, path := "", idx := none },
  holder := "Taxpayer",
  counterparty := "TaxTribunal",
  pos := .claimRight,
  act := "invoke_binding_doctrina_legal_after_3_rulings",
  quote := "doctrina legal"
}

def taxNorms : List HohfeldNorm := [
  lirArt37PersonalDuty,
  lirArt41CorporateDuty,
  ivaArt54RateDuty,
  ctArt5DoctrinaLegalRight
]

theorem taxNorms_ok : taxNorms.all HohfeldNorm.ok = true := by decide

/-! ## 2. Exact Integer-Cent Arithmetic Model of `LIR Art. 37` (Enacted D.L. 293, April 30, 2025) -/

/-- Enacted personal income tax in exact USD cents (`660000 = $6,600.00`) per live `LIR Art. 37`
    (as reformed by D.L. No. 293, April 30, 2025, D.O. No. 79, Tomo 447):
    - Tramo I   (`≤ $6,600.00`):  `$0.00` (EXENTO)
    - Tramo II  (`$6,600.01 .. $9,142.86`):  `10% * (income - $6,600.00) + $212.12`
    - Tramo III (`$9,142.87 .. $22,857.14`): `20% * (income - $9,142.86) + $720.00`
    - Tramo IV  (`≥ $22,857.15`): `30% * (income - $22,857.14) + $3,462.86` -/
def lirArt37EnactedTax (cents : Nat) : Nat :=
  if cents ≤ 660000 then
    0
  else if cents ≤ 914286 then
    (10 * (cents - 660000)) / 100 + 21212
  else if cents ≤ 2285714 then
    (20 * (cents - 914286)) / 100 + 72000
  else
    (30 * (cents - 2285714)) / 100 + 346286

/-- Net after-tax personal income in USD cents under enacted `LIR Art. 37`. -/
def lirArt37EnactedAfterTax (cents : Nat) : Nat :=
  cents - lirArt37EnactedTax cents

/-- **THEOREM 5 (`LIR Art. 37` Tramo I → II Cliff: `+$0.01` Gross = `-$212.11` Net!)**:
    Earning 1 extra cent at `$6,600.00 → $6,600.01` triggers the forgotten `$212.12` fixed quota,
    violating after-tax monotonicity by `$212.11`. -/
theorem lir_art37_tramo2_cliff_nonmonotonic :
    lirArt37EnactedTax 660000 = 0 ∧
    lirArt37EnactedTax 660001 = 21212 ∧
    lirArt37EnactedAfterTax 660000 = 660000 ∧
    lirArt37EnactedAfterTax 660001 = 638789 ∧
    lirArt37EnactedAfterTax 660001 < lirArt37EnactedAfterTax 660000 := by
  decide

/-- **THEOREM 6 (`LIR Art. 37` Tramo II → III Cliff: `+$0.01` Gross = `-$253.59` Net!)**:
    At the top of Tramo II (`$9,142.86`), tax is `$466.40`; at `$9,142.87` (Tramo III), tax jumps
    to `$720.00` because D.L. 293 failed to reduce Tramo III's pre-2025 fixed quota. -/
theorem lir_art37_tramo3_cliff_nonmonotonic :
    lirArt37EnactedTax 914286 = 46640 ∧
    lirArt37EnactedTax 914287 = 72000 ∧
    lirArt37EnactedAfterTax 914287 + 25359 = lirArt37EnactedAfterTax 914286 ∧
    lirArt37EnactedAfterTax 914287 < lirArt37EnactedAfterTax 914286 := by
  decide

/-! ## 3. Corporate Income Tax Cliff (`LIR Art. 41`) -/

/-- Enacted corporate income tax in exact USD cents per `LIR Art. 41`:
    - `≤ $150,000.00`: 25% of taxable income
    - `> $150,000.00`: 30% of ENTIRE taxable income (not merely the excess!). -/
def lirArt41CorpTax (cents : Nat) : Nat :=
  if cents ≤ 15000000 then
    (25 * cents) / 100
  else
    (30 * cents) / 100

def lirArt41CorpAfterTax (cents : Nat) : Nat :=
  cents - lirArt41CorpTax cents

/-- **THEOREM 7 (`LIR Art. 41` Corporate Notch Cliff: `+$0.01` Profit = `-$7,499.99` Net Profit!)**:
    A company with `$150,000.01` taxable profit pays `$45,000.00` vs `$37,500.00` at `$150,000.00`,
    strictly destroying `$7,499.99` of after-tax earnings. -/
theorem lir_art41_corporate_cliff_nonmonotonic :
    lirArt41CorpTax 15000000 = 3750000 ∧
    lirArt41CorpTax 15000001 = 4500000 ∧
    lirArt41CorpAfterTax 15000001 + 749999 = lirArt41CorpAfterTax 15000000 ∧
    lirArt41CorpAfterTax 15000001 < lirArt41CorpAfterTax 15000000 := by
  decide

/-! ## 4. Constructive Legislative Fix for `LIR Art. 37` (Proved Globally Monotone!) -/

/-- Repaired continuous `LIR Art. 37` schedule (in USD cents) keeping the exact D.L. 293 brackets
    (`$6,600.00`, `$9,142.86`, `$22,857.14`) and marginal rates (`0%`, `10%`, `20%`, `30%`),
    with mathematically continuous fixed quotas:
    - Tramo II fixed quota:  `$0.00` (was `$212.12`)
    - Tramo III fixed quota: `$254.28` (`10% * ($9,142.86 - $6,600.00)`, was `$720.00`)
    - Tramo IV fixed quota:  `$2,997.14` (`$254.28 + 20% * ($22,857.14 - $9,142.86)`, was `$3,462.86`). -/
def lirArt37RepairedTax (cents : Nat) : Nat :=
  if cents ≤ 660000 then
    0
  else if cents ≤ 914286 then
    (10 * (cents - 660000)) / 100
  else if cents ≤ 2285714 then
    (20 * (cents - 914286)) / 100 + 25428
  else
    (30 * (cents - 2285714)) / 100 + 299714

def lirArt37RepairedAfterTax (cents : Nat) : Nat :=
  cents - lirArt37RepairedTax cents

/-- **THEOREM 8 (Constructive Fix Proof: Repaired `LIR Art. 37` Is Globally After-Tax Monotone!)**:
    For EVERY pair of incomes `x ≤ y`, earning more gross income NEVER reduces net after-tax
    income under the repaired fixed quotas `($0.00, $254.28, $2,997.14)`. -/
theorem lir_art37_repaired_continuous_monotonic (x y : Nat) (hxy : x ≤ y) :
    lirArt37RepairedAfterTax x ≤ lirArt37RepairedAfterTax y := by
  unfold lirArt37RepairedAfterTax lirArt37RepairedTax
  repeat (first | split | omega)

end EsLawNational.Norms.Tax
