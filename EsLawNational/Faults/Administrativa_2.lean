import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_2
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Tributaria_1

open EsLaw

namespace EsLawNational.Faults.Administrativa_2

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-64a77b0a3919",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_1, path := "", idx := none },
  words := "Art. 1 appears 19 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 1 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-55f5575baca3",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_2, path := "", idx := none },
  words := "Art. 2 appears 19 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 2 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-faa45d80aff2",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_3, path := "", idx := none },
  words := "Art. 3 appears 18 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 3 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-5726e0d12f4b",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_4, path := "", idx := none },
  words := "Art. 4 appears 16 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "4" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 4 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-66e920fabb80",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_5, path := "", idx := none },
  words := "Art. 5 appears 14 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "5" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 5 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-542d07041caa",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_6, path := "", idx := none },
  words := "Art. 6 appears 12 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "6" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 6 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-52b326f2a27f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_7, path := "", idx := none },
  words := "Art. 7 appears 12 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "7" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 7 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-cc8bd0b08225",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_8, path := "", idx := none },
  words := "Art. 8 appears 11 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "8" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 8 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-1be4910b00c3",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_9, path := "", idx := none },
  words := "Art. 9 appears 11 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "9" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 9 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-2c4d63a40285",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_10, path := "", idx := none },
  words := "Art. 10 appears 9 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "10" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 10 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-70f1a7bc5809",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_15, path := "", idx := none },
  words := "Art. 15 appears 7 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "15" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 15 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-c33c2067e610",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_18, path := "", idx := none },
  words := "Art. 18 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "18" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 18 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-d659822a8322",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_19, path := "", idx := none },
  words := "Art. 19 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "19" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 19 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-0997b76504f4",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_20, path := "", idx := none },
  words := "Art. 20 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "20" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 20 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-31c499e80141",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_21, path := "", idx := none },
  words := "Art. 21 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "21" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 21 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def f_0015 : Fault := {
  id := "sv-e4d5803b1960",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_22, path := "", idx := none },
  words := "Art. 22 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "22" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 22 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0015_ok : f_0015.ok = true := by decide

def f_0016 : Fault := {
  id := "sv-c56c0d5e7f20",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_23, path := "", idx := none },
  words := "Art. 23 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "23" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 23 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0016_ok : f_0016.ok = true := by decide

def f_0017 : Fault := {
  id := "sv-73fde8d2e1e3",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_24, path := "", idx := none },
  words := "Art. 24 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "24" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 24 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0017_ok : f_0017.ok = true := by decide

