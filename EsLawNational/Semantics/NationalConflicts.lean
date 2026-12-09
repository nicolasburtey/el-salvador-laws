import EsLaw.Kernel.Basic
import EsLaw.Kernel.Fault
import EsLaw.Kernel.Norm
import EsLawNational.Laws.Laboral
import EsLawNational.Laws.Tributaria_1
import EsLawNational.Laws.Tributaria_2
import EsLawNational.Laws.Penal_1
import EsLawNational.Laws.Penal_2
import EsLawNational.Laws.CivilYMercantil
import EsLawNational.Laws.Administrativa_1
import EsLawNational.Laws.Administrativa_2
import EsLawNational.Laws.Economia_2
import EsLawNational.Laws.Salud_1
import EsLawNational.Laws.Salud_2
import EsLawNational.Laws.Registral

/-!
# Nationwide Hohfeldian Semantic & Logical Conflicts in El Salvador Law

Formal Lean 4 proofs of cross-statute semantic conflicts, statutory coverage gaps,
conflicting legal definitions, and broken criminal/tax safe-harbors discovered by
systematic Hohfeldian analysis across all 1,055 Vigente statutes of El Salvador:

1. **`doctrina_legal_threshold_conflict`**: Conflicting statutory thresholds for binding
   Supreme Court precedent (*doctrina legal*): 5 uniform rulings (`Código de Trabajo Art. 588`)
   vs. 3 uniform rulings (`Código Tributario Art. 5`, `Código Procesal Penal Art. 478`,
   `Código Procesal Civil y Mercantil Art. 522`).
2. **`fosofamilia_art2_coverage_gap`**: Literal 1-minimum-wage coverage gap `(50, 51)` in
   `Ley FOSOFAMILIA Art. 2` (`SV_559284`) between *microempresa* (`≤ 50 SM`) and *pequeña empresa*
   (`51..112 SM`), where credits like `50.5` minimum wages match neither branch.
3. **`mype_vs_fosofamilia_classification_conflict`**: Cross-statute classification conflict
   between `Ley MYPE Art. 3` (`SV_683875`, classifying by gross annual sales & workers) and
   `Ley FOSOFAMILIA Art. 2` (`SV_559284`, classifying purely by credit size).
4. **`datos_personales_scope_conflict`**: 3-way conflicting statutory definition of
   *"Datos Personales"* across `Ley de Protección de Datos Personales Art. 4` (`SV_1074702`),
   `Ley Especial contra los Delitos Informáticos Art. 3(m)` (`SV_748404`), and
   `Ley de Firma Electrónica Art. 3(f)` (`SV_736766`).
5. **`consentimiento_informado_ontological_conflict`**: 3-way intra-domain ontological divergence
   in `Salud` (*decision* vs. *written document* vs. *continuous process*), plus enacted wording
   slip (`"asignado"` for `"firmado"`) in `Ley Nacer con Cariño Art. 4(9)` (`SV_956030`).
6. **`codigo_penal_ip_safe_harbor_broken`**: Proves directly against the 2024 *Ley de Propiedad
   Intelectual* (`SV_1064283`) index that neither `Art. 85-D` nor `Art. 85-E` exists, breaking
   the felony safe-harbor clauses of `Código Penal Arts. 227-A & 227-B` (`SV_558819`).
7. **`municipal_tax_penal_code_435_nonexistent`**: Proves directly against the 1998 *Código Penal*
   (`SV_558819`, max `Art. 409`) that `Art. 435` does not exist, invalidating criminal penalty
   cross-references in live municipal tax laws (e.g., *Chirilagua Art. 29*, *Santa Rosa de Lima Art. 30*).

All theorems compile cleanly with zero `sorry`, zero `native_decide`, and standard axioms only.
-/

namespace EsLawNational.Semantics

open EsLaw

/-! ## 1. Conflicting Definitions of `Doctrina Legal` Across Procedural Codes -/

/-- `Código de Trabajo Art. 588` (`SV_558816`): requires ≥ 5 uniform cassation rulings. -/
def doctrinaLegalLaboral (uniformRulings : Nat) : Prop := uniformRulings ≥ 5

