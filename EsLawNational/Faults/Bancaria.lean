import EsLaw.Kernel.Fault
import EsLawNational.Laws.Bancaria

open EsLaw

namespace EsLawNational.Faults.Bancaria

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-cf9f10092e16",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559232.art_248, path := "", idx := none },
  words := "Art. 248 is followed by Art. 250; Art. 249 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559232.bindex "248" "249" "250",
  note := "Skipped Art. 249 between Art. 248 and Art. 250 in LEY DE BANCOS (SV_559232)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-aa827ca41854",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_13, path := "", idx := none },
  words := "libre, excepto lo dispuesto en los Artículos 10, 11, 12 y 125 de esta Ley. Informe sobre las Transferencias de Acciones",
  evidence := .inactive EsLawNational.SV_559232.art_10 "",
  note := "LEY DE BANCOS Art. 13 cites derogated LEY DE BANCOS Art. 10"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-301f3463f1b4",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_37, path := "", idx := none },
  words := "a del banco, a que se refieren los Artículos 43 y 86 de la presente Ley, se requerirá autorización previa de la Super",
  evidence := .inactive EsLawNational.SV_559232.art_86 "",
  note := "LEY DE BANCOS Art. 37 cites derogated LEY DE BANCOS Art. 86"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-c9e006a1cb36",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_40, path := "", idx := none },
  words := "Sin perjuicio de lo previsto en el Artículo 76 de esta Ley, si como consecuencia de la aplicación de lo estable",
  evidence := .inactive EsLawNational.SV_559232.art_76 "",
  note := "LEY DE BANCOS Art. 40 cites derogated LEY DE BANCOS Art. 76"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-57dde387301e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_41, path := "", idx := none },
  words := "convertibles en acciones, según el Artículo 86 de esta Ley, los cuales se ponderarán por el ciento por ciento;",
  evidence := .inactive EsLawNational.SV_559232.art_86 "",
  note := "LEY DE BANCOS Art. 41 cites derogated LEY DE BANCOS Art. 86"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-31e85f284165",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_116, path := "", idx := none },
  words := "de acuerdo a lo establecido en el Artículo 77 de esta Ley. (3) Las transferencias de acciones aprobadas por la",
  evidence := .inactive EsLawNational.SV_559232.art_77 "",
  note := "LEY DE BANCOS Art. 116 cites derogated LEY DE BANCOS Art. 77"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-5c307ec9cafe",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_121, path := "", idx := none },
  words := "antes del banco, de conformidad al Artículo 92 de esta Ley. La aplicación de esta norma mantendrá inalterada la",
  evidence := .inactive EsLawNational.SV_559232.art_92 "",
  note := "LEY DE BANCOS Art. 121 cites derogated LEY DE BANCOS Art. 92"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-94cf6d2aff9a",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_121, path := "", idx := none },
  words := "la prelación de pagos fijada en el Artículo 112-A de esta Ley. (3) Prohibición a Bancos Controladores",
  evidence := .inactive EsLawNational.SV_559232.art_112_A "",
  note := "LEY DE BANCOS Art. 121 cites derogated LEY DE BANCOS Art. 112-A"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-1cc5c8078de7",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_126, path := "", idx := none },
  words := ", salvo los casos previstos en los Artículos 86 y 121, literal c) de esta Ley. (3) CAPÍTULO IV SOLVENCIA Y OTROS REQU",
  evidence := .inactive EsLawNational.SV_559232.art_86 "",
  note := "LEY DE BANCOS Art. 126 cites derogated LEY DE BANCOS Art. 86"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-99e46d4aa07b",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_189, path := "", idx := none },
  words := "racción a las disposiciones de los Artículos 10, 11 y 12 de esta Ley, serán suspendidas en el ejercicio del derecho a vot",
  evidence := .inactive EsLawNational.SV_559232.art_10 "",
  note := "LEY DE BANCOS Art. 189 cites derogated LEY DE BANCOS Art. 10"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-0d6b2072738c",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_190, path := "", idx := none },
  words := "an en los casos que contemplan los Artículos 23, 24, 71 y 86 de esta Ley. (3) Estipulaciones que se Consideran no Escritas",
  evidence := .inactive EsLawNational.SV_559232.art_86 "",
  note := "LEY DE BANCOS Art. 190 cites derogated LEY DE BANCOS Art. 86"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-a69f2b6049d5",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_248, path := "", idx := none },
  words := "iteral j) del Artículo 56 y en los Artículos 112A y 167 de la presente Ley se hará durante el mes de enero del añ",
  evidence := .inactive EsLawNational.SV_559232.art_112 "",
  note := "LEY DE BANCOS Art. 248 cites derogated LEY DE BANCOS Art. 112"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-42fc2a9ec6e8",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559232.art_248, path := "", idx := none },
  words := "r de la última actualización. (3) Art. 249 En un plazo de ciento ochenta días, contado a partir de la vigen",
  evidence := .notInBucket "249" EsLawNational.SV_559232.bindex,
  note := "LEY DE BANCOS Art. 248 cites LEY DE BANCOS Art. 249 (missing)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-de72f7b25bd1",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559232.art_252, path := "", idx := none },
  words := "te a que se refiere literal a) del Artículo 155 de la presente Ley, mediante cinco cuotas de cincuenta millones",
  evidence := .inactive EsLawNational.SV_559232.art_155 "",
  note := "LEY DE BANCOS Art. 252 cites derogated LEY DE BANCOS Art. 155"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-07d42451ac0a",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559233.art_157, path := "", idx := none },
  words := "de las acciones contemplado en el artículo 10 de la Ley de Bancos, a las fundaciones y asociaciones extranjera",
  evidence := .inactive EsLawNational.SV_559232.art_10 "",
  note := "LEY DE BANCOS COOPERATIVOS Y SOCIEDADES DE AHORRO  Art. 157 cites derogated LEY DE BANCOS Art. 10"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def f_0015 : Fault := {
  id := "sv-11fae54d6ded",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559233.art_161, path := "", idx := none },
  words := "rro y crédito lo establecido en el artículo 58 de esta Ley. (6) b) Las sociedades de ahorro y crédito no podr",
  evidence := .inactive EsLawNational.SV_559233.art_58 "",
  note := "LEY DE BANCOS COOPERATIVOS Y SOCIEDADES DE AHORRO  Art. 161 cites derogated LEY DE BANCOS COOPERATIVOS Y SOCIEDADES DE AHORRO  Art. 58"
}
theorem f_0015_ok : f_0015.ok = true := by decide

