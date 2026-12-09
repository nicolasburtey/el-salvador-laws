import EsLaw.Kernel.Fault
import EsLawNational.Laws.Tributaria_5

open EsLaw

namespace EsLawNational.Faults.Tributaria_5

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-bc4d671ad62a",
  kind := .articleGap,
  site := { art := EsLawNational.SV_876343.art_10, path := "", idx := none },
  words := "Art. 10 is followed by Art. 12; Art. 11 is missing",
  evidence := .bucketArtGap EsLawNational.SV_876343.bindex "10" "11" "12",
  note := "Skipped Art. 11 between Art. 10 and Art. 12 in LEY DE IMPUESTOS MUNICIPALES DEL MUNICIPIO DE ILOPANGO, DEPARTAMENTO DE SAN SALV (SV_876343)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-3b44d72d497f",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_876343.art_10, path := "", idx := none },
  words := "ia Autónoma (CEPA). Contribuyente Art. 11 Se entiende por contribuyente el sujeto pasivo respecto al cual",
  evidence := .notInBucket "11" EsLawNational.SV_876343.bindex,
  note := "LEY DE IMPUESTOS MUNICIPALES DEL MUNICIPIO DE ILOP Art. 10 cites LEY DE IMPUESTOS MUNICIPALES DEL MUNICIPIO DE ILOP Art. 11 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-3b8da1b140c7",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_921493.art_13, path := "", idx := none },
  words := "Art. 13 appears 2 times in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE PUERTO EL TRIUNFO, DE",
  evidence := .duplicateBucketArt "13" EsLawNational.SV_921493.bindex,
  note := "Duplicate article Art. 13 in LEY DE IMPUESTOS A LA ACTIVIDAD ECONOMICA DEL MUNICIPIO DE PUERTO EL TRIUNFO, DE (SV_921493)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-cadc99b50c3d",
  kind := .articleGap,
  site := { art := EsLawNational.SV_964944.art_48, path := "", idx := none },
  words := "Art. 48 is followed by Art. 50; Art. 49 is missing",
  evidence := .bucketArtGap EsLawNational.SV_964944.bindex "48" "49" "50",
  note := "Skipped Art. 49 between Art. 48 and Art. 50 in LEY SIMPLIFICADA DE ADQUISICIONES PARA OBRAS MUNICIPALES (SV_964944)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Tributaria_5
