import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_7

open EsLaw

namespace EsLawNational.Faults.Administrativa_7

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-15c5f89a3753",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_968287.art_67, path := "", idx := none },
  words := "Art. 67 appears 2 times in LEY ORGANICA DE LA LOTERIA NACIONAL DE BENEFICENCIA",
  evidence := .duplicateBucketArt "67" EsLawNational.SV_968287.bindex,
  note := "Duplicate article Art. 67 in LEY ORGANICA DE LA LOTERIA NACIONAL DE BENEFICENCIA (SV_968287)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-ff9ea9b78675",
  kind := .articleGap,
  site := { art := EsLawNational.SV_968287.art_56, path := "", idx := none },
  words := "Art. 56 is followed by Art. 58; Art. 57 is missing",
  evidence := .bucketArtGap EsLawNational.SV_968287.bindex "56" "57" "58",
  note := "Skipped Art. 57 between Art. 56 and Art. 58 in LEY ORGANICA DE LA LOTERIA NACIONAL DE BENEFICENCIA (SV_968287)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-89a99f00b41d",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_990376.art_6, path := "", idx := none },
  words := "adas y según lo establecido en los artículos 3 y 4 de la presente ley. Así también, transfiérese por Ministerio de",
  evidence := .inactive EsLawNational.SV_990376.art_4 "",
  note := "LEY DE DISOLUCION, LIQUIDACION Y TRASLADO DE FUNCI Art. 6 cites derogated LEY DE DISOLUCION, LIQUIDACION Y TRASLADO DE FUNCI Art. 4"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_7
