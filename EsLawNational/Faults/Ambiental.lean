import EsLaw.Kernel.Fault
import EsLawNational.Laws.Administrativa_3
import EsLawNational.Laws.Ambiental

open EsLaw

namespace EsLawNational.Faults.Ambiental

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-97a3d25fcdfa",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559222.art_12, path := "", idx := none },
  words := "Art. 12 is followed by Art. 14; Art. 13 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559222.bindex "12" "13" "14",
  note := "Skipped Art. 13 between Art. 12 and Art. 14 in LEY DE AREAS NATURALES PROTEGIDAS (SV_559222)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-9ca47933bc68",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559222.art_12, path := "", idx := none },
  words := "iva. Registro Interno y su objeto Art. 13 El Ministerio llevará un registro de Areas Naturales Protegidas,",
  evidence := .notInBucket "13" EsLawNational.SV_559222.bindex,
  note := "LEY DE AREAS NATURALES PROTEGIDAS Art. 12 cites LEY DE AREAS NATURALES PROTEGIDAS Art. 13 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-b4c39782904a",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559559.art_101, path := "", idx := none },
  words := "Art. 101 is followed by Art. 103; Art. 102 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559559.bindex "101" "102" "103",
  note := "Skipped Art. 102 between Art. 101 and Art. 103 in LEY DEL MEDIO AMBIENTE (SV_559559)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-ecdf7aa11827",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559559.art_101, path := "", idx := none },
  words := "iento. (6) DEL PROCEDIMIENTO (6) \"Art. 102.- La Acción Civil contemplada en la presente Ley se tramitará po",
  evidence := .notInBucket "102" EsLawNational.SV_559559.bindex,
  note := "LEY DEL MEDIO AMBIENTE Art. 101 cites LEY DEL MEDIO AMBIENTE Art. 102 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-e16348e2eb6e",
  kind := .articleGap,
  site := { art := EsLawNational.SV_900964.art_17, path := "", idx := none },
  words := "Art. 17 is followed by Art. 19; Art. 18 is missing",
  evidence := .bucketArtGap EsLawNational.SV_900964.bindex "17" "18" "19",
  note := "Skipped Art. 18 between Art. 17 and Art. 19 in LEY DE GESTION INTEGRAL DE RESIDUOS Y FOMENTO AL RECICLAJE (SV_900964)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-2dd2f0de20a0",
  kind := .articleGap,
  site := { art := EsLawNational.SV_900964.art_36, path := "", idx := none },
  words := "Art. 36 is followed by Art. 38; Art. 37 is missing",
  evidence := .bucketArtGap EsLawNational.SV_900964.bindex "36" "37" "38",
  note := "Skipped Art. 37 between Art. 36 and Art. 38 in LEY DE GESTION INTEGRAL DE RESIDUOS Y FOMENTO AL RECICLAJE (SV_900964)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-235c546fd28e",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_900964.art_22, path := "", idx := none },
  words := "las obligaciones contenidas en los artículos 21 y 60 de la Ley del Medio Ambiente. De los contratos suscritos por la",
  evidence := .inactive EsLawNational.SV_559559.art_60 "",
  note := "LEY DE GESTION INTEGRAL DE RESIDUOS Y FOMENTO AL R Art. 22 cites derogated LEY DEL MEDIO AMBIENTE Art. 60"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-9564ea50681e",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_900964.art_36, path := "", idx := none },
  words := "ocesan. Certificación de procesos Art. 37.- Los gestores que se dediquen al procesamiento o maquila de mat",
  evidence := .notInBucket "37" EsLawNational.SV_900964.bindex,
  note := "LEY DE GESTION INTEGRAL DE RESIDUOS Y FOMENTO AL R Art. 36 cites LEY DE GESTION INTEGRAL DE RESIDUOS Y FOMENTO AL R Art. 37 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-9368afb574f8",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_970745.art_177, path := "", idx := none },
  words := "á aplicabilidad lo dispuesto en el Art. 72 de la Ley de la Administración Nacional de Acueductos y Alcantar",
  evidence := .notInBucket "72" EsLawNational.SV_559413.bindex,
  note := "LEY GENERAL DE RECURSOS HIDRICOS Art. 177 cites LEY DE LA ADMINISTRACION NACIONAL DE ACUEDUCTOS Y  Art. 72 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-555bdf977ec8",
  kind := .articleGap,
  site := { art := EsLawNational.SV_974885.art_80, path := "", idx := none },
  words := "Art. 80 is followed by Art. 82; Art. 81 is missing",
  evidence := .bucketArtGap EsLawNational.SV_974885.bindex "80" "81" "82",
  note := "Skipped Art. 81 between Art. 80 and Art. 82 in LEY ESPECIAL DE PROTECCION Y BIENESTAR ANIMAL (SV_974885)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Ambiental
