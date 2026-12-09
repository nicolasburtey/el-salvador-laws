import EsLaw.Kernel.Fault
import EsLawNational.Laws.Educacion

open EsLaw

namespace EsLawNational.Faults.Educacion

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-e59752e21e01",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559417.art_114, path := "", idx := none },
  words := "ismo año, y todas sus reformas; el Art. 4 de la Ley de Centros Educativos Diocesanos, emitida mediante Dec",
  evidence := .inactive EsLawNational.SV_559242.art_4 "",
  note := "LEY DE LA CARRERA DOCENTE Art. 114 cites derogated LEY DE CENTROS EDUCATIVOS DIOCESANOS Art. 4"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-5e40e661dbfd",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559663.art_15, path := "", idx := none },
  words := "Art. 15 is followed by Art. 17; Art. 16 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559663.bindex "15" "16" "17",
  note := "Skipped Art. 16 between Art. 15 and Art. 17 in LEY ORGANICA DE LA UNIVERSIDAD DE EL SALVADOR (SV_559663)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-0b042e7672d2",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559663.art_15, path := "", idx := none },
  words := "NIVERSITARIA Carácter y jerarquía Art. 16 La Asamblea General Universitaria será el máximo organismo norma",
  evidence := .notInBucket "16" EsLawNational.SV_559663.bindex,
  note := "LEY ORGANICA DE LA UNIVERSIDAD DE EL SALVADOR Art. 15 cites LEY ORGANICA DE LA UNIVERSIDAD DE EL SALVADOR Art. 16 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-9ffb09cc442b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559663.art_59, path := "", idx := none },
  words := "onformidad a lo establecido en los Artículos 240 al 245 de la misma, por los abusos que cometieren en el ejercici",
  evidence := .notInBucket "240" EsLawNational.SV_559663.bindex,
  note := "LEY ORGANICA DE LA UNIVERSIDAD DE EL SALVADOR Art. 59 cites LEY ORGANICA DE LA UNIVERSIDAD DE EL SALVADOR Art. 240 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-cd3c0f9b430b",
  kind := .articleGap,
  site := { art := EsLawNational.SV_767622.art_103, path := "", idx := none },
  words := "Art. 103 is followed by Art. 105; Art. 104 is missing",
  evidence := .bucketArtGap EsLawNational.SV_767622.bindex "103" "104" "105",
  note := "Skipped Art. 104 between Art. 103 and Art. 105 in LEY DE CULTURA (SV_767622)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-a3d2dc153061",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_767622.art_103, path := "", idx := none },
  words := "gráfica de El Salvador. Editorial Artículo 104,- El Estado por medio de la institución que vele por la cultura",
  evidence := .notInBucket "104" EsLawNational.SV_767622.bindex,
  note := "LEY DE CULTURA Art. 103 cites LEY DE CULTURA Art. 104 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Educacion
