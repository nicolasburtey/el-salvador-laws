import EsLaw.Kernel.Fault
import EsLawNational.Laws.Judiciales
import EsLawNational.Laws.Notarial

open EsLaw

namespace EsLawNational.Faults.Judiciales

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-148050e45d6f",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558801.art_60, path := "", idx := none },
  words := "prendidas en el inciso segundo del Art. 1257 del Pr., y además, los derechos que corresponden a los jueces ej",
  evidence := .notInBucket "1257" EsLawNational.SV_558801.bindex,
  note := "ARANCEL JUDICIAL Art. 60 cites ARANCEL JUDICIAL Art. 1257 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-d26f2d2791ac",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558878.art_3, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 59 de la y el Art. 217 de la , los juzgados Especializados serán",
  evidence := .notInBucket "59" EsLawNational.SV_558878.bindex,
  note := "DECRETO DE CREACION DE TRIBUNALES ESPECIALIZADOS D Art. 3 cites DECRETO DE CREACION DE TRIBUNALES ESPECIALIZADOS D Art. 59 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-eef56b00cb66",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558878.art_3, path := "", idx := none },
  words := "spuesto en el Art. 59 de la y el Art. 217 de la , los juzgados Especializados serán pluripersonales, teni",
  evidence := .notInBucket "217" EsLawNational.SV_558878.bindex,
  note := "DECRETO DE CREACION DE TRIBUNALES ESPECIALIZADOS D Art. 3 cites DECRETO DE CREACION DE TRIBUNALES ESPECIALIZADOS D Art. 217 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-1dfce05826c1",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559527.art_33, path := "", idx := none },
  words := "Art. 33 is followed by Art. 35; Art. 34 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559527.bindex "33" "34" "35",
  note := "Skipped Art. 34 between Art. 33 and Art. 35 in LEY DEL CONSEJO NACIONAL DE LA JUDICATURA (SV_559527)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-d7e589f078f3",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_1, path := "", idx := none },
  words := "Art. 1 appears 42 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 1 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-75700898161f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_2, path := "", idx := none },
  words := "Art. 2 appears 42 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 2 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-b67809a2281f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_3, path := "", idx := none },
  words := "Art. 3 appears 40 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 3 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-5d7dd0a50ea1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_4, path := "", idx := none },
  words := "Art. 4 appears 39 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "4" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 4 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-19dae3d11956",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_5, path := "", idx := none },
  words := "Art. 5 appears 36 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "5" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 5 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-472f01599345",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_6, path := "", idx := none },
  words := "Art. 6 appears 32 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "6" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 6 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-a2e51ea9a434",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_7, path := "", idx := none },
  words := "Art. 7 appears 29 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "7" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 7 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-8abef8b062be",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_8, path := "", idx := none },
  words := "Art. 8 appears 25 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "8" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 8 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-b4fefb555261",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_9, path := "", idx := none },
  words := "Art. 9 appears 17 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "9" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 9 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-82e6a66102f4",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_10, path := "", idx := none },
  words := "Art. 10 appears 16 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "10" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 10 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-e3bd3547aecd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_11, path := "", idx := none },
  words := "Art. 11 appears 12 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "11" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 11 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def f_0015 : Fault := {
  id := "sv-88aa88fc6a5e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_12, path := "", idx := none },
  words := "Art. 12 appears 10 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "12" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 12 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0015_ok : f_0015.ok = true := by decide

def f_0016 : Fault := {
  id := "sv-7a285c6efbc9",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_13, path := "", idx := none },
  words := "Art. 13 appears 9 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "13" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 13 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0016_ok : f_0016.ok = true := by decide

