import EsLaw.Kernel.Basic
import EsLaw.Kernel.Fault
import EsLaw.Kernel.Norm
import EsLaw.Structure

/-!
# Formal Semantic & Logical Verification of El Salvador Banking Law

This module formalizes substantive prudential rules, mathematical invariants, and confirmed
semantic/logical defects across El Salvador's core banking statutes:
- Ley de Bancos (`LB`, D.L. 697/1999)
- Ley de Bancos de Inversión (`LBI`, D.L. 376/2025)
- Ley de Bancos Cooperativos y Sociedades de Ahorro y Crédito (`LBCSAC`, D.L. 849/2000)
- Ley para la Estabilidad del Sistema Financiero y Garantía de Depósitos (`LESFGD`, 2024/2025)
- Ley de Integración Monetaria (`LIM`, D.L. 201/2000)
- Ley de Privatización de Bancos Comerciales (`LPB`, D.L. 640/1990)

All theorems are proved without `sorry`, `native_decide`, or custom axioms.
-/

namespace EsLaw.Semantics

/-! ## 1. Prudential Banking Arithmetic Model (Exact Integer / Basis-Point Arithmetic) -/

/-- Financial state of a bank in exact integer units (USD cents or whole dollars). -/
structure BankState where
  fondoPatrimonial : Nat
  activosPonderados : Nat
  pasivosTotales : Nat
  capitalMinimoLegal : Nat
  deriving DecidableEq, Repr

/-- Commercial bank solvency per `LB Art. 41`:
    1) Fondo Patrimonial ≥ 12% of risk-weighted assets (`100 * FP ≥ 12 * RWA`)
    2) Fondo Patrimonial ≥ 7% of total liabilities & contingencies (`100 * FP ≥ 7 * Pasivos`)
    3) Fondo Patrimonial ≥ legal minimum paid-in capital (`LB Art. 36`). -/
def commercialBankSolvent (b : BankState) : Prop :=
  100 * b.fondoPatrimonial ≥ 12 * b.activosPonderados ∧
  100 * b.fondoPatrimonial ≥ 7 * b.pasivosTotales ∧
  b.fondoPatrimonial ≥ b.capitalMinimoLegal

/-- Investment bank solvency during the first 3 years per `LBI Art. 24` & `LBI Art. 23`:
    1) Fondo Patrimonial ≥ 8% of risk-weighted assets (`100 * FP ≥ 8 * RWA`)
    2) Fondo Patrimonial ≥ 7% of total liabilities & contingencies
    3) Fondo Patrimonial ≥ US$50,000,000 minimum capital. -/
def investmentBankSolvent (b : BankState) : Prop :=
  100 * b.fondoPatrimonial ≥ 8 * b.activosPonderados ∧
  100 * b.fondoPatrimonial ≥ 7 * b.pasivosTotales ∧
  b.fondoPatrimonial ≥ b.capitalMinimoLegal

/-- Minimum *required* Fondo Patrimonial implied by statutory ratio `minPct` (in percent),
    7% leverage floor, and minimum legal capital (ceiling division for exactness). -/
def requiredFondoPatrimonial (rwa pasivos minCap minPct : Nat) : Nat :=
  let rwaReq := (minPct * rwa + 99) / 100
  let levReq := (7 * pasivos + 99) / 100
  max (max rwaReq levReq) minCap

/-- **THEOREM 1 (Vacuous Condition in `LESFGD Art. 18(a)(i)`)**
    `LESFGD Art. 18(a)(i)` states that recovery proceedings trigger when:
      *"la relación entre el **fondo patrimonial requerido** y la suma de los activos ponderados
      sea inferior al mínimo requerido por Ley"* (`100 * requiredFP < minPct * rwa`).

    Read literally, using `fondo patrimonial requerido` instead of actual `fondo patrimonial`,
    this trigger condition is **mathematically impossible (vacuous)** for EVERY bank! -/
theorem lesfgd_art18_a_i_vacuous (rwa pasivos minCap minPct : Nat) :
    ¬ (100 * requiredFondoPatrimonial rwa pasivos minCap minPct < minPct * rwa) := by
  dsimp only [requiredFondoPatrimonial]
  have h1 : (minPct * rwa + 99) / 100 ≤ max (max ((minPct * rwa + 99) / 100) ((7 * pasivos + 99) / 100)) minCap := by
    omega
  omega

/-- By contrast, replacing `"fondo patrimonial requerido"` with the bank's actual
    `"fondo patrimonial"` makes `LESFGD Art. 18(a)(i)` non-vacuous and triggerable. -/
