import EsLaw.Kernel.Basic

/-! # Ley de Privatizacion de los Bancos Comerciales y de las Asociaciones de Ahorro y Prestamo (LPB) — D.L. No. 640 (1990) -/

namespace EsLaw.LPB

def index : LawIndex := {
  law := "LPB",
  title := "Ley de Privatizacion de Bancos",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "16-A", "17", "18", "19", "20", "21", "22", "23", "24"]
}

def art_1 : Art := { law := "LPB", num := "1", id := "LPB/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LPB", num := "2", id := "LPB/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LPB", num := "3", id := "LPB/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_4 : Art := { law := "LPB", num := "4", id := "LPB/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LPB", num := "5", id := "LPB/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LPB", num := "6", id := "LPB/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LPB", num := "7", id := "LPB/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_8 : Art := { law := "LPB", num := "8", id := "LPB/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LPB", num := "9", id := "LPB/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LPB", num := "10", id := "LPB/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LPB", num := "11", id := "LPB/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LPB", num := "12", id := "LPB/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "LPB", num := "13", id := "LPB/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LPB", num := "14", id := "LPB/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LPB", num := "15", id := "LPB/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LPB", num := "16", id := "LPB/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_16_A : Art := { law := "LPB", num := "16-A", id := "LPB/16-A", status := .inForce, subs := [] }
def art_17 : Art := { law := "LPB", num := "17", id := "LPB/17", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_18 : Art := { law := "LPB", num := "18", id := "LPB/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "LPB", num := "19", id := "LPB/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LPB", num := "20", id := "LPB/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LPB", num := "21", id := "LPB/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LPB", num := "22", id := "LPB/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LPB", num := "23", id := "LPB/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LPB", num := "24", id := "LPB/24", status := .inForce, subs := [] }

end EsLaw.LPB
