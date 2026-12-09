import EsLaw.Kernel.Basic
import EsLaw.Laws.LRSIHC

namespace EsLaw.Refs.LRSIHC

def validRefs : List Ref := [
  { src := { art := EsLaw.LRSIHC.art_11, path := "", idx := none }, dst := { art := EsLaw.LRSIHC.art_10, path := "", idx := none }, quote := "los documentos a que se refiere el artículo 10, en un plazo no mayor de sesenta días calendario. Registro" },
  { src := { art := EsLaw.LRSIHC.art_14, path := "", idx := none }, dst := { art := EsLaw.LRSIHC.art_7, path := "", idx := none }, quote := "conformidad a lo establecido en el artículo 7 de la presente Ley; g) Actualización: Todo consumidor o client" },
  { src := { art := EsLaw.LRSIHC.art_28, path := "", idx := none }, dst := { art := EsLaw.LRSIHC.art_19, path := "", idx := none }, quote := "Incurrir en las prohibiciones del artículo 19 de esta Ley. h) Acceder a la base de datos de una agencia de i" },
  { src := { art := EsLaw.LRSIHC.art_30, path := "", idx := none }, dst := { art := EsLaw.LRSIHC.art_24, path := "", idx := none }, quote := "N PERJUICIO DE LO DISPUESTO EN LOS ARTÍCULOS 24 Y 25 DE ESTA LEY. (2) LA DEFENSORÍA DEL CONSUMIDOR O LA SUPERINTENDEN" },
  { src := { art := EsLaw.LRSIHC.art_30, path := "", idx := none }, dst := { art := EsLaw.LRSIHC.art_25, path := "", idx := none }, quote := "N PERJUICIO DE LO DISPUESTO EN LOS ARTÍCULOS 24 Y 25 DE ESTA LEY. (2) LA DEFENSORÍA DEL CONSUMIDOR O LA SUPERINTENDEN" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LRSIHC
