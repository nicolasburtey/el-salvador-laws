import EsLaw.Kernel.Basic
import EsLaw.Laws.LB
import EsLaw.Laws.LMV
import EsLaw.Laws.LTA

namespace EsLaw.Refs.LTA

def validRefs : List Ref := [
  { src := { art := EsLaw.LTA.art_5, path := "", idx := none }, dst := { art := EsLaw.LTA.art_12, path := "", idx := none }, quote := "AS SITUACIONES ESTABLECIDAS EN LOS ARTÍCULOS 12 Y 16 DE LA PRESENTE LEY. (1) y" },
  { src := { art := EsLaw.LTA.art_5, path := "", idx := none }, dst := { art := EsLaw.LTA.art_16, path := "", idx := none }, quote := "AS SITUACIONES ESTABLECIDAS EN LOS ARTÍCULOS 12 Y 16 DE LA PRESENTE LEY. (1) y" },
  { src := { art := EsLaw.LTA.art_6, path := "", idx := none }, dst := { art := EsLaw.LTA.art_12, path := "", idx := none }, quote := "O PROHIBICIONES CONTENIDAS EN LOS ARTÍCULOS 12 Y 16 DE ESTA LEY, CONCURREN EN LOS DIRECTORES, ADMINISTRADORES, ACCIO" },
  { src := { art := EsLaw.LTA.art_6, path := "", idx := none }, dst := { art := EsLaw.LTA.art_16, path := "", idx := none }, quote := "O PROHIBICIONES CONTENIDAS EN LOS ARTÍCULOS 12 Y 16 DE ESTA LEY, CONCURREN EN LOS DIRECTORES, ADMINISTRADORES, ACCIO" },
  { src := { art := EsLaw.LTA.art_17, path := "", idx := none }, dst := { art := EsLaw.LTA.art_14, path := "", idx := none }, quote := "IO PROCEDIMIENTO ESTABLECIDO EN EL ARTÍCULO 14 DE ESTA LEY, LOS REFERIDOS ACCIONISTAS O SOCIOS NO PODRÁN EJERCE" },
  { src := { art := EsLaw.LTA.art_20, path := "", idx := none }, dst := { art := EsLaw.LTA.art_19, path := "", idx := none }, quote := "tal social establecido conforme al artículo 19 de esta Ley, sin perjuicio de lo establecido en el ordinal terce" },
  { src := { art := EsLaw.LTA.art_21, path := "", idx := none }, dst := { art := EsLaw.LTA.art_19, path := "", idx := none }, quote := "IVEL INFERIOR AL ESTABLECIDO EN EL ARTÍCULO 19 DE ESTA LEY, LA TITULARIZADORA TENDRÁ UN PLAZO MÁXIMO DE SESENTA" },
  { src := { art := EsLaw.LTA.art_23, path := "", idx := none }, dst := { art := EsLaw.LTA.art_46, path := "", idx := none }, quote := "y en el caso de lo dispuesto en el artículo 46 de esta Ley, de acuerdo a las normas técnicas que dicte el Conse" },
  { src := { art := EsLaw.LTA.art_23, path := "", idx := none }, dst := { art := EsLaw.LB.art_51, path := "lit:v", idx := some 21 }, quote := "o, no obstante lo dispuesto en los artículos 51, literal v) y 209, literal d) de la Ley de Bancos y en el 34 lit" },
  { src := { art := EsLaw.LTA.art_23, path := "", idx := none }, dst := { art := EsLaw.LB.art_41, path := "", idx := none }, quote := "as técnicas emitidas en base a los artículos 41 de la Ley de Bancos y 25 de la Ley de Intermediarios Financieros" },
  { src := { art := EsLaw.LTA.art_23, path := "", idx := none }, dst := { art := EsLaw.LTA.art_56, path := "", idx := none }, quote := "hará conforme a lo dispuesto en el Art. 56 de esta Ley. El Consejo emitirá las normas técnicas aplicables a" },
  { src := { art := EsLaw.LTA.art_37, path := "", idx := none }, dst := { art := EsLaw.LTA.art_8, path := "", idx := none }, quote := "zadora a la que hace referencia el artículo 8 de esta Ley, previa audiencia de cuatro días hábiles, a partir d" },
  { src := { art := EsLaw.LTA.art_40, path := "", idx := none }, dst := { art := EsLaw.LTA.art_37, path := "", idx := none }, quote := "DE ACUERDO A LO ESTABLECIDO EN EL ARTÍCULO 37 DE LA PRESENTE LEY, DEBERÁ PEDIR A LA FISCALÍA GENERAL DE LA RE" },
  { src := { art := EsLaw.LTA.art_44, path := "", idx := none }, dst := { art := EsLaw.LTA.art_2, path := "lit:b", idx := some 1 }, quote := "ión, definido en el literal b) del artículo 2 de esta Ley, quedará constituido de pleno derecho en el acto de" },
  { src := { art := EsLaw.LTA.art_46, path := "", idx := none }, dst := { art := EsLaw.LTA.art_73, path := "", idx := none }, quote := "ITIRSE LOS VALORES PREVISTOS EN EL ARTÍCULO 73 DE ESTA LEY. LA TITULARIZADORA DEBERÁ VERIFICAR LA EXISTENCIA DE" },
  { src := { art := EsLaw.LTA.art_46, path := "", idx := none }, dst := { art := EsLaw.LTA.art_22, path := "lit:a", idx := some 0 }, quote := "E DE CONFORMIDAD AL LITERAL a) DEL ARTÍCULO 22 DE ESTA LEY. (3) EL CONTRATO DE TITULARIZACIÓN ADICIONALMENTE, D" },
  { src := { art := EsLaw.LTA.art_47, path := "", idx := none }, dst := { art := EsLaw.LTA.art_38, path := "", idx := none }, quote := "de conformidad a lo regulado en el artículo 38 de esta Ley y al acuerdo tomado en Junta General Extraordinaria" },
  { src := { art := EsLaw.LTA.art_47, path := "", idx := none }, dst := { art := EsLaw.LTA.art_71, path := "", idx := none }, quote := "menos estipulen lo indicado en el artículo 71 de esta Ley." },
  { src := { art := EsLaw.LTA.art_48, path := "", idx := none }, dst := { art := EsLaw.LTA.art_47, path := "lit:b", idx := some 1 }, quote := "as complementarias señaladas en el artículo 47 literal b) de esta Ley. El Representante de los Tenedores de Val" },
  { src := { art := EsLaw.LTA.art_49, path := "", idx := none }, dst := { art := EsLaw.LTA.art_64, path := "", idx := none }, quote := "do para las Titularizadoras en los artículos 64 y 65 de esta Ley." },
  { src := { art := EsLaw.LTA.art_49, path := "", idx := none }, dst := { art := EsLaw.LTA.art_65, path := "", idx := none }, quote := "do para las Titularizadoras en los artículos 64 y 65 de esta Ley." },
  { src := { art := EsLaw.LTA.art_58, path := "", idx := none }, dst := { art := EsLaw.LTA.art_25, path := "", idx := none }, quote := "dora, en el caso contemplado en el artículo 25 de esta Ley. Custodia de Activos" },
  { src := { art := EsLaw.LTA.art_66, path := "", idx := none }, dst := { art := EsLaw.LTA.art_76, path := "", idx := none }, quote := "ado bursátil de conformidad con el artículo 76 de esta Ley. b) En caso que el Representante de los Tenedores" },
  { src := { art := EsLaw.LTA.art_66, path := "", idx := none }, dst := { art := EsLaw.LTA.art_70, path := "", idx := none }, quote := "umplirse con lo establecido por el artículo 70 de esta Ley y para proceder a los pagos a que se refieren los li" },
  { src := { art := EsLaw.LTA.art_67, path := "", idx := none }, dst := { art := EsLaw.LTA.art_41, path := "", idx := none }, quote := "nente el proceso establecido en el artículo 41 de esta Ley. La Titularizadora, a partir de la fecha en que tome" },
  { src := { art := EsLaw.LTA.art_71, path := "", idx := none }, dst := { art := EsLaw.LTA.art_47, path := "", idx := none }, quote := "ón, además de lo establecido en el artículo 47 de esta Ley, en la Ley del Mercado de Valores y en la Ley de Ano" },
  { src := { art := EsLaw.LTA.art_76, path := "", idx := none }, dst := { art := EsLaw.LTA.art_48, path := "", idx := none }, quote := "cación a que se hace mención en el artículo 48 de esta Ley, el Fondo entrará en liquidación, aplicándose las no" },
  { src := { art := EsLaw.LTA.art_83, path := "", idx := none }, dst := { art := EsLaw.LMV.art_60, path := "", idx := none }, quote := "as operaciones a que se refiere el artículo 60 de la Ley del Mercado de Valores. Inhabilidades del Representant" },
  { src := { art := EsLaw.LTA.art_91, path := "", idx := none }, dst := { art := EsLaw.LTA.art_10, path := "", idx := none }, quote := "e las expresiones reguladas por el artículo 10 de esta Ley, por entidades que no han sido autorizadas de confor" },
  { src := { art := EsLaw.LTA.art_96, path := "", idx := none }, dst := { art := EsLaw.LTA.art_19, path := "", idx := none }, quote := "ión de capital a que se refiere el artículo 19 de esta Ley, se realizará en el mes de enero del año dos mil die" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LTA
