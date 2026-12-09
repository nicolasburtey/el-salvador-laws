import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_3

open EsLaw

namespace EsLawNational.Faults.Administrativa_3

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-bf6603b56b48",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_11, path := "", idx := none },
  words := "Art. 11 is followed by Art. 13; Art. 12 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "11" "12" "13",
  note := "Skipped Art. 12 between Art. 11 and Art. 13 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-e7842b236801",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_13, path := "", idx := none },
  words := "Art. 13 is followed by Art. 15; Art. 14 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "13" "14" "15",
  note := "Skipped Art. 14 between Art. 13 and Art. 15 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-75b53d4b8ca3",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_41, path := "", idx := none },
  words := "Art. 41 is followed by Art. 43; Art. 42 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "41" "42" "43",
  note := "Skipped Art. 42 between Art. 41 and Art. 43 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-554036defbbe",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_51, path := "", idx := none },
  words := "Art. 51 is followed by Art. 53; Art. 52 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "51" "52" "53",
  note := "Skipped Art. 52 between Art. 51 and Art. 53 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-3c2637ea60e3",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_57, path := "", idx := none },
  words := "Art. 57 is followed by Art. 59; Art. 58 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "57" "58" "59",
  note := "Skipped Art. 58 between Art. 57 and Art. 59 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-4aef7d55e5f0",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_110, path := "", idx := none },
  words := "Art. 110 is followed by Art. 112; Art. 111 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "110" "111" "112",
  note := "Skipped Art. 111 between Art. 110 and Art. 112 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-707bba63925b",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559346.art_115, path := "", idx := none },
  words := "Art. 115 is followed by Art. 117; Art. 116 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559346.bindex "115" "116" "117",
  note := "Skipped Art. 116 between Art. 115 and Art. 117 in LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE HIDROCARBUROS (SV_559346)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-88862be5d3fc",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559346.art_69, path := "", idx := none },
  words := "dos a favor del contratista en los Artículos 63 y 66, en esa misma medida se acrecentará proporcionalmente las regalí",
  evidence := .notInBucket "63" EsLawNational.SV_559346.bindex,
  note := "LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE Art. 69 cites LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE Art. 63 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-fe627f609542",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559346.art_69, path := "", idx := none },
  words := "dos a favor del contratista en los Artículos 63 y 66, en esa misma medida se acrecentará proporcionalmente las regalí",
  evidence := .notInBucket "66" EsLawNational.SV_559346.bindex,
  note := "LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE Art. 69 cites LEY DE EXPLORACION Y EXPLOTACION DE YACIMIENTOS DE Art. 66 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-8dbce147510c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559406.art_20, path := "", idx := none },
  words := "Art. 20 appears 2 times in LEY DE INCORPORACION AL INSTITUTO NACIONAL DE PENSIONES DE LOS EMPLEADOS PUBLICO",
  evidence := .duplicateBucketArt "20" EsLawNational.SV_559406.bindex,
  note := "Duplicate article Art. 20 in LEY DE INCORPORACION AL INSTITUTO NACIONAL DE PENSIONES DE LOS EMPLEADOS PUBLICO (SV_559406)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-eb78bae33dd2",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 1 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-f861dd3f47c2",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_2_A, path := "", idx := none },
  words := "Art. 2-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "2-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 2-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-eeb9692317f7",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_3, path := "", idx := none },
  words := "Art. 3 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 3 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-246ccbdf7ed9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_4_A, path := "", idx := none },
  words := "Art. 4-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "4-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 4-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-fc5909ef6f59",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_5, path := "", idx := none },
  words := "Art. 5 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "5" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 5 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def f_0015 : Fault := {
  id := "sv-93179e9f4e08",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_6, path := "", idx := none },
  words := "Art. 6 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "6" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 6 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0015_ok : f_0015.ok = true := by decide

def f_0016 : Fault := {
  id := "sv-7e71dfb60e56",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_7, path := "", idx := none },
  words := "Art. 7 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "7" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 7 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0016_ok : f_0016.ok = true := by decide

