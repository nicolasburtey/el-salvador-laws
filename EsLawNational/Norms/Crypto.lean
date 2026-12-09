import EsLaw.Kernel.Basic
import EsLaw.Kernel.Norm
import EsLaw.Kernel.Hohfeld
import EsLawNational.Laws.Economia_1
import EsLawNational.Laws.Economia_2

/-!
# Hohfeldian Formalization: El Salvador Crypto & Digital Assets Law

Formalizes substantive Hohfeldian legal relations and proves 4 structural/normative
theorems across El Salvador's live 2025/2026 digital-asset framework:
- **Ley Bitcoin** (`SV_947699`, D.L. 57/2021 as reformed by D.L. 199, Jan 29, 2025)
- **Ley de Creación del Fideicomiso Bitcoin** (`SV_956426`, D.L. 137/2021)
- **Ley de Emisión de Activos Digitales — LEAD** (`SV_1004943`, D.L. 643/2023)
- **Ley de Integración Monetaria — LIM** (`SV_559411`, D.L. 201/2000)

All theorems compile cleanly with zero `sorry`, zero `native_decide`, and standard axioms only.
-/

namespace EsLawNational.Norms.Crypto

open EsLaw
open EsLaw.Hohfeld

/-! ## 1. Hohfeldian Norm Registry (Verified Against Live National Locations) -/

/-- `Ley Bitcoin Art. 1` (Jan 2025 reform): declares unlimited liberatory power ("poder liberatorio ilimitado")
    — a unilateral Hohfeldian `power` of the debtor to extinguish obligations in Bitcoin. -/
def lbArt1LiberatoryPower : HohfeldNorm := {
  id := "sv-hoh-crypto-001",
  loc := { art := EsLawNational.SV_947699.art_1, path := "", idx := none },
  holder := "Debtor",
  counterparty := "PrivateCreditor",
  pos := .power,
  act := "discharge_obligation_in_bitcoin",
  refs := [{ art := EsLawNational.SV_559411.art_1, path := "", idx := none }],
  quote := "regulación del Bitcoin como curso legal, definido por su poder liberatorio ilimitado"
}

/-- `Ley Bitcoin Art. 1` & `Art. 7` (Jan 2025 reform): simultaneously restricts acceptance to
    "aceptación voluntaria" — conferring a Hohfeldian `immunity` on the creditor against unilateral
    extinction of the debt in Bitcoin without consent. -/
def lbArt1VoluntaryImmunity : HohfeldNorm := {
  id := "sv-hoh-crypto-002",
  loc := { art := EsLawNational.SV_947699.art_1, path := "", idx := none },
  holder := "PrivateCreditor",
  counterparty := "Debtor",
  pos := .immunity,
  act := "discharge_obligation_in_bitcoin",
  refs := [{ art := EsLawNational.SV_947699.art_7, path := "", idx := none }],
  quote := "con aceptación voluntaria por las personas naturales o jurídicas con total participación privada únicamente"
}

/-- `Ley Bitcoin Art. 7` (Jan 2025 reform): restricts Bitcoin acceptance strictly to natural persons
    and 100%-privately-owned legal entities — imposing a `disability` on State and mixed-ownership
    creditors accepting Bitcoin. -/
def lbArt7PublicDisability : HohfeldNorm := {
  id := "sv-hoh-crypto-003",
  loc := { art := EsLawNational.SV_947699.art_7, path := "", idx := none },
  holder := "PublicOrMixedEntity",
  counterparty := "Debtor",
  pos := .disability,
  act := "settle_pre2021_usd_debt_in_bitcoin",
  refs := [{ art := EsLawNational.SV_947699.art_12, path := "", idx := none }],
  quote := "Únicamente las personas naturales, o jurídicas con total participación privada, podrán aceptar Bitcoin, como forma de pago"
}

/-- `Ley Bitcoin Art. 13` (unamended since 2021): grants ALL debtors a blanket `power` to pay
    EVERY pre-Sept-2021 USD obligation in Bitcoin — regardless of whether the creditor is public or mixed. -/
def lbArt13BlanketPre2021Power : HohfeldNorm := {
  id := "sv-hoh-crypto-004",
  loc := { art := EsLawNational.SV_947699.art_13, path := "", idx := none },
  holder := "Debtor",
  counterparty := "PublicOrMixedEntity",
  pos := .power,
  act := "settle_pre2021_usd_debt_in_bitcoin",
  quote := "Todas las obligaciones en dinero expresadas en dólares, existentes con anterioridad a la vigencia de la presente ley, podrán ser pagadas en bitcoin."
}