def f_0016 : Fault := {
  id := "sv-0d5a754c9072",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559521.art_52, path := "", idx := none },
  words := "Códigos Civil y de Comercio, en el Artículo 122 de la Ley del Banco Hipotecario de El Salvador y en las demás le",
  evidence := .inactive EsLawNational.SV_559522.art_122 "",
  note := "LEY DEL BANCO DE FOMENTO AGROPECUARIO Art. 52 cites derogated LEY DEL BANCO HIPOTECARIO DE EL SALVADOR Art. 122"
}
theorem f_0016_ok : f_0016.ok = true := by decide

def f_0017 : Fault := {
  id := "sv-4ee363fb084a",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559521.art_65, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 638 Pr; 6º) No podrá admitirse tercería alguna si no es fundada en t",
  evidence := .notInBucket "638" EsLawNational.SV_559521.bindex,
  note := "LEY DEL BANCO DE FOMENTO AGROPECUARIO Art. 65 cites LEY DEL BANCO DE FOMENTO AGROPECUARIO Art. 638 (missing)"
}
theorem f_0017_ok : f_0017.ok = true := by decide

def f_0018 : Fault := {
  id := "sv-e709fd554ec5",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559522.art_55, path := "", idx := none },
  words := "Art. 55 appears 2 times in LEY DEL BANCO HIPOTECARIO DE EL SALVADOR",
  evidence := .duplicateBucketArt "55" EsLawNational.SV_559522.bindex,
  note := "Duplicate article Art. 55 in LEY DEL BANCO HIPOTECARIO DE EL SALVADOR (SV_559522)"
}
theorem f_0018_ok : f_0018.ok = true := by decide

