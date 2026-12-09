import EsLaw.Kernel.Basic

/-! # Ley de Titularizacion de Activos (LTA) — D.L. No. 470 (2007) -/

namespace EsLaw.LTA

def index : LawIndex := {
  law := "LTA",
  title := "Ley de Titularizacion de Activos",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "47-A", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97"]
}

def art_1 : Art := { law := "LTA", num := "1", id := "LTA/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LTA", num := "2", id := "LTA/2", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_3 : Art := { law := "LTA", num := "3", id := "LTA/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LTA", num := "4", id := "LTA/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LTA", num := "5", id := "LTA/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_6 : Art := { law := "LTA", num := "6", id := "LTA/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LTA", num := "7", id := "LTA/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LTA", num := "8", id := "LTA/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LTA", num := "9", id := "LTA/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LTA", num := "10", id := "LTA/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LTA", num := "11", id := "LTA/11", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_12 : Art := { law := "LTA", num := "12", id := "LTA/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_13 : Art := { law := "LTA", num := "13", id := "LTA/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LTA", num := "14", id := "LTA/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LTA", num := "15", id := "LTA/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LTA", num := "16", id := "LTA/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_17 : Art := { law := "LTA", num := "17", id := "LTA/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "LTA", num := "18", id := "LTA/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "LTA", num := "19", id := "LTA/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LTA", num := "20", id := "LTA/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LTA", num := "21", id := "LTA/21", status := .inForce, subs := [("num:11", .inForce), ("num:21", .inForce), ("num:31", .inForce)] }
def art_22 : Art := { law := "LTA", num := "22", id := "LTA/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_23 : Art := { law := "LTA", num := "23", id := "LTA/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LTA", num := "24", id := "LTA/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_25 : Art := { law := "LTA", num := "25", id := "LTA/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "LTA", num := "26", id := "LTA/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LTA", num := "27", id := "LTA/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "LTA", num := "28", id := "LTA/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LTA", num := "29", id := "LTA/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "LTA", num := "30", id := "LTA/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LTA", num := "31", id := "LTA/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LTA", num := "32", id := "LTA/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LTA", num := "33", id := "LTA/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "LTA", num := "34", id := "LTA/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LTA", num := "35", id := "LTA/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LTA", num := "36", id := "LTA/36", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_37 : Art := { law := "LTA", num := "37", id := "LTA/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LTA", num := "38", id := "LTA/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LTA", num := "39", id := "LTA/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "LTA", num := "40", id := "LTA/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "LTA", num := "41", id := "LTA/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "LTA", num := "42", id := "LTA/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LTA", num := "43", id := "LTA/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LTA", num := "44", id := "LTA/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LTA", num := "45", id := "LTA/45", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_46 : Art := { law := "LTA", num := "46", id := "LTA/46", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_47 : Art := { law := "LTA", num := "47", id := "LTA/47", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_47_A : Art := { law := "LTA", num := "47-A", id := "LTA/47-A", status := .inForce, subs := [] }
def art_48 : Art := { law := "LTA", num := "48", id := "LTA/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LTA", num := "49", id := "LTA/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "LTA", num := "50", id := "LTA/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LTA", num := "51", id := "LTA/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "LTA", num := "52", id := "LTA/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "LTA", num := "53", id := "LTA/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LTA", num := "54", id := "LTA/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "LTA", num := "55", id := "LTA/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LTA", num := "56", id := "LTA/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "LTA", num := "57", id := "LTA/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LTA", num := "58", id := "LTA/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "LTA", num := "59", id := "LTA/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LTA", num := "60", id := "LTA/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LTA", num := "61", id := "LTA/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LTA", num := "62", id := "LTA/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "LTA", num := "63", id := "LTA/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LTA", num := "64", id := "LTA/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LTA", num := "65", id := "LTA/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LTA", num := "66", id := "LTA/66", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_67 : Art := { law := "LTA", num := "67", id := "LTA/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "LTA", num := "68", id := "LTA/68", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_69 : Art := { law := "LTA", num := "69", id := "LTA/69", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_70 : Art := { law := "LTA", num := "70", id := "LTA/70", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_71 : Art := { law := "LTA", num := "71", id := "LTA/71", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_72 : Art := { law := "LTA", num := "72", id := "LTA/72", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_73 : Art := { law := "LTA", num := "73", id := "LTA/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "LTA", num := "74", id := "LTA/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "LTA", num := "75", id := "LTA/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "LTA", num := "76", id := "LTA/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "LTA", num := "77", id := "LTA/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "LTA", num := "78", id := "LTA/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "LTA", num := "79", id := "LTA/79", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_80 : Art := { law := "LTA", num := "80", id := "LTA/80", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_81 : Art := { law := "LTA", num := "81", id := "LTA/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "LTA", num := "82", id := "LTA/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "LTA", num := "83", id := "LTA/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "LTA", num := "84", id := "LTA/84", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_85 : Art := { law := "LTA", num := "85", id := "LTA/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "LTA", num := "86", id := "LTA/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "LTA", num := "87", id := "LTA/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "LTA", num := "88", id := "LTA/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "LTA", num := "89", id := "LTA/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "LTA", num := "90", id := "LTA/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "LTA", num := "91", id := "LTA/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "LTA", num := "92", id := "LTA/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "LTA", num := "93", id := "LTA/93", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_94 : Art := { law := "LTA", num := "94", id := "LTA/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "LTA", num := "95", id := "LTA/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "LTA", num := "96", id := "LTA/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "LTA", num := "97", id := "LTA/97", status := .inForce, subs := [] }

end EsLaw.LTA
