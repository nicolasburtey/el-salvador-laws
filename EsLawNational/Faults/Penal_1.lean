import EsLaw.Kernel.Fault
import EsLawNational.Laws.Penal_1
import EsLawNational.Laws.Registral

open EsLaw

namespace EsLawNational.Faults.Penal_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-ca18ec419f7a",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558819.art_227_A, path := "", idx := none },
  words := "tuadas conforme se establece en el artículo 85-D de la Ley de Propiedad Intelectual. (30) VIOLACIÓN A LA INFORMA",
  evidence := .notInBucket "85-D" EsLawNational.SV_1064283.bindex,
  note := "CODIGO PENAL Art. 227-A cites LEY DE PROPIEDAD INTELECTUAL Art. 85-D (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-bba245745a77",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558819.art_227_B, path := "", idx := none },
  words := "tuadas conforme se establece en el artículo 85-E de la Ley de Propiedad Intelectual. (30) VIOLACION AL DERECHO S",
  evidence := .notInBucket "85-E" EsLawNational.SV_1064283.bindex,
  note := "CODIGO PENAL Art. 227-B cites LEY DE PROPIEDAD INTELECTUAL Art. 85-E (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-c8fd0c808829",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559210.art_19, path := "", idx := none },
  words := "(3) Procedimiento Abreviado (3) “Art. 19-A.- Desde el inicio del procedimiento hasta la fase de incidentes",
  evidence := .notInBucket "19-A" EsLawNational.SV_559210.bindex,
  note := "LEY CONTRA EL CRIMEN ORGANIZADO Art. 19 cites LEY CONTRA EL CRIMEN ORGANIZADO Art. 19-A (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-fd70e4191b7e",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559590.art_18, path := "", idx := none },
  words := "Art. 18 has literal d) and f) but skips literal e)",
  evidence := .subGap EsLawNational.SV_559590.art_18 "lit:d" "lit:e" "lit:f",
  note := "Skipped literal e) between d) and f) in LEY ESPECIAL CONTRA ACTOS DE TERRORISMO Art. 18"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-44cb5f55c188",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559693.art_46, path := "", idx := none },
  words := "Art. 46 appears 2 times in LEY PENITENCIARIA",
  evidence := .duplicateBucketArt "46" EsLawNational.SV_559693.bindex,
  note := "Duplicate article Art. 46 in LEY PENITENCIARIA (SV_559693)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-ee6de33e44ed",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559699.art_64, path := "", idx := none },
  words := "Art. 64 is followed by Art. 66; Art. 65 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559699.bindex "64" "65" "66",
  note := "Skipped Art. 65 between Art. 64 and Art. 66 in LEY REGULADORA DE LAS ACTIVIDADES RELATIVAS A LAS DROGAS (SV_559699)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-7d11af9e3ef0",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559711.art_8, path := "", idx := none },
  words := "ad, aplicándose lo dispuesto en el Artículo 151 Pr. El embargo a que se refiere esta disposición podrá dejarse s",
  evidence := .notInBucket "151" EsLawNational.SV_559711.bindex,
  note := "LEY SOBRE EL ENRIQUECIMIENTO ILICITO DE FUNCIONARI Art. 8 cites LEY SOBRE EL ENRIQUECIMIENTO ILICITO DE FUNCIONARI Art. 151 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Penal_1
