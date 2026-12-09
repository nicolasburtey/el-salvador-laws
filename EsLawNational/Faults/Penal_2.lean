import EsLaw.Kernel.Fault
import EsLawNational.Laws.Penal_2

open EsLaw

namespace EsLawNational.Faults.Penal_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-043d3252d001",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_563879.art_502, path := "", idx := none },
  words := "Art. 502 appears 4 times in CODIGO PROCESAL PENAL",
  evidence := .duplicateBucketArt "502" EsLawNational.SV_563879.bindex,
  note := "Duplicate article Art. 502 in CODIGO PROCESAL PENAL (SV_563879)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def faults : List Fault := [f_0000]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Penal_2
