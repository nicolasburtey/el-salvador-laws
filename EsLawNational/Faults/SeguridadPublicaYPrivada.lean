import EsLaw.Kernel.Fault
import EsLawNational.Laws.SeguridadPublicaYPrivada

open EsLaw

namespace EsLawNational.Faults.SeguridadPublicaYPrivada

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-371e93b9b149",
  kind := .articleGap,
  site := { art := EsLawNational.SV_558811.art_62, path := "", idx := none },
  words := "Art. 62 is followed by Art. 64; Art. 63 is missing",
  evidence := .bucketArtGap EsLawNational.SV_558811.bindex "62" "63" "64",
  note := "Skipped Art. 63 between Art. 62 and Art. 64 in CODIGO DE JUSTICIA MILITAR (SV_558811)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-755346e6763c",
  kind := .articleGap,
  site := { art := EsLawNational.SV_558811.art_150, path := "", idx := none },
  words := "Art. 150 is followed by Art. 152; Art. 151 is missing",
  evidence := .bucketArtGap EsLawNational.SV_558811.bindex "150" "151" "152",
  note := "Skipped Art. 151 between Art. 150 and Art. 152 in CODIGO DE JUSTICIA MILITAR (SV_558811)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-fdb81ec11744",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558811.art_150, path := "", idx := none },
  words := "dministrare de una manera infiel. Art. 151 Se hace especialmente reo del delito de defraudación: 1o. El que",
  evidence := .notInBucket "151" EsLawNational.SV_558811.bindex,
  note := "CODIGO DE JUSTICIA MILITAR Art. 150 cites CODIGO DE JUSTICIA MILITAR Art. 151 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-7eb29a189be4",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559258.art_80, path := "", idx := none },
  words := "Art. 80 is followed by Art. 82; Art. 81 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559258.bindex "80" "81" "82",
  note := "Skipped Art. 81 between Art. 80 and Art. 82 in LEY DE CONTROL Y REGULACION DE ARMAS, MUNICIONES, EXPLOSIVOS Y ARTICULOS SIMILAR (SV_559258)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-5d8f1270e9bc",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559424.art_2, path := "", idx := none },
  words := "dad del territorio definidos en el Art. 84 Cn; 2. Desarrollar y mantener un sistema de Defensa Nacional m",
  evidence := .notInBucket "84" EsLawNational.SV_559424.bindex,
  note := "LEY DE LA DEFENSA NACIONAL Art. 2 cites LEY DE LA DEFENSA NACIONAL Art. 84 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-923d7a6200bb",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_559442.art_44, path := "", idx := none },
  words := "Art. 44 has literal e) and g) but skips literal f)",
  evidence := .subGap EsLawNational.SV_559442.art_44 "lit:e" "lit:f" "lit:g",
  note := "Skipped literal f) between e) and g) in LEY DE LOS SERVICIOS PRIVADOS DE SEGURIDAD Art. 44"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-91af2206a20f",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559654.art_77, path := "", idx := none },
  words := "Art. 77 is followed by Art. 79; Art. 78 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559654.bindex "77" "78" "79",
  note := "Skipped Art. 78 between Art. 77 and Art. 79 in LEY ORGANICA DE LA FUERZA ARMADA DE EL SALVADOR (SV_559654)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.SeguridadPublicaYPrivada
