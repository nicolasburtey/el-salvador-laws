import EsLaw.Kernel.Basic

/-! # Ley de Bancos de Inversion (LBI) — D.L. No. 376 (2025) -/

namespace EsLaw.LBI

def index : LawIndex := {
  law := "LBI",
  title := "Ley de Bancos de Inversion",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73"]
}

def art_1 : Art := { law := "LBI", num := "1", id := "LBI/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LBI", num := "2", id := "LBI/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LBI", num := "3", id := "LBI/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LBI", num := "4", id := "LBI/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_5 : Art := { law := "LBI", num := "5", id := "LBI/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LBI", num := "6", id := "LBI/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LBI", num := "7", id := "LBI/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LBI", num := "8", id := "LBI/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LBI", num := "9", id := "LBI/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LBI", num := "10", id := "LBI/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_11 : Art := { law := "LBI", num := "11", id := "LBI/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LBI", num := "12", id := "LBI/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "LBI", num := "13", id := "LBI/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LBI", num := "14", id := "LBI/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LBI", num := "15", id := "LBI/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LBI", num := "16", id := "LBI/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LBI", num := "17", id := "LBI/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_18 : Art := { law := "LBI", num := "18", id := "LBI/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_19 : Art := { law := "LBI", num := "19", id := "LBI/19", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_20 : Art := { law := "LBI", num := "20", id := "LBI/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LBI", num := "21", id := "LBI/21", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_22 : Art := { law := "LBI", num := "22", id := "LBI/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LBI", num := "23", id := "LBI/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LBI", num := "24", id := "LBI/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_25 : Art := { law := "LBI", num := "25", id := "LBI/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_26 : Art := { law := "LBI", num := "26", id := "LBI/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LBI", num := "27", id := "LBI/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "LBI", num := "28", id := "LBI/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LBI", num := "29", id := "LBI/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_30 : Art := { law := "LBI", num := "30", id := "LBI/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LBI", num := "31", id := "LBI/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LBI", num := "32", id := "LBI/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LBI", num := "33", id := "LBI/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_34 : Art := { law := "LBI", num := "34", id := "LBI/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LBI", num := "35", id := "LBI/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LBI", num := "36", id := "LBI/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LBI", num := "37", id := "LBI/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LBI", num := "38", id := "LBI/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LBI", num := "39", id := "LBI/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "LBI", num := "40", id := "LBI/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "LBI", num := "41", id := "LBI/41", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_42 : Art := { law := "LBI", num := "42", id := "LBI/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LBI", num := "43", id := "LBI/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LBI", num := "44", id := "LBI/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LBI", num := "45", id := "LBI/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LBI", num := "46", id := "LBI/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LBI", num := "47", id := "LBI/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "LBI", num := "48", id := "LBI/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LBI", num := "49", id := "LBI/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "LBI", num := "50", id := "LBI/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LBI", num := "51", id := "LBI/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "LBI", num := "52", id := "LBI/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "LBI", num := "53", id := "LBI/53", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_54 : Art := { law := "LBI", num := "54", id := "LBI/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "LBI", num := "55", id := "LBI/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LBI", num := "56", id := "LBI/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "LBI", num := "57", id := "LBI/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LBI", num := "58", id := "LBI/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "LBI", num := "59", id := "LBI/59", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_60 : Art := { law := "LBI", num := "60", id := "LBI/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LBI", num := "61", id := "LBI/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LBI", num := "62", id := "LBI/62", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_63 : Art := { law := "LBI", num := "63", id := "LBI/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LBI", num := "64", id := "LBI/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LBI", num := "65", id := "LBI/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LBI", num := "66", id := "LBI/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "LBI", num := "67", id := "LBI/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "LBI", num := "68", id := "LBI/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "LBI", num := "69", id := "LBI/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "LBI", num := "70", id := "LBI/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "LBI", num := "71", id := "LBI/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "LBI", num := "72", id := "LBI/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "LBI", num := "73", id := "LBI/73", status := .inForce, subs := [] }

end EsLaw.LBI
