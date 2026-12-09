import EsLaw.Kernel.Fault
import EsLawNational.Laws.Penal_1
import EsLawNational.Laws.Tributaria_3

open EsLaw

namespace EsLawNational.Faults.Tributaria_3

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-fbdf0347ba97",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559390.art_40, path := "", idx := none },
  words := "SANCIONES es el que estatuyen los Artículos 112 incisos 2º y 3º; 113 y 111 de la Ley General Tributaria Municipa",
  evidence := .notInBucket "112" EsLawNational.SV_559390.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DE NUEVA SAN SALVADOR Art. 40 cites LEY DE IMPUESTOS MUNICIPALES DE NUEVA SAN SALVADOR Art. 112 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-0020de5998e5",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559396.art_9, path := "", idx := none },
  words := "Art. 9 is followed by Art. 11; Art. 10 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559396.bindex "9" "10" "11",
  note := "Skipped Art. 10 between Art. 9 and Art. 11 in LEY DE IMPUESTOS MUNICIPALES DE SANTA ROSA DE LIMA, DEPARTAMENTO DE LA UNION (SV_559396)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-e270958c9cf2",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559396.art_14, path := "", idx := none },
  words := "No obstante lo previsto en los artículos 7, 8, 9 y 10 de la presente ley, no estarán afectos al pago de impuestos de c",
  evidence := .notInBucket "10" EsLawNational.SV_559396.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DE SANTA ROSA DE LIMA Art. 14 cites LEY DE IMPUESTOS MUNICIPALES DE SANTA ROSA DE LIMA Art. 10 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-96a4dafa59a9",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559396.art_30, path := "", idx := none },
  words := "r en las sanciones previstas en el Artículo 435 del Código Penal. SOLVENCIA MUNICIPAL",
  evidence := .notInBucket "435" EsLawNational.SV_558819.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DE SANTA ROSA DE LIMA Art. 30 cites CODIGO PENAL Art. 435 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-f7fd5ab0fc8c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559401.art_24, path := "", idx := none },
  words := "o en las sanciones previstas en el Artículo 435 del Código Penal. SOLVENCIA MUNICIPAL",
  evidence := .notInBucket "435" EsLawNational.SV_558819.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DEL MUNICIPIO DE SAN  Art. 24 cites CODIGO PENAL Art. 435 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-3169f1744a24",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559546.art_9, path := "", idx := none },
  words := "instrumento de los que expresa el Art. 6 de esta ley, deberá el Registrador exigir la entrega del duplica",
  evidence := .inactive EsLawNational.SV_559546.art_6 "",
  note := "LEY DEL IMPUESTO SOBRE TRANSFERENCIA DE BIENES RAI Art. 9 cites derogated LEY DEL IMPUESTO SOBRE TRANSFERENCIA DE BIENES RAI Art. 6"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-a3d31bc6a276",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559638.art_7, path := "", idx := none },
  words := "n la Constitución de la República, Artículo 204 numeral primero y de conformidad a esta Ley. INTERPRETACION DE",
  evidence := .notInBucket "204" EsLawNational.SV_559638.bindex,
  note := "LEY GENERAL TRIBUTARIA MUNICIPAL Art. 7 cites LEY GENERAL TRIBUTARIA MUNICIPAL Art. 204 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-9124e49e1d6f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_570325.art_41, path := "", idx := none },
  words := "Art. 41 appears 2 times in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE CIUDAD DELGADO, DEPAR",
  evidence := .duplicateBucketArt "41" EsLawNational.SV_570325.bindex,
  note := "Duplicate article Art. 41 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE CIUDAD DELGADO, DEPAR (SV_570325)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-90a368e8e93a",
  kind := .articleGap,
  site := { art := EsLawNational.SV_570325.art_12, path := "", idx := none },
  words := "Art. 12 is followed by Art. 14; Art. 13 is missing",
  evidence := .bucketArtGap EsLawNational.SV_570325.bindex "12" "13" "14",
  note := "Skipped Art. 13 between Art. 12 and Art. 14 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE CIUDAD DELGADO, DEPAR (SV_570325)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-168476275597",
  kind := .articleGap,
  site := { art := EsLawNational.SV_570325.art_39, path := "", idx := none },
  words := "Art. 39 is followed by Art. 41; Art. 40 is missing",
  evidence := .bucketArtGap EsLawNational.SV_570325.bindex "39" "40" "41",
  note := "Skipped Art. 40 between Art. 39 and Art. 41 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE CIUDAD DELGADO, DEPAR (SV_570325)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Tributaria_3
