import EsLaw.Kernel.Basic

/-! # Ley del Sistema de Tarjetas de Credito (LSTC) — D.L. No. 210 (2009) -/

namespace EsLaw.LSTC

def index : LawIndex := {
  law := "LSTC",
  title := "Ley de Tarjetas de Credito",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "11-A", "12", "13", "14", "15", "16", "17", "18", "19", "19-A", "20", "20-A", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "35-A", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "52-A", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66"]
}

def art_1 : Art := { law := "LSTC", num := "1", id := "LSTC/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LSTC", num := "2", id := "LSTC/2", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce)] }
def art_3 : Art := { law := "LSTC", num := "3", id := "LSTC/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LSTC", num := "4", id := "LSTC/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LSTC", num := "5", id := "LSTC/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_6 : Art := { law := "LSTC", num := "6", id := "LSTC/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_7 : Art := { law := "LSTC", num := "7", id := "LSTC/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_8 : Art := { law := "LSTC", num := "8", id := "LSTC/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LSTC", num := "9", id := "LSTC/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LSTC", num := "10", id := "LSTC/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LSTC", num := "11", id := "LSTC/11", status := .inForce, subs := [] }
def art_11_A : Art := { law := "LSTC", num := "11-A", id := "LSTC/11-A", status := .inForce, subs := [] }
def art_12 : Art := { law := "LSTC", num := "12", id := "LSTC/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "LSTC", num := "13", id := "LSTC/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LSTC", num := "14", id := "LSTC/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LSTC", num := "15", id := "LSTC/15", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_16 : Art := { law := "LSTC", num := "16", id := "LSTC/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LSTC", num := "17", id := "LSTC/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "LSTC", num := "18", id := "LSTC/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_19 : Art := { law := "LSTC", num := "19", id := "LSTC/19", status := .inForce, subs := [] }
def art_19_A : Art := { law := "LSTC", num := "19-A", id := "LSTC/19-A", status := .inForce, subs := [] }
def art_20 : Art := { law := "LSTC", num := "20", id := "LSTC/20", status := .inForce, subs := [] }
def art_20_A : Art := { law := "LSTC", num := "20-A", id := "LSTC/20-A", status := .inForce, subs := [] }
def art_21 : Art := { law := "LSTC", num := "21", id := "LSTC/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LSTC", num := "22", id := "LSTC/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LSTC", num := "23", id := "LSTC/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LSTC", num := "24", id := "LSTC/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_25 : Art := { law := "LSTC", num := "25", id := "LSTC/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "LSTC", num := "26", id := "LSTC/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LSTC", num := "27", id := "LSTC/27", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_28 : Art := { law := "LSTC", num := "28", id := "LSTC/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LSTC", num := "29", id := "LSTC/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "LSTC", num := "30", id := "LSTC/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LSTC", num := "31", id := "LSTC/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LSTC", num := "32", id := "LSTC/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LSTC", num := "33", id := "LSTC/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "LSTC", num := "34", id := "LSTC/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LSTC", num := "35", id := "LSTC/35", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_35_A : Art := { law := "LSTC", num := "35-A", id := "LSTC/35-A", status := .inForce, subs := [] }
def art_36 : Art := { law := "LSTC", num := "36", id := "LSTC/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LSTC", num := "37", id := "LSTC/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LSTC", num := "38", id := "LSTC/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LSTC", num := "39", id := "LSTC/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_40 : Art := { law := "LSTC", num := "40", id := "LSTC/40", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_41 : Art := { law := "LSTC", num := "41", id := "LSTC/41", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_42 : Art := { law := "LSTC", num := "42", id := "LSTC/42", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_43 : Art := { law := "LSTC", num := "43", id := "LSTC/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LSTC", num := "44", id := "LSTC/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LSTC", num := "45", id := "LSTC/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LSTC", num := "46", id := "LSTC/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LSTC", num := "47", id := "LSTC/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "LSTC", num := "48", id := "LSTC/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LSTC", num := "49", id := "LSTC/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "LSTC", num := "50", id := "LSTC/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LSTC", num := "51", id := "LSTC/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "LSTC", num := "52", id := "LSTC/52", status := .inForce, subs := [] }
def art_52_A : Art := { law := "LSTC", num := "52-A", id := "LSTC/52-A", status := .inForce, subs := [] }
def art_53 : Art := { law := "LSTC", num := "53", id := "LSTC/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LSTC", num := "54", id := "LSTC/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "LSTC", num := "55", id := "LSTC/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LSTC", num := "56", id := "LSTC/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "LSTC", num := "57", id := "LSTC/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LSTC", num := "58", id := "LSTC/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "LSTC", num := "59", id := "LSTC/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LSTC", num := "60", id := "LSTC/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LSTC", num := "61", id := "LSTC/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LSTC", num := "62", id := "LSTC/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "LSTC", num := "63", id := "LSTC/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LSTC", num := "64", id := "LSTC/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LSTC", num := "65", id := "LSTC/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LSTC", num := "66", id := "LSTC/66", status := .inForce, subs := [] }

end EsLaw.LSTC