theorem lesfgd_art18_a_i_intended_satisfiable :
    ∃ (actualFP rwa : Nat), rwa > 0 ∧ 100 * actualFP < 12 * rwa := by
  exact ⟨10, 100, by omega, by omega⟩

/-- **THEOREM 2 (Regulatory Divergence Between `LBI Art. 24` and `LB Art. 41`)**
    There exists a valid, well-capitalized Investment Bank under `LBI Art. 24` (8% RWA, 7% leverage,
    $50M minimum capital) that fails the commercial bank 12% RWA requirement of `LB Art. 41`. -/
theorem lbi_solvent_bank_fails_lb_12pct :
    ∃ b : BankState,
      b.capitalMinimoLegal = 50_000_000 ∧
      investmentBankSolvent b ∧
      ¬ commercialBankSolvent b := by
  refine ⟨{
    fondoPatrimonial := 50_000_000,
    activosPonderados := 500_000_000, -- 10% RWA ratio (passes 8%, fails 12%)
    pasivosTotales := 600_000_000,    -- 8.33% leverage ratio (passes 7%)
    capitalMinimoLegal := 50_000_000
  }, rfl, ?_, ?_⟩
  · simp only [investmentBankSolvent]; omega
  · simp only [commercialBankSolvent]; omega

/-- **THEOREM 3 (Leverage Floor Dominance in `LB Art. 41`)**
    Whenever a commercial bank's risk-weighted assets are below `7/12` of its total liabilities
    (e.g., high holdings of 0%-weighted sovereign/BCR securities under `LB Art. 41(a)`),
    satisfying the 7% leverage floor AUTOMATICALLY satisfies the 12% RWA ratio. -/
theorem lb_art41_leverage_dominates_rwa (b : BankState)
    (h_low_rwa : 12 * b.activosPonderados ≤ 7 * b.pasivosTotales)
    (h_lev : 100 * b.fondoPatrimonial ≥ 7 * b.pasivosTotales) :
    100 * b.fondoPatrimonial ≥ 12 * b.activosPonderados := by
  omega

/-! ## 2. Legal Lending Limits (`LB Art. 197`) -/

/-- A single-borrower credit exposure under `LB Art. 197`:
    - Total exposure ≤ 25% of Fondo Patrimonial
    - Any excess above 15% of Fondo Patrimonial must be backed by eligible real collateral or bank guarantees. -/
def lbArt197Compliant (fondoPatrimonial exposure collateral : Nat) : Prop :=
  100 * exposure ≤ 25 * fondoPatrimonial ∧
  (100 * exposure > 15 * fondoPatrimonial → 100 * (exposure - collateral) ≤ 15 * fondoPatrimonial)

/-- **THEOREM 4 (`LB Art. 197` Collateral Adequacy)**
    Any single-borrower exposure exceeding 15% of Fondo Patrimonial under `LB Art. 197`
    MUST carry strictly positive collateral (`collateral > 0`), and at the 25% ceiling,
    collateral must cover at least 10% of Fondo Patrimonial. -/
theorem lb_art197_requires_collateral_above_15pct (fp exp col : Nat)
    (h_ok : lbArt197Compliant fp exp col)
    (h_above : 100 * exp > 15 * fp) :
    col > 0 := by
  have h2 := h_ok.2 h_above
  omega

theorem lb_art197_max_exposure_needs_10pct_fp_collateral (fp exp col : Nat)
    (h_fp : fp > 0)
    (h_ok : lbArt197Compliant fp exp col)
    (h_max : 100 * exp = 25 * fp) :
    100 * col ≥ 10 * fp := by
  have h_above : 100 * exp > 15 * fp := by omega
  have h2 := h_ok.2 h_above
  omega

/-! ## 3. Direct Normative Contradiction: `LPB Art. 3` vs `LB Art. 10` -/

