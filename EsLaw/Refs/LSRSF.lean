import EsLaw.Kernel.Basic
import EsLaw.Laws.CN
import EsLaw.Laws.LOBCR
import EsLaw.Laws.LSRSF

namespace EsLaw.Refs.LSRSF

def validRefs : List Ref := [
  { src := { art := EsLaw.LSRSF.art_3, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_75, path := "", idx := none }, quote := "es la intervención se regula en el artículo 75 de esta Ley; h) Autorizar las inscripciones, los asientos regi" },
  { src := { art := EsLaw.LSRSF.art_4, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_35, path := "", idx := none }, quote := "ridos en los literales c) y d) del artículo 35 de esta Ley, pudiendo solicitar explicaciones y ampliaciones cua" },
  { src := { art := EsLaw.LSRSF.art_7, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_4, path := "lit:l", idx := some 11 }, quote := "o establecido en el literal l) del artículo 4 de esta Ley; b) Los bancos constituidos en El Salvador, sus of" },
  { src := { art := EsLaw.LSRSF.art_13, path := "", idx := none }, dst := { art := EsLaw.CN.art_236, path := "", idx := none }, quote := "Los funcionarios que menciona el artículo 236 de la Constitución; c) El cónyuge o los parientes dentro del c" },
  { src := { art := EsLaw.LSRSF.art_15, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_75, path := "", idx := none }, quote := "es la intervención se regula en el artículo 75 de esta Ley; i) Requerir a los supervisados, mediante resoluci" },
  { src := { art := EsLaw.LSRSF.art_19, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_35, path := "", idx := none }, quote := "ridos en los literales c) y d) del artículo 35 de esta Ley, pudiendo solicitar explicaciones y ampliaciones cua" },
  { src := { art := EsLaw.LSRSF.art_21, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_18, path := "", idx := none }, quote := "conformidad al inciso primero del artículo 18 de esta Ley; mientras no se realice este nombramiento el Consejo" },
  { src := { art := EsLaw.LSRSF.art_22, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_9, path := "", idx := none }, quote := "en el Consejo a que se refiere el artículo 9 de esta Ley. Coordinación Interna de la Superintendencia" },
  { src := { art := EsLaw.LSRSF.art_24, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_4, path := "lit:i", idx := some 8 }, quote := "a que se refiere el literal i) del artículo 4 únicamente podrá delegarse en los Superintendentes Adjuntos. Los" },
  { src := { art := EsLaw.LSRSF.art_28, path := "", idx := none }, dst := { art := EsLaw.CN.art_245, path := "", idx := none }, quote := "hubieren causado de conformidad al artículo 245 de la Constitución. Comunicación de las Resoluciones" },
  { src := { art := EsLaw.LSRSF.art_29, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_52, path := "", idx := none }, quote := "de acuerdo a lo establecido en el artículo 52 de esta Ley. Coordinación con el Banco Central" },
  { src := { art := EsLaw.LSRSF.art_38, path := "", idx := none }, dst := { art := EsLaw.CN.art_245, path := "", idx := none }, quote := "de acuerdo a lo establecido en el artículo 245 de la Constitución. Comité de Auditoría" },
  { src := { art := EsLaw.LSRSF.art_42, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_35, path := "lit:d", idx := some 3 }, quote := "lo dispuesto en el literal d) del artículo 35 de esta Ley, determinándole un plazo para cumplirlas. Asimismo," },
  { src := { art := EsLaw.LSRSF.art_55, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_24, path := "", idx := none }, quote := "conformidad a lo establecido en el artículo 24 de la presente Ley en los Superintendentes Adjuntos. Inicio del" },
  { src := { art := EsLaw.LSRSF.art_60, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_45, path := "", idx := none }, quote := "ablecidas en el inciso primero del artículo 45 y literales b) y g) del artículo 48 de esta Ley, no será aplicab" },
  { src := { art := EsLaw.LSRSF.art_60, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_48, path := "", idx := none }, quote := "rtículo 45 y literales b) y g) del artículo 48 de esta Ley, no será aplicable el procedimiento antes referido," },
  { src := { art := EsLaw.LSRSF.art_62, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_52, path := "", idx := none }, quote := "conformidad a lo establecido en el artículo 52 de esta Ley. Reconsideración" },
  { src := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_85, path := "", idx := none }, quote := "bierto de la manera prevista en el artículo 85 de la presente Ley. EL COMITÉ DE APELACIONES ESTARÁ INTEGRADO PO" },
  { src := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_10, path := "", idx := none }, quote := "CONSECUENCIA, LO DISPUESTO EN LOS ARTÍCULOS 10, 14, 17 Y 27 DE LA PRESENTE LEY. POR LO MENOS UNO DE LOS MIEMBROS DEL COMITÉ" },
  { src := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_14, path := "", idx := none }, quote := "CONSECUENCIA, LO DISPUESTO EN LOS ARTÍCULOS 10, 14, 17 Y 27 DE LA PRESENTE LEY. POR LO MENOS UNO DE LOS MIEMBROS DEL COMITÉ" },
  { src := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_17, path := "", idx := none }, quote := "CONSECUENCIA, LO DISPUESTO EN LOS ARTÍCULOS 10, 14, 17 Y 27 DE LA PRESENTE LEY. POR LO MENOS UNO DE LOS MIEMBROS DEL COMITÉ" },
  { src := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_27, path := "", idx := none }, quote := "CONSECUENCIA, LO DISPUESTO EN LOS ARTÍCULOS 10, 14, 17 Y 27 DE LA PRESENTE LEY. POR LO MENOS UNO DE LOS MIEMBROS DEL COMITÉ" },
  { src := { art := EsLaw.LSRSF.art_68, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_52, path := "", idx := none }, quote := "tiva en la forma establecida en el artículo 52 de esta Ley. Los actos administrativos definitivos del Comité de" },
  { src := { art := EsLaw.LSRSF.art_70, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_59, path := "", idx := none }, quote := "ución final y lo establecido en el artículo 59 de esta Ley. Causales de Nulidad" },
  { src := { art := EsLaw.LSRSF.art_82, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_78, path := "", idx := none }, quote := "ferencia los literales k) y l) del artículo 78 de esta Ley, son los siguientes: a) Cumplir con los requisitos" },
  { src := { art := EsLaw.LSRSF.art_99, path := "", idx := none }, dst := { art := EsLaw.LOBCR.art_10, path := "", idx := none }, quote := "Ministros a los que se refiere el artículo 10 de la Ley Orgánica del Banco Central de Reserva de El Salvador." },
  { src := { art := EsLaw.LSRSF.art_104, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_99, path := "", idx := none }, quote := "sión de normas a que se refiere el artículo 99 de esta Ley, según su naturaleza. Comisión de Riesgo" },
  { src := { art := EsLaw.LSRSF.art_106, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_78, path := "", idx := none }, quote := "á los registros contemplados en el artículo 78 de la presente Ley. En consecuencia, se trasladan a la Superinte" },
  { src := { art := EsLaw.LSRSF.art_113, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_35, path := "", idx := none }, quote := "ladas en los literales c) y d) del artículo 35 de la presente Ley, los integrantes del sistema financiero deber" },
  { src := { art := EsLaw.LSRSF.art_114, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_85, path := "", idx := none }, quote := "No obstante lo dispuesto en el artículo 85 de esta Ley, el Presupuesto de la Superintendencia para concluir" },
  { src := { art := EsLaw.LSRSF.art_115, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_82, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 82 de la presente Ley y en la normativa técnica que al efecto sea e" },
  { src := { art := EsLaw.LSRSF.art_115, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_78, path := "", idx := none }, quote := "refieren los literales K) y l) del artículo 78 de esta Ley. Asistencia Legal Transitoria" },
  { src := { art := EsLaw.LSRSF.art_116, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_95, path := "", idx := none }, quote := "istencia legal a que se refiere el artículo 95 será también aplicable a quienes hayan sido Superintendentes o m" },
  { src := { art := EsLaw.LSRSF.art_118, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_65, path := "", idx := none }, quote := "ité de Apelaciones, regulado en el artículo 65 de esta Ley; d) Los procedimientos que se estén tramitando ant" },
  { src := { art := EsLaw.LSRSF.art_119, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_14, path := "", idx := none }, quote := "La derogatoria del Artículo 14, las modificaciones a los artículos 4, 5, 13, 15, 17 y 29 y la i" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LSRSF
