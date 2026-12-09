import EsLaw.Kernel.Basic
import EsLaw.Laws.CN
import EsLaw.Laws.LOBCR
import EsLaw.Laws.LSFB

namespace EsLaw.Refs.LOBCR

def validRefs : List Ref := [
  { src := { art := EsLaw.LOBCR.art_7, path := "", idx := none }, dst := { art := EsLaw.LOBCR.art_6, path := "lit:c", idx := some 2 }, quote := "relacionado con el literal c) del Art. 6 de esta Ley." },
  { src := { art := EsLaw.LOBCR.art_16, path := "", idx := none }, dst := { art := EsLaw.CN.art_245, path := "", idx := none }, quote := "HUBIERE CAUSADO DE CONFORMIDAD AL ARTÍCULO 245 DE LA CONSTITUCIÓN. (6) Los Directores que no estuvieren de acue" },
  { src := { art := EsLaw.LOBCR.art_25, path := "", idx := none }, dst := { art := EsLaw.LOBCR.art_10, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 10 de la presente Ley, deberá tener por lo menos diez años de exper" },
  { src := { art := EsLaw.LOBCR.art_73, path := "", idx := none }, dst := { art := EsLaw.LOBCR.art_55, path := "lit:b", idx := some 1 }, quote := "A QUE SE REFIERE EL LITERAL b) DEL ART. 55 DE ESTA LEY. EL BANCO PODRÁ RECIBIR DEPÓSITOS EN MONEDA EXTRANJE" },
  { src := { art := EsLaw.LOBCR.art_96, path := "", idx := none }, dst := { art := EsLaw.LOBCR.art_10, path := "", idx := none }, quote := "s en los literales a), b) y c) del Art. 10 de esta Ley, se nombrarán inicialmente por un período que conclu" },
  { src := { art := EsLaw.LOBCR.art_98, path := "", idx := none }, dst := { art := EsLaw.LSFB.art_2, path := "lit:a", idx := some 0 }, quote := "e conformidad a lo dispuesto en el Art. 2, literal a) de la Ley de Saneamiento y Fortalecimiento de Bancos" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LOBCR
