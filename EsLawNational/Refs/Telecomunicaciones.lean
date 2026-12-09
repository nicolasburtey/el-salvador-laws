import EsLaw.Kernel.Basic
import EsLawNational.Laws.Administrativa_3
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Civil_3
import EsLawNational.Laws.Constitucional
import EsLawNational.Laws.Telecomunicaciones

open EsLaw

namespace EsLawNational.Refs.Telecomunicaciones

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_559458.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_1, path := "", idx := none }, quote := "abo el proceso a que se refiere el artículo 1 de la presente Ley, créase la Comisión para la Privatización de" },
  { src := { art := EsLawNational.SV_559458.art_6, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_2, path := "", idx := none }, quote := "transferencia a que se refiere el artículo 2 de esta Ley, se efectuará por medio de un Plan de Traspaso, el c" },
  { src := { art := EsLawNational.SV_559458.art_9, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_6, path := "", idx := none }, quote := "an de Traspaso a que se refiere el artículo 6 de la presente Ley, ANTEL deberá ceder y traspasar a \"Las Socied" },
  { src := { art := EsLawNational.SV_559458.art_13, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_4, path := "", idx := none }, quote := "os señalados en el literal (f) del artículo 4, autorízase al Órgano Ejecutivo en el Ramo de Hacienda, a transf" },
  { src := { art := EsLawNational.SV_559458.art_16, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_19, path := "", idx := none }, quote := "s establecidos en el inciso 1º del artículo 19 y el inciso 2° del artículo 20 de esta Ley. (1) TITULO IV PROCE" },
  { src := { art := EsLawNational.SV_559458.art_16, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_20, path := "", idx := none }, quote := "del artículo 19 y el inciso 2° del artículo 20 de esta Ley. (1) TITULO IV PROCESO DE VENTA DE LAS ACCIONES Ca" },
  { src := { art := EsLawNational.SV_559458.art_30, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_17, path := "lit:b", idx := some 1 }, quote := "establecidas por el literal b) del artículo 17 de la presente Ley; éstas deberán adjudicarse con base en un pro" },
  { src := { art := EsLawNational.SV_559458.art_35, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_32, path := "", idx := none }, quote := "s personas a las que se refiere el artículo 32 de la presente Ley, fuere mayor a la oferta disponible, de confo" },
  { src := { art := EsLawNational.SV_559458.art_35, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_17, path := "lit:c", idx := some 2 }, quote := "erta disponible, de conformidad al artículo 17 literal c) de la misma, las acciones destinadas a ellos deberán" },
  { src := { art := EsLawNational.SV_559458.art_38, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_17, path := "lit:d", idx := some 3 }, quote := "a que se refiere el literal d) del Art. 17, deberán ser vendidas por el Estado en pública subasta o a travé" },
  { src := { art := EsLawNational.SV_559458.art_43, path := "", idx := none }, dst := { art := EsLawNational.SV_559458.art_41, path := "", idx := none }, quote := "o adicional a la establecida en el artículo 41 de esta Ley, o el equivalente a 18 salarios mensuales, calculado" },
  { src := { art := EsLawNational.SV_559458.art_49, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_542, path := "", idx := none }, quote := "resupuestos, ni lo dispuesto en el artículo 542 del Código Civil, ni en las demás disposiciones legales que se r" },
  { src := { art := EsLawNational.SV_559506.art_2_A, path := "", idx := none }, dst := { art := EsLawNational.CN.art_24, path := "", idx := none }, quote := "s servicios, de conformidad con el Art. 24 de la Constitución de la República de El Salvador. (20) e) Uni" },
  { src := { art := EsLawNational.SV_559506.art_24, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_107, path := "", idx := none }, quote := "dor, respetando lo dispuesto en el artículo 107 de este Ley. ESPECIFICACIÓN DEL OPERADOR DE SERVICIOS INTERMEDI" },
  { src := { art := EsLawNational.SV_559506.art_27, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_102, path := "", idx := none }, quote := "al procedimiento estipulado en el artículo 102 de esta Ley. Cuando se soliciten números específicos, la SIGET l" },
  { src := { art := EsLawNational.SV_559506.art_28, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_102, path := "", idx := none }, quote := "al procedimiento establecido en el artículo 102 de esta Ley. TITULO IV PROTECCIÓN AL USUARIO CAPITULO UNICO DE" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_98, path := "", idx := none }, quote := "ra causa de las establecidas en el Art. 98 de esta ley, de acuerdo al procedimiento determinado en este cue" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_34, path := "lit:n", idx := some 13 }, quote := "nfracción muy grave prevista en el artículo 34 literal n) de esta Ley. (18) La comercialización de aparatos de" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_559476.art_4, path := "lit:c", idx := some 2 }, quote := "conformidad a lo establecido en el artículo 4 literal c) de la Ley de Protección al Consumidor; (26) p) A re" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_559476.art_21_A, path := "", idx := none }, quote := "conformidad con lo dispuesto en el artículo 21-A de la Ley de Protección al Consumidor; así como la atención a lo" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_594140.art_14, path := "", idx := none }, quote := "éste, según lo establecido en los artículos 14, 15 y 29) literal g), de la Ley de Regulación de los Servicios de Informa" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_594140.art_15, path := "", idx := none }, quote := "éste, según lo establecido en los artículos 14, 15 y 29) literal g), de la Ley de Regulación de los Servicios de Informa" },
  { src := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, dst := { art := EsLawNational.SV_594140.art_29, path := "", idx := none }, quote := "éste, según lo establecido en los artículos 14, 15 y 29) literal g), de la Ley de Regulación de los Servicios de Informa" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, quote := "es o) y p), del inciso primero del artículo 29 de la presente ley. (26) 5) Efectuar el cobro de tarifas por p" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_30_B, path := "", idx := none }, quote := "establecido en el numeral 5), del artículo 30-B de la presente ley. (26) 16) Negarse a realizar el traslado domi" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_30_A, path := "lit:a", idx := some 0 }, quote := "n lo previsto en el literal a) del Art. 30-A. (27) 21) No adoptar y aplicar procedimientos y soluciones técni" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_30, path := "", idx := none }, quote := "ún lo establecido en el literal h) Art. 30A de la presente Ley. (27) 23) Brindar servicio de telefonía y de" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_30_B, path := "num:9", idx := some 8 }, quote := "o establecido en el numeral 9) del Art. 30-B. (27) 24) No mantener registro de electrónico de los IMEI de las" },
  { src := { art := EsLawNational.SV_559506.art_31_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_30_A, path := "lit:e", idx := some 4 }, quote := "n lo previsto en el literal e) del Art. 30-A. (27) INFRACCIONES MENOS GRAVES" },
  { src := { art := EsLawNational.SV_559506.art_34, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_29, path := "lit:m", idx := some 12 }, quote := "o establecido en el literal m) del Art. 29 de esta ley respecto a la obligatoriedad y gratuidad del desbloq" },
  { src := { art := EsLawNational.SV_559506.art_38, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_42, path := "", idx := none }, quote := "perjuicio de lo establecido en el Art. 42 de esta Ley, las infracciones muy graves serán sancionadas con u" },
  { src := { art := EsLawNational.SV_559506.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_36, path := "", idx := none }, quote := "s multas a las que se refieren los artículos 36, 37 y 38 de esta Ley, serán ajustadas con base al Índice de Precios al C" },
  { src := { art := EsLawNational.SV_559506.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_37, path := "", idx := none }, quote := "s multas a las que se refieren los artículos 36, 37 y 38 de esta Ley, serán ajustadas con base al Índice de Precios al C" },
  { src := { art := EsLawNational.SV_559506.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_38, path := "", idx := none }, quote := "s multas a las que se refieren los artículos 36, 37 y 38 de esta Ley, serán ajustadas con base al Índice de Precios al C" },
  { src := { art := EsLawNational.SV_559506.art_40_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_98, path := "", idx := none }, quote := "amente conforme lo dispuesto en el artículo 98 de la presente ley. (26) El hecho que el operador hubiere repara" },
  { src := { art := EsLawNational.SV_559506.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_63, path := "", idx := none }, quote := "zo para su pago, de conformidad al Art. 63 de la presente Ley; (20) b) La no utilización de frecuencias p" },
  { src := { art := EsLawNational.SV_559506.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_6, path := "", idx := none }, quote := "ón de uso, según lo definido en el Art. 6 de la presente Ley, siguiendo el debido proceso; (20) c) Incump" },
  { src := { art := EsLawNational.SV_559506.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_124, path := "", idx := none }, quote := "III por estar incorporados en el Art. 124 de la presente Ley. (20) TITULO V-BIS (4) CAPITULO UNICO (4) C" },
  { src := { art := EsLawNational.SV_559506.art_42_F, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_7, path := "lit:b", idx := some 1 }, quote := "iendo aplicable lo dispuesto en el Art. 7, literal b), inciso 3º, de esta ley. (4) OBLIGACIONES GENERALES" },
  { src := { art := EsLawNational.SV_559506.art_42_H, path := "", idx := none }, dst := { art := EsLawNational.CN.art_24, path := "", idx := none }, quote := "icas, en el sentido que dispone el Art. 24 de la Constitución de la República. (4) TITULO VI PROCEDIMIENTO" },
  { src := { art := EsLawNational.SV_559506.art_68, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_75, path := "", idx := none }, quote := "os no operará lo establecido en el artículo 75 de esta Ley. INFORME TÉCNICO" },
  { src := { art := EsLawNational.SV_559506.art_91_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_90, path := "", idx := none }, quote := "plicar las reglas contenidas en el artículo 90 de la presente ley. Para los demás recursos asociados, el perito" },
  { src := { art := EsLawNational.SV_559506.art_98, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_29, path := "", idx := none }, quote := "l numeral 2 del inciso segundo del artículo 29 de la presente ley. (26) b) Cobro del servicio por montos cobra" },
  { src := { art := EsLawNational.SV_559506.art_99_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_124, path := "", idx := none }, quote := "las condiciones establecidas en el Art. 124 de la presente Ley, además deberá incluir un análisis sobre la f" },
  { src := { art := EsLawNational.SV_559506.art_105, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_13, path := "", idx := none }, quote := "s derechos a los que se refiere el Art. 13. El resto de esos ingresos se transferirá al Fondo de Inversión" },
  { src := { art := EsLawNational.SV_559506.art_110, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_31, path := "", idx := none }, quote := "epública, salvo lo dispuesto en el artículo 31. REGULACIÓN DE PRÁCTICAS RESTRICTIVAS A LA COMPETENCIA" },
  { src := { art := EsLawNational.SV_559506.art_118, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_117, path := "", idx := none }, quote := "ión de las estaciones, conforme al artículo 117, con ese mismo objeto la primera asignación dentro de la banda d" },
  { src := { art := EsLawNational.SV_559506.art_118, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_123, path := "", idx := none }, quote := "e conformidad a lo dispuesto en el Art. 123, del Reglamento de esta Ley. (17) SUPERVISION Y MONITOREO DE FR" },
  { src := { art := EsLawNational.SV_559506.art_124, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_116, path := "", idx := none }, quote := "de la tasa anual establecida en el Art. 116 de la presente Ley, veinte días después de finalizado el plazo," },
  { src := { art := EsLawNational.SV_559506.art_124, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_129, path := "", idx := none }, quote := "n contravenir lo establecido en el Art. 129 de la presente Ley; (20) b) La asignadas, por un plazo de se" },
  { src := { art := EsLawNational.SV_559506.art_126, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_15, path := "", idx := none }, quote := "tablecido en el inciso segundo del Art. 15 de la presente ley. (20) CADENA NACIONAL" },
  { src := { art := EsLawNational.SV_559506.art_129, path := "", idx := none }, dst := { art := EsLawNational.SV_559506.art_116, path := "", idx := none }, quote := "usión y sus enlaces referida en el Art. 116 de la presente Ley. (3) (20) Todas las instituciones Estatales y" },
  { src := { art := EsLawNational.SV_559607.art_23, path := "", idx := none }, dst := { art := EsLawNational.SV_559607.art_5, path := "", idx := none }, quote := "delictivos de los previstos en el Art. 5 de la presente ley y cuando sea imposible individualizar a los p" },
  { src := { art := EsLawNational.SV_559607.art_52, path := "", idx := none }, dst := { art := EsLawNational.SV_559607.art_31, path := "", idx := none }, quote := "rvención, a que hace referencia el Art. 31 de la presente Ley, mientras éstos no sean capacitados dentro de" },
  { src := { art := EsLawNational.SV_988066.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_988066.art_3, path := "", idx := none }, quote := "diciones generales descritas en el artículo 3 de la presente ley, una vez otorgada la concesión con el benefic" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Telecomunicaciones
