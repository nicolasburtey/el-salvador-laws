import EsLaw.Kernel.Basic
import EsLaw.Laws.LCCME

namespace EsLaw.Refs.LCCME

def validRefs : List Ref := [
  { src := { art := EsLaw.LCCME.art_17, path := "", idx := none }, dst := { art := EsLaw.LCCME.art_6, path := "", idx := none }, quote := "erán en la forma establecida en el Artículo 6 y siguientes de esta Ley. CONTABILIDAD" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LCCME
