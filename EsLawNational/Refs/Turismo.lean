import EsLaw.Kernel.Basic
import EsLawNational.Laws.Constitucional
import EsLawNational.Laws.Tributaria_1
import EsLawNational.Laws.Turismo

open EsLaw

namespace EsLawNational.Refs.Turismo

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

def batch_0 : List Ref := [
  { src := { art := EsLawNational.SV_559422.art_5, path := "", idx := none }, dst := { art := EsLawNational.SV_559422.art_25, path := "", idx := none }, quote := "b) Los bienes a que se refiere el Art. 25 de esta Ley; c) Las asignaciones presupuestarias conferidas por" },
  { src := { art := EsLawNational.SV_559422.art_23, path := "", idx := none }, dst := { art := EsLawNational.SV_559513.art_16, path := "", idx := none }, quote := "ibución especial establecida en el Art. 16 de la Ley de Turismo que reciba CORSATUR, hasta un veinte por ci" },
  { src := { art := EsLawNational.SV_559422.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_559422.art_2, path := "lit:d", idx := some 3 }, quote := "establecidas en el literal d) del Art. 2 de esta ley, a excepción del área que ocupa el parque recreativo" },
  { src := { art := EsLawNational.SV_559513.art_18, path := "", idx := none }, dst := { art := EsLawNational.SV_558821.art_246, path := "", idx := none }, quote := "fisco serán las establecidas en el Art. 246 del Código Tributario y para su imposición el Ministerio de Haci" },
  { src := { art := EsLawNational.SV_559513.art_19, path := "", idx := none }, dst := { art := EsLawNational.SV_559513.art_16, path := "", idx := none }, quote := "ibución especial establecida en el Art. 16 de la presente Ley. Dicha asignación podrá ser ampliada, previa" },
  { src := { art := EsLawNational.SV_559513.art_25, path := "", idx := none }, dst := { art := EsLawNational.SV_559513.art_11, path := "lit:c", idx := some 2 }, quote := "nes referidas en el literal c) del Art. 11. f) Negar u obstaculizar la función supervisora de las autorid" },
  { src := { art := EsLawNational.SV_559513.art_27, path := "", idx := none }, dst := { art := EsLawNational.SV_559513.art_25, path := "", idx := none }, quote := "es muy graves las contenidas en el artículo 25, en los literales a), b), c) y d); como infracciones graves las" },
  { src := { art := EsLawNational.SV_559513.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_559513.art_22, path := "", idx := none }, quote := "ional conforme a lo regulado en el Art. 22 de esta Ley, por un monto igual o mayor a veinticinco mil dólare" },
  { src := { art := EsLawNational.SV_559513.art_36, path := "", idx := none }, dst := { art := EsLawNational.SV_559356.art_28, path := "", idx := none }, quote := "ondientes según lo dispuesto en el Art. 28, inciso segundo de la Ley de Impuesto sobre la Renta. (1) d) E" },
  { src := { art := EsLawNational.SV_559555.art_17, path := "", idx := none }, dst := { art := EsLawNational.SV_559555.art_2, path := "", idx := none }, quote := "la el Instituto, de conformidad al Art. 2. (11) t) Gestionar con empresas nacionales o extranjeras las f" },
  { src := { art := EsLawNational.SV_559555.art_25, path := "", idx := none }, dst := { art := EsLawNational.CN.art_148, path := "", idx := none }, quote := "nto del requisito mencionado en el Art. 148 de la Constitución. (4) (5) Administración, Arrendamiento y Com" },
  { src := { art := EsLawNational.SV_559555.art_31, path := "", idx := none }, dst := { art := EsLawNational.CN.art_129, path := "", idx := none }, quote := "o de Ministros, para los fines del artículo 129 de la Constitución. Ausencia de Responsabilidad" }
]
theorem batch_0_ok : batch_0.all Ref.ok = true := by decide

def validRefs : List Ref := batch_0

theorem validRefs_ok : validRefs.all Ref.ok = true := by
  simp [validRefs, batch_0_ok]

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLawNational.Refs.Turismo
