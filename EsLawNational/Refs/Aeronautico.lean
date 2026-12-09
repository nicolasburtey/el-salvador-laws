import EsLaw.Kernel.Basic
import EsLawNational.Laws.Aeronautico
import EsLawNational.Laws.Constitucional

open EsLaw

namespace EsLawNational.Refs.Aeronautico

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_559640.art_1, path := "", idx := none }, dst := { art := EsLawNational.CN.art_84, path := "", idx := none }, quote := "conformidad a lo establecido en el Artículo 84 de la Constitución de la República. JURISDICCIÓN Y COMPETENCIA" },
  { src := { art := EsLawNational.SV_559640.art_7, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_3, path := "", idx := none }, quote := "real y efectiva, establecida en el Art. 3.- de la presente ley. (4) 3. Fiscalizar, supervisar y controla" },
  { src := { art := EsLawNational.SV_559640.art_11, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_6, path := "", idx := none }, quote := "nstitucionales especificadas en el Artículo 6 para la AAC y velar por el cumplimiento de éstas. 2. Aprobar e" },
  { src := { art := EsLawNational.SV_559640.art_14, path := "", idx := none }, dst := { art := EsLawNational.CN.art_168, path := "", idx := none }, quote := "ante la CDAC para los efectos del Art. 168 numeral 14 de la Constitución de la República; 8. Emitir manua" },
  { src := { art := EsLawNational.SV_559640.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_30, path := "", idx := none }, quote := "RAS), los documentos enumerados en artículo 30 de la presente ley. (6) Con relación a los documentos que acredi" },
  { src := { art := EsLawNational.SV_559640.art_46, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_21, path := "", idx := none }, quote := "endo la metodología descrita en el Artículo 21 para las tarifas aeroportuarias, así como en atención a la norma" },
  { src := { art := EsLawNational.SV_559640.art_59, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_57, path := "", idx := none }, quote := "características establecidas en el Art. 57.- Los servicios de transporte aéreo no regular pueden ser prest" },
  { src := { art := EsLawNational.SV_559640.art_59, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_80, path := "", idx := none }, quote := "onformidad a lo establecido en los artículos 80 y 115 de la presente Ley, bajo la figura de contrato de fletamento. El" },
  { src := { art := EsLawNational.SV_559640.art_59, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_115, path := "", idx := none }, quote := "onformidad a lo establecido en los artículos 80 y 115 de la presente Ley, bajo la figura de contrato de fletamento. El" },
  { src := { art := EsLawNational.SV_559640.art_89, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_3, path := "", idx := none }, quote := "ertos, conforme se establece en el Art. 3 de la presente ley, para lo cual, se otorgará primeras, segundas" },
  { src := { art := EsLawNational.SV_559640.art_193, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_192, path := "", idx := none }, quote := "a de las conductas descritas en el artículo 192 de la presente ley, la AAC podrá imponer la suspensión como pena" },
  { src := { art := EsLawNational.SV_559640.art_196, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_192, path := "", idx := none }, quote := "e a los parámetros previstos en el Art. 192 precedente. (6) CRITERIO PARA LA IMPOSICIÓN DE MULTA (6)" },
  { src := { art := EsLawNational.SV_559640.art_196_A, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_192, path := "", idx := none }, quote := "ntro del parámetro detallado en el artículo 192 de la presente ley para ello será calculado tomando en cuenta lo" },
  { src := { art := EsLawNational.SV_559640.art_217, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_13, path := "", idx := none }, quote := "puesto en la presente ley y en los artículos 13 y 16 respectivamente. LIBRE COMPETENCIA" },
  { src := { art := EsLawNational.SV_559640.art_217, path := "", idx := none }, dst := { art := EsLawNational.SV_559640.art_16, path := "", idx := none }, quote := "puesto en la presente ley y en los artículos 13 y 16 respectivamente. LIBRE COMPETENCIA" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Aeronautico
