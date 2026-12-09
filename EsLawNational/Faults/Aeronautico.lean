import EsLaw.Kernel.Fault
import EsLawNational.Laws.Aeronautico

open EsLaw

namespace EsLawNational.Faults.Aeronautico

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-132d31535a2c",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559640.art_218, path := "", idx := none },
  words := "Art. 218 is followed by Art. 220; Art. 219 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559640.bindex "218" "219" "220",
  note := "Skipped Art. 219 between Art. 218 and Art. 220 in LEY ORGANICA DE AVIACION CIVIL (SV_559640)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-1a907b3edf9d",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_884354.art_3, path := "", idx := none },
  words := "sujetas de remuneración; según el art. 92 de la LOAC, como las operaciones utilizadas para los servicios e",
  evidence := .notInBucket "92" EsLawNational.SV_884354.bindex,
  note := "LEY ESPECIAL PARA EL ESTABLECIMIENTO DE LAS TARIFA Art. 3 cites LEY ESPECIAL PARA EL ESTABLECIMIENTO DE LAS TARIFA Art. 92 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def faults : List Fault := [f_0000, f_0001]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Aeronautico
