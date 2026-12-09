import EsLaw.Kernel.Fault
import EsLawNational.Laws.Menores

open EsLaw

namespace EsLawNational.Faults.Menores

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-ecfdbb307e91",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_609483.art_37, path := "", idx := none },
  words := "Art. 37 appears 2 times in LEY GENERAL DE JUVENTUD",
  evidence := .duplicateBucketArt "37" EsLawNational.SV_609483.bindex,
  note := "Duplicate article Art. 37 in LEY GENERAL DE JUVENTUD (SV_609483)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-30e7feb63ef8",
  kind := .articleGap,
  site := { art := EsLawNational.SV_986711.art_158, path := "", idx := none },
  words := "Art. 158 is followed by Art. 160; Art. 159 is missing",
  evidence := .bucketArtGap EsLawNational.SV_986711.bindex "158" "159" "160",
  note := "Skipped Art. 159 between Art. 158 and Art. 160 in LEY CRECER JUNTOS PARA LA PROTECCION INTEGRAL DE LA PRIMERA INFANCIA, NIÑEZ Y AD (SV_986711)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def faults : List Fault := [f_0000, f_0001]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Menores
