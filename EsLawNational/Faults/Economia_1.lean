import EsLaw.Kernel.Fault
import EsLawNational.Laws.Bancaria
import EsLawNational.Laws.Economia_1
import EsLawNational.Laws.Tributaria_1

open EsLaw

namespace EsLawNational.Faults.Economia_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-99ed78beba95",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_1100610.art_71, path := "", idx := none },
  words := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de Bancos en lo que no ",
  evidence := .inactive EsLawNational.SV_559232.art_238 "",
  note := "LEY DE BANCOS DE INVERSION Art. 71 cites derogated LEY DE BANCOS Art. 238"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-47bcb7685302",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_1116772.art_15, path := "", idx := none },
  words := "Art. 15 has literal g) and i) but skips literal h)",
  evidence := .subGap EsLawNational.SV_1116772.art_15 "lit:g" "lit:h" "lit:i",
  note := "Skipped literal h) between g) and i) in LEY PARA EL FOMENTO DE LA EXPANSION DE LAS INVERSIONES Art. 15"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-2a2037d2c875",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559508.art_89, path := "", idx := none },
  words := "el tratamiento establecido, en el artículo 4 numeral 14) de la Ley de Impuesto sobre la Renta, en los término",
  evidence := .inactive EsLawNational.SV_559356.art_4 "num:14",
  note := "LEY DE TITULARIZACION DE ACTIVOS Art. 89 cites derogated num:14 of LEY DE IMPUESTO SOBRE LA RENTA Art. 4"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-eeff2d809ed4",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559519.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559519.bindex,
  note := "Duplicate article Art. 1 in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION (SV_559519)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-12b7f463402b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559519.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559519.bindex,
  note := "Duplicate article Art. 2 in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION (SV_559519)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-03a8347e0112",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559519.art_3, path := "", idx := none },
  words := "Art. 3 appears 3 times in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559519.bindex,
  note := "Duplicate article Art. 3 in LEY DE ZONAS FRANCAS INDUSTRIALES Y DE COMERCIALIZACION (SV_559519)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-311767e99abd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559538.art_23_A, path := "", idx := none },
  words := "Art. 23-A appears 2 times in LEY DEL FONDO DE INVERSION NACIONAL EN ELECTRICIDAD Y TELEFONIA, FINET",
  evidence := .duplicateBucketArt "23-A" EsLawNational.SV_559538.bindex,
  note := "Duplicate article Art. 23-A in LEY DEL FONDO DE INVERSION NACIONAL EN ELECTRICIDAD Y TELEFONIA, FINET (SV_559538)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-fa42c418862f",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559588.art_10, path := "", idx := none },
  words := "Art. 10 is followed by Art. 12; Art. 11 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559588.bindex "10" "11" "12",
  note := "Skipped Art. 11 between Art. 10 and Art. 12 in LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS (SV_559588)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-64dc90bc3983",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559588.art_13, path := "", idx := none },
  words := "caso de excepción dispuesto en el artículo 11 de la presente Ley.",
  evidence := .notInBucket "11" EsLawNational.SV_559588.bindex,
  note := "LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 13 cites LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 11 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-433162867879",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559588.art_14, path := "", idx := none },
  words := "l caso de excepción regulado en el artículo 11 de la presente Ley. En el caso de proyectos o programas que requ",
  evidence := .notInBucket "11" EsLawNational.SV_559588.bindex,
  note := "LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 14 cites LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 11 (missing)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-3529cbeab85c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559588.art_15, path := "", idx := none },
  words := "caso de excepción dispuesto en el artículo 11 de la presente Ley. TITULO V CAPITULO UNICO Del Reglamento y V",
  evidence := .notInBucket "11" EsLawNational.SV_559588.bindex,
  note := "LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 15 cites LEY DEL SISTEMA NACIONAL DE INVERSIONES PUBLICAS Art. 11 (missing)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Economia_1
