import EsLaw.Kernel.Fault
import EsLawNational.Laws.TransitoYSeguridadVial

open EsLaw

namespace EsLawNational.Faults.TransitoYSeguridadVial

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-00e9d8883a60",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559470.art_42, path := "", idx := none },
  words := "hombres buenos a que se refiere el Art. 172 Pr. El Juez actuará como moderador en la audiencia conciliatoria",
  evidence := .notInBucket "172" EsLawNational.SV_559470.bindex,
  note := "LEY DE PROCEDIMIENTOS ESPECIALES SOBRE ACCIDENTES  Art. 42 cites LEY DE PROCEDIMIENTOS ESPECIALES SOBRE ACCIDENTES  Art. 172 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-971742cb141e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559512.art_28, path := "", idx := none },
  words := "Art. 28 appears 3 times in LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD VIAL",
  evidence := .duplicateBucketArt "28" EsLawNational.SV_559512.bindex,
  note := "Duplicate article Art. 28 in LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD VIAL (SV_559512)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-c5f1d9052e44",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559512.art_34, path := "", idx := none },
  words := "Art. 34 appears 2 times in LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD VIAL",
  evidence := .duplicateBucketArt "34" EsLawNational.SV_559512.bindex,
  note := "Duplicate article Art. 34 in LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD VIAL (SV_559512)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-c417265a51c6",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559512.art_41, path := "", idx := none },
  words := "dispuesto en este artículo y en el Art. 38, serán sancionados conforme lo establezca el reglamento respecti",
  evidence := .inactive EsLawNational.SV_559512.art_38 "",
  note := "LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD  Art. 41 cites derogated LEY DE TRANSPORTE TERRESTRE, TRANSITO Y SEGURIDAD  Art. 38"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-47cd47229f66",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559537.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in LEY DEL FONDO DE CONSERVACION VIAL",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559537.bindex,
  note := "Duplicate article Art. 1 in LEY DEL FONDO DE CONSERVACION VIAL (SV_559537)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-6f209e106d3b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559537.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in LEY DEL FONDO DE CONSERVACION VIAL",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559537.bindex,
  note := "Duplicate article Art. 2 in LEY DEL FONDO DE CONSERVACION VIAL (SV_559537)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-be1c8e760583",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559537.art_3, path := "", idx := none },
  words := "Art. 3 appears 3 times in LEY DEL FONDO DE CONSERVACION VIAL",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559537.bindex,
  note := "Duplicate article Art. 3 in LEY DEL FONDO DE CONSERVACION VIAL (SV_559537)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-97898c992406",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559537.art_4, path := "", idx := none },
  words := "Art. 4 appears 3 times in LEY DEL FONDO DE CONSERVACION VIAL",
  evidence := .duplicateBucketArt "4" EsLawNational.SV_559537.bindex,
  note := "Duplicate article Art. 4 in LEY DEL FONDO DE CONSERVACION VIAL (SV_559537)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-fdb37d6679f6",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_641514.art_11, path := "", idx := none },
  words := "Art. 11 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLawNational.SV_641514.art_11 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in LEY ESPECIAL PARA LA CONSTITUCION DEL FONDO PARA LA ATENCION A VICTIMA Art. 11"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-9ed2384c34b9",
  kind := .articleGap,
  site := { art := EsLawNational.SV_654773.art_28, path := "", idx := none },
  words := "Art. 28 is followed by Art. 30; Art. 29 is missing",
  evidence := .bucketArtGap EsLawNational.SV_654773.bindex "28" "29" "30",
  note := "Skipped Art. 29 between Art. 28 and Art. 30 in LEY ESPECIAL DE TRANSPORTE DE CARGA POR CARRETERA (SV_654773)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.TransitoYSeguridadVial
