import EsLaw.Kernel.Fault
import EsLawNational.Laws.Economia_1
import EsLawNational.Laws.Economia_2
import EsLawNational.Laws.Municipal

open EsLaw

namespace EsLawNational.Faults.Economia_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-a3b78a64b828",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_683875.art_13, path := "", idx := none },
  words := "y obligaciones establecidas en los artículos 4 numeral 1 y 31 numerales 3 y 6 del Código Municipal. (1) La Mesa",
  evidence := .notInBucket "4" EsLawNational.SV_558818.bindex,
  note := "LEY DE FOMENTO, PROTECCION Y DESARROLLO PARA LA MI Art. 13 cites CODIGO MUNICIPAL Art. 4 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-29d35c112716",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_695454.art_125, path := "", idx := none },
  words := "en los términos establecidos en el artículo 113-A de la Ley del Mercado de Valores, ya sea que se encuentren o no",
  evidence := .inactive EsLawNational.SV_559560.art_113_A "",
  note := "LEY DE FONDOS DE INVERSION Art. 125 cites derogated LEY DEL MERCADO DE VALORES Art. 113-A"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-9b61bcedac23",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_695454.art_125, path := "", idx := none },
  words := ", no obstante lo establecido en el artículo 113-B, de la Ley del Mercado de Valores, si los límites previstos en l",
  evidence := .inactive EsLawNational.SV_559560.art_113_B "",
  note := "LEY DE FONDOS DE INVERSION Art. 125 cites derogated LEY DEL MERCADO DE VALORES Art. 113-B"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-305f413d0eb0",
  kind := .articleGap,
  site := { art := EsLawNational.SV_736766.art_64, path := "", idx := none },
  words := "Art. 64 is followed by Art. 66; Art. 65 is missing",
  evidence := .bucketArtGap EsLawNational.SV_736766.bindex "64" "65" "66",
  note := "Skipped Art. 65 between Art. 64 and Art. 66 in LEY DE FIRMA ELECTRONICA (SV_736766)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-10b6a705d5c9",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_736766.art_64, path := "", idx := none },
  words := "Clasificación de las Infracciones Art. 65 Las infracciones de los prestadores, tanto de servicios de certi",
  evidence := .notInBucket "65" EsLawNational.SV_736766.bindex,
  note := "LEY DE FIRMA ELECTRONICA Art. 64 cites LEY DE FIRMA ELECTRONICA Art. 65 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-255a60518383",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_947699.art_14, path := "", idx := none },
  words := "as por el Estado mencionadas en el artículo 8 de la presente ley.",
  evidence := .inactive EsLawNational.SV_947699.art_8 "",
  note := "LEY BITCOIN Art. 14 cites derogated LEY BITCOIN Art. 8"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Economia_2
