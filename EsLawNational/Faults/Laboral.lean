import EsLaw.Kernel.Fault
import EsLawNational.Laws.Laboral

open EsLaw

namespace EsLawNational.Faults.Laboral

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-942932a8fe1c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558816.art_189, path := "", idx := none },
  words := "i tendrá efecto lo dispuesto en el Art. 186. También podrá el patrono, de acuerdo con la mayoría de trabajad",
  evidence := .inactive EsLawNational.SV_558816.art_186 "",
  note := "CODIGO DE TRABAJO Art. 189 cites derogated CODIGO DE TRABAJO Art. 186"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-72b0088de1b1",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559715.art_27, path := "", idx := none },
  words := "el procedimiento establecido en el Art. 979 Pr.",
  evidence := .notInBucket "979" EsLawNational.SV_559715.bindex,
  note := "LEY SOBRE SEGURIDAD E HIGIENE DEL TRABAJO Art. 27 cites LEY SOBRE SEGURIDAD E HIGIENE DEL TRABAJO Art. 979 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-5caa9ae67cb7",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_908193.art_9, path := "", idx := none },
  words := "Art. 9 has literal g) and i) but skips literal h)",
  evidence := .subGap EsLawNational.SV_908193.art_9 "lit:g" "lit:h" "lit:i",
  note := "Skipped literal h) between g) and i) in LEY DE REGULACION DEL TELETRABAJO Art. 9"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Laboral
