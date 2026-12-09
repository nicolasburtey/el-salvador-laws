import EsLaw.Kernel.Basic
import EsLawNational.Laws.DerechosHumanos
import EsLawNational.Laws.Penal_1

open EsLaw

namespace EsLawNational.Refs.DerechosHumanos

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_559217.art_1, path := "", idx := none }, dst := { art := EsLawNational.SV_559483.art_6, path := "", idx := none }, quote := "s personas a las que se refiere el artículo 6 de la Ley de Reconciliación Nacional, contenida en el Decreto Le" },
  { src := { art := EsLawNational.SV_559217.art_2, path := "", idx := none }, dst := { art := EsLawNational.SV_558819.art_151, path := "", idx := none }, quote := "además de los especificados en el artículo 151 del Código Penal, se considerarán también como delitos políticos" },
  { src := { art := EsLawNational.SV_559217.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_558819.art_400, path := "", idx := none }, quote := "pificados en el inciso segundo del artículo 400 del Código Penal, cuando éstos lo fuesen con ánimo de lucro, enc" },
  { src := { art := EsLawNational.SV_559217.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_558819.art_220, path := "", idx := none }, quote := "tro y extorsión tipificados en los artículos 220 y 257 del Código Penal y los comprendidos en la Ley Reguladora de las" },
  { src := { art := EsLawNational.SV_559217.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_558819.art_257, path := "", idx := none }, quote := "tro y extorsión tipificados en los artículos 220 y 257 del Código Penal y los comprendidos en la Ley Reguladora de las" },
  { src := { art := EsLawNational.SV_559431.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_559431.art_34, path := "", idx := none }, quote := "tablecido en el inciso segundo del Art. 34 de esta Ley. Para llevar a cabo las visitas a los diferentes lug" },
  { src := { art := EsLawNational.SV_559686.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_559686.art_12, path := "", idx := none }, quote := "istrativas según lo previsto en el Art. 12 de la presente Ley." },
  { src := { art := EsLawNational.SV_559686.art_13, path := "", idx := none }, dst := { art := EsLawNational.SV_559686.art_6, path := "", idx := none }, quote := "os Ministerios a que se refiere el Art. 6, para los efectos de la presente Ley. Esta Subcomisión estará co" },
  { src := { art := EsLawNational.SV_559686.art_19, path := "", idx := none }, dst := { art := EsLawNational.SV_559686.art_13, path := "", idx := none }, quote := "a la que se hace referencia en el Art. 13 de la presente Ley, la solicitud para su evaluación; así también" },
  { src := { art := EsLawNational.SV_559686.art_34, path := "", idx := none }, dst := { art := EsLawNational.SV_559686.art_28, path := "", idx := none }, quote := "ar al mismo, de conformidad con el Art. 28 de la Convención sobre el Estatuto de los Refugiados, de 1951. D" },
  { src := { art := EsLawNational.SV_559686.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_559686.art_1, path := "", idx := none }, quote := "numeraos en la Sección \"C A A\" del Artículo 1, de la Convención sobre el Estatuto de los Refugiados, que pueda" },
  { src := { art := EsLawNational.SV_584498.art_41, path := "", idx := none }, dst := { art := EsLawNational.SV_584498.art_39, path := "", idx := none }, quote := "dependencia a la que se refiere el artículo 39 de esta ley, la infracción a las normas para la efectiva aplicac" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.DerechosHumanos
