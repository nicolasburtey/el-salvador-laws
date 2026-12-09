import EsLaw.Kernel.Fault
import EsLawNational.Laws.DerechosHumanos
import EsLawNational.Laws.Penal_2

open EsLaw

namespace EsLawNational.Faults.DerechosHumanos

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-babe08817bc1",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559217.art_5, path := "", idx := none },
  words := "el procedimiento que establece el artículo 718 del Código Procesal Penal. (Artículo declarado inconstitucional",
  evidence := .notInBucket "718" EsLawNational.SV_563879.bindex,
  note := "LEY DE AMNISTIA GENERAL PARA LA CONSOLIDACION DE L Art. 5 cites CODIGO PROCESAL PENAL Art. 718 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def faults : List Fault := [f_0000]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.DerechosHumanos
