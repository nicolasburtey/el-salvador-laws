import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_6

open EsLaw

namespace EsLawNational.Faults.Administrativa_6

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def faults : List Fault := []

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_6