def f_0018 : Fault := {
  id := "sv-a481d767741e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_25, path := "", idx := none },
  words := "Art. 25 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "25" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 25 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0018_ok : f_0018.ok = true := by decide

def f_0019 : Fault := {
  id := "sv-7499e1dc3ce4",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_26, path := "", idx := none },
  words := "Art. 26 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "26" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 26 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0019_ok : f_0019.ok = true := by decide

def f_0020 : Fault := {
  id := "sv-1db8f597afee",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_27, path := "", idx := none },
  words := "Art. 27 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "27" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 27 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0020_ok : f_0020.ok = true := by decide

def f_0021 : Fault := {
  id := "sv-8caef8ad96e6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_28, path := "", idx := none },
  words := "Art. 28 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "28" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 28 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0021_ok : f_0021.ok = true := by decide

def f_0022 : Fault := {
  id := "sv-7f2c1cdecebd",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_29, path := "", idx := none },
  words := "Art. 29 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "29" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 29 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0022_ok : f_0022.ok = true := by decide

def f_0023 : Fault := {
  id := "sv-404657bf5b20",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_30, path := "", idx := none },
  words := "Art. 30 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "30" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 30 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0023_ok : f_0023.ok = true := by decide

def f_0024 : Fault := {
  id := "sv-f473f2a9d140",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_31, path := "", idx := none },
  words := "Art. 31 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "31" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 31 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0024_ok : f_0024.ok = true := by decide

def f_0025 : Fault := {
  id := "sv-1e286fb81a63",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_32, path := "", idx := none },
  words := "Art. 32 appears 4 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "32" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 32 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0025_ok : f_0025.ok = true := by decide

def f_0026 : Fault := {
  id := "sv-6413739bba22",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_33, path := "", idx := none },
  words := "Art. 33 appears 4 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "33" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 33 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0026_ok : f_0026.ok = true := by decide

def f_0027 : Fault := {
  id := "sv-184598ffcb3e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_38, path := "", idx := none },
  words := "Art. 38 appears 4 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "38" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 38 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0027_ok : f_0027.ok = true := by decide

def f_0028 : Fault := {
  id := "sv-01017ecd0f66",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_39, path := "", idx := none },
  words := "Art. 39 appears 4 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "39" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 39 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0028_ok : f_0028.ok = true := by decide

def f_0029 : Fault := {
  id := "sv-ca9e13ad342f",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_40, path := "", idx := none },
  words := "Art. 40 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "40" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 40 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0029_ok : f_0029.ok = true := by decide

def f_0030 : Fault := {
  id := "sv-7f3e306dd5f5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_41, path := "", idx := none },
  words := "Art. 41 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "41" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 41 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0030_ok : f_0030.ok = true := by decide

def f_0031 : Fault := {
  id := "sv-7d70e0a8baf6",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_42, path := "", idx := none },
  words := "Art. 42 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "42" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 42 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0031_ok : f_0031.ok = true := by decide

def f_0032 : Fault := {
  id := "sv-f7e062c41416",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_43, path := "", idx := none },
  words := "Art. 43 appears 2 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "43" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 43 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0032_ok : f_0032.ok = true := by decide

def f_0033 : Fault := {
  id := "sv-221841e904cc",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_11, path := "", idx := none },
  words := "Art. 11 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "11" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 11 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0033_ok : f_0033.ok = true := by decide

def f_0034 : Fault := {
  id := "sv-9a984c332574",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_12, path := "", idx := none },
  words := "Art. 12 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "12" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 12 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0034_ok : f_0034.ok = true := by decide

def f_0035 : Fault := {
  id := "sv-79b5eb14692d",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_13, path := "", idx := none },
  words := "Art. 13 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "13" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 13 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0035_ok : f_0035.ok = true := by decide

def f_0036 : Fault := {
  id := "sv-1df58a5ef1b0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_14, path := "", idx := none },
  words := "Art. 14 appears 6 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "14" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 14 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0036_ok : f_0036.ok = true := by decide

def f_0037 : Fault := {
  id := "sv-f693ae15df53",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_16, path := "", idx := none },
  words := "Art. 16 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "16" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 16 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0037_ok : f_0037.ok = true := by decide

def f_0038 : Fault := {
  id := "sv-6a7e2ca23f06",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_17, path := "", idx := none },
  words := "Art. 17 appears 5 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "17" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 17 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0038_ok : f_0038.ok = true := by decide

def f_0039 : Fault := {
  id := "sv-6559940a99b0",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_34, path := "", idx := none },
  words := "Art. 34 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "34" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 34 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0039_ok : f_0039.ok = true := by decide

def f_0040 : Fault := {
  id := "sv-99f499c09019",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_35, path := "", idx := none },
  words := "Art. 35 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "35" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 35 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0040_ok : f_0040.ok = true := by decide

def f_0041 : Fault := {
  id := "sv-0d9f23ebd930",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_36, path := "", idx := none },
  words := "Art. 36 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "36" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 36 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0041_ok : f_0041.ok = true := by decide

def f_0042 : Fault := {
  id := "sv-0a0e6044fe28",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559172.art_37, path := "", idx := none },
  words := "Art. 37 appears 3 times in DISPOSICIONES GENERALES DE PRESUPUESTOS",
  evidence := .duplicateBucketArt "37" EsLawNational.SV_559172.bindex,
  note := "Duplicate article Art. 37 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0042_ok : f_0042.ok = true := by decide

def f_0043 : Fault := {
  id := "sv-a280306c1f44",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559172.art_68, path := "", idx := none },
  words := "Art. 68 is followed by Art. 70; Art. 69 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559172.bindex "68" "69" "70",
  note := "Skipped Art. 69 between Art. 68 and Art. 70 in DISPOSICIONES GENERALES DE PRESUPUESTOS (SV_559172)"
}
theorem f_0043_ok : f_0043.ok = true := by decide

def f_0044 : Fault := {
  id := "sv-5fc58f5f1216",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_83, path := "", idx := none },
  words := "respecto establece el inciso 9 del Art. 66. La aceptación expresa por escrito de las personas o institucion",
  evidence := .inactive EsLawNational.SV_559172.art_66 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 83 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 66"
}
theorem f_0044_ok : f_0044.ok = true := by decide

def f_0045 : Fault := {
  id := "sv-4d55fa52fec7",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559172.art_90, path := "", idx := none },
  words := "No obstante lo dispuesto en el Art. 10-bis de la Ley de Asuetos, Vacaciones y Licencias de los Empleado",
  evidence := .notInBucket "10" EsLawNational.SV_559228.bindex,
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 90 cites LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 10 (missing)"
}
theorem f_0045_ok : f_0045.ok = true := by decide

def f_0046 : Fault := {
  id := "sv-f2f20f301806",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559172.art_92, path := "", idx := none },
  words := "e se refiere el inciso primero del Art. 12 de la Ley de Asuetos, Vacaciones y Licencias de los Empleados Pú",
  evidence := .notInBucket "12" EsLawNational.SV_559228.bindex,
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 92 cites LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 12 (missing)"
}
theorem f_0046_ok : f_0046.ok = true := by decide

def f_0047 : Fault := {
  id := "sv-34d7517d9330",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_113, path := "", idx := none },
  words := "extraordinarios, de conformidad al Art. 4º de la indicada ley. Asimismo, los referidos Inspectores de Cuar",
  evidence := .inactive EsLawNational.SV_559172.art_4 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 113 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 4"
}
theorem f_0047_ok : f_0047.ok = true := by decide

