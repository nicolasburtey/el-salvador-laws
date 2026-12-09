import EsLaw.Kernel.Basic

/-!
# Typed Legal Rules (`Norm`)

Hohfeld-style typed representation of substantive banking rules (duties, prohibitions,
permissions, powers, definitions, penalties, capital/liquidity requirements), each tied
to verified `Loc` references and exact verbatim Spanish quotes from the official text.
-/

namespace EsLaw

inductive NKind where
  | duty
  | prohibition
  | permission
  | power
  | right
  | exemption
  | definition
  | penalty
  | requirement
  | establishment
  | procedure
  | other
  deriving DecidableEq, Repr, Inhabited

structure Norm where
  kind : NKind
  who : String
  what : String
  cond : List String := []
  exc : List String := []
  when : String := ""
  amt : String := ""
  scope : String := ""
  refs : List Loc := []
  quote : String
  deriving DecidableEq, Repr, Inhabited

structure Item where
  loc : Loc
  rules : List Norm
  deriving DecidableEq, Repr, Inhabited

def Item.ok (it : Item) : Bool :=
  it.loc.valid && it.rules.all (fun n => n.refs.all Loc.valid)

end EsLaw
