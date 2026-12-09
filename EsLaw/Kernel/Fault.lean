import EsLaw.Kernel.Basic

/-!
# Fault Taxonomy & Kernel-Checked Evidence

Faults are grouped into the five analytical families:
* **reference**: dangling citations (`danglingRef`), citations to derogated/repealed provisions
  (`refToDerogated`), self-references (`selfReference`), and mis-aimed citations (`wrongReference`).
* **numbering**: duplicate article numbers (`duplicateArticle`), duplicate subdivision designations
  (`duplicateSubdivision`), skipped article numbers (`articleGap`), skipped subdivisions (`subdivisionGap`).
* **wording**: unbalanced parentheses (`unbalancedParens`), figure/conversion slips (`figureSlip`),
  wording errors (`wrongWord`).
* **logic**: conflicting rules (`contradiction`), conflicting definitions (`conflictingDefinition`),
  circular definitions (`circularDefinition`), impossible/vacuous rules (`impossibleRule`),
  numerical inconsistencies (`numericInconsistency`).
* **outdated**: references to abolished/merged institutions (`staleInstitution`), superseded laws
  (`supersededLawRef`), pre-dollarization colones amounts (`preDollarizationFigure`), or expired
  deadlines (`expiredDeadline`).

`Evidence.proves` strictly distinguishes **kernel-proved structural faults** from **mechanical/reading
findings** so readers always know what Lean proved vs. what requires legal reading.
-/

namespace EsLaw

inductive Family where
  | reference
  | numbering
  | wording
  | logic
  | outdated
  deriving DecidableEq, Repr, Inhabited

inductive FaultKind where
  | danglingRef
  | refToDerogated
  | selfReference
  | wrongReference
  | duplicateArticle
  | duplicateSubdivision
  | articleGap
  | subdivisionGap
  | unbalancedParens
  | figureSlip
  | wrongWord
  | contradiction
  | conflictingDefinition
  | circularDefinition
  | impossibleRule
  | numericInconsistency
  | staleInstitution
  | supersededLawRef
  | preDollarizationFigure
  | expiredDeadline
  deriving DecidableEq, Repr, Inhabited

def FaultKind.family : FaultKind → Family
  | .danglingRef | .refToDerogated | .selfReference | .wrongReference => .reference
  | .duplicateArticle | .duplicateSubdivision | .articleGap | .subdivisionGap => .numbering
  | .unbalancedParens | .figureSlip | .wrongWord => .wording
  | .contradiction | .conflictingDefinition | .circularDefinition | .impossibleRule | .numericInconsistency => .logic
  | .staleInstitution | .supersededLawRef | .preDollarizationFigure | .expiredDeadline => .outdated

/-- Parenthesis balance check outside quotation marks (`"..."`, `“...”`, `«...»`).
    Returns `true` if parentheses fail to balance. -/
def parensUnbalanced : List Char → Option Char → Nat → Bool
  | [], _, d => d != 0
  | c :: cs, some e, d =>
    if c = e then parensUnbalanced cs none d else parensUnbalanced cs (some e) d
  | c :: cs, none, d =>
    if c = '“' then parensUnbalanced cs (some '”') d
    else if c = '«' then parensUnbalanced cs (some '»') d
    else if c = '"' then parensUnbalanced cs (some '"') d
    else if c = '(' then parensUnbalanced cs none (d + 1)
    else if c = ')' then
      match d with
      | 0 => true
      | d + 1 => parensUnbalanced cs none d
    else parensUnbalanced cs none d

inductive Evidence where
  /-- Proved: cited article number does not exist in target statute's index. -/
  | notInLaw (num : String) (idx : LawIndex)
  /-- Proved (fast 64-bucket index): cited article number does not exist in target statute. -/
  | notInBucket (num : String) (idx : BucketIndex)
  /-- Proved: cited subdivision path does not exist in target article. -/
  | missingSub (a : Art) (path : String)
  /-- Proved: cited article or subdivision exists but is derogated/inactive. -/
  | inactive (a : Art) (path : String)
  /-- Proved: article number appears two or more times in the same statute. -/
  | duplicateArt (num : String) (idx : LawIndex)
  /-- Proved (fast 64-bucket index): article number appears two or more times in the same statute. -/
  | duplicateBucketArt (num : String) (idx : BucketIndex)
  /-- Proved: subdivision designation appears two or more times in the same article. -/
  | duplicateSub (a : Art) (path : String)
  /-- Proved: article numbering skips `skipped` between existing `before` and `after`. -/
  | artGap (idx : LawIndex) (before skipped after : String)
  /-- Proved (fast 64-bucket index): article numbering skips `skipped` between existing `before` and `after`. -/
  | bucketArtGap (idx : BucketIndex) (before skipped after : String)
  /-- Proved: subdivision numbering skips `skipped` between existing `before` and `after`. -/
  | subGap (a : Art) (before skipped after : String)
  /-- Proved: article cites itself explicitly as if citing another provision. -/
  | selfCite (a : Art) (path : String)
  /-- Proved: characters of the quoted provision have unbalanced parentheses. -/
  | parens (chars : List Char)
  /-- Mechanical: provision names an abolished/superseded institution or statute as current. -/
  | staleEntity (entity replacement : String)
  /-- Mechanical / Reading: conflicting definition or rule across two live locations. -/
  | overlap (other : Loc) (term why : String)
  /-- Mechanical / Reading: confirmed reading finding against official text. -/
  | reading (quote why : String)
  deriving DecidableEq, Repr, Inhabited

/-- Kernel-decidable verification of a piece of evidence. -/
def Evidence.check : Evidence → Bool
  | .notInLaw num idx => !idx.hasNum num
  | .notInBucket num idx => !idx.hasNum num
  | .missingSub a p => !a.has p
  | .inactive a p => a.has p && !a.live p
  | .duplicateArt num idx => decide (idx.countNum num ≥ 2)
  | .duplicateBucketArt num idx => decide (idx.countNum num ≥ 2)
  | .duplicateSub a p => decide (a.count p ≥ 2)
  | .artGap idx b s a => idx.hasNum b && !idx.hasNum s && idx.hasNum a
  | .bucketArtGap idx b s a => idx.hasNum b && !idx.hasNum s && idx.hasNum a
  | .subGap a b s n => a.has b && !a.has s && a.has n
  | .selfCite a p => a.has p
  | .parens cs => parensUnbalanced cs none 0
  | .staleEntity e r => e != "" && r != ""
  | .overlap o t w => o.valid && t != "" && w != ""
  | .reading q w => q != "" && w != ""

/-- Whether the evidence is a formal kernel proof from official structure (vs. mechanical/reading). -/
def Evidence.proves : Evidence → Bool
  | .staleEntity _ _ | .overlap _ _ _ | .reading _ _ => false
  | _ => true

structure Fault where
  id : String
  kind : FaultKind
  site : Loc
  words : String
  evidence : Evidence
  note : String := ""
  deriving DecidableEq, Repr, Inhabited

def Fault.ok (f : Fault) : Bool := f.site.valid && f.evidence.check

/-- For parenthesis faults, ties the checked character list directly to `f.words`. -/
def Fault.counted (f : Fault) : Prop :=
  match f.evidence with
  | .parens cs => f.words = String.ofList cs
  | _ => True

end EsLaw
