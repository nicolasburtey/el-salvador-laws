import EsLaw.Kernel.Fault
import EsLaw.Structure

/-! # Kernel-Proved Structural Faults in El Salvador Banking & Financial Law -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace EsLaw.Faults.Mechanical

def f_000 : Fault := {
  id := "es-fb9120b8bc11",
  kind := .duplicateArticle,
  site := { art := EsLaw.LESFGD.art_13, path := "", idx := none },
  words := "Art. 13 appears 2 times in LESFGD",
  evidence := .duplicateArt "13" EsLaw.LESFGD.index,
  note := "Duplicate article designation Art. 13 in Ley de Estabilidad y Garantia de Depositos"
}
theorem f_000_ok : f_000.ok = true := by decide

def f_001 : Fault := {
  id := "es-46e51389f16f",
  kind := .articleGap,
  site := { art := EsLaw.LESFGD.art_112, path := "", idx := none },
  words := "Art. 112 is followed by Art. 114; Art. 113 is missing",
  evidence := .artGap EsLaw.LESFGD.index "112" "113" "114",
  note := "Skipped article number Art. 113 between Art. 112 and Art. 114 in Ley de Estabilidad y Garantia de Depositos"
}
theorem f_001_ok : f_001.ok = true := by decide

def f_002 : Fault := {
  id := "es-f4ba1d4d05cd",
  kind := .subdivisionGap,
  site := { art := EsLaw.LRSIHC.art_19, path := "", idx := none },
  words := "Art. 19 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLaw.LRSIHC.art_19 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in LRSIHC/19"
}
theorem f_002_ok : f_002.ok = true := by decide

def f_003 : Fault := {
  id := "es-18d1a726f23b",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_37, path := "", idx := none },
  words := "A DEL BANCO, A QUE SE REFIEREN LOS ARTÍCULOS 43 Y 86 DE LA PRESENTE LEY, SE REQUERIRÁ AUTORIZACIÓN PREVIA DE LA SUPER",
  evidence := .inactive EsLaw.LB.art_86 "",
  note := "LB/37 cites LB Art. 86, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_003_ok : f_003.ok = true := by decide

def f_004 : Fault := {
  id := "es-7ba74dcf0a25",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_40, path := "", idx := none },
  words := "Sin perjuicio de lo previsto en el Artículo 76 de esta Ley, si como consecuencia de la aplicación de lo estable",
  evidence := .inactive EsLaw.LB.art_76 "",
  note := "LB/40 cites LB Art. 76, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_004_ok : f_004.ok = true := by decide

def f_005 : Fault := {
  id := "es-5e1f77801daf",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_41, path := "", idx := none },
  words := "CONVERTIBLES EN ACCIONES, SEGÚN EL ARTÍCULO 86 DE ESTA LEY, LOS CUALES SE PONDERARÁN POR EL CIENTO POR CIENTO;",
  evidence := .inactive EsLaw.LB.art_86 "",
  note := "LB/41 cites LB Art. 86, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_005_ok : f_005.ok = true := by decide

def f_006 : Fault := {
  id := "es-1c4af8f6d04d",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_116, path := "", idx := none },
  words := "DE ACUERDO A LO ESTABLECIDO EN EL ARTÍCULO 77 DE ESTA LEY. (3) Las transferencias de acciones aprobadas por la",
  evidence := .inactive EsLaw.LB.art_77 "",
  note := "LB/116 cites LB Art. 77, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_006_ok : f_006.ok = true := by decide

def f_007 : Fault := {
  id := "es-c0f3d7aa6fb4",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_121, path := "", idx := none },
  words := "ANTES DEL BANCO, DE CONFORMIDAD AL ARTÍCULO 92 DE ESTA LEY. LA APLICACIÓN DE ESTA NORMA MANTENDRÁ INALTERADA LA",
  evidence := .inactive EsLaw.LB.art_92 "",
  note := "LB/121 cites LB Art. 92, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_007_ok : f_007.ok = true := by decide

def f_008 : Fault := {
  id := "es-4c1e9701831b",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_121, path := "", idx := none },
  words := "LA PRELACIÓN DE PAGOS FIJADA EN EL ARTÍCULO 112-A DE ESTA LEY. (3) Prohibición a Bancos Controladores",
  evidence := .inactive EsLaw.LB.art_112_A "",
  note := "LB/121 cites LB Art. 112-A, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_008_ok : f_008.ok = true := by decide

def f_009 : Fault := {
  id := "es-cbb64ead5f1c",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_126, path := "", idx := none },
  words := ", SALVO LOS CASOS PREVISTOS EN LOS ARTÍCULOS 86 Y 121, LITERAL c) DE ESTA LEY. (3) CAPÍTULO IV SOLVENCIA Y OTROS REQUE",
  evidence := .inactive EsLaw.LB.art_86 "",
  note := "LB/126 cites LB Art. 86, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_009_ok : f_009.ok = true := by decide