def f_0048 : Fault := {
  id := "sv-5f0039390975",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_113, path := "", idx := none },
  words := "ecido en los numerales 3) y 4) del Art. 2º de la citada ley. Igualmente se hacen extensivas al Servicio de",
  evidence := .inactive EsLawNational.SV_559172.art_2 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 113 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 2"
}
theorem f_0048_ok : f_0048.ok = true := by decide

def f_0049 : Fault := {
  id := "sv-0c5d93d9848c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559172.art_142, path := "", idx := none },
  words := "s deudos en el orden que señala el Art. 988 C. Para determinar la persona que deba firmar los documentos de",
  evidence := .notInBucket "988" EsLawNational.SV_559172.bindex,
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 142 cites DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 988 (missing)"
}
theorem f_0049_ok : f_0049.ok = true := by decide

def f_0050 : Fault := {
  id := "sv-df1eaaa2bea0",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559172.art_142, path := "", idx := none },
  words := "n y pago serán los que menciona el Art. 462 C., en el orden de preferencia establecida por esa disposición.",
  evidence := .notInBucket "462" EsLawNational.SV_558804.bindex,
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 142 cites CODIGO CIVIL Art. 462 (missing)"
}
theorem f_0050_ok : f_0050.ok = true := by decide

def f_0051 : Fault := {
  id := "sv-8c281181b1de",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_159, path := "", idx := none },
  words := "nformidad con lo establecido en el Art. 52 de las Disposiciones Generales. 2. La devolución del excedente e",
  evidence := .inactive EsLawNational.SV_559172.art_52 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 159 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 52"
}
theorem f_0051_ok : f_0051.ok = true := by decide

def f_0052 : Fault := {
  id := "sv-068e2d2bbc69",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_159, path := "", idx := none },
  words := "uciones Directas, que establece el Art. 93 de la Ley de Impuesto sobre la Renta, deberá constar en dichos l",
  evidence := .inactive EsLawNational.SV_559356.art_93 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 159 cites derogated LEY DE IMPUESTO SOBRE LA RENTA Art. 93"
}
theorem f_0052_ok : f_0052.ok = true := by decide

def f_0053 : Fault := {
  id := "sv-11d02aab22ff",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_15_dup2, path := "", idx := none },
  words := "o de resultado a que se refiere el Art. 2 de este Capítulo, al 31 de diciembre de cada Ejercicio Fiscal, m",
  evidence := .inactive EsLawNational.SV_559172.art_2 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 15 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 2"
}
theorem f_0053_ok : f_0053.ok = true := by decide

