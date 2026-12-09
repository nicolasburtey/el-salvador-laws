import EsLaw.Kernel.Basic

/-! # Ley de Bancos (LB) — D.L. No. 697 (1999) -/

namespace EsLaw.LB

def index : LawIndex := {
  law := "LB",
  title := "Ley de Bancos",
  nums := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "49-A", "49-B", "49-C", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "112-A", "112-B", "112-C", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "166-A", "167", "168", "169", "170", "171", "172", "173", "173-A", "174", "174-A", "175", "176", "177", "177-A", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "241-A", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264"]
}

def art_1 : Art := { law := "LB", num := "1", id := "LB/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LB", num := "2", id := "LB/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LB", num := "3", id := "LB/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LB", num := "4", id := "LB/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "LB", num := "5", id := "LB/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "LB", num := "6", id := "LB/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "LB", num := "7", id := "LB/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LB", num := "8", id := "LB/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LB", num := "9", id := "LB/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "LB", num := "10", id := "LB/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_11 : Art := { law := "LB", num := "11", id := "LB/11", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_12 : Art := { law := "LB", num := "12", id := "LB/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_13 : Art := { law := "LB", num := "13", id := "LB/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "LB", num := "14", id := "LB/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LB", num := "15", id := "LB/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LB", num := "16", id := "LB/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_17 : Art := { law := "LB", num := "17", id := "LB/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_18 : Art := { law := "LB", num := "18", id := "LB/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "LB", num := "19", id := "LB/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "LB", num := "20", id := "LB/20", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_21 : Art := { law := "LB", num := "21", id := "LB/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "LB", num := "22", id := "LB/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "LB", num := "23", id := "LB/23", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_24 : Art := { law := "LB", num := "24", id := "LB/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "LB", num := "25", id := "LB/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "LB", num := "26", id := "LB/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LB", num := "27", id := "LB/27", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_28 : Art := { law := "LB", num := "28", id := "LB/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "LB", num := "29", id := "LB/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "LB", num := "30", id := "LB/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LB", num := "31", id := "LB/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LB", num := "32", id := "LB/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LB", num := "33", id := "LB/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_34 : Art := { law := "LB", num := "34", id := "LB/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LB", num := "35", id := "LB/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "LB", num := "36", id := "LB/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "LB", num := "37", id := "LB/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LB", num := "38", id := "LB/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "LB", num := "39", id := "LB/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "LB", num := "40", id := "LB/40", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_41 : Art := { law := "LB", num := "41", id := "LB/41", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_42 : Art := { law := "LB", num := "42", id := "LB/42", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_43 : Art := { law := "LB", num := "43", id := "LB/43", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_44 : Art := { law := "LB", num := "44", id := "LB/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LB", num := "45", id := "LB/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LB", num := "46", id := "LB/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LB", num := "47", id := "LB/47", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_48 : Art := { law := "LB", num := "48", id := "LB/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "LB", num := "49", id := "LB/49", status := .inForce, subs := [] }
def art_49_A : Art := { law := "LB", num := "49-A", id := "LB/49-A", status := .derogated, subs := [] }
def art_49_B : Art := { law := "LB", num := "49-B", id := "LB/49-B", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_49_C : Art := { law := "LB", num := "49-C", id := "LB/49-C", status := .inForce, subs := [] }
def art_50 : Art := { law := "LB", num := "50", id := "LB/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "LB", num := "51", id := "LB/51", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce), ("lit:w", .inForce)] }
def art_52 : Art := { law := "LB", num := "52", id := "LB/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "LB", num := "53", id := "LB/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "LB", num := "54", id := "LB/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "LB", num := "55", id := "LB/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "LB", num := "56", id := "LB/56", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_57 : Art := { law := "LB", num := "57", id := "LB/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "LB", num := "58", id := "LB/58", status := .derogated, subs := [] }
def art_59 : Art := { law := "LB", num := "59", id := "LB/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "LB", num := "60", id := "LB/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "LB", num := "61", id := "LB/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "LB", num := "62", id := "LB/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "LB", num := "63", id := "LB/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "LB", num := "64", id := "LB/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "LB", num := "65", id := "LB/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "LB", num := "66", id := "LB/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "LB", num := "67", id := "LB/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "LB", num := "68", id := "LB/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "LB", num := "69", id := "LB/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "LB", num := "70", id := "LB/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "LB", num := "71", id := "LB/71", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_72 : Art := { law := "LB", num := "72", id := "LB/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "LB", num := "73", id := "LB/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "LB", num := "74", id := "LB/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "LB", num := "75", id := "LB/75", status := .derogated, subs := [] }
def art_76 : Art := { law := "LB", num := "76", id := "LB/76", status := .derogated, subs := [] }
def art_77 : Art := { law := "LB", num := "77", id := "LB/77", status := .derogated, subs := [] }
def art_78 : Art := { law := "LB", num := "78", id := "LB/78", status := .derogated, subs := [] }
def art_79 : Art := { law := "LB", num := "79", id := "LB/79", status := .derogated, subs := [] }
def art_80 : Art := { law := "LB", num := "80", id := "LB/80", status := .derogated, subs := [] }
def art_81 : Art := { law := "LB", num := "81", id := "LB/81", status := .derogated, subs := [] }
def art_82 : Art := { law := "LB", num := "82", id := "LB/82", status := .derogated, subs := [] }
def art_83 : Art := { law := "LB", num := "83", id := "LB/83", status := .derogated, subs := [] }
def art_84 : Art := { law := "LB", num := "84", id := "LB/84", status := .derogated, subs := [] }
def art_85 : Art := { law := "LB", num := "85", id := "LB/85", status := .derogated, subs := [] }
def art_86 : Art := { law := "LB", num := "86", id := "LB/86", status := .derogated, subs := [] }
def art_87 : Art := { law := "LB", num := "87", id := "LB/87", status := .derogated, subs := [] }
def art_88 : Art := { law := "LB", num := "88", id := "LB/88", status := .derogated, subs := [] }
def art_89 : Art := { law := "LB", num := "89", id := "LB/89", status := .derogated, subs := [] }
def art_90 : Art := { law := "LB", num := "90", id := "LB/90", status := .derogated, subs := [] }
def art_91 : Art := { law := "LB", num := "91", id := "LB/91", status := .derogated, subs := [] }
def art_92 : Art := { law := "LB", num := "92", id := "LB/92", status := .derogated, subs := [] }
def art_93 : Art := { law := "LB", num := "93", id := "LB/93", status := .derogated, subs := [] }
def art_94 : Art := { law := "LB", num := "94", id := "LB/94", status := .derogated, subs := [] }
def art_95 : Art := { law := "LB", num := "95", id := "LB/95", status := .derogated, subs := [] }
def art_96 : Art := { law := "LB", num := "96", id := "LB/96", status := .derogated, subs := [] }
def art_97 : Art := { law := "LB", num := "97", id := "LB/97", status := .derogated, subs := [] }
def art_98 : Art := { law := "LB", num := "98", id := "LB/98", status := .derogated, subs := [] }
def art_99 : Art := { law := "LB", num := "99", id := "LB/99", status := .derogated, subs := [] }
def art_100 : Art := { law := "LB", num := "100", id := "LB/100", status := .derogated, subs := [] }
def art_101 : Art := { law := "LB", num := "101", id := "LB/101", status := .derogated, subs := [] }
def art_102 : Art := { law := "LB", num := "102", id := "LB/102", status := .derogated, subs := [] }
def art_103 : Art := { law := "LB", num := "103", id := "LB/103", status := .derogated, subs := [] }
def art_104 : Art := { law := "LB", num := "104", id := "LB/104", status := .derogated, subs := [] }
def art_105 : Art := { law := "LB", num := "105", id := "LB/105", status := .derogated, subs := [] }
def art_106 : Art := { law := "LB", num := "106", id := "LB/106", status := .derogated, subs := [] }
def art_107 : Art := { law := "LB", num := "107", id := "LB/107", status := .derogated, subs := [] }
def art_108 : Art := { law := "LB", num := "108", id := "LB/108", status := .derogated, subs := [] }
def art_109 : Art := { law := "LB", num := "109", id := "LB/109", status := .derogated, subs := [] }
def art_110 : Art := { law := "LB", num := "110", id := "LB/110", status := .derogated, subs := [] }
def art_111 : Art := { law := "LB", num := "111", id := "LB/111", status := .derogated, subs := [] }
def art_112 : Art := { law := "LB", num := "112", id := "LB/112", status := .derogated, subs := [] }
def art_112_A : Art := { law := "LB", num := "112-A", id := "LB/112-A", status := .derogated, subs := [] }
def art_112_B : Art := { law := "LB", num := "112-B", id := "LB/112-B", status := .derogated, subs := [] }
def art_112_C : Art := { law := "LB", num := "112-C", id := "LB/112-C", status := .derogated, subs := [] }
def art_113 : Art := { law := "LB", num := "113", id := "LB/113", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_114 : Art := { law := "LB", num := "114", id := "LB/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "LB", num := "115", id := "LB/115", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_116 : Art := { law := "LB", num := "116", id := "LB/116", status := .inForce, subs := [] }
def art_117 : Art := { law := "LB", num := "117", id := "LB/117", status := .inForce, subs := [] }
def art_118 : Art := { law := "LB", num := "118", id := "LB/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "LB", num := "119", id := "LB/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "LB", num := "120", id := "LB/120", status := .inForce, subs := [] }
def art_121 : Art := { law := "LB", num := "121", id := "LB/121", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_122 : Art := { law := "LB", num := "122", id := "LB/122", status := .inForce, subs := [] }
def art_123 : Art := { law := "LB", num := "123", id := "LB/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "LB", num := "124", id := "LB/124", status := .inForce, subs := [] }
def art_125 : Art := { law := "LB", num := "125", id := "LB/125", status := .inForce, subs := [] }
def art_126 : Art := { law := "LB", num := "126", id := "LB/126", status := .inForce, subs := [] }
def art_127 : Art := { law := "LB", num := "127", id := "LB/127", status := .inForce, subs := [] }
def art_128 : Art := { law := "LB", num := "128", id := "LB/128", status := .inForce, subs := [] }
def art_129 : Art := { law := "LB", num := "129", id := "LB/129", status := .inForce, subs := [] }
def art_130 : Art := { law := "LB", num := "130", id := "LB/130", status := .inForce, subs := [] }
def art_131 : Art := { law := "LB", num := "131", id := "LB/131", status := .inForce, subs := [] }
def art_132 : Art := { law := "LB", num := "132", id := "LB/132", status := .inForce, subs := [] }
def art_133 : Art := { law := "LB", num := "133", id := "LB/133", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_134 : Art := { law := "LB", num := "134", id := "LB/134", status := .inForce, subs := [] }
def art_135 : Art := { law := "LB", num := "135", id := "LB/135", status := .inForce, subs := [] }
def art_136 : Art := { law := "LB", num := "136", id := "LB/136", status := .inForce, subs := [] }
def art_137 : Art := { law := "LB", num := "137", id := "LB/137", status := .inForce, subs := [] }
def art_138 : Art := { law := "LB", num := "138", id := "LB/138", status := .inForce, subs := [] }
def art_139 : Art := { law := "LB", num := "139", id := "LB/139", status := .inForce, subs := [] }
def art_140 : Art := { law := "LB", num := "140", id := "LB/140", status := .inForce, subs := [] }
def art_141 : Art := { law := "LB", num := "141", id := "LB/141", status := .inForce, subs := [] }
def art_142 : Art := { law := "LB", num := "142", id := "LB/142", status := .inForce, subs := [] }
def art_143 : Art := { law := "LB", num := "143", id := "LB/143", status := .inForce, subs := [] }
def art_144 : Art := { law := "LB", num := "144", id := "LB/144", status := .inForce, subs := [] }
def art_145 : Art := { law := "LB", num := "145", id := "LB/145", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_146 : Art := { law := "LB", num := "146", id := "LB/146", status := .inForce, subs := [] }
def art_147 : Art := { law := "LB", num := "147", id := "LB/147", status := .inForce, subs := [] }
def art_148 : Art := { law := "LB", num := "148", id := "LB/148", status := .inForce, subs := [] }
def art_149 : Art := { law := "LB", num := "149", id := "LB/149", status := .inForce, subs := [] }
def art_150 : Art := { law := "LB", num := "150", id := "LB/150", status := .inForce, subs := [] }
def art_151 : Art := { law := "LB", num := "151", id := "LB/151", status := .inForce, subs := [] }
def art_152 : Art := { law := "LB", num := "152", id := "LB/152", status := .inForce, subs := [] }
def art_153 : Art := { law := "LB", num := "153", id := "LB/153", status := .derogated, subs := [] }
def art_154 : Art := { law := "LB", num := "154", id := "LB/154", status := .derogated, subs := [] }
def art_155 : Art := { law := "LB", num := "155", id := "LB/155", status := .derogated, subs := [] }
def art_156 : Art := { law := "LB", num := "156", id := "LB/156", status := .derogated, subs := [] }
def art_157 : Art := { law := "LB", num := "157", id := "LB/157", status := .derogated, subs := [] }
def art_158 : Art := { law := "LB", num := "158", id := "LB/158", status := .derogated, subs := [] }
def art_159 : Art := { law := "LB", num := "159", id := "LB/159", status := .derogated, subs := [] }
def art_160 : Art := { law := "LB", num := "160", id := "LB/160", status := .derogated, subs := [] }
def art_161 : Art := { law := "LB", num := "161", id := "LB/161", status := .derogated, subs := [] }
def art_162 : Art := { law := "LB", num := "162", id := "LB/162", status := .derogated, subs := [] }
def art_163 : Art := { law := "LB", num := "163", id := "LB/163", status := .derogated, subs := [] }
def art_164 : Art := { law := "LB", num := "164", id := "LB/164", status := .derogated, subs := [] }
def art_165 : Art := { law := "LB", num := "165", id := "LB/165", status := .derogated, subs := [] }
def art_166 : Art := { law := "LB", num := "166", id := "LB/166", status := .derogated, subs := [] }
def art_166_A : Art := { law := "LB", num := "166-A", id := "LB/166-A", status := .derogated, subs := [] }
def art_167 : Art := { law := "LB", num := "167", id := "LB/167", status := .derogated, subs := [] }
def art_168 : Art := { law := "LB", num := "168", id := "LB/168", status := .derogated, subs := [] }
def art_169 : Art := { law := "LB", num := "169", id := "LB/169", status := .derogated, subs := [] }
def art_170 : Art := { law := "LB", num := "170", id := "LB/170", status := .derogated, subs := [] }
def art_171 : Art := { law := "LB", num := "171", id := "LB/171", status := .derogated, subs := [] }
def art_172 : Art := { law := "LB", num := "172", id := "LB/172", status := .derogated, subs := [] }
def art_173 : Art := { law := "LB", num := "173", id := "LB/173", status := .derogated, subs := [] }
def art_173_A : Art := { law := "LB", num := "173-A", id := "LB/173-A", status := .derogated, subs := [] }
def art_174 : Art := { law := "LB", num := "174", id := "LB/174", status := .derogated, subs := [] }
def art_174_A : Art := { law := "LB", num := "174-A", id := "LB/174-A", status := .derogated, subs := [] }
def art_175 : Art := { law := "LB", num := "175", id := "LB/175", status := .derogated, subs := [] }
def art_176 : Art := { law := "LB", num := "176", id := "LB/176", status := .derogated, subs := [] }
def art_177 : Art := { law := "LB", num := "177", id := "LB/177", status := .derogated, subs := [] }
def art_177_A : Art := { law := "LB", num := "177-A", id := "LB/177-A", status := .derogated, subs := [] }
def art_178 : Art := { law := "LB", num := "178", id := "LB/178", status := .derogated, subs := [] }
def art_179 : Art := { law := "LB", num := "179", id := "LB/179", status := .derogated, subs := [] }
def art_180 : Art := { law := "LB", num := "180", id := "LB/180", status := .derogated, subs := [] }
def art_181 : Art := { law := "LB", num := "181", id := "LB/181", status := .derogated, subs := [] }
def art_182 : Art := { law := "LB", num := "182", id := "LB/182", status := .derogated, subs := [] }
def art_183 : Art := { law := "LB", num := "183", id := "LB/183", status := .derogated, subs := [] }
def art_184 : Art := { law := "LB", num := "184", id := "LB/184", status := .inForce, subs := [] }
def art_185 : Art := { law := "LB", num := "185", id := "LB/185", status := .inForce, subs := [] }
def art_186 : Art := { law := "LB", num := "186", id := "LB/186", status := .inForce, subs := [] }
def art_187 : Art := { law := "LB", num := "187", id := "LB/187", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_188 : Art := { law := "LB", num := "188", id := "LB/188", status := .inForce, subs := [] }
def art_189 : Art := { law := "LB", num := "189", id := "LB/189", status := .inForce, subs := [] }
def art_190 : Art := { law := "LB", num := "190", id := "LB/190", status := .inForce, subs := [] }
def art_191 : Art := { law := "LB", num := "191", id := "LB/191", status := .inForce, subs := [] }
def art_192 : Art := { law := "LB", num := "192", id := "LB/192", status := .inForce, subs := [] }
def art_193 : Art := { law := "LB", num := "193", id := "LB/193", status := .inForce, subs := [] }
def art_194 : Art := { law := "LB", num := "194", id := "LB/194", status := .inForce, subs := [] }
def art_195 : Art := { law := "LB", num := "195", id := "LB/195", status := .inForce, subs := [] }
def art_196 : Art := { law := "LB", num := "196", id := "LB/196", status := .inForce, subs := [] }
def art_197 : Art := { law := "LB", num := "197", id := "LB/197", status := .inForce, subs := [] }
def art_198 : Art := { law := "LB", num := "198", id := "LB/198", status := .inForce, subs := [] }
def art_199 : Art := { law := "LB", num := "199", id := "LB/199", status := .inForce, subs := [] }
def art_200 : Art := { law := "LB", num := "200", id := "LB/200", status := .inForce, subs := [] }
def art_201 : Art := { law := "LB", num := "201", id := "LB/201", status := .inForce, subs := [] }
def art_202 : Art := { law := "LB", num := "202", id := "LB/202", status := .inForce, subs := [] }
def art_203 : Art := { law := "LB", num := "203", id := "LB/203", status := .inForce, subs := [] }
def art_204 : Art := { law := "LB", num := "204", id := "LB/204", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_205 : Art := { law := "LB", num := "205", id := "LB/205", status := .inForce, subs := [] }
def art_206 : Art := { law := "LB", num := "206", id := "LB/206", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_207 : Art := { law := "LB", num := "207", id := "LB/207", status := .inForce, subs := [] }
def art_208 : Art := { law := "LB", num := "208", id := "LB/208", status := .inForce, subs := [] }
def art_209 : Art := { law := "LB", num := "209", id := "LB/209", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_210 : Art := { law := "LB", num := "210", id := "LB/210", status := .inForce, subs := [] }
def art_211 : Art := { law := "LB", num := "211", id := "LB/211", status := .inForce, subs := [] }
def art_212 : Art := { law := "LB", num := "212", id := "LB/212", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_213 : Art := { law := "LB", num := "213", id := "LB/213", status := .inForce, subs := [] }
def art_214 : Art := { law := "LB", num := "214", id := "LB/214", status := .inForce, subs := [] }
def art_215 : Art := { law := "LB", num := "215", id := "LB/215", status := .inForce, subs := [] }
def art_216 : Art := { law := "LB", num := "216", id := "LB/216", status := .inForce, subs := [] }
def art_217 : Art := { law := "LB", num := "217", id := "LB/217", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_218 : Art := { law := "LB", num := "218", id := "LB/218", status := .inForce, subs := [] }
def art_219 : Art := { law := "LB", num := "219", id := "LB/219", status := .inForce, subs := [] }
def art_220 : Art := { law := "LB", num := "220", id := "LB/220", status := .inForce, subs := [] }
def art_221 : Art := { law := "LB", num := "221", id := "LB/221", status := .inForce, subs := [] }
def art_222 : Art := { law := "LB", num := "222", id := "LB/222", status := .inForce, subs := [] }
def art_223 : Art := { law := "LB", num := "223", id := "LB/223", status := .inForce, subs := [] }
def art_224 : Art := { law := "LB", num := "224", id := "LB/224", status := .inForce, subs := [] }
def art_225 : Art := { law := "LB", num := "225", id := "LB/225", status := .inForce, subs := [] }
def art_226 : Art := { law := "LB", num := "226", id := "LB/226", status := .inForce, subs := [("lit:a", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_227 : Art := { law := "LB", num := "227", id := "LB/227", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_228 : Art := { law := "LB", num := "228", id := "LB/228", status := .inForce, subs := [] }
def art_229 : Art := { law := "LB", num := "229", id := "LB/229", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_230 : Art := { law := "LB", num := "230", id := "LB/230", status := .inForce, subs := [] }
def art_231 : Art := { law := "LB", num := "231", id := "LB/231", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_232 : Art := { law := "LB", num := "232", id := "LB/232", status := .inForce, subs := [] }
def art_233 : Art := { law := "LB", num := "233", id := "LB/233", status := .inForce, subs := [] }
def art_234 : Art := { law := "LB", num := "234", id := "LB/234", status := .inForce, subs := [] }
def art_235 : Art := { law := "LB", num := "235", id := "LB/235", status := .inForce, subs := [] }
def art_236 : Art := { law := "LB", num := "236", id := "LB/236", status := .inForce, subs := [] }
def art_237 : Art := { law := "LB", num := "237", id := "LB/237", status := .inForce, subs := [] }
def art_238 : Art := { law := "LB", num := "238", id := "LB/238", status := .derogated, subs := [] }
def art_239 : Art := { law := "LB", num := "239", id := "LB/239", status := .inForce, subs := [] }
def art_240 : Art := { law := "LB", num := "240", id := "LB/240", status := .inForce, subs := [] }
def art_241 : Art := { law := "LB", num := "241", id := "LB/241", status := .inForce, subs := [] }
def art_241_A : Art := { law := "LB", num := "241-A", id := "LB/241-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_242 : Art := { law := "LB", num := "242", id := "LB/242", status := .inForce, subs := [] }
def art_243 : Art := { law := "LB", num := "243", id := "LB/243", status := .inForce, subs := [] }
def art_244 : Art := { law := "LB", num := "244", id := "LB/244", status := .inForce, subs := [] }
def art_245 : Art := { law := "LB", num := "245", id := "LB/245", status := .inForce, subs := [] }
def art_246 : Art := { law := "LB", num := "246", id := "LB/246", status := .inForce, subs := [] }
def art_247 : Art := { law := "LB", num := "247", id := "LB/247", status := .derogated, subs := [] }
def art_248 : Art := { law := "LB", num := "248", id := "LB/248", status := .inForce, subs := [] }
def art_249 : Art := { law := "LB", num := "249", id := "LB/249", status := .inForce, subs := [] }
def art_250 : Art := { law := "LB", num := "250", id := "LB/250", status := .inForce, subs := [] }
def art_251 : Art := { law := "LB", num := "251", id := "LB/251", status := .inForce, subs := [] }
def art_252 : Art := { law := "LB", num := "252", id := "LB/252", status := .inForce, subs := [] }
def art_253 : Art := { law := "LB", num := "253", id := "LB/253", status := .inForce, subs := [] }
def art_254 : Art := { law := "LB", num := "254", id := "LB/254", status := .inForce, subs := [] }
def art_255 : Art := { law := "LB", num := "255", id := "LB/255", status := .inForce, subs := [] }
def art_256 : Art := { law := "LB", num := "256", id := "LB/256", status := .inForce, subs := [] }
def art_257 : Art := { law := "LB", num := "257", id := "LB/257", status := .inForce, subs := [] }
def art_258 : Art := { law := "LB", num := "258", id := "LB/258", status := .inForce, subs := [] }
def art_259 : Art := { law := "LB", num := "259", id := "LB/259", status := .inForce, subs := [] }
def art_260 : Art := { law := "LB", num := "260", id := "LB/260", status := .inForce, subs := [] }
def art_261 : Art := { law := "LB", num := "261", id := "LB/261", status := .inForce, subs := [] }
def art_262 : Art := { law := "LB", num := "262", id := "LB/262", status := .inForce, subs := [] }
def art_263 : Art := { law := "LB", num := "263", id := "LB/263", status := .inForce, subs := [] }
def art_264 : Art := { law := "LB", num := "264", id := "LB/264", status := .inForce, subs := [] }

end EsLaw.LB
