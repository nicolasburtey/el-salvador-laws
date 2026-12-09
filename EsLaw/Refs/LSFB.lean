import EsLaw.Kernel.Basic
import EsLaw.Laws.LB
import EsLaw.Laws.LSFB

namespace EsLaw.Refs.LSFB

def validRefs : List Ref := [
  { src := { art := EsLaw.LSFB.art_4, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_1, path := "", idx := none }, quote := "inancieras a las que se refiere el Art. 1 de esta Ley, existentes al treinta de junio de mil novecientos n" },
  { src := { art := EsLaw.LSFB.art_8, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_4, path := "lit:a", idx := some 0 }, quote := "echa indicada en el literal a) del Art. 4 de la presente Ley. Iguales trámites y procedimientos se podrán" },
  { src := { art := EsLaw.LSFB.art_10, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_8, path := "", idx := none }, quote := "IENDO LA RAZÓN A QUE SE REFIERE EL ARTICULO 8. (1)" },
  { src := { art := EsLaw.LSFB.art_15, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_14, path := "", idx := none }, quote := "inciso segundo del literal \"a\" del Art. 14 de esta Ley. CAPÍTULO IV EXENCIONES Y BENEFICIOS" },
  { src := { art := EsLaw.LSFB.art_22, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_4, path := "lit:a", idx := some 0 }, quote := "a que se refiere el literal a) del Art. 4 de esta Ley, deberán adquirirse a más tardar el treinta y uno de" },
  { src := { art := EsLaw.LSFB.art_24_C, path := "", idx := none }, dst := { art := EsLaw.LB.art_231, path := "", idx := none }, quote := "DE LA CARTERA. LO DISPUESTO EN EL ART. 231 DE LA LEY DE BANCOS SERÁ APLICABLE A LAS OPERACIONES QUE REALICE" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LSFB
