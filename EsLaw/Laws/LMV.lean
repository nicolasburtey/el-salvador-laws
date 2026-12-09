import EsLaw.Kernel.Basic

/-! # Ley del Mercado de Valores (LMV) — D.L. No. 809 (1994) -/

namespace EsLaw.LMV

def index : LawIndex := {
  law := "LMV",
  title := "Ley del Mercado de Valores",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "9-A", "9-B", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "60-A", "61", "62", "63", "64", "65", "66", "67", "67-A", "68", "69", "70", "71", "72", "72-A", "73", "73-B", "73-C", "74", "75", "76", "77", "78", "79", "79-A", "79-B", "79-C", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "89-A", "90", "91", "92", "93", "94", "95", "95-A", "95-B", "95-C", "95-D", "95-E", "95-F", "95-G", "95-H", "95-I", "95-J", "96", "97", "98", "99", "99-A", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "112-A", "112-B", "113", "113-A", "113-B", "113-C", "114", "115", "116", "117", "118", "119", "119-A", "120"]
}

def art_1 : Art := { law := "LMV", num := "1", id := "LMV/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LMV", num := "2", id := "LMV/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LMV", num := "3", id := "LMV/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LMV", num := "4", id := "LMV/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LMV", num := "5", id := "LMV/5", status := .inForce, subs := [("lit:a", .derogated), ("lit:b", .derogated), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce)] }
def art_6 : Art := { law := "LMV", num := "6", id := "LMV/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce)] }
def art_7 : Art := { law := "LMV", num := "7", id := "LMV/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LMV", num := "8", id := "LMV/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LMV", num := "9", id := "LMV/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:d", .inForce)] }
def art_9_A : Art := { law := "LMV", num := "9-A", id := "LMV/9-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_9_B : Art := { law := "LMV", num := "9-B", id := "LMV/9-B", status := .inForce, subs := [] }
def art_10 : Art := { law := "LMV", num := "10", id := "LMV/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_11 : Art := { law := "LMV", num := "11", id := "LMV/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LMV", num := "12", id := "LMV/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_13 : Art := { law := "LMV", num := "13", id := "LMV/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LMV", num := "14", id := "LMV/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LMV", num := "15", id := "LMV/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LMV", num := "16", id := "LMV/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_17 : Art := { law := "LMV", num := "17", id := "LMV/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("lit:c", .inForce)] }
def art_18 : Art := { law := "LMV", num := "18", id := "LMV/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_19 : Art := { law := "LMV", num := "19", id := "LMV/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LMV", num := "20", id := "LMV/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LMV", num := "21", id := "LMV/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LMV", num := "22", id := "LMV/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LMV", num := "23", id := "LMV/23", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_24 : Art := { law := "LMV", num := "24", id := "LMV/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "LMV", num := "25", id := "LMV/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_26 : Art := { law := "LMV", num := "26", id := "LMV/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LMV", num := "27", id := "LMV/27", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_28 : Art := { law := "LMV", num := "28", id := "LMV/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LMV", num := "29", id := "LMV/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_30 : Art := { law := "LMV", num := "30", id := "LMV/30", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_31 : Art := { law := "LMV", num := "31", id := "LMV/31", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_32 : Art := { law := "LMV", num := "32", id := "LMV/32", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_33 : Art := { law := "LMV", num := "33", id := "LMV/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "LMV", num := "34", id := "LMV/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LMV", num := "35", id := "LMV/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LMV", num := "36", id := "LMV/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LMV", num := "37", id := "LMV/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LMV", num := "38", id := "LMV/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LMV", num := "39", id := "LMV/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_40 : Art := { law := "LMV", num := "40", id := "LMV/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "LMV", num := "41", id := "LMV/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "LMV", num := "42", id := "LMV/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LMV", num := "43", id := "LMV/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LMV", num := "44", id := "LMV/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LMV", num := "45", id := "LMV/45", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_46 : Art := { law := "LMV", num := "46", id := "LMV/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LMV", num := "47", id := "LMV/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "LMV", num := "48", id := "LMV/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LMV", num := "49", id := "LMV/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "LMV", num := "50", id := "LMV/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LMV", num := "51", id := "LMV/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "LMV", num := "52", id := "LMV/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "LMV", num := "53", id := "LMV/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LMV", num := "54", id := "LMV/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "LMV", num := "55", id := "LMV/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LMV", num := "56", id := "LMV/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "LMV", num := "57", id := "LMV/57", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_58 : Art := { law := "LMV", num := "58", id := "LMV/58", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_59 : Art := { law := "LMV", num := "59", id := "LMV/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LMV", num := "60", id := "LMV/60", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_60_A : Art := { law := "LMV", num := "60-A", id := "LMV/60-A", status := .inForce, subs := [] }
def art_61 : Art := { law := "LMV", num := "61", id := "LMV/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LMV", num := "62", id := "LMV/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "LMV", num := "63", id := "LMV/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LMV", num := "64", id := "LMV/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LMV", num := "65", id := "LMV/65", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_66 : Art := { law := "LMV", num := "66", id := "LMV/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "LMV", num := "67", id := "LMV/67", status := .inForce, subs := [] }
def art_67_A : Art := { law := "LMV", num := "67-A", id := "LMV/67-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_68 : Art := { law := "LMV", num := "68", id := "LMV/68", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_69 : Art := { law := "LMV", num := "69", id := "LMV/69", status := .derogated, subs := [] }
def art_70 : Art := { law := "LMV", num := "70", id := "LMV/70", status := .derogated, subs := [] }
def art_71 : Art := { law := "LMV", num := "71", id := "LMV/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "LMV", num := "72", id := "LMV/72", status := .inForce, subs := [] }
def art_72_A : Art := { law := "LMV", num := "72-A", id := "LMV/72-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_73 : Art := { law := "LMV", num := "73", id := "LMV/73", status := .inForce, subs := [] }
def art_73_B : Art := { law := "LMV", num := "73-B", id := "LMV/73-B", status := .inForce, subs := [] }
def art_73_C : Art := { law := "LMV", num := "73-C", id := "LMV/73-C", status := .inForce, subs := [] }
def art_74 : Art := { law := "LMV", num := "74", id := "LMV/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "LMV", num := "75", id := "LMV/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "LMV", num := "76", id := "LMV/76", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_77 : Art := { law := "LMV", num := "77", id := "LMV/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "LMV", num := "78", id := "LMV/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "LMV", num := "79", id := "LMV/79", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_79_A : Art := { law := "LMV", num := "79-A", id := "LMV/79-A", status := .derogated, subs := [] }
def art_79_B : Art := { law := "LMV", num := "79-B", id := "LMV/79-B", status := .derogated, subs := [] }
def art_79_C : Art := { law := "LMV", num := "79-C", id := "LMV/79-C", status := .inForce, subs := [] }
def art_80 : Art := { law := "LMV", num := "80", id := "LMV/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "LMV", num := "81", id := "LMV/81", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_82 : Art := { law := "LMV", num := "82", id := "LMV/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "LMV", num := "83", id := "LMV/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "LMV", num := "84", id := "LMV/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "LMV", num := "85", id := "LMV/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "LMV", num := "86", id := "LMV/86", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_87 : Art := { law := "LMV", num := "87", id := "LMV/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "LMV", num := "88", id := "LMV/88", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_89 : Art := { law := "LMV", num := "89", id := "LMV/89", status := .inForce, subs := [("lit:a", .inForce), ("lit:a", .inForce)] }
def art_89_A : Art := { law := "LMV", num := "89-A", id := "LMV/89-A", status := .inForce, subs := [] }
def art_90 : Art := { law := "LMV", num := "90", id := "LMV/90", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_91 : Art := { law := "LMV", num := "91", id := "LMV/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "LMV", num := "92", id := "LMV/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "LMV", num := "93", id := "LMV/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "LMV", num := "94", id := "LMV/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "LMV", num := "95", id := "LMV/95", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_95_A : Art := { law := "LMV", num := "95-A", id := "LMV/95-A", status := .inForce, subs := [] }
def art_95_B : Art := { law := "LMV", num := "95-B", id := "LMV/95-B", status := .inForce, subs := [] }
def art_95_C : Art := { law := "LMV", num := "95-C", id := "LMV/95-C", status := .inForce, subs := [] }
def art_95_D : Art := { law := "LMV", num := "95-D", id := "LMV/95-D", status := .inForce, subs := [] }
def art_95_E : Art := { law := "LMV", num := "95-E", id := "LMV/95-E", status := .inForce, subs := [] }
def art_95_F : Art := { law := "LMV", num := "95-F", id := "LMV/95-F", status := .inForce, subs := [] }
def art_95_G : Art := { law := "LMV", num := "95-G", id := "LMV/95-G", status := .inForce, subs := [] }
def art_95_H : Art := { law := "LMV", num := "95-H", id := "LMV/95-H", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_95_I : Art := { law := "LMV", num := "95-I", id := "LMV/95-I", status := .inForce, subs := [] }
def art_95_J : Art := { law := "LMV", num := "95-J", id := "LMV/95-J", status := .inForce, subs := [] }
def art_96 : Art := { law := "LMV", num := "96", id := "LMV/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "LMV", num := "97", id := "LMV/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "LMV", num := "98", id := "LMV/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "LMV", num := "99", id := "LMV/99", status := .inForce, subs := [] }
def art_99_A : Art := { law := "LMV", num := "99-A", id := "LMV/99-A", status := .inForce, subs := [] }
def art_100 : Art := { law := "LMV", num := "100", id := "LMV/100", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_101 : Art := { law := "LMV", num := "101", id := "LMV/101", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_102 : Art := { law := "LMV", num := "102", id := "LMV/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "LMV", num := "103", id := "LMV/103", status := .inForce, subs := [] }
def art_104 : Art := { law := "LMV", num := "104", id := "LMV/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "LMV", num := "105", id := "LMV/105", status := .inForce, subs := [] }
def art_106 : Art := { law := "LMV", num := "106", id := "LMV/106", status := .inForce, subs := [] }
def art_107 : Art := { law := "LMV", num := "107", id := "LMV/107", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_108 : Art := { law := "LMV", num := "108", id := "LMV/108", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_109 : Art := { law := "LMV", num := "109", id := "LMV/109", status := .inForce, subs := [] }
def art_110 : Art := { law := "LMV", num := "110", id := "LMV/110", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_111 : Art := { law := "LMV", num := "111", id := "LMV/111", status := .inForce, subs := [] }
def art_112 : Art := { law := "LMV", num := "112", id := "LMV/112", status := .inForce, subs := [] }
def art_112_A : Art := { law := "LMV", num := "112-A", id := "LMV/112-A", status := .inForce, subs := [] }
def art_112_B : Art := { law := "LMV", num := "112-B", id := "LMV/112-B", status := .inForce, subs := [] }
def art_113 : Art := { law := "LMV", num := "113", id := "LMV/113", status := .derogated, subs := [] }
def art_113_A : Art := { law := "LMV", num := "113-A", id := "LMV/113-A", status := .derogated, subs := [] }
def art_113_B : Art := { law := "LMV", num := "113-B", id := "LMV/113-B", status := .derogated, subs := [] }
def art_113_C : Art := { law := "LMV", num := "113-C", id := "LMV/113-C", status := .derogated, subs := [] }
def art_114 : Art := { law := "LMV", num := "114", id := "LMV/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "LMV", num := "115", id := "LMV/115", status := .inForce, subs := [] }
def art_116 : Art := { law := "LMV", num := "116", id := "LMV/116", status := .derogated, subs := [] }
def art_117 : Art := { law := "LMV", num := "117", id := "LMV/117", status := .inForce, subs := [] }
def art_118 : Art := { law := "LMV", num := "118", id := "LMV/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "LMV", num := "119", id := "LMV/119", status := .inForce, subs := [] }
def art_119_A : Art := { law := "LMV", num := "119-A", id := "LMV/119-A", status := .inForce, subs := [] }
def art_120 : Art := { law := "LMV", num := "120", id := "LMV/120", status := .inForce, subs := [] }

end EsLaw.LMV