def f_0054 : Fault := {
  id := "sv-04e702958049",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_5_dup6, path := "", idx := none },
  words := "sos económicos a que se refiere el Art. 25, para gastos de Administración, las asignaciones de este Presupu",
  evidence := .inactive EsLawNational.SV_559172.art_25 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 5 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 25"
}
theorem f_0054_ok : f_0054.ok = true := by decide

def f_0055 : Fault := {
  id := "sv-82adc8c4d99f",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_3_dup8, path := "", idx := none },
  words := "Para efectos de aplicación del Art. 68 de las Disposiciones Generales para el Gobierno Central, el Cons",
  evidence := .inactive EsLawNational.SV_559172.art_68 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 3 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 68"
}
theorem f_0055_ok : f_0055.ok = true := by decide

def f_0056 : Fault := {
  id := "sv-189d1a123b70",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_3_dup15, path := "", idx := none },
  words := "n la forma que establece el citado Art. 44. 2. Los déficit temporales que no sean mayores del 4% de los gas",
  evidence := .inactive EsLawNational.SV_559172.art_44 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 3 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 44"
}
theorem f_0056_ok : f_0056.ok = true := by decide

def f_0057 : Fault := {
  id := "sv-7bef314156d7",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "lo determine la Junta Directiva. Art. 2.- Los pagos deberán hacerse por medio de cheques librados por el",
  evidence := .inactive EsLawNational.SV_559172.art_2 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 2"
}
theorem f_0057_ok : f_0057.ok = true := by decide

def f_0058 : Fault := {
  id := "sv-0a9e61c3d1bb",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "Ejecutivo, o del Gerente General. Art. 3.- El Comité Ejecutivo queda facultado para conceder anticipos ha",
  evidence := .inactive EsLawNational.SV_559172.art_3 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 3"
}
theorem f_0058_ok : f_0058.ok = true := by decide

def f_0059 : Fault := {
  id := "sv-fa8b716fc562",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "réstamos Directos Obtenidos\" y . Art. 9.- Asimismo la asignación , se tendrá por legalmente reforzada c",
  evidence := .inactive EsLawNational.SV_559172.art_9 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 9"
}
theorem f_0059_ok : f_0059.ok = true := by decide

def f_0060 : Fault := {
  id := "sv-03be784fea15",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "Corte de Cuentas de la República. Art. 10.- El superávit o existencia real al 31 de diciembre de cada ejer",
  evidence := .inactive EsLawNational.SV_559172.art_10 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 10"
}
theorem f_0060_ok : f_0060.ok = true := by decide

def f_0061 : Fault := {
  id := "sv-f9c5d4a52633",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "Corte de Cuentas de la República. Art. 5.- El Consejo Directivo determinará por medio de acuerdo, el hora",
  evidence := .inactive EsLawNational.SV_559172.art_5 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 5"
}
theorem f_0061_ok : f_0061.ok = true := by decide

def f_0062 : Fault := {
  id := "sv-600ed5239a3e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "Corte de Cuentas de la República. Art. 6.- Los empleados del Instituto prestarán sus servicios en tiempos",
  evidence := .inactive EsLawNational.SV_559172.art_6 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 6"
}
theorem f_0062_ok : f_0062.ok = true := by decide

def f_0063 : Fault := {
  id := "sv-edfcd5181f98",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "resentes Disposiciones Generales. Art. 7.- La asignación presupuestaria de la parte Egresos, se tendrá",
  evidence := .inactive EsLawNational.SV_559172.art_7 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 7"
}
theorem f_0063_ok : f_0063.ok = true := by decide

def f_0064 : Fault := {
  id := "sv-e44ee2adaea3",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "Central destinados para este fin. Art. 8.- Las variaciones de peso en las existencias de géneros almacena",
  evidence := .inactive EsLawNational.SV_559172.art_8 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 8"
}
theorem f_0064_ok : f_0064.ok = true := by decide

