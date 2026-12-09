import EsLaw.Kernel.Basic
import EsLaw.Laws.CN

namespace EsLaw.Refs.CN

def validRefs : List Ref := [
  { src := { art := EsLaw.CN.art_29, path := "", idx := none }, dst := { art := EsLaw.CN.art_5, path := "", idx := none }, quote := "las garantías establecidas en los artículos 5, 6 inciso primero, 7 inciso primero y 24 de esta Constitución, exce" },
  { src := { art := EsLaw.CN.art_29, path := "", idx := none }, dst := { art := EsLaw.CN.art_6, path := "", idx := none }, quote := "las garantías establecidas en los artículos 5, 6 inciso primero, 7 inciso primero y 24 de esta Constitución, exce" },
  { src := { art := EsLaw.CN.art_29, path := "", idx := none }, dst := { art := EsLaw.CN.art_12, path := "", idx := none }, quote := "se las garantías contenidas en los Arts. 12 inciso segundo y 13 inciso segundo de esta Constitución, cuando" },
  { src := { art := EsLaw.CN.art_47, path := "", idx := none }, dst := { art := EsLaw.CN.art_219, path := "", idx := none }, quote := "PRENDIDOS EN EL INCISO TERCERO DEL ART. 219 Y 236 DE ESTA CONSTITUCIÓN, LOS MIEMBROS DE LA FUERZA ARMADA, DE LA PO" },
  { src := { art := EsLaw.CN.art_47, path := "", idx := none }, dst := { art := EsLaw.CN.art_236, path := "", idx := none }, quote := "PRENDIDOS EN EL INCISO TERCERO DEL ART. 219 Y 236 DE ESTA CONSTITUCIÓN, LOS MIEMBROS DE LA FUERZA ARMADA, DE LA PO" },
  { src := { art := EsLaw.CN.art_109, path := "", idx := none }, dst := { art := EsLaw.CN.art_95, path := "", idx := none }, quote := "a que alude el inciso segundo del Art. 95 de esta Constitución, estarán sujetas a esta regla." },
  { src := { art := EsLaw.CN.art_130, path := "", idx := none }, dst := { art := EsLaw.CN.art_128, path := "", idx := none }, quote := "las prohibiciones contenidas en el Artículo 128 de esta Constitución; 3º.- Cuando renunciaren sin justa causa" },
  { src := { art := EsLaw.CN.art_131, path := "", idx := none }, dst := { art := EsLaw.CN.art_29, path := "", idx := none }, quote := "constitucionales de acuerdo con el Artículo 29 de esta Constitución en votación nominal y pública con los dos t" },
  { src := { art := EsLaw.CN.art_131, path := "", idx := none }, dst := { art := EsLaw.CN.art_120, path := "", idx := none }, quote := "as concesiones a que se refiere el Art. 120 de esta Constitución; 31º.- Erigir jurisdicciones y establecer c" },
  { src := { art := EsLaw.CN.art_131, path := "", idx := none }, dst := { art := EsLaw.CN.art_80, path := "", idx := none }, quote := "ue se refiere el último inciso del Artículo 80; 36º.- RECIBIR EL INFORME DE LABORES QUE DEBE RENDIR EL FISCAL G" },
  { src := { art := EsLaw.CN.art_135, path := "", idx := none }, dst := { art := EsLaw.CN.art_131, path := "", idx := none }, quote := "20°, 32°, 34°, 35°, 36° Y 37° DEL ART. 131 DE ESTA CONSTITUCIÓN Y EN LOS ANTEJUICIOS EN QUE CONOZCA LA ASAM" },
  { src := { art := EsLaw.CN.art_137, path := "", idx := none }, dst := { art := EsLaw.CN.art_123, path := "", idx := none }, quote := "E POR LA MAYORÍA ESTABLECIDA EN EL ART. 123, Y LO ENVIARÁ AL PRESIDENTE DE LA REPÚBLICA, QUIEN DEBERÁ SANCIO" },
  { src := { art := EsLaw.CN.art_152, path := "", idx := none }, dst := { art := EsLaw.CN.art_127, path := "", idx := none }, quote := "ORDINALES 2°, 3°, 4°, 5° Y 6°, DEL ARTÍCULO 127 DE ESTA CONSTITUCIÓN. (1) (29)" },
  { src := { art := EsLaw.CN.art_161, path := "", idx := none }, dst := { art := EsLaw.CN.art_127, path := "", idx := none }, quote := "ales 2°., 3°., 4°., 5°. y 6°., del Artículo 127 de esta Constitución." },
  { src := { art := EsLaw.CN.art_167, path := "", idx := none }, dst := { art := EsLaw.CN.art_29, path := "", idx := none }, quote := "nstitucionales a que se refiere el Art. 29 de esta Constitución; 6º.- Suspender y restablecer las garantí" },
  { src := { art := EsLaw.CN.art_174, path := "", idx := none }, dst := { art := EsLaw.CN.art_138, path := "", idx := none }, quote := "gano Ejecutivo a que se refiere el Art. 138 y las causas mencionadas en la atribución 7a. del Art. 182 de es" },
  { src := { art := EsLaw.CN.art_174, path := "", idx := none }, dst := { art := EsLaw.CN.art_182, path := "", idx := none }, quote := "ncionadas en la atribución 7a. del Art. 182 de esta Constitución. LA SALA DE LO CONSTITUCIONAL ESTARÁ INTEG" },
  { src := { art := EsLaw.CN.art_182, path := "", idx := none }, dst := { art := EsLaw.CN.art_74, path := "", idx := none }, quote := "dos en los ordinales 2°. y 4°. del Artículo 74 y en los ordinales 1°., 3°., 4°. y 5°. del Artículo 75 de esta C" },
  { src := { art := EsLaw.CN.art_182, path := "", idx := none }, dst := { art := EsLaw.CN.art_75, path := "", idx := none }, quote := "ordinales 1°., 3°., 4°. y 5°. del Artículo 75 de esta Constitución, así como de la rehabilitación correspondie" },
  { src := { art := EsLaw.CN.art_212, path := "", idx := none }, dst := { art := EsLaw.CN.art_86, path := "", idx := none }, quote := "LES DEL GOBIERNO MENCIONADOS EN EL ART. 86, PODRÁN DISPONER DE LA FUERZA ARMADA PARA HACER EFECTIVAS LAS DI" },
  { src := { art := EsLaw.CN.art_250, path := "", idx := none }, dst := { art := EsLaw.CN.art_27, path := "", idx := none }, quote := "te que no estén comprendidos en el Artículo 27 de esta Constitución, serán sancionados con la pena máxima de pr" },
  { src := { art := EsLaw.CN.art_251, path := "", idx := none }, dst := { art := EsLaw.CN.art_30, path := "", idx := none }, quote := "mencionada en el inciso último del Artículo 30 de esta Constitución entre en vigencia, se mantendrá en vigor la" },
  { src := { art := EsLaw.CN.art_252, path := "", idx := none }, dst := { art := EsLaw.CN.art_38, path := "", idx := none }, quote := "establecido en el ordinal 12o. del Artículo 38 de esta Constitución, tendrá aplicación hasta que sea regulado e" },
  { src := { art := EsLaw.CN.art_253, path := "", idx := none }, dst := { art := EsLaw.CN.art_152, path := "", idx := none }, quote := "n los ordinales 3°., 4°. y 5°. del Artículo 152 de esta Constitución, no tendrá aplicación para la próxima elecc" },
  { src := { art := EsLaw.CN.art_255, path := "", idx := none }, dst := { art := EsLaw.CN.art_173, path := "", idx := none }, quote := "y competencia a que se refiere los Artículos 173 y 174 de la misma. Los Magistrados de las Cámaras de Segunda Instancia" },
  { src := { art := EsLaw.CN.art_255, path := "", idx := none }, dst := { art := EsLaw.CN.art_174, path := "", idx := none }, quote := "y competencia a que se refiere los Artículos 173 y 174 de la misma. Los Magistrados de las Cámaras de Segunda Instancia" },
  { src := { art := EsLaw.CN.art_262, path := "", idx := none }, dst := { art := EsLaw.CN.art_204, path := "", idx := none }, quote := "que se refiere el ordinal 1o. del Art. 204 de esta Constitución, serán aprobadas por la Asamblea Legislativ" },
  { src := { art := EsLaw.CN.art_267, path := "", idx := none }, dst := { art := EsLaw.CN.art_105, path := "", idx := none }, quote := "límites máximos establecidos en el Art. 105 de esta Constitución, no fuere transferida en el plazo que allí" },
  { src := { art := EsLaw.CN.art_270, path := "", idx := none }, dst := { art := EsLaw.CN.art_106, path := "", idx := none }, quote := "dispuesto en el inciso tercero del Artículo 106 de esta Constitución no se aplicará a las indemnizaciones proven" },
  { src := { art := EsLaw.CN.art_272, path := "", idx := none }, dst := { art := EsLaw.CN.art_235, path := "", idx := none }, quote := "ir la protesta a que se refiere el Artículo 235, al entrar en vigencia esta Constitución." }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.CN
