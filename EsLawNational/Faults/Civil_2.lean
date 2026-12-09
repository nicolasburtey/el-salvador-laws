import EsLaw.Kernel.Fault
import EsLawNational.Laws.Civil_2

open EsLaw

namespace EsLawNational.Faults.Civil_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-4bc74c7d5908",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_475, path := "", idx := none },
  words := "ría del demente, en conformidad al artículo 462, y se observará el mismo orden de preferencia entre ellos. Podrá",
  evidence := .notInBucket "462" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 475 cites CODIGO CIVIL Art. 462 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-af8a3d97789c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_490, path := "", idx := none },
  words := "O. (19) DE LOS CURADORES ADJUNTOS Art. 491 y Art. 492.- DEROGADOS (19) TITULO XXVI DE LOS CURADORES ESPECI",
  evidence := .notInBucket "491" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 490 cites CODIGO CIVIL Art. 491 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-e4b18b20904e",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_490, path := "", idx := none },
  words := "LOS CURADORES ADJUNTOS Art. 491 y Art. 492.- DEROGADOS (19) TITULO XXVI DE LOS CURADORES ESPECIALES",
  evidence := .notInBucket "492" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 490 cites CODIGO CIVIL Art. 492 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-e1f0f1d427f5",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_703, path := "", idx := none },
  words := "conformidad con lo que dispone el artículo 351 Pr. La inspección podrá hacerla el Juez personalmente o por medi",
  evidence := .notInBucket "351" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 703 cites CODIGO CIVIL Art. 351 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-172d9cf645cc",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558804.art_945, path := "", idx := none },
  words := "o se sujetará a lo dispuesto en el artículo 836, número 1º.",
  evidence := .inactive EsLawNational.SV_558804.art_836 "",
  note := "CODIGO CIVIL Art. 945 cites derogated CODIGO CIVIL Art. 836"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-758dbaf4c7a2",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558804.art_1031, path := "", idx := none },
  words := "laciones Exteriores en el caso del artículo 1023.",
  evidence := .inactive EsLawNational.SV_558804.art_1023 "",
  note := "CODIGO CIVIL Art. 1031 cites derogated CODIGO CIVIL Art. 1023"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-3b6924692703",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_558804.art_1035, path := "", idx := none },
  words := "para los efectos expresados en el artículo 1023. Si el buque llegare antes a El Salvador, se entregará dicho eje",
  evidence := .inactive EsLawNational.SV_558804.art_1023 "",
  note := "CODIGO CIVIL Art. 1035 cites derogated CODIGO CIVIL Art. 1023"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-c902a8b930dd",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1166, path := "", idx := none },
  words := "iente, conforme lo dispuesto en el artículo 394. Esta garantía se calculará tomando en consideración la parte o",
  evidence := .notInBucket "394" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1166 cites CODIGO CIVIL Art. 394 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-3e7eb5539540",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1175, path := "", idx := none },
  words := "de los tutores y curadores en los artículos 402 y siguientes, y lo que en el Código de Procedimientos se prescri",
  evidence := .notInBucket "402" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1175 cites CODIGO CIVIL Art. 402 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-2eccc0bb852b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1354, path := "", idx := none },
  words := "ésta lo disipa, salvo el caso del artículo 424 inciso 2º.",
  evidence := .notInBucket "424" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1354 cites CODIGO CIVIL Art. 424 (missing)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-c4a5171aeb99",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1448, path := "", idx := none },
  words := "n de sus bienes, salvo el caso del artículo 424 inciso 2º, o en cuanto se probare que la cosa pagada se ha emple",
  evidence := .notInBucket "424" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1448 cites CODIGO CIVIL Art. 424 (missing)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-96d8eb2f286d",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1757, path := "", idx := none },
  words := "istración del padre o madre, a los artículos 268 y 426. CAPITULO V REGLAS PARTICULARES RELATIVAS AL ARRENDAMIENTO DE C",
  evidence := .notInBucket "268" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1757 cites CODIGO CIVIL Art. 268 (missing)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-ccf05752d613",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1757, path := "", idx := none },
  words := "istración del padre o madre, a los artículos 268 y 426. CAPITULO V REGLAS PARTICULARES RELATIVAS AL ARRENDAMIENTO DE C",
  evidence := .notInBucket "426" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1757 cites CODIGO CIVIL Art. 426 (missing)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-34fa800e84c7",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_1810, path := "", idx := none },
  words := "lo I a Capítulo VII DEROGADOS (9) Arts. 1811 al 1874.- DEROGADOS (9) TITULO XXIX DEL MANDATO CAPITULO I DEF",
  evidence := .notInBucket "1811" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 1810 cites CODIGO CIVIL Art. 1811 (missing)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-caec7e80f60f",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_2011, path := "", idx := none },
  words := "rá sujeto a la pena señalada en el artículo 470 Pn. Cuando, conforme al Código de Procedimientos, deba quedar la",
  evidence := .notInBucket "470" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 2011 cites CODIGO CIVIL Art. 470 (missing)"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def f_0015 : Fault := {
  id := "sv-7b5205f0af29",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_2197, path := "", idx := none },
  words := "contraviene a lo dispuesto en los artículos 352 y 353.",
  evidence := .notInBucket "352" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 2197 cites CODIGO CIVIL Art. 352 (missing)"
}
theorem f_0015_ok : f_0015.ok = true := by decide

def f_0016 : Fault := {
  id := "sv-a2f5b31cfe9a",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558804.art_2197, path := "", idx := none },
  words := "contraviene a lo dispuesto en los artículos 352 y 353.",
  evidence := .notInBucket "353" EsLawNational.SV_558804.bindex,
  note := "CODIGO CIVIL Art. 2197 cites CODIGO CIVIL Art. 353 (missing)"
}
theorem f_0016_ok : f_0016.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014, f_0015, f_0016]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok, f_0015_ok, f_0016_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Civil_2
