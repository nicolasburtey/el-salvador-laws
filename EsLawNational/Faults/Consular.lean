import EsLaw.Kernel.Fault
import EsLawNational.Laws.Consular

open EsLaw

namespace EsLawNational.Faults.Consular

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-8ac2145c3920",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559672.art_212, path := "", idx := none },
  words := "Art. 212 appears 2 times in LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA DE EL SALVADOR",
  evidence := .duplicateBucketArt "212" EsLawNational.SV_559672.bindex,
  note := "Duplicate article Art. 212 in LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA DE EL SALVADOR (SV_559672)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-b05c595e4a51",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559672.art_218, path := "", idx := none },
  words := "Art. 218 appears 2 times in LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA DE EL SALVADOR",
  evidence := .duplicateBucketArt "218" EsLawNational.SV_559672.bindex,
  note := "Duplicate article Art. 218 in LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA DE EL SALVADOR (SV_559672)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-c9ec5fb238bf",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559672.art_219, path := "", idx := none },
  words := ". 163 y 174 y el tercero a los del Art. 306. (2) En cuanto al cobro de los derechos por visación de las CART",
  evidence := .inactive EsLawNational.SV_559672.art_306 "",
  note := "LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 219 cites derogated LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 306"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-93a6b1dc575c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559672.art_244, path := "", idx := none },
  words := "e los derechos a que se refiere el Art. 245 de la presente Ley, si no estuvieren legalmente exentos de dicho",
  evidence := .inactive EsLawNational.SV_559672.art_245 "",
  note := "LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 244 cites derogated LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 245"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-2c36b30be953",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559672.art_246, path := "", idx := none },
  words := "uesto por el inciso segundo de los Arts. 237 y 245 de la presente Ley.",
  evidence := .inactive EsLawNational.SV_559672.art_245 "",
  note := "LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 246 cites derogated LEY ORGANICA DEL SERVICIO CONSULAR DE LA REPUBLICA Art. 245"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-2a1d09abcf13",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559688.art_1, path := "", idx := none },
  words := "io Exterior. De conformidad con el Art. 46 de los Estatutos del Banco, éste prestará dicho servicio sin rem",
  evidence := .notInBucket "46" EsLawNational.SV_559688.bindex,
  note := "LEY PARA LA RECAUDACION Y MANEJO DE LAS RENTAS DEL Art. 1 cites LEY PARA LA RECAUDACION Y MANEJO DE LAS RENTAS DEL Art. 46 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Consular
