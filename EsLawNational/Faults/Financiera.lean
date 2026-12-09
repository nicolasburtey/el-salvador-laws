import EsLaw.Kernel.Fault
import EsLawNational.Laws.Bancaria
import EsLawNational.Laws.Financiera
import EsLawNational.Laws.Mercantil_2

open EsLaw

namespace EsLawNational.Faults.Financiera

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def f_0000 : Fault := {
  id := "sv-2d2d37631e65",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_1104257.art_115, path := "", idx := none },
  words := "rando que la prima actual según el artículo 169 de la Ley de Bancos es del cero punto diez por ciento, se harán",
  evidence := .inactive EsLawNational.SV_559232.art_169 "",
  note := "LEY PARA LA ESTABILIDAD DEL SISTEMA FINANCIERO Y G Art. 115 cites derogated LEY DE BANCOS Art. 169"
}
theorem f_0000_ok : f_0000.ok = true := by decide

def f_0001 : Fault := {
  id := "sv-e15be29fac50",
  kind := .refToDerogated,
  site := { art := EsLawNational.SV_576667.art_119, path := "", idx := none },
  words := "La derogatoria del Artículo 14, las modificaciones a los artículos 4, 5, 13, 15, 17 y 29 y la i",
  evidence := .inactive EsLawNational.SV_559236.art_14 "",
  note := "LEY DE SUPERVISION Y REGULACION DEL SISTEMA FINANC Art. 119 cites derogated LEY DE BOLSAS DE PRODUCTOS Y SERVICIOS Art. 14"
}
theorem f_0001_ok : f_0001.ok = true := by decide

def faults : List Fault := [f_0000, f_0001]

theorem faults_ok : faults.all Fault.ok = true := by
  simp [faults, f_0000_ok, f_0001_ok]

theorem faults_all_proved : faults.all (fun f => f.evidence.proves) = true := by decide

end EsLawNational.Faults.Financiera