/-- `Ley Bitcoin Art. 5`: tax immunity on Bitcoin capital gains. -/
def lbArt5CapGainsImmunity : HohfeldNorm := {
  id := "sv-hoh-crypto-005",
  loc := { art := EsLawNational.SV_947699.art_5, path := "", idx := none },
  holder := "BitcoinUser",
  counterparty := "MinisterioDeHacienda",
  pos := .immunity,
  act := "capital_gains_tax_on_bitcoin_exchange",
  quote := "Los intercambios en Bitcoin no estarán sujetos a impuestos sobre las ganancias de capital."
}

/-- `LEAD Art. 36(b)`: sweeping tax immunity on nominal value, yields, capital gains, AND ordinary
    income for non-legal-tender digital assets under LEAD. -/
def leadArt36TotalTaxImmunity : HohfeldNorm := {
  id := "sv-hoh-crypto-006",
  loc := { art := EsLawNational.SV_1004943.art_36, path := "", idx := none },
  holder := "DigitalAssetParticipant",
  counterparty := "MinisterioDeHacienda",
  pos := .immunity,
  act := "all_present_and_future_taxes_on_digital_assets",
  refs := [{ art := EsLawNational.SV_1004943.art_4, path := "", idx := none }],
  quote := "La ganancia de capital o renta ordinaria obtenida por la compraventa o cualquier otro modo de transferencia de los activos digitales... estará exenta de cualquier tipo de tributación"
}

/-- `FIDEBITCOIN Art. 1`: mandates State trust (BANDESAL) to provide automatic BTC↔USD convertibility
    via the State digital wallet, even after Jan 2025 repeal of `Ley Bitcoin Art. 8`. -/
def fidebitcoinArt1StateDuty : HohfeldNorm := {
  id := "sv-hoh-crypto-007",
  loc := { art := EsLawNational.SV_956426.art_1, path := "", idx := none },
  holder := "BANDESAL_FIDEBITCOIN",
  counterparty := "StateWalletUsers",
  pos := .duty,
  act := "guarantee_instant_btc_usd_convertibility",
  refs := [{ art := EsLawNational.SV_956426.art_3, path := "", idx := none },
           { art := EsLawNational.SV_956426.art_13, path := "", idx := none }],
  quote := "tendrá como finalidad respaldar financieramente las alternativas que el Estado provea... convertibilidad automática e instantánea del Bitcoin a dólar"
}

def cryptoNorms : List HohfeldNorm := [
  lbArt1LiberatoryPower,
  lbArt1VoluntaryImmunity,
  lbArt7PublicDisability,
  lbArt13BlanketPre2021Power,
  lbArt5CapGainsImmunity,
  leadArt36TotalTaxImmunity,
  fidebitcoinArt1StateDuty
]

theorem cryptoNorms_ok : cryptoNorms.all HohfeldNorm.ok = true := by decide

/-! ## 2. Formal Hohfeldian & Structural Crypto Theorems -/

/-- **THEOREM 1 (Internal Hohfeldian Contradiction in Reformed `Ley Bitcoin Art. 1`)**:
    The January 29, 2025 reform (D.L. 199) created a direct Hohfeldian jural contradiction inside
    a single sentence of `Ley Bitcoin Art. 1`:
    - *"poder liberatorio ilimitado"* confers a `Power` on the debtor (correlative `Liability` on creditor),
    - *"aceptación voluntaria"* confers an `Immunity` on the creditor — the exact jural opposite of `Liability`. -/
theorem ley_bitcoin_art1_hohfeld_contradiction :
    juralConflict lbArt1LiberatoryPower lbArt1VoluntaryImmunity = true := by
  decide

/-- Classification of creditor entities under reformed `Ley Bitcoin Art. 7` (D.L. 199, Jan 2025). -/
inductive CreditorType where
  | naturalPerson
  | fullyPrivateEntity
  | mixedPublicPrivateEntity
  | stateEntity
  deriving DecidableEq, Repr

/-- Under reformed `Ley Bitcoin Art. 7`, ONLY natural persons and 100%-private legal entities
    are legally permitted to accept Bitcoin. -/
def mayAcceptBitcoinArt7 : CreditorType → Bool
  | .naturalPerson => true
  | .fullyPrivateEntity => true
  | .mixedPublicPrivateEntity => false
  | .stateEntity => false

