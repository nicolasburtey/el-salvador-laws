import EsLaw.Kernel.Basic
import EsLaw.Laws.LB
import EsLaw.Laws.LIM

namespace EsLaw.Refs.LIM

def validRefs : List Ref := [
  { src := { art := EsLaw.LIM.art_7, path := "", idx := none }, dst := { art := EsLaw.LIM.art_1, path := "", idx := none }, quote := "l tipo de cambio establecido en el Art. 1 de esta ley. Asimismo, los cheques y los demás títulos valores q" },
  { src := { art := EsLaw.LIM.art_9, path := "", idx := none }, dst := { art := EsLaw.LIM.art_1, path := "", idx := none }, quote := "l tipo de cambio establecido en el Art. 1 de esta Ley y aquella estará obligada a realizar la reposición." },
  { src := { art := EsLaw.LIM.art_24, path := "", idx := none }, dst := { art := EsLaw.LB.art_44, path := "", idx := none }, quote := "va de liquidez a que se refiere el Art. 44 de la Ley de Bancos, obligatoriamente será constituida en la for" },
  { src := { art := EsLaw.LIM.art_24, path := "", idx := none }, dst := { art := EsLaw.LB.art_45, path := "", idx := none }, quote := "conformidad a lo establecido en el Art. 45 de la Ley de Bancos\"." }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LIM
