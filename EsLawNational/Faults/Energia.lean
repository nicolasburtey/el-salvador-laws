import EsLaw.Kernel.Fault
import EsLawNational.Laws.Energia

open EsLaw

namespace EsLawNational.Faults.Energia

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-76026bbafbb7",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559462.art_11, path := "", idx := none },
  words := "en su caso, de lo dispuesto en el Art. 696 C.",
  evidence := .notInBucket "696" EsLawNational.SV_559462.bindex,
  note := "LEY DE EXPROPIACION DE TERRENOS PARA LAS OBRAS DE  Art. 11 cites LEY DE EXPROPIACION DE TERRENOS PARA LAS OBRAS DE  Art. 696 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-439e3dc024aa",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559631.art_10, path := "", idx := none },
  words := "Art. 10 appears 2 times in LEY GENERAL DE ELECTRICIDAD",
  evidence := .duplicateBucketArt "10" EsLawNational.SV_559631.bindex,
  note := "Duplicate article Art. 10 in LEY GENERAL DE ELECTRICIDAD (SV_559631)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-b331ef4947e6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559631.art_67, path := "", idx := none },
  words := "Art. 67 appears 2 times in LEY GENERAL DE ELECTRICIDAD",
  evidence := .duplicateBucketArt "67" EsLawNational.SV_559631.bindex,
  note := "Duplicate article Art. 67 in LEY GENERAL DE ELECTRICIDAD (SV_559631)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-4a50bbc08bdc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559631.art_104, path := "", idx := none },
  words := "Art. 104 appears 2 times in LEY GENERAL DE ELECTRICIDAD",
  evidence := .duplicateBucketArt "104" EsLawNational.SV_559631.bindex,
  note := "Duplicate article Art. 104 in LEY GENERAL DE ELECTRICIDAD (SV_559631)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-a4d654977c46",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559631.art_105, path := "", idx := none },
  words := "Art. 105 appears 2 times in LEY GENERAL DE ELECTRICIDAD",
  evidence := .duplicateBucketArt "105" EsLawNational.SV_559631.bindex,
  note := "Duplicate article Art. 105 in LEY GENERAL DE ELECTRICIDAD (SV_559631)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-d358885c96dc",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559631.art_66, path := "", idx := none },
  words := "Art. 66 has literal d) and f) but skips literal e)",
  evidence := .subGap EsLawNational.SV_559631.art_66 "lit:d" "lit:e" "lit:f",
  note := "Skipped literal e) between d) and f) in LEY GENERAL DE ELECTRICIDAD Art. 66"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-34458bda3692",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559631.art_122_B, path := "", idx := none },
  words := "ara los efectos del literal c) del artículo 67 bis de la presente Ley, se estará al proceso gradual que corresponda",
  evidence := .notInBucket "67-BIS" EsLawNational.SV_559631.bindex,
  note := "LEY GENERAL DE ELECTRICIDAD Art. 122-B cites LEY GENERAL DE ELECTRICIDAD Art. 67-BIS (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Energia
