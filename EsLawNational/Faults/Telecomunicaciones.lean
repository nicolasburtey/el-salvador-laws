import EsLaw.Kernel.Fault
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Telecomunicaciones

open EsLaw

namespace EsLawNational.Faults.Telecomunicaciones

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-977c0ca52fb5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559458.art_43, path := "", idx := none },
  words := "Art. 43 appears 2 times in LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL DE TELECOMUNICACIONES",
  evidence := .duplicateBucketArt "43" EsLawNational.SV_559458.bindex,
  note := "Duplicate article Art. 43 in LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL DE TELECOMUNICACIONES (SV_559458)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-de9228ca5819",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559458.art_4, path := "", idx := none },
  words := "Art. 4 has literal d) and f) but skips literal e)",
  evidence := .subGap EsLawNational.SV_559458.art_4 "lit:d" "lit:e" "lit:f",
  note := "Skipped literal e) between d) and f) in LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL DE TELECOMUNICACION Art. 4"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-4cc4afe2bebd",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559458.art_41, path := "", idx := none },
  words := "cará el límite a que se refiere el artículo 58 del mismo Código; además los trabajadores cuyos salarios no exce",
  evidence := .notInBucket "58" EsLawNational.SV_559458.bindex,
  note := "LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL Art. 41 cites LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL Art. 58 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-143f6ebf6e4c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559458.art_49, path := "", idx := none },
  words := "ndrá aplicación lo dispuesto en el artículo 148 de las Disposiciones Generales de Presupuestos, ni lo dispuesto",
  evidence := .notInBucket "148" EsLawNational.SV_558804.bindex,
  note := "LEY DE PRIVATIZACION DE LA ADMINISTRACION NACIONAL Art. 49 cites CODIGO CIVIL Art. 148 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-ce42ba75de25",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559506.art_8, path := "", idx := none },
  words := "Art. 8 is followed by Art. 10; Art. 9 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559506.bindex "8" "9" "10",
  note := "Skipped Art. 9 between Art. 8 and Art. 10 in LEY DE TELECOMUNICACIONES (SV_559506)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-35e6ef6fa753",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559506.art_29, path := "", idx := none },
  words := "Art. 29 has literal m) and o) but skips literal n)",
  evidence := .subGap EsLawNational.SV_559506.art_29 "lit:m" "lit:n" "lit:o",
  note := "Skipped literal n) between m) and o) in LEY DE TELECOMUNICACIONES Art. 29"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-ac34523ddcc1",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559506.art_85_I, path := "", idx := none },
  words := "ento de prórroga establecido en el Art. 129-A de este Decreto. (20)",
  evidence := .notInBucket "129-A" EsLawNational.SV_559506.bindex,
  note := "LEY DE TELECOMUNICACIONES Art. 85-I cites LEY DE TELECOMUNICACIONES Art. 129-A (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Telecomunicaciones
