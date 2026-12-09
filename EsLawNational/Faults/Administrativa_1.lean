import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_1

open EsLaw

namespace EsLawNational.Faults.Administrativa_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-3a1b4711e8e4",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_1003204.art_2, path := "", idx := none },
  words := "Art. 2 has literal k) and m) but skips literal l)",
  evidence := .subGap EsLawNational.SV_1003204.art_2 "lit:k" "lit:l" "lit:m",
  note := "Skipped literal l) between k) and m) in LEY INTEGRAL DEL SISTEMA DE PENSIONES Art. 2"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-4bd077f6f5f4",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_1003204.art_20, path := "", idx := none },
  words := "Art. 20 has literal g) and i) but skips literal h)",
  evidence := .subGap EsLawNational.SV_1003204.art_20 "lit:g" "lit:h" "lit:i",
  note := "Skipped literal h) between g) and i) in LEY INTEGRAL DEL SISTEMA DE PENSIONES Art. 20"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-7cfc0c40cf1a",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_1041602.art_12, path := "", idx := none },
  words := "Art. 12 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLawNational.SV_1041602.art_12 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in LEY ESPECIAL DE ESTADISTICA Y CENSOS Art. 12"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_1
