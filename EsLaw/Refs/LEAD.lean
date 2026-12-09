import EsLaw.Kernel.Basic
import EsLaw.Laws.LEAD

namespace EsLaw.Refs.LEAD

def validRefs : List Ref := [
  { src := { art := EsLaw.LEAD.art_4, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_19, path := "", idx := none }, quote := "los servicios establecidos en los artículos 19 y 26 de esta Ley; c) d) Los activos digitales que únicamente pueden" },
  { src := { art := EsLaw.LEAD.art_4, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_26, path := "", idx := none }, quote := "los servicios establecidos en los artículos 19 y 26 de esta Ley; c) d) Los activos digitales que únicamente pueden" },
  { src := { art := EsLaw.LEAD.art_5, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_19, path := "", idx := none }, quote := "os digitales que se detallan en el artículo 19 de esta Ley, y que cumple con una de las siguientes dos condicio" },
  { src := { art := EsLaw.LEAD.art_6, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_12, path := "", idx := none }, quote := "S DERECHOS A LOS QUE SE REFIERE EL ARTÍCULO 12 DE LA PRESENTE LEY. (1) PATRIMONIO (1)" },
  { src := { art := EsLaw.LEAD.art_6_A, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_12, path := "", idx := none }, quote := "S DERECHOS A LOS QUE SE REFIERE EL ARTÍCULO 12 DE LA PRESENTE LEY; c. LOS BIENES MUEBLES E INMUEBLES QUE A CU" },
  { src := { art := EsLaw.LEAD.art_13, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_16, path := "", idx := none }, quote := "S DERECHOS A LOS QUE SE REFIERE EL ARTÍCULO 16, LETRA D) DE LA PRESENTE LEY. (1) La AAB tendrá su domicilio en" },
  { src := { art := EsLaw.LEAD.art_13_A, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_16, path := "", idx := none }, quote := "S DERECHOS A LOS QUE SE REFIERE EL ARTÍCULO 16, LETRA D) DE LA PRESENTE LEY; c. LOS BIENES MUEBLES E INMUEBLE" },
  { src := { art := EsLaw.LEAD.art_18, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_44, path := "", idx := none }, quote := "á regirse por lo establecido en el artículo 44 de esta Ley; c) Toda persona natural que desee inscribirse en" },
  { src := { art := EsLaw.LEAD.art_21, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_33, path := "", idx := none }, quote := "ad de mercado, establecidas en los artículos 33, 34 y 35 de esta Ley; l) Disponer y aplicar mecanismos eficaces de gobi" },
  { src := { art := EsLaw.LEAD.art_21, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_34, path := "", idx := none }, quote := "ad de mercado, establecidas en los artículos 33, 34 y 35 de esta Ley; l) Disponer y aplicar mecanismos eficaces de gobi" },
  { src := { art := EsLaw.LEAD.art_21, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_35, path := "", idx := none }, quote := "ad de mercado, establecidas en los artículos 33, 34 y 35 de esta Ley; l) Disponer y aplicar mecanismos eficaces de gobi" },
  { src := { art := EsLaw.LEAD.art_25, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_22, path := "", idx := none }, quote := "los requisitos establecidos en el artículo 22 de esta Ley, cuando corresponda; c) Llevar libros, registros y" },
  { src := { art := EsLaw.LEAD.art_25, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_33, path := "", idx := none }, quote := "s obligaciones establecidas en los artículos 33, 34 y 35 de esta Ley; e) Cumplir con los reglamentos, instructivos, nor" },
  { src := { art := EsLaw.LEAD.art_25, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_34, path := "", idx := none }, quote := "s obligaciones establecidas en los artículos 33, 34 y 35 de esta Ley; e) Cumplir con los reglamentos, instructivos, nor" },
  { src := { art := EsLaw.LEAD.art_25, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_35, path := "", idx := none }, quote := "s obligaciones establecidas en los artículos 33, 34 y 35 de esta Ley; e) Cumplir con los reglamentos, instructivos, nor" },
  { src := { art := EsLaw.LEAD.art_36, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_19, path := "", idx := none }, quote := "no se encuentren detallados en el artículo 19 de esta Ley. Capítulo VI Infracciones y Régimen Sancionatorio P" },
  { src := { art := EsLaw.LEAD.art_38, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_33, path := "", idx := none }, quote := "tablecidas en el cuarto inciso del artículo 33, así como las acciones del artículo 35 de esta Ley; 3) Negarse" },
  { src := { art := EsLaw.LEAD.art_38, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_35, path := "", idx := none }, quote := "culo 33, así como las acciones del artículo 35 de esta Ley; 3) Negarse a cumplir las resoluciones que emita l" },
  { src := { art := EsLaw.LEAD.art_44, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_18, path := "", idx := none }, quote := "los requisitos establecidos en los artículos 18 y 20 de esta Ley, en un plazo de diez días hábiles después que la Ley" },
  { src := { art := EsLaw.LEAD.art_44, path := "", idx := none }, dst := { art := EsLaw.LEAD.art_20, path := "", idx := none }, quote := "los requisitos establecidos en los artículos 18 y 20 de esta Ley, en un plazo de diez días hábiles después que la Ley" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LEAD
