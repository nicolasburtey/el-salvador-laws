import EsLaw.Kernel.Basic

/-! # Ley para Facilitar la Inclusion Financiera (LFIF) — D.L. No. 72 (2015) -/

namespace EsLaw.LFIF

def index : LawIndex := {
  law := "LFIF",
  title := "Ley de Inclusion Financiera",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "20-A", "20-B", "20-C", "20-D", "20-E", "21", "22", "23", "24", "25", "26"]
}

def art_1 : Art := { law := "LFIF", num := "1", id := "LFIF/1", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_2 : Art := { law := "LFIF", num := "2", id := "LFIF/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LFIF", num := "3", id := "LFIF/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_4 : Art := { law := "LFIF", num := "4", id := "LFIF/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LFIF", num := "5", id := "LFIF/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LFIF", num := "6", id := "LFIF/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_7 : Art := { law := "LFIF", num := "7", id := "LFIF/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_8 : Art := { law := "LFIF", num := "8", id := "LFIF/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LFIF", num := "9", id := "LFIF/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LFIF", num := "10", id := "LFIF/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LFIF", num := "11", id := "LFIF/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LFIF", num := "12", id := "LFIF/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .derogated), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_13 : Art := { law := "LFIF", num := "13", id := "LFIF/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LFIF", num := "14", id := "LFIF/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LFIF", num := "15", id := "LFIF/15", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_16 : Art := { law := "LFIF", num := "16", id := "LFIF/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LFIF", num := "17", id := "LFIF/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "LFIF", num := "18", id := "LFIF/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_19 : Art := { law := "LFIF", num := "19", id := "LFIF/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LFIF", num := "20", id := "LFIF/20", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_20_A : Art := { law := "LFIF", num := "20-A", id := "LFIF/20-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:i", .inForce), ("lit:b", .inForce), ("lit:i", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_20_B : Art := { law := "LFIF", num := "20-B", id := "LFIF/20-B", status := .inForce, subs := [] }
def art_20_C : Art := { law := "LFIF", num := "20-C", id := "LFIF/20-C", status := .inForce, subs := [] }
def art_20_D : Art := { law := "LFIF", num := "20-D", id := "LFIF/20-D", status := .inForce, subs := [] }
def art_20_E : Art := { law := "LFIF", num := "20-E", id := "LFIF/20-E", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce)] }
def art_21 : Art := { law := "LFIF", num := "21", id := "LFIF/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LFIF", num := "22", id := "LFIF/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LFIF", num := "23", id := "LFIF/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LFIF", num := "24", id := "LFIF/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "LFIF", num := "25", id := "LFIF/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "LFIF", num := "26", id := "LFIF/26", status := .inForce, subs := [] }

end EsLaw.LFIF
