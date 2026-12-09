import EsLaw.Kernel.Basic
import EsLawNational.Laws.Civil_1
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Civil_3

open EsLaw

namespace EsLawNational.Refs.Civil_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_1029063.art_6, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_25, path := "", idx := none }, quote := "critura pública, de conformidad al artículo 25 de la presente Ley; en dicha declaración, el titular del inmuebl" },
  { src := { art := EsLawNational.SV_1029063.art_9, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_10, path := "", idx := none }, quote := "al procedimiento establecido en el artículo 10, de la presente Ley y que puedan comprobar con documentación feh" },
  { src := { art := EsLawNational.SV_1029063.art_10, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_9, path := "", idx := none }, quote := "que se refiere el inciso final del artículo 9, siempre bajo pena de precederse conforme el régimen sancionator" },
  { src := { art := EsLawNational.SV_1029063.art_10, path := "", idx := none }, dst := { art := EsLawNational.SV_612167.art_11, path := "", idx := none }, quote := "sarrollador Parcelario conforme al artículo 11 de la Ley Especial de Lotificaciones y Parcelaciones para Uso Ha" },
  { src := { art := EsLawNational.SV_1029063.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_10, path := "", idx := none }, quote := "conformidad al inciso segundo del artículo 10 de la presente Ley. En el caso que el trámite se realice en el M" },
  { src := { art := EsLawNational.SV_1029063.art_13, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_2, path := "lit:d", idx := some 3 }, quote := "aplicación de las exclusiones del artículo 2, literal d) de la presente Ley. Para lo anterior y si además la" },
  { src := { art := EsLawNational.SV_1029063.art_14, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_5, path := "", idx := none }, quote := "esponsables solidarios conforme al artículo 5 de la presente Ley, considerar al menos una solución conforme a" },
  { src := { art := EsLawNational.SV_1029063.art_14, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_13, path := "", idx := none }, quote := "ue se refiere el inciso cuarto del artículo 13 de la presente Ley. La autoridad competente deberá pronunciarse" },
  { src := { art := EsLawNational.SV_1029063.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_33, path := "", idx := none }, quote := "ndono del proceso tipificado en el artículo 33 y se procederá a aplicar el régimen sancionatorio establecido en" },
  { src := { art := EsLawNational.SV_1029063.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_16, path := "", idx := none }, quote := "la, o en los casos regulados en el artículo 16 de la presente Ley. Modificación a la Resolución de Regularizac" },
  { src := { art := EsLawNational.SV_1029063.art_19, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_8, path := "", idx := none }, quote := "Las autoridades mencionadas en el artículo 8 de la presente Ley, tendrán la facultad de inspección, control y" },
  { src := { art := EsLawNational.SV_1029063.art_21, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_1, path := "", idx := none }, quote := "o habitacional a que se refiere el artículo 1 de la presente Ley, quedan excluidas de la aplicación del proces" },
  { src := { art := EsLawNational.SV_1029063.art_21, path := "", idx := none }, dst := { art := EsLawNational.SV_559407.art_27, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 27 de la Ley de Ingenieros Topógrafos. Dicho plano deberá expresar" },
  { src := { art := EsLawNational.SV_1029063.art_27, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_25, path := "", idx := none }, quote := "r la escritura a que se refiere el artículo 25 de esta Ley, para efectos de inscripción y transferencias poster" },
  { src := { art := EsLawNational.SV_1029063.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_612167.art_21, path := "", idx := none }, quote := "l contenido mínimo detallado en el artículo 21, literales “b” al “g” de la Ley Especial de Lotificaciones y Par" },
  { src := { art := EsLawNational.SV_1029063.art_33, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_25, path := "", idx := none }, quote := "miento del plazo establecido en el artículo 25 de la presente Ley, en relación a la presentación de los documen" },
  { src := { art := EsLawNational.SV_1029063.art_50, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_15, path := "", idx := none }, quote := "r las prórrogas relacionadas en el artículo 15, serán consideradas las que se hubiesen otorgado mediante los ac" },
  { src := { art := EsLawNational.SV_1029063.art_54, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_1334, path := "", idx := none }, quote := "tarán sujetos a lo dispuesto en el artículo 1,334 del Código Civil. En caso de muerte del lote-habiente, siempre y" },
  { src := { art := EsLawNational.SV_1029063.art_57, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_55, path := "", idx := none }, quote := "ciones u omisiones previstas en el artículo 55 de la presente Ley. El procedimiento sancionatorio que observará" },
  { src := { art := EsLawNational.SV_1029063.art_59, path := "", idx := none }, dst := { art := EsLawNational.SV_1029063.art_16, path := "", idx := none }, quote := "es descrito y el comprendido en el artículo 16, así como los ingresos que deban percibirse en concepto de multa" },
  { src := { art := EsLawNational.SV_1029063.art_62, path := "", idx := none }, dst := { art := EsLawNational.SV_612167.art_11, path := "", idx := none }, quote := "que para tales efectos estipula el artículo 11 y siguientes de la Ley Especial de Lotificaciones y Parcelacione" },
  { src := { art := EsLawNational.SV_1051899.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_1051899.art_1, path := "", idx := none }, quote := "n en los inmuebles descritos en el artículo 1 de este decreto y las que se construyan en el futuro, por parte" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Civil_1
