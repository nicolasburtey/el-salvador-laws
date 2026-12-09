import EsLaw.Kernel.Basic
import EsLaw.Laws.LSTC

namespace EsLaw.Refs.LSTC

def validRefs : List Ref := [
  { src := { art := EsLaw.LSTC.art_9, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_14, path := "", idx := none }, quote := "de acuerdo a lo establecido en el artículo 14 de esta Ley. En todo caso, la tasa de interés no podrá modificar" },
  { src := { art := EsLaw.LSTC.art_14, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_9, path := "", idx := none }, quote := "pia o por la causal definida en el artículo 9 de la presente Ley, el titular podrá solicitar la terminación de" },
  { src := { art := EsLaw.LSTC.art_39, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_21, path := "", idx := none }, quote := "ncumplimiento a lo dispuesto en el artículo 21 de la presente Ley. f) Incumplimiento de las obligaciones de l" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_22, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_23, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_24, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_33, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_34, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_40, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_35, path := "", idx := none }, quote := "cumplimiento a lo dispuesto en los artículos 22, 23, 24, 33, 34 y 35 literal d), todos de la presente Ley. e) La reincidencia en in" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_6, path := "", idx := none }, quote := "de acuerdo a lo establecido en los artículos 6 y 7, de la presente Ley. h) El incumplimiento a lo establecido en" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_7, path := "", idx := none }, quote := "de acuerdo a lo establecido en los artículos 6 y 7, de la presente Ley. h) El incumplimiento a lo establecido en" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_8, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_10, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_14, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_25, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_26, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_55, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_56, path := "", idx := none }, quote := "mplimiento a lo establecido en los artículos 8, 10, 14, 25, 26, 55 y 56, todos de la presente Ley. i) La reincidencia en infracciones" },
  { src := { art := EsLaw.LSTC.art_41, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_35_A, path := "", idx := none }, quote := "CONTRAVENCIÓN A LO DISPUESTO EN EL ARTÍCULO 35-A DE ESTA LEY. (2) k) NO ENTREGAR LA CANCELACIÓN DE LA TARJETA Y" },
  { src := { art := EsLaw.LSTC.art_45, path := "", idx := none }, dst := { art := EsLaw.LSTC.art_8, path := "", idx := none }, quote := "umplimiento a lo establecido en el artículo 8 de la presente Ley será sancionado con el límite máximo de multa" }
]

theorem validRefs_ok : validRefs.all Ref.ok = true := by decide

theorem validRefs_sound : ∀ r ∈ validRefs, r.src.art.has r.src.path = true ∧ r.dst.art.live r.dst.path = true :=
  Ref.all_sound validRefs_ok

end EsLaw.Refs.LSTC
