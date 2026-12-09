import EsLaw.Kernel.Basic

/-! # Ley de Fondos de Inversion (LFI) — D.L. No. 787 (2014) -/

namespace EsLaw.LFI

def index : LawIndex := {
  law := "LFI",
  title := "Ley de Fondos de Inversion",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136"]
}

def art_1 : Art := { law := "LFI", num := "1", id := "LFI/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LFI", num := "2", id := "LFI/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LFI", num := "3", id := "LFI/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_4 : Art := { law := "LFI", num := "4", id := "LFI/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_5 : Art := { law := "LFI", num := "5", id := "LFI/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LFI", num := "6", id := "LFI/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LFI", num := "7", id := "LFI/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LFI", num := "8", id := "LFI/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_9 : Art := { law := "LFI", num := "9", id := "LFI/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LFI", num := "10", id := "LFI/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "LFI", num := "11", id := "LFI/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "LFI", num := "12", id := "LFI/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "LFI", num := "13", id := "LFI/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_14 : Art := { law := "LFI", num := "14", id := "LFI/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_15 : Art := { law := "LFI", num := "15", id := "LFI/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LFI", num := "16", id := "LFI/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "LFI", num := "17", id := "LFI/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_18 : Art := { law := "LFI", num := "18", id := "LFI/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "LFI", num := "19", id := "LFI/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LFI", num := "20", id := "LFI/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "LFI", num := "21", id := "LFI/21", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_22 : Art := { law := "LFI", num := "22", id := "LFI/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:a", .inForce)] }
def art_23 : Art := { law := "LFI", num := "23", id := "LFI/23", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_24 : Art := { law := "LFI", num := "24", id := "LFI/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_25 : Art := { law := "LFI", num := "25", id := "LFI/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_26 : Art := { law := "LFI", num := "26", id := "LFI/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LFI", num := "27", id := "LFI/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "LFI", num := "28", id := "LFI/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LFI", num := "29", id := "LFI/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_30 : Art := { law := "LFI", num := "30", id := "LFI/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LFI", num := "31", id := "LFI/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LFI", num := "32", id := "LFI/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LFI", num := "33", id := "LFI/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "LFI", num := "34", id := "LFI/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LFI", num := "35", id := "LFI/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LFI", num := "36", id := "LFI/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LFI", num := "37", id := "LFI/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LFI", num := "38", id := "LFI/38", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_39 : Art := { law := "LFI", num := "39", id := "LFI/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "LFI", num := "40", id := "LFI/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "LFI", num := "41", id := "LFI/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "LFI", num := "42", id := "LFI/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LFI", num := "43", id := "LFI/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LFI", num := "44", id := "LFI/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LFI", num := "45", id := "LFI/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LFI", num := "46", id := "LFI/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LFI", num := "47", id := "LFI/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "LFI", num := "48", id := "LFI/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LFI", num := "49", id := "LFI/49", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_50 : Art := { law := "LFI", num := "50", id := "LFI/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LFI", num := "51", id := "LFI/51", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_52 : Art := { law := "LFI", num := "52", id := "LFI/52", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_53 : Art := { law := "LFI", num := "53", id := "LFI/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LFI", num := "54", id := "LFI/54", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce), ("lit:w", .inForce), ("lit:x", .inForce)] }
def art_55 : Art := { law := "LFI", num := "55", id := "LFI/55", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_56 : Art := { law := "LFI", num := "56", id := "LFI/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "LFI", num := "57", id := "LFI/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LFI", num := "58", id := "LFI/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "LFI", num := "59", id := "LFI/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LFI", num := "60", id := "LFI/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LFI", num := "61", id := "LFI/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LFI", num := "62", id := "LFI/62", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_63 : Art := { law := "LFI", num := "63", id := "LFI/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LFI", num := "64", id := "LFI/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LFI", num := "65", id := "LFI/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LFI", num := "66", id := "LFI/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "LFI", num := "67", id := "LFI/67", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce), ("lit:w", .inForce), ("lit:x", .inForce)] }
def art_68 : Art := { law := "LFI", num := "68", id := "LFI/68", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_69 : Art := { law := "LFI", num := "69", id := "LFI/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "LFI", num := "70", id := "LFI/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "LFI", num := "71", id := "LFI/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "LFI", num := "72", id := "LFI/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "LFI", num := "73", id := "LFI/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "LFI", num := "74", id := "LFI/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "LFI", num := "75", id := "LFI/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "LFI", num := "76", id := "LFI/76", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_77 : Art := { law := "LFI", num := "77", id := "LFI/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "LFI", num := "78", id := "LFI/78", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_79 : Art := { law := "LFI", num := "79", id := "LFI/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "LFI", num := "80", id := "LFI/80", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_81 : Art := { law := "LFI", num := "81", id := "LFI/81", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_82 : Art := { law := "LFI", num := "82", id := "LFI/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "LFI", num := "83", id := "LFI/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "LFI", num := "84", id := "LFI/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "LFI", num := "85", id := "LFI/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "LFI", num := "86", id := "LFI/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "LFI", num := "87", id := "LFI/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "LFI", num := "88", id := "LFI/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "LFI", num := "89", id := "LFI/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "LFI", num := "90", id := "LFI/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "LFI", num := "91", id := "LFI/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "LFI", num := "92", id := "LFI/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "LFI", num := "93", id := "LFI/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "LFI", num := "94", id := "LFI/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "LFI", num := "95", id := "LFI/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "LFI", num := "96", id := "LFI/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "LFI", num := "97", id := "LFI/97", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_98 : Art := { law := "LFI", num := "98", id := "LFI/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "LFI", num := "99", id := "LFI/99", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_100 : Art := { law := "LFI", num := "100", id := "LFI/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "LFI", num := "101", id := "LFI/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "LFI", num := "102", id := "LFI/102", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_103 : Art := { law := "LFI", num := "103", id := "LFI/103", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_104 : Art := { law := "LFI", num := "104", id := "LFI/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "LFI", num := "105", id := "LFI/105", status := .inForce, subs := [] }
def art_106 : Art := { law := "LFI", num := "106", id := "LFI/106", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_107 : Art := { law := "LFI", num := "107", id := "LFI/107", status := .inForce, subs := [] }
def art_108 : Art := { law := "LFI", num := "108", id := "LFI/108", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_109 : Art := { law := "LFI", num := "109", id := "LFI/109", status := .inForce, subs := [] }
def art_110 : Art := { law := "LFI", num := "110", id := "LFI/110", status := .inForce, subs := [] }
def art_111 : Art := { law := "LFI", num := "111", id := "LFI/111", status := .inForce, subs := [] }
def art_112 : Art := { law := "LFI", num := "112", id := "LFI/112", status := .inForce, subs := [] }
def art_113 : Art := { law := "LFI", num := "113", id := "LFI/113", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_114 : Art := { law := "LFI", num := "114", id := "LFI/114", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_115 : Art := { law := "LFI", num := "115", id := "LFI/115", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_116 : Art := { law := "LFI", num := "116", id := "LFI/116", status := .inForce, subs := [] }
def art_117 : Art := { law := "LFI", num := "117", id := "LFI/117", status := .inForce, subs := [] }
def art_118 : Art := { law := "LFI", num := "118", id := "LFI/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "LFI", num := "119", id := "LFI/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "LFI", num := "120", id := "LFI/120", status := .inForce, subs := [] }
def art_121 : Art := { law := "LFI", num := "121", id := "LFI/121", status := .inForce, subs := [] }
def art_122 : Art := { law := "LFI", num := "122", id := "LFI/122", status := .inForce, subs := [] }
def art_123 : Art := { law := "LFI", num := "123", id := "LFI/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "LFI", num := "124", id := "LFI/124", status := .inForce, subs := [] }
def art_125 : Art := { law := "LFI", num := "125", id := "LFI/125", status := .inForce, subs := [] }
def art_126 : Art := { law := "LFI", num := "126", id := "LFI/126", status := .inForce, subs := [] }
def art_127 : Art := { law := "LFI", num := "127", id := "LFI/127", status := .inForce, subs := [] }
def art_128 : Art := { law := "LFI", num := "128", id := "LFI/128", status := .inForce, subs := [] }
def art_129 : Art := { law := "LFI", num := "129", id := "LFI/129", status := .inForce, subs := [] }
def art_130 : Art := { law := "LFI", num := "130", id := "LFI/130", status := .inForce, subs := [] }
def art_131 : Art := { law := "LFI", num := "131", id := "LFI/131", status := .inForce, subs := [] }
def art_132 : Art := { law := "LFI", num := "132", id := "LFI/132", status := .inForce, subs := [] }
def art_133 : Art := { law := "LFI", num := "133", id := "LFI/133", status := .inForce, subs := [] }
def art_134 : Art := { law := "LFI", num := "134", id := "LFI/134", status := .inForce, subs := [] }
def art_135 : Art := { law := "LFI", num := "135", id := "LFI/135", status := .inForce, subs := [] }
def art_136 : Art := { law := "LFI", num := "136", id := "LFI/136", status := .inForce, subs := [] }

end EsLaw.LFI
