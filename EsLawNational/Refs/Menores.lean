import EsLaw.Kernel.Basic
import EsLawNational.Laws.Familia
import EsLawNational.Laws.Menores
import EsLawNational.Laws.Tributaria_1

open EsLaw

namespace EsLawNational.Refs.Menores

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_559692.art_5, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_25, path := "", idx := none }, quote := "lvo la excepción establecida en el Art. 25 de esta Ley. (3) c) A tener un proceso justo, oral, reservado," },
  { src := { art := EsLawNational.SV_559692.art_17, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_15, path := "", idx := none }, quote := "que se refiere el inciso final del artículo 15 de la presente Ley. (5) (8) Las personas encargadas de dar apoyo" },
  { src := { art := EsLawNational.SV_559692.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_15, path := "", idx := none }, quote := "señalados en el inciso cuarto del Art. 15 de la presente Ley, así como, por la reincidencia o habitualidad" },
  { src := { art := EsLawNational.SV_559692.art_54, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_8, path := "", idx := none }, quote := "que las medidas establecidas en el Art. 8 de la presente Ley según proceda. (6) Aviso de privación de lib" },
  { src := { art := EsLawNational.SV_559692.art_130, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_53, path := "", idx := none }, quote := "a en los casos a que se refiere el Artículo 53 de esta Ley y no existiere en el lugar dependencia de la Fiscalí" },
  { src := { art := EsLawNational.SV_559692.art_132_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559692.art_30, path := "", idx := none }, quote := "nores de edad, a que se refiere el Art. 30 de la presente ley, el Órgano Ejecutivo, en un plazo de noventa" },
  { src := { art := EsLawNational.SV_986711.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_19, path := "", idx := none }, quote := "a, se estará a lo dispuesto en los artículos 19 y 276 de esta Ley." },
  { src := { art := EsLawNational.SV_986711.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_276, path := "", idx := none }, quote := "a, se estará a lo dispuesto en los artículos 19 y 276 de esta Ley." },
  { src := { art := EsLawNational.SV_986711.art_47, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_33, path := "", idx := none }, quote := "y privadas deberán cumplir con el artículo 33, de la presente Ley." },
  { src := { art := EsLawNational.SV_986711.art_142, path := "", idx := none }, dst := { art := EsLawNational.SV_559356.art_32, path := "num:1", idx := some 0 }, quote := "nida conforme lo establecido en el artículo 32 numeral 1) de la Ley de Impuesto sobre la Renta. Sección tercer" },
  { src := { art := EsLawNational.SV_986711.art_149, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_137, path := "", idx := none }, quote := "las modalidades contempladas en el artículo 137 de la presente Ley, para lo cual considerará la información cont" },
  { src := { art := EsLawNational.SV_986711.art_263, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_3, path := "", idx := none }, quote := ", conforme a lo establecido en los artículos 3, 5, y 12 de la presente Ley, podrán comparecer por apoderado legalm" },
  { src := { art := EsLawNational.SV_986711.art_263, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_5, path := "", idx := none }, quote := ", conforme a lo establecido en los artículos 3, 5, y 12 de la presente Ley, podrán comparecer por apoderado legalm" },
  { src := { art := EsLawNational.SV_986711.art_265, path := "", idx := none }, dst := { art := EsLawNational.SV_559694.art_19, path := "", idx := none }, quote := "umplimiento a lo establecido en el artículo 19 de la Ley Procesal de Familia Título IV Principios y Actividad" },
  { src := { art := EsLawNational.SV_986711.art_270, path := "", idx := none }, dst := { art := EsLawNational.SV_558810.art_115, path := "", idx := none }, quote := "de acuerdo a lo establecido en el artículo 115 del Código de Familia. Cuando dichas pretensiones se planteen en" },
  { src := { art := EsLawNational.SV_986711.art_270, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_258, path := "", idx := none }, quote := "umplimiento a lo establecido en el artículo 258 de la presente Ley." },
  { src := { art := EsLawNational.SV_986711.art_273, path := "", idx := none }, dst := { art := EsLawNational.SV_559694.art_82, path := "", idx := none }, quote := "omar en cuenta lo dispuesto en los artículos 82 y 122 de la Ley Procesal de Familia al dictar la sentencia. Título VI" },
  { src := { art := EsLawNational.SV_986711.art_273, path := "", idx := none }, dst := { art := EsLawNational.SV_559694.art_122, path := "", idx := none }, quote := "omar en cuenta lo dispuesto en los artículos 82 y 122 de la Ley Procesal de Familia al dictar la sentencia. Título VI" },
  { src := { art := EsLawNational.SV_986711.art_274, path := "", idx := none }, dst := { art := EsLawNational.SV_558810.art_207, path := "", idx := none }, quote := "encuentre en los supuestos de los artículos 207 y 209 del Código de Familia, o se negaren injustificadamente a dar dic" },
  { src := { art := EsLawNational.SV_986711.art_274, path := "", idx := none }, dst := { art := EsLawNational.SV_558810.art_209, path := "", idx := none }, quote := "encuentre en los supuestos de los artículos 207 y 209 del Código de Familia, o se negaren injustificadamente a dar dic" },
  { src := { art := EsLawNational.SV_986711.art_275, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_19, path := "", idx := none }, quote := "stipulado en el inciso segundo del artículo 19 de la presente Ley, y el supuesto del literal d) cuando se refie" },
  { src := { art := EsLawNational.SV_986711.art_275, path := "", idx := none }, dst := { art := EsLawNational.SV_559694.art_42, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 42 de la Ley Procesal de Familia. b) Lo contenido en las letras e" },
  { src := { art := EsLawNational.SV_986711.art_275, path := "", idx := none }, dst := { art := EsLawNational.SV_558810.art_207, path := "", idx := none }, quote := "se refiera a los supuestos de los artículos 207 y 209 del Código de Familia, se tramitarán como un caso no contencioso" },
  { src := { art := EsLawNational.SV_986711.art_275, path := "", idx := none }, dst := { art := EsLawNational.SV_558810.art_209, path := "", idx := none }, quote := "se refiera a los supuestos de los artículos 207 y 209 del Código de Familia, se tramitarán como un caso no contencioso" },
  { src := { art := EsLawNational.SV_986711.art_276, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_19, path := "", idx := none }, quote := "lo, será procedente en el caso del artículo 19 de la presente Ley. En los casos que se identifique una situació" },
  { src := { art := EsLawNational.SV_986711.art_283, path := "", idx := none }, dst := { art := EsLawNational.SV_986711.art_276, path := "", idx := none }, quote := "ecurso de apelación en el caso del artículo 276 de la presente Ley, la Cámara Especializada de Niñez y Adolescen" },
  { src := { art := EsLawNational.SV_986711.art_286, path := "", idx := none }, dst := { art := EsLawNational.SV_559694.art_111, path := "", idx := none }, quote := "s impondrá la multa prevista en el artículo 111 de la Ley Procesal de Familia en caso de no asistir a la audienc" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Menores