/-- `LPB Art. 3` (still listed as live law on SSF's portal):
    No natural or legal person may own more than 5% of a commercial bank's shares. -/
def lpbArt3Allowed (singleOwnerPct : Nat) : Prop :=
  singleOwnerPct ≤ 5

/-- `LB Art. 10` (pre-March 2026): requires ≥ 51% ownership by qualifying Salvadoran/Central American
    investors or Tier-1 foreign banks, permitting a single qualifying bank to own 51%–100%. -/
def lbArt10MajoritySingleOwner (singleOwnerPct : Nat) : Prop :=
  51 ≤ singleOwnerPct ∧ singleOwnerPct ≤ 100

/-- **THEOREM 5 (Direct Normative Contradiction: `LPB Art. 3` vs `LB Art. 10`)**
    No single-bank majority ownership structure permitted by `LB Art. 10` can simultaneously
    comply with `LPB Art. 3`'s 5% ownership cap. -/
theorem lpb_art3_contradicts_lb_art10 (pct : Nat) :
    ¬ (lpbArt3Allowed pct ∧ lbArt10MajoritySingleOwner pct) := by
  unfold lpbArt3Allowed lbArt10MajoritySingleOwner
  omega

/-! ## 4. Dollarization Arithmetic (`LIM Art. 1`: ₡8.75 = US$1.00) -/

/-- Under `LIM Art. 1`, ₡8.75 = US$1.00, i.e. `4 USD = 35 SVC`, so `colones` equals an exact
    integer number of USD cents iff `35 ∣ (400 * colones)` (equivalently `7 ∣ colones`). -/
def exactUsdCents (colones : Nat) : Bool :=
  (400 * colones) % 35 == 0

/-- **THEOREM 6 (Pre-Dollarization Statutory Thresholds Fail Exact USD-Cent Conversion)**
    Because `8.75 = 35/4` has prime factor `7`, none of the statutory colones thresholds still
    printed in live El Salvador banking laws convert to an exact USD cent amount:
    - `LB Art. 36`: ₡100,000,000 = US$11,428,571.428571...
    - `LBCSAC Art. 157(d)`: ₡25,000,000 = US$2,857,142.857142...
    - `LB Art. 56(j)`: ₡20,000 = US$2,285.714285...
    - `LB Art. 188`: ₡1,000,000 = US$114,285.714285... -/
theorem pre_dollarization_thresholds_inexact :
    exactUsdCents 100_000_000 = false ∧
    exactUsdCents 25_000_000 = false ∧
    exactUsdCents 20_000 = false ∧
    exactUsdCents 1_000_000 = false := by
  decide

/-! ## 5. Second-Reading Confirmed Substantive Faults (Verified Against Official PDFs) -/

def confirmedFaults : List Fault := [
  {
    id := "es-sem-001",
    kind := .impossibleRule,
    site := { art := EsLaw.LESFGD.art_18, path := "", idx := none },
    words := "Que la relación entre el fondo patrimonial requerido y la suma de los activos ponderados sea inferior al mínimo requerido por Ley",
    evidence := .reading
      "fondo patrimonial requerido y la suma de los activos ponderados sea inferior al mínimo requerido por Ley"
      "Vacuous condition (proved in lesfgd_art18_a_i_vacuous): uses 'fondo patrimonial requerido' instead of actual 'fondo patrimonial', so ratio can never fall below the legal minimum.",
    note := "LESFGD Art. 18(a)(i): vacuous solvency trigger — compares REQUIRED capital (not actual capital) to legal minimum."
  },
  {
    id := "es-sem-002",
    kind := .wrongReference,
    site := { art := EsLaw.LBI.art_24, path := "", idx := none },
    words := "los créditos a Bancos de Inversión excepto los préstamos convertibles en acciones, los cuales se ponderarán por el ciento por ciento, según lo establecido en el artículo 43 de la presente ley",
    evidence := .overlap
      { art := EsLaw.LBI.art_43, path := "", idx := none }
      "préstamos convertibles en acciones (Art. 43)"
      "Mis-aimed citation: LBI Art. 24(b) cites LBI Art. 43 for convertible loans weighted at 100%, but LBI Art. 43 solely defines short/medium/long loan maturity terms (<=1y, 1-5y, >5y) and never mentions convertible loans. Artifact of adapting LB Art. 41(b) (which cited repealed LB Art. 86).",
    note := "LBI Art. 24(b) (Aug 2025): mis-aimed reference to LBI Art. 43 (loan term lengths) instead of convertible-debt rules."
  },
  {
    id := "es-sem-003",
    kind := .wrongWord,
    site := { art := EsLaw.LB.art_36, path := "", idx := none },
    words := "Art. 36.- El monto del capital social pagado de un banco no podrá ser inferior a cien millones de",
    evidence := .reading
      "no podrá ser inferior a cien millones de"
      "Missing currency noun ('colones.') at the end of paragraph 1 in the official SSF published compilation of Ley de Bancos Art. 36.",
    note := "LB Art. 36 (official SSF PDF): truncated sentence missing the currency unit ('colones.')."
  },
  {
    id := "es-sem-004",
    kind := .wrongWord,
    site := { art := EsLaw.LESFGD.art_19, path := "", idx := none },
    words := "Requerir al Órgano de Administración de la entidad que examine su situación determine, las medidas necesarias para superar los problemas detectados situación, y elabore un Plan de actuación",
    evidence := .reading
      "examine su situación determine, las medidas necesarias para superar los problemas detectados situación"
      "Drafting slip in enacted LESFGD Art. 19(b): missing 'y' before 'determine' and stray repeated word 'situación' after 'detectados'.",
    note := "LESFGD Art. 19(b): wording slip — missing conjunction and stray repeated word 'situación'."
  },
  {
    id := "es-sem-005",
    kind := .contradiction,
    site := { art := EsLaw.LPB.art_3, path := "", idx := none },
    words := "Ninguna persona natural o jurídica podrá ser propietaria de más del cinco por ciento de las acciones en cualquiera de las instituciones financieras",
    evidence := .overlap
      { art := EsLaw.LB.art_10, path := "", idx := none }
      "Límite accionario (5% vs >=51%)"
      "Normative conflict (proved in lpb_art3_contradicts_lb_art10): LPB Art. 3 (still published as active law by SSF) caps single ownership at 5%, contradicting LB Arts. 10-11 permitting >=51% ownership.",
    note := "LPB Art. 3 vs LB Arts. 10-11: conflicting single-shareholder ownership caps (5% vs majority ownership)."
  },
  {
    id := "es-sem-006",
    kind := .wrongWord,
    site := { art := EsLaw.LPB.art_3, path := "", idx := none },
    words := "b. b) Que haya sido condenado por el delito contra el Patrimonio o delito contra la hacienda pública;",
    evidence := .reading
      "b. b) Que haya sido condenado"
      "Duplicated subdivision label ('b. b)') in official SSF compilation of LPB Art. 3.",
    note := "LPB Art. 3: duplicated subdivision label 'b. b)'."
  }
]

set_option maxRecDepth 4096 in
theorem confirmedFaults_ok : confirmedFaults.all Fault.ok = true := by decide

/-! ## 6. Typed Core Banking Rules (`Norm`) Checked Against Verified Locations -/

def coreBankingNorms : List Item := [
  {
    loc := { art := EsLaw.LB.art_41, path := "", idx := none },
    rules := [{
      kind := .requirement,
      who := "Bancos comerciales",
      what := "Mantener relación >= 12% entre Fondo Patrimonial y Activos Ponderados, y >= 7% sobre pasivos totales",
      amt := "12% RWA; 7% pasivos",
      refs := [{ art := EsLaw.LB.art_36, path := "", idx := none }],
      quote := "LOS BANCOS DEBEN PRESENTAR EN TODO TIEMPO UNA RELACIÓN DE POR LO MENOS EL DOCE POR CIENTO ENTRE SU FONDO PATRIMONIAL Y LA SUMA DE SUS ACTIVOS PONDERADOS"
    }]
  },
  {
    loc := { art := EsLaw.LBI.art_24, path := "", idx := none },
    rules := [{
      kind := .requirement,
      who := "Bancos de Inversión",
      what := "Mantener relación >= 8% entre Fondo Patrimonial y Activos Ponderados durante los primeros tres años",
      when := "Durante los tres primeros años de su constitución",
      amt := "8% RWA; $50,000,000 capital mínimo",
      refs := [{ art := EsLaw.LBI.art_23, path := "", idx := none }],
      quote := "los Bancos de Inversión deben presentar en todo momento una relación de por lo menos el ocho por ciento entre su Fondo Patrimonial y la suma de sus Activos Ponderados"
    }]
  },
  {
    loc := { art := EsLaw.LB.art_197, path := "", idx := none },
    rules := [{
      kind := .prohibition,
      who := "Bancos comerciales",
      what := "No conceder créditos ni asumir riesgos por más del 25% del Fondo Patrimonial con una misma persona (excedente del 15% requiere garantía real/aval)",
      exc := ["Banco Central", "Estado", "Instituto de Garantía de Depósitos"],
      amt := "25% Fondo Patrimonial (15% sin garantía)",
      refs := [{ art := EsLaw.LB.art_41, path := "", idx := none }],
      quote := "LOS BANCOS NO PODRÁN CONCEDER CRÉDITOS NI ASUMIR RIESGOS POR MÁS DEL VEINTICINCO POR CIENTO DE SU FONDO PATRIMONIAL CON RELACIÓN A UNA MISMA PERSONA NATURAL O JURÍDICA"
    }]
  }
]

theorem coreBankingNorms_ok : coreBankingNorms.all Item.ok = true := by decide

end EsLaw.Semantics
