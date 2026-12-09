import EsLaw.Kernel.Fault
import EsLawNational.Laws.Civil_2
import EsLawNational.Laws.Notarial

open EsLaw

namespace EsLawNational.Faults.Notarial

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-4c0eb37553b4",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_558960.art_5, path := "", idx := none },
  words := "rimera de la circunstancia 12ª del Art. 9º de la citada Ley de la materia; y dicha Sección los remitirá a",
  evidence := .notInBucket "9" EsLawNational.SV_558960.bindex,
  note := "DECRETO POR MEDIO DEL CUAL SE CREA LA SECCION DE N Art. 5 cites DECRETO POR MEDIO DEL CUAL SE CREA LA SECCION DE N Art. 9 (missing)"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-73ee67691a8b",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559450.art_41, path := "", idx := none },
  words := "tras formalidades que establece el Art. 1017 C. El Notario legalizará conforme a esta última disposición, cad",
  evidence := .notInBucket "1017" EsLawNational.SV_559450.bindex,
  note := "LEY DE NOTARIADO Art. 41 cites LEY DE NOTARIADO Art. 1017 (missing)"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def f_0002 : Fault := {
  id := "sv-76bb60132846",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559450.art_48, path := "", idx := none },
  words := "a fuerza probatoria que expresa el Art. 276 Pr.",
  evidence := .notInBucket "276" EsLawNational.SV_559450.bindex,
  note := "LEY DE NOTARIADO Art. 48 cites LEY DE NOTARIADO Art. 276 (missing)"
}
theorem f_0002_ok : f_0002.ok = true := by decide

def f_0003 : Fault := {
  id := "sv-e205cc2da490",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_14, path := "", idx := none },
  words := "hará las citaciones que ordena el Artículo 862 Pr.; podrá nombrar y juramentar perito agrimensor para que lo as",
  evidence := .notInBucket "862" EsLawNational.SV_559533.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 14 cites LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 862 (missing)"
}
theorem f_0003_ok : f_0003.ok = true := by decide

def f_0004 : Fault := {
  id := "sv-2b12b13df3ca",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_17, path := "", idx := none },
  words := "En los casos contemplados por los Artículos 876 al 879 Pr. el notario podrá trasladarse al domicilio del notario",
  evidence := .notInBucket "876" EsLawNational.SV_559533.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 17 cites LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 876 (missing)"
}
theorem f_0004_ok : f_0004.ok = true := by decide

def f_0005 : Fault := {
  id := "sv-51b92f6bcf70",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_22, path := "", idx := none },
  words := "La denuncia a que se refieren los Artículos 203 y 210 C. puede hacerse por medio de notario, en cuyo caso éste, una ve",
  evidence := .notInBucket "203" EsLawNational.SV_558804.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 22 cites CODIGO CIVIL Art. 203 (missing)"
}
theorem f_0005_ok : f_0005.ok = true := by decide

def f_0006 : Fault := {
  id := "sv-00994895ede8",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_22, path := "", idx := none },
  words := "La denuncia a que se refieren los Artículos 203 y 210 C. puede hacerse por medio de notario, en cuyo caso éste, una ve",
  evidence := .notInBucket "210" EsLawNational.SV_558804.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 22 cites CODIGO CIVIL Art. 210 (missing)"
}
theorem f_0006_ok : f_0006.ok = true := by decide

def f_0007 : Fault := {
  id := "sv-43c4a3ada4a5",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_28, path := "", idx := none },
  words := "te, las reglas establecidas en los Artículos 950 y 951 Pr. COMPULSA DE PROCESOS O INSTRUMENTOS",
  evidence := .notInBucket "950" EsLawNational.SV_559533.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 28 cites LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 950 (missing)"
}
theorem f_0007_ok : f_0007.ok = true := by decide

def f_0008 : Fault := {
  id := "sv-269bed1079c6",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_28, path := "", idx := none },
  words := "te, las reglas establecidas en los Artículos 950 y 951 Pr. COMPULSA DE PROCESOS O INSTRUMENTOS",
  evidence := .notInBucket "951" EsLawNational.SV_559533.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 28 cites LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 951 (missing)"
}
theorem f_0008_ok : f_0008.ok = true := by decide

def f_0009 : Fault := {
  id := "sv-9f2be0d96ad9",
  kind := .danglingRef,
  site := { art := EsLawNational.SV_559533.art_33, path := "", idx := none },
  words := "los incisos primero y tercero del Artículo 331 C., podrá presentarse ante notario, quien nombrará perito a un f",
  evidence := .notInBucket "331" EsLawNational.SV_558804.bindex,
  note := "LEY DEL EJERCICIO NOTARIAL DE LA JURISDICCION VOLU Art. 33 cites CODIGO CIVIL Art. 331 (missing)"
}
theorem f_0009_ok : f_0009.ok = true := by decide

def faults : List Fault := [f_0000, f_0001, f_0002, f_0003, f_0004, f_0005, f_0006, f_0007, f_0008, f_0009]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok, f_0002_ok, f_0003_ok, f_0004_ok, f_0005_ok, f_0006_ok, f_0007_ok, f_0008_ok, f_0009_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Notarial