def f_0019 : Fault := {
  id := "sv-7ec2ecbed191",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559522.art_71, path := "", idx := none },
  words := "establecido en conformidad con el Art. 10 se considerarán como préstamos hechos al Banco, al interés del",
  evidence := .inactive EsLawNational.SV_559522.art_10 "",
  note := "LEY DEL BANCO HIPOTECARIO DE EL SALVADOR Art. 71 cites derogated LEY DEL BANCO HIPOTECARIO DE EL SALVADOR Art. 10"
}
theorem f_0019_ok : f_0019.ok = true := by decide

def f_0020 : Fault := {
  id := "sv-ca23519cfb5d",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559522.art_72, path := "", idx := none },
  words := "de los recursos requeridos por el Art. 10, el Poder Ejecutivo, por medio del Ministerio de Hacienda, admin",
  evidence := .inactive EsLawNational.SV_559522.art_10 "",
  note := "LEY DEL BANCO HIPOTECARIO DE EL SALVADOR Art. 72 cites derogated LEY DEL BANCO HIPOTECARIO DE EL SALVADOR Art. 10"
}
theorem f_0020_ok : f_0020.ok = true := by decide

def f_0021 : Fault := {
  id := "sv-13e8110a9af2",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559530.art_1, path := "", idx := none },
  words := "Art. 1 appears 2 times in LEY DEL CREDITO RURAL",
  evidence := .duplicateBucketArt "1" EsLawNational.SV_559530.bindex,
  note := "Duplicate article Art. 1 in LEY DEL CREDITO RURAL (SV_559530)"
}
theorem f_0021_ok : f_0021.ok = true := by decide

def f_0022 : Fault := {
  id := "sv-62c2b54b6f5e",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559530.art_2, path := "", idx := none },
  words := "Art. 2 appears 2 times in LEY DEL CREDITO RURAL",
  evidence := .duplicateBucketArt "2" EsLawNational.SV_559530.bindex,
  note := "Duplicate article Art. 2 in LEY DEL CREDITO RURAL (SV_559530)"
}
theorem f_0022_ok : f_0022.ok = true := by decide

def f_0023 : Fault := {
  id := "sv-e4b245461b18",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559530.art_63, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 123; c) El Banco Hipotecario de El Salvador; d) Cualesquiera otr",
  evidence := .notInBucket "123" EsLawNational.SV_559530.bindex,
  note := "LEY DEL CREDITO RURAL Art. 63 cites LEY DEL CREDITO RURAL Art. 123 (missing)"
}
theorem f_0023_ok : f_0023.ok = true := by decide

def f_0024 : Fault := {
  id := "sv-cc8f4d14fa65",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559530.art_64, path := "", idx := none },
  words := "rsonas jurídicas que se refiere el Art. 125. Las acciones que adquirirá la Cooperativa Central en cumplimien",
  evidence := .notInBucket "125" EsLawNational.SV_559530.bindex,
  note := "LEY DEL CREDITO RURAL Art. 64 cites LEY DEL CREDITO RURAL Art. 125 (missing)"
}
theorem f_0024_ok : f_0024.ok = true := by decide

def f_0025 : Fault := {
  id := "sv-36cc9189c637",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559530.art_64, path := "", idx := none },
  words := "tarán sujetas a lo dispuesto en el Art. 73 de la misma ley.",
  evidence := .inactive EsLawNational.SV_559530.art_73 "",
  note := "LEY DEL CREDITO RURAL Art. 64 cites derogated LEY DEL CREDITO RURAL Art. 73"
}
theorem f_0025_ok : f_0025.ok = true := by decide

