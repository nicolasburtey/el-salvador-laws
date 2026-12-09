import EsLaw.Kernel.Basic
import EsLaw.Laws.LSGR

namespace EsLaw.Refs.LSGR

def validRefs : List Ref := [
  { src := { art := EsLaw.LSGR.art_13, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_11, path := "", idx := none }, quote := "e realizaran según lo establece el artículo 11, el capital social mínimo deberá aumentarse obligatoriamente cua" },
  { src := { art := EsLaw.LSGR.art_14, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_55, path := "", idx := none }, quote := "ad inferior a la establecida en el artículo 55 de esta Ley. Los efectos de la nulidad se regirán por las dispo" },
  { src := { art := EsLaw.LSGR.art_27, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_24, path := "", idx := none }, quote := "tablecido para la separación en el artículo 24 de la presente Ley. Reparto de Utilidades" },
  { src := { art := EsLaw.LSGR.art_30, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_57, path := "", idx := none }, quote := "rir pérdidas según lo establece el artículo 57 de la presente Ley. Limitaciones al Reparto de Utilidades" },
  { src := { art := EsLaw.LSGR.art_32, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_47, path := "", idx := none }, quote := "las inhabilidades definidas en el artículo 47. Asimismo, La Superintendencia podrá exigir a los interesados," },
  { src := { art := EsLaw.LSGR.art_39, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_18, path := "", idx := none }, quote := "in perjuicio de lo dispuesto en el artículo 18 de esta Ley. Representación en la Junta General" },
  { src := { art := EsLaw.LSGR.art_57, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_55, path := "", idx := none }, quote := "n nivel inferior establecido en el artículo 55 de esta Ley, los socios tendrán un plazo máximo de noventa días" },
  { src := { art := EsLaw.LSGR.art_74, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_72, path := "", idx := none }, quote := "los literales a), b), h) y j) del artículo 72, en un Comité Técnico integrado por cuatro propietarios y sus re" },
  { src := { art := EsLaw.LSGR.art_86, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_46, path := "", idx := none }, quote := "las regulaciones contenidas en los artículos 46 y 47 de la presente Ley. Reservas de Saneamiento" },
  { src := { art := EsLaw.LSGR.art_86, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_47, path := "", idx := none }, quote := "las regulaciones contenidas en los artículos 46 y 47 de la presente Ley. Reservas de Saneamiento" },
  { src := { art := EsLaw.LSGR.art_88, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_68, path := "", idx := none }, quote := "ones definido en el inciso 20, del Art. 68 de la presente Ley; c) Utilizar sus recursos para financiar o" },
  { src := { art := EsLaw.LSGR.art_95, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_56, path := "", idx := none }, quote := "el 6% según lo establecido en los artículos 56 y 57 de esta Ley, o que las pérdidas representen hasta el 50% del Fon" },
  { src := { art := EsLaw.LSGR.art_95, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_57, path := "", idx := none }, quote := "el 6% según lo establecido en los artículos 56 y 57 de esta Ley, o que las pérdidas representen hasta el 50% del Fon" },
  { src := { art := EsLaw.LSGR.art_95, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_55, path := "", idx := none }, quote := "de que trata el primer inciso del artículo 55 de esta Ley, es igual o superior a un 12%. Plan de Regularizació" },
  { src := { art := EsLaw.LSGR.art_103, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_111, path := "", idx := none }, quote := "se efectuarán de conformidad a los artículos 111 y 112 de esta Ley. Valores no Reclamados" },
  { src := { art := EsLaw.LSGR.art_103, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_112, path := "", idx := none }, quote := "se efectuarán de conformidad a los artículos 111 y 112 de esta Ley. Valores no Reclamados" },
  { src := { art := EsLaw.LSGR.art_106, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_102, path := "", idx := none }, quote := "y cumplido con lo dispuesto en el artículo 102 de esta Ley y siempre que hubiere remanente, convocará a la Junt" },
  { src := { art := EsLaw.LSGR.art_119, path := "", idx := none }, dst := { art := EsLaw.LSGR.art_93, path := "", idx := none }, quote := "n perjuicio de lo estipulado en el Art. 93, con hasta el 70% del presupuesto anual establecido por la Super" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LSGR