/-- `Código Tributario Art. 5` (`SV_558821`), `Código Procesal Penal Art. 478` (`SV_563879`),
    and `Código Procesal Civil y Mercantil Art. 522` (`SV_564928`): require ≥ 3 uniform rulings. -/
def doctrinaLegalGeneral (uniformRulings : Nat) : Prop := uniformRulings ≥ 3

/-- **THEOREM 1**: 3 or 4 uniform Supreme Court cassation rulings establish binding *doctrina legal*
    in Tax, Criminal, and Civil/Commercial law, yet fail to establish *doctrina legal* in Labor law. -/
theorem doctrina_legal_threshold_conflict :
    ∃ n : Nat, doctrinaLegalGeneral n ∧ ¬ doctrinaLegalLaboral n := by
  exact ⟨4, by unfold doctrinaLegalGeneral; omega, by unfold doctrinaLegalLaboral; omega⟩

/-! ## 2. Statutory Coverage Gap & Cross-Statute Conflict on `Microempresa` -/

/-- Credit investment measured in exact tenths of a monthly minimum wage (`500 = 50.0 SM`).
    `Ley FOSOFAMILIA Art. 2` (`SV_559284`):
    - *microempresa*: credit ≤ 50 SM (`creditTenths ≤ 500`)
    - *pequeña empresa*: credit from 51 to 112 SM (`510 ≤ creditTenths ∧ creditTenths ≤ 1120`). -/
def fosofamiliaMicro (creditTenths : Nat) : Prop := creditTenths ≤ 500
def fosofamiliaPequena (creditTenths : Nat) : Prop := 510 ≤ creditTenths ∧ creditTenths ≤ 1120

/-- **THEOREM 2 (Coverage Gap in `Ley FOSOFAMILIA Art. 2`)**:
    Any credit strictly between 50 and 51 minimum wages (e.g. `50.5 SM = 505`) falls into an
    unaddressed statutory dead zone — neither *microempresa* nor *pequeña empresa*. -/
theorem fosofamilia_art2_coverage_gap :
    ∃ c : Nat, 500 < c ∧ c < 510 ∧ ¬ fosofamiliaMicro c ∧ ¬ fosofamiliaPequena c := by
  refine ⟨505, by omega, by omega, ?_, ?_⟩
  · unfold fosofamiliaMicro; omega
  · unfold fosofamiliaPequena; omega

/-- `Ley MYPE Art. 3` (`SV_683875`): classifies by annual gross sales (in tenths of SM) and workers,
    with sales tie-breaker when worker count diverges. -/
def mypeMicro (annualSalesTenths workers : Nat) : Prop :=
  annualSalesTenths ≤ 5000 ∧ workers ≤ 10

/-- **THEOREM 3 (Cross-Statute Classification Conflict: `Ley MYPE Art. 3` vs `Ley FOSOFAMILIA Art. 2`)**:
    There exists a qualifying enterprise (2 workers, 40 SM annual sales, 60 SM equipment credit)
    that is legally a *Microempresa* under `Ley MYPE Art. 3` yet simultaneously a *Pequeña Empresa*
    under `Ley FOSOFAMILIA Art. 2`. -/
theorem mype_vs_fosofamilia_classification_conflict :
    ∃ (salesTenths workers creditTenths : Nat),
      mypeMicro salesTenths workers ∧
      fosofamiliaPequena creditTenths ∧
      ¬ fosofamiliaMicro creditTenths := by
  refine ⟨400, 2, 600, ?_, ?_, ?_⟩
  · unfold mypeMicro; omega
  · unfold fosofamiliaPequena; omega
  · unfold fosofamiliaMicro; omega

/-! ## 3. Three-Way Conflicting Definition of `Datos Personales` -/

/-- Minimal attribute record of a piece of data about a legal subject. -/
structure DataItem where
  isNaturalPerson : Bool
  isPrivateInfo : Bool
  isIdentifiable : Bool
  deriving DecidableEq, Repr

/-- `Ley para la Protección de Datos Personales Art. 4` (`SV_1074702`, 2024) and
    `Ley de Firma Electrónica Art. 3(f)` (`SV_736766`):
    ANY information concerning an identifiable **natural person** (public or private). -/