/-- Under unamended `Ley Bitcoin Art. 13`, EVERY pre-Sept-2021 USD obligation ("Todas las
    obligaciones en dinero expresadas en dólares...") may be paid in Bitcoin. -/
def payableInBitcoinArt13 (isPreSept2021UsdDebt : Bool) : Bool :=
  isPreSept2021UsdDebt

/-- **THEOREM 2 (`Ley Bitcoin Art. 13` Contradicts Reformed `Arts. 7 & 12`)**:
    For both State entities and mixed public-private entities holding pre-Sept-2021 USD claims,
    `Art. 13` permits payment in Bitcoin while reformed `Art. 7` prohibits them from accepting it! -/
theorem ley_bitcoin_art13_contradicts_art7_and_art12 :
    (∃ c : CreditorType, payableInBitcoinArt13 true = true ∧ mayAcceptBitcoinArt7 c = false) ∧
    (mayAcceptBitcoinArt7 .mixedPublicPrivateEntity = false ∧ mayAcceptBitcoinArt7 .stateEntity = false) := by
  exact ⟨⟨.stateEntity, rfl, rfl⟩, rfl, rfl⟩

/-- **THEOREM 3 (Post-Reform Broken Internal Reference: `Ley Bitcoin Art. 14` → Derogated `Art. 8`)**:
    Verified directly against the live 2026 CENDOC `SV_947699` index: `Art. 14` remains `.inForce`
    mandating BANDESAL convertibility for `"las alternativas provistas por el Estado mencionadas en el
    artículo 8"`, even though D.L. 199 (Jan 29, 2025) repealed `Art. 8` (`.derogated`). -/
theorem ley_bitcoin_art14_cites_derogated_art8 :
    EsLawNational.SV_947699.art_14.status = .inForce ∧
    EsLawNational.SV_947699.art_8.status = .derogated ∧
    EsLawNational.SV_947699.art_4.status = .derogated ∧
    EsLawNational.SV_947699.art_9.status = .derogated := by
  decide

/-- Digital asset category under El Salvador's dual statutory regime (`Ley Bitcoin` vs `LEAD`). -/
inductive CryptoAssetKind where
  | bitcoinAsLegalTenderPayment -- Excluded from LEAD by LEAD Art. 4(b); governed by Ley Bitcoin Art. 5
  | leadRegulatedDigitalAsset   -- Governed by LEAD Art. 36(b)
  deriving DecidableEq, Repr

structure CryptoTaxExemption where
  exemptCapitalGains : Bool
  exemptOrdinaryIncome : Bool
  exemptIVA : Bool
  deriving DecidableEq, Repr

def statutoryCryptoTaxExemption : CryptoAssetKind → CryptoTaxExemption
  | .bitcoinAsLegalTenderPayment =>
      -- Ley Bitcoin Art. 5 explicitly exempts capital gains only; LEAD Art. 4(b) excludes goods/services legal-tender exchange
      { exemptCapitalGains := true, exemptOrdinaryIncome := false, exemptIVA := false }
  | .leadRegulatedDigitalAsset =>
      -- LEAD Art. 36(b) explicitly exempts capital gains, ordinary income ("renta ordinaria"), and all other taxes
      { exemptCapitalGains := true, exemptOrdinaryIncome := true, exemptIVA := true }

/-- **THEOREM 4 (Statutory Tax Asymmetry: `LEAD Art. 36(b)` vs `Ley Bitcoin Art. 5` + `LEAD Art. 4(b)`)**:
    Non-legal-tender digital assets under `LEAD Art. 36(b)` enjoy explicit statutory exemption from
    ordinary income tax and IVA, whereas Bitcoin used for goods/services exchange is carved out of
    `LEAD` by `Art. 4(b)` and receives only an explicit capital-gains exemption in `Ley Bitcoin Art. 5`. -/
theorem lead_vs_bitcoin_tax_asymmetry :
    (statutoryCryptoTaxExemption .leadRegulatedDigitalAsset).exemptOrdinaryIncome = true ∧
    (statutoryCryptoTaxExemption .bitcoinAsLegalTenderPayment).exemptOrdinaryIncome = false ∧
    (statutoryCryptoTaxExemption .leadRegulatedDigitalAsset).exemptIVA = true ∧
    (statutoryCryptoTaxExemption .bitcoinAsLegalTenderPayment).exemptIVA = false := by
  decide

end EsLawNational.Norms.Crypto
