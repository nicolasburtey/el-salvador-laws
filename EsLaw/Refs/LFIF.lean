import EsLaw.Kernel.Basic
import EsLaw.Laws.LFIF
import EsLaw.Laws.LSRSF

namespace EsLaw.Refs.LFIF

def validRefs : List Ref := [
  { src := { art := EsLaw.LFIF.art_7, path := "", idx := none }, dst := { art := EsLaw.LFIF.art_2, path := "", idx := none }, quote := "TO DE LA FINALIDAD DISPUESTA EN EL ARTÍCULO 2 DE LA PRESENTE LEY, LOS PROVEEDORES TAMBIÉN PODRÁN GENERAR REGIS" },
  { src := { art := EsLaw.LFIF.art_7, path := "", idx := none }, dst := { art := EsLaw.LSRSF.art_35, path := "", idx := none }, quote := "ridos en los literales c) y d) del artículo 35 de la Ley de Supervisión y Regulación del Sistema Financiero, pu" },
  { src := { art := EsLaw.LFIF.art_20_E, path := "", idx := none }, dst := { art := EsLaw.LFIF.art_20_A, path := "", idx := none }, quote := "RMULARIO AL QUE HACE REFERENCIA EL ARTÍCULO 20-A. 4) REALIZAR LA APERTURA DE LA CUENTA DE AHORRO CON REQUISITOS" },
  { src := { art := EsLaw.LFIF.art_20_E, path := "", idx := none }, dst := { art := EsLaw.LFIF.art_20_B, path := "", idx := none }, quote := "E SE REFIERE EL INCISO SEGUNDO DEL ARTÍCULO 20-B. 6) EL INCUMPLIMIENTO AL BLOQUEO DE LAS CUENTAS DE AHORRO CON" },
  { src := { art := EsLaw.LFIF.art_25, path := "", idx := none }, dst := { art := EsLaw.LFIF.art_5, path := "", idx := none }, quote := "isará los límites definidos en los artículos 5 y 20 literal c) de la misma, de acuerdo al desarrollo de la industria" },
  { src := { art := EsLaw.LFIF.art_25, path := "", idx := none }, dst := { art := EsLaw.LFIF.art_20, path := "", idx := none }, quote := "isará los límites definidos en los artículos 5 y 20 literal c) de la misma, de acuerdo al desarrollo de la industria" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LFIF