def f_010 : Fault := {
  id := "es-94aaa39e89b8",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_190, path := "", idx := none },
  words := "AN EN LOS CASOS QUE CONTEMPLAN LOS ARTÍCULOS 23, 24, 71 Y 86 DE ESTA LEY. (3) Estipulaciones que se Consideran no Escritas",
  evidence := .inactive EsLaw.LB.art_86 "",
  note := "LB/190 cites LB Art. 86, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_010_ok : f_010.ok = true := by decide

def f_011 : Fault := {
  id := "es-8e9728cfe052",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_248, path := "", idx := none },
  words := "ITERAL j) DEL ARTÍCULO 56 Y EN LOS ARTÍCULOS 112-A Y 167 DE LA PRESENTE LEY SE HARÁ DURANTE EL MES DE ENERO DEL AÑO QUE C",
  evidence := .inactive EsLaw.LB.art_112_A "",
  note := "LB/248 cites LB Art. 112-A, which is derogated (LESFGD Art. 120 (deroga Título Cuarto de la Ley de Bancos))"
}
theorem f_011_ok : f_011.ok = true := by decide

def f_012 : Fault := {
  id := "es-0b49a6002026",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_248, path := "", idx := none },
  words := "ITERAL j) DEL ARTÍCULO 56 Y EN LOS ARTÍCULOS 112-A Y 167 DE LA PRESENTE LEY SE HARÁ DURANTE EL MES DE ENERO DEL AÑO QUE C",
  evidence := .inactive EsLaw.LB.art_167 "",
  note := "LB/248 cites LB Art. 167, which is derogated (LESFGD Art. 120 (deroga Título Sexto de la Ley de Bancos))"
}
theorem f_012_ok : f_012.ok = true := by decide

def f_013 : Fault := {
  id := "es-f8f5ddfdc4c1",
  kind := .refToDerogated,
  site := { art := EsLaw.LB.art_252, path := "", idx := none },
  words := "a que se refiere el literal a) del Artículo 155 de la presente Ley, mediante cinco cuotas de cincuenta millones",
  evidence := .inactive EsLaw.LB.art_155 "",
  note := "LB/252 cites LB Art. 155, which is derogated (LESFGD Art. 120 (deroga Título Sexto de la Ley de Bancos))"
}
theorem f_013_ok : f_013.ok = true := by decide

def f_014 : Fault := {
  id := "es-cd4dffa5f979",
  kind := .refToDerogated,
  site := { art := EsLaw.LBCSAC.art_161, path := "", idx := none },
  words := "RRO Y CRÉDITO LO ESTABLECIDO EN EL ARTÍCULO 58 DE ESTA LEY. b) LAS SOCIEDADES DE AHORRO Y CRÉDITO NO PODRÁN C",
  evidence := .inactive EsLaw.LBCSAC.art_58 "",
  note := "LBCSAC/161 cites LBCSAC Art. 58, which is derogated (Explicitly marked DEROGADO in official text)"
}
theorem f_014_ok : f_014.ok = true := by decide

def f_015 : Fault := {
  id := "es-dd21d45e6f1c",
  kind := .refToDerogated,
  site := { art := EsLaw.LBI.art_71, path := "", idx := none },
  words := "ente ley, les serán aplicables los artículos 23, 24, 35, 39, 55, 56, 61, 62, 71, 72, 130, 133, 200, 212, 231, 232, 233, 234 y 238 de Ley de Bancos en lo que no contravengan esta ley, ni la natur",
  evidence := .inactive EsLaw.LB.art_238 "",
  note := "LBI/71 cites LB Art. 238, which is derogated (Explicitly marked DEROGADO in official text)"
}
theorem f_015_ok : f_015.ok = true := by decide

def f_016 : Fault := {
  id := "es-31636c9bc0b6",
  kind := .refToDerogated,
  site := { art := EsLaw.LESFGD.art_115, path := "", idx := none },
  words := "rando que la prima actual según el artículo 169 de la Ley de Bancos es del cero punto diez por ciento, se harán",
  evidence := .inactive EsLaw.LB.art_169 "",
  note := "LESFGD/115 cites LB Art. 169, which is derogated (LESFGD Art. 120 (deroga Título Sexto de la Ley de Bancos))"
}
theorem f_016_ok : f_016.ok = true := by decide

def f_017 : Fault := {
  id := "es-1f146fda2637",
  kind := .refToDerogated,
  site := { art := EsLaw.LFI.art_125, path := "", idx := none },
  words := "en los términos establecidos en el artículo 113-A de la Ley del Mercado de Valores, ya sea que se encuentren o no",
  evidence := .inactive EsLaw.LMV.art_113_A "",
  note := "LFI/125 cites LMV Art. 113-A, which is derogated (Explicitly marked DEROGADO in official text)"
}
theorem f_017_ok : f_017.ok = true := by decide

