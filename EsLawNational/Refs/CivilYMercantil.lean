import EsLaw.Kernel.Basic
import EsLawNational.Laws.CivilYMercantil
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Mercantil_1

open EsLaw

namespace EsLawNational.Refs.CivilYMercantil

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_564928.art_85, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_80, path := "", idx := none }, quote := "Fuera del caso establecido en el artículo 80, cuando la posición de parte sea ocupada por una pluralidad de s" },
  { src := { art := EsLawNational.SV_564928.art_86, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_1163, path := "", idx := none }, quote := "ntante de la sucesión, conforme al art. 1163 del Código Civil, se permitirá a la contraria, pedir con identif" },
  { src := { art := EsLawNational.SV_564928.art_86, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_1164, path := "", idx := none }, quote := "que éste proceda de conformidad al art. 1164 del Código Civil, en cuyo caso se suspenderá el proceso. Una vez" },
  { src := { art := EsLawNational.SV_564928.art_97, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_110, path := "", idx := none }, quote := ", no obstante lo establecido en el artículo 110. En los supuestos regulados en los incisos anteriores, el Juez q" },
  { src := { art := EsLawNational.SV_564928.art_117, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_113, path := "", idx := none }, quote := "Además de lo previsto en el artículo 113, en el escrito se deberá indicar el tribunal ante el que penden" },
  { src := { art := EsLawNational.SV_564928.art_200, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_9, path := "", idx := none }, quote := "públicas, según lo previsto en el artículo 9 y se realizarán, bajo pena de nulidad insubsanable, en presencia" },
  { src := { art := EsLawNational.SV_564928.art_200, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_10, path := "", idx := none }, quote := "nal colegiado, en los términos del artículo 10, sin perjuicio de lo dispuesto en las normas especiales que esta" },
  { src := { art := EsLawNational.SV_564928.art_206_A, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_205, path := "", idx := none }, quote := "judicial con las formalidades del artículo 205 de este Código. (5) Los despachos judiciales que adopten las aud" },
  { src := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_493, path := "", idx := none }, quote := "e se refiere el inciso primero del Artículo 493 del Código de Comercio. 12°. La orden provisional de cese de los" },
  { src := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_930, path := "", idx := none }, quote := "en el caso del inciso tercero del Artículo 930 del Código de Comercio. 14°. El ejercicio del derecho de retenci" },
  { src := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_957, path := "", idx := none }, quote := "ho de retención contemplado en los Artículos 957 y 958 del Código de Comercio y en las normas pertinentes del Código Ci" },
  { src := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_958, path := "", idx := none }, quote := "ho de retención contemplado en los Artículos 957 y 958 del Código de Comercio y en las normas pertinentes del Código Ci" },
  { src := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, dst := { art := EsLawNational.SV_558806.art_965, path := "", idx := none }, quote := "para contratar, contemplado en el Artículo 965 del Código de Comercio. 16°. La petición para que la persona que" },
  { src := { art := EsLawNational.SV_564928.art_258, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_256, path := "", idx := none }, quote := "En los casos del apartado 4° del Artículo 256, las diligencias preliminares sólo podrán ser solicitadas por qu" },
  { src := { art := EsLawNational.SV_564928.art_259, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_447, path := "", idx := none }, quote := "guna de las formas previstas en el Artículo 447, el tribunal acordará la terminación de las actuaciones y las ar" },
  { src := { art := EsLawNational.SV_564928.art_430, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_417, path := "", idx := none }, quote := "le en la sanción establecida en el art. 417 de este código. (4) TÍTULO CUARTO LAS MEDIDAS CAUTELARES CAPÍT" },
  { src := { art := EsLawNational.SV_564928.art_485, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_24, path := "", idx := none }, quote := "en la causal número uno del mismo artículo 24, la cual no será acumulable al juicio ya existente. Sentencia y" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.CivilYMercantil