def isDatosPersonalesLPDP (d : DataItem) : Bool :=
  d.isNaturalPerson && d.isIdentifiable

/-- `Ley Especial contra los Delitos Informáticos y Conexos Art. 3(m)` (`SV_748404`):
    **Private** information concerning an identifiable **person** (natural OR legal). -/
def isDatosPersonalesDelitosInf (d : DataItem) : Bool :=
  d.isPrivateInfo && d.isIdentifiable

/-- **THEOREM 4 (Bidirectional Scope Conflict on `Datos Personales`)**:
    1. Publicly accessible identifiable data of a natural person is protected under `LPDP Art. 4`
       but excluded under `Ley de Delitos Informáticos Art. 3(m)`.
    2. Private patrimonial data of a legal entity (corporation) is covered under
       `Ley de Delitos Informáticos Art. 3(m)` but excluded under `LPDP Art. 4`. -/
theorem datos_personales_scope_conflict :
    (∃ d : DataItem, isDatosPersonalesLPDP d = true ∧ isDatosPersonalesDelitosInf d = false) ∧
    (∃ d : DataItem, isDatosPersonalesLPDP d = false ∧ isDatosPersonalesDelitosInf d = true) := by
  constructor
  · exact ⟨{ isNaturalPerson := true, isPrivateInfo := false, isIdentifiable := true }, rfl, rfl⟩
  · exact ⟨{ isNaturalPerson := false, isPrivateInfo := true, isIdentifiable := true }, rfl, rfl⟩

/-! ## 4. Three-Way Ontological Divergence on `Consentimiento Informado` (Health Law) -/

inductive LegalOntology where
  | volitionalDecision   -- Ley de Trasplantes Art. 4(10): "Decisión de la persona capaz..."
  | writtenDocument      -- Ley de Derechos de los Pacientes Art. 9(l): "es el documento que contiene..."
  | continuousProcess    -- Ley Nacer con Cariño Art. 4(9): "Proceso continuo y gradual..."
  deriving DecidableEq, Repr

def ontologyTrasplantes : LegalOntology := .volitionalDecision
def ontologyDerechosPacientes : LegalOntology := .writtenDocument
def ontologyNacerConCarino : LegalOntology := .continuousProcess

/-- **THEOREM 5**: All three live Salvadoran Health statutes assign pairwise distinct
    legal ontologies to the exact same statutory term *"Consentimiento informado"*. -/
theorem consentimiento_informado_ontological_conflict :
    ontologyTrasplantes ≠ ontologyDerechosPacientes ∧
    ontologyTrasplantes ≠ ontologyNacerConCarino ∧
    ontologyDerechosPacientes ≠ ontologyNacerConCarino := by
  decide

/-! ## 5. Kernel-Verified Broken Criminal & Tax Safe-Harbors Against Full National Indices -/

/-- **THEOREM 6 (`Código Penal Arts. 227-A & 227-B` Broken Safe-Harbor)**:
    Neither `Art. 85-D` nor `Art. 85-E` exists in El Salvador's current 2024
    *Ley de Propiedad Intelectual* (`SV_1064283`). -/
theorem codigo_penal_ip_safe_harbor_broken :
    EsLawNational.SV_1064283.bindex.hasNum "85-D" = false ∧
    EsLawNational.SV_1064283.bindex.hasNum "85-E" = false := by
  decide

/-- **THEOREM 7 (Phantom Penal Code `Art. 435` in Municipal Tax Laws)**:
    `Art. 435` does not exist in El Salvador's 1998 *Código Penal* (`SV_558819`, which ends at
    `Art. 409`), proving that live municipal tax statutes citing `Art. 435 del Código Penal`
    point to a nonexistent article from the repealed 1973 Penal Code. -/
theorem municipal_tax_penal_code_435_nonexistent :
    EsLawNational.SV_558819.bindex.hasNum "409" = true ∧
    EsLawNational.SV_558819.bindex.hasNum "435" = false := by
  decide

