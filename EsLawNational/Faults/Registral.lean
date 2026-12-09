import EsLaw.Kernel.Fault
import EsLawNational.Laws.Mercantil_1
import EsLawNational.Laws.Registral

open EsLaw

namespace EsLawNational.Faults.Registral

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-76aec6c0ea34",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559425.art_12, path := "", idx := none },
  words := "Art. 12 is followed by Art. 14; Art. 13 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559425.bindex "12" "13" "14",
  note := "Skipped Art. 13 between Art. 12 and Art. 14 in LEY DE LA DIRECCION GENERAL DE REGISTROS (SV_559425)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-be4b6cba9a80",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559486.art_92, path := "", idx := none },
  words := "Art. 92 appears 2 times in LEY DE REGISTRO DE COMERCIO",
  evidence := .duplicateBucketArt "92" EsLawNational.SV_559486.bindex,
  note := "Duplicate article Art. 92 in LEY DE REGISTRO DE COMERCIO (SV_559486)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-d5fd568efc7c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559486.art_2, path := "", idx := none },
  words := "y demás datos a que se refiere el Art. 485 del mismo Código. c) Dar eficacia jurídica a los títulos inscr",
  evidence := .notInBucket "485" EsLawNational.SV_559486.bindex,
  note := "LEY DE REGISTRO DE COMERCIO Art. 2 cites LEY DE REGISTRO DE COMERCIO Art. 485 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-c98728536053",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559486.art_105, path := "", idx := none },
  words := "las formalidades que establece el Art. 413 del Código de Comercio, pudiendo el Registrador de conformidad c",
  evidence := .inactive EsLawNational.SV_558806.art_413 "",
  note := "LEY DE REGISTRO DE COMERCIO Art. 105 cites derogated CODIGO DE COMERCIO Art. 413"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-e265b29680b4",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559486.art_105, path := "", idx := none },
  words := "s concedan, a lo preceptuado en el Artículo 99. Las patentes de comercio e industria extendidas por la Direcció",
  evidence := .inactive EsLawNational.SV_559486.art_99 "",
  note := "LEY DE REGISTRO DE COMERCIO Art. 105 cites derogated LEY DE REGISTRO DE COMERCIO Art. 99"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-824089d4402e",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559671.art_3, path := "", idx := none },
  words := "Art. 3 has literal d) and f) but skips literal e)",
  evidence := .subGap EsLawNational.SV_559671.art_3 "lit:d" "lit:e" "lit:f",
  note := "Skipped literal e) between d) and f) in LEY ORGANICA DEL REGISTRO NACIONAL DE LAS PERSONAS NATURALES Art. 3"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-73b4978adfab",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559671.art_7, path := "", idx := none },
  words := "Art. 7 has literal k) and m) but skips literal l)",
  evidence := .subGap EsLawNational.SV_559671.art_7 "lit:k" "lit:l" "lit:m",
  note := "Skipped literal l) between k) and m) in LEY ORGANICA DEL REGISTRO NACIONAL DE LAS PERSONAS NATURALES Art. 7"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-0e9049c512f0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559704.art_53, path := "", idx := none },
  words := "Art. 53 appears 2 times in LEY RELATIVA A LAS TARIFAS Y OTRAS DISPOSICIONES ADMINISTRATIVAS DEL REGISTRO DE",
  evidence := .duplicateBucketArt "53" EsLawNational.SV_559704.bindex,
  note := "Duplicate article Art. 53 in LEY RELATIVA A LAS TARIFAS Y OTRAS DISPOSICIONES ADMINISTRATIVAS DEL REGISTRO DE (SV_559704)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Registral
