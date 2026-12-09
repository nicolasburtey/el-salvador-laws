import EsLaw.Kernel.Basic
import EsLaw.Laws.CN
import EsLaw.Laws.LB
import EsLaw.Laws.LBI

namespace EsLaw.Refs.LBI

def validRefs : List Ref := [
  { src := { art := EsLaw.LBI.art_5, path := "", idx := none }, dst := { art := EsLaw.LBI.art_17, path := "", idx := none }, quote := "s inhabilidades establecidas en el artículo 17 de esta ley. Los Bancos de Inversión responderán civil y solida" },
  { src := { art := EsLaw.LBI.art_8, path := "", idx := none }, dst := { art := EsLaw.LBI.art_17, path := "", idx := none }, quote := "las circunstancias reguladas en el artículo 17 de la presente ley. Informe sobre las transferencias de acciones" },
  { src := { art := EsLaw.LBI.art_10, path := "", idx := none }, dst := { art := EsLaw.LBI.art_17, path := "", idx := none }, quote := "es de inhabilidad detalladas en el artículo 17 de esta ley; y c. Las proyecciones financieras y los planes de" },
  { src := { art := EsLaw.LBI.art_17, path := "", idx := none }, dst := { art := EsLaw.LBI.art_19, path := "", idx := none }, quote := "de acuerdo con lo dispuesto en el artículo 19 de esta ley; c) Los que se encuentren en estado de quiebra, susp" },
  { src := { art := EsLaw.LBI.art_18, path := "", idx := none }, dst := { art := EsLaw.LBI.art_17, path := "", idx := none }, quote := "s circunstancias mencionadas en el artículo 17 o presente problemas de solvencia, dicho accionista será suspend" },
  { src := { art := EsLaw.LBI.art_21, path := "", idx := none }, dst := { art := EsLaw.LBI.art_22, path := "", idx := none }, quote := "excede el límite establecido en el Artículo 22 de esta ley, la institución tendrá treinta días contados a parti" },
  { src := { art := EsLaw.LBI.art_21, path := "", idx := none }, dst := { art := EsLaw.LBI.art_18, path := "", idx := none }, quote := "este artículo, así como la de los Artículos 18 y 19 de esta Ley. Créditos y contratos con personas relacionadas" },
  { src := { art := EsLaw.LBI.art_21, path := "", idx := none }, dst := { art := EsLaw.LBI.art_19, path := "", idx := none }, quote := "este artículo, así como la de los Artículos 18 y 19 de esta Ley. Créditos y contratos con personas relacionadas" },
  { src := { art := EsLaw.LBI.art_24, path := "", idx := none }, dst := { art := EsLaw.LBI.art_43, path := "", idx := none }, quote := "ciento, según lo establecido en el artículo 43 de la presente ley; los depósitos de dinero en bancos locales; l" },
  { src := { art := EsLaw.LBI.art_24, path := "", idx := none }, dst := { art := EsLaw.LB.art_23, path := "", idx := none }, quote := "en las operaciones señaladas en el artículo 23 de la Ley de Bancos aplicable a los Bancos de inversión, el valo" },
  { src := { art := EsLaw.LBI.art_24, path := "", idx := none }, dst := { art := EsLaw.LB.art_24, path := "", idx := none }, quote := "ciones de sociedades de acuerdo al artículo 24 de la Ley de Bancos aplicables a los Bancos de Inversión, así co" },
  { src := { art := EsLaw.LBI.art_24, path := "", idx := none }, dst := { art := EsLaw.LBI.art_23, path := "", idx := none }, quote := "cial mínimo pagado, indicado en el artículo 23 de esta ley. La Superintendencia, previa opinión favorable del B" },
  { src := { art := EsLaw.LBI.art_25, path := "", idx := none }, dst := { art := EsLaw.LB.art_23, path := "", idx := none }, quote := "en las operaciones señaladas en el Artículo 23 de la Ley de Bancos aplicable a los Bancos de inversión, así com" },
  { src := { art := EsLaw.LBI.art_25, path := "", idx := none }, dst := { art := EsLaw.LB.art_24, path := "", idx := none }, quote := "ciones de sociedades de acuerdo al Artículo 24 de la Ley de Bancos aplicable a los Bancos de inversión, y otras" },
  { src := { art := EsLaw.LBI.art_27, path := "", idx := none }, dst := { art := EsLaw.LBI.art_23, path := "", idx := none }, quote := "ial pagado establecido conforme al artículo 23 o que contravenga lo dispuesto en el artículo 24, sin perjuicio" },
  { src := { art := EsLaw.LBI.art_27, path := "", idx := none }, dst := { art := EsLaw.LBI.art_24, path := "", idx := none }, quote := "que contravenga lo dispuesto en el artículo 24, sin perjuicio de lo dispuesto en el inciso tercero del articulo" },
  { src := { art := EsLaw.LBI.art_27, path := "", idx := none }, dst := { art := EsLaw.LBI.art_29, path := "", idx := none }, quote := "dispuesto en el inciso tercero del articulo 29 todos de la presente ley. Reservas de capital" },
  { src := { art := EsLaw.LBI.art_29, path := "", idx := none }, dst := { art := EsLaw.LBI.art_22, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 22 y 24 de esta ley. Tampoco podrá decretarse ni pagarse dividendos cuan" },
  { src := { art := EsLaw.LBI.art_29, path := "", idx := none }, dst := { art := EsLaw.LBI.art_24, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 22 y 24 de esta ley. Tampoco podrá decretarse ni pagarse dividendos cuan" },
  { src := { art := EsLaw.LBI.art_29, path := "", idx := none }, dst := { art := EsLaw.LBI.art_43, path := "", idx := none }, quote := "Sin perjuicio de lo previsto en el artículo 43 inciso segundo de esta ley, si como consecuencia de la aplicació" },
  { src := { art := EsLaw.LBI.art_29, path := "", idx := none }, dst := { art := EsLaw.LBI.art_23, path := "", idx := none }, quote := "vel inferior del establecido en el artículo 23 de esta ley, el Banco de Inversión correspondiente tendrá un pla" },
  { src := { art := EsLaw.LBI.art_36, path := "", idx := none }, dst := { art := EsLaw.LBI.art_30, path := "", idx := none }, quote := "erva de liquidez establecida en el Art. 30 de esta ley, el Banco Central establecerá como medida prudencial" },
  { src := { art := EsLaw.LBI.art_45, path := "", idx := none }, dst := { art := EsLaw.CN.art_29, path := "", idx := none }, quote := "te en los casos contemplados en el artículo 29 de la Constitución o en situaciones de grave desequilibrio del m" },
  { src := { art := EsLaw.LBI.art_61, path := "", idx := none }, dst := { art := EsLaw.LBI.art_17, path := "", idx := none }, quote := "es b), d), e), f), g), h) e i) del artículo 17 de la presente ley. Cuando el auditor sea una persona jurídica," },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_23, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_24, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_35, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_39, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_55, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_56, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_61, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_62, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_71, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_72, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_130, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_133, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_200, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_212, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_231, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_232, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_233, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " },
  { src := { art := EsLaw.LBI.art_71, path := "", idx := none }, dst := { art := EsLaw.LB.art_234, path := "", idx := none }, quote := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de " }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LBI
