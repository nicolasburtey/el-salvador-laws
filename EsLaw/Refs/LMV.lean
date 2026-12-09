import EsLaw.Kernel.Basic
import EsLaw.Laws.LMV

namespace EsLaw.Refs.LMV

def validRefs : List Ref := [
  { src := { art := EsLaw.LMV.art_4, path := "", idx := none }, dst := { art := EsLaw.LMV.art_9, path := "", idx := none }, quote := "literales f), g), h), i), y j) del artículo 9 de esta ley. (4) (9) Los valores individuales emitidos por los" },
  { src := { art := EsLaw.LMV.art_6, path := "", idx := none }, dst := { art := EsLaw.LMV.art_68, path := "", idx := none }, quote := "nes de valores a que se refiere el artículo 68 de esta misma Ley; c. De bolsas de valores; d. De sociedades esp" },
  { src := { art := EsLaw.LMV.art_9_B, path := "", idx := none }, dst := { art := EsLaw.LMV.art_15, path := "", idx := none }, quote := "información a que se refieren los artículos 15 y 34 de la presente Ley. En estos casos únicamente deberán enviar a l" },
  { src := { art := EsLaw.LMV.art_9_B, path := "", idx := none }, dst := { art := EsLaw.LMV.art_34, path := "", idx := none }, quote := "información a que se refieren los artículos 15 y 34 de la presente Ley. En estos casos únicamente deberán enviar a l" },
  { src := { art := EsLaw.LMV.art_11, path := "", idx := none }, dst := { art := EsLaw.LMV.art_27, path := "", idx := none }, quote := "s para operar de conformidad a los artículos 27 y 28 de la presente Ley y de las sociedades para el Depósito y Custod" },
  { src := { art := EsLaw.LMV.art_11, path := "", idx := none }, dst := { art := EsLaw.LMV.art_28, path := "", idx := none }, quote := "s para operar de conformidad a los artículos 27 y 28 de la presente Ley y de las sociedades para el Depósito y Custod" },
  { src := { art := EsLaw.LMV.art_11, path := "", idx := none }, dst := { art := EsLaw.LMV.art_78, path := "", idx := none }, quote := "iniciar operaciones de acuerdo al artículo 78 de la presente Ley. Registro de casas de corredores" },
  { src := { art := EsLaw.LMV.art_12, path := "", idx := none }, dst := { art := EsLaw.LMV.art_56, path := "", idx := none }, quote := "ital social mínimo requerido en el artículo 56 de esta Ley, ha sido íntegramente pagado; b. Haber constituido" },
  { src := { art := EsLaw.LMV.art_13, path := "", idx := none }, dst := { art := EsLaw.LMV.art_81, path := "", idx := none }, quote := "zará conforme a lo prescrito en el artículo 81 de esta Ley, y la de clasificadoras de riesgo, se realizará de a" },
  { src := { art := EsLaw.LMV.art_13, path := "", idx := none }, dst := { art := EsLaw.LMV.art_89, path := "", idx := none }, quote := "de acuerdo a lo establecido en el artículo 89 de la presente Ley. Registro de administradores" },
  { src := { art := EsLaw.LMV.art_22, path := "", idx := none }, dst := { art := EsLaw.LMV.art_98, path := "", idx := none }, quote := "onformidad con lo que establece el artículo 98 de esta Ley. Asimismo, cada bolsa deberá constituirse por un nú" },
  { src := { art := EsLaw.LMV.art_25, path := "", idx := none }, dst := { art := EsLaw.LMV.art_12, path := "", idx := none }, quote := "la información a que se refiere el artículo 12 de la presente Ley. La Superintendencia podrá exigir a los inter" },
  { src := { art := EsLaw.LMV.art_27, path := "", idx := none }, dst := { art := EsLaw.LMV.art_32, path := "", idx := none }, quote := "eneral interno a que se refiere el artículo 32 de la presente Ley, y los proyectos de formularios, solicitudes," },
  { src := { art := EsLaw.LMV.art_32, path := "", idx := none }, dst := { art := EsLaw.LMV.art_9, path := "", idx := none }, quote := "ando en cuenta los señalados en el artículo 9, así como otros criterios que permitan determinar la solvencia d" },
  { src := { art := EsLaw.LMV.art_32, path := "", idx := none }, dst := { art := EsLaw.LMV.art_12, path := "", idx := none }, quote := "considerando lo preceptuado en el artículo 12 de esta Ley, normas para la compraventa de los puestos de bolsa" },
  { src := { art := EsLaw.LMV.art_33, path := "", idx := none }, dst := { art := EsLaw.LMV.art_3, path := "", idx := none }, quote := "e cumplimiento a lo señalado en el artículo 3 de la presente Ley, deberán solicitar a través de una casa de co" },
  { src := { art := EsLaw.LMV.art_39, path := "", idx := none }, dst := { art := EsLaw.LMV.art_100, path := "", idx := none }, quote := "las disposiciones contenidas en el artículo 100 de la presente Ley; y (1) c. En cualquier otro caso en que las n" },
  { src := { art := EsLaw.LMV.art_43, path := "", idx := none }, dst := { art := EsLaw.LMV.art_18, path := "", idx := none }, quote := "al procedimiento establecido en el artículo 18 de la presente ley. La revocatoria producirá la disolución de la" },
  { src := { art := EsLaw.LMV.art_52, path := "", idx := none }, dst := { art := EsLaw.LMV.art_18, path := "", idx := none }, quote := "e conformidad a lo prescrito en el artículo 18, una multa de hasta dos veces el monto de la transacción respect" },
  { src := { art := EsLaw.LMV.art_56, path := "", idx := none }, dst := { art := EsLaw.LMV.art_98, path := "", idx := none }, quote := "conformidad a lo establecido en el artículo 98 de la presente Ley. Ninguna persona jurídica podrá actuar como c" },
  { src := { art := EsLaw.LMV.art_56, path := "", idx := none }, dst := { art := EsLaw.LMV.art_12, path := "", idx := none }, quote := "de acuerdo a lo establecido en los artículos 12 y 36 de la presente Ley, lo que deberá hacerse del conocimiento públi" },
  { src := { art := EsLaw.LMV.art_56, path := "", idx := none }, dst := { art := EsLaw.LMV.art_36, path := "", idx := none }, quote := "de acuerdo a lo establecido en los artículos 12 y 36 de la presente Ley, lo que deberá hacerse del conocimiento públi" },
  { src := { art := EsLaw.LMV.art_59, path := "", idx := none }, dst := { art := EsLaw.LMV.art_31, path := "", idx := none }, quote := "s en los literales c), d) y e) del artículo 31 de esta Ley. Operaciones" },
  { src := { art := EsLaw.LMV.art_71, path := "", idx := none }, dst := { art := EsLaw.LMV.art_68, path := "", idx := none }, quote := "templados en el inciso segundo del artículo 68 de esta Ley, los cuales únicamente se inscribirán en una bolsa," },
  { src := { art := EsLaw.LMV.art_71, path := "", idx := none }, dst := { art := EsLaw.LMV.art_9, path := "", idx := none }, quote := "los literales a), b), c) y f) del artículo 9 de esta Ley.(3) Mercado primario" },
  { src := { art := EsLaw.LMV.art_74, path := "", idx := none }, dst := { art := EsLaw.LMV.art_98, path := "", idx := none }, quote := "onformidad con lo que establece el artículo 98 de esta Ley. En todo caso, al menos el sesenta por ciento de dic" },
  { src := { art := EsLaw.LMV.art_91, path := "", idx := none }, dst := { art := EsLaw.LMV.art_82, path := "", idx := none }, quote := "ducente, con lo establecido en los Artículos 82 y 83, inciso segundo de esta Ley. (3) No podrán clasificar valores e" },
  { src := { art := EsLaw.LMV.art_91, path := "", idx := none }, dst := { art := EsLaw.LMV.art_83, path := "", idx := none }, quote := "ducente, con lo establecido en los Artículos 82 y 83, inciso segundo de esta Ley. (3) No podrán clasificar valores e" },
  { src := { art := EsLaw.LMV.art_92, path := "", idx := none }, dst := { art := EsLaw.LMV.art_35, path := "", idx := none }, quote := "y prohibiciones establecidas en el Artículo 35 de esta Ley, sin perjuicio de la información que deban dar por m" },
  { src := { art := EsLaw.LMV.art_94, path := "", idx := none }, dst := { art := EsLaw.LMV.art_23, path := "", idx := none }, quote := "prohibiciones establecidas en los Artículos 23 y 31 de esta Ley. (3) Los directores, funcionarios y empleados de un" },
  { src := { art := EsLaw.LMV.art_94, path := "", idx := none }, dst := { art := EsLaw.LMV.art_31, path := "", idx := none }, quote := "prohibiciones establecidas en los Artículos 23 y 31 de esta Ley. (3) Los directores, funcionarios y empleados de un" },
  { src := { art := EsLaw.LMV.art_95_I, path := "", idx := none }, dst := { art := EsLaw.LMV.art_95_G, path := "", idx := none }, quote := "prestar el servicio indicado en el artículo 95-G, otras entidades que se encuentren asentadas en el Registro Públ" },
  { src := { art := EsLaw.LMV.art_101, path := "", idx := none }, dst := { art := EsLaw.LMV.art_18, path := "", idx := none }, quote := "modificaciones establecidas en el artículo 18 de esta Ley. Cualesquiera persona u organismo público o privado" },
  { src := { art := EsLaw.LMV.art_106, path := "", idx := none }, dst := { art := EsLaw.LMV.art_18, path := "", idx := none }, quote := "las modalidades establecidas en el artículo 18 de la presente Ley, aplicara las sanciones que contempla ésta Le" },
  { src := { art := EsLaw.LMV.art_107, path := "", idx := none }, dst := { art := EsLaw.LMV.art_100, path := "", idx := none }, quote := "s prohibiciones establecidas en el artículo 100; f. Las clasificadoras de riesgo que emitieren opinión con base" },
  { src := { art := EsLaw.LMV.art_107, path := "", idx := none }, dst := { art := EsLaw.LMV.art_35, path := "", idx := none }, quote := "señalado en el inciso segundo del artículo 35 de esta Ley y los que utilicen en su provecho o en el de tercero" },
  { src := { art := EsLaw.LMV.art_108, path := "", idx := none }, dst := { art := EsLaw.LMV.art_56, path := "", idx := none }, quote := "nes reservadas a que se refiere el artículo 56. A fin de obtener los antecedentes e informaciones necesarias p" },
  { src := { art := EsLaw.LMV.art_114, path := "", idx := none }, dst := { art := EsLaw.LMV.art_12, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 12 y 65 de la presente Ley." },
  { src := { art := EsLaw.LMV.art_114, path := "", idx := none }, dst := { art := EsLaw.LMV.art_65, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 12 y 65 de la presente Ley." },
  { src := { art := EsLaw.LMV.art_115, path := "", idx := none }, dst := { art := EsLaw.LMV.art_9, path := "lit:c", idx := some 2 }, quote := "o contemplado en el literal c) del artículo 9 de la presente Ley, presentarán al menos los estados financieros" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LMV
