import EsLaw.Kernel.Fault
import EsLawNational.Laws.Mercantil_1

open EsLaw

namespace EsLawNational.Faults.Mercantil_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-073372d96cc9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_558806.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in CODIGO DE COMERCIO",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_558806.bindex,
  note := "Duplicate article Art. 1 in CODIGO DE COMERCIO (SV_558806)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-295d4d4207dd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_558806.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in CODIGO DE COMERCIO",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_558806.bindex,
  note := "Duplicate article Art. 2 in CODIGO DE COMERCIO (SV_558806)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-f76b46b43d03",
  kind := .articleGap,
  site := { art := EsLawNational.SV_558806.art_1354, path := "", idx := none },
  words := "Art. 1354 is followed by Art. 1356; Art. 1355 is missing",
  evidence := .bucketArtGap EsLawNational.SV_558806.bindex "1354" "1355" "1356",
  note := "Skipped Art. 1355 between Art. 1354 and Art. 1356 in CODIGO DE COMERCIO (SV_558806)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-9e77bc338f77",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558806.art_125, path := "", idx := none },
  words := "limitada las disposiciones de los artículos 70, 76, 77, 82, 83, 84, 135, 182, 183, 196, 282, 283, 284, 285 inciso 1º, 286, inciso 2º. y 3º., 287, 288, 289, 290,",
  evidence := .inactive EsLawNational.SV_558806.art_70 "",
  note := "CODIGO DE COMERCIO Art. 125 cites derogated CODIGO DE COMERCIO Art. 70"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-df192daac17b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558806.art_409, path := "", idx := none },
  words := "ito, si reúnen las condiciones del Art. 1582 C.",
  evidence := .notInBucket "1582" EsLawNational.SV_558806.bindex,
  note := "CODIGO DE COMERCIO Art. 409 cites CODIGO DE COMERCIO Art. 1582 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Mercantil_1
