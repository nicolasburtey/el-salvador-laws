import EsLaw.Kernel.Fault
import EsLawNational.Laws.Agraria

open EsLaw

namespace EsLawNational.Faults.Agraria

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-bf016224c34f",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559206.art_25, path := "", idx := none },
  words := "en la proporción que establece el Art. 160.",
  evidence := .inactive EsLawNational.SV_559206.art_160 "",
  note := "LEY AGRARIA Art. 25 cites derogated LEY AGRARIA Art. 160"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-c82b046079a3",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559206.art_104, path := "", idx := none },
  words := "ecidiendo en todo caso conforme el Art. 705 C. Si la oposición se hiciere en alguno de los casos previstos e",
  evidence := .notInBucket "705" EsLawNational.SV_559206.bindex,
  note := "LEY AGRARIA Art. 104 cites LEY AGRARIA Art. 705 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-a5b8674cf3d5",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559208.art_20, path := "", idx := none },
  words := "; c) Al pago a que se refiere el artículo 30 de esta ley. El excedente de los ingresos, estará sujeto a un t",
  evidence := .notInBucket "30" EsLawNational.SV_559208.bindex,
  note := "LEY BASICA DE LA REFORMA AGRARIA Art. 20 cites LEY BASICA DE LA REFORMA AGRARIA Art. 30 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-2a582a5b980a",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559271.art_19, path := "", idx := none },
  words := "Art. 19 appears 2 times in LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA AGROPECUARIA Y FORESTAL",
  evidence := .duplicateBucketArt "19" EsLawNational.SV_559271.bindex,
  note := "Duplicate article Art. 19 in LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA AGROPECUARIA Y FORESTAL (SV_559271)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-053d14222685",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559271.art_33, path := "", idx := none },
  words := "Art. 33 appears 2 times in LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA AGROPECUARIA Y FORESTAL",
  evidence := .duplicateBucketArt "33" EsLawNational.SV_559271.bindex,
  note := "Duplicate article Art. 33 in LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA AGROPECUARIA Y FORESTAL (SV_559271)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-ded0f0d6cab7",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559271.art_12, path := "", idx := none },
  words := "Art. 12 is followed by Art. 14; Art. 13 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559271.bindex "12" "13" "14",
  note := "Skipped Art. 13 between Art. 12 and Art. 14 in LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA AGROPECUARIA Y FORESTAL (SV_559271)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-23c0bcf98c97",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559271.art_12, path := "", idx := none },
  words := "ivo. ATRIBUCIONES DEL PRESIDENTE Art. 13 Son atribuciones del Presidente de la Junta Directiva: a) Ejerc",
  evidence := .notInBucket "13" EsLawNational.SV_559271.bindex,
  note := "LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA  Art. 12 cites LEY DE CREACION DEL CENTRO NACIONAL DE TECNOLOGIA  Art. 13 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-019df5a05e78",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559289.art_92, path := "", idx := none },
  words := "ará en la forma establecida por el Art. 220 Pr. Las sentencias definitivas, el Auto de sobreseimiento, y las",
  evidence := .notInBucket "220" EsLawNational.SV_559289.bindex,
  note := "LEY DE CREACION DEL INSTITUTO SALVADOREÑO DE TRANS Art. 92 cites LEY DE CREACION DEL INSTITUTO SALVADOREÑO DE TRANS Art. 220 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-2aea4c915529",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559574.art_32, path := "", idx := none },
  words := "Art. 32 appears 2 times in LEY DEL REGIMEN ESPECIAL DE LA TIERRA EN PROPIEDAD DE LAS ASOCIACIONES COOPERATI",
  evidence := .duplicateBucketArt "32" EsLawNational.SV_559574.bindex,
  note := "Duplicate article Art. 32 in LEY DEL REGIMEN ESPECIAL DE LA TIERRA EN PROPIEDAD DE LAS ASOCIACIONES COOPERATI (SV_559574)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-95435bb1cd6c",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559602.art_2, path := "", idx := none },
  words := "e se refiere el inciso segundo del Art. 21 de esta Ley.",
  evidence := .notInBucket "21" EsLawNational.SV_559602.bindex,
  note := "LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 2 cites LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 21 (missing)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def f_0010 : Fault := {
  id := "sv-992fd0bfb427",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559602.art_20, path := "", idx := none },
  words := "plimiento de la presente Ley. Del Art. 21 del Art. 23.- DEROGADOS. (1) DISPOSICIONES GENERALES",
  evidence := .notInBucket "21" EsLawNational.SV_559602.bindex,
  note := "LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 20 cites LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 21 (missing)"
}
theorem f_0010_ok : f_0010.ok = true := by decide

def f_0011 : Fault := {
  id := "sv-ce58bc78bff2",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559602.art_20, path := "", idx := none },
  words := "la presente Ley. Del Art. 21 del Art. 23.- DEROGADOS. (1) DISPOSICIONES GENERALES",
  evidence := .notInBucket "23" EsLawNational.SV_559602.bindex,
  note := "LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 20 cites LEY ESPECIAL PARA LA AFECTACION Y DESTINO DE LAS T Art. 23 (missing)"
}
theorem f_0011_ok : f_0011.ok = true := by decide

def f_0012 : Fault := {
  id := "sv-b9e092dd4d04",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559680.art_2, path := "", idx := none },
  words := "Art. 2 is followed by Art. 4; Art. 3 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559680.bindex "2" "3" "4",
  note := "Skipped Art. 3 between Art. 2 and Art. 4 in LEY PARA INCREMENTAR EL PATRIMONIO ESPECIAL DEL INSTITUTO SALVADOREÑO DE TRANSFO (SV_559680)"
}
theorem f_0012_ok : f_0012.ok = true := by decide

def f_0013 : Fault := {
  id := "sv-639b952889bb",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559680.art_2, path := "", idx := none },
  words := "o treinta y tres varas cuadradas. Art. 3 Con la transferencia del dominio de las heredades a que se refie",
  evidence := .notInBucket "3" EsLawNational.SV_559680.bindex,
  note := "LEY PARA INCREMENTAR EL PATRIMONIO ESPECIAL DEL IN Art. 2 cites LEY PARA INCREMENTAR EL PATRIMONIO ESPECIAL DEL IN Art. 3 (missing)"
}
theorem f_0013_ok : f_0013.ok = true := by decide

def f_0014 : Fault := {
  id := "sv-2ad1f429c5c1",
  kind := .duplicateArticle,
  site := { art := EsLawNational.SV_559708.art_21, path := "", idx := none },
  words := "Art. 21 appears 2 times in LEY SOBRE CONTROL DE PESTICIDAS, FERTILIZANTES Y PRODUCTOS PARA USO AGROPECUARIO",
  evidence := .duplicateBucketArt "21" EsLawNational.SV_559708.bindex,
  note := "Duplicate article Art. 21 in LEY SOBRE CONTROL DE PESTICIDAS, FERTILIZANTES Y PRODUCTOS PARA USO AGROPECUARIO (SV_559708)"
}
theorem f_0014_ok : f_0014.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009, f_0010, f_0011, f_0012, f_0013, f_0014]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok, f_0010_ok, f_0011_ok, f_0012_ok, f_0013_ok, f_0014_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Agraria
