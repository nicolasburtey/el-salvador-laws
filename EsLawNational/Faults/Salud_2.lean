import EsLaw.Kernel.Fault
import EsLawNational.Laws.Salud_2

open EsLaw

namespace EsLawNational.Faults.Salud_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-8069fa7cc14c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_612171.art_78, path := "", idx := none },
  words := "tenida; e) El incumplimiento del Artículo 5 relacionado sobre la incompatibilidad del Regente; f) Dispensa",
  evidence := .inactive EsLawNational.SV_612171.art_5 "",
  note := "LEY DE MEDICAMENTOS Art. 78 cites derogated LEY DE MEDICAMENTOS Art. 5"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-95cdc4d42704",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_612171.art_79, path := "", idx := none },
  words := "Art. 79 has literal s) and u) but skips literal t)",
  evidence := .subGap EsLawNational.SV_612171.art_79 "lit:s" "lit:t" "lit:u",
  note := "Skipped literal t) between s) and u) in LEY DE MEDICAMENTOS Art. 79"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-e7707402b4ee",
  kind := .articleGap,
  site := { art := EsLawNational.SV_613344.art_6, path := "", idx := none },
  words := "Art. 6 is followed by Art. 8; Art. 7 is missing",
  evidence := .bucketArtGap EsLawNational.SV_613344.bindex "6" "7" "8",
  note := "Skipped Art. 7 between Art. 6 and Art. 8 in LEY DE VACUNAS (SV_613344)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-50a7b7bc69c2",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_996864.art_17, path := "", idx := none },
  words := "Art. 17 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLawNational.SV_996864.art_17 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in LEY AMOR CONVERTIDO EN ALIMENTO PARA EL FOMENTO, PROTECCION Y APOYO A  Art. 17"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Salud_2