def f_0065 : Fault := {
  id := "sv-ad35c8654480",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "arán sujetos a lo que establece el Art. 68 de las presentes Disposiciones. Art. 4.- La Junta de Gobierno n",
  evidence := .inactive EsLawNational.SV_559172.art_68 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 68"
}
theorem f_0065_ok : f_0065.ok = true := by decide

def f_0066 : Fault := {
  id := "sv-540742552c7c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "8 de las presentes Disposiciones. Art. 4.- La Junta de Gobierno normará de acuerdo a las Leyes Laborales",
  evidence := .inactive EsLawNational.SV_559172.art_4 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 4"
}
theorem f_0066_ok : f_0066.ok = true := by decide

def f_0067 : Fault := {
  id := "sv-b30998c6fb9e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "al Presupuesto de Funcionamiento. Art. 15.- Se faculta a los ordenadores de pago para autorizar la devoluc",
  evidence := .inactive EsLawNational.SV_559172.art_15 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 15"
}
theorem f_0067_ok : f_0067.ok = true := by decide

def f_0068 : Fault := {
  id := "sv-7bef314156d7",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559172.art_42_dup3, path := "", idx := none },
  words := "o establecido en el literal b) del Art. 2 de las presente Disposiciones. Para fines de los programas de in",
  evidence := .inactive EsLawNational.SV_559172.art_2 "",
  note := "DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 42 cites derogated DISPOSICIONES GENERALES DE PRESUPUESTOS Art. 2"
}
theorem f_0068_ok : f_0068.ok = true := by decide

def f_0069 : Fault := {
  id := "sv-4a9daa10a138",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559185.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559185.bindex,
  note := "Duplicate article Art. 1 in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS (SV_559185)"
}
theorem f_0069_ok : f_0069.ok = true := by decide

def f_0070 : Fault := {
  id := "sv-5e01f4b5399c",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559185.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559185.bindex,
  note := "Duplicate article Art. 2 in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS (SV_559185)"
}
theorem f_0070_ok : f_0070.ok = true := by decide

def f_0071 : Fault := {
  id := "sv-4a07ebc54206",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559185.art_3, path := "", idx := none },
  words := "Art. 3 appears 2 times in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS",
  evidence := .duplicateBucketArt "3" EsLawNational.SV_559185.bindex,
  note := "Duplicate article Art. 3 in DISPOSICIONES SOBRE EMBARGABILIDAD DE SUELDOS DE LOS EMPLEADOS PUBLICOS (MEDIDAS (SV_559185)"
}
theorem f_0071_ok : f_0071.ok = true := by decide

def f_0072 : Fault := {
  id := "sv-1fce885f2c23",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559228.art_10_BIS, path := "", idx := none },
  words := "un mes en cada ocasión. (3) (20) Art. 11º Las licencias por los motivos a que se refiere el numeral 7 del",
  evidence := .notInBucket "11" EsLawNational.SV_559228.bindex,
  note := "LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 10-BIS cites LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 11 (missing)"
}
theorem f_0072_ok : f_0072.ok = true := by decide

def f_0073 : Fault := {
  id := "sv-766bada5d63d",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559228.art_10_BIS, path := "", idx := none },
  words := "a que se refiere el numeral 7 del Art. 5º, se concederán a discreción del jefe respectivo servicio, y no",
  evidence := .notInBucket "5" EsLawNational.SV_559228.bindex,
  note := "LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 10-BIS cites LEY DE ASUETOS, VACACIONES Y LICENCIAS DE LOS EMPL Art. 5 (missing)"
}
theorem f_0073_ok : f_0073.ok = true := by decide

def f_0074 : Fault := {
  id := "sv-908379cdb2d1",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559297.art_27, path := "", idx := none },
  words := "Art. 27 is followed by Art. 29; Art. 28 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559297.bindex "27" "28" "29",
  note := "Skipped Art. 28 between Art. 27 and Art. 29 in LEY DE DESARROLLO DE LA COMUNIDAD (SV_559297)"
}
theorem f_0074_ok : f_0074.ok = true := by decide

