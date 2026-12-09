import EsLaw.Kernel.Basic
import EsLaw.Kernel.Norm

/-!
# Formal Hohfeldian Jural Algebra (`EsLaw.Kernel.Hohfeld`)

Implements Wesley Newcomb Hohfeld's eight fundamental legal conceptions (1913, 1917)
as an exact decidable algebraic kernel in Lean 4:

- **First-order (Deontic) square:** `claimRight`, `duty`, `privilege`, `noRight`
- **Second-order (Potestative) square:** `power`, `liability`, `immunity`, `disability`

Provides kernel-checked involutions for `correlative` and `opposite`, a decidable
`juralConflict` detector that catches both direct same-party contradictions
(`p = opposite q`) and cross-party correlative contradictions
(`correlative p = opposite q`), and typed `HohfeldNorm` records anchored to live
`Loc` provisions in the statutory corpus.
-/

namespace EsLaw.Hohfeld

open EsLaw

/-- Hohfeld's 8 fundamental jural conceptions. -/
inductive JuralPosition where
  | claimRight  -- A has a claim-right against B that B do φ
  | duty        -- B has a duty to A to do φ
  | privilege   -- A has a liberty/privilege against B to do (or not do) φ
  | noRight     -- B has no-right against A regarding φ
  | power       -- A has legal power to alter B's jural relation
  | liability   -- B is subject to A's exercise of legal power
  | immunity    -- B is immune from A altering B's jural relation
  | disability  -- A lacks legal power to alter B's jural relation
  deriving DecidableEq, Repr, Inhabited

/-- Hohfeldian jural correlatives (same legal relation viewed from the counterparty's perspective). -/
def correlative : JuralPosition → JuralPosition
  | .claimRight => .duty
  | .duty       => .claimRight
  | .privilege  => .noRight
  | .noRight    => .privilege
  | .power      => .liability
  | .liability  => .power
  | .immunity   => .disability
  | .disability => .immunity

/-- Hohfeldian jural opposites (mutually incompatible positions held by the same party on the same act). -/
def opposite : JuralPosition → JuralPosition
  | .claimRight => .noRight
  | .noRight    => .claimRight
  | .duty       => .privilege
  | .privilege  => .duty
  | .power      => .disability
  | .disability => .power
  | .immunity   => .liability
  | .liability  => .immunity

/-- Correlative is an involution (`correlative (correlative p) = p`). -/
theorem correlative_involutive (p : JuralPosition) : correlative (correlative p) = p := by
  cases p <;> rfl

/-- Opposite is an involution (`opposite (opposite p) = p`). -/
theorem opposite_involutive (p : JuralPosition) : opposite (opposite p) = p := by
  cases p <;> rfl

/-- Correlative and opposite commute (`correlative (opposite p) = opposite (correlative p)`). -/
theorem correlative_opposite_comm (p : JuralPosition) :
    correlative (opposite p) = opposite (correlative p) := by
  cases p <;> rfl

/-- A typed Hohfeldian legal relation anchored to a verified statutory location (`Loc`). -/
structure HohfeldNorm where
  id : String
  loc : Loc
  holder : String
  counterparty : String
  pos : JuralPosition
  act : String
  condition : String := ""
  refs : List Loc := []
  quote : String
  deriving DecidableEq, Repr

/-- Checks that a Hohfeldian norm's primary location and every cited reference are live and valid. -/
def HohfeldNorm.ok (n : HohfeldNorm) : Bool :=
  n.loc.valid && n.refs.all Loc.valid

/-- Two Hohfeldian norms over the same act directly conflict when:
    1. Same `(holder, counterparty, act)` holds jural opposites (`n1.pos = opposite n2.pos`), OR
    2. Swapped parties `(holder ↔ counterparty)` on the same act have opposite correlatives
       (`correlative n1.pos = opposite n2.pos`, e.g., A holds `power` while B holds `immunity`). -/
def juralConflict (n1 n2 : HohfeldNorm) : Bool :=
  n1.act == n2.act &&
  ((n1.holder == n2.holder && n1.counterparty == n2.counterparty && n1.pos == opposite n2.pos) ||
   (n1.holder == n2.counterparty && n1.counterparty == n2.holder && correlative n1.pos == opposite n2.pos))

/-- Helper: `p1 == opposite p2` is symmetric. -/
theorem pos_opposite_symm (p1 p2 : JuralPosition) :
    (p1 == opposite p2) = (p2 == opposite p1) := by
  cases p1 <;> cases p2 <;> rfl

/-- Helper: `correlative p1 == opposite p2` is symmetric. -/
theorem pos_correlative_opposite_symm (p1 p2 : JuralPosition) :
    (correlative p1 == opposite p2) = (correlative p2 == opposite p1) := by
  cases p1 <;> cases p2 <;> rfl

private theorem str_beq_symm (a b : String) : (a == b) = (b == a) := by
  by_cases h : a = b
  · subst h; rfl
  · have h1 : (a == b) = false := beq_false_of_ne h
    have h2 : (b == a) = false := beq_false_of_ne (Ne.symm h)
    rw [h1, h2]

/-- Symmetry of Hohfeldian jural conflict. -/
theorem juralConflict_symm (n1 n2 : HohfeldNorm) :
    juralConflict n1 n2 = juralConflict n2 n1 := by
  unfold juralConflict
  rw [str_beq_symm n1.act n2.act,
      str_beq_symm n1.holder n2.holder,
      str_beq_symm n1.counterparty n2.counterparty,
      str_beq_symm n1.holder n2.counterparty,
      str_beq_symm n1.counterparty n2.holder,
      pos_opposite_symm n1.pos n2.pos,
      pos_correlative_opposite_symm n1.pos n2.pos]
  cases (n2.holder == n1.counterparty) <;>
  cases (n2.counterparty == n1.holder) <;>
  cases (n2.holder == n1.holder) <;>
  cases (n2.counterparty == n1.counterparty) <;>
  cases (n2.act == n1.act) <;>
  cases (n2.pos == opposite n1.pos) <;>
  cases (correlative n2.pos == opposite n1.pos) <;>
  rfl

end EsLaw.Hohfeld
