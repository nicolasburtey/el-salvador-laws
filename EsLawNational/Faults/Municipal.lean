import EsLaw.Kernel.Fault
import EsLawNational.Laws.Municipal

open EsLaw

namespace EsLawNational.Faults.Municipal

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-c5469d33b855",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_558818.art_1, path := "", idx := none },
  words := "Art. 1 appears 3 times in CODIGO MUNICIPAL",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_558818.bindex,
  note := "Duplicate article Art. 1 in CODIGO MUNICIPAL (SV_558818)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-0e7747694063",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558818.art_1, path := "", idx := none },
  words := "Interprétase auténticamente el Art. 4 numeral 4 del Código Municipal, así: .",
  evidence := .notInBucket "4" EsLawNational.SV_558818.bindex,
  note := "CODIGO MUNICIPAL Art. 1 cites CODIGO MUNICIPAL Art. 4 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-b7e7a4413d27",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558818.art_5, path := "", idx := none },
  words := "s competencias establecidas en los artículo 4 y 4-a, no afectan las competencias de carácter nacional conferidas a l",
  evidence := .notInBucket "4" EsLawNational.SV_558818.bindex,
  note := "CODIGO MUNICIPAL Art. 5 cites CODIGO MUNICIPAL Art. 4 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-b7b61bde8e3f",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558818.art_30, path := "", idx := none },
  words := "las sociedades a que se refiere el artículo 18 de este Código; 13. Emitir los acuerdos de creación de fundacion",
  evidence := .inactive EsLawNational.SV_558818.art_18 "",
  note := "CODIGO MUNICIPAL Art. 30 cites derogated CODIGO MUNICIPAL Art. 18"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-24463598831b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558818.art_145, path := "", idx := none },
  words := "ropiado la acción que establece el Art. 900 C.",
  evidence := .notInBucket "900" EsLawNational.SV_558818.bindex,
  note := "CODIGO MUNICIPAL Art. 145 cites CODIGO MUNICIPAL Art. 900 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-895a9adf1b34",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558818.art_152, path := "", idx := none },
  words := "á en su caso de lo dispuesto en el Art. 696 C.",
  evidence := .notInBucket "696" EsLawNational.SV_558818.bindex,
  note := "CODIGO MUNICIPAL Art. 152 cites CODIGO MUNICIPAL Art. 696 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-9a2e28c3bcba",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_626289.art_43, path := "", idx := none },
  words := "a los pregones, lo dispuesto en el Art. 612 del mismo Código. ========== Palacio Nacional: San Salvador,",
  evidence := .notInBucket "612" EsLawNational.SV_626289.bindex,
  note := "LEY UNICA DEL REGIMEN POLITICO Art. 43 cites LEY UNICA DEL REGIMEN POLITICO Art. 612 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Municipal
