import EsLaw.Kernel.Basic
import EsLaw.Kernel.Fault
import EsLaw.Laws.LB
import EsLaw.Laws.LBCSAC

/-!
# Bill Linting Demo: March 2026 Repeal of Article 10 of the Ley de Bancos

Inspired by Lexifina's H.R. 930 bill-linting walkthrough, this module models the real
March 2026 Salvadoran legislative decree repealing `Art. 10` of the `Ley de Bancos`
(which previously mandated >= 51% Salvadoran/Central American or Tier-1 regional bank ownership)
and runs a formal Lean 4 cross-reference linter against the post-amendment banking code.

- **Original Bill** (repeals `LB Art. 10` without conforming edits):
  Lean's linter flags **4 broken references** across **2 statutes**:
  1. `LB Art. 13` (*Transferencia de Acciones*): `"excepto lo dispuesto en los Artículos 10, 11, 12 y 125"`
  2. `LB Art. 189` (inciso 1, *Sanciones por Adquisición Irregular*): `"Artículos 10, 11 y 12 de esta Ley"`
  3. `LB Art. 189` (inciso 2): `"causales que, según los Artículos 10 y 11 impiden adquirir acciones"`
  4. `LBCSAC Art. 157` (*Sociedades de Ahorro y Crédito*): `"completar el 51% de propiedad de las acciones contemplado en el artículo 10 de la Ley de Bancos"`

- **Revised Bill** (adds conforming amendments to `LB Arts. 13 & 189` and `LBCSAC Art. 157`):
  Lean proves `lintBill revisedBill = []` — **zero broken references**.
-/

namespace EsLaw.BillLint.LBArt10Repeal

/-- `LB Art. 10` after the March 2026 repeal takes effect. -/
def lb_art_10_repealed : Art :=
  { EsLaw.LB.art_10 with status := .derogated }

/-- A proposed amendment bill's view of the affected cross-references after enactment. -/
structure BillPatch where
  name : String
  refsAfter : List Ref
  deriving DecidableEq, Repr

/-- Linter finding emitted when a live reference points to a repealed/missing provision. -/
structure LintFinding where
  kind : FaultKind
  siteId : String
  targetId : String
  quote : String
  deriving DecidableEq, Repr

/-- Formal cross-reference linter: returns every reference in the post-amendment law
    whose target is no longer in force. -/
def lintBill (b : BillPatch) : List LintFinding :=
  b.refsAfter.filterMap fun r =>
    if r.ok then
      none
    else
      some {
        kind := .refToDerogated,
        siteId := r.src.art.id,
        targetId := r.dst.art.id,
        quote := r.quote
      }

/-- **Original Bill (As Enacted Without Conforming Amendments)**:
    Repeals `LB Art. 10`, leaving `LB Art. 13`, `LB Art. 189` (twice), and `LBCSAC Art. 157`
    still citing `LB Art. 10` alongside live references to `LB Arts. 11, 12, 125`. -/
def originalBill : BillPatch := {
  name := "Derogatoria del Art. 10 de la Ley de Bancos (sin reformas concordantes)",
  refsAfter := [
    -- LB Art. 13 cites Arts. 10, 11, 12, 125
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := lb_art_10_repealed, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_11, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_12, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_125, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley" },
    -- LB Art. 189 cites Art. 10 twice (inciso 1 and inciso 2)
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := lb_art_10_repealed, path := "", idx := none },
      quote := "con infracción a las disposiciones de los Artículos 10, 11 y 12 de esta Ley" },
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := lb_art_10_repealed, path := "", idx := none },
      quote := "causales que, según los Artículos 10 y 11 impiden adquirir acciones" },
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := EsLaw.LB.art_11, path := "", idx := none },
      quote := "con infracción a las disposiciones de los Artículos 10, 11 y 12 de esta Ley" },
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := EsLaw.LB.art_12, path := "", idx := none },
      quote := "con infracción a las disposiciones de los Artículos 10, 11 y 12 de esta Ley" },
    -- Cross-statute breakage: LBCSAC Art. 157 cites LB Art. 10!
    { src := { art := EsLaw.LBCSAC.art_157, path := "", idx := none },
      dst := { art := lb_art_10_repealed, path := "", idx := none },
      quote := "completar el 51% de propiedad de las acciones contemplado en el artículo 10 de la Ley de Bancos" }
  ]
}

/-- **Revised Bill (With Conforming Amendments)**:
    1. `LB Art. 13`: `"excepto lo dispuesto en los Artículos 11, 12 y 125 de esta Ley"`
    2. `LB Art. 189` (inciso 1): `"Artículos 11 y 12 de esta Ley"`
    3. `LB Art. 189` (inciso 2): `"según el Artículo 11 impiden adquirir acciones"`
    4. `LBCSAC Art. 157`: deletes the obsolete 51% foreign-foundation exception referencing `LB Art. 10`. -/
def revisedBill : BillPatch := {
  name := "Derogatoria del Art. 10 de la Ley de Bancos (con reformas concordantes en LB y LBCSAC)",
  refsAfter := [
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_11, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_12, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_13, path := "", idx := none },
      dst := { art := EsLaw.LB.art_125, path := "", idx := none },
      quote := "excepto lo dispuesto en los Artículos 11, 12 y 125 de esta Ley" },
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := EsLaw.LB.art_11, path := "", idx := none },
      quote := "con infracción a las disposiciones de los Artículos 11 y 12 de esta Ley" },
    { src := { art := EsLaw.LB.art_189, path := "", idx := none },
      dst := { art := EsLaw.LB.art_12, path := "", idx := none },
      quote := "con infracción a las disposiciones de los Artículos 11 y 12 de esta Ley" }
  ]
}

/-- Kernel proof: the unamended Art. 10 repeal produces exactly 4 broken-reference findings. -/
theorem original_bill_fault_count : (lintBill originalBill).length = 4 := by decide

/-- Kernel proof: the 4 broken sites are precisely `LB/13`, `LB/189` (twice), and `LBCSAC/157`. -/
theorem original_bill_sites :
    (lintBill originalBill).map (fun f => f.siteId) = ["LB/13", "LB/189", "LB/189", "LBCSAC/157"] := by
  decide

/-- Kernel proof: the revised bill with conforming edits passes with zero findings (`[]`). -/
theorem revised_bill_clean : lintBill revisedBill = [] := by decide

end EsLaw.BillLint.LBArt10Repeal
