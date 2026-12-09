import EsLaw.Kernel.Basic
import EsLaw.Laws.LAFT
import EsLaw.Laws.LB

namespace EsLaw.Refs.LAFT

def validRefs : List Ref := [
  { src := { art := EsLaw.LAFT.art_4, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_1, path := "", idx := none }, quote := "ncionados en el inciso segundo del artículo 1 de esta ley, que, de acuerdo a los análisis correspondientes, se" },
  { src := { art := EsLaw.LAFT.art_9, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_7, path := "", idx := none }, quote := "jetos obligados establecidos en el artículo 7 de la presente ley, deberán cumplir las disposiciones aplicables" },
  { src := { art := EsLaw.LAFT.art_12, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_7, path := "", idx := none }, quote := "os sujetos obligados que señala el artículo 7 numeral 1 de la presente ley, sobre el cumplimiento de las oblig" },
  { src := { art := EsLaw.LAFT.art_12, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_11, path := "lit:i", idx := some 8 }, quote := "ciales vigentes, contemplada en el artículo 11 literal i) de la presente ley, supervisará a las asociaciones, f" },
  { src := { art := EsLaw.LAFT.art_20, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_7, path := "", idx := none }, quote := "igitales, y los contemplados en el artículo 7 numeral 2 de la presente ley, deben establecer una oficialía de" },
  { src := { art := EsLaw.LAFT.art_20, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_11, path := "", idx := none }, quote := "por las entidades señaladas en el artículo 11 literales b), c), d), f), g) y h) de la presente ley, salvo lo d" },
  { src := { art := EsLaw.LAFT.art_21, path := "", idx := none }, dst := { art := EsLaw.LB.art_133, path := "lit:c", idx := some 2 }, quote := ", de conformidad al literal c) del artículo 133 de la Ley de Bancos, un mismo oficial de cumplimiento podrá real" },
  { src := { art := EsLaw.LAFT.art_22, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_7, path := "", idx := none }, quote := "ujetos obligados de conformidad al artículo 7 numerales 5, 6, 7, 8, y 9 de la presente ley, podrán no designar" },
  { src := { art := EsLaw.LAFT.art_32, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_18, path := "", idx := none }, quote := "currido el plazo establecido en el artículo 18 de la presente ley y demás normativa aplicable. EXIGIBILIDAD DE" },
  { src := { art := EsLaw.LAFT.art_42, path := "", idx := none }, dst := { art := EsLaw.LAFT.art_40, path := "", idx := none }, quote := "tivos tal como se especifica en el artículo 40 de esta ley, o hayan obtenido de cualquier manera beneficio econ" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LAFT
