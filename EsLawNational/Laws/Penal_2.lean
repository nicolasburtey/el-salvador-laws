import EsLaw.Kernel.Basic

/-! # El Salvador National Statutes — Shard `Penal_2` (11 statutes) -/

open EsLaw

namespace EsLawNational.SV_563879
def bindex : BucketIndex := {
  law := "SV_563879",
  title := "CODIGO PROCESAL PENAL",
  buckets := [(0, ["22", "44", "66", "88", "502-V"]), (1, ["23", "45", "67", "89", "294-A", "502-W"]), (2, ["24", "46", "68", "502-X"]), (3, ["25", "47", "69", "502-Y"]), (4, ["26", "48", "502-Z"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (8, ["190"]), (9, ["191", "290"]), (10, ["170", "192", "259-A", "291", "390"]), (11, ["171", "193", "259-B", "270", "292", "391", "490"]), (12, ["150", "172", "194", "259-C", "271", "293", "370", "392", "491"]), (13, ["151", "173", "195", "250", "259-D", "272", "294", "371", "393", "416-A", "470", "492"]), (14, ["130", "152", "174", "196", "251", "259-E", "273", "295", "350", "372", "394", "416-B", "471", "493"]), (15, ["131", "153", "175", "197", "230", "252", "274", "296", "351", "373", "395", "416-C", "450", "472", "494"]), (16, ["51-A", "73-A", "110", "132", "154", "176", "198", "231", "253", "275", "297", "330", "352", "374", "396", "416-D", "451", "473", "495"]), (17, ["111", "133", "155", "177", "199", "210", "232", "254", "276", "298", "331", "353", "375", "397", "416-E", "430", "452", "474", "496"]), (18, ["112", "134", "156", "178", "211", "233", "255", "277", "299", "310", "332", "354", "376", "398", "416-F", "431", "453", "475", "497"]), (19, ["113", "135", "157", "179", "212", "234", "256", "278", "311", "333", "355", "377", "399", "410", "416-G", "432", "454", "476", "498"]), (20, ["114", "136", "158", "213", "235", "257", "279", "312", "334", "356", "378", "411", "416-H", "433", "455", "477", "499"]), (21, ["115", "137", "159", "214", "236", "258", "313", "335", "357", "379", "412", "416-I", "434", "456", "478"]), (22, ["116", "138", "215", "237", "259", "314", "336", "358", "413", "435", "457", "479", "502-BB", "502-DD", "502-FF", "502-HH", "502-JJ", "502-LL", "502-NN", "502-PP", "502-RR", "502-TT", "502-VV", "502-XX", "502-ZZ"]), (23, ["90", "117", "139", "216", "238", "315", "337", "359", "414", "436", "458"]), (24, ["91", "118", "217", "239", "316", "338", "415", "437", "459"]), (25, ["16-A", "70", "92", "119", "218", "317", "339", "416", "438"]), (26, ["16-B", "71", "93", "219", "318", "417", "439"]), (27, ["50", "72", "94", "319", "418"]), (28, ["51", "73", "95", "419"]), (29, ["30", "52", "74", "96"]), (30, ["31", "53", "75", "97"]), (31, ["10", "32", "54", "76", "98"]), (32, ["11", "33", "55", "77", "99"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38", "166-A"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19", "323-A"]), (41, ["180"]), (42, ["181", "280"]), (43, ["160", "182", "281", "380", "502-A"]), (44, ["161", "183", "260", "282", "381", "480", "502-B"]), (45, ["140", "162", "184", "261", "283", "360", "382", "481", "502-C"]), (46, ["141", "163", "185", "240", "262", "284", "361", "383", "460", "482", "502-D"]), (47, ["120", "142", "164", "186", "241", "263", "285", "340", "362", "384", "461", "483", "502-E"]), (48, ["121", "143", "165", "187", "220", "242", "264", "286", "341", "363", "385", "440", "462", "484", "502-F"]), (49, ["1", "100", "122", "144", "166", "188", "221", "243", "265", "287", "320", "342", "364", "386", "441", "463", "485", "502-G"]), (50, ["2", "101", "123", "145", "167", "189", "200", "222", "244", "266", "288", "321", "343", "365", "387", "420", "442", "464", "486", "502-H"]), (51, ["3", "102", "124", "146", "168", "201", "223", "245", "267", "289", "300", "322", "344", "366", "388", "421", "443", "465", "487", "502-I"]), (52, ["4", "103", "125", "147", "169", "202", "224", "246", "268", "301", "323", "345", "367", "389", "400", "422", "444", "466", "488", "502-J"]), (53, ["5", "104", "126", "148", "203", "225", "247", "269", "302", "324", "346", "368", "401", "423", "445", "467", "489", "500", "502-K"]), (54, ["6", "105", "127", "149", "204", "226", "248", "303", "325", "347", "369", "402", "424", "446", "468", "501", "502-L", "502-AA", "502-CC", "502-EE", "502-GG", "502-II", "502-KK", "502-MM", "502-OO", "502-QQ", "502-SS", "502-UU", "502-WW", "502-YY"]), (55, ["7", "106", "128", "205", "227", "249", "304", "326", "348", "403", "425", "447", "469", "502", "502-M", "502", "502", "502"]), (56, ["8", "80", "107", "129", "206", "228", "305", "327", "349", "404", "426", "448", "502-N", "503"]), (57, ["9", "81", "108", "207", "229", "306", "328", "405", "427", "449", "502-O", "504"]), (58, ["60", "82", "109", "208", "307", "329", "406", "428", "502-P", "505"]), (59, ["61", "83", "209", "308", "407", "429", "502-Q", "506"]), (60, ["40", "62", "84", "309", "408", "502-R"]), (61, ["41", "63", "85", "409", "502-S"]), (62, ["20", "42", "64", "86", "502-T"]), (63, ["21", "43", "65", "87", "270-A", "502-U"])]
}
def art_1 : Art := { law := "SV_563879", num := "1", id := "SV_563879/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_563879", num := "2", id := "SV_563879/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_563879", num := "3", id := "SV_563879/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_563879", num := "4", id := "SV_563879/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_563879", num := "5", id := "SV_563879/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_563879", num := "6", id := "SV_563879/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_563879", num := "7", id := "SV_563879/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_563879", num := "8", id := "SV_563879/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_563879", num := "9", id := "SV_563879/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_563879", num := "10", id := "SV_563879/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_563879", num := "11", id := "SV_563879/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_563879", num := "12", id := "SV_563879/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_563879", num := "13", id := "SV_563879/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_563879", num := "14", id := "SV_563879/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_563879", num := "15", id := "SV_563879/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_563879", num := "16", id := "SV_563879/16", status := .inForce, subs := [] }
def art_16_A : Art := { law := "SV_563879", num := "16-A", id := "SV_563879/16-A", status := .inForce, subs := [] }
def art_16_B : Art := { law := "SV_563879", num := "16-B", id := "SV_563879/16-B", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_17 : Art := { law := "SV_563879", num := "17", id := "SV_563879/17", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_18 : Art := { law := "SV_563879", num := "18", id := "SV_563879/18", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_19 : Art := { law := "SV_563879", num := "19", id := "SV_563879/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_563879", num := "20", id := "SV_563879/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_563879", num := "21", id := "SV_563879/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_563879", num := "22", id := "SV_563879/22", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_23 : Art := { law := "SV_563879", num := "23", id := "SV_563879/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_563879", num := "24", id := "SV_563879/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_563879", num := "25", id := "SV_563879/25", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce)] }
def art_26 : Art := { law := "SV_563879", num := "26", id := "SV_563879/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_563879", num := "27", id := "SV_563879/27", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .derogated), ("num:6", .inForce)] }
def art_28 : Art := { law := "SV_563879", num := "28", id := "SV_563879/28", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_29 : Art := { law := "SV_563879", num := "29", id := "SV_563879/29", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_30 : Art := { law := "SV_563879", num := "30", id := "SV_563879/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_563879", num := "31", id := "SV_563879/31", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce)] }
def art_32 : Art := { law := "SV_563879", num := "32", id := "SV_563879/32", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_33 : Art := { law := "SV_563879", num := "33", id := "SV_563879/33", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_34 : Art := { law := "SV_563879", num := "34", id := "SV_563879/34", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_35 : Art := { law := "SV_563879", num := "35", id := "SV_563879/35", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_36 : Art := { law := "SV_563879", num := "36", id := "SV_563879/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_563879", num := "37", id := "SV_563879/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_563879", num := "38", id := "SV_563879/38", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_39 : Art := { law := "SV_563879", num := "39", id := "SV_563879/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_563879", num := "40", id := "SV_563879/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_563879", num := "41", id := "SV_563879/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_563879", num := "42", id := "SV_563879/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_563879", num := "43", id := "SV_563879/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_563879", num := "44", id := "SV_563879/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_563879", num := "45", id := "SV_563879/45", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_46 : Art := { law := "SV_563879", num := "46", id := "SV_563879/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_563879", num := "47", id := "SV_563879/47", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_48 : Art := { law := "SV_563879", num := "48", id := "SV_563879/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_563879", num := "49", id := "SV_563879/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_563879", num := "50", id := "SV_563879/50", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_51 : Art := { law := "SV_563879", num := "51", id := "SV_563879/51", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_51_A : Art := { law := "SV_563879", num := "51-A", id := "SV_563879/51-A", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_563879", num := "52", id := "SV_563879/52", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_53 : Art := { law := "SV_563879", num := "53", id := "SV_563879/53", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_54 : Art := { law := "SV_563879", num := "54", id := "SV_563879/54", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_55 : Art := { law := "SV_563879", num := "55", id := "SV_563879/55", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_56 : Art := { law := "SV_563879", num := "56", id := "SV_563879/56", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_57 : Art := { law := "SV_563879", num := "57", id := "SV_563879/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_563879", num := "58", id := "SV_563879/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_563879", num := "59", id := "SV_563879/59", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_60 : Art := { law := "SV_563879", num := "60", id := "SV_563879/60", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_61 : Art := { law := "SV_563879", num := "61", id := "SV_563879/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "SV_563879", num := "62", id := "SV_563879/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "SV_563879", num := "63", id := "SV_563879/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_563879", num := "64", id := "SV_563879/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_563879", num := "65", id := "SV_563879/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_563879", num := "66", id := "SV_563879/66", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce)] }
def art_67 : Art := { law := "SV_563879", num := "67", id := "SV_563879/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_563879", num := "68", id := "SV_563879/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_563879", num := "69", id := "SV_563879/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "SV_563879", num := "70", id := "SV_563879/70", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_71 : Art := { law := "SV_563879", num := "71", id := "SV_563879/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "SV_563879", num := "72", id := "SV_563879/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "SV_563879", num := "73", id := "SV_563879/73", status := .inForce, subs := [] }
def art_73_A : Art := { law := "SV_563879", num := "73-A", id := "SV_563879/73-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_74 : Art := { law := "SV_563879", num := "74", id := "SV_563879/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "SV_563879", num := "75", id := "SV_563879/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_563879", num := "76", id := "SV_563879/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_563879", num := "77", id := "SV_563879/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_563879", num := "78", id := "SV_563879/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "SV_563879", num := "79", id := "SV_563879/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "SV_563879", num := "80", id := "SV_563879/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "SV_563879", num := "81", id := "SV_563879/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_563879", num := "82", id := "SV_563879/82", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_83 : Art := { law := "SV_563879", num := "83", id := "SV_563879/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "SV_563879", num := "84", id := "SV_563879/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "SV_563879", num := "85", id := "SV_563879/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "SV_563879", num := "86", id := "SV_563879/86", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_87 : Art := { law := "SV_563879", num := "87", id := "SV_563879/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "SV_563879", num := "88", id := "SV_563879/88", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_89 : Art := { law := "SV_563879", num := "89", id := "SV_563879/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "SV_563879", num := "90", id := "SV_563879/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "SV_563879", num := "91", id := "SV_563879/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "SV_563879", num := "92", id := "SV_563879/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "SV_563879", num := "93", id := "SV_563879/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "SV_563879", num := "94", id := "SV_563879/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "SV_563879", num := "95", id := "SV_563879/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "SV_563879", num := "96", id := "SV_563879/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "SV_563879", num := "97", id := "SV_563879/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "SV_563879", num := "98", id := "SV_563879/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "SV_563879", num := "99", id := "SV_563879/99", status := .inForce, subs := [] }
def art_100 : Art := { law := "SV_563879", num := "100", id := "SV_563879/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "SV_563879", num := "101", id := "SV_563879/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "SV_563879", num := "102", id := "SV_563879/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "SV_563879", num := "103", id := "SV_563879/103", status := .inForce, subs := [] }
def art_104 : Art := { law := "SV_563879", num := "104", id := "SV_563879/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "SV_563879", num := "105", id := "SV_563879/105", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_106 : Art := { law := "SV_563879", num := "106", id := "SV_563879/106", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("num:11", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("num:12", .inForce), ("num:13", .inForce)] }
def art_107 : Art := { law := "SV_563879", num := "107", id := "SV_563879/107", status := .inForce, subs := [] }
def art_108 : Art := { law := "SV_563879", num := "108", id := "SV_563879/108", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce)] }
def art_109 : Art := { law := "SV_563879", num := "109", id := "SV_563879/109", status := .inForce, subs := [] }
def art_110 : Art := { law := "SV_563879", num := "110", id := "SV_563879/110", status := .inForce, subs := [] }
def art_111 : Art := { law := "SV_563879", num := "111", id := "SV_563879/111", status := .inForce, subs := [] }
def art_112 : Art := { law := "SV_563879", num := "112", id := "SV_563879/112", status := .inForce, subs := [] }
def art_113 : Art := { law := "SV_563879", num := "113", id := "SV_563879/113", status := .inForce, subs := [] }
def art_114 : Art := { law := "SV_563879", num := "114", id := "SV_563879/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "SV_563879", num := "115", id := "SV_563879/115", status := .inForce, subs := [] }
def art_116 : Art := { law := "SV_563879", num := "116", id := "SV_563879/116", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_117 : Art := { law := "SV_563879", num := "117", id := "SV_563879/117", status := .inForce, subs := [] }
def art_118 : Art := { law := "SV_563879", num := "118", id := "SV_563879/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "SV_563879", num := "119", id := "SV_563879/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "SV_563879", num := "120", id := "SV_563879/120", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_121 : Art := { law := "SV_563879", num := "121", id := "SV_563879/121", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_122 : Art := { law := "SV_563879", num := "122", id := "SV_563879/122", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_123 : Art := { law := "SV_563879", num := "123", id := "SV_563879/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "SV_563879", num := "124", id := "SV_563879/124", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_125 : Art := { law := "SV_563879", num := "125", id := "SV_563879/125", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_126 : Art := { law := "SV_563879", num := "126", id := "SV_563879/126", status := .inForce, subs := [] }
def art_127 : Art := { law := "SV_563879", num := "127", id := "SV_563879/127", status := .inForce, subs := [] }
def art_128 : Art := { law := "SV_563879", num := "128", id := "SV_563879/128", status := .inForce, subs := [] }
def art_129 : Art := { law := "SV_563879", num := "129", id := "SV_563879/129", status := .inForce, subs := [] }
def art_130 : Art := { law := "SV_563879", num := "130", id := "SV_563879/130", status := .inForce, subs := [] }
def art_131 : Art := { law := "SV_563879", num := "131", id := "SV_563879/131", status := .inForce, subs := [] }
def art_132 : Art := { law := "SV_563879", num := "132", id := "SV_563879/132", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_133 : Art := { law := "SV_563879", num := "133", id := "SV_563879/133", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_134 : Art := { law := "SV_563879", num := "134", id := "SV_563879/134", status := .inForce, subs := [] }
def art_135 : Art := { law := "SV_563879", num := "135", id := "SV_563879/135", status := .inForce, subs := [] }
def art_136 : Art := { law := "SV_563879", num := "136", id := "SV_563879/136", status := .inForce, subs := [] }
def art_137 : Art := { law := "SV_563879", num := "137", id := "SV_563879/137", status := .inForce, subs := [] }
def art_138 : Art := { law := "SV_563879", num := "138", id := "SV_563879/138", status := .inForce, subs := [] }
def art_139 : Art := { law := "SV_563879", num := "139", id := "SV_563879/139", status := .inForce, subs := [] }
def art_140 : Art := { law := "SV_563879", num := "140", id := "SV_563879/140", status := .inForce, subs := [] }
def art_141 : Art := { law := "SV_563879", num := "141", id := "SV_563879/141", status := .inForce, subs := [] }
def art_142 : Art := { law := "SV_563879", num := "142", id := "SV_563879/142", status := .inForce, subs := [] }
def art_143 : Art := { law := "SV_563879", num := "143", id := "SV_563879/143", status := .inForce, subs := [] }
def art_144 : Art := { law := "SV_563879", num := "144", id := "SV_563879/144", status := .inForce, subs := [] }
def art_145 : Art := { law := "SV_563879", num := "145", id := "SV_563879/145", status := .inForce, subs := [] }
def art_146 : Art := { law := "SV_563879", num := "146", id := "SV_563879/146", status := .inForce, subs := [] }
def art_147 : Art := { law := "SV_563879", num := "147", id := "SV_563879/147", status := .inForce, subs := [] }
def art_148 : Art := { law := "SV_563879", num := "148", id := "SV_563879/148", status := .inForce, subs := [] }
def art_149 : Art := { law := "SV_563879", num := "149", id := "SV_563879/149", status := .inForce, subs := [] }
def art_150 : Art := { law := "SV_563879", num := "150", id := "SV_563879/150", status := .inForce, subs := [] }
def art_151 : Art := { law := "SV_563879", num := "151", id := "SV_563879/151", status := .inForce, subs := [] }
def art_152 : Art := { law := "SV_563879", num := "152", id := "SV_563879/152", status := .inForce, subs := [] }
def art_153 : Art := { law := "SV_563879", num := "153", id := "SV_563879/153", status := .inForce, subs := [] }
def art_154 : Art := { law := "SV_563879", num := "154", id := "SV_563879/154", status := .inForce, subs := [] }
def art_155 : Art := { law := "SV_563879", num := "155", id := "SV_563879/155", status := .inForce, subs := [] }
def art_156 : Art := { law := "SV_563879", num := "156", id := "SV_563879/156", status := .inForce, subs := [] }
def art_157 : Art := { law := "SV_563879", num := "157", id := "SV_563879/157", status := .inForce, subs := [] }
def art_158 : Art := { law := "SV_563879", num := "158", id := "SV_563879/158", status := .inForce, subs := [] }
def art_159 : Art := { law := "SV_563879", num := "159", id := "SV_563879/159", status := .inForce, subs := [] }
def art_160 : Art := { law := "SV_563879", num := "160", id := "SV_563879/160", status := .inForce, subs := [] }
def art_161 : Art := { law := "SV_563879", num := "161", id := "SV_563879/161", status := .inForce, subs := [] }
def art_162 : Art := { law := "SV_563879", num := "162", id := "SV_563879/162", status := .inForce, subs := [] }
def art_163 : Art := { law := "SV_563879", num := "163", id := "SV_563879/163", status := .inForce, subs := [] }
def art_164 : Art := { law := "SV_563879", num := "164", id := "SV_563879/164", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_165 : Art := { law := "SV_563879", num := "165", id := "SV_563879/165", status := .inForce, subs := [] }
def art_166 : Art := { law := "SV_563879", num := "166", id := "SV_563879/166", status := .inForce, subs := [] }
def art_166_A : Art := { law := "SV_563879", num := "166-A", id := "SV_563879/166-A", status := .inForce, subs := [] }
def art_167 : Art := { law := "SV_563879", num := "167", id := "SV_563879/167", status := .inForce, subs := [] }
def art_168 : Art := { law := "SV_563879", num := "168", id := "SV_563879/168", status := .inForce, subs := [] }
def art_169 : Art := { law := "SV_563879", num := "169", id := "SV_563879/169", status := .inForce, subs := [] }
def art_170 : Art := { law := "SV_563879", num := "170", id := "SV_563879/170", status := .inForce, subs := [] }
def art_171 : Art := { law := "SV_563879", num := "171", id := "SV_563879/171", status := .inForce, subs := [] }
def art_172 : Art := { law := "SV_563879", num := "172", id := "SV_563879/172", status := .inForce, subs := [] }
def art_173 : Art := { law := "SV_563879", num := "173", id := "SV_563879/173", status := .inForce, subs := [] }
def art_174 : Art := { law := "SV_563879", num := "174", id := "SV_563879/174", status := .inForce, subs := [] }
def art_175 : Art := { law := "SV_563879", num := "175", id := "SV_563879/175", status := .inForce, subs := [] }
def art_176 : Art := { law := "SV_563879", num := "176", id := "SV_563879/176", status := .inForce, subs := [] }
def art_177 : Art := { law := "SV_563879", num := "177", id := "SV_563879/177", status := .inForce, subs := [] }
def art_178 : Art := { law := "SV_563879", num := "178", id := "SV_563879/178", status := .inForce, subs := [] }
def art_179 : Art := { law := "SV_563879", num := "179", id := "SV_563879/179", status := .inForce, subs := [] }
def art_180 : Art := { law := "SV_563879", num := "180", id := "SV_563879/180", status := .inForce, subs := [] }
def art_181 : Art := { law := "SV_563879", num := "181", id := "SV_563879/181", status := .inForce, subs := [] }
def art_182 : Art := { law := "SV_563879", num := "182", id := "SV_563879/182", status := .inForce, subs := [] }
def art_183 : Art := { law := "SV_563879", num := "183", id := "SV_563879/183", status := .inForce, subs := [] }
def art_184 : Art := { law := "SV_563879", num := "184", id := "SV_563879/184", status := .inForce, subs := [] }
def art_185 : Art := { law := "SV_563879", num := "185", id := "SV_563879/185", status := .inForce, subs := [] }
def art_186 : Art := { law := "SV_563879", num := "186", id := "SV_563879/186", status := .inForce, subs := [] }
def art_187 : Art := { law := "SV_563879", num := "187", id := "SV_563879/187", status := .inForce, subs := [] }
def art_188 : Art := { law := "SV_563879", num := "188", id := "SV_563879/188", status := .inForce, subs := [] }
def art_189 : Art := { law := "SV_563879", num := "189", id := "SV_563879/189", status := .inForce, subs := [] }
def art_190 : Art := { law := "SV_563879", num := "190", id := "SV_563879/190", status := .inForce, subs := [] }
def art_191 : Art := { law := "SV_563879", num := "191", id := "SV_563879/191", status := .inForce, subs := [] }
def art_192 : Art := { law := "SV_563879", num := "192", id := "SV_563879/192", status := .inForce, subs := [] }
def art_193 : Art := { law := "SV_563879", num := "193", id := "SV_563879/193", status := .inForce, subs := [] }
def art_194 : Art := { law := "SV_563879", num := "194", id := "SV_563879/194", status := .inForce, subs := [] }
def art_195 : Art := { law := "SV_563879", num := "195", id := "SV_563879/195", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_196 : Art := { law := "SV_563879", num := "196", id := "SV_563879/196", status := .inForce, subs := [] }
def art_197 : Art := { law := "SV_563879", num := "197", id := "SV_563879/197", status := .inForce, subs := [] }
def art_198 : Art := { law := "SV_563879", num := "198", id := "SV_563879/198", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_199 : Art := { law := "SV_563879", num := "199", id := "SV_563879/199", status := .inForce, subs := [] }
def art_200 : Art := { law := "SV_563879", num := "200", id := "SV_563879/200", status := .inForce, subs := [] }
def art_201 : Art := { law := "SV_563879", num := "201", id := "SV_563879/201", status := .inForce, subs := [] }
def art_202 : Art := { law := "SV_563879", num := "202", id := "SV_563879/202", status := .inForce, subs := [] }
def art_203 : Art := { law := "SV_563879", num := "203", id := "SV_563879/203", status := .inForce, subs := [] }
def art_204 : Art := { law := "SV_563879", num := "204", id := "SV_563879/204", status := .inForce, subs := [] }
def art_205 : Art := { law := "SV_563879", num := "205", id := "SV_563879/205", status := .inForce, subs := [] }
def art_206 : Art := { law := "SV_563879", num := "206", id := "SV_563879/206", status := .inForce, subs := [] }
def art_207 : Art := { law := "SV_563879", num := "207", id := "SV_563879/207", status := .inForce, subs := [] }
def art_208 : Art := { law := "SV_563879", num := "208", id := "SV_563879/208", status := .inForce, subs := [] }
def art_209 : Art := { law := "SV_563879", num := "209", id := "SV_563879/209", status := .inForce, subs := [] }
def art_210 : Art := { law := "SV_563879", num := "210", id := "SV_563879/210", status := .inForce, subs := [] }
def art_211 : Art := { law := "SV_563879", num := "211", id := "SV_563879/211", status := .inForce, subs := [] }
def art_212 : Art := { law := "SV_563879", num := "212", id := "SV_563879/212", status := .inForce, subs := [] }
def art_213 : Art := { law := "SV_563879", num := "213", id := "SV_563879/213", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_214 : Art := { law := "SV_563879", num := "214", id := "SV_563879/214", status := .inForce, subs := [] }
def art_215 : Art := { law := "SV_563879", num := "215", id := "SV_563879/215", status := .inForce, subs := [] }
def art_216 : Art := { law := "SV_563879", num := "216", id := "SV_563879/216", status := .inForce, subs := [] }
def art_217 : Art := { law := "SV_563879", num := "217", id := "SV_563879/217", status := .inForce, subs := [] }
def art_218 : Art := { law := "SV_563879", num := "218", id := "SV_563879/218", status := .inForce, subs := [] }
def art_219 : Art := { law := "SV_563879", num := "219", id := "SV_563879/219", status := .inForce, subs := [] }
def art_220 : Art := { law := "SV_563879", num := "220", id := "SV_563879/220", status := .inForce, subs := [] }
def art_221 : Art := { law := "SV_563879", num := "221", id := "SV_563879/221", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_222 : Art := { law := "SV_563879", num := "222", id := "SV_563879/222", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_223 : Art := { law := "SV_563879", num := "223", id := "SV_563879/223", status := .inForce, subs := [] }
def art_224 : Art := { law := "SV_563879", num := "224", id := "SV_563879/224", status := .inForce, subs := [] }
def art_225 : Art := { law := "SV_563879", num := "225", id := "SV_563879/225", status := .inForce, subs := [] }
def art_226 : Art := { law := "SV_563879", num := "226", id := "SV_563879/226", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_227 : Art := { law := "SV_563879", num := "227", id := "SV_563879/227", status := .inForce, subs := [] }
def art_228 : Art := { law := "SV_563879", num := "228", id := "SV_563879/228", status := .inForce, subs := [] }
def art_229 : Art := { law := "SV_563879", num := "229", id := "SV_563879/229", status := .inForce, subs := [] }
def art_230 : Art := { law := "SV_563879", num := "230", id := "SV_563879/230", status := .inForce, subs := [] }
def art_231 : Art := { law := "SV_563879", num := "231", id := "SV_563879/231", status := .inForce, subs := [] }
def art_232 : Art := { law := "SV_563879", num := "232", id := "SV_563879/232", status := .inForce, subs := [] }
def art_233 : Art := { law := "SV_563879", num := "233", id := "SV_563879/233", status := .inForce, subs := [] }
def art_234 : Art := { law := "SV_563879", num := "234", id := "SV_563879/234", status := .inForce, subs := [] }
def art_235 : Art := { law := "SV_563879", num := "235", id := "SV_563879/235", status := .inForce, subs := [] }
def art_236 : Art := { law := "SV_563879", num := "236", id := "SV_563879/236", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_237 : Art := { law := "SV_563879", num := "237", id := "SV_563879/237", status := .inForce, subs := [] }
def art_238 : Art := { law := "SV_563879", num := "238", id := "SV_563879/238", status := .inForce, subs := [] }
def art_239 : Art := { law := "SV_563879", num := "239", id := "SV_563879/239", status := .inForce, subs := [] }
def art_240 : Art := { law := "SV_563879", num := "240", id := "SV_563879/240", status := .inForce, subs := [] }
def art_241 : Art := { law := "SV_563879", num := "241", id := "SV_563879/241", status := .inForce, subs := [] }
def art_242 : Art := { law := "SV_563879", num := "242", id := "SV_563879/242", status := .inForce, subs := [] }
def art_243 : Art := { law := "SV_563879", num := "243", id := "SV_563879/243", status := .inForce, subs := [] }
def art_244 : Art := { law := "SV_563879", num := "244", id := "SV_563879/244", status := .inForce, subs := [] }
def art_245 : Art := { law := "SV_563879", num := "245", id := "SV_563879/245", status := .inForce, subs := [] }
def art_246 : Art := { law := "SV_563879", num := "246", id := "SV_563879/246", status := .inForce, subs := [] }
def art_247 : Art := { law := "SV_563879", num := "247", id := "SV_563879/247", status := .inForce, subs := [] }
def art_248 : Art := { law := "SV_563879", num := "248", id := "SV_563879/248", status := .inForce, subs := [] }
def art_249 : Art := { law := "SV_563879", num := "249", id := "SV_563879/249", status := .inForce, subs := [] }
def art_250 : Art := { law := "SV_563879", num := "250", id := "SV_563879/250", status := .inForce, subs := [] }
def art_251 : Art := { law := "SV_563879", num := "251", id := "SV_563879/251", status := .inForce, subs := [] }
def art_252 : Art := { law := "SV_563879", num := "252", id := "SV_563879/252", status := .inForce, subs := [] }
def art_253 : Art := { law := "SV_563879", num := "253", id := "SV_563879/253", status := .inForce, subs := [] }
def art_254 : Art := { law := "SV_563879", num := "254", id := "SV_563879/254", status := .inForce, subs := [] }
def art_255 : Art := { law := "SV_563879", num := "255", id := "SV_563879/255", status := .inForce, subs := [] }
def art_256 : Art := { law := "SV_563879", num := "256", id := "SV_563879/256", status := .inForce, subs := [] }
def art_257 : Art := { law := "SV_563879", num := "257", id := "SV_563879/257", status := .inForce, subs := [] }
def art_258 : Art := { law := "SV_563879", num := "258", id := "SV_563879/258", status := .inForce, subs := [] }
def art_259 : Art := { law := "SV_563879", num := "259", id := "SV_563879/259", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_259_A : Art := { law := "SV_563879", num := "259-A", id := "SV_563879/259-A", status := .inForce, subs := [] }
def art_259_B : Art := { law := "SV_563879", num := "259-B", id := "SV_563879/259-B", status := .inForce, subs := [] }
def art_259_C : Art := { law := "SV_563879", num := "259-C", id := "SV_563879/259-C", status := .inForce, subs := [("num:1", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_259_D : Art := { law := "SV_563879", num := "259-D", id := "SV_563879/259-D", status := .inForce, subs := [] }
def art_259_E : Art := { law := "SV_563879", num := "259-E", id := "SV_563879/259-E", status := .inForce, subs := [] }
def art_260 : Art := { law := "SV_563879", num := "260", id := "SV_563879/260", status := .inForce, subs := [] }
def art_261 : Art := { law := "SV_563879", num := "261", id := "SV_563879/261", status := .inForce, subs := [] }
def art_262 : Art := { law := "SV_563879", num := "262", id := "SV_563879/262", status := .inForce, subs := [] }
def art_263 : Art := { law := "SV_563879", num := "263", id := "SV_563879/263", status := .inForce, subs := [] }
def art_264 : Art := { law := "SV_563879", num := "264", id := "SV_563879/264", status := .inForce, subs := [] }
def art_265 : Art := { law := "SV_563879", num := "265", id := "SV_563879/265", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_266 : Art := { law := "SV_563879", num := "266", id := "SV_563879/266", status := .inForce, subs := [] }
def art_267 : Art := { law := "SV_563879", num := "267", id := "SV_563879/267", status := .inForce, subs := [] }
def art_268 : Art := { law := "SV_563879", num := "268", id := "SV_563879/268", status := .inForce, subs := [] }
def art_269 : Art := { law := "SV_563879", num := "269", id := "SV_563879/269", status := .inForce, subs := [] }
def art_270 : Art := { law := "SV_563879", num := "270", id := "SV_563879/270", status := .inForce, subs := [] }
def art_270_A : Art := { law := "SV_563879", num := "270-A", id := "SV_563879/270-A", status := .inForce, subs := [] }
def art_271 : Art := { law := "SV_563879", num := "271", id := "SV_563879/271", status := .inForce, subs := [] }
def art_272 : Art := { law := "SV_563879", num := "272", id := "SV_563879/272", status := .inForce, subs := [] }
def art_273 : Art := { law := "SV_563879", num := "273", id := "SV_563879/273", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce)] }
def art_274 : Art := { law := "SV_563879", num := "274", id := "SV_563879/274", status := .inForce, subs := [] }
def art_275 : Art := { law := "SV_563879", num := "275", id := "SV_563879/275", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_276 : Art := { law := "SV_563879", num := "276", id := "SV_563879/276", status := .inForce, subs := [] }
def art_277 : Art := { law := "SV_563879", num := "277", id := "SV_563879/277", status := .inForce, subs := [] }
def art_278 : Art := { law := "SV_563879", num := "278", id := "SV_563879/278", status := .inForce, subs := [] }
def art_279 : Art := { law := "SV_563879", num := "279", id := "SV_563879/279", status := .inForce, subs := [] }
def art_280 : Art := { law := "SV_563879", num := "280", id := "SV_563879/280", status := .inForce, subs := [] }
def art_281 : Art := { law := "SV_563879", num := "281", id := "SV_563879/281", status := .inForce, subs := [] }
def art_282 : Art := { law := "SV_563879", num := "282", id := "SV_563879/282", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_283 : Art := { law := "SV_563879", num := "283", id := "SV_563879/283", status := .inForce, subs := [] }
def art_284 : Art := { law := "SV_563879", num := "284", id := "SV_563879/284", status := .inForce, subs := [] }
def art_285 : Art := { law := "SV_563879", num := "285", id := "SV_563879/285", status := .inForce, subs := [] }
def art_286 : Art := { law := "SV_563879", num := "286", id := "SV_563879/286", status := .inForce, subs := [] }
def art_287 : Art := { law := "SV_563879", num := "287", id := "SV_563879/287", status := .inForce, subs := [] }
def art_288 : Art := { law := "SV_563879", num := "288", id := "SV_563879/288", status := .inForce, subs := [] }
def art_289 : Art := { law := "SV_563879", num := "289", id := "SV_563879/289", status := .inForce, subs := [] }
def art_290 : Art := { law := "SV_563879", num := "290", id := "SV_563879/290", status := .inForce, subs := [] }
def art_291 : Art := { law := "SV_563879", num := "291", id := "SV_563879/291", status := .inForce, subs := [] }
def art_292 : Art := { law := "SV_563879", num := "292", id := "SV_563879/292", status := .inForce, subs := [] }
def art_293 : Art := { law := "SV_563879", num := "293", id := "SV_563879/293", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_294 : Art := { law := "SV_563879", num := "294", id := "SV_563879/294", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_294_A : Art := { law := "SV_563879", num := "294-A", id := "SV_563879/294-A", status := .inForce, subs := [] }
def art_295 : Art := { law := "SV_563879", num := "295", id := "SV_563879/295", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_296 : Art := { law := "SV_563879", num := "296", id := "SV_563879/296", status := .inForce, subs := [] }
def art_297 : Art := { law := "SV_563879", num := "297", id := "SV_563879/297", status := .inForce, subs := [] }
def art_298 : Art := { law := "SV_563879", num := "298", id := "SV_563879/298", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_299 : Art := { law := "SV_563879", num := "299", id := "SV_563879/299", status := .inForce, subs := [] }
def art_300 : Art := { law := "SV_563879", num := "300", id := "SV_563879/300", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_301 : Art := { law := "SV_563879", num := "301", id := "SV_563879/301", status := .inForce, subs := [] }
def art_302 : Art := { law := "SV_563879", num := "302", id := "SV_563879/302", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_303 : Art := { law := "SV_563879", num := "303", id := "SV_563879/303", status := .inForce, subs := [] }
def art_304 : Art := { law := "SV_563879", num := "304", id := "SV_563879/304", status := .inForce, subs := [] }
def art_305 : Art := { law := "SV_563879", num := "305", id := "SV_563879/305", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_306 : Art := { law := "SV_563879", num := "306", id := "SV_563879/306", status := .inForce, subs := [] }
def art_307 : Art := { law := "SV_563879", num := "307", id := "SV_563879/307", status := .inForce, subs := [] }
def art_308 : Art := { law := "SV_563879", num := "308", id := "SV_563879/308", status := .inForce, subs := [] }
def art_309 : Art := { law := "SV_563879", num := "309", id := "SV_563879/309", status := .inForce, subs := [] }
def art_310 : Art := { law := "SV_563879", num := "310", id := "SV_563879/310", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_311 : Art := { law := "SV_563879", num := "311", id := "SV_563879/311", status := .inForce, subs := [] }
def art_312 : Art := { law := "SV_563879", num := "312", id := "SV_563879/312", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_313 : Art := { law := "SV_563879", num := "313", id := "SV_563879/313", status := .inForce, subs := [] }
def art_314 : Art := { law := "SV_563879", num := "314", id := "SV_563879/314", status := .inForce, subs := [] }
def art_315 : Art := { law := "SV_563879", num := "315", id := "SV_563879/315", status := .inForce, subs := [] }
def art_316 : Art := { law := "SV_563879", num := "316", id := "SV_563879/316", status := .inForce, subs := [] }
def art_317 : Art := { law := "SV_563879", num := "317", id := "SV_563879/317", status := .inForce, subs := [] }
def art_318 : Art := { law := "SV_563879", num := "318", id := "SV_563879/318", status := .inForce, subs := [] }
def art_319 : Art := { law := "SV_563879", num := "319", id := "SV_563879/319", status := .inForce, subs := [] }
def art_320 : Art := { law := "SV_563879", num := "320", id := "SV_563879/320", status := .inForce, subs := [] }
def art_321 : Art := { law := "SV_563879", num := "321", id := "SV_563879/321", status := .inForce, subs := [] }
def art_322 : Art := { law := "SV_563879", num := "322", id := "SV_563879/322", status := .inForce, subs := [] }
def art_323 : Art := { law := "SV_563879", num := "323", id := "SV_563879/323", status := .inForce, subs := [] }
def art_323_A : Art := { law := "SV_563879", num := "323-A", id := "SV_563879/323-A", status := .inForce, subs := [] }
def art_324 : Art := { law := "SV_563879", num := "324", id := "SV_563879/324", status := .inForce, subs := [] }
def art_325 : Art := { law := "SV_563879", num := "325", id := "SV_563879/325", status := .inForce, subs := [] }
def art_326 : Art := { law := "SV_563879", num := "326", id := "SV_563879/326", status := .inForce, subs := [] }
def art_327 : Art := { law := "SV_563879", num := "327", id := "SV_563879/327", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_328 : Art := { law := "SV_563879", num := "328", id := "SV_563879/328", status := .inForce, subs := [] }
def art_329 : Art := { law := "SV_563879", num := "329", id := "SV_563879/329", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_330 : Art := { law := "SV_563879", num := "330", id := "SV_563879/330", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_331 : Art := { law := "SV_563879", num := "331", id := "SV_563879/331", status := .inForce, subs := [] }
def art_332 : Art := { law := "SV_563879", num := "332", id := "SV_563879/332", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_333 : Art := { law := "SV_563879", num := "333", id := "SV_563879/333", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_334 : Art := { law := "SV_563879", num := "334", id := "SV_563879/334", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_335 : Art := { law := "SV_563879", num := "335", id := "SV_563879/335", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_336 : Art := { law := "SV_563879", num := "336", id := "SV_563879/336", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_337 : Art := { law := "SV_563879", num := "337", id := "SV_563879/337", status := .inForce, subs := [] }
def art_338 : Art := { law := "SV_563879", num := "338", id := "SV_563879/338", status := .inForce, subs := [] }
def art_339 : Art := { law := "SV_563879", num := "339", id := "SV_563879/339", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_340 : Art := { law := "SV_563879", num := "340", id := "SV_563879/340", status := .inForce, subs := [] }
def art_341 : Art := { law := "SV_563879", num := "341", id := "SV_563879/341", status := .inForce, subs := [] }
def art_342 : Art := { law := "SV_563879", num := "342", id := "SV_563879/342", status := .inForce, subs := [] }
def art_343 : Art := { law := "SV_563879", num := "343", id := "SV_563879/343", status := .inForce, subs := [] }
def art_344 : Art := { law := "SV_563879", num := "344", id := "SV_563879/344", status := .inForce, subs := [] }
def art_345 : Art := { law := "SV_563879", num := "345", id := "SV_563879/345", status := .inForce, subs := [] }
def art_346 : Art := { law := "SV_563879", num := "346", id := "SV_563879/346", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_347 : Art := { law := "SV_563879", num := "347", id := "SV_563879/347", status := .inForce, subs := [] }
def art_348 : Art := { law := "SV_563879", num := "348", id := "SV_563879/348", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_349 : Art := { law := "SV_563879", num := "349", id := "SV_563879/349", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_350 : Art := { law := "SV_563879", num := "350", id := "SV_563879/350", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_351 : Art := { law := "SV_563879", num := "351", id := "SV_563879/351", status := .inForce, subs := [] }
def art_352 : Art := { law := "SV_563879", num := "352", id := "SV_563879/352", status := .inForce, subs := [] }
def art_353 : Art := { law := "SV_563879", num := "353", id := "SV_563879/353", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_354 : Art := { law := "SV_563879", num := "354", id := "SV_563879/354", status := .inForce, subs := [] }
def art_355 : Art := { law := "SV_563879", num := "355", id := "SV_563879/355", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_356 : Art := { law := "SV_563879", num := "356", id := "SV_563879/356", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_357 : Art := { law := "SV_563879", num := "357", id := "SV_563879/357", status := .inForce, subs := [] }
def art_358 : Art := { law := "SV_563879", num := "358", id := "SV_563879/358", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce)] }
def art_359 : Art := { law := "SV_563879", num := "359", id := "SV_563879/359", status := .inForce, subs := [] }
def art_360 : Art := { law := "SV_563879", num := "360", id := "SV_563879/360", status := .inForce, subs := [] }
def art_361 : Art := { law := "SV_563879", num := "361", id := "SV_563879/361", status := .inForce, subs := [] }
def art_362 : Art := { law := "SV_563879", num := "362", id := "SV_563879/362", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce)] }
def art_363 : Art := { law := "SV_563879", num := "363", id := "SV_563879/363", status := .inForce, subs := [] }
def art_364 : Art := { law := "SV_563879", num := "364", id := "SV_563879/364", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_365 : Art := { law := "SV_563879", num := "365", id := "SV_563879/365", status := .inForce, subs := [] }
def art_366 : Art := { law := "SV_563879", num := "366", id := "SV_563879/366", status := .inForce, subs := [] }
def art_367 : Art := { law := "SV_563879", num := "367", id := "SV_563879/367", status := .inForce, subs := [] }
def art_368 : Art := { law := "SV_563879", num := "368", id := "SV_563879/368", status := .inForce, subs := [] }
def art_369 : Art := { law := "SV_563879", num := "369", id := "SV_563879/369", status := .inForce, subs := [] }
def art_370 : Art := { law := "SV_563879", num := "370", id := "SV_563879/370", status := .inForce, subs := [] }
def art_371 : Art := { law := "SV_563879", num := "371", id := "SV_563879/371", status := .inForce, subs := [] }
def art_372 : Art := { law := "SV_563879", num := "372", id := "SV_563879/372", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_373 : Art := { law := "SV_563879", num := "373", id := "SV_563879/373", status := .inForce, subs := [] }
def art_374 : Art := { law := "SV_563879", num := "374", id := "SV_563879/374", status := .inForce, subs := [] }
def art_375 : Art := { law := "SV_563879", num := "375", id := "SV_563879/375", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_376 : Art := { law := "SV_563879", num := "376", id := "SV_563879/376", status := .inForce, subs := [] }
def art_377 : Art := { law := "SV_563879", num := "377", id := "SV_563879/377", status := .inForce, subs := [] }
def art_378 : Art := { law := "SV_563879", num := "378", id := "SV_563879/378", status := .inForce, subs := [] }
def art_379 : Art := { law := "SV_563879", num := "379", id := "SV_563879/379", status := .inForce, subs := [] }
def art_380 : Art := { law := "SV_563879", num := "380", id := "SV_563879/380", status := .inForce, subs := [] }
def art_381 : Art := { law := "SV_563879", num := "381", id := "SV_563879/381", status := .inForce, subs := [] }
def art_382 : Art := { law := "SV_563879", num := "382", id := "SV_563879/382", status := .inForce, subs := [] }
def art_383 : Art := { law := "SV_563879", num := "383", id := "SV_563879/383", status := .inForce, subs := [] }
def art_384 : Art := { law := "SV_563879", num := "384", id := "SV_563879/384", status := .inForce, subs := [] }
def art_385 : Art := { law := "SV_563879", num := "385", id := "SV_563879/385", status := .inForce, subs := [] }
def art_386 : Art := { law := "SV_563879", num := "386", id := "SV_563879/386", status := .inForce, subs := [] }
def art_387 : Art := { law := "SV_563879", num := "387", id := "SV_563879/387", status := .inForce, subs := [] }
def art_388 : Art := { law := "SV_563879", num := "388", id := "SV_563879/388", status := .inForce, subs := [] }
def art_389 : Art := { law := "SV_563879", num := "389", id := "SV_563879/389", status := .inForce, subs := [] }
def art_390 : Art := { law := "SV_563879", num := "390", id := "SV_563879/390", status := .inForce, subs := [] }
def art_391 : Art := { law := "SV_563879", num := "391", id := "SV_563879/391", status := .inForce, subs := [] }
def art_392 : Art := { law := "SV_563879", num := "392", id := "SV_563879/392", status := .inForce, subs := [] }
def art_393 : Art := { law := "SV_563879", num := "393", id := "SV_563879/393", status := .inForce, subs := [] }
def art_394 : Art := { law := "SV_563879", num := "394", id := "SV_563879/394", status := .inForce, subs := [] }
def art_395 : Art := { law := "SV_563879", num := "395", id := "SV_563879/395", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_396 : Art := { law := "SV_563879", num := "396", id := "SV_563879/396", status := .inForce, subs := [] }
def art_397 : Art := { law := "SV_563879", num := "397", id := "SV_563879/397", status := .inForce, subs := [] }
def art_398 : Art := { law := "SV_563879", num := "398", id := "SV_563879/398", status := .inForce, subs := [] }
def art_399 : Art := { law := "SV_563879", num := "399", id := "SV_563879/399", status := .inForce, subs := [] }
def art_400 : Art := { law := "SV_563879", num := "400", id := "SV_563879/400", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_401 : Art := { law := "SV_563879", num := "401", id := "SV_563879/401", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_402 : Art := { law := "SV_563879", num := "402", id := "SV_563879/402", status := .inForce, subs := [] }
def art_403 : Art := { law := "SV_563879", num := "403", id := "SV_563879/403", status := .inForce, subs := [] }
def art_404 : Art := { law := "SV_563879", num := "404", id := "SV_563879/404", status := .inForce, subs := [] }
def art_405 : Art := { law := "SV_563879", num := "405", id := "SV_563879/405", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_406 : Art := { law := "SV_563879", num := "406", id := "SV_563879/406", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_407 : Art := { law := "SV_563879", num := "407", id := "SV_563879/407", status := .inForce, subs := [] }
def art_408 : Art := { law := "SV_563879", num := "408", id := "SV_563879/408", status := .inForce, subs := [] }
def art_409 : Art := { law := "SV_563879", num := "409", id := "SV_563879/409", status := .inForce, subs := [] }
def art_410 : Art := { law := "SV_563879", num := "410", id := "SV_563879/410", status := .inForce, subs := [] }
def art_411 : Art := { law := "SV_563879", num := "411", id := "SV_563879/411", status := .inForce, subs := [] }
def art_412 : Art := { law := "SV_563879", num := "412", id := "SV_563879/412", status := .inForce, subs := [] }
def art_413 : Art := { law := "SV_563879", num := "413", id := "SV_563879/413", status := .inForce, subs := [] }
def art_414 : Art := { law := "SV_563879", num := "414", id := "SV_563879/414", status := .inForce, subs := [] }
def art_415 : Art := { law := "SV_563879", num := "415", id := "SV_563879/415", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_416 : Art := { law := "SV_563879", num := "416", id := "SV_563879/416", status := .inForce, subs := [] }
def art_416_A : Art := { law := "SV_563879", num := "416-A", id := "SV_563879/416-A", status := .inForce, subs := [] }
def art_416_B : Art := { law := "SV_563879", num := "416-B", id := "SV_563879/416-B", status := .inForce, subs := [] }
def art_416_C : Art := { law := "SV_563879", num := "416-C", id := "SV_563879/416-C", status := .inForce, subs := [] }
def art_416_D : Art := { law := "SV_563879", num := "416-D", id := "SV_563879/416-D", status := .inForce, subs := [] }
def art_416_E : Art := { law := "SV_563879", num := "416-E", id := "SV_563879/416-E", status := .inForce, subs := [] }
def art_416_F : Art := { law := "SV_563879", num := "416-F", id := "SV_563879/416-F", status := .inForce, subs := [] }
def art_416_G : Art := { law := "SV_563879", num := "416-G", id := "SV_563879/416-G", status := .inForce, subs := [] }
def art_416_H : Art := { law := "SV_563879", num := "416-H", id := "SV_563879/416-H", status := .inForce, subs := [] }
def art_416_I : Art := { law := "SV_563879", num := "416-I", id := "SV_563879/416-I", status := .inForce, subs := [] }
def art_417 : Art := { law := "SV_563879", num := "417", id := "SV_563879/417", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_418 : Art := { law := "SV_563879", num := "418", id := "SV_563879/418", status := .inForce, subs := [] }
def art_419 : Art := { law := "SV_563879", num := "419", id := "SV_563879/419", status := .inForce, subs := [] }
def art_420 : Art := { law := "SV_563879", num := "420", id := "SV_563879/420", status := .inForce, subs := [] }
def art_421 : Art := { law := "SV_563879", num := "421", id := "SV_563879/421", status := .inForce, subs := [] }
def art_422 : Art := { law := "SV_563879", num := "422", id := "SV_563879/422", status := .inForce, subs := [] }
def art_423 : Art := { law := "SV_563879", num := "423", id := "SV_563879/423", status := .inForce, subs := [] }
def art_424 : Art := { law := "SV_563879", num := "424", id := "SV_563879/424", status := .inForce, subs := [] }
def art_425 : Art := { law := "SV_563879", num := "425", id := "SV_563879/425", status := .inForce, subs := [] }
def art_426 : Art := { law := "SV_563879", num := "426", id := "SV_563879/426", status := .inForce, subs := [] }
def art_427 : Art := { law := "SV_563879", num := "427", id := "SV_563879/427", status := .inForce, subs := [] }
def art_428 : Art := { law := "SV_563879", num := "428", id := "SV_563879/428", status := .inForce, subs := [] }
def art_429 : Art := { law := "SV_563879", num := "429", id := "SV_563879/429", status := .inForce, subs := [] }
def art_430 : Art := { law := "SV_563879", num := "430", id := "SV_563879/430", status := .inForce, subs := [] }
def art_431 : Art := { law := "SV_563879", num := "431", id := "SV_563879/431", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_432 : Art := { law := "SV_563879", num := "432", id := "SV_563879/432", status := .inForce, subs := [] }
def art_433 : Art := { law := "SV_563879", num := "433", id := "SV_563879/433", status := .inForce, subs := [] }
def art_434 : Art := { law := "SV_563879", num := "434", id := "SV_563879/434", status := .inForce, subs := [] }
def art_435 : Art := { law := "SV_563879", num := "435", id := "SV_563879/435", status := .inForce, subs := [] }
def art_436 : Art := { law := "SV_563879", num := "436", id := "SV_563879/436", status := .inForce, subs := [] }
def art_437 : Art := { law := "SV_563879", num := "437", id := "SV_563879/437", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_438 : Art := { law := "SV_563879", num := "438", id := "SV_563879/438", status := .inForce, subs := [] }
def art_439 : Art := { law := "SV_563879", num := "439", id := "SV_563879/439", status := .inForce, subs := [] }
def art_440 : Art := { law := "SV_563879", num := "440", id := "SV_563879/440", status := .inForce, subs := [] }
def art_441 : Art := { law := "SV_563879", num := "441", id := "SV_563879/441", status := .inForce, subs := [] }
def art_442 : Art := { law := "SV_563879", num := "442", id := "SV_563879/442", status := .inForce, subs := [] }
def art_443 : Art := { law := "SV_563879", num := "443", id := "SV_563879/443", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_444 : Art := { law := "SV_563879", num := "444", id := "SV_563879/444", status := .inForce, subs := [] }
def art_445 : Art := { law := "SV_563879", num := "445", id := "SV_563879/445", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_446 : Art := { law := "SV_563879", num := "446", id := "SV_563879/446", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_447 : Art := { law := "SV_563879", num := "447", id := "SV_563879/447", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_448 : Art := { law := "SV_563879", num := "448", id := "SV_563879/448", status := .inForce, subs := [] }
def art_449 : Art := { law := "SV_563879", num := "449", id := "SV_563879/449", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_450 : Art := { law := "SV_563879", num := "450", id := "SV_563879/450", status := .inForce, subs := [] }
def art_451 : Art := { law := "SV_563879", num := "451", id := "SV_563879/451", status := .inForce, subs := [] }
def art_452 : Art := { law := "SV_563879", num := "452", id := "SV_563879/452", status := .inForce, subs := [] }
def art_453 : Art := { law := "SV_563879", num := "453", id := "SV_563879/453", status := .inForce, subs := [] }
def art_454 : Art := { law := "SV_563879", num := "454", id := "SV_563879/454", status := .inForce, subs := [] }
def art_455 : Art := { law := "SV_563879", num := "455", id := "SV_563879/455", status := .inForce, subs := [] }
def art_456 : Art := { law := "SV_563879", num := "456", id := "SV_563879/456", status := .inForce, subs := [] }
def art_457 : Art := { law := "SV_563879", num := "457", id := "SV_563879/457", status := .inForce, subs := [] }
def art_458 : Art := { law := "SV_563879", num := "458", id := "SV_563879/458", status := .inForce, subs := [] }
def art_459 : Art := { law := "SV_563879", num := "459", id := "SV_563879/459", status := .inForce, subs := [] }
def art_460 : Art := { law := "SV_563879", num := "460", id := "SV_563879/460", status := .inForce, subs := [] }
def art_461 : Art := { law := "SV_563879", num := "461", id := "SV_563879/461", status := .inForce, subs := [] }
def art_462 : Art := { law := "SV_563879", num := "462", id := "SV_563879/462", status := .inForce, subs := [] }
def art_463 : Art := { law := "SV_563879", num := "463", id := "SV_563879/463", status := .inForce, subs := [] }
def art_464 : Art := { law := "SV_563879", num := "464", id := "SV_563879/464", status := .inForce, subs := [] }
def art_465 : Art := { law := "SV_563879", num := "465", id := "SV_563879/465", status := .inForce, subs := [] }
def art_466 : Art := { law := "SV_563879", num := "466", id := "SV_563879/466", status := .inForce, subs := [] }
def art_467 : Art := { law := "SV_563879", num := "467", id := "SV_563879/467", status := .inForce, subs := [] }
def art_468 : Art := { law := "SV_563879", num := "468", id := "SV_563879/468", status := .inForce, subs := [] }
def art_469 : Art := { law := "SV_563879", num := "469", id := "SV_563879/469", status := .inForce, subs := [] }
def art_470 : Art := { law := "SV_563879", num := "470", id := "SV_563879/470", status := .inForce, subs := [] }
def art_471 : Art := { law := "SV_563879", num := "471", id := "SV_563879/471", status := .inForce, subs := [] }
def art_472 : Art := { law := "SV_563879", num := "472", id := "SV_563879/472", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_473 : Art := { law := "SV_563879", num := "473", id := "SV_563879/473", status := .inForce, subs := [] }
def art_474 : Art := { law := "SV_563879", num := "474", id := "SV_563879/474", status := .inForce, subs := [] }
def art_475 : Art := { law := "SV_563879", num := "475", id := "SV_563879/475", status := .inForce, subs := [] }
def art_476 : Art := { law := "SV_563879", num := "476", id := "SV_563879/476", status := .inForce, subs := [] }
def art_477 : Art := { law := "SV_563879", num := "477", id := "SV_563879/477", status := .inForce, subs := [] }
def art_478 : Art := { law := "SV_563879", num := "478", id := "SV_563879/478", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce)] }
def art_479 : Art := { law := "SV_563879", num := "479", id := "SV_563879/479", status := .inForce, subs := [] }
def art_480 : Art := { law := "SV_563879", num := "480", id := "SV_563879/480", status := .inForce, subs := [] }
def art_481 : Art := { law := "SV_563879", num := "481", id := "SV_563879/481", status := .inForce, subs := [] }
def art_482 : Art := { law := "SV_563879", num := "482", id := "SV_563879/482", status := .inForce, subs := [] }
def art_483 : Art := { law := "SV_563879", num := "483", id := "SV_563879/483", status := .inForce, subs := [] }
def art_484 : Art := { law := "SV_563879", num := "484", id := "SV_563879/484", status := .inForce, subs := [] }
def art_485 : Art := { law := "SV_563879", num := "485", id := "SV_563879/485", status := .inForce, subs := [] }
def art_486 : Art := { law := "SV_563879", num := "486", id := "SV_563879/486", status := .inForce, subs := [] }
def art_487 : Art := { law := "SV_563879", num := "487", id := "SV_563879/487", status := .inForce, subs := [] }
def art_488 : Art := { law := "SV_563879", num := "488", id := "SV_563879/488", status := .inForce, subs := [] }
def art_489 : Art := { law := "SV_563879", num := "489", id := "SV_563879/489", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce)] }
def art_490 : Art := { law := "SV_563879", num := "490", id := "SV_563879/490", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_491 : Art := { law := "SV_563879", num := "491", id := "SV_563879/491", status := .inForce, subs := [] }
def art_492 : Art := { law := "SV_563879", num := "492", id := "SV_563879/492", status := .inForce, subs := [] }
def art_493 : Art := { law := "SV_563879", num := "493", id := "SV_563879/493", status := .inForce, subs := [] }
def art_494 : Art := { law := "SV_563879", num := "494", id := "SV_563879/494", status := .inForce, subs := [] }
def art_495 : Art := { law := "SV_563879", num := "495", id := "SV_563879/495", status := .inForce, subs := [] }
def art_496 : Art := { law := "SV_563879", num := "496", id := "SV_563879/496", status := .inForce, subs := [] }
def art_497 : Art := { law := "SV_563879", num := "497", id := "SV_563879/497", status := .inForce, subs := [] }
def art_498 : Art := { law := "SV_563879", num := "498", id := "SV_563879/498", status := .inForce, subs := [] }
def art_499 : Art := { law := "SV_563879", num := "499", id := "SV_563879/499", status := .inForce, subs := [] }
def art_500 : Art := { law := "SV_563879", num := "500", id := "SV_563879/500", status := .inForce, subs := [] }
def art_501 : Art := { law := "SV_563879", num := "501", id := "SV_563879/501", status := .inForce, subs := [] }
def art_502 : Art := { law := "SV_563879", num := "502", id := "SV_563879/502", status := .inForce, subs := [] }
def art_502_A : Art := { law := "SV_563879", num := "502-A", id := "SV_563879/502-A", status := .inForce, subs := [] }
def art_502_B : Art := { law := "SV_563879", num := "502-B", id := "SV_563879/502-B", status := .inForce, subs := [] }
def art_502_C : Art := { law := "SV_563879", num := "502-C", id := "SV_563879/502-C", status := .inForce, subs := [] }
def art_502_D : Art := { law := "SV_563879", num := "502-D", id := "SV_563879/502-D", status := .inForce, subs := [] }
def art_502_E : Art := { law := "SV_563879", num := "502-E", id := "SV_563879/502-E", status := .inForce, subs := [] }
def art_502_F : Art := { law := "SV_563879", num := "502-F", id := "SV_563879/502-F", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_502_G : Art := { law := "SV_563879", num := "502-G", id := "SV_563879/502-G", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_502_H : Art := { law := "SV_563879", num := "502-H", id := "SV_563879/502-H", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_502_I : Art := { law := "SV_563879", num := "502-I", id := "SV_563879/502-I", status := .inForce, subs := [] }
def art_502_J : Art := { law := "SV_563879", num := "502-J", id := "SV_563879/502-J", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_502_K : Art := { law := "SV_563879", num := "502-K", id := "SV_563879/502-K", status := .inForce, subs := [] }
def art_502_L : Art := { law := "SV_563879", num := "502-L", id := "SV_563879/502-L", status := .inForce, subs := [] }
def art_502_M : Art := { law := "SV_563879", num := "502-M", id := "SV_563879/502-M", status := .inForce, subs := [] }
def art_502_N : Art := { law := "SV_563879", num := "502-N", id := "SV_563879/502-N", status := .inForce, subs := [] }
def art_502_dup2 : Art := { law := "SV_563879", num := "502", id := "SV_563879/502", status := .inForce, subs := [] }
def art_502_O : Art := { law := "SV_563879", num := "502-O", id := "SV_563879/502-O", status := .inForce, subs := [] }
def art_502_P : Art := { law := "SV_563879", num := "502-P", id := "SV_563879/502-P", status := .inForce, subs := [] }
def art_502_Q : Art := { law := "SV_563879", num := "502-Q", id := "SV_563879/502-Q", status := .inForce, subs := [] }
def art_502_R : Art := { law := "SV_563879", num := "502-R", id := "SV_563879/502-R", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_502_S : Art := { law := "SV_563879", num := "502-S", id := "SV_563879/502-S", status := .inForce, subs := [] }
def art_502_T : Art := { law := "SV_563879", num := "502-T", id := "SV_563879/502-T", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_502_U : Art := { law := "SV_563879", num := "502-U", id := "SV_563879/502-U", status := .inForce, subs := [] }
def art_502_V : Art := { law := "SV_563879", num := "502-V", id := "SV_563879/502-V", status := .inForce, subs := [] }
def art_502_W : Art := { law := "SV_563879", num := "502-W", id := "SV_563879/502-W", status := .inForce, subs := [] }
def art_502_X : Art := { law := "SV_563879", num := "502-X", id := "SV_563879/502-X", status := .inForce, subs := [] }
def art_502_Y : Art := { law := "SV_563879", num := "502-Y", id := "SV_563879/502-Y", status := .inForce, subs := [] }
def art_502_Z : Art := { law := "SV_563879", num := "502-Z", id := "SV_563879/502-Z", status := .inForce, subs := [] }
def art_502_AA : Art := { law := "SV_563879", num := "502-AA", id := "SV_563879/502-AA", status := .inForce, subs := [] }
def art_502_BB : Art := { law := "SV_563879", num := "502-BB", id := "SV_563879/502-BB", status := .inForce, subs := [] }
def art_502_CC : Art := { law := "SV_563879", num := "502-CC", id := "SV_563879/502-CC", status := .inForce, subs := [] }
def art_502_DD : Art := { law := "SV_563879", num := "502-DD", id := "SV_563879/502-DD", status := .inForce, subs := [] }
def art_502_EE : Art := { law := "SV_563879", num := "502-EE", id := "SV_563879/502-EE", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce)] }
def art_502_FF : Art := { law := "SV_563879", num := "502-FF", id := "SV_563879/502-FF", status := .inForce, subs := [] }
def art_502_GG : Art := { law := "SV_563879", num := "502-GG", id := "SV_563879/502-GG", status := .inForce, subs := [] }
def art_502_HH : Art := { law := "SV_563879", num := "502-HH", id := "SV_563879/502-HH", status := .inForce, subs := [] }
def art_502_II : Art := { law := "SV_563879", num := "502-II", id := "SV_563879/502-II", status := .inForce, subs := [] }
def art_502_JJ : Art := { law := "SV_563879", num := "502-JJ", id := "SV_563879/502-JJ", status := .inForce, subs := [] }
def art_502_KK : Art := { law := "SV_563879", num := "502-KK", id := "SV_563879/502-KK", status := .inForce, subs := [] }
def art_502_LL : Art := { law := "SV_563879", num := "502-LL", id := "SV_563879/502-LL", status := .inForce, subs := [] }
def art_502_MM : Art := { law := "SV_563879", num := "502-MM", id := "SV_563879/502-MM", status := .inForce, subs := [] }
def art_502_NN : Art := { law := "SV_563879", num := "502-NN", id := "SV_563879/502-NN", status := .inForce, subs := [] }
def art_502_dup3 : Art := { law := "SV_563879", num := "502", id := "SV_563879/502", status := .inForce, subs := [] }
def art_502_OO : Art := { law := "SV_563879", num := "502-OO", id := "SV_563879/502-OO", status := .inForce, subs := [] }
def art_502_PP : Art := { law := "SV_563879", num := "502-PP", id := "SV_563879/502-PP", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce)] }
def art_502_QQ : Art := { law := "SV_563879", num := "502-QQ", id := "SV_563879/502-QQ", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_502_RR : Art := { law := "SV_563879", num := "502-RR", id := "SV_563879/502-RR", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_502_SS : Art := { law := "SV_563879", num := "502-SS", id := "SV_563879/502-SS", status := .inForce, subs := [] }
def art_502_TT : Art := { law := "SV_563879", num := "502-TT", id := "SV_563879/502-TT", status := .inForce, subs := [] }
def art_502_UU : Art := { law := "SV_563879", num := "502-UU", id := "SV_563879/502-UU", status := .inForce, subs := [] }
def art_502_VV : Art := { law := "SV_563879", num := "502-VV", id := "SV_563879/502-VV", status := .inForce, subs := [] }
def art_502_WW : Art := { law := "SV_563879", num := "502-WW", id := "SV_563879/502-WW", status := .inForce, subs := [] }
def art_502_XX : Art := { law := "SV_563879", num := "502-XX", id := "SV_563879/502-XX", status := .inForce, subs := [] }
def art_502_YY : Art := { law := "SV_563879", num := "502-YY", id := "SV_563879/502-YY", status := .inForce, subs := [] }
def art_502_ZZ : Art := { law := "SV_563879", num := "502-ZZ", id := "SV_563879/502-ZZ", status := .inForce, subs := [] }
def art_502_dup4 : Art := { law := "SV_563879", num := "502", id := "SV_563879/502", status := .inForce, subs := [] }
def art_503 : Art := { law := "SV_563879", num := "503", id := "SV_563879/503", status := .inForce, subs := [] }
def art_504 : Art := { law := "SV_563879", num := "504", id := "SV_563879/504", status := .inForce, subs := [] }
def art_505 : Art := { law := "SV_563879", num := "505", id := "SV_563879/505", status := .inForce, subs := [] }
def art_506 : Art := { law := "SV_563879", num := "506", id := "SV_563879/506", status := .inForce, subs := [] }
end EsLawNational.SV_563879

namespace EsLawNational.SV_570421
def bindex : BucketIndex := {
  law := "SV_570421",
  title := "LEY ESPECIAL INTEGRAL PARA UNA VIDA LIBRE DE VIOLENCIA PARA LAS MUJERES",
  buckets := [(0, ["22", "44"]), (1, ["23", "45"]), (2, ["24", "46"]), (3, ["25", "47"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (19, ["10-A"]), (20, ["10-B"]), (21, ["10-C", "56-A"]), (22, ["10-D"]), (23, ["10-E", "58-A"]), (27, ["50"]), (28, ["51"]), (29, ["30", "52"]), (30, ["31", "53"]), (31, ["10", "32", "54"]), (32, ["11", "33", "55"]), (33, ["12", "34", "56"]), (34, ["13", "35", "57"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (58, ["60"]), (59, ["61"]), (60, ["40"]), (61, ["41"]), (62, ["20", "42"]), (63, ["21", "43"])]
}
def art_1 : Art := { law := "SV_570421", num := "1", id := "SV_570421/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_570421", num := "2", id := "SV_570421/2", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_3 : Art := { law := "SV_570421", num := "3", id := "SV_570421/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_570421", num := "4", id := "SV_570421/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_5 : Art := { law := "SV_570421", num := "5", id := "SV_570421/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_570421", num := "6", id := "SV_570421/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_570421", num := "7", id := "SV_570421/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_8 : Art := { law := "SV_570421", num := "8", id := "SV_570421/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_9 : Art := { law := "SV_570421", num := "9", id := "SV_570421/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_10 : Art := { law := "SV_570421", num := "10", id := "SV_570421/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_10_A : Art := { law := "SV_570421", num := "10-A", id := "SV_570421/10-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_10_B : Art := { law := "SV_570421", num := "10-B", id := "SV_570421/10-B", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_10_C : Art := { law := "SV_570421", num := "10-C", id := "SV_570421/10-C", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_10_D : Art := { law := "SV_570421", num := "10-D", id := "SV_570421/10-D", status := .inForce, subs := [] }
def art_10_E : Art := { law := "SV_570421", num := "10-E", id := "SV_570421/10-E", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_570421", num := "11", id := "SV_570421/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_570421", num := "12", id := "SV_570421/12", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_13 : Art := { law := "SV_570421", num := "13", id := "SV_570421/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_14 : Art := { law := "SV_570421", num := "14", id := "SV_570421/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_15 : Art := { law := "SV_570421", num := "15", id := "SV_570421/15", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_16 : Art := { law := "SV_570421", num := "16", id := "SV_570421/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_570421", num := "17", id := "SV_570421/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_18 : Art := { law := "SV_570421", num := "18", id := "SV_570421/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_570421", num := "19", id := "SV_570421/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_570421", num := "20", id := "SV_570421/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_570421", num := "21", id := "SV_570421/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_570421", num := "22", id := "SV_570421/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_23 : Art := { law := "SV_570421", num := "23", id := "SV_570421/23", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_24 : Art := { law := "SV_570421", num := "24", id := "SV_570421/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_25 : Art := { law := "SV_570421", num := "25", id := "SV_570421/25", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce)] }
def art_26 : Art := { law := "SV_570421", num := "26", id := "SV_570421/26", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_27 : Art := { law := "SV_570421", num := "27", id := "SV_570421/27", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce), ("num:15", .inForce)] }
def art_28 : Art := { law := "SV_570421", num := "28", id := "SV_570421/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_570421", num := "29", id := "SV_570421/29", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_30 : Art := { law := "SV_570421", num := "30", id := "SV_570421/30", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_31 : Art := { law := "SV_570421", num := "31", id := "SV_570421/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_570421", num := "32", id := "SV_570421/32", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_33 : Art := { law := "SV_570421", num := "33", id := "SV_570421/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_34 : Art := { law := "SV_570421", num := "34", id := "SV_570421/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_570421", num := "35", id := "SV_570421/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_570421", num := "36", id := "SV_570421/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_570421", num := "37", id := "SV_570421/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_570421", num := "38", id := "SV_570421/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_570421", num := "39", id := "SV_570421/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_570421", num := "40", id := "SV_570421/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_570421", num := "41", id := "SV_570421/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_570421", num := "42", id := "SV_570421/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_570421", num := "43", id := "SV_570421/43", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_44 : Art := { law := "SV_570421", num := "44", id := "SV_570421/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_570421", num := "45", id := "SV_570421/45", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_46 : Art := { law := "SV_570421", num := "46", id := "SV_570421/46", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_47 : Art := { law := "SV_570421", num := "47", id := "SV_570421/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_570421", num := "48", id := "SV_570421/48", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_49 : Art := { law := "SV_570421", num := "49", id := "SV_570421/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_570421", num := "50", id := "SV_570421/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_570421", num := "51", id := "SV_570421/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_570421", num := "52", id := "SV_570421/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_570421", num := "53", id := "SV_570421/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_570421", num := "54", id := "SV_570421/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_570421", num := "55", id := "SV_570421/55", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_56 : Art := { law := "SV_570421", num := "56", id := "SV_570421/56", status := .inForce, subs := [] }
def art_56_A : Art := { law := "SV_570421", num := "56-A", id := "SV_570421/56-A", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_570421", num := "57", id := "SV_570421/57", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_58 : Art := { law := "SV_570421", num := "58", id := "SV_570421/58", status := .inForce, subs := [] }
def art_58_A : Art := { law := "SV_570421", num := "58-A", id := "SV_570421/58-A", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_570421", num := "59", id := "SV_570421/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_570421", num := "60", id := "SV_570421/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_570421", num := "61", id := "SV_570421/61", status := .inForce, subs := [] }
end EsLawNational.SV_570421

namespace EsLawNational.SV_670053
def bindex : BucketIndex := {
  law := "SV_670053",
  title := "LEY ESPECIAL DE EXTINCION DE DOMINIO Y DE LA ADMINISTRACION DE LOS BIENES DE ORIGEN O DESTINACION IL",
  buckets := [(0, ["22", "44", "66", "88"]), (1, ["23", "45", "67", "89"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (21, ["12-A"]), (23, ["90"]), (24, ["91"]), (25, ["70", "92"]), (26, ["71", "93"]), (27, ["50", "72", "94"]), (28, ["51", "73", "95"]), (29, ["30", "52", "74", "96"]), (30, ["31", "53", "75", "97"]), (31, ["10", "32", "54", "76", "98"]), (32, ["11", "33", "55", "77", "99"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1", "100"]), (50, ["2", "101"]), (51, ["3", "102"]), (52, ["4", "103"]), (53, ["5", "104"]), (54, ["6", "105"]), (55, ["7", "106"]), (56, ["8", "80"]), (57, ["9", "81"]), (58, ["60", "82"]), (59, ["61", "83"]), (60, ["40", "62", "84"]), (61, ["41", "63", "85"]), (62, ["20", "42", "64", "86"]), (63, ["21", "43", "65", "87"])]
}
def art_1 : Art := { law := "SV_670053", num := "1", id := "SV_670053/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_670053", num := "2", id := "SV_670053/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_670053", num := "3", id := "SV_670053/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_670053", num := "4", id := "SV_670053/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .derogated), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_5 : Art := { law := "SV_670053", num := "5", id := "SV_670053/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_670053", num := "6", id := "SV_670053/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .derogated), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_7 : Art := { law := "SV_670053", num := "7", id := "SV_670053/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_670053", num := "8", id := "SV_670053/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_670053", num := "9", id := "SV_670053/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_670053", num := "10", id := "SV_670053/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_670053", num := "11", id := "SV_670053/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_670053", num := "12", id := "SV_670053/12", status := .inForce, subs := [] }
def art_12_A : Art := { law := "SV_670053", num := "12-A", id := "SV_670053/12-A", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_670053", num := "13", id := "SV_670053/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_670053", num := "14", id := "SV_670053/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_15 : Art := { law := "SV_670053", num := "15", id := "SV_670053/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_670053", num := "16", id := "SV_670053/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_670053", num := "17", id := "SV_670053/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_670053", num := "18", id := "SV_670053/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_670053", num := "19", id := "SV_670053/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_670053", num := "20", id := "SV_670053/20", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_21 : Art := { law := "SV_670053", num := "21", id := "SV_670053/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_670053", num := "22", id := "SV_670053/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_670053", num := "23", id := "SV_670053/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_670053", num := "24", id := "SV_670053/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_670053", num := "25", id := "SV_670053/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_670053", num := "26", id := "SV_670053/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_670053", num := "27", id := "SV_670053/27", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_28 : Art := { law := "SV_670053", num := "28", id := "SV_670053/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_670053", num := "29", id := "SV_670053/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_30 : Art := { law := "SV_670053", num := "30", id := "SV_670053/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_670053", num := "31", id := "SV_670053/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_670053", num := "32", id := "SV_670053/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_670053", num := "33", id := "SV_670053/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_34 : Art := { law := "SV_670053", num := "34", id := "SV_670053/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_670053", num := "35", id := "SV_670053/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_670053", num := "36", id := "SV_670053/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_670053", num := "37", id := "SV_670053/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_670053", num := "38", id := "SV_670053/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_670053", num := "39", id := "SV_670053/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_40 : Art := { law := "SV_670053", num := "40", id := "SV_670053/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_670053", num := "41", id := "SV_670053/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_670053", num := "42", id := "SV_670053/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_670053", num := "43", id := "SV_670053/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_670053", num := "44", id := "SV_670053/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_670053", num := "45", id := "SV_670053/45", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_46 : Art := { law := "SV_670053", num := "46", id := "SV_670053/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_670053", num := "47", id := "SV_670053/47", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_48 : Art := { law := "SV_670053", num := "48", id := "SV_670053/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_670053", num := "49", id := "SV_670053/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_670053", num := "50", id := "SV_670053/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_670053", num := "51", id := "SV_670053/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_670053", num := "52", id := "SV_670053/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_670053", num := "53", id := "SV_670053/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_670053", num := "54", id := "SV_670053/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_670053", num := "55", id := "SV_670053/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "SV_670053", num := "56", id := "SV_670053/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_670053", num := "57", id := "SV_670053/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_670053", num := "58", id := "SV_670053/58", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_59 : Art := { law := "SV_670053", num := "59", id := "SV_670053/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_670053", num := "60", id := "SV_670053/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_670053", num := "61", id := "SV_670053/61", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_62 : Art := { law := "SV_670053", num := "62", id := "SV_670053/62", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_63 : Art := { law := "SV_670053", num := "63", id := "SV_670053/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_670053", num := "64", id := "SV_670053/64", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_65 : Art := { law := "SV_670053", num := "65", id := "SV_670053/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_670053", num := "66", id := "SV_670053/66", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_67 : Art := { law := "SV_670053", num := "67", id := "SV_670053/67", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_68 : Art := { law := "SV_670053", num := "68", id := "SV_670053/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_670053", num := "69", id := "SV_670053/69", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_70 : Art := { law := "SV_670053", num := "70", id := "SV_670053/70", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_71 : Art := { law := "SV_670053", num := "71", id := "SV_670053/71", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_72 : Art := { law := "SV_670053", num := "72", id := "SV_670053/72", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_73 : Art := { law := "SV_670053", num := "73", id := "SV_670053/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "SV_670053", num := "74", id := "SV_670053/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "SV_670053", num := "75", id := "SV_670053/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_670053", num := "76", id := "SV_670053/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_670053", num := "77", id := "SV_670053/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_670053", num := "78", id := "SV_670053/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "SV_670053", num := "79", id := "SV_670053/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "SV_670053", num := "80", id := "SV_670053/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "SV_670053", num := "81", id := "SV_670053/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_670053", num := "82", id := "SV_670053/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "SV_670053", num := "83", id := "SV_670053/83", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_84 : Art := { law := "SV_670053", num := "84", id := "SV_670053/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "SV_670053", num := "85", id := "SV_670053/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "SV_670053", num := "86", id := "SV_670053/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "SV_670053", num := "87", id := "SV_670053/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "SV_670053", num := "88", id := "SV_670053/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "SV_670053", num := "89", id := "SV_670053/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "SV_670053", num := "90", id := "SV_670053/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "SV_670053", num := "91", id := "SV_670053/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "SV_670053", num := "92", id := "SV_670053/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "SV_670053", num := "93", id := "SV_670053/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "SV_670053", num := "94", id := "SV_670053/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "SV_670053", num := "95", id := "SV_670053/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "SV_670053", num := "96", id := "SV_670053/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "SV_670053", num := "97", id := "SV_670053/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "SV_670053", num := "98", id := "SV_670053/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "SV_670053", num := "99", id := "SV_670053/99", status := .inForce, subs := [] }
def art_100 : Art := { law := "SV_670053", num := "100", id := "SV_670053/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "SV_670053", num := "101", id := "SV_670053/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "SV_670053", num := "102", id := "SV_670053/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "SV_670053", num := "103", id := "SV_670053/103", status := .inForce, subs := [] }
def art_104 : Art := { law := "SV_670053", num := "104", id := "SV_670053/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "SV_670053", num := "105", id := "SV_670053/105", status := .inForce, subs := [] }
def art_106 : Art := { law := "SV_670053", num := "106", id := "SV_670053/106", status := .inForce, subs := [] }
end EsLawNational.SV_670053

namespace EsLawNational.SV_700276
def bindex : BucketIndex := {
  law := "SV_700276",
  title := "LEY ESPECIAL CONTRA LA TRATA DE PERSONAS",
  buckets := [(0, ["22", "44", "66"]), (1, ["23", "45", "67"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (27, ["50"]), (28, ["51"]), (29, ["30", "52"]), (30, ["31", "53"]), (31, ["10", "32", "54"]), (32, ["11", "33", "55"]), (33, ["12", "34", "56"]), (34, ["13", "35", "57"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (58, ["60"]), (59, ["61"]), (60, ["40", "62"]), (61, ["41", "63"]), (62, ["20", "42", "64"]), (63, ["21", "43", "65"])]
}
def art_1 : Art := { law := "SV_700276", num := "1", id := "SV_700276/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_700276", num := "2", id := "SV_700276/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_700276", num := "3", id := "SV_700276/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_4 : Art := { law := "SV_700276", num := "4", id := "SV_700276/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_5 : Art := { law := "SV_700276", num := "5", id := "SV_700276/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_6 : Art := { law := "SV_700276", num := "6", id := "SV_700276/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_700276", num := "7", id := "SV_700276/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_700276", num := "8", id := "SV_700276/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_9 : Art := { law := "SV_700276", num := "9", id := "SV_700276/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_10 : Art := { law := "SV_700276", num := "10", id := "SV_700276/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_11 : Art := { law := "SV_700276", num := "11", id := "SV_700276/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_700276", num := "12", id := "SV_700276/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_700276", num := "13", id := "SV_700276/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_700276", num := "14", id := "SV_700276/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce)] }
def art_15 : Art := { law := "SV_700276", num := "15", id := "SV_700276/15", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_16 : Art := { law := "SV_700276", num := "16", id := "SV_700276/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_17 : Art := { law := "SV_700276", num := "17", id := "SV_700276/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_700276", num := "18", id := "SV_700276/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_700276", num := "19", id := "SV_700276/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_700276", num := "20", id := "SV_700276/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_700276", num := "21", id := "SV_700276/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_700276", num := "22", id := "SV_700276/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_700276", num := "23", id := "SV_700276/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_700276", num := "24", id := "SV_700276/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_700276", num := "25", id := "SV_700276/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_26 : Art := { law := "SV_700276", num := "26", id := "SV_700276/26", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_27 : Art := { law := "SV_700276", num := "27", id := "SV_700276/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_700276", num := "28", id := "SV_700276/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_700276", num := "29", id := "SV_700276/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_30 : Art := { law := "SV_700276", num := "30", id := "SV_700276/30", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_31 : Art := { law := "SV_700276", num := "31", id := "SV_700276/31", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_32 : Art := { law := "SV_700276", num := "32", id := "SV_700276/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_700276", num := "33", id := "SV_700276/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_700276", num := "34", id := "SV_700276/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_700276", num := "35", id := "SV_700276/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_700276", num := "36", id := "SV_700276/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_700276", num := "37", id := "SV_700276/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_700276", num := "38", id := "SV_700276/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_700276", num := "39", id := "SV_700276/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_700276", num := "40", id := "SV_700276/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_700276", num := "41", id := "SV_700276/41", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_42 : Art := { law := "SV_700276", num := "42", id := "SV_700276/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_700276", num := "43", id := "SV_700276/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_700276", num := "44", id := "SV_700276/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_700276", num := "45", id := "SV_700276/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "SV_700276", num := "46", id := "SV_700276/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_700276", num := "47", id := "SV_700276/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_700276", num := "48", id := "SV_700276/48", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_49 : Art := { law := "SV_700276", num := "49", id := "SV_700276/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_700276", num := "50", id := "SV_700276/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_700276", num := "51", id := "SV_700276/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_700276", num := "52", id := "SV_700276/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_700276", num := "53", id := "SV_700276/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_700276", num := "54", id := "SV_700276/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_700276", num := "55", id := "SV_700276/55", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_56 : Art := { law := "SV_700276", num := "56", id := "SV_700276/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_700276", num := "57", id := "SV_700276/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_700276", num := "58", id := "SV_700276/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_700276", num := "59", id := "SV_700276/59", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_60 : Art := { law := "SV_700276", num := "60", id := "SV_700276/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_700276", num := "61", id := "SV_700276/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "SV_700276", num := "62", id := "SV_700276/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "SV_700276", num := "63", id := "SV_700276/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_700276", num := "64", id := "SV_700276/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_700276", num := "65", id := "SV_700276/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_700276", num := "66", id := "SV_700276/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "SV_700276", num := "67", id := "SV_700276/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_700276", num := "68", id := "SV_700276/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_700276", num := "69", id := "SV_700276/69", status := .inForce, subs := [] }
end EsLawNational.SV_700276

namespace EsLawNational.SV_705574
def bindex : BucketIndex := {
  law := "SV_705574",
  title := "LEY REGULADORA DEL USO DE MEDIOS DE VIGILANCIA ELECTRONICA EN MATERIA PENAL",
  buckets := [(31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"])]
}
def art_1 : Art := { law := "SV_705574", num := "1", id := "SV_705574/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_705574", num := "2", id := "SV_705574/2", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_3 : Art := { law := "SV_705574", num := "3", id := "SV_705574/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_4 : Art := { law := "SV_705574", num := "4", id := "SV_705574/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_5 : Art := { law := "SV_705574", num := "5", id := "SV_705574/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_6 : Art := { law := "SV_705574", num := "6", id := "SV_705574/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_705574", num := "7", id := "SV_705574/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_8 : Art := { law := "SV_705574", num := "8", id := "SV_705574/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_9 : Art := { law := "SV_705574", num := "9", id := "SV_705574/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_10 : Art := { law := "SV_705574", num := "10", id := "SV_705574/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_705574", num := "11", id := "SV_705574/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_705574", num := "12", id := "SV_705574/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_705574", num := "13", id := "SV_705574/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_14 : Art := { law := "SV_705574", num := "14", id := "SV_705574/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_705574", num := "15", id := "SV_705574/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_705574", num := "16", id := "SV_705574/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_705574", num := "17", id := "SV_705574/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_705574", num := "18", id := "SV_705574/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_705574", num := "19", id := "SV_705574/19", status := .inForce, subs := [] }
end EsLawNational.SV_705574

namespace EsLawNational.SV_712227
def bindex : BucketIndex := {
  law := "SV_712227",
  title := "LEY ESPECIAL CONTRA EL DELITO DE EXTORSION",
  buckets := [(31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"])]
}
def art_1 : Art := { law := "SV_712227", num := "1", id := "SV_712227/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_712227", num := "2", id := "SV_712227/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_712227", num := "3", id := "SV_712227/3", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce)] }
def art_4 : Art := { law := "SV_712227", num := "4", id := "SV_712227/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_712227", num := "5", id := "SV_712227/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_712227", num := "6", id := "SV_712227/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_712227", num := "7", id := "SV_712227/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_712227", num := "8", id := "SV_712227/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_712227", num := "9", id := "SV_712227/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_712227", num := "10", id := "SV_712227/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_712227", num := "11", id := "SV_712227/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_712227", num := "12", id := "SV_712227/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_712227", num := "13", id := "SV_712227/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_712227", num := "14", id := "SV_712227/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_712227", num := "15", id := "SV_712227/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_712227", num := "16", id := "SV_712227/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_712227", num := "17", id := "SV_712227/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_712227", num := "18", id := "SV_712227/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_712227", num := "19", id := "SV_712227/19", status := .inForce, subs := [] }
end EsLawNational.SV_712227

namespace EsLawNational.SV_748404
def bindex : BucketIndex := {
  law := "SV_748404",
  title := "LEY ESPECIAL CONTRA LOS DELITOS INFORMATICOS Y CONEXOS",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (4, ["26"]), (5, ["27"]), (6, ["28"]), (7, ["29"]), (20, ["11-A"]), (22, ["35-A"]), (23, ["35-B"]), (24, ["35-C"]), (29, ["30"]), (30, ["31"]), (31, ["10", "32"]), (32, ["11", "33"]), (33, ["12", "34"]), (34, ["13", "35"]), (35, ["14", "36"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8", "26-A"]), (57, ["9"]), (58, ["28-A"]), (59, ["28-B"]), (60, ["28-C"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_748404", num := "1", id := "SV_748404/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_748404", num := "2", id := "SV_748404/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_748404", num := "3", id := "SV_748404/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce), ("lit:w", .inForce), ("lit:x", .inForce), ("lit:y", .inForce), ("lit:z", .inForce)] }
def art_4 : Art := { law := "SV_748404", num := "4", id := "SV_748404/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_748404", num := "5", id := "SV_748404/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_748404", num := "6", id := "SV_748404/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_748404", num := "7", id := "SV_748404/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_748404", num := "8", id := "SV_748404/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_748404", num := "9", id := "SV_748404/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_748404", num := "10", id := "SV_748404/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_11 : Art := { law := "SV_748404", num := "11", id := "SV_748404/11", status := .inForce, subs := [] }
def art_11_A : Art := { law := "SV_748404", num := "11-A", id := "SV_748404/11-A", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_748404", num := "12", id := "SV_748404/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_748404", num := "13", id := "SV_748404/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_748404", num := "14", id := "SV_748404/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_748404", num := "15", id := "SV_748404/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_748404", num := "16", id := "SV_748404/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_748404", num := "17", id := "SV_748404/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_748404", num := "18", id := "SV_748404/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_748404", num := "19", id := "SV_748404/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_748404", num := "20", id := "SV_748404/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_748404", num := "21", id := "SV_748404/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_748404", num := "22", id := "SV_748404/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_748404", num := "23", id := "SV_748404/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_748404", num := "24", id := "SV_748404/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_748404", num := "25", id := "SV_748404/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_748404", num := "26", id := "SV_748404/26", status := .inForce, subs := [] }
def art_26_A : Art := { law := "SV_748404", num := "26-A", id := "SV_748404/26-A", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_748404", num := "27", id := "SV_748404/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_748404", num := "28", id := "SV_748404/28", status := .inForce, subs := [] }
def art_28_A : Art := { law := "SV_748404", num := "28-A", id := "SV_748404/28-A", status := .inForce, subs := [] }
def art_28_B : Art := { law := "SV_748404", num := "28-B", id := "SV_748404/28-B", status := .inForce, subs := [] }
def art_28_C : Art := { law := "SV_748404", num := "28-C", id := "SV_748404/28-C", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_748404", num := "29", id := "SV_748404/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_748404", num := "30", id := "SV_748404/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_748404", num := "31", id := "SV_748404/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_748404", num := "32", id := "SV_748404/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_748404", num := "33", id := "SV_748404/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_34 : Art := { law := "SV_748404", num := "34", id := "SV_748404/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_748404", num := "35", id := "SV_748404/35", status := .inForce, subs := [] }
def art_35_A : Art := { law := "SV_748404", num := "35-A", id := "SV_748404/35-A", status := .inForce, subs := [] }
def art_35_B : Art := { law := "SV_748404", num := "35-B", id := "SV_748404/35-B", status := .inForce, subs := [] }
def art_35_C : Art := { law := "SV_748404", num := "35-C", id := "SV_748404/35-C", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_748404", num := "36", id := "SV_748404/36", status := .inForce, subs := [] }
end EsLawNational.SV_748404

namespace EsLawNational.SV_814209
def bindex : BucketIndex := {
  law := "SV_814209",
  title := "DISPOSICIONES ESPECIALES PARA LA PROTECCION INTEGRAL DE LOS MIEMBROS DE LA POLICIA NACIONAL CIVIL, F",
  buckets := [(31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"])]
}
def art_1 : Art := { law := "SV_814209", num := "1", id := "SV_814209/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_814209", num := "2", id := "SV_814209/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_814209", num := "3", id := "SV_814209/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_814209", num := "4", id := "SV_814209/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_814209", num := "5", id := "SV_814209/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_814209", num := "6", id := "SV_814209/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_814209", num := "7", id := "SV_814209/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_8 : Art := { law := "SV_814209", num := "8", id := "SV_814209/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_814209", num := "9", id := "SV_814209/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_814209", num := "10", id := "SV_814209/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_814209", num := "11", id := "SV_814209/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_814209", num := "12", id := "SV_814209/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_814209", num := "13", id := "SV_814209/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_14 : Art := { law := "SV_814209", num := "14", id := "SV_814209/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_814209", num := "15", id := "SV_814209/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_814209", num := "16", id := "SV_814209/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_814209", num := "17", id := "SV_814209/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_814209", num := "18", id := "SV_814209/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_814209", num := "19", id := "SV_814209/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_814209", num := "20", id := "SV_814209/20", status := .inForce, subs := [] }
end EsLawNational.SV_814209

namespace EsLawNational.SV_944236
def bindex : BucketIndex := {
  law := "SV_944236",
  title := "LEY DEL BANCO NACIONAL DE DATOS DE ADN",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (4, ["26"]), (5, ["27"]), (6, ["28"]), (7, ["29"]), (29, ["30"]), (31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_944236", num := "1", id := "SV_944236/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_944236", num := "2", id := "SV_944236/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_944236", num := "3", id := "SV_944236/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_4 : Art := { law := "SV_944236", num := "4", id := "SV_944236/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_944236", num := "5", id := "SV_944236/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_6 : Art := { law := "SV_944236", num := "6", id := "SV_944236/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_944236", num := "7", id := "SV_944236/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_944236", num := "8", id := "SV_944236/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_9 : Art := { law := "SV_944236", num := "9", id := "SV_944236/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_944236", num := "10", id := "SV_944236/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_944236", num := "11", id := "SV_944236/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_944236", num := "12", id := "SV_944236/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_944236", num := "13", id := "SV_944236/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_944236", num := "14", id := "SV_944236/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_15 : Art := { law := "SV_944236", num := "15", id := "SV_944236/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_944236", num := "16", id := "SV_944236/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_944236", num := "17", id := "SV_944236/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_944236", num := "18", id := "SV_944236/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_944236", num := "19", id := "SV_944236/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_944236", num := "20", id := "SV_944236/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_944236", num := "21", id := "SV_944236/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_944236", num := "22", id := "SV_944236/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_944236", num := "23", id := "SV_944236/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_944236", num := "24", id := "SV_944236/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_944236", num := "25", id := "SV_944236/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_944236", num := "26", id := "SV_944236/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_944236", num := "27", id := "SV_944236/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_944236", num := "28", id := "SV_944236/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_944236", num := "29", id := "SV_944236/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_944236", num := "30", id := "SV_944236/30", status := .inForce, subs := [] }
end EsLawNational.SV_944236

namespace EsLawNational.SV_977399
def bindex : BucketIndex := {
  law := "SV_977399",
  title := "LEY DE RECOMPENSA Y ELIMINACION DE LA IMPUNIDAD DE ACTOS DE TERRORISMO",
  buckets := [(49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"])]
}
def art_1 : Art := { law := "SV_977399", num := "1", id := "SV_977399/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_977399", num := "2", id := "SV_977399/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_977399", num := "3", id := "SV_977399/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_977399", num := "4", id := "SV_977399/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_977399", num := "5", id := "SV_977399/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_977399", num := "6", id := "SV_977399/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_977399", num := "7", id := "SV_977399/7", status := .inForce, subs := [] }
end EsLawNational.SV_977399

namespace EsLawNational.SV_977921
def bindex : BucketIndex := {
  law := "SV_977921",
  title := "LEY ESPECIAL PARA LA DISPOSICION Y UTILIZACION DE LOS BIENES, DINEROS, VALORES Y ACTIVOS INCAUTADOS ",
  buckets := [(49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"])]
}
def art_1 : Art := { law := "SV_977921", num := "1", id := "SV_977921/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_977921", num := "2", id := "SV_977921/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_977921", num := "3", id := "SV_977921/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_977921", num := "4", id := "SV_977921/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_977921", num := "5", id := "SV_977921/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_977921", num := "6", id := "SV_977921/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_977921", num := "7", id := "SV_977921/7", status := .inForce, subs := [] }
end EsLawNational.SV_977921
