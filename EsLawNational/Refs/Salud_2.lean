import EsLaw.Kernel.Basic
import EsLawNational.Laws.CivilYMercantil
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Constitucional
import EsLawNational.Laws.Salud_1
import EsLawNational.Laws.Salud_2

open EsLaw

namespace EsLawNational.Refs.Salud_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_612171.art_6, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_2, path := "", idx := none }, quote := "a las actividades descritas en el artículo 2 de la presente Ley; d) Autorizar la inscripción, importación," },
  { src := { art := EsLawNational.SV_612171.art_43, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_2, path := "", idx := none }, quote := "Los sujetos regulados en el artículo 2 de la presente Ley, tendrán un plazo perentorio de un año partir" },
  { src := { art := EsLawNational.SV_612171.art_77, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_21, path := "", idx := none }, quote := "Incumplir con lo dispuesto en el Art. 21 de la presente Ley. b) Negarse a dispensar medicamentos sin ca" },
  { src := { art := EsLawNational.SV_612171.art_79, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_24, path := "", idx := none }, quote := "idades; f) El incumplimiento del Art. 24 de esta Ley que regula la dispensación de medicamentos; g) Dis" },
  { src := { art := EsLawNational.SV_612171.art_79, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_39, path := "", idx := none }, quote := "iento y transporte regulados en el artículo 39 de esta Ley; w) Realizar la sustitución de un medicamento por o" },
  { src := { art := EsLawNational.SV_612171.art_82, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_77, path := "", idx := none }, quote := "os. En el caso del literal (b) del artículo 77 de la presente Ley, la multa será impuesta al establecimiento fa" },
  { src := { art := EsLawNational.SV_612171.art_83, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_78, path := "", idx := none }, quote := ", (e), (f) (g) (h), (j), e (i) del artículo 78 de la presente ley, se sancionará con una multa de veintiséis a" },
  { src := { art := EsLawNational.SV_612171.art_84, path := "", idx := none }, dst := { art := EsLawNational.SV_612171.art_79, path := "", idx := none }, quote := "(g), (k), (l), (p), (r) y (s) del artículo 79 de la presente ley, se sancionará con una multa de cien a doscie" },
  { src := { art := EsLawNational.SV_613344.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_613344.art_2, path := "", idx := none }, quote := "las instituciones señaladas en el artículo 2 de la presente Ley, una lista oficial de vacunas. La lista podrá" },
  { src := { art := EsLawNational.SV_613344.art_31, path := "", idx := none }, dst := { art := EsLawNational.CN.art_168, path := "", idx := none }, quote := "de conformidad al ordinal 14° del Art. 168 de la Constitución, contará con un plazo de 180 días contados a" },
  { src := { art := EsLawNational.SV_752447.art_31, path := "", idx := none }, dst := { art := EsLawNational.SV_558815.art_34, path := "", idx := none }, quote := "lados por el Código de Salud en su artículo 34 y otras disposiciones relativas a la materia, los profesionales" },
  { src := { art := EsLawNational.SV_752447.art_33, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_20, path := "", idx := none }, quote := "onal, tal como se especifica en el artículo 20 de la presente ley. d) Custodiar los expedientes clínicos de l" },
  { src := { art := EsLawNational.SV_752447.art_34, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_13, path := "", idx := none }, quote := "nera detallada lo estipulado en el artículo 13 de la presente ley. Responsabilidad por contratación de persona" },
  { src := { art := EsLawNational.SV_752447.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_27, path := "lit:e", idx := some 4 }, quote := "nes indicadas en el literal e) del artículo 27. g) Irrespetar la intimidad de los demás pacientes y realizar" },
  { src := { art := EsLawNational.SV_752447.art_40, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_54, path := "", idx := none }, quote := "correspondiente, establecido en el artículo 54 de la presente ley; si se determina que se ha cometido una infra" },
  { src := { art := EsLawNational.SV_752447.art_44, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_14, path := "", idx := none }, quote := "a el informe escrito que regula el Art. 14 de la presente ley, u otorgarlo incompleto. d) Negarse de mane" },
  { src := { art := EsLawNational.SV_752447.art_53, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_8, path := "lit:b", idx := some 1 }, quote := "te el dictamen a que se refiere el Art. 8 literal b) de la presente ley; procediéndose a continuación conf" },
  { src := { art := EsLawNational.SV_780632.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_13, path := "", idx := none }, quote := "o los derechos establecidos en los artículos 13 y 14 de la Ley de Deberes y Derechos de los Pacientes y Prestadores d" },
  { src := { art := EsLawNational.SV_780632.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_14, path := "", idx := none }, quote := "o los derechos establecidos en los artículos 13 y 14 de la Ley de Deberes y Derechos de los Pacientes y Prestadores d" },
  { src := { art := EsLawNational.SV_780632.art_27, path := "", idx := none }, dst := { art := EsLawNational.SV_780632.art_15, path := "", idx := none }, quote := "ón de cumplir lo establecido en el artículo 15 de la presente ley, todo con garantía a su confidencialidad. Re" },
  { src := { art := EsLawNational.SV_780632.art_31, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_16, path := "", idx := none }, quote := "eberá cumplir lo establecido en el artículo 16 de la Ley de Deberes y Derechos de los Pacientes y Prestadores d" },
  { src := { art := EsLawNational.SV_780632.art_33, path := "", idx := none }, dst := { art := EsLawNational.SV_780632.art_15, path := "", idx := none }, quote := "serológica, como se describe en el Art. 15. f) Negarse a informar al Ministerio de Salud sobre las person" },
  { src := { art := EsLawNational.SV_780632.art_34, path := "", idx := none }, dst := { art := EsLawNational.SV_780632.art_10, path := "", idx := none }, quote := "ar los derechos reconocidos en los artículos 10 y 11 de la presente ley. f) Negarse a aplicar los procedimientos de" },
  { src := { art := EsLawNational.SV_780632.art_34, path := "", idx := none }, dst := { art := EsLawNational.SV_780632.art_11, path := "", idx := none }, quote := "ar los derechos reconocidos en los artículos 10 y 11 de la presente ley. f) Negarse a aplicar los procedimientos de" },
  { src := { art := EsLawNational.SV_780632.art_43, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_177, path := "", idx := none }, quote := "á hacerse según lo prescrito en el artículo 177 del Código Procesal Civil y Mercantil. Rebeldía" },
  { src := { art := EsLawNational.SV_865557.art_38, path := "", idx := none }, dst := { art := EsLawNational.SV_865557.art_6, path := "", idx := none }, quote := "saria por el Consejo de acuerdo al artículo 6, literales b), c), d) y m) de esta ley. De ser solicitadas plaza" },
  { src := { art := EsLawNational.SV_865557.art_58, path := "", idx := none }, dst := { art := EsLawNational.SV_865557.art_33, path := "", idx := none }, quote := "Para efecto de aplicación del artículo 33 de la presente ley, las jornadas de servicios médico asistencial" },
  { src := { art := EsLawNational.SV_871777.art_10, path := "", idx := none }, dst := { art := EsLawNational.SV_871777.art_7, path := "", idx := none }, quote := "os colaboradores mencionados en el artículo 7, definirán las acciones a ejecutar dentro de la Política y Plan" },
  { src := { art := EsLawNational.SV_871777.art_38, path := "", idx := none }, dst := { art := EsLawNational.SV_871777.art_8, path := "", idx := none }, quote := "a lo establecido en el literal d) artículo 8, y lo que corresponde al ente contralor en el ámbito de su compe" },
  { src := { art := EsLawNational.SV_884899.art_4, path := "", idx := none }, dst := { art := EsLawNational.SV_558815.art_82, path := "", idx := none }, quote := "n el ser humano, de acuerdo con el artículo 82 del Código de Salud. b) Banco de alimentos: Organización sin á" },
  { src := { art := EsLawNational.SV_913237.art_7, path := "", idx := none }, dst := { art := EsLawNational.SV_752447.art_15, path := "", idx := none }, quote := "u consentimiento de conformidad al artículo 15 de la Ley de Deberes y Derechos de los Pacientes y Prestadores d" },
  { src := { art := EsLawNational.SV_931135.art_4, path := "", idx := none }, dst := { art := EsLawNational.CN.art_137, path := "", idx := none }, quote := "e del 2020; todo de conformidad al Art. 137 inciso tercero de la Constitución de la República. NORMA CRISTIN" },
  { src := { art := EsLawNational.SV_945010.art_2, path := "", idx := none }, dst := { art := EsLawNational.SV_945010.art_1, path := "", idx := none }, quote := "de salud pública en el sentido del artículo 1." },
  { src := { art := EsLawNational.SV_945010.art_5, path := "", idx := none }, dst := { art := EsLawNational.SV_945010.art_4, path := "", idx := none }, quote := "La inmunidad en virtud del artículo 4 aplicará ante cualquier reclamo que tenga como relación causal e" },
  { src := { art := EsLawNational.SV_945010.art_6, path := "", idx := none }, dst := { art := EsLawNational.SV_945010.art_4, path := "", idx := none }, quote := "La inmunidad en virtud del artículo 4 no se aplica a una demanda por muerte o lesiones graves que haya" },
  { src := { art := EsLawNational.SV_945010.art_8, path := "", idx := none }, dst := { art := EsLawNational.SV_945010.art_3, path := "", idx := none }, quote := "pandemia COVID-19 señalados en el Art. 3 del presente decreto, en consecuencia, las contrataciones de dic" },
  { src := { art := EsLawNational.SV_945010.art_8, path := "", idx := none }, dst := { art := EsLawNational.SV_558804.art_1488, path := "", idx := none }, quote := "bienes públicos establecido en el artículo 1488 del Código Civil, o en cualquier otra ley aplicable. Sin perjuic" },
  { src := { art := EsLawNational.SV_945010.art_8, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_590, path := "", idx := none }, quote := "ejecución especial regulada en los Artículos 590 y 591 del Código Procesal Civil y Mercantil." },
  { src := { art := EsLawNational.SV_945010.art_8, path := "", idx := none }, dst := { art := EsLawNational.SV_564928.art_591, path := "", idx := none }, quote := "ejecución especial regulada en los Artículos 590 y 591 del Código Procesal Civil y Mercantil." },
  { src := { art := EsLawNational.SV_945010.art_10, path := "", idx := none }, dst := { art := EsLawNational.SV_945010.art_6, path := "", idx := none }, quote := "mala conducta o dolo en virtud del Artículo 6 de esta ley." },
  { src := { art := EsLawNational.SV_983397.art_2, path := "", idx := none }, dst := { art := EsLawNational.SV_558815.art_10, path := "", idx := none }, quote := "esente decreto y de conformidad al Art. 10 reformado, del Código de Salud aprobado mediante Decreto Legisla" },
  { src := { art := EsLawNational.SV_983397.art_3, path := "", idx := none }, dst := { art := EsLawNational.SV_558815.art_11, path := "", idx := none }, quote := "ería deberán ser de conformidad al Art. 11 del Código de Salud, siendo este de dos años, el cual deberá con" },
  { src := { art := EsLawNational.SV_996864.art_8, path := "", idx := none }, dst := { art := EsLawNational.SV_956030.art_4, path := "", idx := none }, quote := "n los conceptos establecidos en el artículo 4 de la Ley Nacer con Cariño para un Parto Respetado y un Cuidado" },
  { src := { art := EsLawNational.SV_996864.art_35, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_19, path := "", idx := none }, quote := "asos especiales comprendidos en el artículo 19 de esta Ley. Donaciones" },
  { src := { art := EsLawNational.SV_996864.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_29, path := "", idx := none }, quote := "o etiquetado, establecidos en los artículos 29 y 32 de la presente Ley. (1) g) Realizar o aceptar donaciones de pr" },
  { src := { art := EsLawNational.SV_996864.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_32, path := "", idx := none }, quote := "o etiquetado, establecidos en los artículos 29 y 32 de la presente Ley. (1) g) Realizar o aceptar donaciones de pr" },
  { src := { art := EsLawNational.SV_996864.art_42, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_37, path := "", idx := none }, quote := "prestación laboral prevista en el artículo 37 de la presente Ley. Sanciones" },
  { src := { art := EsLawNational.SV_996864.art_44, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_40, path := "", idx := none }, quote := ". En los casos a que se refiere el artículo 40; los literales c), d), y e) del artículo 41; y c) y e) del artíc" },
  { src := { art := EsLawNational.SV_996864.art_44, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_41, path := "", idx := none }, quote := "40; los literales c), d), y e) del artículo 41; y c) y e) del artículo 42 se aplicarán las sanciones o multas c" },
  { src := { art := EsLawNational.SV_996864.art_44, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_42, path := "", idx := none }, quote := "e) del artículo 41; y c) y e) del artículo 42 se aplicarán las sanciones o multas correspondientes y en su cas" },
  { src := { art := EsLawNational.SV_996864.art_50, path := "", idx := none }, dst := { art := EsLawNational.SV_996864.art_49, path := "", idx := none }, quote := "rrido el término establecido en el artículo 49 de la presente Ley, se abrirá a pruebas por un plazo no superior" },
  { src := { art := EsLawNational.SV_996864.art_56, path := "", idx := none }, dst := { art := EsLawNational.CN.art_168, path := "", idx := none }, quote := "de conformidad al ordinal 14° del artículo 168 de la Constitución, deberá actualizar el Reglamento de la presen" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Salud_2
