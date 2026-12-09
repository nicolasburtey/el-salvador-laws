import EsLaw.Kernel.Fault
import EsLawNational.Laws.Penal_1
import EsLawNational.Laws.Tributaria_2

open EsLaw

namespace EsLawNational.Faults.Tributaria_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-2d43ec4c83e9",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559365.art_31, path := "", idx := none },
  words := "rias futuras, de conformidad a los Arts. 120; 121 y 122 de la Ley General Tributaria Municipal. TÍTULO V CLA",
  evidence := .notInBucket "120" EsLawNational.SV_559365.bindex,
  note := "LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 31 cites LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 120 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-f5ef6347cc3c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559366.art_31, path := "", idx := none },
  words := "rias futuras, de conformidad a los Arts. 120; 121 y 122 de la Ley General Tributaria Municipal. TÍTULO V CLA",
  evidence := .notInBucket "120" EsLawNational.SV_559366.bindex,
  note := "LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 31 cites LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 120 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-41b3b8218c1a",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559367.art_34, path := "", idx := none },
  words := "Art. 34 is followed by Art. 36; Art. 35 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559367.bindex "34" "35" "36",
  note := "Skipped Art. 35 between Art. 34 and Art. 36 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE CHILANGA, DEL DEPARTA (SV_559367)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-e3ce6ad9e048",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559376.art_22, path := "", idx := none },
  words := "Art. 22 is followed by Art. 24; Art. 23 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559376.bindex "22" "23" "24",
  note := "Skipped Art. 23 between Art. 22 and Art. 24 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE NAHULINGO, DEL DEPART (SV_559376)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-fe3af91090ba",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559378.art_10, path := "", idx := none },
  words := "Art. 10 is followed by Art. 12; Art. 11 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559378.bindex "10" "11" "12",
  note := "Skipped Art. 11 between Art. 10 and Art. 12 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE NUEVA ESPARTA, DEL DE (SV_559378)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-5c617d73feb0",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559378.art_24, path := "", idx := none },
  words := "Art. 24 is followed by Art. 26; Art. 25 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559378.bindex "24" "25" "26",
  note := "Skipped Art. 25 between Art. 24 and Art. 26 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE NUEVA ESPARTA, DEL DE (SV_559378)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-8d5dac356630",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559378.art_10, path := "", idx := none },
  words := "puestos variable e impuestos fijos Art. 11 Para el pago de los respectivos impuestos, habrá impuesto variab",
  evidence := .notInBucket "11" EsLawNational.SV_559378.bindex,
  note := "LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 10 cites LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 11 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-055fe02ddaad",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559378.art_24, path := "", idx := none },
  words := "tras actividades relacionadas Art. Art. 25. Con respecto a las formas en que se llevará a cabo el pago, las",
  evidence := .notInBucket "25" EsLawNational.SV_559378.bindex,
  note := "LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 24 cites LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNI Art. 25 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-f4da2ee4b81c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559385.art_29, path := "", idx := none },
  words := "r en las sanciones previstas en el Artículo 435 del Código Penal. SOLVENCIA MUNICIPAL",
  evidence := .notInBucket "435" EsLawNational.SV_558819.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DE CHIRILAGUA, DEPART Art. 29 cites CODIGO PENAL Art. 435 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-3c6dbb322e6b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559387.art_23, path := "", idx := none },
  words := "Art. 23 appears 2 times in LEY DE IMPUESTOS MUNICIPALES DE CONCHAGUA, DEPARTAMENTO DE LA UNION",
  evidence := .duplicateBucketArt "23" EsLawNational.SV_559387.bindex,
  note := "Duplicate article Art. 23 in LEY DE IMPUESTOS MUNICIPALES DE CONCHAGUA, DEPARTAMENTO DE LA UNION (SV_559387)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Tributaria_2
