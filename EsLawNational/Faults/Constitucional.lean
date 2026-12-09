import EsLaw.Kernel.Fault
import EsLawNational.Laws.Constitucional

open EsLaw

namespace EsLawNational.Faults.Constitucional

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-22cf973d4242",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559469.art_43, path := "", idx := none },
  words := "a de las causales enumeradas en el Art. 287 I.",
  evidence := .notInBucket "287" EsLawNational.SV_559469.bindex,
  note := "LEY DE PROCEDIMIENTOS CONSTITUCIONALES Art. 43 cites LEY DE PROCEDIMIENTOS CONSTITUCIONALES Art. 287 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def faults : List Fault := [f_0000]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Constitucional
