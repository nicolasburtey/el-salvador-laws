import EsLaw.Kernel.Basic
import EsLaw.Laws.LAF

namespace EsLaw.Refs.LAF

def validRefs : List Ref := [
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LAF
