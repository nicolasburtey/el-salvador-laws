import EsLaw.Kernel.Basic
import EsLaw.Laws.LICOA

namespace EsLaw.Refs.LICOA

def validRefs : List Ref := [
  { src := { art := EsLaw.LICOA.art_212, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_206, path := "", idx := none }, quote := "a que se refiere el numeral I del Artículo 206, podrán encargarse, por cuenta de sus clientes y en las condicio" },
  { src := { art := EsLaw.LICOA.art_213, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_210, path := "", idx := none }, quote := "idos y aprobados de acuerdo con el artículo 210, representen, cuando menos, el dos y medio (2 ½) por ciento de l" },
  { src := { art := EsLaw.LICOA.art_215, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_206, path := "", idx := none }, quote := "a que se refiere el numeral II del artículo 206, tendrán por objeto principal encargarse de la guarda y conserva" },
  { src := { art := EsLaw.LICOA.art_218, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_210, path := "", idx := none }, quote := "probados conforme se dispone en el Art. 210, representen cuando menos, el dos y medio (2 ½) por ciento del v" },
  { src := { art := EsLaw.LICOA.art_218, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_221, path := "", idx := none }, quote := "cio del seguro a que se refiere el Artículo 221 de esta Ley. Colocación del Capital" },
  { src := { art := EsLaw.LICOA.art_223, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_206, path := "", idx := none }, quote := "de acuerdo con el numeral III del Art. 206 tendrán por objeto auspiciar reuniones periódicas de corredores" },
  { src := { art := EsLaw.LICOA.art_224, path := "", idx := none }, dst := { art := EsLaw.LICOA.art_208, path := "", idx := none }, quote := "capital mínimo a que se refiere el Artículo 208 de esta Ley, pero no estarán sujetas a requisitos mínimos de fon" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LICOA
