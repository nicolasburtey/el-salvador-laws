import EsLaw.Kernel.Basic
import EsLaw.Laws.LCU

namespace EsLaw.Refs.LCU

def validRefs : List Ref := [
  { src := { art := EsLaw.LCU.art_6, path := "", idx := none }, dst := { art := EsLaw.LCU.art_5, path := "", idx := none }, quote := "RÉDITO Y MONTO A QUE SE REFIERE EL ART. 5 DE ESTA LEY. PARA ESTOS EFECTOS EL BANCO CENTRAL DE RESERVA TOMA" },
  { src := { art := EsLaw.LCU.art_7, path := "", idx := none }, dst := { art := EsLaw.LCU.art_6, path := "", idx := none }, quote := "tablecida por el BCR de acuerdo al Art. 6 de esta Ley. Se establecerá una tasa máxima para cada tipo de cr" },
  { src := { art := EsLaw.LCU.art_7, path := "", idx := none }, dst := { art := EsLaw.LCU.art_5, path := "", idx := none }, quote := "rédito y monto a que se refiere el Art. 5 de esta Ley. EN NINGÚN CASO, LA TASA DE INTERÉS MÁXIMA LEGAL MÁS" },
  { src := { art := EsLaw.LCU.art_8, path := "", idx := none }, dst := { art := EsLaw.LCU.art_5, path := "", idx := none }, quote := ", DE ACUERDO A LA SEGMENTACIÓN DEL ARTÍCULO 5 DE ESTA LEY, POR MEDIO DE SU PÁGINA ELECTRÓNICA Y MEDIANTE LA PU" },
  { src := { art := EsLaw.LCU.art_11, path := "", idx := none }, dst := { art := EsLaw.LCU.art_7, path := "", idx := none }, quote := "tasa máxima vigente de acuerdo al Art. 7, los deudores podrán solicitarle al acreedor, judicial o extraju" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LCU
