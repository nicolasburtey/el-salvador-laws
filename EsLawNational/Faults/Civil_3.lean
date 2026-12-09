import EsLaw.Kernel.Fault
import EsLawNational.Laws.Civil_3

open EsLaw

namespace EsLawNational.Faults.Civil_3

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-4f1f863807fe",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559147.art_21, path := "", idx := none },
  words := "cación jurada como lo establece el artículo 300 Pr.",
  evidence := .notInBucket "300" EsLawNational.SV_559147.bindex,
  note := "DECRETO SOBRE REPOSICION DE DOCUMENTOS EN CASOS DE Art. 21 cites DECRETO SOBRE REPOSICION DE DOCUMENTOS EN CASOS DE Art. 300 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-0d0a3b1edafb",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559237.art_42, path := "", idx := none },
  words := "e en los casos a que se refiere el Art. 165 Pn. CAPITULO IV DEL USO DE LOS FUNDOS ADYACENTES O PROXIMOS A L",
  evidence := .notInBucket "165" EsLawNational.SV_559237.bindex,
  note := "LEY DE CARRETERAS Y CAMINOS VECINALES Art. 42 cites LEY DE CARRETERAS Y CAMINOS VECINALES Art. 165 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-9e551a763130",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559407.art_10, path := "", idx := none },
  words := "Art. 10 is followed by Art. 12; Art. 11 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559407.bindex "10" "11" "12",
  note := "Skipped Art. 11 between Art. 10 and Art. 12 in LEY DE INGENIEROS TOPOGRAFOS (SV_559407)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-4955f1debeec",
  kind := .articleGap,
  site := { art := EsLawNational.SV_559445.art_52, path := "", idx := none },
  words := "Art. 52 is followed by Art. 54; Art. 53 is missing",
  evidence := .bucketArtGap EsLawNational.SV_559445.bindex "52" "53" "54",
  note := "Skipped Art. 53 between Art. 52 and Art. 54 in LEY DE MEDIACION, CONCILIACION Y ARBITRAJE (SV_559445)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-59af14fb79c7",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_559473.art_13, path := "", idx := none },
  words := "or, y de la manera prescrita en el Art. 44 de la Ley de Inquilinato.",
  evidence := .inactive EsLawNational.SV_559408.art_44 "",
  note := "LEY DE PROPIEDAD INMOBILIARIA POR PISOS Y APARTAMI Art. 13 cites derogated LEY DE INQUILINATO Art. 44"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-3d080f3e8292",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559606.art_8, path := "", idx := none },
  words := ", en atención a lo dispuesto en el Art. 2232 del mismo cuerpo legal. DEROGATORIA",
  evidence := .notInBucket "2232" EsLawNational.SV_559606.bindex,
  note := "LEY ESPECIAL PARA LA GARANTIA DE LA PROPIEDAD O PO Art. 8 cites LEY ESPECIAL PARA LA GARANTIA DE LA PROPIEDAD O PO Art. 2232 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-bab5bf4fb55d",
  kind := .subdivisionGap,
  site := { art := EsLawNational.SV_594140.art_19, path := "", idx := none },
  words := "Art. 19 has literal h) and j) but skips literal i)",
  evidence := .subGap EsLawNational.SV_594140.art_19 "lit:h" "lit:i" "lit:j",
  note := "Skipped literal i) between h) and j) in LEY DE REGULACION DE LOS SERVICIOS DE INFORMACION SOBRE EL HISTORIAL D Art. 19"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-22f9a0bd4d47",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_612167.art_51_B, path := "", idx := none },
  words := "ESPONSABILIDAD Y COMPENSACIÓN (3) \"Art. 51-C.- No obstante la inscripción de los lotes que no estén sujetos a",
  evidence := .notInBucket "51-C" EsLawNational.SV_612167.bindex,
  note := "LEY ESPECIAL DE LOTIFICACIONES Y PARCELACIONES PAR Art. 51-B cites LEY ESPECIAL DE LOTIFICACIONES Y PARCELACIONES PAR Art. 51-C (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Civil_3
