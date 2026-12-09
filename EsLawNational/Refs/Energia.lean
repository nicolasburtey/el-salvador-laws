import EsLaw.Kernel.Basic
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Constitucional
import EsLawNational.Laws.Energia
import EsLawNational.Laws.Mercantil_1
import EsLawNational.Laws.Tributaria_1

open EsLaw

namespace EsLawNational.Refs.Energia

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_1009664.art_5, path := "", idx := none }, dst := { art := EsLawNational.SV_1009664.art_4, path := "", idx := none }, quote := "tablecido en el inciso segundo del artículo 4 de la presente ley, los directores suplentes deberán asistir, pr" },
  { src := { art := EsLawNational.SV_1073502.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_12, path := "", idx := none }, quote := "ico favorable al que se refiere el artículo 12, la Dirección General emitirá resolución en la que se otorgue la" },
  { src := { art := EsLawNational.SV_1073502.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_10, path := "", idx := none }, quote := "cumplimiento de lo previsto en los artículos 10, 12, 13 y 14 de la presente ley. Ante un dictamen técnico desfavorable o" },
  { src := { art := EsLawNational.SV_1073502.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_13, path := "", idx := none }, quote := "cumplimiento de lo previsto en los artículos 10, 12, 13 y 14 de la presente ley. Ante un dictamen técnico desfavorable o" },
  { src := { art := EsLawNational.SV_1073502.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_14, path := "", idx := none }, quote := "cumplimiento de lo previsto en los artículos 10, 12, 13 y 14 de la presente ley. Ante un dictamen técnico desfavorable o" },
  { src := { art := EsLawNational.SV_1073502.art_28, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_26, path := "", idx := none }, quote := "o de la denuncia establecida en el artículo 26, procederá, dentro de las veinticuatro horas siguientes de recib" },
  { src := { art := EsLawNational.SV_1073502.art_72, path := "", idx := none }, dst := { art := EsLawNational.SV_1073502.art_70, path := "", idx := none }, quote := "reglamento especial previsto en el Art. 70 de la presente ley. Coordinación con Fuerzas de Seguridad" },
  { src := { art := EsLawNational.SV_1104426.art_18, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_22, path := "", idx := none }, quote := "indicados en el inciso primero del artículo 22 de esta ley, sin que el autorizado solicite la concesión corresp" },
  { src := { art := EsLawNational.SV_1104426.art_22, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_30, path := "lit:b", idx := some 1 }, quote := "se establece en el literal b) del artículo 30 de esta ley. Esta solicitud de concesión deberá ser presentada a" },
  { src := { art := EsLawNational.SV_1104426.art_22, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_38, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 38 de la presente ley. Dicha solicitud e información servirá a la D" },
  { src := { art := EsLawNational.SV_1104426.art_22, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_6, path := "", idx := none }, quote := "e acuerdo con lo establecido en el artículo 6 de esta ley. Obligaciones de los autorizados para la exploració" },
  { src := { art := EsLawNational.SV_1104426.art_38, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_30, path := "lit:b", idx := some 1 }, quote := "esto regulado en el literal b) del artículo 30 de la presente ley, la solicitud de concesión deberá cumplir los" },
  { src := { art := EsLawNational.SV_1104426.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_30, path := "lit:c", idx := some 2 }, quote := "esto regulado en el literal c) del artículo 30, el interesado deberá presentar solicitud por escrito a la DGEHM" },
  { src := { art := EsLawNational.SV_1104426.art_41, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_38, path := "", idx := none }, quote := "de concesión a que se refieren los artículos 38 y 40 de la presente ley, la DGEHM notificará al interesado si la soli" },
  { src := { art := EsLawNational.SV_1104426.art_41, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_40, path := "", idx := none }, quote := "de concesión a que se refieren los artículos 38 y 40 de la presente ley, la DGEHM notificará al interesado si la soli" },
  { src := { art := EsLawNational.SV_1104426.art_44, path := "", idx := none }, dst := { art := EsLawNational.CN.art_193, path := "", idx := none }, quote := "e y los efectos establecidos en el artículo 193 de la Constitución. En dicho decreto se establecerán los procedi" },
  { src := { art := EsLawNational.SV_1104426.art_45, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_30, path := "", idx := none }, quote := "de la concesión, de acuerdo con el artículo 30 de esta ley. Si el concesionario obtuvo la concesión habiendo re" },
  { src := { art := EsLawNational.SV_1104426.art_45, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_53, path := "lit:e", idx := some 4 }, quote := "o establecido en el literal e) del artículo 53 de la presente ley. Toda la documentación señalada en el present" },
  { src := { art := EsLawNational.SV_1104426.art_45, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_43, path := "", idx := none }, quote := "smos términos de lo indicado en el artículo 43 de la presente ley. Contraprestación por la concesión" },
  { src := { art := EsLawNational.SV_1104426.art_54, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_53, path := "", idx := none }, quote := "uden los literales c), d) y e) del artículo 53 de esta ley, serán declaradas por la Asamblea Legislativa bajo e" },
  { src := { art := EsLawNational.SV_1104426.art_55, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_53, path := "", idx := none }, quote := "s en los literales a), b) y f) del artículo 53 de la presente ley, las instalaciones y demás bienes necesarios" },
  { src := { art := EsLawNational.SV_1104426.art_55, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_4, path := "", idx := none }, quote := "ersonas jurídicas enumeradas en el artículo 4 de esta ley, quienes podrán adquirir los bienes, equipos e insta" },
  { src := { art := EsLawNational.SV_1104426.art_55, path := "", idx := none }, dst := { art := EsLawNational.SV_1104426.art_53, path := "lit:d", idx := some 3 }, quote := "En el supuesto del literal d) del artículo 53 de la presente ley, el concesionario deberá retirar, a su costo," },
  { src := { art := EsLawNational.SV_1104426.art_55, path := "", idx := none }, dst := { art := EsLawNational.CN.art_112, path := "", idx := none }, quote := "istro de energía de conformidad al artículo 112 de la Constitución de la República, manteniendo la DGEHM la facu" },
  { src := { art := EsLawNational.SV_1105025.art_2, path := "", idx := none }, dst := { art := EsLawNational.SV_1105025.art_1, path := "", idx := none }, quote := "ones de servicios enunciados en el artículo 1 de las presentes disposiciones. b) Exención total por el perío" },
  { src := { art := EsLawNational.SV_1105025.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_1105025.art_1, path := "", idx := none }, quote := "s que se ha hecho referencia en el artículo 1 de este decreto, se considerarán como no gravables para los efec" },
  { src := { art := EsLawNational.SV_1105025.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_559356.art_4, path := "", idx := none }, quote := "los efectos de lo dispuesto en el artículo 4 numeral 1 de la Ley de Impuesto sobre la Renta, hasta la complet" },
  { src := { art := EsLawNational.SV_1105025.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_1105025.art_1, path := "", idx := none }, quote := "las actividades relacionadas en el artículo 1 de este decreto, para el beneficio exclusivo de la ejecución de" },
  { src := { art := EsLawNational.SV_1105025.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_558821.art_260, path := "", idx := none }, quote := "on el procedimiento regulado en el artículo 260 del Código Tributario. Además, la Administración Tributaria debe" },
  { src := { art := EsLawNational.SV_1105025.art_5, path := "", idx := none }, dst := { art := EsLawNational.SV_1105025.art_1, path := "", idx := none }, quote := "on el programa a que se refiere el artículo 1 de las presentes disposiciones. La Dirección General de Impuesto" },
  { src := { art := EsLawNational.SV_1105025.art_6, path := "", idx := none }, dst := { art := EsLawNational.SV_558821.art_147, path := "", idx := none }, quote := "r el plazo y forma indicados en el artículo 147 del Código Tributario. Asimismo, deberán presentar las declaraci" },
  { src := { art := EsLawNational.SV_559462.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_721, path := "", idx := none }, quote := "ta todos los efectos que señala el Art. 721 del Código Civil. (1) El Juez proveerá resolución mandando oír d" },
  { src := { art := EsLawNational.SV_559631.art_7, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_5, path := "", idx := none }, quote := "generación no contempladas en los Artículos 5 y 6, así como las de transmisión, distribución y comercialización de" },
  { src := { art := EsLawNational.SV_559631.art_7, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_6, path := "", idx := none }, quote := "generación no contempladas en los Artículos 5 y 6, así como las de transmisión, distribución y comercialización de" },
  { src := { art := EsLawNational.SV_559631.art_12, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_5, path := "", idx := none }, quote := "s se atenderá a lo dispuesto en el Art. 5 de la presente Ley. (8)" },
  { src := { art := EsLawNational.SV_559631.art_15, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_13, path := "", idx := none }, quote := "se cumpla con lo establecido en el artículo 13." },
  { src := { art := EsLawNational.SV_559631.art_32_B, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_2, path := "", idx := none }, quote := "e los criterios establecidos en el artículo 2 de la presente ley. (12) Los precios establecidos para los contr" },
  { src := { art := EsLawNational.SV_559631.art_33, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_2, path := "", idx := none }, quote := "mplimiento de lo establecido en el artículo 2 de la presente ley. Para tales efectos dicha Dirección podrá req" },
  { src := { art := EsLawNational.SV_559631.art_37, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_223, path := "", idx := none }, quote := "los asuntos a que se refieren los artículos 223 y 224 del Código de Comercio o aquellas que expresamente le correspond" },
  { src := { art := EsLawNational.SV_559631.art_37, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_224, path := "", idx := none }, quote := "los asuntos a que se refieren los artículos 223 y 224 del Código de Comercio o aquellas que expresamente le correspond" },
  { src := { art := EsLawNational.SV_559631.art_61, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_32, path := "", idx := none }, quote := "culo, así como los señalados en el artículo 32 serán públicos, los que deberán ser presentados dentro de los qu" },
  { src := { art := EsLawNational.SV_559631.art_70, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_66, path := "", idx := none }, quote := "conformidad con lo dispuesto en el artículo 66 de la presente Ley. (3)" },
  { src := { art := EsLawNational.SV_559631.art_79, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_67, path := "", idx := none }, quote := "de acuerdo con lo dispuesto en el art. 67 de la presente ley; y, (3) (6) (9) e) Los cargos de comerciali" },
  { src := { art := EsLawNational.SV_559631.art_79, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_2, path := "", idx := none }, quote := "omando en cuenta lo indicado en el Art. 2 de la presente ley. (11)" },
  { src := { art := EsLawNational.SV_559631.art_104, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_32, path := "", idx := none }, quote := "los informes a que se refieren los artículos 32 y 61 de la presente Ley; (3) d) No inscribir en forma oportuna los" },
  { src := { art := EsLawNational.SV_559631.art_104, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_61, path := "", idx := none }, quote := "los informes a que se refieren los artículos 32 y 61 de la presente Ley; (3) d) No inscribir en forma oportuna los" },
  { src := { art := EsLawNational.SV_559631.art_116, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_122, path := "", idx := none }, quote := "s consumidores a que se refiere el artículo 122." },
  { src := { art := EsLawNational.SV_559631.art_122_C, path := "", idx := none }, dst := { art := EsLawNational.SV_559631.art_69, path := "", idx := none }, quote := "ansmisión a que hace referencia el artículo 69 de la presente Ley, deberá ser presentado a la SIGET para su apr" },
  { src := { art := EsLawNational.SV_559746.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_559746.art_2, path := "", idx := none }, quote := "lan a que se hace referencia en el Artículo 2 de esta Ley, CEL quedará facultada para: a) Transformar, fusio" },
  { src := { art := EsLawNational.SV_559746.art_10, path := "", idx := none }, dst := { art := EsLawNational.SV_559746.art_3, path := "lit:e", idx := some 4 }, quote := "istas: Tal como se establece en el Artículo 3 Literal e) de la presente Ley, el plan de gestión regulará todas" },
  { src := { art := EsLawNational.SV_559746.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_559746.art_3, path := "lit:e", idx := some 4 }, quote := "a que se refiere el Literal e) del Art. 3, y el Art. 10 de la presente Ley, deberá ser aprobado por la Asa" },
  { src := { art := EsLawNational.SV_559746.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_559746.art_10, path := "", idx := none }, quote := "ere el Literal e) del Art. 3, y el Art. 10 de la presente Ley, deberá ser aprobado por la Asamblea Legislat" },
  { src := { art := EsLawNational.SV_559746.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_559746.art_3, path := "lit:g", idx := some 6 }, quote := "hacer referencia el Literal g) del Art. 3, de esta Ley." },
  { src := { art := EsLawNational.SV_665403.art_12, path := "", idx := none }, dst := { art := EsLawNational.CN.art_193, path := "", idx := none }, quote := "e y los efectos establecidos en el artículo 193 de la Constitución. En dicho decreto se establecerán los procedi" },
  { src := { art := EsLawNational.SV_665403.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_665403.art_22, path := "", idx := none }, quote := "do en los literales b, c, y d, del artículo 22 de esta misma ley." },
  { src := { art := EsLawNational.SV_665403.art_26, path := "", idx := none }, dst := { art := EsLawNational.CN.art_112, path := "", idx := none }, quote := "as instalaciones de conformidad al artículo 112 de la Constitución de la República, a fin de garantizar la conti" },
  { src := { art := EsLawNational.SV_665403.art_27, path := "", idx := none }, dst := { art := EsLawNational.SV_665403.art_9, path := "", idx := none }, quote := "publicaciones a que se refiere el artículo 9 de esta ley; en todo caso, se requerirá un informe técnico favor" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Energia
