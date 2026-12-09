import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_4
import EsLawNational.Laws.Bancaria

open EsLaw

namespace EsLawNational.Faults.Administrativa_4

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-cc61e7575839",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559477.art_41, path := "", idx := none },
  words := "Art. 41 is followed by Art. 43; Art. 42 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559477.bindex "41" "42" "43",
  note := "Skipped Art. 42 between Art. 41 and Art. 43 in LEY DE PROTECCION CIVIL, PREVENCION Y MITIGACION DE DESASTRES (SV_559477)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-328407fb9d14",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559495.art_72, path := "", idx := none },
  words := "Art. 72 appears 2 times in LEY DE SERVICIO CIVIL",
  evidence := .duplicateBucketArt "72" EsLawNational.SV_559495.bindex,
  note := "Duplicate article Art. 72 in LEY DE SERVICIO CIVIL (SV_559495)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-f6769cb4e8bd",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559495.art_61, path := "", idx := none },
  words := "quien procederá como dispone en el Artículo 1112 del mismo Código. (7) Si después de recibida la carta acordada p",
  evidence := .notInBucket "1112" EsLawNational.SV_559495.bindex,
  note := "LEY DE SERVICIO CIVIL Art. 61 cites LEY DE SERVICIO CIVIL Art. 1112 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-8015d2ca9f14",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559516.art_4, path := "", idx := none },
  words := "ación prevista en el inciso 2º del Art. 8, cuando no tuviere plazo vencido para el pago a la fecha señalad",
  evidence := .inactive EsLawNational.SV_559516.art_8 "",
  note := "LEY DE VIALIDAD Art. 4 cites derogated LEY DE VIALIDAD Art. 8"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-655fbf5eb541",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559540.art_48, path := "", idx := none },
  words := "lo pertinente lo dispuesto en los Arts. 53 y 54 de la Ley Orgánica del Banco Central de Reserva. Igual procedimi",
  evidence := .inactive EsLawNational.SV_559666.art_53 "",
  note := "LEY DEL FONDO NACIONAL DE VIVIENDA POPULAR Art. 48 cites derogated LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 53"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-8d57c1cd055d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559548.art_76, path := "", idx := none },
  words := "Art. 76 appears 2 times in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA",
  evidence := .duplicateBucketArt "76" EsLawNational.SV_559548.bindex,
  note := "Duplicate article Art. 76 in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA (SV_559548)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-fbe709c29599",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559548.art_149, path := "", idx := none },
  words := "Art. 149 appears 2 times in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA",
  evidence := .duplicateBucketArt "149" EsLawNational.SV_559548.bindex,
  note := "Duplicate article Art. 149 in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA (SV_559548)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-c03bd15f1200",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559548.art_20, path := "", idx := none },
  words := "Art. 20 is followed by Art. 22; Art. 21 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559548.bindex "20" "21" "22",
  note := "Skipped Art. 21 between Art. 20 and Art. 22 in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA (SV_559548)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-7fc18ee0b968",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559548.art_140, path := "", idx := none },
  words := "Art. 140 is followed by Art. 142; Art. 141 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559548.bindex "140" "141" "142",
  note := "Skipped Art. 141 between Art. 140 and Art. 142 in LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA ARMADA (SV_559548)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-482d8ea16e05",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559548.art_140, path := "", idx := none },
  words := "de enero de 1972, publicada en el Art. 141.- TIEMPO COMPUTABLE PENSION. Para efectos de Pensión Militar, el",
  evidence := .notInBucket "141" EsLawNational.SV_559548.bindex,
  note := "LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA Art. 140 cites LEY DEL INSTITUTO DE PREVISION SOCIAL DE LA FUERZA Art. 141 (missing)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-56c3401d6993",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559609.art_1, path := "", idx := none },
  words := "e dicha Convención menciona en los artículos 7, 10, 16 y 19 de la misma. Las Zonas Delimitadas en las que se aplicará la pre",
  evidence := .notInBucket "16" EsLawNational.SV_559609.bindex,
  note := "LEY ESPECIAL PARA LA LEGALIZACION DE LOS DERECHOS  Art. 1 cites LEY ESPECIAL PARA LA LEGALIZACION DE LOS DERECHOS  Art. 16 (missing)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-d3a4ea48f843",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559609.art_1, path := "", idx := none },
  words := "e dicha Convención menciona en los artículos 7, 10, 16 y 19 de la misma. Las Zonas Delimitadas en las que se aplicará la pre",
  evidence := .notInBucket "19" EsLawNational.SV_559609.bindex,
  note := "LEY ESPECIAL PARA LA LEGALIZACION DE LOS DERECHOS  Art. 1 cites LEY ESPECIAL PARA LA LEGALIZACION DE LOS DERECHOS  Art. 19 (missing)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-fd2d7d8958ca",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559685.art_17, path := "", idx := none },
  words := "ropiado la acción que establece el artículo 900 C.",
  evidence := .notInBucket "900" EsLawNational.SV_559685.bindex,
  note := "LEY PARA LA CONSTRUCCION, ADMINISTRACION Y OPERACI Art. 17 cites LEY PARA LA CONSTRUCCION, ADMINISTRACION Y OPERACI Art. 900 (missing)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-394580e69ca1",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559685.art_23, path := "", idx := none },
  words := "á en su caso de lo dispuesto en el artículo 696 C.",
  evidence := .notInBucket "696" EsLawNational.SV_559685.bindex,
  note := "LEY PARA LA CONSTRUCCION, ADMINISTRACION Y OPERACI Art. 23 cites LEY PARA LA CONSTRUCCION, ADMINISTRACION Y OPERACI Art. 696 (missing)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_4
