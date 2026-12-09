import EsLaw.Kernel.Basic
import EsLaw.Laws.LPB

namespace EsLaw.Refs.LPB

def validRefs : List Ref := [
  { src := { art := EsLaw.LPB.art_2, path := "", idx := none }, dst := { art := EsLaw.LPB.art_13, path := "", idx := none }, quote := "conformidad con lo dispuesto en el Art. 13 de la presente Ley. LIMITACIONES PARA EL SECTOR PRIVADO" },
  { src := { art := EsLaw.LPB.art_10, path := "", idx := none }, dst := { art := EsLaw.LPB.art_12, path := "", idx := none }, quote := "rrido el plazo a que se refiere el Art. 12 de la presente Ley, siempre que el valor de la compra de accione" },
  { src := { art := EsLaw.LPB.art_13, path := "", idx := none }, dst := { art := EsLaw.LPB.art_9, path := "", idx := none }, quote := "nformidad con lo establecido en el Art. 9 de la presente Ley; y se aplicará a tales ventas las disposicion" },
  { src := { art := EsLaw.LPB.art_16_A, path := "", idx := none }, dst := { art := EsLaw.LPB.art_20, path := "", idx := none }, quote := "e conformidad a lo prescrito en el Artículo 20 de esta Ley, sin perjuicio de la nulidad absoluta anteriormente" },
  { src := { art := EsLaw.LPB.art_19, path := "", idx := none }, dst := { art := EsLaw.LPB.art_3, path := "", idx := none }, quote := "á cumplir con lo establecido en el Art. 3 de la presente Ley. SANCIONES" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LPB