def f_0026 : Fault := {
  id := "sv-48b9801c6dbf",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559530.art_107, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el artículo 638 Pr.; (4) 6.- No podrá admitirse tercería alguna si no fuere fund",
  evidence := .notInBucket "638" EsLawNational.SV_559530.bindex,
  note := "LEY DEL CREDITO RURAL Art. 107 cites LEY DEL CREDITO RURAL Art. 638 (missing)"
}
theorem f_0026_ok : f_0026.ok = true := by decide

def f_0027 : Fault := {
  id := "sv-a248403c4fe6",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559666.art_3, path := "", idx := none },
  words := "la delegación a que se refiere el Art. 35 de la presente Ley. b) Mantener la estabilidad del valor inter",
  evidence := .inactive EsLawNational.SV_559666.art_35 "",
  note := "LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 3 cites derogated LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 35"
}
theorem f_0027_ok : f_0027.ok = true := by decide

def f_0028 : Fault := {
  id := "sv-32dc1d6fb70e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559666.art_51, path := "", idx := none },
  words := "los propósitos establecidos en el Art. 179 de la Ley de Bancos. (2) El Banco no podrá otorgar créditos, ava",
  evidence := .inactive EsLawNational.SV_559232.art_179 "",
  note := "LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 51 cites derogated LEY DE BANCOS Art. 179"
}
theorem f_0028_ok : f_0028.ok = true := by decide

def f_0029 : Fault := {
  id := "sv-9eb4349c9b98",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559666.art_97, path := "", idx := none },
  words := "ue se señalan en el literal a) del Art. 76, aún cuando no se hubiese materializado la consolidación de las",
  evidence := .missingSub EsLawNational.SV_559666.art_76 "lit:a",
  note := "LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 97 cites missing lit:a of LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 76"
}
theorem f_0029_ok : f_0029.ok = true := by decide

def f_0030 : Fault := {
  id := "sv-7f56b3309a03",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559666.art_99, path := "", idx := none },
  words := "dez señalados en el literal b) del artículo 76 de la presente Ley no se aplicarán por el lapso de un año, conta",
  evidence := .missingSub EsLawNational.SV_559666.art_76 "lit:b",
  note := "LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 99 cites missing lit:b of LEY ORGANICA DEL BANCO CENTRAL DE RESERVA DE EL SA Art. 76"
}
theorem f_0030_ok : f_0030.ok = true := by decide

def f_0031 : Fault := {
  id := "sv-0826b8ee338a",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_715159.art_99, path := "", idx := none },
  words := "in perjuicio de lo dispuesto en el Art. 638 Pr.; 6°) No podrá admitirse tercería alguna si no es fundada en",
  evidence := .notInBucket "638" EsLawNational.SV_715159.bindex,
  note := "LEY ORGANICA DEL BANCO NACIONAL DE FOMENTO INDUSTR Art. 99 cites LEY ORGANICA DEL BANCO NACIONAL DE FOMENTO INDUSTR Art. 638 (missing)"
}
theorem f_0031_ok : f_0031.ok = true := by decide

def f_0032 : Fault := {
  id := "sv-a266169dada3",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_715159.art_109, path := "", idx := none },
  words := "rá, además de lo establecido en el Art. 5 de la presente Ley, con los siguientes recursos: a) Los subsidi",
  evidence := .inactive EsLawNational.SV_715159.art_5 "",
  note := "LEY ORGANICA DEL BANCO NACIONAL DE FOMENTO INDUSTR Art. 109 cites derogated LEY ORGANICA DEL BANCO NACIONAL DE FOMENTO INDUSTR Art. 5"
}
theorem f_0032_ok : f_0032.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014, f_0015, f_0016, f_0017, f_0018, f_0019, f_0020, f_0021, f_0022, f_0023, f_0024, f_0025, f_0026, f_0027, f_0028, f_0029, f_0030, f_0031, f_0032]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok, f_0015_ok, f_0016_ok, f_0017_ok, f_0018_ok, f_0019_ok, f_0020_ok, f_0021_ok, f_0022_ok, f_0023_ok, f_0024_ok, f_0025_ok, f_0026_ok, f_0027_ok, f_0028_ok, f_0029_ok, f_0030_ok, f_0031_ok, f_0032_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Bancaria
