import EsLaw.Kernel.Fault
import EsLawNational.Laws.Maritimo

open EsLaw

namespace EsLawNational.Faults.Maritimo

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-599d9066d9c3",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_1019420.art_228, path := "", idx := none },
  words := "Art. 228 appears 2 times in LEY DE NAVEGACION",
  evidence := .duplicateBucketArt "228" EsLawNational.SV_1019420.bindex,
  note := "Duplicate article Art. 228 in LEY DE NAVEGACION (SV_1019420)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-ed7c97711391",
  kind := .articleGap,
  site := { art := EsLawNational.SV_1019420.art_225, path := "", idx := none },
  words := "Art. 225 is followed by Art. 227; Art. 226 is missing",
  evidence := .bucketArtGap EsLawNational.SV_1019420.bindex "225" "226" "227",
  note := "Skipped Art. 226 between Art. 225 and Art. 227 in LEY DE NAVEGACION (SV_1019420)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-3076c010dc57",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_629621.art_11, path := "", idx := none },
  words := "Art. 11 appears 2 times in LEY REGLAMENTARIA DE MARINA",
  evidence := .duplicateBucketArt "11" EsLawNational.SV_629621.bindex,
  note := "Duplicate article Art. 11 in LEY REGLAMENTARIA DE MARINA (SV_629621)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-bed84c9125d9",
  kind := .articleGap,
  site := { art := EsLawNational.SV_629621.art_110, path := "", idx := none },
  words := "Art. 110 is followed by Art. 112; Art. 111 is missing",
  evidence := .bucketArtGap EsLawNational.SV_629621.bindex "110" "111" "112",
  note := "Skipped Art. 111 between Art. 110 and Art. 112 in LEY REGLAMENTARIA DE MARINA (SV_629621)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-e08020d1b2dd",
  kind := .articleGap,
  site := { art := EsLawNational.SV_629621.art_131, path := "", idx := none },
  words := "Art. 131 is followed by Art. 133; Art. 132 is missing",
  evidence := .bucketArtGap EsLawNational.SV_629621.bindex "131" "132" "133",
  note := "Skipped Art. 132 between Art. 131 and Art. 133 in LEY REGLAMENTARIA DE MARINA (SV_629621)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-961f345cc0f3",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_629621.art_2, path := "", idx := none },
  words := "as disposiciones contenidas en los artículos 276 hasta el 293 de la Ordenanza del Ejército y si es Comandante Loc",
  evidence := .notInBucket "276" EsLawNational.SV_629621.bindex,
  note := "LEY REGLAMENTARIA DE MARINA Art. 2 cites LEY REGLAMENTARIA DE MARINA Art. 276 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-652979248f69",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_629621.art_2, path := "", idx := none },
  words := "con las atribuciones que señala el artículo 297 de la misma Ley. TITULO II De la Autoridad Marítima y sus atrib",
  evidence := .notInBucket "297" EsLawNational.SV_629621.bindex,
  note := "LEY REGLAMENTARIA DE MARINA Art. 2 cites LEY REGLAMENTARIA DE MARINA Art. 297 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Maritimo
