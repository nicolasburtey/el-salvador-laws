import EsLaw.Kernel.Basic

/-! # Ley Contra la Usura (LCU) — D.L. No. 221 (2012, ref. 2022) -/

namespace EsLaw.LCU

def index : LawIndex := {
  law := "LCU",
  title := "Ley Contra la Usura",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "12-A", "12-B", "12-C", "12-D", "12-E", "13", "13-A", "13-B", "14", "15"]
}

def art_1 : Art := { law := "LCU", num := "1", id := "LCU/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LCU", num := "2", id := "LCU/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LCU", num := "3", id := "LCU/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LCU", num := "4", id := "LCU/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_5 : Art := { law := "LCU", num := "5", id := "LCU/5", status := .inForce, subs := [("num:1", .inForce), ("lit:a", .inForce), ("lit:i", .inForce), ("lit:b", .inForce), ("lit:i", .inForce), ("num:2", .inForce), ("lit:i", .inForce), ("num:3", .inForce), ("lit:a", .inForce), ("lit:i", .inForce), ("lit:b", .inForce), ("lit:i", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_6 : Art := { law := "LCU", num := "6", id := "LCU/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LCU", num := "7", id := "LCU/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LCU", num := "8", id := "LCU/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LCU", num := "9", id := "LCU/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LCU", num := "10", id := "LCU/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LCU", num := "11", id := "LCU/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LCU", num := "12", id := "LCU/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_12_A : Art := { law := "LCU", num := "12-A", id := "LCU/12-A", status := .inForce, subs := [] }
def art_12_B : Art := { law := "LCU", num := "12-B", id := "LCU/12-B", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_12_C : Art := { law := "LCU", num := "12-C", id := "LCU/12-C", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_12_D : Art := { law := "LCU", num := "12-D", id := "LCU/12-D", status := .inForce, subs := [] }
def art_12_E : Art := { law := "LCU", num := "12-E", id := "LCU/12-E", status := .inForce, subs := [] }
def art_13 : Art := { law := "LCU", num := "13", id := "LCU/13", status := .inForce, subs := [] }
def art_13_A : Art := { law := "LCU", num := "13-A", id := "LCU/13-A", status := .inForce, subs := [] }
def art_13_B : Art := { law := "LCU", num := "13-B", id := "LCU/13-B", status := .inForce, subs := [] }
def art_14 : Art := { law := "LCU", num := "14", id := "LCU/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LCU", num := "15", id := "LCU/15", status := .inForce, subs := [] }

end EsLaw.LCU
