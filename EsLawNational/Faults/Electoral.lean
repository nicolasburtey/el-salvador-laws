import EsLaw.Kernel.Fault
import EsLawNational.Laws.Constitucional
import EsLawNational.Laws.Electoral

open EsLaw

namespace EsLawNational.Faults.Electoral

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-1c7ee15b9d23",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_570423.art_10, path := "", idx := none },
  words := "a en virtud de lo estipulado en el artículo 210 de la Constitución de la República. Retiro de candidaturas",
  evidence := .inactive EsLawNational.CN.art_210 "",
  note := "DISPOSICIONES PARA LA POSTULACION DE CANDIDATURAS  Art. 10 cites derogated CONSTITUCION DE LA REPUBLICA DE EL SALVADOR Art. 210"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-0dbd6ba4b2e7",
  kind := .articleGap,
  site := { art := EsLawNational.SV_646641.art_16, path := "", idx := none },
  words := "Art. 16 is followed by Art. 18; Art. 17 is missing",
  evidence := .bucketArtGap EsLawNational.SV_646641.bindex "16" "17" "18",
  note := "Skipped Art. 17 between Art. 16 and Art. 18 in LEY DE PARTIDOS POLITICOS (SV_646641)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-8178f070c4d1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_659862.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in CODIGO ELECTORAL",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_659862.bindex,
  note := "Duplicate article Art. 1 in CODIGO ELECTORAL (SV_659862)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-041803fbfea5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_659862.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in CODIGO ELECTORAL",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_659862.bindex,
  note := "Duplicate article Art. 2 in CODIGO ELECTORAL (SV_659862)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-85b9154ebce5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_659862.art_3, path := "", idx := none },
  words := "Art. 3 appears 2 times in CODIGO ELECTORAL",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_659862.bindex,
  note := "Duplicate article Art. 3 in CODIGO ELECTORAL (SV_659862)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-05f15866e79a",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_659862.art_160, path := "", idx := none },
  words := "Art. 160 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLawNational.SV_659862.art_160 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in CODIGO ELECTORAL Art. 160"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-ce72babe1382",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_659862.art_238, path := "", idx := none },
  words := "rra en la violación señalada en el artículo 103 de este Código si fuese funcionario o funcionaria o empleado o e",
  evidence := .inactive EsLawNational.SV_659862.art_103 "",
  note := "CODIGO ELECTORAL Art. 238 cites derogated CODIGO ELECTORAL Art. 103"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Electoral