def f_018 : Fault := {
  id := "es-b2fc825945b7",
  kind := .refToDerogated,
  site := { art := EsLaw.LFI.art_125, path := "", idx := none },
  words := ", no obstante lo establecido en el artículo 113-B, de la Ley del Mercado de Valores, si los límites previstos en l",
  evidence := .inactive EsLaw.LMV.art_113_B "",
  note := "LFI/125 cites LMV Art. 113-B, which is derogated (Explicitly marked DEROGADO in official text)"
}
theorem f_018_ok : f_018.ok = true := by decide

def f_019 : Fault := {
  id := "es-2f9a5c519b3a",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_206, path := "", idx := none },
  words := "es de crédito, a que se refiere el artículo 7, son las que ofrecen y prestan los siguientes servicios: I) Teso",
  evidence := .notInLaw "7" EsLaw.LICOA.index,
  note := "LICOA/206 cites LICOA Art. 7, which does not exist in LICOA"
}
theorem f_019_ok : f_019.ok = true := by decide

def f_020 : Fault := {
  id := "es-6f4993abb00b",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_206, path := "", idx := none },
  words := "perjuicio de lo establecido en el Art. 177 de esta Ley; II) Guarda y custodia de mercancías en almacenes ge",
  evidence := .notInLaw "177" EsLaw.LICOA.index,
  note := "LICOA/206 cites LICOA Art. 177, which does not exist in LICOA"
}
theorem f_020_ok : f_020.ok = true := by decide

def f_021 : Fault := {
  id := "es-34ba5feecc4d",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_206, path := "", idx := none },
  words := "perjuicio de lo establecido en el Art. 178 de esta Ley; III) Transacción de negocios y registro de operacio",
  evidence := .notInLaw "178" EsLaw.LICOA.index,
  note := "LICOA/206 cites LICOA Art. 178, which does not exist in LICOA"
}
theorem f_021_ok : f_021.ok = true := by decide

def f_022 : Fault := {
  id := "es-e2f4603a3d32",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_211, path := "", idx := none },
  words := "ederá en la forma que prescribe el artículo 45 para el caso de deficiencias de capital de la instituciones de c",
  evidence := .notInLaw "45" EsLaw.LICOA.index,
  note := "LICOA/211 cites LICOA Art. 45, which does not exist in LICOA"
}
theorem f_022_ok : f_022.ok = true := by decide

def f_023 : Fault := {
  id := "es-c5a55426dbda",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_233, path := "", idx := none },
  words := "Lo dispuesto en el Artículo 184 de esta Ley, se aplicará a los intereses, tasas y comisiones, qu",
  evidence := .notInLaw "184" EsLaw.LICOA.index,
  note := "LICOA/233 cites LICOA Art. 184, which does not exist in LICOA"
}
theorem f_023_ok : f_023.ok = true := by decide

def f_024 : Fault := {
  id := "es-e9dd49567f81",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_234, path := "", idx := none },
  words := "y disposiciones que establecen los artículos 198, 199 y 200 de esta Ley en cuanto se refieren a las instituciones de crédito",
  evidence := .notInLaw "198" EsLaw.LICOA.index,
  note := "LICOA/234 cites LICOA Art. 198, which does not exist in LICOA"
}
theorem f_024_ok : f_024.ok = true := by decide

def f_025 : Fault := {
  id := "es-e7068266c8b0",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_234, path := "", idx := none },
  words := "y disposiciones que establecen los artículos 198, 199 y 200 de esta Ley en cuanto se refieren a las instituciones de crédito",
  evidence := .notInLaw "199" EsLaw.LICOA.index,
  note := "LICOA/234 cites LICOA Art. 199, which does not exist in LICOA"
}
theorem f_025_ok : f_025.ok = true := by decide

def f_026 : Fault := {
  id := "es-aabc8c55cb2c",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_234, path := "", idx := none },
  words := "y disposiciones que establecen los artículos 198, 199 y 200 de esta Ley en cuanto se refieren a las instituciones de crédito",
  evidence := .notInLaw "200" EsLaw.LICOA.index,
  note := "LICOA/234 cites LICOA Art. 200, which does not exist in LICOA"
}
theorem f_026_ok : f_026.ok = true := by decide

def f_027 : Fault := {
  id := "es-6a20eacc96c8",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "194" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 194, which does not exist in LICOA"
}
theorem f_027_ok : f_027.ok = true := by decide

def f_028 : Fault := {
  id := "es-391ce592d74d",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "195" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 195, which does not exist in LICOA"
}
theorem f_028_ok : f_028.ok = true := by decide

