import EsLaw.Kernel.Fault
import EsLawNational.Laws.Familia

open EsLaw

namespace EsLawNational.Faults.Familia

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-e1b82527827e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558810.art_27, path := "", idx := none },
  words := ". Acto continuo dará lectura a los artículos 11, 12, 14, 15, 16, 17, 18, 36 y 39. Cumplidas las formalidades anteriores y llamando a cada uno de",
  evidence := .inactive EsLawNational.SV_558810.art_18 "",
  note := "CODIGO DE FAMILIA Art. 27 cites derogated CODIGO DE FAMILIA Art. 18"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-7bd4c699fa4b",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558810.art_239, path := "", idx := none },
  words := "en el caso del inciso segundo del artículo 170; 3ª) Por el matrimonio del hijo; y, 4ª) Por haber cumplido el hi",
  evidence := .inactive EsLawNational.SV_558810.art_170 "",
  note := "CODIGO DE FAMILIA Art. 239 cites derogated CODIGO DE FAMILIA Art. 170"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-be606862647c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559709.art_16, path := "", idx := none },
  words := "te inciso: Bien de Familia . Y el Art. 1488 del mismo Código, con este inciso: \"11.- El \"Bien de Familia .",
  evidence := .notInBucket "1488" EsLawNational.SV_559709.bindex,
  note := "LEY SOBRE EL BIEN DE FAMILIA Art. 16 cites LEY SOBRE EL BIEN DE FAMILIA Art. 1488 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-574a20be9f1b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_774909.art_51, path := "", idx := none },
  words := "a, para que le den cumplimiento al artículo 142 de la LEPINA, en cuanto al procedimiento de elección de los miem",
  evidence := .notInBucket "142" EsLawNational.SV_774909.bindex,
  note := "LEY ESPECIAL DE ADOPCIONES Art. 51 cites LEY ESPECIAL DE ADOPCIONES Art. 142 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Familia