def f_0017 : Fault := {
  id := "sv-1cbbc65f40e0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_14, path := "", idx := none },
  words := "Art. 14 appears 8 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "14" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 14 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0017_ok : f_0017.ok = true := by decide

def f_0018 : Fault := {
  id := "sv-4537c0630d3c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_15, path := "", idx := none },
  words := "Art. 15 appears 7 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "15" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 15 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0018_ok : f_0018.ok = true := by decide

def f_0019 : Fault := {
  id := "sv-2930aa38cb3d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_16, path := "", idx := none },
  words := "Art. 16 appears 5 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "16" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 16 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0019_ok : f_0019.ok = true := by decide

def f_0020 : Fault := {
  id := "sv-187609760a03",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_17, path := "", idx := none },
  words := "Art. 17 appears 3 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "17" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 17 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0020_ok : f_0020.ok = true := by decide

def f_0021 : Fault := {
  id := "sv-679f52c71afa",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_18, path := "", idx := none },
  words := "Art. 18 appears 3 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "18" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 18 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0021_ok : f_0021.ok = true := by decide

def f_0022 : Fault := {
  id := "sv-2d11626a52ac",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_19, path := "", idx := none },
  words := "Art. 19 appears 3 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "19" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 19 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0022_ok : f_0022.ok = true := by decide

def f_0023 : Fault := {
  id := "sv-dc5dcf4d5e71",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_20, path := "", idx := none },
  words := "Art. 20 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "20" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 20 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0023_ok : f_0023.ok = true := by decide

def f_0024 : Fault := {
  id := "sv-fb1e0de3c8d2",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_21, path := "", idx := none },
  words := "Art. 21 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "21" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 21 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0024_ok : f_0024.ok = true := by decide

def f_0025 : Fault := {
  id := "sv-a810fd23dec6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_22, path := "", idx := none },
  words := "Art. 22 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "22" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 22 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0025_ok : f_0025.ok = true := by decide

def f_0026 : Fault := {
  id := "sv-01650885863b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_23, path := "", idx := none },
  words := "Art. 23 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "23" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 23 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0026_ok : f_0026.ok = true := by decide

def f_0027 : Fault := {
  id := "sv-c0d6c2acd00b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_24, path := "", idx := none },
  words := "Art. 24 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "24" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 24 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0027_ok : f_0027.ok = true := by decide

def f_0028 : Fault := {
  id := "sv-b30dd195f98a",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_25, path := "", idx := none },
  words := "Art. 25 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "25" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 25 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0028_ok : f_0028.ok = true := by decide

def f_0029 : Fault := {
  id := "sv-fd8a14bc82f6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_26, path := "", idx := none },
  words := "Art. 26 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "26" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 26 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0029_ok : f_0029.ok = true := by decide

def f_0030 : Fault := {
  id := "sv-06dfeb04b02c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_27, path := "", idx := none },
  words := "Art. 27 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "27" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 27 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0030_ok : f_0030.ok = true := by decide

def f_0031 : Fault := {
  id := "sv-01212dcac153",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_28, path := "", idx := none },
  words := "Art. 28 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "28" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 28 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0031_ok : f_0031.ok = true := by decide

def f_0032 : Fault := {
  id := "sv-586cad03dac1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_29, path := "", idx := none },
  words := "Art. 29 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "29" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 29 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0032_ok : f_0032.ok = true := by decide

def f_0033 : Fault := {
  id := "sv-f8677cf9ce5d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_30, path := "", idx := none },
  words := "Art. 30 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "30" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 30 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0033_ok : f_0033.ok = true := by decide

def f_0034 : Fault := {
  id := "sv-1635f685d16f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_31, path := "", idx := none },
  words := "Art. 31 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "31" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 31 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0034_ok : f_0034.ok = true := by decide

def f_0035 : Fault := {
  id := "sv-d80319c75343",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_32, path := "", idx := none },
  words := "Art. 32 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "32" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 32 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0035_ok : f_0035.ok = true := by decide

def f_0036 : Fault := {
  id := "sv-0cd52b7cede1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_33, path := "", idx := none },
  words := "Art. 33 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "33" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 33 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0036_ok : f_0036.ok = true := by decide

def f_0037 : Fault := {
  id := "sv-4e8ba4153c55",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_34, path := "", idx := none },
  words := "Art. 34 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "34" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 34 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0037_ok : f_0037.ok = true := by decide

def f_0038 : Fault := {
  id := "sv-562d0c1516dc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_35, path := "", idx := none },
  words := "Art. 35 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "35" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 35 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0038_ok : f_0038.ok = true := by decide

def f_0039 : Fault := {
  id := "sv-b50f4211d475",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_36, path := "", idx := none },
  words := "Art. 36 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "36" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 36 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0039_ok : f_0039.ok = true := by decide

def f_0040 : Fault := {
  id := "sv-7bd02b7703fc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_37, path := "", idx := none },
  words := "Art. 37 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "37" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 37 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0040_ok : f_0040.ok = true := by decide

def f_0041 : Fault := {
  id := "sv-c11a23543633",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_38, path := "", idx := none },
  words := "Art. 38 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "38" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 38 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0041_ok : f_0041.ok = true := by decide

def f_0042 : Fault := {
  id := "sv-10d4afeb5abb",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_39, path := "", idx := none },
  words := "Art. 39 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "39" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 39 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0042_ok : f_0042.ok = true := by decide

def f_0043 : Fault := {
  id := "sv-dffe86ca8d2a",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_40, path := "", idx := none },
  words := "Art. 40 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "40" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 40 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0043_ok : f_0043.ok = true := by decide

def f_0044 : Fault := {
  id := "sv-283e0a176938",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_41, path := "", idx := none },
  words := "Art. 41 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "41" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 41 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0044_ok : f_0044.ok = true := by decide

def f_0045 : Fault := {
  id := "sv-503fccb5f74f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_42, path := "", idx := none },
  words := "Art. 42 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "42" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 42 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0045_ok : f_0045.ok = true := by decide

def f_0046 : Fault := {
  id := "sv-5141bf2e5601",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_43, path := "", idx := none },
  words := "Art. 43 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "43" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 43 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0046_ok : f_0046.ok = true := by decide

def f_0047 : Fault := {
  id := "sv-e405152fb711",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_44, path := "", idx := none },
  words := "Art. 44 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "44" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 44 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0047_ok : f_0047.ok = true := by decide

def f_0048 : Fault := {
  id := "sv-3b42cdf504b0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_45, path := "", idx := none },
  words := "Art. 45 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "45" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 45 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0048_ok : f_0048.ok = true := by decide

def f_0049 : Fault := {
  id := "sv-2693115e84ed",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559674.art_153, path := "", idx := none },
  words := "Art. 153 appears 2 times in LEY ORGANICA JUDICIAL",
  evidence := .duplicateBucketArt "153" EsLawNational.SV_559674.bindex,
  note := "Duplicate article Art. 153 in LEY ORGANICA JUDICIAL (SV_559674)"
}
theorem f_0049_ok : f_0049.ok = true := by decide

def f_0050 : Fault := {
  id := "sv-50e158e69e5e",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_54, path := "", idx := none },
  words := "rior, en el caso contemplado en el artículo 1186 Pr. Si se declarare legal el impedimento o la excusa, la Sala ll",
  evidence := .notInBucket "1186" EsLawNational.SV_559674.bindex,
  note := "LEY ORGANICA JUDICIAL Art. 54 cites LEY ORGANICA JUDICIAL Art. 1186 (missing)"
}
theorem f_0050_ok : f_0050.ok = true := by decide

def f_0051 : Fault := {
  id := "sv-30e43bcc69ec",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559674.art_79, path := "", idx := none },
  words := "Lo dispuesto en los artículos 74, 75 y 76 también es aplicable a los Notificadores y CitadoresNotificadore",
  evidence := .inactive EsLawNational.SV_559674.art_75 "",
  note := "LEY ORGANICA JUDICIAL Art. 79 cites derogated LEY ORGANICA JUDICIAL Art. 75"
}
theorem f_0051_ok : f_0051.ok = true := by decide

def f_0052 : Fault := {
  id := "sv-166e4511c21d",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_11_EL, path := "", idx := none },
  words := "l de la Niñez y Adolescencia, cuyo artículo 214, señala como tribunales competentes para conocer de los procesos",
  evidence := .notInBucket "214" EsLawNational.SV_559674.bindex,
  note := "LEY ORGANICA JUDICIAL Art. 11-EL cites LEY ORGANICA JUDICIAL Art. 214 (missing)"
}
theorem f_0052_ok : f_0052.ok = true := by decide

def f_0053 : Fault := {
  id := "sv-20fe2c99e169",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_3_dup19, path := "", idx := none },
  words := "spuesto en el Art. 59 de la y el Art. 217 de la , los juzgados Especializados serán pluripersonales, teni",
  evidence := .notInBucket "217" EsLawNational.SV_559674.bindex,
  note := "LEY ORGANICA JUDICIAL Art. 3 cites LEY ORGANICA JUDICIAL Art. 217 (missing)"
}
theorem f_0053_ok : f_0053.ok = true := by decide

def f_0054 : Fault := {
  id := "sv-0b396406c0a0",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_5_dup19, path := "", idx := none },
  words := "erminados por la ley. II. Que el artículo 51 numeral 6) de la Ley Orgánica Judicial establece que es una atri",
  evidence := .missingSub EsLawNational.SV_559674.art_51 "num:6",
  note := "LEY ORGANICA JUDICIAL Art. 5 cites missing num:6 of LEY ORGANICA JUDICIAL Art. 51"
}
theorem f_0054_ok : f_0054.ok = true := by decide

def f_0055 : Fault := {
  id := "sv-87017aefd388",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_11_dup7, path := "", idx := none },
  words := "rdinal 3° de la Constitución; y el artículo 51 numeral 6) de la Ley Orgánica Judicial, establecen que es una at",
  evidence := .missingSub EsLawNational.SV_559674.art_51 "num:6",
  note := "LEY ORGANICA JUDICIAL Art. 11 cites missing num:6 of LEY ORGANICA JUDICIAL Art. 51"
}
theorem f_0055_ok : f_0055.ok = true := by decide

def f_0056 : Fault := {
  id := "sv-ccea7c325d09",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_7_dup22, path := "", idx := none },
  words := "dispuesto en el inciso segundo del artículo 258 de la misma, que ; asimismo, en el artículo 296 de dicho cuerpo",
  evidence := .notInBucket "258" EsLawNational.SV_559674.bindex,
  note := "LEY ORGANICA JUDICIAL Art. 7 cites LEY ORGANICA JUDICIAL Art. 258 (missing)"
}
theorem f_0056_ok : f_0056.ok = true := by decide

def f_0057 : Fault := {
  id := "sv-c6de995c1580",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559674.art_15_dup7, path := "", idx := none },
  words := "erminados por la ley. II. Que el Artículo 51, numeral 6), de la Ley Orgánica Judicial, establece que es una a",
  evidence := .missingSub EsLawNational.SV_559674.art_51 "num:6",
  note := "LEY ORGANICA JUDICIAL Art. 15 cites missing num:6 of LEY ORGANICA JUDICIAL Art. 51"
}
theorem f_0057_ok : f_0057.ok = true := by decide

def f_0058 : Fault := {
  id := "sv-e07b558c2d22",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559674.art_15_dup7, path := "", idx := none },
  words := "ancia, estese a lo dispuesto en el artículo 31 inc. 1° de dicho cuerpo normativo en el sentido que dichas compe",
  evidence := .inactive EsLawNational.SV_559450.art_31 "",
  note := "LEY ORGANICA JUDICIAL Art. 15 cites derogated LEY DE NOTARIADO Art. 31"
}
theorem f_0058_ok : f_0058.ok = true := by decide

def f_0059 : Fault := {
  id := "sv-834edb7861be",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_944354.art_2, path := "", idx := none },
  words := "l con dicha omisión se violentó el artículo 131, numeral 19, generando que el nombramiento de los mismos es inco",
  evidence := .notInBucket "131" EsLawNational.SV_944354.bindex,
  note := "DECRETO POR MEDIO DEL CUAL SE DESTITUYEN DEL CARGO Art. 2 cites DECRETO POR MEDIO DEL CUAL SE DESTITUYEN DEL CARGO Art. 131 (missing)"
}
theorem f_0059_ok : f_0059.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014, f_0015, f_0016, f_0017, f_0018, f_0019, f_0020, f_0021, f_0022, f_0023, f_0024, f_0025, f_0026, f_0027, f_0028, f_0029, f_0030, f_0031, f_0032, f_0033, f_0034, f_0035, f_0036, f_0037, f_0038, f_0039, f_0040, f_0041, f_0042, f_0043, f_0044, f_0045, f_0046, f_0047, f_0048, f_0049, f_0050, f_0051, f_0052, f_0053, f_0054, f_0055, f_0056, f_0057, f_0058, f_0059]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok, f_0015_ok, f_0016_ok, f_0017_ok, f_0018_ok, f_0019_ok, f_0020_ok, f_0021_ok, f_0022_ok, f_0023_ok, f_0024_ok, f_0025_ok, f_0026_ok, f_0027_ok, f_0028_ok, f_0029_ok, f_0030_ok, f_0031_ok, f_0032_ok, f_0033_ok, f_0034_ok, f_0035_ok, f_0036_ok, f_0037_ok, f_0038_ok, f_0039_ok, f_0040_ok, f_0041_ok, f_0042_ok, f_0043_ok, f_0044_ok, f_0045_ok, f_0046_ok, f_0047_ok, f_0048_ok, f_0049_ok, f_0050_ok, f_0051_ok, f_0052_ok, f_0053_ok, f_0054_ok, f_0055_ok, f_0056_ok, f_0057_ok, f_0058_ok, f_0059_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Judiciales