def f_0017 : Fault := {
  id := "sv-4682749d215d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_8, path := "", idx := none },
  words := "Art. 8 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "8" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 8 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0017_ok : f_0017.ok = true := by decide

def f_0018 : Fault := {
  id := "sv-20062133c8da",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_9, path := "", idx := none },
  words := "Art. 9 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "9" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 9 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0018_ok : f_0018.ok = true := by decide

def f_0019 : Fault := {
  id := "sv-3ea63b32a35e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_10, path := "", idx := none },
  words := "Art. 10 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "10" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 10 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0019_ok : f_0019.ok = true := by decide

def f_0020 : Fault := {
  id := "sv-34b952536876",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_11, path := "", idx := none },
  words := "Art. 11 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "11" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 11 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0020_ok : f_0020.ok = true := by decide

def f_0021 : Fault := {
  id := "sv-a42f95724387",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_12, path := "", idx := none },
  words := "Art. 12 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "12" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 12 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0021_ok : f_0021.ok = true := by decide

def f_0022 : Fault := {
  id := "sv-06e46d4d0259",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_13, path := "", idx := none },
  words := "Art. 13 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "13" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 13 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0022_ok : f_0022.ok = true := by decide

def f_0023 : Fault := {
  id := "sv-e589ae295dd5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_14, path := "", idx := none },
  words := "Art. 14 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "14" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 14 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0023_ok : f_0023.ok = true := by decide

def f_0024 : Fault := {
  id := "sv-972d393d5edf",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_15, path := "", idx := none },
  words := "Art. 15 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "15" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 15 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0024_ok : f_0024.ok = true := by decide

def f_0025 : Fault := {
  id := "sv-5f4d5e67575c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_16, path := "", idx := none },
  words := "Art. 16 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "16" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 16 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0025_ok : f_0025.ok = true := by decide

def f_0026 : Fault := {
  id := "sv-9ea054fd5edc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_17, path := "", idx := none },
  words := "Art. 17 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "17" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 17 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0026_ok : f_0026.ok = true := by decide

def f_0027 : Fault := {
  id := "sv-7207042af4bf",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_18_A, path := "", idx := none },
  words := "Art. 18-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "18-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 18-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0027_ok : f_0027.ok = true := by decide

def f_0028 : Fault := {
  id := "sv-8389946994de",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_19, path := "", idx := none },
  words := "Art. 19 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "19" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 19 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0028_ok : f_0028.ok = true := by decide

def f_0029 : Fault := {
  id := "sv-d866684cbc99",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_20, path := "", idx := none },
  words := "Art. 20 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "20" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 20 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0029_ok : f_0029.ok = true := by decide

def f_0030 : Fault := {
  id := "sv-bd8a705028ca",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_21, path := "", idx := none },
  words := "Art. 21 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "21" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 21 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0030_ok : f_0030.ok = true := by decide

def f_0031 : Fault := {
  id := "sv-babe1c3927cf",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_22, path := "", idx := none },
  words := "Art. 22 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "22" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 22 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0031_ok : f_0031.ok = true := by decide

def f_0032 : Fault := {
  id := "sv-f4088baa1b09",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_23, path := "", idx := none },
  words := "Art. 23 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "23" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 23 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0032_ok : f_0032.ok = true := by decide

def f_0033 : Fault := {
  id := "sv-68e1987ab5d9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_24, path := "", idx := none },
  words := "Art. 24 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "24" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 24 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0033_ok : f_0033.ok = true := by decide

def f_0034 : Fault := {
  id := "sv-d6224511720b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_25, path := "", idx := none },
  words := "Art. 25 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "25" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 25 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0034_ok : f_0034.ok = true := by decide

def f_0035 : Fault := {
  id := "sv-3902e5b23f65",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_26, path := "", idx := none },
  words := "Art. 26 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "26" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 26 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0035_ok : f_0035.ok = true := by decide

def f_0036 : Fault := {
  id := "sv-ee6930cf5edd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_27, path := "", idx := none },
  words := "Art. 27 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "27" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 27 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0036_ok : f_0036.ok = true := by decide

def f_0037 : Fault := {
  id := "sv-ce5388d20f59",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_28, path := "", idx := none },
  words := "Art. 28 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "28" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 28 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0037_ok : f_0037.ok = true := by decide

def f_0038 : Fault := {
  id := "sv-1483a8077ff8",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_29_A, path := "", idx := none },
  words := "Art. 29-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "29-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 29-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0038_ok : f_0038.ok = true := by decide

def f_0039 : Fault := {
  id := "sv-dd751c24f560",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_30_A, path := "", idx := none },
  words := "Art. 30-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "30-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 30-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0039_ok : f_0039.ok = true := by decide

def f_0040 : Fault := {
  id := "sv-96b75c92c711",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_31, path := "", idx := none },
  words := "Art. 31 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "31" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 31 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0040_ok : f_0040.ok = true := by decide

def f_0041 : Fault := {
  id := "sv-cb641edb6ea1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_32, path := "", idx := none },
  words := "Art. 32 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "32" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 32 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0041_ok : f_0041.ok = true := by decide

def f_0042 : Fault := {
  id := "sv-69fd034de767",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_33, path := "", idx := none },
  words := "Art. 33 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "33" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 33 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0042_ok : f_0042.ok = true := by decide

def f_0043 : Fault := {
  id := "sv-df466175cad7",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_34, path := "", idx := none },
  words := "Art. 34 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "34" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 34 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0043_ok : f_0043.ok = true := by decide

def f_0044 : Fault := {
  id := "sv-69de9624ec96",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_35, path := "", idx := none },
  words := "Art. 35 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "35" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 35 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0044_ok : f_0044.ok = true := by decide

def f_0045 : Fault := {
  id := "sv-815dc3c501df",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_38, path := "", idx := none },
  words := "Art. 38 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "38" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 38 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0045_ok : f_0045.ok = true := by decide

def f_0046 : Fault := {
  id := "sv-127a858bcabd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_40, path := "", idx := none },
  words := "Art. 40 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "40" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 40 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0046_ok : f_0046.ok = true := by decide

def f_0047 : Fault := {
  id := "sv-44a618fca07f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_41, path := "", idx := none },
  words := "Art. 41 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "41" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 41 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0047_ok : f_0047.ok = true := by decide

def f_0048 : Fault := {
  id := "sv-7b18c866a0d6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_42, path := "", idx := none },
  words := "Art. 42 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "42" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 42 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0048_ok : f_0048.ok = true := by decide

def f_0049 : Fault := {
  id := "sv-aff8a0243fef",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_43, path := "", idx := none },
  words := "Art. 43 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "43" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 43 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0049_ok : f_0049.ok = true := by decide

def f_0050 : Fault := {
  id := "sv-3ec29287b500",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_44, path := "", idx := none },
  words := "Art. 44 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "44" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 44 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0050_ok : f_0050.ok = true := by decide

def f_0051 : Fault := {
  id := "sv-aecb5305aae0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_45, path := "", idx := none },
  words := "Art. 45 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "45" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 45 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0051_ok : f_0051.ok = true := by decide

def f_0052 : Fault := {
  id := "sv-08266ff46967",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_46, path := "", idx := none },
  words := "Art. 46 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "46" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 46 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0052_ok : f_0052.ok = true := by decide

def f_0053 : Fault := {
  id := "sv-03024aff14ed",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_47, path := "", idx := none },
  words := "Art. 47 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "47" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 47 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0053_ok : f_0053.ok = true := by decide

def f_0054 : Fault := {
  id := "sv-8906a1ae71a1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_48, path := "", idx := none },
  words := "Art. 48 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "48" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 48 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0054_ok : f_0054.ok = true := by decide

def f_0055 : Fault := {
  id := "sv-60950e741eed",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_49, path := "", idx := none },
  words := "Art. 49 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "49" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 49 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0055_ok : f_0055.ok = true := by decide

def f_0056 : Fault := {
  id := "sv-a1e9b105714d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_50, path := "", idx := none },
  words := "Art. 50 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "50" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 50 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0056_ok : f_0056.ok = true := by decide

def f_0057 : Fault := {
  id := "sv-efb6e2a5bd58",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_51, path := "", idx := none },
  words := "Art. 51 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "51" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 51 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0057_ok : f_0057.ok = true := by decide

def f_0058 : Fault := {
  id := "sv-0ec1561bfc00",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_52, path := "", idx := none },
  words := "Art. 52 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "52" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 52 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0058_ok : f_0058.ok = true := by decide

def f_0059 : Fault := {
  id := "sv-4c2a03ac29bc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_53_A, path := "", idx := none },
  words := "Art. 53-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "53-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 53-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0059_ok : f_0059.ok = true := by decide

def f_0060 : Fault := {
  id := "sv-0e799120dccd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_54, path := "", idx := none },
  words := "Art. 54 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "54" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 54 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0060_ok : f_0060.ok = true := by decide

def f_0061 : Fault := {
  id := "sv-c1dec8f187c4",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_55, path := "", idx := none },
  words := "Art. 55 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "55" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 55 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0061_ok : f_0061.ok = true := by decide

def f_0062 : Fault := {
  id := "sv-eb7abf1117c1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_56, path := "", idx := none },
  words := "Art. 56 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "56" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 56 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0062_ok : f_0062.ok = true := by decide

def f_0063 : Fault := {
  id := "sv-3225b13d1b71",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_57, path := "", idx := none },
  words := "Art. 57 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "57" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 57 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0063_ok : f_0063.ok = true := by decide

def f_0064 : Fault := {
  id := "sv-9d2179cde031",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_58, path := "", idx := none },
  words := "Art. 58 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "58" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 58 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0064_ok : f_0064.ok = true := by decide

def f_0065 : Fault := {
  id := "sv-7d37103634f1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_59, path := "", idx := none },
  words := "Art. 59 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "59" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 59 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0065_ok : f_0065.ok = true := by decide

def f_0066 : Fault := {
  id := "sv-9975d9b5c824",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_60, path := "", idx := none },
  words := "Art. 60 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "60" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 60 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0066_ok : f_0066.ok = true := by decide

def f_0067 : Fault := {
  id := "sv-62f9b0c1b91b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_61, path := "", idx := none },
  words := "Art. 61 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "61" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 61 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0067_ok : f_0067.ok = true := by decide

def f_0068 : Fault := {
  id := "sv-94a79c9136c6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_62, path := "", idx := none },
  words := "Art. 62 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "62" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 62 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0068_ok : f_0068.ok = true := by decide

def f_0069 : Fault := {
  id := "sv-fda405891a19",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_63, path := "", idx := none },
  words := "Art. 63 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "63" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 63 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0069_ok : f_0069.ok = true := by decide

def f_0070 : Fault := {
  id := "sv-ea5570607992",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_64, path := "", idx := none },
  words := "Art. 64 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "64" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 64 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0070_ok : f_0070.ok = true := by decide

def f_0071 : Fault := {
  id := "sv-2e280fa6ca5a",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_65, path := "", idx := none },
  words := "Art. 65 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "65" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 65 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0071_ok : f_0071.ok = true := by decide

def f_0072 : Fault := {
  id := "sv-cf2a8ddf5cac",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_66, path := "", idx := none },
  words := "Art. 66 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "66" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 66 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0072_ok : f_0072.ok = true := by decide

def f_0073 : Fault := {
  id := "sv-47c612072160",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_67, path := "", idx := none },
  words := "Art. 67 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "67" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 67 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0073_ok : f_0073.ok = true := by decide

def f_0074 : Fault := {
  id := "sv-fbca4d339d19",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_68_A, path := "", idx := none },
  words := "Art. 68-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "68-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 68-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0074_ok : f_0074.ok = true := by decide

def f_0075 : Fault := {
  id := "sv-a6947b46fc15",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_69, path := "", idx := none },
  words := "Art. 69 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "69" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 69 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0075_ok : f_0075.ok = true := by decide

def f_0076 : Fault := {
  id := "sv-1119dfc44ad8",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_70_A, path := "", idx := none },
  words := "Art. 70-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "70-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 70-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0076_ok : f_0076.ok = true := by decide

def f_0077 : Fault := {
  id := "sv-ef04c1e86977",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_71_A, path := "", idx := none },
  words := "Art. 71-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "71-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 71-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0077_ok : f_0077.ok = true := by decide

def f_0078 : Fault := {
  id := "sv-c529795cbaa9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_72_A, path := "", idx := none },
  words := "Art. 72-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "72-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 72-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0078_ok : f_0078.ok = true := by decide

def f_0079 : Fault := {
  id := "sv-efd06c3a2005",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_73, path := "", idx := none },
  words := "Art. 73 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "73" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 73 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0079_ok : f_0079.ok = true := by decide

def f_0080 : Fault := {
  id := "sv-dc72b813821a",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_74, path := "", idx := none },
  words := "Art. 74 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "74" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 74 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0080_ok : f_0080.ok = true := by decide

def f_0081 : Fault := {
  id := "sv-b5827f11e339",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_75_A, path := "", idx := none },
  words := "Art. 75-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "75-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 75-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0081_ok : f_0081.ok = true := by decide

def f_0082 : Fault := {
  id := "sv-526a9fab89cc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_76, path := "", idx := none },
  words := "Art. 76 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "76" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 76 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0082_ok : f_0082.ok = true := by decide

def f_0083 : Fault := {
  id := "sv-11338f477e4c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_77, path := "", idx := none },
  words := "Art. 77 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "77" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 77 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0083_ok : f_0083.ok = true := by decide

def f_0084 : Fault := {
  id := "sv-86238d0a4fdf",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_78_A, path := "", idx := none },
  words := "Art. 78-A appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "78-A" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 78-A in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0084_ok : f_0084.ok = true := by decide

def f_0085 : Fault := {
  id := "sv-2ddb2661bce1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_79, path := "", idx := none },
  words := "Art. 79 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "79" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 79 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0085_ok : f_0085.ok = true := by decide

def f_0086 : Fault := {
  id := "sv-0ebde2374031",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_80, path := "", idx := none },
  words := "Art. 80 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "80" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 80 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0086_ok : f_0086.ok = true := by decide

def f_0087 : Fault := {
  id := "sv-2bd1d9e47ac9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_81, path := "", idx := none },
  words := "Art. 81 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "81" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 81 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0087_ok : f_0087.ok = true := by decide

def f_0088 : Fault := {
  id := "sv-dc13dc41cb59",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_82, path := "", idx := none },
  words := "Art. 82 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "82" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 82 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0088_ok : f_0088.ok = true := by decide

def f_0089 : Fault := {
  id := "sv-4888175d41af",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_83, path := "", idx := none },
  words := "Art. 83 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "83" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 83 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0089_ok : f_0089.ok = true := by decide

def f_0090 : Fault := {
  id := "sv-10eac8424388",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559413.art_84, path := "", idx := none },
  words := "Art. 84 appears 2 times in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS",
  evidence := .duplicateBucketArt "84" EsLawNational.SV_559413.bindex,
  note := "Duplicate article Art. 84 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0090_ok : f_0090.ok = true := by decide

def f_0091 : Fault := {
  id := "sv-d49b077671e2",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_1, path := "", idx := none },
  words := "Art. 1 is followed by Art. 3; Art. 2 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "1" "2" "3",
  note := "Skipped Art. 2 between Art. 1 and Art. 3 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0091_ok : f_0091.ok = true := by decide

def f_0092 : Fault := {
  id := "sv-4faa7eba3552",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_3, path := "", idx := none },
  words := "Art. 3 is followed by Art. 5; Art. 4 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "3" "4" "5",
  note := "Skipped Art. 4 between Art. 3 and Art. 5 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0092_ok : f_0092.ok = true := by decide

def f_0093 : Fault := {
  id := "sv-da0f7982fa05",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_17, path := "", idx := none },
  words := "Art. 17 is followed by Art. 19; Art. 18 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "17" "18" "19",
  note := "Skipped Art. 18 between Art. 17 and Art. 19 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0093_ok : f_0093.ok = true := by decide

def f_0094 : Fault := {
  id := "sv-13cdad51e134",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_52, path := "", idx := none },
  words := "Art. 52 is followed by Art. 54; Art. 53 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "52" "53" "54",
  note := "Skipped Art. 53 between Art. 52 and Art. 54 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0094_ok : f_0094.ok = true := by decide

def f_0095 : Fault := {
  id := "sv-4f767e2be7e9",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_67, path := "", idx := none },
  words := "Art. 67 is followed by Art. 69; Art. 68 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "67" "68" "69",
  note := "Skipped Art. 68 between Art. 67 and Art. 69 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0095_ok : f_0095.ok = true := by decide

def f_0096 : Fault := {
  id := "sv-2a8939192c7b",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_74, path := "", idx := none },
  words := "Art. 74 is followed by Art. 76; Art. 75 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "74" "75" "76",
  note := "Skipped Art. 75 between Art. 74 and Art. 76 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0096_ok : f_0096.ok = true := by decide

def f_0097 : Fault := {
  id := "sv-e5ef32bb9aa5",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559413.art_77, path := "", idx := none },
  words := "Art. 77 is followed by Art. 79; Art. 78 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559413.bindex "77" "78" "79",
  note := "Skipped Art. 78 between Art. 77 and Art. 79 in LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y ALCANTARILLADOS (SV_559413)"
}
theorem f_0097_ok : f_0097.ok = true := by decide

def f_0098 : Fault := {
  id := "sv-d9b2cd69bdee",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_23, path := "", idx := none },
  words := "uciones Autónomas suprimidas en el Art. 4º del Decreto Legislativo de 29 de abril de 1939, publicado en el",
  evidence := .notInBucket "4" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 23 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 4 (missing)"
}
theorem f_0098_ok : f_0098.ok = true := by decide

def f_0099 : Fault := {
  id := "sv-58451e934c5c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_62, path := "", idx := none },
  words := "de acuerdo con lo prescrito en el Artículo 1261, Pr.",
  evidence := .notInBucket "1261" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 62 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 1261 (missing)"
}
theorem f_0099_ok : f_0099.ok = true := by decide

def f_0100 : Fault := {
  id := "sv-eb70b04e7b46",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_67, path := "", idx := none },
  words := "en su caso, de lo dispuesto en el Art. 696 C. CAPITULO IX Exenciones y Beneficios",
  evidence := .notInBucket "696" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 67 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 696 (missing)"
}
theorem f_0100_ok : f_0100.ok = true := by decide

def f_0101 : Fault := {
  id := "sv-b3287ab3e3bd",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_84, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 78, las Municipalidades quedan exoneradas de las deudas que con la",
  evidence := .notInBucket "78" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 84 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 78 (missing)"
}
theorem f_0101_ok : f_0101.ok = true := by decide

def f_0102 : Fault := {
  id := "sv-d9b2cd69bdee",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_23_dup2, path := "", idx := none },
  words := "uciones Autónomas suprimidas en el Art. 4º del Decreto Legislativo de 29 de abril de 1939, publicado en el",
  evidence := .notInBucket "4" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 23 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 4 (missing)"
}
theorem f_0102_ok : f_0102.ok = true := by decide

def f_0103 : Fault := {
  id := "sv-58451e934c5c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_62_dup2, path := "", idx := none },
  words := "de acuerdo con lo prescrito en el Artículo 1261, Pr.",
  evidence := .notInBucket "1261" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 62 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 1261 (missing)"
}
theorem f_0103_ok : f_0103.ok = true := by decide

def f_0104 : Fault := {
  id := "sv-eb70b04e7b46",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_67_dup2, path := "", idx := none },
  words := "en su caso, de lo dispuesto en el Art. 696 C. CAPITULO IX Exenciones y Beneficios",
  evidence := .notInBucket "696" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 67 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 696 (missing)"
}
theorem f_0104_ok : f_0104.ok = true := by decide

def f_0105 : Fault := {
  id := "sv-b3287ab3e3bd",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559413.art_84_dup2, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 78, las Municipalidades quedan exoneradas de las deudas que con la",
  evidence := .notInBucket "78" EsLawNational.SV_559413.bindex,
  note := "LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 84 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 78 (missing)"
}
theorem f_0105_ok : f_0105.ok = true := by decide

def f_0106 : Fault := {
  id := "sv-865b18b9907f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559421.art_30, path := "", idx := none },
  words := "Art. 30 appears 2 times in LEY DE LA COMISION EJECUTIVA HIDROELECTRICA DEL RIO LEMPA",
  evidence := .duplicateBucketArt "30" EsLawNational.SV_559421.bindex,
  note := "Duplicate article Art. 30 in LEY DE LA COMISION EJECUTIVA HIDROELECTRICA DEL RIO LEMPA (SV_559421)"
}
theorem f_0106_ok : f_0106.ok = true := by decide

def f_0107 : Fault := {
  id := "sv-3d74965aa03f",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559446.art_19, path := "", idx := none },
  words := "ropiado la acción que establece el Art. 900. C.",
  evidence := .notInBucket "900" EsLawNational.SV_559446.bindex,
  note := "LEY DE MERCADOS DE LA CIUDAD DE SAN SALVADOR Art. 19 cites LEY DE MERCADOS DE LA CIUDAD DE SAN SALVADOR Art. 900 (missing)"
}
theorem f_0107_ok : f_0107.ok = true := by decide

def f_0108 : Fault := {
  id := "sv-bf87dc2c9b5f",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559446.art_26, path := "", idx := none },
  words := "á en su caso de lo dispuesto en el Art. 696 C.",
  evidence := .notInBucket "696" EsLawNational.SV_559446.bindex,
  note := "LEY DE MERCADOS DE LA CIUDAD DE SAN SALVADOR Art. 26 cites LEY DE MERCADOS DE LA CIUDAD DE SAN SALVADOR Art. 696 (missing)"
}
theorem f_0108_ok : f_0108.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014, f_0015, f_0016, f_0017, f_0018, f_0019, f_0020, f_0021, f_0022, f_0023, f_0024, f_0025, f_0026, f_0027, f_0028, f_0029, f_0030, f_0031, f_0032, f_0033, f_0034, f_0035, f_0036, f_0037, f_0038, f_0039, f_0040, f_0041, f_0042, f_0043, f_0044, f_0045, f_0046, f_0047, f_0048, f_0049, f_0050, f_0051, f_0052, f_0053, f_0054, f_0055, f_0056, f_0057, f_0058, f_0059, f_0060, f_0061, f_0062, f_0063, f_0064, f_0065, f_0066, f_0067, f_0068, f_0069, f_0070, f_0071, f_0072, f_0073, f_0074, f_0075, f_0076, f_0077, f_0078, f_0079, f_0080, f_0081, f_0082, f_0083, f_0084, f_0085, f_0086, f_0087, f_0088, f_0089, f_0090, f_0091, f_0092, f_0093, f_0094, f_0095, f_0096, f_0097, f_0098, f_0099, f_0100, f_0101, f_0102, f_0103, f_0104, f_0105, f_0106, f_0107, f_0108]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok, f_0015_ok, f_0016_ok, f_0017_ok, f_0018_ok, f_0019_ok, f_0020_ok, f_0021_ok, f_0022_ok, f_0023_ok, f_0024_ok, f_0025_ok, f_0026_ok, f_0027_ok, f_0028_ok, f_0029_ok, f_0030_ok, f_0031_ok, f_0032_ok, f_0033_ok, f_0034_ok, f_0035_ok, f_0036_ok, f_0037_ok, f_0038_ok, f_0039_ok, f_0040_ok, f_0041_ok, f_0042_ok, f_0043_ok, f_0044_ok, f_0045_ok, f_0046_ok, f_0047_ok, f_0048_ok, f_0049_ok, f_0050_ok, f_0051_ok, f_0052_ok, f_0053_ok, f_0054_ok, f_0055_ok, f_0056_ok, f_0057_ok, f_0058_ok, f_0059_ok, f_0060_ok, f_0061_ok, f_0062_ok, f_0063_ok, f_0064_ok, f_0065_ok, f_0066_ok, f_0067_ok, f_0068_ok, f_0069_ok, f_0070_ok, f_0071_ok, f_0072_ok, f_0073_ok, f_0074_ok, f_0075_ok, f_0076_ok, f_0077_ok, f_0078_ok, f_0079_ok, f_0080_ok, f_0081_ok, f_0082_ok, f_0083_ok, f_0084_ok, f_0085_ok, f_0086_ok, f_0087_ok, f_0088_ok, f_0089_ok, f_0090_ok, f_0091_ok, f_0092_ok, f_0093_ok, f_0094_ok, f_0095_ok, f_0096_ok, f_0097_ok, f_0098_ok, f_0099_ok, f_0100_ok, f_0101_ok, f_0102_ok, f_0103_ok, f_0104_ok, f_0105_ok, f_0106_ok, f_0107_ok, f_0108_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_3
