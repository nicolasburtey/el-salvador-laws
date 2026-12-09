import EsLaw.Kernel.Basic

/-! # Ley de Regulacion de los Servicios de Informacion sobre el Historial de Credito de las Personas (LRSIHC) — D.L. No. 695 (2011) -/

namespace EsLaw.LRSIHC

def index : LawIndex := {
  law := "LRSIHC",
  title := "Ley de Historial de Credito",
  nums := ["1", "2", "2-A", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "14-A", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "28-A", "29", "30", "31", "32", "32-A", "33", "34", "35", "36", "37", "37-A", "38", "39", "40"]
}

def art_1 : Art := { law := "LRSIHC", num := "1", id := "LRSIHC/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LRSIHC", num := "2", id := "LRSIHC/2", status := .inForce, subs := [] }
def art_2_A : Art := { law := "LRSIHC", num := "2-A", id := "LRSIHC/2-A", status := .inForce, subs := [] }
def art_3 : Art := { law := "LRSIHC", num := "3", id := "LRSIHC/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LRSIHC", num := "4", id := "LRSIHC/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_5 : Art := { law := "LRSIHC", num := "5", id := "LRSIHC/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LRSIHC", num := "6", id := "LRSIHC/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LRSIHC", num := "7", id := "LRSIHC/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LRSIHC", num := "8", id := "LRSIHC/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LRSIHC", num := "9", id := "LRSIHC/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LRSIHC", num := "10", id := "LRSIHC/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_11 : Art := { law := "LRSIHC", num := "11", id := "LRSIHC/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LRSIHC", num := "12", id := "LRSIHC/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_13 : Art := { law := "LRSIHC", num := "13", id := "LRSIHC/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LRSIHC", num := "14", id := "LRSIHC/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_14_A : Art := { law := "LRSIHC", num := "14-A", id := "LRSIHC/14-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_15 : Art := { law := "LRSIHC", num := "15", id := "LRSIHC/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LRSIHC", num := "16", id := "LRSIHC/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LRSIHC", num := "17", id := "LRSIHC/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce)] }
def art_18 : Art := { law := "LRSIHC", num := "18", id := "LRSIHC/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:a", .inForce)] }
def art_19 : Art := { law := "LRSIHC", num := "19", id := "LRSIHC/19", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:j", .inForce)] }
def art_20 : Art := { law := "LRSIHC", num := "20", id := "LRSIHC/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LRSIHC", num := "21", id := "LRSIHC/21", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_22 : Art := { law := "LRSIHC", num := "22", id := "LRSIHC/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LRSIHC", num := "23", id := "LRSIHC/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LRSIHC", num := "24", id := "LRSIHC/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "LRSIHC", num := "25", id := "LRSIHC/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "LRSIHC", num := "26", id := "LRSIHC/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LRSIHC", num := "27", id := "LRSIHC/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "LRSIHC", num := "28", id := "LRSIHC/28", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_28_A : Art := { law := "LRSIHC", num := "28-A", id := "LRSIHC/28-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_29 : Art := { law := "LRSIHC", num := "29", id := "LRSIHC/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_30 : Art := { law := "LRSIHC", num := "30", id := "LRSIHC/30", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_31 : Art := { law := "LRSIHC", num := "31", id := "LRSIHC/31", status := .derogated, subs := [] }
def art_32 : Art := { law := "LRSIHC", num := "32", id := "LRSIHC/32", status := .inForce, subs := [] }
def art_32_A : Art := { law := "LRSIHC", num := "32-A", id := "LRSIHC/32-A", status := .inForce, subs := [] }
def art_33 : Art := { law := "LRSIHC", num := "33", id := "LRSIHC/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "LRSIHC", num := "34", id := "LRSIHC/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LRSIHC", num := "35", id := "LRSIHC/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LRSIHC", num := "36", id := "LRSIHC/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LRSIHC", num := "37", id := "LRSIHC/37", status := .inForce, subs := [] }
def art_37_A : Art := { law := "LRSIHC", num := "37-A", id := "LRSIHC/37-A", status := .inForce, subs := [] }
def art_38 : Art := { law := "LRSIHC", num := "38", id := "LRSIHC/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LRSIHC", num := "39", id := "LRSIHC/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "LRSIHC", num := "40", id := "LRSIHC/40", status := .inForce, subs := [] }

end EsLaw.LRSIHC
