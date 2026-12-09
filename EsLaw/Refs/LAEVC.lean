import EsLaw.Kernel.Basic
import EsLaw.Laws.LAEVC
import EsLaw.Laws.LMV

namespace EsLaw.Refs.LAEVC

def validRefs : List Ref := [
  { src := { art := EsLaw.LAEVC.art_56, path := "", idx := none }, dst := { art := EsLaw.LAEVC.art_53, path := "", idx := none }, quote := "la Depositaria en los términos del artículo 53 de esta Ley." },
  { src := { art := EsLaw.LAEVC.art_61, path := "", idx := none }, dst := { art := EsLaw.LAEVC.art_46, path := "", idx := none }, quote := "s, se estará a lo dispuesto por el artículo 46 de esta Ley. CAPITULO VII DISPOSICIONES FINALES Beneficiarios" },
  { src := { art := EsLaw.LAEVC.art_70, path := "", idx := none }, dst := { art := EsLaw.LAEVC.art_65, path := "", idx := none }, quote := "Para los efectos del Artículo 65 de esta Ley y en tanto no existan en el país entidades legalment" },
  { src := { art := EsLaw.LAEVC.art_71, path := "", idx := none }, dst := { art := EsLaw.LAEVC.art_25, path := "", idx := none }, quote := "las constancias mencionadas en el Artículo 25 de esta Ley." },
  { src := { art := EsLaw.LAEVC.art_73, path := "", idx := none }, dst := { art := EsLaw.LMV.art_9, path := "lit:g", idx := some 6 }, quote := "Para los efectos del Artículo 9, literal g) de la Ley del Mercado de Valores, y siempre que proc" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LAEVC
