import EsLaw.Kernel.Basic
import EsLawNational.Laws.Social

open EsLaw

namespace EsLawNational.Refs.Social

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_681012.art_9, path := "", idx := none }, dst := { art := EsLawNational.SV_681012.art_2, path := "", idx := none }, quote := "cordancia con lo establecido en el artículo 2 de esta ley. Componente de Inclusión Social" },
  { src := { art := EsLawNational.SV_681012.art_51, path := "", idx := none }, dst := { art := EsLawNational.SV_681012.art_44, path := "", idx := none }, quote := "asesoría técnica establecida en el artículo 44 de esta ley, deberá hacerse en un período no mayor a 60 días, co" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Social
