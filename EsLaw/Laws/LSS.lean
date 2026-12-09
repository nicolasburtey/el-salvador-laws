import EsLaw.Kernel.Basic

/-! # Ley de Sociedades de Seguros (LSS) — D.L. No. 844 (1996) -/

namespace EsLaw.LSS

def index : LawIndex := {
  law := "LSS",
  title := "Ley de Sociedades de Seguros",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127"]
}

def art_1 : Art := { law := "LSS", num := "1", id := "LSS/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LSS", num := "2", id := "LSS/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LSS", num := "3", id := "LSS/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LSS", num := "4", id := "LSS/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LSS", num := "5", id := "LSS/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_6 : Art := { law := "LSS", num := "6", id := "LSS/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_7 : Art := { law := "LSS", num := "7", id := "LSS/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LSS", num := "8", id := "LSS/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LSS", num := "9", id := "LSS/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LSS", num := "10", id := "LSS/10", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_11 : Art := { law := "LSS", num := "11", id := "LSS/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LSS", num := "12", id := "LSS/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_13 : Art := { law := "LSS", num := "13", id := "LSS/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LSS", num := "14", id := "LSS/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_15 : Art := { law := "LSS", num := "15", id := "LSS/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LSS", num := "16", id := "LSS/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LSS", num := "17", id := "LSS/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "LSS", num := "18", id := "LSS/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "LSS", num := "19", id := "LSS/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LSS", num := "20", id := "LSS/20", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_21 : Art := { law := "LSS", num := "21", id := "LSS/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LSS", num := "22", id := "LSS/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LSS", num := "23", id := "LSS/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LSS", num := "24", id := "LSS/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_25 : Art := { law := "LSS", num := "25", id := "LSS/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_26 : Art := { law := "LSS", num := "26", id := "LSS/26", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_27 : Art := { law := "LSS", num := "27", id := "LSS/27", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_28 : Art := { law := "LSS", num := "28", id := "LSS/28", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_29 : Art := { law := "LSS", num := "29", id := "LSS/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_30 : Art := { law := "LSS", num := "30", id := "LSS/30", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_31 : Art := { law := "LSS", num := "31", id := "LSS/31", status := .inForce, subs := [("lit:a", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("lit:c", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_32 : Art := { law := "LSS", num := "32", id := "LSS/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LSS", num := "33", id := "LSS/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_34 : Art := { law := "LSS", num := "34", id := "LSS/34", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce)] }
def art_35 : Art := { law := "LSS", num := "35", id := "LSS/35", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_36 : Art := { law := "LSS", num := "36", id := "LSS/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LSS", num := "37", id := "LSS/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LSS", num := "38", id := "LSS/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LSS", num := "39", id := "LSS/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_40 : Art := { law := "LSS", num := "40", id := "LSS/40", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_41 : Art := { law := "LSS", num := "41", id := "LSS/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "LSS", num := "42", id := "LSS/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LSS", num := "43", id := "LSS/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LSS", num := "44", id := "LSS/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LSS", num := "45", id := "LSS/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LSS", num := "46", id := "LSS/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LSS", num := "47", id := "LSS/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "LSS", num := "48", id := "LSS/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LSS", num := "49", id := "LSS/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "LSS", num := "50", id := "LSS/50", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_51 : Art := { law := "LSS", num := "51", id := "LSS/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "LSS", num := "52", id := "LSS/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "LSS", num := "53", id := "LSS/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LSS", num := "54", id := "LSS/54", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_55 : Art := { law := "LSS", num := "55", id := "LSS/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LSS", num := "56", id := "LSS/56", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_57 : Art := { law := "LSS", num := "57", id := "LSS/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LSS", num := "58", id := "LSS/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "LSS", num := "59", id := "LSS/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LSS", num := "60", id := "LSS/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LSS", num := "61", id := "LSS/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LSS", num := "62", id := "LSS/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "LSS", num := "63", id := "LSS/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LSS", num := "64", id := "LSS/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LSS", num := "65", id := "LSS/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LSS", num := "66", id := "LSS/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "LSS", num := "67", id := "LSS/67", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_68 : Art := { law := "LSS", num := "68", id := "LSS/68", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_69 : Art := { law := "LSS", num := "69", id := "LSS/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "LSS", num := "70", id := "LSS/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "LSS", num := "71", id := "LSS/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "LSS", num := "72", id := "LSS/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "LSS", num := "73", id := "LSS/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "LSS", num := "74", id := "LSS/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "LSS", num := "75", id := "LSS/75", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_76 : Art := { law := "LSS", num := "76", id := "LSS/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "LSS", num := "77", id := "LSS/77", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_78 : Art := { law := "LSS", num := "78", id := "LSS/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "LSS", num := "79", id := "LSS/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "LSS", num := "80", id := "LSS/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "LSS", num := "81", id := "LSS/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "LSS", num := "82", id := "LSS/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "LSS", num := "83", id := "LSS/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "LSS", num := "84", id := "LSS/84", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_85 : Art := { law := "LSS", num := "85", id := "LSS/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "LSS", num := "86", id := "LSS/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "LSS", num := "87", id := "LSS/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "LSS", num := "88", id := "LSS/88", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_89 : Art := { law := "LSS", num := "89", id := "LSS/89", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_90 : Art := { law := "LSS", num := "90", id := "LSS/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "LSS", num := "91", id := "LSS/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "LSS", num := "92", id := "LSS/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "LSS", num := "93", id := "LSS/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "LSS", num := "94", id := "LSS/94", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_95 : Art := { law := "LSS", num := "95", id := "LSS/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "LSS", num := "96", id := "LSS/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "LSS", num := "97", id := "LSS/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "LSS", num := "98", id := "LSS/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "LSS", num := "99", id := "LSS/99", status := .inForce, subs := [] }
def art_100 : Art := { law := "LSS", num := "100", id := "LSS/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "LSS", num := "101", id := "LSS/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "LSS", num := "102", id := "LSS/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "LSS", num := "103", id := "LSS/103", status := .inForce, subs := [] }
def art_104 : Art := { law := "LSS", num := "104", id := "LSS/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "LSS", num := "105", id := "LSS/105", status := .inForce, subs := [] }
def art_106 : Art := { law := "LSS", num := "106", id := "LSS/106", status := .inForce, subs := [] }
def art_107 : Art := { law := "LSS", num := "107", id := "LSS/107", status := .inForce, subs := [] }
def art_108 : Art := { law := "LSS", num := "108", id := "LSS/108", status := .inForce, subs := [] }
def art_109 : Art := { law := "LSS", num := "109", id := "LSS/109", status := .inForce, subs := [] }
def art_110 : Art := { law := "LSS", num := "110", id := "LSS/110", status := .inForce, subs := [] }
def art_111 : Art := { law := "LSS", num := "111", id := "LSS/111", status := .inForce, subs := [] }
def art_112 : Art := { law := "LSS", num := "112", id := "LSS/112", status := .inForce, subs := [] }
def art_113 : Art := { law := "LSS", num := "113", id := "LSS/113", status := .inForce, subs := [] }
def art_114 : Art := { law := "LSS", num := "114", id := "LSS/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "LSS", num := "115", id := "LSS/115", status := .inForce, subs := [] }
def art_116 : Art := { law := "LSS", num := "116", id := "LSS/116", status := .inForce, subs := [] }
def art_117 : Art := { law := "LSS", num := "117", id := "LSS/117", status := .inForce, subs := [] }
def art_118 : Art := { law := "LSS", num := "118", id := "LSS/118", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_119 : Art := { law := "LSS", num := "119", id := "LSS/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "LSS", num := "120", id := "LSS/120", status := .inForce, subs := [] }
def art_121 : Art := { law := "LSS", num := "121", id := "LSS/121", status := .inForce, subs := [] }
def art_122 : Art := { law := "LSS", num := "122", id := "LSS/122", status := .inForce, subs := [] }
def art_123 : Art := { law := "LSS", num := "123", id := "LSS/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "LSS", num := "124", id := "LSS/124", status := .inForce, subs := [] }
def art_125 : Art := { law := "LSS", num := "125", id := "LSS/125", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_126 : Art := { law := "LSS", num := "126", id := "LSS/126", status := .inForce, subs := [] }
def art_127 : Art := { law := "LSS", num := "127", id := "LSS/127", status := .inForce, subs := [] }

end EsLaw.LSS
