import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_5

open EsLaw

namespace EsLawNational.Faults.Administrativa_5

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-4f1dd1bedda0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559700.art_20, path := "", idx := none },
  words := "Art. 20 appears 2 times in LEY REGULADORA DEL DEPOSITO, TRANSPORTE Y DISTRIBUCION DE PRODUCTOS DE PETROLEO",
  evidence := .duplicateBucketArt "20" EsLawNational.SV_559700.bindex,
  note := "Duplicate article Art. 20 in LEY REGULADORA DEL DEPOSITO, TRANSPORTE Y DISTRIBUCION DE PRODUCTOS DE PETROLEO (SV_559700)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-fbd620339150",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559701.art_13, path := "", idx := none },
  words := "Art. 13 is followed by Art. 15; Art. 14 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559701.bindex "13" "14" "15",
  note := "Skipped Art. 14 between Art. 13 and Art. 15 in LEY REGULADORA DEL EJERCICIO DE LA CONTADURIA (SV_559701)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-d14ebf8cedd0",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559701.art_30, path := "", idx := none },
  words := "Art. 30 has literal d) and f) but skips literal e)",
  evidence := .subGap EsLawNational.SV_559701.art_30 "lit:d" "lit:e" "lit:f",
  note := "Skipped literal e) between d) and f) in LEY REGULADORA DEL EJERCICIO DE LA CONTADURIA Art. 30"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-282c040e434b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559705.art_16, path := "", idx := none },
  words := "Art. 16 appears 2 times in LEY SOBRE CONTRATOS DEL INSTITUTO DE VIVIENDA URBANA",
  evidence := .duplicateBucketArt "16" EsLawNational.SV_559705.bindex,
  note := "Duplicate article Art. 16 in LEY SOBRE CONTRATOS DEL INSTITUTO DE VIVIENDA URBANA (SV_559705)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-41e47dd57a1e",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_622190.art_1, path := "", idx := none },
  words := "as sanciones a que se refieren los artículos 117, falta No. 78, del cuadro de multas de tránsito por infracciones",
  evidence := .notInBucket "117" EsLawNational.SV_622190.bindex,
  note := "DECRETO POR MEDIO DEL CUAL LOS PROPIETARIOS O POSE Art. 1 cites DECRETO POR MEDIO DEL CUAL LOS PROPIETARIOS O POSE Art. 117 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_5