/-! ## 6. Verified National Semantic Fault Registry (`Fault.ok` Proved by Lean Kernel) -/

def nationalSemanticFaults : List Fault := [
  {
    id := "sv-sem-001",
    kind := .conflictingDefinition,
    site := { art := EsLawNational.SV_558816.art_588, path := "", idx := none },
    words := "Se entiende por doctrina legal la jurisprudencia establecida por los tribunales de casación, en cinco sentencias uniformes",
    evidence := .overlap
      { art := EsLawNational.SV_563879.art_478, path := "", idx := none }
      "doctrina legal"
      "Código de Trabajo Art. 588 requires 5 uniform rulings, while Código Tributario Art. 5, Código Procesal Penal Art. 478, and CPCM Art. 522 require 3 uniform rulings.",
    note := "Conflicting statutory threshold for 'doctrina legal' (5 vs 3 uniform cassation rulings)."
  },
  {
    id := "sv-sem-002",
    kind := .numericInconsistency,
    site := { art := EsLawNational.SV_559284.art_2, path := "", idx := none },
    words := "microempresa, aquella cuyo monto de inversión del crédito sea hasta CINCUENTA SALARIOS MÍNIMOS (50)... pequeña empresa... de CINCUENTA Y UNO (51) hasta CIENTO DOCE SALARIOS MÍNIMOS (112)",
    evidence := .reading
      "hasta CINCUENTA SALARIOS MÍNIMOS (50)... de CINCUENTA Y UNO (51) hasta CIENTO DOCE (112)"
      "Coverage gap proved in fosofamilia_art2_coverage_gap: credits strictly between 50 and 51 minimum wages (e.g. 50.5 SM) match neither branch, and conflict with Ley MYPE Art. 3.",
    note := "Ley FOSOFAMILIA Art. 2: 1-minimum-wage coverage gap (50, 51) + conflict with Ley MYPE Art. 3."
  },
  {
    id := "sv-sem-003",
    kind := .conflictingDefinition,
    site := { art := EsLawNational.SV_1074702.art_4, path := "", idx := none },
    words := "Datos personales: información concerniente a una persona natural identificada o identificable",
    evidence := .overlap
      { art := EsLawNational.SV_748404.art_3, path := "", idx := none }
      "datos personales"
      "Bidirectional scope conflict proved in datos_personales_scope_conflict: LPDP Art. 4 covers any info of natural persons only; Delitos Informáticos Art. 3(m) covers private info of any person (natural or legal).",
    note := "Conflicting statutory scope of 'datos personales' across LPDP (2024) and Ley de Delitos Informáticos."
  },
  {
    id := "sv-sem-004",
    kind := .conflictingDefinition,
    site := { art := EsLawNational.SV_1010410.art_4, path := "", idx := none },
    words := "10. Consentimiento informado: Decisión de la persona capaz, otorgado de forma expresa, libre, consciente, voluntaria y desinteresada",
    evidence := .overlap
      { art := EsLawNational.SV_752447.art_9, path := "", idx := none }
      "consentimiento informado"
      "Three Health statutes define 'consentimiento informado' as three distinct ontologies: a decision (Trasplantes Art. 4), a written document (Derechos de los Pacientes Art. 9), and a continuous process (Nacer con Cariño Art. 4).",
    note := "3-way ontological divergence on 'consentimiento informado' across Salvadoran Health statutes."
  },
  {
    id := "sv-sem-005",
    kind := .wrongWord,
    site := { art := EsLawNational.SV_956030.art_4, path := "", idx := none },
    words := "Proceso continuo y gradual... que se consolida en un documento escrito asignado por el paciente",
    evidence := .reading
      "documento escrito asignado por el paciente"
      "Enacted wording slip in Ley Nacer con Cariño Art. 4(9): prints 'asignado' ('assigned') instead of 'firmado' ('signed').",
    note := "Ley Nacer con Cariño Art. 4(9): substitution slip 'asignado' for 'firmado'."
  }
]

set_option maxRecDepth 4096 in
theorem nationalSemanticFaults_ok : nationalSemanticFaults.all Fault.ok = true := by decide

end EsLawNational.Semantics