def f_0075 : Fault := {
  id := "sv-948bf3809180",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559297.art_27, path := "", idx := none },
  words := "ación con las Autoridades Locales Art. 28, Para el mejor cumplimiento de sus funciones las asociaciones de",
  evidence := .notInBucket "28" EsLawNational.SV_559297.bindex,
  note := "LEY DE DESARROLLO DE LA COMUNIDAD Art. 27 cites LEY DE DESARROLLO DE LA COMUNIDAD Art. 28 (missing)"
}
theorem f_0075_ok : f_0075.ok = true := by decide

def f_0076 : Fault := {
  id := "sv-9391dcd3ea94",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559302.art_8, path := "", idx := none },
  words := "e conformidad a lo prescrito en el Artículo 149, números 3 y 4, de las Disposiciones Generales del Presupuesto.",
  evidence := .notInBucket "149" EsLawNational.SV_559302.bindex,
  note := "LEY DE DISOLUCION Y LIQUIDACION DEL FONDO DE GARAN Art. 8 cites LEY DE DISOLUCION Y LIQUIDACION DEL FONDO DE GARAN Art. 149 (missing)"
}
theorem f_0076_ok : f_0076.ok = true := by decide

def f_0077 : Fault := {
  id := "sv-1a11e370c1f5",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559318.art_9, path := "", idx := none },
  words := "Art. 9 is followed by Art. 11; Art. 10 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559318.bindex "9" "10" "11",
  note := "Skipped Art. 10 between Art. 9 and Art. 11 in LEY DE EMISION DE BONOS PARA 1999 (SV_559318)"
}
theorem f_0077_ok : f_0077.ok = true := by decide

def f_0078 : Fault := {
  id := "sv-0b813ba90339",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559318.art_9, path := "", idx := none },
  words := "edención. BENEFICIO DE LOS BONOS Art. 10 Los bonos que serán emitidos conforme al presente decreto gozará",
  evidence := .notInBucket "10" EsLawNational.SV_559318.bindex,
  note := "LEY DE EMISION DE BONOS PARA 1999 Art. 9 cites LEY DE EMISION DE BONOS PARA 1999 Art. 10 (missing)"
}
theorem f_0078_ok : f_0078.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014, f_0015, f_0016, f_0017, f_0018, f_0019, f_0020, f_0021, f_0022, f_0023, f_0024, f_0025, f_0026, f_0027, f_0028, f_0029, f_0030, f_0031, f_0032, f_0033, f_0034, f_0035, f_0036, f_0037, f_0038, f_0039, f_0040, f_0041, f_0042, f_0043, f_0044, f_0045, f_0046, f_0047, f_0048, f_0049, f_0050, f_0051, f_0052, f_0053, f_0054, f_0055, f_0056, f_0057, f_0058, f_0059, f_0060, f_0061, f_0062, f_0063, f_0064, f_0065, f_0066, f_0067, f_0068, f_0069, f_0070, f_0071, f_0072, f_0073, f_0074, f_0075, f_0076, f_0077, f_0078]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok, f_0015_ok, f_0016_ok, f_0017_ok, f_0018_ok, f_0019_ok, f_0020_ok, f_0021_ok, f_0022_ok, f_0023_ok, f_0024_ok, f_0025_ok, f_0026_ok, f_0027_ok, f_0028_ok, f_0029_ok, f_0030_ok, f_0031_ok, f_0032_ok, f_0033_ok, f_0034_ok, f_0035_ok, f_0036_ok, f_0037_ok, f_0038_ok, f_0039_ok, f_0040_ok, f_0041_ok, f_0042_ok, f_0043_ok, f_0044_ok, f_0045_ok, f_0046_ok, f_0047_ok, f_0048_ok, f_0049_ok, f_0050_ok, f_0051_ok, f_0052_ok, f_0053_ok, f_0054_ok, f_0055_ok, f_0056_ok, f_0057_ok, f_0058_ok, f_0059_ok, f_0060_ok, f_0061_ok, f_0062_ok, f_0063_ok, f_0064_ok, f_0065_ok, f_0066_ok, f_0067_ok, f_0068_ok, f_0069_ok, f_0070_ok, f_0071_ok, f_0072_ok, f_0073_ok, f_0074_ok, f_0075_ok, f_0076_ok, f_0077_ok, f_0078_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Administrativa_2
