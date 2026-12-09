import EsLaw.Kernel.Fault
import EsLawNational.Laws.Aduanal

open EsLaw

namespace EsLawNational.Faults.Aduanal

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-2e84f3a1980c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559501.art_11, path := "", idx := none },
  words := "Art. 11 appears 2 times in LEY DE SIMPLIFICACION ADUANERA",
  evidence := .duplicateBucketArt "11" EsLawNational.SV_559501.bindex,
  note := "Duplicate article Art. 11 in LEY DE SIMPLIFICACION ADUANERA (SV_559501)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-a8ce08665704",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559501.art_20, path := "", idx := none },
  words := "Art. 20 is followed by Art. 22; Art. 21 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559501.bindex "20" "21" "22",
  note := "Skipped Art. 21 between Art. 20 and Art. 22 in LEY DE SIMPLIFICACION ADUANERA (SV_559501)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-350c1d775e99",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559501.art_20, path := "", idx := none },
  words := "da con las operaciones aduaneras. Art. 21 El Presidente de la República emitirá el reglamento de la presen",
  evidence := .notInBucket "21" EsLawNational.SV_559501.bindex,
  note := "LEY DE SIMPLIFICACION ADUANERA Art. 20 cites LEY DE SIMPLIFICACION ADUANERA Art. 21 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-17f284d79f85",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559615.art_19, path := "", idx := none },
  words := "a que se refiere el literal b) del Art. 13 de esta Ley.",
  evidence := .inactive EsLawNational.SV_559615.art_13 "lit:b",
  note := "LEY ESPECIAL PARA SANCIONAR INFRACCIONES ADUANERAS Art. 19 cites derogated lit:b of LEY ESPECIAL PARA SANCIONAR INFRACCIONES ADUANERAS Art. 13"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Aduanal
