import EsLaw.Kernel.Basic
import EsLaw.Laws.LB
import EsLaw.Laws.LFI
import EsLaw.Laws.LMV

namespace EsLaw.Refs.LFI

def validRefs : List Ref := [
  { src := { art := EsLaw.LFI.art_8, path := "", idx := none }, dst := { art := EsLaw.LFI.art_14, path := "", idx := none }, quote := "e las situaciones previstas en los Arts. 14 y 17 de la presente Ley, respectivamente; y, g) Solvencia tributari" },
  { src := { art := EsLaw.LFI.art_8, path := "", idx := none }, dst := { art := EsLaw.LFI.art_17, path := "", idx := none }, quote := "e las situaciones previstas en los Arts. 14 y 17 de la presente Ley, respectivamente; y, g) Solvencia tributari" },
  { src := { art := EsLaw.LFI.art_9, path := "", idx := none }, dst := { art := EsLaw.LFI.art_14, path := "", idx := none }, quote := "y prohibiciones contenidas en los Arts. 14 y 17 de esta Ley, concurren en los Directores, administradores o acci" },
  { src := { art := EsLaw.LFI.art_9, path := "", idx := none }, dst := { art := EsLaw.LFI.art_17, path := "", idx := none }, quote := "y prohibiciones contenidas en los Arts. 14 y 17 de esta Ley, concurren en los Directores, administradores o acci" },
  { src := { art := EsLaw.LFI.art_13, path := "", idx := none }, dst := { art := EsLaw.LFI.art_15, path := "", idx := none }, quote := "n y se procederá de conformidad al artículo 15 de esta Ley. Inhabilidades de Directores y Administradores" },
  { src := { art := EsLaw.LFI.art_16, path := "", idx := none }, dst := { art := EsLaw.LFI.art_17, path := "", idx := none }, quote := "segundo de este artículo, y en el artículo 17 de la presente Ley para los accionistas controladores o relevant" },
  { src := { art := EsLaw.LFI.art_16, path := "", idx := none }, dst := { art := EsLaw.LFI.art_18, path := "", idx := none }, quote := "los incisos segundo y tercero del artículo 18 de esta Ley. Prohibiciones" },
  { src := { art := EsLaw.LFI.art_18, path := "", idx := none }, dst := { art := EsLaw.LFI.art_15, path := "", idx := none }, quote := "io procedimiento establecido en el artículo 15 de esta Ley, los referidos accionistas no podrán ejercer los der" },
  { src := { art := EsLaw.LFI.art_20, path := "", idx := none }, dst := { art := EsLaw.LFI.art_19, path := "", idx := none }, quote := "del monto establecido conforme al artículo 19 de esta Ley, sin perjuicio de lo regulado en el ordinal tercero" },
  { src := { art := EsLaw.LFI.art_21, path := "", idx := none }, dst := { art := EsLaw.LFI.art_19, path := "", idx := none }, quote := "ivel inferior al establecido en el artículo 19 de esta Ley, la Gestora tendrá un plazo máximo de sesenta días p" },
  { src := { art := EsLaw.LFI.art_23, path := "", idx := none }, dst := { art := EsLaw.LFI.art_22, path := "", idx := none }, quote := "do la garantía a que se refiere el artículo 22 de la presente Ley. El representante designado desempeñará las f" },
  { src := { art := EsLaw.LFI.art_24, path := "", idx := none }, dst := { art := EsLaw.LFI.art_77, path := "", idx := none }, quote := "de Vigilancia a que se refiere el artículo 77 de esta Ley; y, g) Otros actos y operaciones que por ser neces" },
  { src := { art := EsLaw.LFI.art_25, path := "", idx := none }, dst := { art := EsLaw.LFI.art_22, path := "", idx := none }, quote := "que la garantía establecida en el artículo 22 de esta Ley resultare insuficiente; j) Cumplir y velar porque" },
  { src := { art := EsLaw.LFI.art_29, path := "", idx := none }, dst := { art := EsLaw.LB.art_204, path := "", idx := none }, quote := "lacionadas a la Gestora las que el artículo 204 de la Ley de Bancos, señala como relacionadas con éstos. Tambié" },
  { src := { art := EsLaw.LFI.art_39, path := "", idx := none }, dst := { art := EsLaw.LFI.art_11, path := "", idx := none }, quote := "tora, a la que hace referencia el artículo 11 de esta Ley. Si la resolución es de revocatoria se deberá cancel" },
  { src := { art := EsLaw.LFI.art_39, path := "", idx := none }, dst := { art := EsLaw.LFI.art_94, path := "", idx := none }, quote := "erá observarse lo estipulado en el artículo 94 de esta Ley. La cancelación en el Registro, de la Gestora, no la" },
  { src := { art := EsLaw.LFI.art_41, path := "", idx := none }, dst := { art := EsLaw.LFI.art_39, path := "", idx := none }, quote := "vocatoria a que hace referencia el artículo 39 de la presente Ley, al Comité de Vigilancia, a fin que éste, den" },
  { src := { art := EsLaw.LFI.art_41, path := "", idx := none }, dst := { art := EsLaw.LFI.art_82, path := "", idx := none }, quote := "se observará lo establecido en el artículo 82 de esta Ley, excepto lo referente a los plazos y a lo dispuesto" },
  { src := { art := EsLaw.LFI.art_41, path := "", idx := none }, dst := { art := EsLaw.LFI.art_85, path := "", idx := none }, quote := "o se aplicará lo establecido en el artículo 85 de esta Ley a la Asamblea regulada por la presente disposición." },
  { src := { art := EsLaw.LFI.art_49, path := "", idx := none }, dst := { art := EsLaw.LFI.art_30, path := "", idx := none }, quote := "n deberá cumplir lo regulado en el artículo 30 de esta Ley. Prohibición para Entidades Financieras" },
  { src := { art := EsLaw.LFI.art_50, path := "", idx := none }, dst := { art := EsLaw.LFI.art_28, path := "", idx := none }, quote := "sto en adición a lo regulado en el artículo 28 de esta Ley. SECCION B FONDOS ABIERTOS Funcionamiento" },
  { src := { art := EsLaw.LFI.art_51, path := "", idx := none }, dst := { art := EsLaw.LFI.art_103, path := "", idx := none }, quote := "e conformidad a lo señalado en los Arts. 103 y siguientes de esta Ley. Son inversionistas institucionales par" },
  { src := { art := EsLaw.LFI.art_52, path := "", idx := none }, dst := { art := EsLaw.LFI.art_102, path := "", idx := none }, quote := "iones en valores de conformidad al artículo 102 de esta Ley; y, e) Otros documentos que por la naturaleza del" },
  { src := { art := EsLaw.LFI.art_53, path := "", idx := none }, dst := { art := EsLaw.LFI.art_22, path := "", idx := none }, quote := "vos de la garantía requerida en el artículo 22 de la presente Ley, en un plazo no mayor a quince días hábiles c" },
  { src := { art := EsLaw.LFI.art_59, path := "", idx := none }, dst := { art := EsLaw.LFI.art_58, path := "", idx := none }, quote := "se refiere el inciso anterior y el artículo 58 de la presente Ley, así como suspender temporalmente la suscripc" },
  { src := { art := EsLaw.LFI.art_61, path := "", idx := none }, dst := { art := EsLaw.LFI.art_103, path := "", idx := none }, quote := "e conformidad a lo señalado en los Arts. 103 y siguientes de esta Ley. El patrimonio mínimo a que se refiere" },
  { src := { art := EsLaw.LFI.art_62, path := "", idx := none }, dst := { art := EsLaw.LFI.art_102, path := "", idx := none }, quote := "iones en valores de conformidad al artículo 102 de esta Ley; y, f) Otros documentos que por la naturaleza del" },
  { src := { art := EsLaw.LFI.art_63, path := "", idx := none }, dst := { art := EsLaw.LFI.art_22, path := "", idx := none }, quote := "vos de la garantía requerida en el artículo 22 de la presente Ley, en un plazo no mayor a treinta días hábiles" },
  { src := { art := EsLaw.LFI.art_65, path := "", idx := none }, dst := { art := EsLaw.LFI.art_61, path := "", idx := none }, quote := "perior al mínimo establecido en el artículo 61 de esta Ley, el plazo para la emisión, suscripción y pago de las" },
  { src := { art := EsLaw.LFI.art_72, path := "", idx := none }, dst := { art := EsLaw.LFI.art_61, path := "", idx := none }, quote := "perjuicio de lo establecido en el artículo 61 de esta Ley." },
  { src := { art := EsLaw.LFI.art_74, path := "", idx := none }, dst := { art := EsLaw.LFI.art_66, path := "", idx := none }, quote := "siones posteriores, se aplicará el artículo 66 de esta Ley respecto del tratamiento de las emisiones fallidas," },
  { src := { art := EsLaw.LFI.art_92, path := "", idx := none }, dst := { art := EsLaw.LFI.art_34, path := "", idx := none }, quote := "por los medios a que se refiere el artículo 34 de la presente Ley, los partícipes tendrán acceso a la informaci" },
  { src := { art := EsLaw.LFI.art_94, path := "", idx := none }, dst := { art := EsLaw.LFI.art_103, path := "", idx := none }, quote := "de acuerdo a lo establecido en los Arts. 103 y siguientes de esta Ley. La Gestora adquirente sucederá de plen" },
  { src := { art := EsLaw.LFI.art_98, path := "", idx := none }, dst := { art := EsLaw.LFI.art_97, path := "lit:g", idx := some 6 }, quote := "tes. En el caso del literal g) del artículo 97, las inversiones que realicen los Fondos Abiertos y los Fondos C" },
  { src := { art := EsLaw.LFI.art_99, path := "", idx := none }, dst := { art := EsLaw.LFI.art_97, path := "", idx := none }, quote := "ipos de activos contemplados en el artículo 97 de esta Ley, considerando para estos fines entre otros, los aspe" },
  { src := { art := EsLaw.LFI.art_99, path := "", idx := none }, dst := { art := EsLaw.LFI.art_96, path := "", idx := none }, quote := "cumplirse con lo establecido en el artículo 96 de esta Ley. Cuando los Fondos Cerrados inviertan en sociedades" },
  { src := { art := EsLaw.LFI.art_101, path := "", idx := none }, dst := { art := EsLaw.LFI.art_98, path := "", idx := none }, quote := "de endeudamiento que de acuerdo al artículo 98 establezca el Banco Central o que se encuentren establecidos en" },
  { src := { art := EsLaw.LFI.art_103, path := "", idx := none }, dst := { art := EsLaw.LFI.art_51, path := "", idx := none }, quote := "o cumpla con lo establecido en los artículos 51 y 61 de esta Ley; b) Cuando así lo dispusieren los partícipes en un" },
  { src := { art := EsLaw.LFI.art_103, path := "", idx := none }, dst := { art := EsLaw.LFI.art_61, path := "", idx := none }, quote := "o cumpla con lo establecido en los artículos 51 y 61 de esta Ley; b) Cuando así lo dispusieren los partícipes en un" },
  { src := { art := EsLaw.LFI.art_105, path := "", idx := none }, dst := { art := EsLaw.LFI.art_103, path := "", idx := none }, quote := "n las causales a que se refiere el artículo 103 de esta Ley y no se reciba en la Superintendencia ninguna comuni" },
  { src := { art := EsLaw.LFI.art_107, path := "", idx := none }, dst := { art := EsLaw.LFI.art_104, path := "", idx := none }, quote := "delegado nombrado de acuerdo a los Arts. 104 y 105 de esta Ley o por un delegado expresamente nombrado por el Conse" },
  { src := { art := EsLaw.LFI.art_107, path := "", idx := none }, dst := { art := EsLaw.LFI.art_105, path := "", idx := none }, quote := "delegado nombrado de acuerdo a los Arts. 104 y 105 de esta Ley o por un delegado expresamente nombrado por el Conse" },
  { src := { art := EsLaw.LFI.art_110, path := "", idx := none }, dst := { art := EsLaw.LFI.art_108, path := "", idx := none }, quote := "tro pormenorizado que establece el artículo 108 de este título, en lo que resulte aplicable a la comercializació" },
  { src := { art := EsLaw.LFI.art_114, path := "", idx := none }, dst := { art := EsLaw.LFI.art_113, path := "", idx := none }, quote := "formación a que hace referencia el artículo 113 de esta Ley y el presente artículo y subsanadas las observacione" },
  { src := { art := EsLaw.LFI.art_115, path := "", idx := none }, dst := { art := EsLaw.LFI.art_113, path := "", idx := none }, quote := "formación a que hace referencia el artículo 113 de esta Ley y subsanadas las observaciones que la Superintendenc" },
  { src := { art := EsLaw.LFI.art_134, path := "", idx := none }, dst := { art := EsLaw.LFI.art_19, path := "", idx := none }, quote := "e los Fondos a que se refieren los Arts. 19, 22, 51 y 61 de esta Ley, se realizará en el mes de enero del año dos mil die" },
  { src := { art := EsLaw.LFI.art_134, path := "", idx := none }, dst := { art := EsLaw.LFI.art_22, path := "", idx := none }, quote := "e los Fondos a que se refieren los Arts. 19, 22, 51 y 61 de esta Ley, se realizará en el mes de enero del año dos mil die" },
  { src := { art := EsLaw.LFI.art_134, path := "", idx := none }, dst := { art := EsLaw.LFI.art_51, path := "", idx := none }, quote := "e los Fondos a que se refieren los Arts. 19, 22, 51 y 61 de esta Ley, se realizará en el mes de enero del año dos mil die" },
  { src := { art := EsLaw.LFI.art_134, path := "", idx := none }, dst := { art := EsLaw.LFI.art_61, path := "", idx := none }, quote := "e los Fondos a que se refieren los Arts. 19, 22, 51 y 61 de esta Ley, se realizará en el mes de enero del año dos mil die" },
  { src := { art := EsLaw.LFI.art_135, path := "", idx := none }, dst := { art := EsLaw.LFI.art_115, path := "", idx := none }, quote := "ue se refiere el último inciso del artículo 115 de esta Ley, y que a la entrada en vigencia del presente Decreto" },
  { src := { art := EsLaw.LFI.art_135, path := "", idx := none }, dst := { art := EsLaw.LMV.art_6, path := "", idx := none }, quote := "rrados Extranjeros contenido en el artículo 6 de la Ley del Mercado de Valores. VIGENCIA" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LFI