def f_029 : Fault := {
  id := "es-6b9a97a93373",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "196" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 196, which does not exist in LICOA"
}
theorem f_029_ok : f_029.ok = true := by decide

def f_030 : Fault := {
  id := "es-6582cf0980c1",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "202" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 202, which does not exist in LICOA"
}
theorem f_030_ok : f_030.ok = true := by decide

def f_031 : Fault := {
  id := "es-fabb3c449e8c",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "203" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 203, which does not exist in LICOA"
}
theorem f_031_ok : f_031.ok = true := by decide

def f_032 : Fault := {
  id := "es-00de7aea1781",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "204" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 204, which does not exist in LICOA"
}
theorem f_032_ok : f_032.ok = true := by decide

def f_033 : Fault := {
  id := "es-198d39dd18a8",
  kind := .danglingRef,
  site := { art := EsLaw.LICOA.art_235, path := "", idx := none },
  words := "Las disposiciones de los artículos 194, 195, 196, 202, 203, 204 y 205 de esta Ley con respecto a las instituciones de crédito, serán i",
  evidence := .notInLaw "205" EsLaw.LICOA.index,
  note := "LICOA/235 cites LICOA Art. 205, which does not exist in LICOA"
}
theorem f_033_ok : f_033.ok = true := by decide

def f_034 : Fault := {
  id := "es-a4012455ac69",
  kind := .refToDerogated,
  site := { art := EsLaw.LOBCR.art_3, path := "", idx := none },
  words := "la delegación a que se refiere el Art. 35 de la presente Ley; b) Mantener la estabilidad del valor inter",
  evidence := .inactive EsLaw.LOBCR.art_35 "",
  note := "LOBCR/3 cites LOBCR Art. 35, which is derogated (Explicitly marked DEROGADO in official text)"
}
theorem f_034_ok : f_034.ok = true := by decide

def f_035 : Fault := {
  id := "es-7c41cded6d92",
  kind := .refToDerogated,
  site := { art := EsLaw.LOBCR.art_51, path := "", idx := none },
  words := "LOS PROPÓSITOS ESTABLECIDOS EN EL ART. 179 DE LA LEY DE BANCOS. EL BANCO NO PODRÁ OTORGAR CRÉDITOS, AVALES",
  evidence := .inactive EsLaw.LB.art_179 "",
  note := "LOBCR/51 cites LB Art. 179, which is derogated (LESFGD Art. 120 (deroga Título Sexto de la Ley de Bancos))"
}
theorem f_035_ok : f_035.ok = true := by decide

def f_036 : Fault := {
  id := "es-2b25b1c6763f",
  kind := .danglingRef,
  site := { art := EsLaw.LOBCR.art_97, path := "", idx := none },
  words := "ue se señalan en el literal a) del Art. 76, aún cuando no se hubiese materializado la consolidación de las",
  evidence := .missingSub EsLaw.LOBCR.art_76 "lit:a",
  note := "LOBCR/97 cites lit:a of LOBCR Art. 76, which is not present in LOBCR Art. 76"
}
theorem f_036_ok : f_036.ok = true := by decide

def f_037 : Fault := {
  id := "es-e1967f53b236",
  kind := .danglingRef,
  site := { art := EsLaw.LOBCR.art_99, path := "", idx := none },
  words := "dez señalados en el literal b) del artículo 76 de la presente Ley no se aplicarán por el lapso de un año, conta",
  evidence := .missingSub EsLaw.LOBCR.art_76 "lit:b",
  note := "LOBCR/99 cites lit:b of LOBCR Art. 76, which is not present in LOBCR Art. 76"
}
theorem f_037_ok : f_037.ok = true := by decide

def faults : List Fault := [f_000, f_001, f_002, f_003, f_004, f_005, f_006, f_007, f_008, f_009, f_010, f_011, f_012, f_013, f_014, f_015, f_016, f_017, f_018, f_019, f_020, f_021, f_022, f_023, f_024, f_025, f_026, f_027, f_028, f_029, f_030, f_031, f_032, f_033, f_034, f_035, f_036, f_037]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_000_ok, f_001_ok, f_002_ok, f_003_ok, f_004_ok, f_005_ok, f_006_ok, f_007_ok, f_008_ok, f_009_ok, f_010_ok, f_011_ok, f_012_ok, f_013_ok, f_014_ok, f_015_ok, f_016_ok, f_017_ok, f_018_ok, f_019_ok, f_020_ok, f_021_ok, f_022_ok, f_023_ok, f_024_ok, f_025_ok, f_026_ok, f_027_ok, f_028_ok, f_029_ok, f_030_ok, f_031_ok, f_032_ok, f_033_ok, f_034_ok, f_035_ok, f_036_ok, f_037_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLaw.Faults.Mechanical
