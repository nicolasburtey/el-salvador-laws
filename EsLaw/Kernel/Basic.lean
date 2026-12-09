/-!
# EsLaw Kernel: Provisions, Places, Law Indices, and Cross-References

Adapted for El Salvador banking and financial legislation (Ley de Bancos, Ley de Bancos de Inversión,
Ley de Supervisión y Regulación del Sistema Financiero, Ley Orgánica del BCR, etc.) following the
methodology of formal statutory verification in Lean 4.

Every theorem in the generated modules is checked by Lean's kernel with `decide` or `rfl`, using only
Lean's standard axioms (no `sorry`, no `native_decide`, no custom axioms).
-/

namespace EsLaw

/-- Legal status of an article or subdivision as printed in the official text. -/
inductive Status where
  | inForce
  | derogated
  | reserved
  | transitorio
  | unknown
  deriving DecidableEq, Repr, Inhabited

/-- Whether a status counts as currently in force. -/
def Status.isLive : Status → Bool
  | .inForce | .transitorio => true
  | _ => false

/-- One article (`Art.`) of a Salvadoran statute, together with its subdivisions
    (literales `"a"`, `"b"`, numerales `"1"`, `"2"`, romanos `"i"`, `"ii"`, etc.). -/
structure Art where
  law : String
  num : String
  id : String
  status : Status
  subs : List (String × Status)
  deriving DecidableEq, Repr, Inhabited

namespace Art

/-- The subdivision `path` exists in article `a` (`""` denotes the article itself). -/
def has (a : Art) (path : String) : Bool :=
  path == "" || a.subs.any (fun x => x.1 == path)

/-- The subdivision `path` exists and is in force. -/
def live (a : Art) (path : String) : Bool :=
  a.status.isLive && (path == "" || a.subs.any (fun x => x.1 == path && x.2.isLive))

/-- Number of subdivisions in `a` carrying designation `path` (≥ 2 means duplicate designation). -/
def count (a : Art) (path : String) : Nat :=
  (a.subs.filter (fun x => x.1 == path)).length

theorem live_has {a : Art} {p : String} (h : a.live p = true) : a.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, h | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl h
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Art

/-- Complete index of article numbers appearing in a statute (in printed order). -/
structure LawIndex where
  law : String
  title : String
  nums : List String
  deriving DecidableEq, Repr, Inhabited

namespace LawIndex

/-- Whether article number `n` appears in this statute's index. -/
def hasNum (idx : LawIndex) (n : String) : Bool :=
  idx.nums.any (fun x => x == n)

/-- How many times article number `n` appears in this statute (≥ 2 means duplicate article number). -/
def countNum (idx : LawIndex) (n : String) : Nat :=
  (idx.nums.filter (fun x => x == n)).length

end LawIndex

/-- Fast deterministic 64-bucket key for an article number string, enabling O(N/64) kernel
    reduction even on 2,000+ article national codes (e.g. Código Civil, Código de Comercio). -/
def bucketKey (s : String) : Nat :=
  (s.toList.foldl (fun acc c => (acc * 31 + c.toNat) % 64) 0)

/-- 64-bucket partitioned article index for large national statutes. -/
structure BucketIndex where
  law : String
  title : String
  buckets : List (Nat × List String)
  deriving DecidableEq, Repr, Inhabited

namespace BucketIndex

/-- Look up the list of article numbers in bucket `k`. -/
def getBucket (idx : BucketIndex) (k : Nat) : List String :=
  match idx.buckets.find? (fun p => p.1 == k) with
  | some p => p.2
  | none => []

/-- Whether article number `n` appears in its hash bucket of `idx`. -/
def hasNum (idx : BucketIndex) (n : String) : Bool :=
  (idx.getBucket (bucketKey n)).any (fun x => x == n)

/-- How many times article number `n` appears in its hash bucket of `idx`. -/
def countNum (idx : BucketIndex) (n : String) : Nat :=
  ((idx.getBucket (bucketKey n)).filter (fun x => x == n)).length

end BucketIndex

/-- Indexed lookup in a subdivision list. -/
def nth : List (String × Status) → Nat → Option (String × Status)
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem : ∀ (l : List (String × Status)) (i : Nat) (x : String × Status),
    nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | y :: ys, 0, x, h => by
      simp only [nth, Option.some.injEq] at h
      subst h
      exact List.mem_cons.2 (Or.inl rfl)
  | y :: ys, i + 1, x, h => by
      simp only [nth] at h
      exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

/-- A concrete place in Salvadoran law: an article, a subdivision path (`""` for the whole article),
    and the position of that subdivision in `art.subs` (`none` for the article itself) so kernel
    checks run in O(1) lookup depth. -/
structure Loc where
  art : Art
  path : String
  idx : Option Nat
  deriving DecidableEq, Repr, Inhabited

namespace Loc

/-- The place exists in the statute's structure. -/
def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some x => x.1 == l.path
    | none => false

/-- The place exists and is currently in force. -/
def inForce (l : Loc) : Bool :=
  l.art.status.isLive &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some x => x.1 == l.path && x.2.isLive
    | none => false

theorem valid_has {l : Loc} (h : l.valid = true) : l.art.has l.path = true := by
  obtain ⟨a, p, i⟩ := l
  cases i with
  | none =>
    simp only [valid, beq_iff_eq] at h
    simp [Art.has, h]
  | some i =>
    simp only [valid] at h
    cases hx : nth a.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, beq_iff_eq] at h
      simp only [Art.has, Bool.or_eq_true, List.any_eq_true, beq_iff_eq]
      exact Or.inr ⟨x, nth_mem _ _ _ hx, h⟩

theorem inForce_live {l : Loc} (h : l.inForce = true) : l.art.live l.path = true := by
  obtain ⟨a, p, i⟩ := l
  simp only [inForce, Bool.and_eq_true] at h
  obtain ⟨ha, h⟩ := h
  cases i with
  | none =>
    simp only [beq_iff_eq] at h
    simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at ha ⊢
    exact ⟨ha, Or.inl h⟩
  | some i =>
    cases hx : nth a.subs i with
    | none => simp [hx] at h
    | some x =>
      simp only [hx, Bool.and_eq_true, beq_iff_eq] at h
      simp only [Art.live, Bool.and_eq_true, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at ha ⊢
      exact ⟨ha, Or.inr ⟨x, nth_mem _ _ _ hx, h⟩⟩

end Loc

/-- A cross-reference extracted from the official text of `src` pointing to `dst`. -/
structure Ref where
  src : Loc
  dst : Loc
  quote : String
  deriving DecidableEq, Repr, Inhabited

/-- A reference is sound when `src` exists and `dst` exists and is in force. -/
def Ref.ok (r : Ref) : Bool := r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true := by
  simp only [Ref.ok, Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩

theorem Ref.all_sound {rs : List Ref} (h : rs.all Ref.ok = true) :
    ∀ r ∈ rs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true := by
  intro r hr
  exact Ref.ok_sound (List.all_eq_true.1 h r hr)

end EsLaw
