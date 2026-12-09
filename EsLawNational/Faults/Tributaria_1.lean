import EsLaw.Kernel.Fault
import EsLawNational.Laws.Tributaria_1

open EsLaw

namespace EsLawNational.Faults.Tributaria_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-925c0e58525b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559184.art_3, path := "", idx := none },
  words := "os funcionarios considerados en el Artículo 106 de las Disposiciones Generales de Presupuestos Vigentes.",
  evidence := .notInBucket "106" EsLawNational.SV_559184.bindex,
  note := "DISPOSICIONES SOBRE EL REGIMEN GENERAL DE EXENCION Art. 3 cites DISPOSICIONES SOBRE EL REGIMEN GENERAL DE EXENCION Art. 106 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-9b538695fe6c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_18, path := "", idx := none },
  words := "de los documentos señalados en los artículos 97 y 100 de esta ley; b) Cuando se dé término a la prestación; c) Cua",
  evidence := .inactive EsLawNational.SV_559349.art_97 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 18 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 97"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-7dc968ba2227",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_18, path := "", idx := none },
  words := "de los documentos señalados en los artículos 97 y 100 de esta ley; b) Cuando se dé término a la prestación; c) Cua",
  evidence := .inactive EsLawNational.SV_559349.art_100 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 18 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 100"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-e7cb110762f1",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_45, path := "", idx := none },
  words := "y servicios no contemplados en los artículos 44 y 46 ni los exceptuados en el Art. 174 de esta Ley. (6) Para poder g",
  evidence := .inactive EsLawNational.SV_559349.art_44 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 45 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 44"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-0a1d99f57bc2",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_49, path := "", idx := none },
  words := "en los documentos señalados en el Art. 97 de esta ley. ESTIMACION DE LA BASE IMPONIBLE",
  evidence := .inactive EsLawNational.SV_559349.art_97 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 49 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 97"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-58fa30fb2b28",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_57, path := "", idx := none },
  words := "Crédito Fiscal a que se refiere el Art. 97 de esta ley, en forma separada del precio o remuneración de la o",
  evidence := .inactive EsLawNational.SV_559349.art_97 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 57 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 97"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-23927020e203",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_62, path := "", idx := none },
  words := "las notas emitidas de que trata el artículo 100 de esta ley. AJUSTES DEL CREDITO FISCAL",
  evidence := .inactive EsLawNational.SV_559349.art_100 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 62 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 100"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-ee8adbf789a9",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559349.art_171, path := "", idx := none },
  words := "e se refiere el inciso segundo del Art. 73 de esta ley, deberá emitirse a más tardar dentro de los sesenta",
  evidence := .inactive EsLawNational.SV_559349.art_73 "",
  note := "LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 171 cites derogated LEY DE IMPUESTO A LA TRANSFERENCIA DE BIENES MUEBL Art. 73"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-879925f61c6a",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559356.art_105_A, path := "", idx := none },
  words := "la infracción para los efectos del artículo 107. Caso contrario, la multa será exigible desde el momento de su n",
  evidence := .inactive EsLawNational.SV_559356.art_107 "",
  note := "LEY DE IMPUESTO SOBRE LA RENTA Art. 105-A cites derogated LEY DE IMPUESTO SOBRE LA RENTA Art. 107"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Tributaria_1
