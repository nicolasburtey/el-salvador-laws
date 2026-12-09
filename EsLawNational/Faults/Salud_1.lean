import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_3
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Salud_1

open EsLaw

namespace EsLawNational.Faults.Salud_1

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-c3e35a77235b",
  kind := .articleGap,
  site := { art := EsLawNational.SV_558815.art_167, path := "", idx := none },
  words := "Art. 167 is followed by Art. 169; Art. 168 is missing",
  evidence := .bucketArtGap EsLawNational.SV_558815.bindex "167" "168" "169",
  note := "Skipped Art. 168 between Art. 167 and Art. 169 in CODIGO DE SALUD (SV_558815)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-cad404e802fe",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_558815.art_14, path := "", idx := none },
  words := "Art. 14 has literal v) and x) but skips literal w)",
  evidence := .subGap EsLawNational.SV_558815.art_14 "lit:v" "lit:w" "lit:x",
  note := "Skipped literal w) between v) and x) in CODIGO DE SALUD Art. 14"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-d08ccb357a92",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558815.art_15, path := "", idx := none },
  words := "e lo establecido en literal x) del Art. 14, así como el despacho de productos controlados, en casos específ",
  evidence := .inactive EsLawNational.SV_558815.art_14 "lit:x",
  note := "CODIGO DE SALUD Art. 15 cites derogated lit:x of CODIGO DE SALUD Art. 14"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-4e2d559d3139",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558815.art_39, path := "", idx := none },
  words := ") Art. 39 B.- DEROGADO. (4) (13) Art. 39 C.- DEROGADO. (4) (13) TITULO II Del Ministerio de Salud Públic",
  evidence := .notInBucket "39" EsLawNational.SV_558804.bindex,
  note := "CODIGO DE SALUD Art. 39 cites CODIGO CIVIL Art. 39 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-20de0901663a",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559518.art_3, path := "", idx := none },
  words := "tará sujeto a lo establecido en el Art. 5 literal c) de la Ley de Protección al Consumidor. Se podrá expen",
  evidence := .missingSub EsLawNational.SV_559476.art_5 "lit:c",
  note := "LEY DE YODACION DE SAL Art. 3 cites missing lit:c of LEY DE PROTECCION AL CONSUMIDOR Art. 5"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-e418aaf56556",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559529.art_10, path := "", idx := none },
  words := "a que se refiere el literal g) del Art. 11. g) Intervenir, a petición de parte, en aquellos casos en que,",
  evidence := .inactive EsLawNational.SV_559529.art_11 "lit:g",
  note := "LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 10 cites derogated lit:g of LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 11"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-444285a63c88",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559529.art_39, path := "", idx := none },
  words := "s mencionados en el literal e) del Art. 10, deberá tener como responsable a un profesional especializado en",
  evidence := .inactive EsLawNational.SV_559529.art_10 "lit:e",
  note := "LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 39 cites derogated lit:e of LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 10"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-7c02fe5f077f",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559529.art_40, path := "", idx := none },
  words := "a que se refiere el literal e) del Art. 10 son de utilidad pública y en consecuencia, el cierre de los mism",
  evidence := .inactive EsLawNational.SV_559529.art_10 "lit:e",
  note := "LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 40 cites derogated lit:e of LEY DEL CONSEJO SUPERIOR DE SALUD PUBLICA Y DE LAS Art. 10"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Salud_1
