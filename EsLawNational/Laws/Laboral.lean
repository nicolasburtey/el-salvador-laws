import EsLaw.Kernel.Basic

/-! # El Salvador National Statutes — Shard `Laboral` (13 statutes) -/

open EsLaw

namespace EsLawNational.SV_1081200
def bindex : BucketIndex := {
  law := "SV_1081200",
  title := "DECRETO POR MEDIO DEL CUAL SE ESTABLECEN DISPOSICIONES ESPECIALES Y TRANSITORIAS PARA LOS EXTRANJERO",
  buckets := [(49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"])]
}
def art_1 : Art := { law := "SV_1081200", num := "1", id := "SV_1081200/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_1081200", num := "2", id := "SV_1081200/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_1081200", num := "3", id := "SV_1081200/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_1081200", num := "4", id := "SV_1081200/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_1081200", num := "5", id := "SV_1081200/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_1081200", num := "6", id := "SV_1081200/6", status := .transitorio, subs := [] }
def art_7 : Art := { law := "SV_1081200", num := "7", id := "SV_1081200/7", status := .inForce, subs := [] }
end EsLawNational.SV_1081200

namespace EsLawNational.SV_1116478
def bindex : BucketIndex := {
  law := "SV_1116478",
  title := "LEY ESPECIAL QUINCENA VEINTICINCO",
  buckets := [(49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"])]
}
def art_1 : Art := { law := "SV_1116478", num := "1", id := "SV_1116478/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_1116478", num := "2", id := "SV_1116478/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_1116478", num := "3", id := "SV_1116478/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_1116478", num := "4", id := "SV_1116478/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_1116478", num := "5", id := "SV_1116478/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_1116478", num := "6", id := "SV_1116478/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_1116478", num := "7", id := "SV_1116478/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_1116478", num := "8", id := "SV_1116478/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_1116478", num := "9", id := "SV_1116478/9", status := .inForce, subs := [] }
end EsLawNational.SV_1116478

namespace EsLawNational.SV_558816
def bindex : BucketIndex := {
  law := "SV_558816",
  title := "CODIGO DE TRABAJO",
  buckets := [(0, ["22", "44", "66", "88"]), (1, ["23", "45", "67", "89"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29", "113-A"]), (8, ["190"]), (9, ["191", "290"]), (10, ["170", "192", "291", "390"]), (11, ["171", "193", "270", "292", "391", "490"]), (12, ["150", "172", "194", "271", "293", "370", "392", "491", "590"]), (13, ["151", "173", "195", "250", "272", "294", "371", "393", "470", "492", "591"]), (14, ["130", "152", "174", "196", "251", "273", "295", "350", "372", "394", "471", "493", "570", "592"]), (15, ["131", "153", "175", "197", "230", "252", "274", "296", "351", "373", "395", "450", "472", "494", "571", "593"]), (16, ["110", "132", "154", "176", "198", "231", "253", "275", "297", "330", "352", "374", "396", "451", "473", "495", "550", "572", "594"]), (17, ["111", "133", "155", "177", "199", "210", "232", "254", "276", "298", "331", "353", "375", "397", "430", "452", "474", "496", "551", "573", "595"]), (18, ["112", "134", "156", "178", "211", "233", "255", "277", "299", "310", "332", "354", "376", "398", "431", "453", "475", "497", "530", "552", "574", "596"]), (19, ["113", "135", "157", "179", "212", "234", "256", "278", "311", "333", "355", "377", "399", "410", "432", "454", "476", "498", "531", "553", "575", "597", "630"]), (20, ["114", "136", "158", "213", "235", "257", "279", "312", "334", "356", "378", "411", "433", "455", "477", "499", "510", "532", "554", "576", "598", "631"]), (21, ["115", "137", "159", "214", "236", "258", "313", "335", "357", "379", "412", "434", "456", "478", "511", "533", "555", "577", "599", "610", "632"]), (22, ["116", "138", "215", "237", "259", "314", "336", "358", "413", "435", "457", "479", "512", "534", "556", "578", "611", "633"]), (23, ["90", "117", "139", "216", "238", "315", "337", "359", "414", "436", "458", "513", "535", "557", "579", "612", "634"]), (24, ["91", "118", "217", "239", "316", "338", "415", "437", "459", "514", "536", "558", "613", "635"]), (25, ["70", "92", "119", "218", "317", "339", "416", "438", "515", "537", "559", "614", "636"]), (26, ["71", "93", "219", "318", "417", "439", "516", "538", "615"]), (27, ["50", "72", "94", "319", "418", "517", "539", "616"]), (28, ["51", "73", "95", "419", "518", "617"]), (29, ["30", "52", "74", "96", "519", "618"]), (30, ["31", "53", "75", "97", "619"]), (31, ["10", "32", "54", "76", "98"]), (32, ["11", "33", "55", "77", "99"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["1-A", "16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (41, ["180"]), (42, ["181", "280"]), (43, ["160", "182", "281", "380"]), (44, ["161", "183", "260", "282", "381", "480"]), (45, ["140", "162", "184", "261", "283", "360", "382", "481", "580"]), (46, ["141", "163", "185", "240", "262", "284", "361", "383", "460", "482", "581"]), (47, ["120", "142", "164", "186", "241", "263", "285", "308-A", "340", "362", "384", "461", "483", "560", "582"]), (48, ["121", "143", "165", "187", "220", "242", "264", "286", "308-B", "341", "363", "385", "440", "462", "484", "561", "583"]), (49, ["1", "100", "122", "144", "166", "188", "221", "243", "265", "287", "320", "342", "364", "386", "441", "463", "485", "540", "562", "584"]), (50, ["2", "101", "123", "145", "167", "189", "200", "222", "244", "266", "288", "321", "343", "365", "387", "420", "442", "464", "486", "541", "563", "585"]), (51, ["3", "102", "124", "146", "168", "201", "223", "245", "267", "289", "300", "322", "344", "366", "388", "421", "443", "465", "487", "520", "542", "564", "586"]), (52, ["4", "103", "125", "147", "169", "202", "224", "246", "268", "301", "323", "345", "367", "389", "400", "422", "444", "466", "488", "521", "543", "565", "587", "620"]), (53, ["5", "104", "126", "148", "203", "225", "247", "269", "302", "324", "346", "368", "401", "423", "445", "467", "489", "500", "522", "544", "566", "588", "621"]), (54, ["6", "105", "127", "149", "204", "226", "248", "303", "325", "347", "369", "402", "424", "446", "468", "501", "523", "545", "567", "589", "600", "622"]), (55, ["7", "106", "128", "205", "227", "249", "304", "326", "348", "403", "425", "447", "469", "502", "524", "546", "568", "601", "623"]), (56, ["8", "80", "107", "129", "206", "228", "305", "327", "349", "404", "426", "448", "503", "525", "547", "569", "602", "624"]), (57, ["9", "81", "108", "207", "229", "306", "328", "405", "427", "449", "504", "526", "548", "603", "625"]), (58, ["60", "82", "109", "208", "307", "329", "406", "428", "505", "527", "549", "604", "626"]), (59, ["61", "83", "209", "308", "407", "429", "506", "528", "605", "627"]), (60, ["40", "62", "84", "309", "408", "507", "529", "606", "628"]), (61, ["41", "63", "85", "409", "508", "607", "629"]), (62, ["20", "42", "64", "86", "509", "608"]), (63, ["21", "43", "65", "87", "609"])]
}
def art_1 : Art := { law := "SV_558816", num := "1", id := "SV_558816/1", status := .inForce, subs := [] }
def art_1_A : Art := { law := "SV_558816", num := "1-A", id := "SV_558816/1-A", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_558816", num := "2", id := "SV_558816/2", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_3 : Art := { law := "SV_558816", num := "3", id := "SV_558816/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_558816", num := "4", id := "SV_558816/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_558816", num := "5", id := "SV_558816/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_558816", num := "6", id := "SV_558816/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_558816", num := "7", id := "SV_558816/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_558816", num := "8", id := "SV_558816/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_558816", num := "9", id := "SV_558816/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_558816", num := "10", id := "SV_558816/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_558816", num := "11", id := "SV_558816/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_558816", num := "12", id := "SV_558816/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_558816", num := "13", id := "SV_558816/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_14 : Art := { law := "SV_558816", num := "14", id := "SV_558816/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_558816", num := "15", id := "SV_558816/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_558816", num := "16", id := "SV_558816/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_558816", num := "17", id := "SV_558816/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_558816", num := "18", id := "SV_558816/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_558816", num := "19", id := "SV_558816/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_558816", num := "20", id := "SV_558816/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_558816", num := "21", id := "SV_558816/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_558816", num := "22", id := "SV_558816/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_558816", num := "23", id := "SV_558816/23", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce)] }
def art_24 : Art := { law := "SV_558816", num := "24", id := "SV_558816/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_25 : Art := { law := "SV_558816", num := "25", id := "SV_558816/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_26 : Art := { law := "SV_558816", num := "26", id := "SV_558816/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_558816", num := "27", id := "SV_558816/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_558816", num := "28", id := "SV_558816/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_558816", num := "29", id := "SV_558816/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_30 : Art := { law := "SV_558816", num := "30", id := "SV_558816/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_558816", num := "31", id := "SV_558816/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_558816", num := "32", id := "SV_558816/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_558816", num := "33", id := "SV_558816/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_558816", num := "34", id := "SV_558816/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_558816", num := "35", id := "SV_558816/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_558816", num := "36", id := "SV_558816/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_558816", num := "37", id := "SV_558816/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_558816", num := "38", id := "SV_558816/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_558816", num := "39", id := "SV_558816/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_558816", num := "40", id := "SV_558816/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_558816", num := "41", id := "SV_558816/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_558816", num := "42", id := "SV_558816/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_558816", num := "43", id := "SV_558816/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_558816", num := "44", id := "SV_558816/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_558816", num := "45", id := "SV_558816/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "SV_558816", num := "46", id := "SV_558816/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_558816", num := "47", id := "SV_558816/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_558816", num := "48", id := "SV_558816/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_558816", num := "49", id := "SV_558816/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_558816", num := "50", id := "SV_558816/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_558816", num := "51", id := "SV_558816/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_558816", num := "52", id := "SV_558816/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_558816", num := "53", id := "SV_558816/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_558816", num := "54", id := "SV_558816/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_558816", num := "55", id := "SV_558816/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "SV_558816", num := "56", id := "SV_558816/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_558816", num := "57", id := "SV_558816/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_558816", num := "58", id := "SV_558816/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_558816", num := "59", id := "SV_558816/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_558816", num := "60", id := "SV_558816/60", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_61 : Art := { law := "SV_558816", num := "61", id := "SV_558816/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "SV_558816", num := "62", id := "SV_558816/62", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_63 : Art := { law := "SV_558816", num := "63", id := "SV_558816/63", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_64 : Art := { law := "SV_558816", num := "64", id := "SV_558816/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_558816", num := "65", id := "SV_558816/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_558816", num := "66", id := "SV_558816/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "SV_558816", num := "67", id := "SV_558816/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_558816", num := "68", id := "SV_558816/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_558816", num := "69", id := "SV_558816/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "SV_558816", num := "70", id := "SV_558816/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "SV_558816", num := "71", id := "SV_558816/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "SV_558816", num := "72", id := "SV_558816/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "SV_558816", num := "73", id := "SV_558816/73", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_74 : Art := { law := "SV_558816", num := "74", id := "SV_558816/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "SV_558816", num := "75", id := "SV_558816/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_558816", num := "76", id := "SV_558816/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_558816", num := "77", id := "SV_558816/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_558816", num := "78", id := "SV_558816/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "SV_558816", num := "79", id := "SV_558816/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "SV_558816", num := "80", id := "SV_558816/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "SV_558816", num := "81", id := "SV_558816/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_558816", num := "82", id := "SV_558816/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "SV_558816", num := "83", id := "SV_558816/83", status := .inForce, subs := [] }
def art_84 : Art := { law := "SV_558816", num := "84", id := "SV_558816/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "SV_558816", num := "85", id := "SV_558816/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "SV_558816", num := "86", id := "SV_558816/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "SV_558816", num := "87", id := "SV_558816/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "SV_558816", num := "88", id := "SV_558816/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "SV_558816", num := "89", id := "SV_558816/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "SV_558816", num := "90", id := "SV_558816/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "SV_558816", num := "91", id := "SV_558816/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "SV_558816", num := "92", id := "SV_558816/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "SV_558816", num := "93", id := "SV_558816/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "SV_558816", num := "94", id := "SV_558816/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "SV_558816", num := "95", id := "SV_558816/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "SV_558816", num := "96", id := "SV_558816/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "SV_558816", num := "97", id := "SV_558816/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "SV_558816", num := "98", id := "SV_558816/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "SV_558816", num := "99", id := "SV_558816/99", status := .inForce, subs := [] }
def art_100 : Art := { law := "SV_558816", num := "100", id := "SV_558816/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "SV_558816", num := "101", id := "SV_558816/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "SV_558816", num := "102", id := "SV_558816/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "SV_558816", num := "103", id := "SV_558816/103", status := .inForce, subs := [] }
def art_104 : Art := { law := "SV_558816", num := "104", id := "SV_558816/104", status := .inForce, subs := [] }
def art_105 : Art := { law := "SV_558816", num := "105", id := "SV_558816/105", status := .inForce, subs := [] }
def art_106 : Art := { law := "SV_558816", num := "106", id := "SV_558816/106", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_107 : Art := { law := "SV_558816", num := "107", id := "SV_558816/107", status := .inForce, subs := [] }
def art_108 : Art := { law := "SV_558816", num := "108", id := "SV_558816/108", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_109 : Art := { law := "SV_558816", num := "109", id := "SV_558816/109", status := .inForce, subs := [] }
def art_110 : Art := { law := "SV_558816", num := "110", id := "SV_558816/110", status := .inForce, subs := [] }
def art_111 : Art := { law := "SV_558816", num := "111", id := "SV_558816/111", status := .derogated, subs := [] }
def art_112 : Art := { law := "SV_558816", num := "112", id := "SV_558816/112", status := .derogated, subs := [] }
def art_113 : Art := { law := "SV_558816", num := "113", id := "SV_558816/113", status := .inForce, subs := [] }
def art_113_A : Art := { law := "SV_558816", num := "113-A", id := "SV_558816/113-A", status := .inForce, subs := [] }
def art_114 : Art := { law := "SV_558816", num := "114", id := "SV_558816/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "SV_558816", num := "115", id := "SV_558816/115", status := .inForce, subs := [] }
def art_116 : Art := { law := "SV_558816", num := "116", id := "SV_558816/116", status := .inForce, subs := [] }
def art_117 : Art := { law := "SV_558816", num := "117", id := "SV_558816/117", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_118 : Art := { law := "SV_558816", num := "118", id := "SV_558816/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "SV_558816", num := "119", id := "SV_558816/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "SV_558816", num := "120", id := "SV_558816/120", status := .inForce, subs := [] }
def art_121 : Art := { law := "SV_558816", num := "121", id := "SV_558816/121", status := .inForce, subs := [] }
def art_122 : Art := { law := "SV_558816", num := "122", id := "SV_558816/122", status := .inForce, subs := [] }
def art_123 : Art := { law := "SV_558816", num := "123", id := "SV_558816/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "SV_558816", num := "124", id := "SV_558816/124", status := .inForce, subs := [] }
def art_125 : Art := { law := "SV_558816", num := "125", id := "SV_558816/125", status := .inForce, subs := [] }
def art_126 : Art := { law := "SV_558816", num := "126", id := "SV_558816/126", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_127 : Art := { law := "SV_558816", num := "127", id := "SV_558816/127", status := .inForce, subs := [] }
def art_128 : Art := { law := "SV_558816", num := "128", id := "SV_558816/128", status := .inForce, subs := [] }
def art_129 : Art := { law := "SV_558816", num := "129", id := "SV_558816/129", status := .inForce, subs := [] }
def art_130 : Art := { law := "SV_558816", num := "130", id := "SV_558816/130", status := .inForce, subs := [] }
def art_131 : Art := { law := "SV_558816", num := "131", id := "SV_558816/131", status := .inForce, subs := [] }
def art_132 : Art := { law := "SV_558816", num := "132", id := "SV_558816/132", status := .inForce, subs := [] }
def art_133 : Art := { law := "SV_558816", num := "133", id := "SV_558816/133", status := .inForce, subs := [] }
def art_134 : Art := { law := "SV_558816", num := "134", id := "SV_558816/134", status := .inForce, subs := [] }
def art_135 : Art := { law := "SV_558816", num := "135", id := "SV_558816/135", status := .inForce, subs := [] }
def art_136 : Art := { law := "SV_558816", num := "136", id := "SV_558816/136", status := .inForce, subs := [] }
def art_137 : Art := { law := "SV_558816", num := "137", id := "SV_558816/137", status := .inForce, subs := [] }
def art_138 : Art := { law := "SV_558816", num := "138", id := "SV_558816/138", status := .inForce, subs := [] }
def art_139 : Art := { law := "SV_558816", num := "139", id := "SV_558816/139", status := .inForce, subs := [] }
def art_140 : Art := { law := "SV_558816", num := "140", id := "SV_558816/140", status := .inForce, subs := [] }
def art_141 : Art := { law := "SV_558816", num := "141", id := "SV_558816/141", status := .inForce, subs := [] }
def art_142 : Art := { law := "SV_558816", num := "142", id := "SV_558816/142", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_143 : Art := { law := "SV_558816", num := "143", id := "SV_558816/143", status := .inForce, subs := [] }
def art_144 : Art := { law := "SV_558816", num := "144", id := "SV_558816/144", status := .inForce, subs := [] }
def art_145 : Art := { law := "SV_558816", num := "145", id := "SV_558816/145", status := .inForce, subs := [] }
def art_146 : Art := { law := "SV_558816", num := "146", id := "SV_558816/146", status := .inForce, subs := [] }
def art_147 : Art := { law := "SV_558816", num := "147", id := "SV_558816/147", status := .inForce, subs := [] }
def art_148 : Art := { law := "SV_558816", num := "148", id := "SV_558816/148", status := .inForce, subs := [] }
def art_149 : Art := { law := "SV_558816", num := "149", id := "SV_558816/149", status := .inForce, subs := [] }
def art_150 : Art := { law := "SV_558816", num := "150", id := "SV_558816/150", status := .inForce, subs := [] }
def art_151 : Art := { law := "SV_558816", num := "151", id := "SV_558816/151", status := .inForce, subs := [] }
def art_152 : Art := { law := "SV_558816", num := "152", id := "SV_558816/152", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_153 : Art := { law := "SV_558816", num := "153", id := "SV_558816/153", status := .inForce, subs := [] }
def art_154 : Art := { law := "SV_558816", num := "154", id := "SV_558816/154", status := .inForce, subs := [] }
def art_155 : Art := { law := "SV_558816", num := "155", id := "SV_558816/155", status := .inForce, subs := [] }
def art_156 : Art := { law := "SV_558816", num := "156", id := "SV_558816/156", status := .inForce, subs := [] }
def art_157 : Art := { law := "SV_558816", num := "157", id := "SV_558816/157", status := .inForce, subs := [] }
def art_158 : Art := { law := "SV_558816", num := "158", id := "SV_558816/158", status := .inForce, subs := [] }
def art_159 : Art := { law := "SV_558816", num := "159", id := "SV_558816/159", status := .inForce, subs := [] }
def art_160 : Art := { law := "SV_558816", num := "160", id := "SV_558816/160", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_161 : Art := { law := "SV_558816", num := "161", id := "SV_558816/161", status := .inForce, subs := [] }
def art_162 : Art := { law := "SV_558816", num := "162", id := "SV_558816/162", status := .inForce, subs := [] }
def art_163 : Art := { law := "SV_558816", num := "163", id := "SV_558816/163", status := .inForce, subs := [] }
def art_164 : Art := { law := "SV_558816", num := "164", id := "SV_558816/164", status := .inForce, subs := [] }
def art_165 : Art := { law := "SV_558816", num := "165", id := "SV_558816/165", status := .inForce, subs := [] }
def art_166 : Art := { law := "SV_558816", num := "166", id := "SV_558816/166", status := .inForce, subs := [] }
def art_167 : Art := { law := "SV_558816", num := "167", id := "SV_558816/167", status := .inForce, subs := [] }
def art_168 : Art := { law := "SV_558816", num := "168", id := "SV_558816/168", status := .inForce, subs := [] }
def art_169 : Art := { law := "SV_558816", num := "169", id := "SV_558816/169", status := .inForce, subs := [] }
def art_170 : Art := { law := "SV_558816", num := "170", id := "SV_558816/170", status := .inForce, subs := [] }
def art_171 : Art := { law := "SV_558816", num := "171", id := "SV_558816/171", status := .inForce, subs := [] }
def art_172 : Art := { law := "SV_558816", num := "172", id := "SV_558816/172", status := .inForce, subs := [] }
def art_173 : Art := { law := "SV_558816", num := "173", id := "SV_558816/173", status := .inForce, subs := [] }
def art_174 : Art := { law := "SV_558816", num := "174", id := "SV_558816/174", status := .inForce, subs := [] }
def art_175 : Art := { law := "SV_558816", num := "175", id := "SV_558816/175", status := .inForce, subs := [] }
def art_176 : Art := { law := "SV_558816", num := "176", id := "SV_558816/176", status := .inForce, subs := [] }
def art_177 : Art := { law := "SV_558816", num := "177", id := "SV_558816/177", status := .inForce, subs := [] }
def art_178 : Art := { law := "SV_558816", num := "178", id := "SV_558816/178", status := .inForce, subs := [] }
def art_179 : Art := { law := "SV_558816", num := "179", id := "SV_558816/179", status := .inForce, subs := [] }
def art_180 : Art := { law := "SV_558816", num := "180", id := "SV_558816/180", status := .inForce, subs := [] }
def art_181 : Art := { law := "SV_558816", num := "181", id := "SV_558816/181", status := .inForce, subs := [] }
def art_182 : Art := { law := "SV_558816", num := "182", id := "SV_558816/182", status := .inForce, subs := [] }
def art_183 : Art := { law := "SV_558816", num := "183", id := "SV_558816/183", status := .inForce, subs := [] }
def art_184 : Art := { law := "SV_558816", num := "184", id := "SV_558816/184", status := .inForce, subs := [] }
def art_185 : Art := { law := "SV_558816", num := "185", id := "SV_558816/185", status := .inForce, subs := [] }
def art_186 : Art := { law := "SV_558816", num := "186", id := "SV_558816/186", status := .derogated, subs := [] }
def art_187 : Art := { law := "SV_558816", num := "187", id := "SV_558816/187", status := .inForce, subs := [] }
def art_188 : Art := { law := "SV_558816", num := "188", id := "SV_558816/188", status := .inForce, subs := [] }
def art_189 : Art := { law := "SV_558816", num := "189", id := "SV_558816/189", status := .inForce, subs := [] }
def art_190 : Art := { law := "SV_558816", num := "190", id := "SV_558816/190", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_191 : Art := { law := "SV_558816", num := "191", id := "SV_558816/191", status := .inForce, subs := [] }
def art_192 : Art := { law := "SV_558816", num := "192", id := "SV_558816/192", status := .inForce, subs := [] }
def art_193 : Art := { law := "SV_558816", num := "193", id := "SV_558816/193", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_194 : Art := { law := "SV_558816", num := "194", id := "SV_558816/194", status := .inForce, subs := [] }
def art_195 : Art := { law := "SV_558816", num := "195", id := "SV_558816/195", status := .inForce, subs := [] }
def art_196 : Art := { law := "SV_558816", num := "196", id := "SV_558816/196", status := .inForce, subs := [] }
def art_197 : Art := { law := "SV_558816", num := "197", id := "SV_558816/197", status := .inForce, subs := [] }
def art_198 : Art := { law := "SV_558816", num := "198", id := "SV_558816/198", status := .inForce, subs := [] }
def art_199 : Art := { law := "SV_558816", num := "199", id := "SV_558816/199", status := .inForce, subs := [] }
def art_200 : Art := { law := "SV_558816", num := "200", id := "SV_558816/200", status := .inForce, subs := [] }
def art_201 : Art := { law := "SV_558816", num := "201", id := "SV_558816/201", status := .inForce, subs := [] }
def art_202 : Art := { law := "SV_558816", num := "202", id := "SV_558816/202", status := .inForce, subs := [] }
def art_203 : Art := { law := "SV_558816", num := "203", id := "SV_558816/203", status := .inForce, subs := [] }
def art_204 : Art := { law := "SV_558816", num := "204", id := "SV_558816/204", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_205 : Art := { law := "SV_558816", num := "205", id := "SV_558816/205", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_206 : Art := { law := "SV_558816", num := "206", id := "SV_558816/206", status := .inForce, subs := [] }
def art_207 : Art := { law := "SV_558816", num := "207", id := "SV_558816/207", status := .inForce, subs := [] }
def art_208 : Art := { law := "SV_558816", num := "208", id := "SV_558816/208", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_209 : Art := { law := "SV_558816", num := "209", id := "SV_558816/209", status := .inForce, subs := [] }
def art_210 : Art := { law := "SV_558816", num := "210", id := "SV_558816/210", status := .inForce, subs := [] }
def art_211 : Art := { law := "SV_558816", num := "211", id := "SV_558816/211", status := .inForce, subs := [] }
def art_212 : Art := { law := "SV_558816", num := "212", id := "SV_558816/212", status := .inForce, subs := [] }
def art_213 : Art := { law := "SV_558816", num := "213", id := "SV_558816/213", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_214 : Art := { law := "SV_558816", num := "214", id := "SV_558816/214", status := .inForce, subs := [] }
def art_215 : Art := { law := "SV_558816", num := "215", id := "SV_558816/215", status := .inForce, subs := [] }
def art_216 : Art := { law := "SV_558816", num := "216", id := "SV_558816/216", status := .inForce, subs := [] }
def art_217 : Art := { law := "SV_558816", num := "217", id := "SV_558816/217", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce)] }
def art_218 : Art := { law := "SV_558816", num := "218", id := "SV_558816/218", status := .inForce, subs := [] }
def art_219 : Art := { law := "SV_558816", num := "219", id := "SV_558816/219", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_220 : Art := { law := "SV_558816", num := "220", id := "SV_558816/220", status := .inForce, subs := [] }
def art_221 : Art := { law := "SV_558816", num := "221", id := "SV_558816/221", status := .inForce, subs := [] }
def art_222 : Art := { law := "SV_558816", num := "222", id := "SV_558816/222", status := .inForce, subs := [] }
def art_223 : Art := { law := "SV_558816", num := "223", id := "SV_558816/223", status := .inForce, subs := [] }
def art_224 : Art := { law := "SV_558816", num := "224", id := "SV_558816/224", status := .inForce, subs := [] }
def art_225 : Art := { law := "SV_558816", num := "225", id := "SV_558816/225", status := .inForce, subs := [] }
def art_226 : Art := { law := "SV_558816", num := "226", id := "SV_558816/226", status := .inForce, subs := [] }
def art_227 : Art := { law := "SV_558816", num := "227", id := "SV_558816/227", status := .inForce, subs := [] }
def art_228 : Art := { law := "SV_558816", num := "228", id := "SV_558816/228", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_229 : Art := { law := "SV_558816", num := "229", id := "SV_558816/229", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_230 : Art := { law := "SV_558816", num := "230", id := "SV_558816/230", status := .inForce, subs := [] }
def art_231 : Art := { law := "SV_558816", num := "231", id := "SV_558816/231", status := .inForce, subs := [] }
def art_232 : Art := { law := "SV_558816", num := "232", id := "SV_558816/232", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_233 : Art := { law := "SV_558816", num := "233", id := "SV_558816/233", status := .inForce, subs := [] }
def art_234 : Art := { law := "SV_558816", num := "234", id := "SV_558816/234", status := .inForce, subs := [] }
def art_235 : Art := { law := "SV_558816", num := "235", id := "SV_558816/235", status := .inForce, subs := [] }
def art_236 : Art := { law := "SV_558816", num := "236", id := "SV_558816/236", status := .inForce, subs := [] }
def art_237 : Art := { law := "SV_558816", num := "237", id := "SV_558816/237", status := .inForce, subs := [] }
def art_238 : Art := { law := "SV_558816", num := "238", id := "SV_558816/238", status := .inForce, subs := [] }
def art_239 : Art := { law := "SV_558816", num := "239", id := "SV_558816/239", status := .inForce, subs := [] }
def art_240 : Art := { law := "SV_558816", num := "240", id := "SV_558816/240", status := .inForce, subs := [] }
def art_241 : Art := { law := "SV_558816", num := "241", id := "SV_558816/241", status := .inForce, subs := [] }
def art_242 : Art := { law := "SV_558816", num := "242", id := "SV_558816/242", status := .inForce, subs := [] }
def art_243 : Art := { law := "SV_558816", num := "243", id := "SV_558816/243", status := .inForce, subs := [] }
def art_244 : Art := { law := "SV_558816", num := "244", id := "SV_558816/244", status := .inForce, subs := [] }
def art_245 : Art := { law := "SV_558816", num := "245", id := "SV_558816/245", status := .inForce, subs := [] }
def art_246 : Art := { law := "SV_558816", num := "246", id := "SV_558816/246", status := .inForce, subs := [] }
def art_247 : Art := { law := "SV_558816", num := "247", id := "SV_558816/247", status := .inForce, subs := [] }
def art_248 : Art := { law := "SV_558816", num := "248", id := "SV_558816/248", status := .inForce, subs := [] }
def art_249 : Art := { law := "SV_558816", num := "249", id := "SV_558816/249", status := .inForce, subs := [] }
def art_250 : Art := { law := "SV_558816", num := "250", id := "SV_558816/250", status := .inForce, subs := [] }
def art_251 : Art := { law := "SV_558816", num := "251", id := "SV_558816/251", status := .inForce, subs := [] }
def art_252 : Art := { law := "SV_558816", num := "252", id := "SV_558816/252", status := .inForce, subs := [] }
def art_253 : Art := { law := "SV_558816", num := "253", id := "SV_558816/253", status := .inForce, subs := [] }
def art_254 : Art := { law := "SV_558816", num := "254", id := "SV_558816/254", status := .inForce, subs := [] }
def art_255 : Art := { law := "SV_558816", num := "255", id := "SV_558816/255", status := .inForce, subs := [] }
def art_256 : Art := { law := "SV_558816", num := "256", id := "SV_558816/256", status := .inForce, subs := [] }
def art_257 : Art := { law := "SV_558816", num := "257", id := "SV_558816/257", status := .inForce, subs := [] }
def art_258 : Art := { law := "SV_558816", num := "258", id := "SV_558816/258", status := .inForce, subs := [] }
def art_259 : Art := { law := "SV_558816", num := "259", id := "SV_558816/259", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_260 : Art := { law := "SV_558816", num := "260", id := "SV_558816/260", status := .inForce, subs := [] }
def art_261 : Art := { law := "SV_558816", num := "261", id := "SV_558816/261", status := .inForce, subs := [] }
def art_262 : Art := { law := "SV_558816", num := "262", id := "SV_558816/262", status := .inForce, subs := [] }
def art_263 : Art := { law := "SV_558816", num := "263", id := "SV_558816/263", status := .inForce, subs := [] }
def art_264 : Art := { law := "SV_558816", num := "264", id := "SV_558816/264", status := .derogated, subs := [] }
def art_265 : Art := { law := "SV_558816", num := "265", id := "SV_558816/265", status := .derogated, subs := [] }
def art_266 : Art := { law := "SV_558816", num := "266", id := "SV_558816/266", status := .derogated, subs := [] }
def art_267 : Art := { law := "SV_558816", num := "267", id := "SV_558816/267", status := .derogated, subs := [] }
def art_268 : Art := { law := "SV_558816", num := "268", id := "SV_558816/268", status := .inForce, subs := [] }
def art_269 : Art := { law := "SV_558816", num := "269", id := "SV_558816/269", status := .inForce, subs := [] }
def art_270 : Art := { law := "SV_558816", num := "270", id := "SV_558816/270", status := .inForce, subs := [] }
def art_271 : Art := { law := "SV_558816", num := "271", id := "SV_558816/271", status := .inForce, subs := [] }
def art_272 : Art := { law := "SV_558816", num := "272", id := "SV_558816/272", status := .inForce, subs := [] }
def art_273 : Art := { law := "SV_558816", num := "273", id := "SV_558816/273", status := .inForce, subs := [] }
def art_274 : Art := { law := "SV_558816", num := "274", id := "SV_558816/274", status := .inForce, subs := [] }
def art_275 : Art := { law := "SV_558816", num := "275", id := "SV_558816/275", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_276 : Art := { law := "SV_558816", num := "276", id := "SV_558816/276", status := .inForce, subs := [] }
def art_277 : Art := { law := "SV_558816", num := "277", id := "SV_558816/277", status := .inForce, subs := [] }
def art_278 : Art := { law := "SV_558816", num := "278", id := "SV_558816/278", status := .inForce, subs := [] }
def art_279 : Art := { law := "SV_558816", num := "279", id := "SV_558816/279", status := .inForce, subs := [] }
def art_280 : Art := { law := "SV_558816", num := "280", id := "SV_558816/280", status := .inForce, subs := [] }
def art_281 : Art := { law := "SV_558816", num := "281", id := "SV_558816/281", status := .inForce, subs := [] }
def art_282 : Art := { law := "SV_558816", num := "282", id := "SV_558816/282", status := .inForce, subs := [] }
def art_283 : Art := { law := "SV_558816", num := "283", id := "SV_558816/283", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_284 : Art := { law := "SV_558816", num := "284", id := "SV_558816/284", status := .inForce, subs := [] }
def art_285 : Art := { law := "SV_558816", num := "285", id := "SV_558816/285", status := .inForce, subs := [] }
def art_286 : Art := { law := "SV_558816", num := "286", id := "SV_558816/286", status := .inForce, subs := [] }
def art_287 : Art := { law := "SV_558816", num := "287", id := "SV_558816/287", status := .inForce, subs := [] }
def art_288 : Art := { law := "SV_558816", num := "288", id := "SV_558816/288", status := .inForce, subs := [] }
def art_289 : Art := { law := "SV_558816", num := "289", id := "SV_558816/289", status := .inForce, subs := [] }
def art_290 : Art := { law := "SV_558816", num := "290", id := "SV_558816/290", status := .inForce, subs := [] }
def art_291 : Art := { law := "SV_558816", num := "291", id := "SV_558816/291", status := .inForce, subs := [] }
def art_292 : Art := { law := "SV_558816", num := "292", id := "SV_558816/292", status := .inForce, subs := [] }
def art_293 : Art := { law := "SV_558816", num := "293", id := "SV_558816/293", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_294 : Art := { law := "SV_558816", num := "294", id := "SV_558816/294", status := .inForce, subs := [] }
def art_295 : Art := { law := "SV_558816", num := "295", id := "SV_558816/295", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_296 : Art := { law := "SV_558816", num := "296", id := "SV_558816/296", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_297 : Art := { law := "SV_558816", num := "297", id := "SV_558816/297", status := .inForce, subs := [] }
def art_298 : Art := { law := "SV_558816", num := "298", id := "SV_558816/298", status := .inForce, subs := [] }
def art_299 : Art := { law := "SV_558816", num := "299", id := "SV_558816/299", status := .inForce, subs := [] }
def art_300 : Art := { law := "SV_558816", num := "300", id := "SV_558816/300", status := .inForce, subs := [] }
def art_301 : Art := { law := "SV_558816", num := "301", id := "SV_558816/301", status := .inForce, subs := [] }
def art_302 : Art := { law := "SV_558816", num := "302", id := "SV_558816/302", status := .inForce, subs := [] }
def art_303 : Art := { law := "SV_558816", num := "303", id := "SV_558816/303", status := .inForce, subs := [] }
def art_304 : Art := { law := "SV_558816", num := "304", id := "SV_558816/304", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_305 : Art := { law := "SV_558816", num := "305", id := "SV_558816/305", status := .inForce, subs := [] }
def art_306 : Art := { law := "SV_558816", num := "306", id := "SV_558816/306", status := .inForce, subs := [] }
def art_307 : Art := { law := "SV_558816", num := "307", id := "SV_558816/307", status := .inForce, subs := [] }
def art_308 : Art := { law := "SV_558816", num := "308", id := "SV_558816/308", status := .inForce, subs := [] }
def art_308_A : Art := { law := "SV_558816", num := "308-A", id := "SV_558816/308-A", status := .inForce, subs := [] }
def art_308_B : Art := { law := "SV_558816", num := "308-B", id := "SV_558816/308-B", status := .inForce, subs := [] }
def art_309 : Art := { law := "SV_558816", num := "309", id := "SV_558816/309", status := .inForce, subs := [] }
def art_310 : Art := { law := "SV_558816", num := "310", id := "SV_558816/310", status := .inForce, subs := [] }
def art_311 : Art := { law := "SV_558816", num := "311", id := "SV_558816/311", status := .inForce, subs := [] }
def art_312 : Art := { law := "SV_558816", num := "312", id := "SV_558816/312", status := .inForce, subs := [] }
def art_313 : Art := { law := "SV_558816", num := "313", id := "SV_558816/313", status := .inForce, subs := [] }
def art_314 : Art := { law := "SV_558816", num := "314", id := "SV_558816/314", status := .inForce, subs := [] }
def art_315 : Art := { law := "SV_558816", num := "315", id := "SV_558816/315", status := .inForce, subs := [] }
def art_316 : Art := { law := "SV_558816", num := "316", id := "SV_558816/316", status := .inForce, subs := [] }
def art_317 : Art := { law := "SV_558816", num := "317", id := "SV_558816/317", status := .inForce, subs := [] }
def art_318 : Art := { law := "SV_558816", num := "318", id := "SV_558816/318", status := .inForce, subs := [] }
def art_319 : Art := { law := "SV_558816", num := "319", id := "SV_558816/319", status := .inForce, subs := [] }
def art_320 : Art := { law := "SV_558816", num := "320", id := "SV_558816/320", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_321 : Art := { law := "SV_558816", num := "321", id := "SV_558816/321", status := .inForce, subs := [] }
def art_322 : Art := { law := "SV_558816", num := "322", id := "SV_558816/322", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_323 : Art := { law := "SV_558816", num := "323", id := "SV_558816/323", status := .inForce, subs := [] }
def art_324 : Art := { law := "SV_558816", num := "324", id := "SV_558816/324", status := .inForce, subs := [] }
def art_325 : Art := { law := "SV_558816", num := "325", id := "SV_558816/325", status := .inForce, subs := [] }
def art_326 : Art := { law := "SV_558816", num := "326", id := "SV_558816/326", status := .inForce, subs := [] }
def art_327 : Art := { law := "SV_558816", num := "327", id := "SV_558816/327", status := .inForce, subs := [] }
def art_328 : Art := { law := "SV_558816", num := "328", id := "SV_558816/328", status := .inForce, subs := [] }
def art_329 : Art := { law := "SV_558816", num := "329", id := "SV_558816/329", status := .inForce, subs := [("lit:a", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce), ("num:15", .inForce), ("num:16", .inForce), ("num:17", .inForce), ("num:18", .inForce), ("num:19", .inForce), ("num:20", .inForce), ("lit:b", .inForce), ("num:21", .inForce), ("num:22", .inForce), ("num:23", .inForce), ("num:24", .inForce), ("num:25", .inForce), ("num:26", .inForce), ("num:27", .inForce), ("num:28", .inForce), ("num:29", .inForce), ("num:30", .inForce), ("num:31", .inForce), ("num:32", .inForce), ("lit:a", .inForce), ("num:33", .inForce), ("num:34", .inForce), ("num:35", .inForce), ("num:36", .inForce), ("num:37", .inForce), ("num:38", .inForce), ("lit:b", .inForce), ("num:39", .inForce), ("num:40", .inForce), ("num:41", .inForce), ("lit:c", .inForce), ("num:42", .inForce), ("num:43", .inForce), ("num:44", .inForce), ("num:45", .inForce), ("num:46", .inForce), ("num:47", .inForce), ("num:48", .inForce), ("num:49", .inForce), ("num:50", .inForce), ("lit:d", .inForce), ("num:51", .inForce), ("num:52", .inForce), ("num:53", .inForce), ("num:54", .inForce), ("num:55", .inForce), ("lit:e", .inForce), ("num:56", .inForce), ("num:57", .inForce), ("num:58", .inForce), ("num:59", .inForce), ("num:60", .inForce), ("num:61", .inForce), ("num:62", .inForce), ("num:63", .inForce), ("num:64", .inForce), ("num:65", .inForce), ("lit:a", .inForce), ("num:66", .inForce), ("num:67", .inForce), ("num:68", .inForce), ("num:69", .inForce), ("num:70", .inForce), ("num:71", .inForce), ("num:72", .inForce), ("num:73", .inForce), ("num:74", .inForce), ("num:75", .inForce), ("num:76", .inForce), ("lit:b", .inForce), ("num:77", .inForce), ("num:78", .inForce), ("lit:c", .inForce), ("num:79", .inForce), ("num:80", .inForce), ("num:81", .inForce), ("num:82", .inForce), ("num:83", .inForce), ("num:84", .inForce), ("num:85", .inForce), ("num:86", .inForce), ("num:87", .inForce), ("num:88", .inForce), ("num:89", .inForce), ("num:90", .inForce), ("num:91", .inForce), ("num:92", .inForce), ("num:93", .inForce), ("num:94", .inForce), ("num:95", .inForce), ("num:96", .inForce), ("num:97", .inForce), ("num:98", .inForce), ("num:99", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:a", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("lit:c", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_330 : Art := { law := "SV_558816", num := "330", id := "SV_558816/330", status := .inForce, subs := [] }
def art_331 : Art := { law := "SV_558816", num := "331", id := "SV_558816/331", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_332 : Art := { law := "SV_558816", num := "332", id := "SV_558816/332", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_333 : Art := { law := "SV_558816", num := "333", id := "SV_558816/333", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_334 : Art := { law := "SV_558816", num := "334", id := "SV_558816/334", status := .inForce, subs := [] }
def art_335 : Art := { law := "SV_558816", num := "335", id := "SV_558816/335", status := .inForce, subs := [] }
def art_336 : Art := { law := "SV_558816", num := "336", id := "SV_558816/336", status := .inForce, subs := [] }
def art_337 : Art := { law := "SV_558816", num := "337", id := "SV_558816/337", status := .inForce, subs := [] }
def art_338 : Art := { law := "SV_558816", num := "338", id := "SV_558816/338", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_339 : Art := { law := "SV_558816", num := "339", id := "SV_558816/339", status := .inForce, subs := [] }
def art_340 : Art := { law := "SV_558816", num := "340", id := "SV_558816/340", status := .inForce, subs := [] }
def art_341 : Art := { law := "SV_558816", num := "341", id := "SV_558816/341", status := .inForce, subs := [] }
def art_342 : Art := { law := "SV_558816", num := "342", id := "SV_558816/342", status := .inForce, subs := [] }
def art_343 : Art := { law := "SV_558816", num := "343", id := "SV_558816/343", status := .inForce, subs := [] }
def art_344 : Art := { law := "SV_558816", num := "344", id := "SV_558816/344", status := .inForce, subs := [] }
def art_345 : Art := { law := "SV_558816", num := "345", id := "SV_558816/345", status := .inForce, subs := [] }
def art_346 : Art := { law := "SV_558816", num := "346", id := "SV_558816/346", status := .inForce, subs := [] }
def art_347 : Art := { law := "SV_558816", num := "347", id := "SV_558816/347", status := .inForce, subs := [] }
def art_348 : Art := { law := "SV_558816", num := "348", id := "SV_558816/348", status := .inForce, subs := [] }
def art_349 : Art := { law := "SV_558816", num := "349", id := "SV_558816/349", status := .inForce, subs := [] }
def art_350 : Art := { law := "SV_558816", num := "350", id := "SV_558816/350", status := .inForce, subs := [] }
def art_351 : Art := { law := "SV_558816", num := "351", id := "SV_558816/351", status := .inForce, subs := [] }
def art_352 : Art := { law := "SV_558816", num := "352", id := "SV_558816/352", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_353 : Art := { law := "SV_558816", num := "353", id := "SV_558816/353", status := .inForce, subs := [] }
def art_354 : Art := { law := "SV_558816", num := "354", id := "SV_558816/354", status := .inForce, subs := [] }
def art_355 : Art := { law := "SV_558816", num := "355", id := "SV_558816/355", status := .inForce, subs := [] }
def art_356 : Art := { law := "SV_558816", num := "356", id := "SV_558816/356", status := .inForce, subs := [] }
def art_357 : Art := { law := "SV_558816", num := "357", id := "SV_558816/357", status := .inForce, subs := [] }
def art_358 : Art := { law := "SV_558816", num := "358", id := "SV_558816/358", status := .inForce, subs := [] }
def art_359 : Art := { law := "SV_558816", num := "359", id := "SV_558816/359", status := .inForce, subs := [] }
def art_360 : Art := { law := "SV_558816", num := "360", id := "SV_558816/360", status := .inForce, subs := [] }
def art_361 : Art := { law := "SV_558816", num := "361", id := "SV_558816/361", status := .inForce, subs := [] }
def art_362 : Art := { law := "SV_558816", num := "362", id := "SV_558816/362", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_363 : Art := { law := "SV_558816", num := "363", id := "SV_558816/363", status := .inForce, subs := [] }
def art_364 : Art := { law := "SV_558816", num := "364", id := "SV_558816/364", status := .inForce, subs := [] }
def art_365 : Art := { law := "SV_558816", num := "365", id := "SV_558816/365", status := .inForce, subs := [] }
def art_366 : Art := { law := "SV_558816", num := "366", id := "SV_558816/366", status := .inForce, subs := [] }
def art_367 : Art := { law := "SV_558816", num := "367", id := "SV_558816/367", status := .inForce, subs := [] }
def art_368 : Art := { law := "SV_558816", num := "368", id := "SV_558816/368", status := .inForce, subs := [] }
def art_369 : Art := { law := "SV_558816", num := "369", id := "SV_558816/369", status := .inForce, subs := [] }
def art_370 : Art := { law := "SV_558816", num := "370", id := "SV_558816/370", status := .inForce, subs := [] }
def art_371 : Art := { law := "SV_558816", num := "371", id := "SV_558816/371", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_372 : Art := { law := "SV_558816", num := "372", id := "SV_558816/372", status := .inForce, subs := [] }
def art_373 : Art := { law := "SV_558816", num := "373", id := "SV_558816/373", status := .inForce, subs := [] }
def art_374 : Art := { law := "SV_558816", num := "374", id := "SV_558816/374", status := .inForce, subs := [] }
def art_375 : Art := { law := "SV_558816", num := "375", id := "SV_558816/375", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_376 : Art := { law := "SV_558816", num := "376", id := "SV_558816/376", status := .inForce, subs := [] }
def art_377 : Art := { law := "SV_558816", num := "377", id := "SV_558816/377", status := .inForce, subs := [] }
def art_378 : Art := { law := "SV_558816", num := "378", id := "SV_558816/378", status := .inForce, subs := [] }
def art_379 : Art := { law := "SV_558816", num := "379", id := "SV_558816/379", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_380 : Art := { law := "SV_558816", num := "380", id := "SV_558816/380", status := .inForce, subs := [] }
def art_381 : Art := { law := "SV_558816", num := "381", id := "SV_558816/381", status := .inForce, subs := [] }
def art_382 : Art := { law := "SV_558816", num := "382", id := "SV_558816/382", status := .inForce, subs := [] }
def art_383 : Art := { law := "SV_558816", num := "383", id := "SV_558816/383", status := .inForce, subs := [] }
def art_384 : Art := { law := "SV_558816", num := "384", id := "SV_558816/384", status := .inForce, subs := [] }
def art_385 : Art := { law := "SV_558816", num := "385", id := "SV_558816/385", status := .inForce, subs := [] }
def art_386 : Art := { law := "SV_558816", num := "386", id := "SV_558816/386", status := .inForce, subs := [] }
def art_387 : Art := { law := "SV_558816", num := "387", id := "SV_558816/387", status := .inForce, subs := [] }
def art_388 : Art := { law := "SV_558816", num := "388", id := "SV_558816/388", status := .inForce, subs := [] }
def art_389 : Art := { law := "SV_558816", num := "389", id := "SV_558816/389", status := .inForce, subs := [] }
def art_390 : Art := { law := "SV_558816", num := "390", id := "SV_558816/390", status := .inForce, subs := [] }
def art_391 : Art := { law := "SV_558816", num := "391", id := "SV_558816/391", status := .inForce, subs := [] }
def art_392 : Art := { law := "SV_558816", num := "392", id := "SV_558816/392", status := .inForce, subs := [] }
def art_393 : Art := { law := "SV_558816", num := "393", id := "SV_558816/393", status := .inForce, subs := [] }
def art_394 : Art := { law := "SV_558816", num := "394", id := "SV_558816/394", status := .inForce, subs := [] }
def art_395 : Art := { law := "SV_558816", num := "395", id := "SV_558816/395", status := .inForce, subs := [] }
def art_396 : Art := { law := "SV_558816", num := "396", id := "SV_558816/396", status := .inForce, subs := [] }
def art_397 : Art := { law := "SV_558816", num := "397", id := "SV_558816/397", status := .inForce, subs := [] }
def art_398 : Art := { law := "SV_558816", num := "398", id := "SV_558816/398", status := .inForce, subs := [] }
def art_399 : Art := { law := "SV_558816", num := "399", id := "SV_558816/399", status := .inForce, subs := [] }
def art_400 : Art := { law := "SV_558816", num := "400", id := "SV_558816/400", status := .inForce, subs := [] }
def art_401 : Art := { law := "SV_558816", num := "401", id := "SV_558816/401", status := .inForce, subs := [] }
def art_402 : Art := { law := "SV_558816", num := "402", id := "SV_558816/402", status := .inForce, subs := [] }
def art_403 : Art := { law := "SV_558816", num := "403", id := "SV_558816/403", status := .inForce, subs := [] }
def art_404 : Art := { law := "SV_558816", num := "404", id := "SV_558816/404", status := .inForce, subs := [] }
def art_405 : Art := { law := "SV_558816", num := "405", id := "SV_558816/405", status := .inForce, subs := [] }
def art_406 : Art := { law := "SV_558816", num := "406", id := "SV_558816/406", status := .inForce, subs := [] }
def art_407 : Art := { law := "SV_558816", num := "407", id := "SV_558816/407", status := .inForce, subs := [] }
def art_408 : Art := { law := "SV_558816", num := "408", id := "SV_558816/408", status := .inForce, subs := [] }
def art_409 : Art := { law := "SV_558816", num := "409", id := "SV_558816/409", status := .inForce, subs := [] }
def art_410 : Art := { law := "SV_558816", num := "410", id := "SV_558816/410", status := .inForce, subs := [] }
def art_411 : Art := { law := "SV_558816", num := "411", id := "SV_558816/411", status := .inForce, subs := [] }
def art_412 : Art := { law := "SV_558816", num := "412", id := "SV_558816/412", status := .inForce, subs := [] }
def art_413 : Art := { law := "SV_558816", num := "413", id := "SV_558816/413", status := .inForce, subs := [] }
def art_414 : Art := { law := "SV_558816", num := "414", id := "SV_558816/414", status := .inForce, subs := [] }
def art_415 : Art := { law := "SV_558816", num := "415", id := "SV_558816/415", status := .inForce, subs := [] }
def art_416 : Art := { law := "SV_558816", num := "416", id := "SV_558816/416", status := .inForce, subs := [] }
def art_417 : Art := { law := "SV_558816", num := "417", id := "SV_558816/417", status := .inForce, subs := [] }
def art_418 : Art := { law := "SV_558816", num := "418", id := "SV_558816/418", status := .inForce, subs := [] }
def art_419 : Art := { law := "SV_558816", num := "419", id := "SV_558816/419", status := .inForce, subs := [] }
def art_420 : Art := { law := "SV_558816", num := "420", id := "SV_558816/420", status := .inForce, subs := [] }
def art_421 : Art := { law := "SV_558816", num := "421", id := "SV_558816/421", status := .inForce, subs := [] }
def art_422 : Art := { law := "SV_558816", num := "422", id := "SV_558816/422", status := .inForce, subs := [] }
def art_423 : Art := { law := "SV_558816", num := "423", id := "SV_558816/423", status := .inForce, subs := [] }
def art_424 : Art := { law := "SV_558816", num := "424", id := "SV_558816/424", status := .inForce, subs := [] }
def art_425 : Art := { law := "SV_558816", num := "425", id := "SV_558816/425", status := .inForce, subs := [] }
def art_426 : Art := { law := "SV_558816", num := "426", id := "SV_558816/426", status := .inForce, subs := [] }
def art_427 : Art := { law := "SV_558816", num := "427", id := "SV_558816/427", status := .inForce, subs := [] }
def art_428 : Art := { law := "SV_558816", num := "428", id := "SV_558816/428", status := .inForce, subs := [] }
def art_429 : Art := { law := "SV_558816", num := "429", id := "SV_558816/429", status := .inForce, subs := [] }
def art_430 : Art := { law := "SV_558816", num := "430", id := "SV_558816/430", status := .inForce, subs := [] }
def art_431 : Art := { law := "SV_558816", num := "431", id := "SV_558816/431", status := .inForce, subs := [] }
def art_432 : Art := { law := "SV_558816", num := "432", id := "SV_558816/432", status := .inForce, subs := [] }
def art_433 : Art := { law := "SV_558816", num := "433", id := "SV_558816/433", status := .inForce, subs := [] }
def art_434 : Art := { law := "SV_558816", num := "434", id := "SV_558816/434", status := .inForce, subs := [] }
def art_435 : Art := { law := "SV_558816", num := "435", id := "SV_558816/435", status := .inForce, subs := [] }
def art_436 : Art := { law := "SV_558816", num := "436", id := "SV_558816/436", status := .inForce, subs := [] }
def art_437 : Art := { law := "SV_558816", num := "437", id := "SV_558816/437", status := .inForce, subs := [] }
def art_438 : Art := { law := "SV_558816", num := "438", id := "SV_558816/438", status := .derogated, subs := [] }
def art_439 : Art := { law := "SV_558816", num := "439", id := "SV_558816/439", status := .inForce, subs := [] }
def art_440 : Art := { law := "SV_558816", num := "440", id := "SV_558816/440", status := .inForce, subs := [] }
def art_441 : Art := { law := "SV_558816", num := "441", id := "SV_558816/441", status := .inForce, subs := [] }
def art_442 : Art := { law := "SV_558816", num := "442", id := "SV_558816/442", status := .inForce, subs := [] }
def art_443 : Art := { law := "SV_558816", num := "443", id := "SV_558816/443", status := .inForce, subs := [] }
def art_444 : Art := { law := "SV_558816", num := "444", id := "SV_558816/444", status := .inForce, subs := [] }
def art_445 : Art := { law := "SV_558816", num := "445", id := "SV_558816/445", status := .inForce, subs := [] }
def art_446 : Art := { law := "SV_558816", num := "446", id := "SV_558816/446", status := .inForce, subs := [] }
def art_447 : Art := { law := "SV_558816", num := "447", id := "SV_558816/447", status := .inForce, subs := [] }
def art_448 : Art := { law := "SV_558816", num := "448", id := "SV_558816/448", status := .inForce, subs := [] }
def art_449 : Art := { law := "SV_558816", num := "449", id := "SV_558816/449", status := .inForce, subs := [] }
def art_450 : Art := { law := "SV_558816", num := "450", id := "SV_558816/450", status := .inForce, subs := [] }
def art_451 : Art := { law := "SV_558816", num := "451", id := "SV_558816/451", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_452 : Art := { law := "SV_558816", num := "452", id := "SV_558816/452", status := .inForce, subs := [] }
def art_453 : Art := { law := "SV_558816", num := "453", id := "SV_558816/453", status := .inForce, subs := [] }
def art_454 : Art := { law := "SV_558816", num := "454", id := "SV_558816/454", status := .inForce, subs := [] }
def art_455 : Art := { law := "SV_558816", num := "455", id := "SV_558816/455", status := .inForce, subs := [] }
def art_456 : Art := { law := "SV_558816", num := "456", id := "SV_558816/456", status := .inForce, subs := [] }
def art_457 : Art := { law := "SV_558816", num := "457", id := "SV_558816/457", status := .inForce, subs := [] }
def art_458 : Art := { law := "SV_558816", num := "458", id := "SV_558816/458", status := .inForce, subs := [] }
def art_459 : Art := { law := "SV_558816", num := "459", id := "SV_558816/459", status := .inForce, subs := [] }
def art_460 : Art := { law := "SV_558816", num := "460", id := "SV_558816/460", status := .inForce, subs := [] }
def art_461 : Art := { law := "SV_558816", num := "461", id := "SV_558816/461", status := .inForce, subs := [] }
def art_462 : Art := { law := "SV_558816", num := "462", id := "SV_558816/462", status := .inForce, subs := [] }
def art_463 : Art := { law := "SV_558816", num := "463", id := "SV_558816/463", status := .inForce, subs := [] }
def art_464 : Art := { law := "SV_558816", num := "464", id := "SV_558816/464", status := .inForce, subs := [] }
def art_465 : Art := { law := "SV_558816", num := "465", id := "SV_558816/465", status := .inForce, subs := [] }
def art_466 : Art := { law := "SV_558816", num := "466", id := "SV_558816/466", status := .inForce, subs := [] }
def art_467 : Art := { law := "SV_558816", num := "467", id := "SV_558816/467", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce)] }
def art_468 : Art := { law := "SV_558816", num := "468", id := "SV_558816/468", status := .inForce, subs := [] }
def art_469 : Art := { law := "SV_558816", num := "469", id := "SV_558816/469", status := .inForce, subs := [] }
def art_470 : Art := { law := "SV_558816", num := "470", id := "SV_558816/470", status := .inForce, subs := [] }
def art_471 : Art := { law := "SV_558816", num := "471", id := "SV_558816/471", status := .inForce, subs := [] }
def art_472 : Art := { law := "SV_558816", num := "472", id := "SV_558816/472", status := .inForce, subs := [] }
def art_473 : Art := { law := "SV_558816", num := "473", id := "SV_558816/473", status := .inForce, subs := [] }
def art_474 : Art := { law := "SV_558816", num := "474", id := "SV_558816/474", status := .inForce, subs := [] }
def art_475 : Art := { law := "SV_558816", num := "475", id := "SV_558816/475", status := .inForce, subs := [] }
def art_476 : Art := { law := "SV_558816", num := "476", id := "SV_558816/476", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_477 : Art := { law := "SV_558816", num := "477", id := "SV_558816/477", status := .inForce, subs := [] }
def art_478 : Art := { law := "SV_558816", num := "478", id := "SV_558816/478", status := .inForce, subs := [] }
def art_479 : Art := { law := "SV_558816", num := "479", id := "SV_558816/479", status := .inForce, subs := [] }
def art_480 : Art := { law := "SV_558816", num := "480", id := "SV_558816/480", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_481 : Art := { law := "SV_558816", num := "481", id := "SV_558816/481", status := .inForce, subs := [] }
def art_482 : Art := { law := "SV_558816", num := "482", id := "SV_558816/482", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_483 : Art := { law := "SV_558816", num := "483", id := "SV_558816/483", status := .inForce, subs := [] }
def art_484 : Art := { law := "SV_558816", num := "484", id := "SV_558816/484", status := .inForce, subs := [] }
def art_485 : Art := { law := "SV_558816", num := "485", id := "SV_558816/485", status := .inForce, subs := [] }
def art_486 : Art := { law := "SV_558816", num := "486", id := "SV_558816/486", status := .inForce, subs := [] }
def art_487 : Art := { law := "SV_558816", num := "487", id := "SV_558816/487", status := .inForce, subs := [] }
def art_488 : Art := { law := "SV_558816", num := "488", id := "SV_558816/488", status := .inForce, subs := [] }
def art_489 : Art := { law := "SV_558816", num := "489", id := "SV_558816/489", status := .inForce, subs := [] }
def art_490 : Art := { law := "SV_558816", num := "490", id := "SV_558816/490", status := .derogated, subs := [] }
def art_491 : Art := { law := "SV_558816", num := "491", id := "SV_558816/491", status := .inForce, subs := [] }
def art_492 : Art := { law := "SV_558816", num := "492", id := "SV_558816/492", status := .inForce, subs := [] }
def art_493 : Art := { law := "SV_558816", num := "493", id := "SV_558816/493", status := .inForce, subs := [] }
def art_494 : Art := { law := "SV_558816", num := "494", id := "SV_558816/494", status := .inForce, subs := [] }
def art_495 : Art := { law := "SV_558816", num := "495", id := "SV_558816/495", status := .inForce, subs := [] }
def art_496 : Art := { law := "SV_558816", num := "496", id := "SV_558816/496", status := .inForce, subs := [] }
def art_497 : Art := { law := "SV_558816", num := "497", id := "SV_558816/497", status := .inForce, subs := [] }
def art_498 : Art := { law := "SV_558816", num := "498", id := "SV_558816/498", status := .inForce, subs := [] }
def art_499 : Art := { law := "SV_558816", num := "499", id := "SV_558816/499", status := .inForce, subs := [] }
def art_500 : Art := { law := "SV_558816", num := "500", id := "SV_558816/500", status := .inForce, subs := [] }
def art_501 : Art := { law := "SV_558816", num := "501", id := "SV_558816/501", status := .inForce, subs := [] }
def art_502 : Art := { law := "SV_558816", num := "502", id := "SV_558816/502", status := .inForce, subs := [] }
def art_503 : Art := { law := "SV_558816", num := "503", id := "SV_558816/503", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_504 : Art := { law := "SV_558816", num := "504", id := "SV_558816/504", status := .inForce, subs := [] }
def art_505 : Art := { law := "SV_558816", num := "505", id := "SV_558816/505", status := .inForce, subs := [] }
def art_506 : Art := { law := "SV_558816", num := "506", id := "SV_558816/506", status := .inForce, subs := [] }
def art_507 : Art := { law := "SV_558816", num := "507", id := "SV_558816/507", status := .inForce, subs := [] }
def art_508 : Art := { law := "SV_558816", num := "508", id := "SV_558816/508", status := .inForce, subs := [] }
def art_509 : Art := { law := "SV_558816", num := "509", id := "SV_558816/509", status := .inForce, subs := [] }
def art_510 : Art := { law := "SV_558816", num := "510", id := "SV_558816/510", status := .inForce, subs := [] }
def art_511 : Art := { law := "SV_558816", num := "511", id := "SV_558816/511", status := .inForce, subs := [] }
def art_512 : Art := { law := "SV_558816", num := "512", id := "SV_558816/512", status := .inForce, subs := [] }
def art_513 : Art := { law := "SV_558816", num := "513", id := "SV_558816/513", status := .inForce, subs := [] }
def art_514 : Art := { law := "SV_558816", num := "514", id := "SV_558816/514", status := .inForce, subs := [] }
def art_515 : Art := { law := "SV_558816", num := "515", id := "SV_558816/515", status := .inForce, subs := [] }
def art_516 : Art := { law := "SV_558816", num := "516", id := "SV_558816/516", status := .inForce, subs := [] }
def art_517 : Art := { law := "SV_558816", num := "517", id := "SV_558816/517", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_518 : Art := { law := "SV_558816", num := "518", id := "SV_558816/518", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_519 : Art := { law := "SV_558816", num := "519", id := "SV_558816/519", status := .inForce, subs := [] }
def art_520 : Art := { law := "SV_558816", num := "520", id := "SV_558816/520", status := .inForce, subs := [] }
def art_521 : Art := { law := "SV_558816", num := "521", id := "SV_558816/521", status := .inForce, subs := [] }
def art_522 : Art := { law := "SV_558816", num := "522", id := "SV_558816/522", status := .inForce, subs := [] }
def art_523 : Art := { law := "SV_558816", num := "523", id := "SV_558816/523", status := .inForce, subs := [] }
def art_524 : Art := { law := "SV_558816", num := "524", id := "SV_558816/524", status := .inForce, subs := [] }
def art_525 : Art := { law := "SV_558816", num := "525", id := "SV_558816/525", status := .inForce, subs := [] }
def art_526 : Art := { law := "SV_558816", num := "526", id := "SV_558816/526", status := .inForce, subs := [] }
def art_527 : Art := { law := "SV_558816", num := "527", id := "SV_558816/527", status := .inForce, subs := [] }
def art_528 : Art := { law := "SV_558816", num := "528", id := "SV_558816/528", status := .inForce, subs := [] }
def art_529 : Art := { law := "SV_558816", num := "529", id := "SV_558816/529", status := .inForce, subs := [] }
def art_530 : Art := { law := "SV_558816", num := "530", id := "SV_558816/530", status := .inForce, subs := [] }
def art_531 : Art := { law := "SV_558816", num := "531", id := "SV_558816/531", status := .inForce, subs := [] }
def art_532 : Art := { law := "SV_558816", num := "532", id := "SV_558816/532", status := .inForce, subs := [] }
def art_533 : Art := { law := "SV_558816", num := "533", id := "SV_558816/533", status := .inForce, subs := [] }
def art_534 : Art := { law := "SV_558816", num := "534", id := "SV_558816/534", status := .inForce, subs := [] }
def art_535 : Art := { law := "SV_558816", num := "535", id := "SV_558816/535", status := .inForce, subs := [] }
def art_536 : Art := { law := "SV_558816", num := "536", id := "SV_558816/536", status := .inForce, subs := [] }
def art_537 : Art := { law := "SV_558816", num := "537", id := "SV_558816/537", status := .inForce, subs := [] }
def art_538 : Art := { law := "SV_558816", num := "538", id := "SV_558816/538", status := .inForce, subs := [] }
def art_539 : Art := { law := "SV_558816", num := "539", id := "SV_558816/539", status := .inForce, subs := [] }
def art_540 : Art := { law := "SV_558816", num := "540", id := "SV_558816/540", status := .inForce, subs := [] }
def art_541 : Art := { law := "SV_558816", num := "541", id := "SV_558816/541", status := .inForce, subs := [] }
def art_542 : Art := { law := "SV_558816", num := "542", id := "SV_558816/542", status := .inForce, subs := [] }
def art_543 : Art := { law := "SV_558816", num := "543", id := "SV_558816/543", status := .inForce, subs := [] }
def art_544 : Art := { law := "SV_558816", num := "544", id := "SV_558816/544", status := .inForce, subs := [] }
def art_545 : Art := { law := "SV_558816", num := "545", id := "SV_558816/545", status := .inForce, subs := [] }
def art_546 : Art := { law := "SV_558816", num := "546", id := "SV_558816/546", status := .inForce, subs := [] }
def art_547 : Art := { law := "SV_558816", num := "547", id := "SV_558816/547", status := .inForce, subs := [] }
def art_548 : Art := { law := "SV_558816", num := "548", id := "SV_558816/548", status := .inForce, subs := [] }
def art_549 : Art := { law := "SV_558816", num := "549", id := "SV_558816/549", status := .inForce, subs := [] }
def art_550 : Art := { law := "SV_558816", num := "550", id := "SV_558816/550", status := .inForce, subs := [] }
def art_551 : Art := { law := "SV_558816", num := "551", id := "SV_558816/551", status := .inForce, subs := [] }
def art_552 : Art := { law := "SV_558816", num := "552", id := "SV_558816/552", status := .inForce, subs := [] }
def art_553 : Art := { law := "SV_558816", num := "553", id := "SV_558816/553", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_554 : Art := { law := "SV_558816", num := "554", id := "SV_558816/554", status := .inForce, subs := [] }
def art_555 : Art := { law := "SV_558816", num := "555", id := "SV_558816/555", status := .inForce, subs := [] }
def art_556 : Art := { law := "SV_558816", num := "556", id := "SV_558816/556", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_557 : Art := { law := "SV_558816", num := "557", id := "SV_558816/557", status := .inForce, subs := [] }
def art_558 : Art := { law := "SV_558816", num := "558", id := "SV_558816/558", status := .inForce, subs := [] }
def art_559 : Art := { law := "SV_558816", num := "559", id := "SV_558816/559", status := .inForce, subs := [] }
def art_560 : Art := { law := "SV_558816", num := "560", id := "SV_558816/560", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_561 : Art := { law := "SV_558816", num := "561", id := "SV_558816/561", status := .inForce, subs := [] }
def art_562 : Art := { law := "SV_558816", num := "562", id := "SV_558816/562", status := .inForce, subs := [] }
def art_563 : Art := { law := "SV_558816", num := "563", id := "SV_558816/563", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_564 : Art := { law := "SV_558816", num := "564", id := "SV_558816/564", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_565 : Art := { law := "SV_558816", num := "565", id := "SV_558816/565", status := .inForce, subs := [] }
def art_566 : Art := { law := "SV_558816", num := "566", id := "SV_558816/566", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_567 : Art := { law := "SV_558816", num := "567", id := "SV_558816/567", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_568 : Art := { law := "SV_558816", num := "568", id := "SV_558816/568", status := .inForce, subs := [] }
def art_569 : Art := { law := "SV_558816", num := "569", id := "SV_558816/569", status := .inForce, subs := [] }
def art_570 : Art := { law := "SV_558816", num := "570", id := "SV_558816/570", status := .inForce, subs := [] }
def art_571 : Art := { law := "SV_558816", num := "571", id := "SV_558816/571", status := .inForce, subs := [] }
def art_572 : Art := { law := "SV_558816", num := "572", id := "SV_558816/572", status := .inForce, subs := [] }
def art_573 : Art := { law := "SV_558816", num := "573", id := "SV_558816/573", status := .inForce, subs := [] }
def art_574 : Art := { law := "SV_558816", num := "574", id := "SV_558816/574", status := .inForce, subs := [] }
def art_575 : Art := { law := "SV_558816", num := "575", id := "SV_558816/575", status := .inForce, subs := [] }
def art_576 : Art := { law := "SV_558816", num := "576", id := "SV_558816/576", status := .inForce, subs := [] }
def art_577 : Art := { law := "SV_558816", num := "577", id := "SV_558816/577", status := .inForce, subs := [] }
def art_578 : Art := { law := "SV_558816", num := "578", id := "SV_558816/578", status := .inForce, subs := [] }
def art_579 : Art := { law := "SV_558816", num := "579", id := "SV_558816/579", status := .inForce, subs := [] }
def art_580 : Art := { law := "SV_558816", num := "580", id := "SV_558816/580", status := .inForce, subs := [] }
def art_581 : Art := { law := "SV_558816", num := "581", id := "SV_558816/581", status := .inForce, subs := [] }
def art_582 : Art := { law := "SV_558816", num := "582", id := "SV_558816/582", status := .inForce, subs := [] }
def art_583 : Art := { law := "SV_558816", num := "583", id := "SV_558816/583", status := .inForce, subs := [] }
def art_584 : Art := { law := "SV_558816", num := "584", id := "SV_558816/584", status := .inForce, subs := [] }
def art_585 : Art := { law := "SV_558816", num := "585", id := "SV_558816/585", status := .inForce, subs := [] }
def art_586 : Art := { law := "SV_558816", num := "586", id := "SV_558816/586", status := .inForce, subs := [] }
def art_587 : Art := { law := "SV_558816", num := "587", id := "SV_558816/587", status := .inForce, subs := [] }
def art_588 : Art := { law := "SV_558816", num := "588", id := "SV_558816/588", status := .inForce, subs := [] }
def art_589 : Art := { law := "SV_558816", num := "589", id := "SV_558816/589", status := .inForce, subs := [] }
def art_590 : Art := { law := "SV_558816", num := "590", id := "SV_558816/590", status := .inForce, subs := [] }
def art_591 : Art := { law := "SV_558816", num := "591", id := "SV_558816/591", status := .inForce, subs := [] }
def art_592 : Art := { law := "SV_558816", num := "592", id := "SV_558816/592", status := .inForce, subs := [] }
def art_593 : Art := { law := "SV_558816", num := "593", id := "SV_558816/593", status := .inForce, subs := [] }
def art_594 : Art := { law := "SV_558816", num := "594", id := "SV_558816/594", status := .inForce, subs := [] }
def art_595 : Art := { law := "SV_558816", num := "595", id := "SV_558816/595", status := .inForce, subs := [] }
def art_596 : Art := { law := "SV_558816", num := "596", id := "SV_558816/596", status := .inForce, subs := [] }
def art_597 : Art := { law := "SV_558816", num := "597", id := "SV_558816/597", status := .inForce, subs := [] }
def art_598 : Art := { law := "SV_558816", num := "598", id := "SV_558816/598", status := .inForce, subs := [] }
def art_599 : Art := { law := "SV_558816", num := "599", id := "SV_558816/599", status := .inForce, subs := [] }
def art_600 : Art := { law := "SV_558816", num := "600", id := "SV_558816/600", status := .inForce, subs := [] }
def art_601 : Art := { law := "SV_558816", num := "601", id := "SV_558816/601", status := .inForce, subs := [] }
def art_602 : Art := { law := "SV_558816", num := "602", id := "SV_558816/602", status := .inForce, subs := [] }
def art_603 : Art := { law := "SV_558816", num := "603", id := "SV_558816/603", status := .inForce, subs := [] }
def art_604 : Art := { law := "SV_558816", num := "604", id := "SV_558816/604", status := .inForce, subs := [] }
def art_605 : Art := { law := "SV_558816", num := "605", id := "SV_558816/605", status := .inForce, subs := [] }
def art_606 : Art := { law := "SV_558816", num := "606", id := "SV_558816/606", status := .inForce, subs := [] }
def art_607 : Art := { law := "SV_558816", num := "607", id := "SV_558816/607", status := .inForce, subs := [] }
def art_608 : Art := { law := "SV_558816", num := "608", id := "SV_558816/608", status := .inForce, subs := [] }
def art_609 : Art := { law := "SV_558816", num := "609", id := "SV_558816/609", status := .inForce, subs := [] }
def art_610 : Art := { law := "SV_558816", num := "610", id := "SV_558816/610", status := .inForce, subs := [] }
def art_611 : Art := { law := "SV_558816", num := "611", id := "SV_558816/611", status := .inForce, subs := [] }
def art_612 : Art := { law := "SV_558816", num := "612", id := "SV_558816/612", status := .inForce, subs := [] }
def art_613 : Art := { law := "SV_558816", num := "613", id := "SV_558816/613", status := .inForce, subs := [] }
def art_614 : Art := { law := "SV_558816", num := "614", id := "SV_558816/614", status := .inForce, subs := [] }
def art_615 : Art := { law := "SV_558816", num := "615", id := "SV_558816/615", status := .inForce, subs := [] }
def art_616 : Art := { law := "SV_558816", num := "616", id := "SV_558816/616", status := .inForce, subs := [] }
def art_617 : Art := { law := "SV_558816", num := "617", id := "SV_558816/617", status := .inForce, subs := [] }
def art_618 : Art := { law := "SV_558816", num := "618", id := "SV_558816/618", status := .inForce, subs := [] }
def art_619 : Art := { law := "SV_558816", num := "619", id := "SV_558816/619", status := .inForce, subs := [] }
def art_620 : Art := { law := "SV_558816", num := "620", id := "SV_558816/620", status := .inForce, subs := [] }
def art_621 : Art := { law := "SV_558816", num := "621", id := "SV_558816/621", status := .inForce, subs := [] }
def art_622 : Art := { law := "SV_558816", num := "622", id := "SV_558816/622", status := .inForce, subs := [] }
def art_623 : Art := { law := "SV_558816", num := "623", id := "SV_558816/623", status := .inForce, subs := [] }
def art_624 : Art := { law := "SV_558816", num := "624", id := "SV_558816/624", status := .inForce, subs := [] }
def art_625 : Art := { law := "SV_558816", num := "625", id := "SV_558816/625", status := .inForce, subs := [] }
def art_626 : Art := { law := "SV_558816", num := "626", id := "SV_558816/626", status := .inForce, subs := [] }
def art_627 : Art := { law := "SV_558816", num := "627", id := "SV_558816/627", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_628 : Art := { law := "SV_558816", num := "628", id := "SV_558816/628", status := .inForce, subs := [] }
def art_629 : Art := { law := "SV_558816", num := "629", id := "SV_558816/629", status := .inForce, subs := [] }
def art_630 : Art := { law := "SV_558816", num := "630", id := "SV_558816/630", status := .inForce, subs := [] }
def art_631 : Art := { law := "SV_558816", num := "631", id := "SV_558816/631", status := .inForce, subs := [] }
def art_632 : Art := { law := "SV_558816", num := "632", id := "SV_558816/632", status := .inForce, subs := [] }
def art_633 : Art := { law := "SV_558816", num := "633", id := "SV_558816/633", status := .inForce, subs := [] }
def art_634 : Art := { law := "SV_558816", num := "634", id := "SV_558816/634", status := .inForce, subs := [] }
def art_635 : Art := { law := "SV_558816", num := "635", id := "SV_558816/635", status := .inForce, subs := [] }
def art_636 : Art := { law := "SV_558816", num := "636", id := "SV_558816/636", status := .inForce, subs := [] }
end EsLawNational.SV_558816

namespace EsLawNational.SV_559249
def bindex : BucketIndex := {
  law := "SV_559249",
  title := "LEY DE COMPENSACION ECONOMICA POR LOS SERVICIOS PRESTADOS EN EL TRIBUNAL SUPREMO ELECTORAL",
  buckets := [(31, ["10"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"])]
}
def art_1 : Art := { law := "SV_559249", num := "1", id := "SV_559249/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_559249", num := "2", id := "SV_559249/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_559249", num := "3", id := "SV_559249/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_559249", num := "4", id := "SV_559249/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_559249", num := "5", id := "SV_559249/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_559249", num := "6", id := "SV_559249/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_559249", num := "7", id := "SV_559249/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_559249", num := "8", id := "SV_559249/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_559249", num := "9", id := "SV_559249/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_559249", num := "10", id := "SV_559249/10", status := .inForce, subs := [] }
end EsLawNational.SV_559249

namespace EsLawNational.SV_559452
def bindex : BucketIndex := {
  law := "SV_559452",
  title := "LEY DE ORGANIZACION Y FUNCIONES DEL SECTOR TRABAJO Y PREVISION SOCIAL",
  buckets := [(0, ["22", "44", "66"]), (1, ["23", "45", "67"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (25, ["70"]), (26, ["71"]), (27, ["50", "72"]), (28, ["51", "73"]), (29, ["30", "52", "74"]), (30, ["31", "53", "75"]), (31, ["10", "32", "54", "76"]), (32, ["11", "33", "55", "77"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8", "80"]), (57, ["9", "81"]), (58, ["60", "82"]), (59, ["61"]), (60, ["40", "62"]), (61, ["41", "63"]), (62, ["20", "42", "64"]), (63, ["21", "43", "65"])]
}
def art_1 : Art := { law := "SV_559452", num := "1", id := "SV_559452/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_559452", num := "2", id := "SV_559452/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_559452", num := "3", id := "SV_559452/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_559452", num := "4", id := "SV_559452/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_5 : Art := { law := "SV_559452", num := "5", id := "SV_559452/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_559452", num := "6", id := "SV_559452/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_559452", num := "7", id := "SV_559452/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_559452", num := "8", id := "SV_559452/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_9 : Art := { law := "SV_559452", num := "9", id := "SV_559452/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_10 : Art := { law := "SV_559452", num := "10", id := "SV_559452/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_559452", num := "11", id := "SV_559452/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_559452", num := "12", id := "SV_559452/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_559452", num := "13", id := "SV_559452/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_559452", num := "14", id := "SV_559452/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_559452", num := "15", id := "SV_559452/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_559452", num := "16", id := "SV_559452/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_559452", num := "17", id := "SV_559452/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_559452", num := "18", id := "SV_559452/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_559452", num := "19", id := "SV_559452/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_559452", num := "20", id := "SV_559452/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_559452", num := "21", id := "SV_559452/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_559452", num := "22", id := "SV_559452/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_23 : Art := { law := "SV_559452", num := "23", id := "SV_559452/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_559452", num := "24", id := "SV_559452/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_559452", num := "25", id := "SV_559452/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_559452", num := "26", id := "SV_559452/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_559452", num := "27", id := "SV_559452/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_559452", num := "28", id := "SV_559452/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_559452", num := "29", id := "SV_559452/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_559452", num := "30", id := "SV_559452/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_559452", num := "31", id := "SV_559452/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_559452", num := "32", id := "SV_559452/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_559452", num := "33", id := "SV_559452/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_559452", num := "34", id := "SV_559452/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_559452", num := "35", id := "SV_559452/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_559452", num := "36", id := "SV_559452/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_559452", num := "37", id := "SV_559452/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_559452", num := "38", id := "SV_559452/38", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_39 : Art := { law := "SV_559452", num := "39", id := "SV_559452/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_40 : Art := { law := "SV_559452", num := "40", id := "SV_559452/40", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_41 : Art := { law := "SV_559452", num := "41", id := "SV_559452/41", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_42 : Art := { law := "SV_559452", num := "42", id := "SV_559452/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_559452", num := "43", id := "SV_559452/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_559452", num := "44", id := "SV_559452/44", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_45 : Art := { law := "SV_559452", num := "45", id := "SV_559452/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "SV_559452", num := "46", id := "SV_559452/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_559452", num := "47", id := "SV_559452/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_559452", num := "48", id := "SV_559452/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_559452", num := "49", id := "SV_559452/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_559452", num := "50", id := "SV_559452/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_559452", num := "51", id := "SV_559452/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_559452", num := "52", id := "SV_559452/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_559452", num := "53", id := "SV_559452/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_559452", num := "54", id := "SV_559452/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_559452", num := "55", id := "SV_559452/55", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_56 : Art := { law := "SV_559452", num := "56", id := "SV_559452/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_559452", num := "57", id := "SV_559452/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_559452", num := "58", id := "SV_559452/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_559452", num := "59", id := "SV_559452/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_559452", num := "60", id := "SV_559452/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_559452", num := "61", id := "SV_559452/61", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce)] }
def art_62 : Art := { law := "SV_559452", num := "62", id := "SV_559452/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "SV_559452", num := "63", id := "SV_559452/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_559452", num := "64", id := "SV_559452/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_559452", num := "65", id := "SV_559452/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_559452", num := "66", id := "SV_559452/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "SV_559452", num := "67", id := "SV_559452/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_559452", num := "68", id := "SV_559452/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_559452", num := "69", id := "SV_559452/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "SV_559452", num := "70", id := "SV_559452/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "SV_559452", num := "71", id := "SV_559452/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "SV_559452", num := "72", id := "SV_559452/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "SV_559452", num := "73", id := "SV_559452/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "SV_559452", num := "74", id := "SV_559452/74", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_75 : Art := { law := "SV_559452", num := "75", id := "SV_559452/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_559452", num := "76", id := "SV_559452/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_559452", num := "77", id := "SV_559452/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_559452", num := "78", id := "SV_559452/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "SV_559452", num := "79", id := "SV_559452/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "SV_559452", num := "80", id := "SV_559452/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "SV_559452", num := "81", id := "SV_559452/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_559452", num := "82", id := "SV_559452/82", status := .inForce, subs := [] }
end EsLawNational.SV_559452

namespace EsLawNational.SV_559636
def bindex : BucketIndex := {
  law := "SV_559636",
  title := "LEY GENERAL DE PREVENCION DE RIESGOS EN LOS LUGARES DE TRABAJO",
  buckets := [(0, ["22", "44", "66", "88"]), (1, ["23", "45", "67", "89"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (23, ["90"]), (25, ["70"]), (26, ["71"]), (27, ["50", "72"]), (28, ["51", "73"]), (29, ["30", "52", "74"]), (30, ["31", "53", "75"]), (31, ["10", "32", "54", "76"]), (32, ["11", "33", "55", "77"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8", "80"]), (57, ["9", "81"]), (58, ["60", "82"]), (59, ["61", "83"]), (60, ["40", "62", "84"]), (61, ["41", "63", "85"]), (62, ["20", "42", "64", "86"]), (63, ["21", "43", "65", "87"])]
}
def art_1 : Art := { law := "SV_559636", num := "1", id := "SV_559636/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_559636", num := "2", id := "SV_559636/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_559636", num := "3", id := "SV_559636/3", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_4 : Art := { law := "SV_559636", num := "4", id := "SV_559636/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_559636", num := "5", id := "SV_559636/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_559636", num := "6", id := "SV_559636/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_559636", num := "7", id := "SV_559636/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_559636", num := "8", id := "SV_559636/8", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce)] }
def art_9 : Art := { law := "SV_559636", num := "9", id := "SV_559636/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_559636", num := "10", id := "SV_559636/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_559636", num := "11", id := "SV_559636/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_559636", num := "12", id := "SV_559636/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_559636", num := "13", id := "SV_559636/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_559636", num := "14", id := "SV_559636/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_15 : Art := { law := "SV_559636", num := "15", id := "SV_559636/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_559636", num := "16", id := "SV_559636/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_559636", num := "17", id := "SV_559636/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_18 : Art := { law := "SV_559636", num := "18", id := "SV_559636/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_559636", num := "19", id := "SV_559636/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_559636", num := "20", id := "SV_559636/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_559636", num := "21", id := "SV_559636/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_559636", num := "22", id := "SV_559636/22", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce)] }
def art_23 : Art := { law := "SV_559636", num := "23", id := "SV_559636/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_559636", num := "24", id := "SV_559636/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_559636", num := "25", id := "SV_559636/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_559636", num := "26", id := "SV_559636/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_559636", num := "27", id := "SV_559636/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_559636", num := "28", id := "SV_559636/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_559636", num := "29", id := "SV_559636/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_559636", num := "30", id := "SV_559636/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_559636", num := "31", id := "SV_559636/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_559636", num := "32", id := "SV_559636/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_559636", num := "33", id := "SV_559636/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_559636", num := "34", id := "SV_559636/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_559636", num := "35", id := "SV_559636/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_559636", num := "36", id := "SV_559636/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_559636", num := "37", id := "SV_559636/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_559636", num := "38", id := "SV_559636/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_559636", num := "39", id := "SV_559636/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_559636", num := "40", id := "SV_559636/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_559636", num := "41", id := "SV_559636/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_559636", num := "42", id := "SV_559636/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_559636", num := "43", id := "SV_559636/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_559636", num := "44", id := "SV_559636/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_559636", num := "45", id := "SV_559636/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "SV_559636", num := "46", id := "SV_559636/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_559636", num := "47", id := "SV_559636/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_559636", num := "48", id := "SV_559636/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_559636", num := "49", id := "SV_559636/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_559636", num := "50", id := "SV_559636/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_559636", num := "51", id := "SV_559636/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_559636", num := "52", id := "SV_559636/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_559636", num := "53", id := "SV_559636/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_559636", num := "54", id := "SV_559636/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_559636", num := "55", id := "SV_559636/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "SV_559636", num := "56", id := "SV_559636/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_559636", num := "57", id := "SV_559636/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_559636", num := "58", id := "SV_559636/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_559636", num := "59", id := "SV_559636/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_559636", num := "60", id := "SV_559636/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_559636", num := "61", id := "SV_559636/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "SV_559636", num := "62", id := "SV_559636/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "SV_559636", num := "63", id := "SV_559636/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_559636", num := "64", id := "SV_559636/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_559636", num := "65", id := "SV_559636/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_559636", num := "66", id := "SV_559636/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "SV_559636", num := "67", id := "SV_559636/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_559636", num := "68", id := "SV_559636/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_559636", num := "69", id := "SV_559636/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "SV_559636", num := "70", id := "SV_559636/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "SV_559636", num := "71", id := "SV_559636/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "SV_559636", num := "72", id := "SV_559636/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "SV_559636", num := "73", id := "SV_559636/73", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce)] }
def art_74 : Art := { law := "SV_559636", num := "74", id := "SV_559636/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "SV_559636", num := "75", id := "SV_559636/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_559636", num := "76", id := "SV_559636/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_559636", num := "77", id := "SV_559636/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_559636", num := "78", id := "SV_559636/78", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce)] }
def art_79 : Art := { law := "SV_559636", num := "79", id := "SV_559636/79", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce), ("num:15", .inForce), ("num:16", .inForce), ("num:17", .inForce), ("num:18", .inForce), ("num:19", .inForce), ("num:20", .inForce), ("num:21", .inForce), ("num:22", .inForce), ("num:23", .inForce)] }
def art_80 : Art := { law := "SV_559636", num := "80", id := "SV_559636/80", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("num:6", .inForce), ("num:7", .inForce), ("num:8", .inForce), ("num:9", .inForce), ("num:10", .inForce), ("num:11", .inForce), ("num:12", .inForce), ("num:13", .inForce), ("num:14", .inForce), ("num:15", .inForce), ("num:16", .inForce), ("num:17", .inForce)] }
def art_81 : Art := { law := "SV_559636", num := "81", id := "SV_559636/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_559636", num := "82", id := "SV_559636/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "SV_559636", num := "83", id := "SV_559636/83", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_84 : Art := { law := "SV_559636", num := "84", id := "SV_559636/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "SV_559636", num := "85", id := "SV_559636/85", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce)] }
def art_86 : Art := { law := "SV_559636", num := "86", id := "SV_559636/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "SV_559636", num := "87", id := "SV_559636/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "SV_559636", num := "88", id := "SV_559636/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "SV_559636", num := "89", id := "SV_559636/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "SV_559636", num := "90", id := "SV_559636/90", status := .inForce, subs := [] }
end EsLawNational.SV_559636

namespace EsLawNational.SV_559684
def bindex : BucketIndex := {
  law := "SV_559684",
  title := "LEY PARA LA COMPLEMENTACION ALIMENTARIA PARA LOS TRABAJADORES AGROPECUARIOS",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (4, ["26"]), (5, ["27"]), (6, ["28"]), (7, ["29"]), (29, ["30"]), (30, ["31"]), (31, ["10", "32"]), (32, ["11", "33"]), (33, ["12", "34"]), (34, ["13", "35"]), (35, ["14", "36"]), (36, ["15", "37"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (60, ["40"]), (61, ["41"]), (62, ["20", "42"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_559684", num := "1", id := "SV_559684/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_559684", num := "2", id := "SV_559684/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_559684", num := "3", id := "SV_559684/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_559684", num := "4", id := "SV_559684/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_559684", num := "5", id := "SV_559684/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_6 : Art := { law := "SV_559684", num := "6", id := "SV_559684/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_559684", num := "7", id := "SV_559684/7", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_8 : Art := { law := "SV_559684", num := "8", id := "SV_559684/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_559684", num := "9", id := "SV_559684/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_559684", num := "10", id := "SV_559684/10", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_11 : Art := { law := "SV_559684", num := "11", id := "SV_559684/11", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_12 : Art := { law := "SV_559684", num := "12", id := "SV_559684/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_559684", num := "13", id := "SV_559684/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_559684", num := "14", id := "SV_559684/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_559684", num := "15", id := "SV_559684/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_559684", num := "16", id := "SV_559684/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_17 : Art := { law := "SV_559684", num := "17", id := "SV_559684/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_559684", num := "18", id := "SV_559684/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_19 : Art := { law := "SV_559684", num := "19", id := "SV_559684/19", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_20 : Art := { law := "SV_559684", num := "20", id := "SV_559684/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_559684", num := "21", id := "SV_559684/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_559684", num := "22", id := "SV_559684/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_23 : Art := { law := "SV_559684", num := "23", id := "SV_559684/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_559684", num := "24", id := "SV_559684/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_559684", num := "25", id := "SV_559684/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_559684", num := "26", id := "SV_559684/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_559684", num := "27", id := "SV_559684/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_559684", num := "28", id := "SV_559684/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_559684", num := "29", id := "SV_559684/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_559684", num := "30", id := "SV_559684/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_559684", num := "31", id := "SV_559684/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_559684", num := "32", id := "SV_559684/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "SV_559684", num := "33", id := "SV_559684/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_559684", num := "34", id := "SV_559684/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_559684", num := "35", id := "SV_559684/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_559684", num := "36", id := "SV_559684/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_559684", num := "37", id := "SV_559684/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_559684", num := "38", id := "SV_559684/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_559684", num := "39", id := "SV_559684/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_559684", num := "40", id := "SV_559684/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_559684", num := "41", id := "SV_559684/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_559684", num := "42", id := "SV_559684/42", status := .inForce, subs := [] }
end EsLawNational.SV_559684

namespace EsLawNational.SV_559715
def bindex : BucketIndex := {
  law := "SV_559715",
  title := "LEY SOBRE SEGURIDAD E HIGIENE DEL TRABAJO",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (4, ["26"]), (5, ["27"]), (6, ["28"]), (7, ["29"]), (29, ["30"]), (31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_559715", num := "1", id := "SV_559715/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_559715", num := "2", id := "SV_559715/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_559715", num := "3", id := "SV_559715/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_4 : Art := { law := "SV_559715", num := "4", id := "SV_559715/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_559715", num := "5", id := "SV_559715/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_6 : Art := { law := "SV_559715", num := "6", id := "SV_559715/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_559715", num := "7", id := "SV_559715/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_8 : Art := { law := "SV_559715", num := "8", id := "SV_559715/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_9 : Art := { law := "SV_559715", num := "9", id := "SV_559715/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_10 : Art := { law := "SV_559715", num := "10", id := "SV_559715/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_559715", num := "11", id := "SV_559715/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_559715", num := "12", id := "SV_559715/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_559715", num := "13", id := "SV_559715/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_14 : Art := { law := "SV_559715", num := "14", id := "SV_559715/14", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_15 : Art := { law := "SV_559715", num := "15", id := "SV_559715/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_559715", num := "16", id := "SV_559715/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_559715", num := "17", id := "SV_559715/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_559715", num := "18", id := "SV_559715/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_559715", num := "19", id := "SV_559715/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_559715", num := "20", id := "SV_559715/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_559715", num := "21", id := "SV_559715/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_559715", num := "22", id := "SV_559715/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_559715", num := "23", id := "SV_559715/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_559715", num := "24", id := "SV_559715/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_559715", num := "25", id := "SV_559715/25", status := .inForce, subs := [] }
def art_26 : Art := { law := "SV_559715", num := "26", id := "SV_559715/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "SV_559715", num := "27", id := "SV_559715/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "SV_559715", num := "28", id := "SV_559715/28", status := .inForce, subs := [] }
def art_29 : Art := { law := "SV_559715", num := "29", id := "SV_559715/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_559715", num := "30", id := "SV_559715/30", status := .inForce, subs := [] }
end EsLawNational.SV_559715

namespace EsLawNational.SV_626098
def bindex : BucketIndex := {
  law := "SV_626098",
  title := "LEY DE INCENTIVO PARA LA CREACION DEL PRIMER EMPLEO DE LAS PERSONAS JOVENES EN EL SECTOR PRIVADO",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6", "24-A"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_626098", num := "1", id := "SV_626098/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_626098", num := "2", id := "SV_626098/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_626098", num := "3", id := "SV_626098/3", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_4 : Art := { law := "SV_626098", num := "4", id := "SV_626098/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_626098", num := "5", id := "SV_626098/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_6 : Art := { law := "SV_626098", num := "6", id := "SV_626098/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_626098", num := "7", id := "SV_626098/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_626098", num := "8", id := "SV_626098/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_9 : Art := { law := "SV_626098", num := "9", id := "SV_626098/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_626098", num := "10", id := "SV_626098/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_626098", num := "11", id := "SV_626098/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_626098", num := "12", id := "SV_626098/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_626098", num := "13", id := "SV_626098/13", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_14 : Art := { law := "SV_626098", num := "14", id := "SV_626098/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_626098", num := "15", id := "SV_626098/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_626098", num := "16", id := "SV_626098/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_626098", num := "17", id := "SV_626098/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_626098", num := "18", id := "SV_626098/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_626098", num := "19", id := "SV_626098/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_626098", num := "20", id := "SV_626098/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_626098", num := "21", id := "SV_626098/21", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_22 : Art := { law := "SV_626098", num := "22", id := "SV_626098/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_626098", num := "23", id := "SV_626098/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_626098", num := "24", id := "SV_626098/24", status := .inForce, subs := [] }
def art_24_A : Art := { law := "SV_626098", num := "24-A", id := "SV_626098/24-A", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_626098", num := "25", id := "SV_626098/25", status := .inForce, subs := [] }
end EsLawNational.SV_626098

namespace EsLawNational.SV_673780
def bindex : BucketIndex := {
  law := "SV_673780",
  title := "LEY REGULADORA DE LA PRESTACION ECONOMICA POR RENUNCIA VOLUNTARIA",
  buckets := [(31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"])]
}
def art_1 : Art := { law := "SV_673780", num := "1", id := "SV_673780/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_673780", num := "2", id := "SV_673780/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_673780", num := "3", id := "SV_673780/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_673780", num := "4", id := "SV_673780/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_673780", num := "5", id := "SV_673780/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_673780", num := "6", id := "SV_673780/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_673780", num := "7", id := "SV_673780/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_673780", num := "8", id := "SV_673780/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_673780", num := "9", id := "SV_673780/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_673780", num := "10", id := "SV_673780/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_673780", num := "11", id := "SV_673780/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_673780", num := "12", id := "SV_673780/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_673780", num := "13", id := "SV_673780/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_673780", num := "14", id := "SV_673780/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_673780", num := "15", id := "SV_673780/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_673780", num := "16", id := "SV_673780/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_673780", num := "17", id := "SV_673780/17", status := .inForce, subs := [] }
end EsLawNational.SV_673780

namespace EsLawNational.SV_828780
def bindex : BucketIndex := {
  law := "SV_828780",
  title := "LEY ESPECIAL REGULADORA PARA LA CONTRATACION Y COLOCACION DE LA GENTE DE MAR EN BUQUES DE BANDERA EX",
  buckets := [(0, ["22"]), (31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_828780", num := "1", id := "SV_828780/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_828780", num := "2", id := "SV_828780/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_828780", num := "3", id := "SV_828780/3", status := .inForce, subs := [("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_4 : Art := { law := "SV_828780", num := "4", id := "SV_828780/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_5 : Art := { law := "SV_828780", num := "5", id := "SV_828780/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_828780", num := "6", id := "SV_828780/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_7 : Art := { law := "SV_828780", num := "7", id := "SV_828780/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_828780", num := "8", id := "SV_828780/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "SV_828780", num := "9", id := "SV_828780/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_828780", num := "10", id := "SV_828780/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce)] }
def art_11 : Art := { law := "SV_828780", num := "11", id := "SV_828780/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_828780", num := "12", id := "SV_828780/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_828780", num := "13", id := "SV_828780/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_828780", num := "14", id := "SV_828780/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_828780", num := "15", id := "SV_828780/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_828780", num := "16", id := "SV_828780/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_828780", num := "17", id := "SV_828780/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_828780", num := "18", id := "SV_828780/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_828780", num := "19", id := "SV_828780/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_828780", num := "20", id := "SV_828780/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_828780", num := "21", id := "SV_828780/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_828780", num := "22", id := "SV_828780/22", status := .inForce, subs := [] }
end EsLawNational.SV_828780

namespace EsLawNational.SV_908193
def bindex : BucketIndex := {
  law := "SV_908193",
  title := "LEY DE REGULACION DEL TELETRABAJO",
  buckets := [(0, ["22"]), (1, ["23"]), (2, ["24"]), (3, ["25"]), (31, ["10"]), (32, ["11"]), (33, ["12"]), (34, ["13"]), (35, ["14"]), (36, ["15"]), (37, ["16"]), (38, ["17"]), (39, ["18"]), (40, ["19"]), (49, ["1"]), (50, ["2"]), (51, ["3"]), (52, ["4"]), (53, ["5"]), (54, ["6"]), (55, ["7"]), (56, ["8"]), (57, ["9"]), (62, ["20"]), (63, ["21"])]
}
def art_1 : Art := { law := "SV_908193", num := "1", id := "SV_908193/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_908193", num := "2", id := "SV_908193/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_908193", num := "3", id := "SV_908193/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_908193", num := "4", id := "SV_908193/4", status := .inForce, subs := [] }
def art_5 : Art := { law := "SV_908193", num := "5", id := "SV_908193/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_6 : Art := { law := "SV_908193", num := "6", id := "SV_908193/6", status := .inForce, subs := [] }
def art_7 : Art := { law := "SV_908193", num := "7", id := "SV_908193/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "SV_908193", num := "8", id := "SV_908193/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_9 : Art := { law := "SV_908193", num := "9", id := "SV_908193/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:i", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_10 : Art := { law := "SV_908193", num := "10", id := "SV_908193/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_11 : Art := { law := "SV_908193", num := "11", id := "SV_908193/11", status := .inForce, subs := [] }
def art_12 : Art := { law := "SV_908193", num := "12", id := "SV_908193/12", status := .inForce, subs := [] }
def art_13 : Art := { law := "SV_908193", num := "13", id := "SV_908193/13", status := .inForce, subs := [] }
def art_14 : Art := { law := "SV_908193", num := "14", id := "SV_908193/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "SV_908193", num := "15", id := "SV_908193/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "SV_908193", num := "16", id := "SV_908193/16", status := .inForce, subs := [] }
def art_17 : Art := { law := "SV_908193", num := "17", id := "SV_908193/17", status := .inForce, subs := [] }
def art_18 : Art := { law := "SV_908193", num := "18", id := "SV_908193/18", status := .inForce, subs := [] }
def art_19 : Art := { law := "SV_908193", num := "19", id := "SV_908193/19", status := .inForce, subs := [] }
def art_20 : Art := { law := "SV_908193", num := "20", id := "SV_908193/20", status := .inForce, subs := [] }
def art_21 : Art := { law := "SV_908193", num := "21", id := "SV_908193/21", status := .inForce, subs := [] }
def art_22 : Art := { law := "SV_908193", num := "22", id := "SV_908193/22", status := .inForce, subs := [] }
def art_23 : Art := { law := "SV_908193", num := "23", id := "SV_908193/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "SV_908193", num := "24", id := "SV_908193/24", status := .inForce, subs := [] }
def art_25 : Art := { law := "SV_908193", num := "25", id := "SV_908193/25", status := .inForce, subs := [] }
end EsLawNational.SV_908193

namespace EsLawNational.SV_916963
def bindex : BucketIndex := {
  law := "SV_916963",
  title := "LEY ESPECIAL DE INCLUSION DE LAS PERSONAS CON DISCAPACIDAD",
  buckets := [(0, ["22", "44", "66", "88"]), (1, ["23", "45", "67", "89"]), (2, ["24", "46", "68"]), (3, ["25", "47", "69"]), (4, ["26", "48"]), (5, ["27", "49"]), (6, ["28"]), (7, ["29"]), (14, ["130"]), (15, ["131"]), (16, ["110", "132"]), (17, ["111", "133"]), (18, ["112", "134"]), (19, ["113", "135"]), (20, ["114", "136"]), (21, ["115", "137"]), (22, ["116"]), (23, ["90", "117"]), (24, ["91", "118"]), (25, ["70", "92", "119"]), (26, ["71", "93"]), (27, ["50", "72", "94"]), (28, ["51", "73", "95"]), (29, ["30", "52", "74", "96"]), (30, ["31", "53", "75", "97"]), (31, ["10", "32", "54", "76", "98"]), (32, ["11", "33", "55", "77", "99"]), (33, ["12", "34", "56", "78"]), (34, ["13", "35", "57", "79"]), (35, ["14", "36", "58"]), (36, ["15", "37", "59"]), (37, ["16", "38"]), (38, ["17", "39"]), (39, ["18"]), (40, ["19"]), (47, ["120"]), (48, ["121"]), (49, ["1", "100", "122"]), (50, ["2", "101", "123"]), (51, ["3", "102", "124"]), (52, ["4", "103", "125"]), (53, ["5", "104", "126"]), (54, ["6", "105", "127"]), (55, ["7", "106", "128"]), (56, ["8", "80", "107", "129"]), (57, ["9", "81", "108"]), (58, ["60", "82", "109"]), (59, ["61", "83"]), (60, ["40", "62", "84"]), (61, ["41", "63", "85"]), (62, ["20", "42", "64", "86"]), (63, ["21", "43", "65", "87"])]
}
def art_1 : Art := { law := "SV_916963", num := "1", id := "SV_916963/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "SV_916963", num := "2", id := "SV_916963/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "SV_916963", num := "3", id := "SV_916963/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "SV_916963", num := "4", id := "SV_916963/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce)] }
def art_5 : Art := { law := "SV_916963", num := "5", id := "SV_916963/5", status := .inForce, subs := [] }
def art_6 : Art := { law := "SV_916963", num := "6", id := "SV_916963/6", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_7 : Art := { law := "SV_916963", num := "7", id := "SV_916963/7", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_8 : Art := { law := "SV_916963", num := "8", id := "SV_916963/8", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_9 : Art := { law := "SV_916963", num := "9", id := "SV_916963/9", status := .inForce, subs := [] }
def art_10 : Art := { law := "SV_916963", num := "10", id := "SV_916963/10", status := .inForce, subs := [] }
def art_11 : Art := { law := "SV_916963", num := "11", id := "SV_916963/11", status := .derogated, subs := [] }
def art_12 : Art := { law := "SV_916963", num := "12", id := "SV_916963/12", status := .derogated, subs := [] }
def art_13 : Art := { law := "SV_916963", num := "13", id := "SV_916963/13", status := .derogated, subs := [] }
def art_14 : Art := { law := "SV_916963", num := "14", id := "SV_916963/14", status := .derogated, subs := [] }
def art_15 : Art := { law := "SV_916963", num := "15", id := "SV_916963/15", status := .derogated, subs := [] }
def art_16 : Art := { law := "SV_916963", num := "16", id := "SV_916963/16", status := .derogated, subs := [] }
def art_17 : Art := { law := "SV_916963", num := "17", id := "SV_916963/17", status := .derogated, subs := [] }
def art_18 : Art := { law := "SV_916963", num := "18", id := "SV_916963/18", status := .derogated, subs := [] }
def art_19 : Art := { law := "SV_916963", num := "19", id := "SV_916963/19", status := .derogated, subs := [] }
def art_20 : Art := { law := "SV_916963", num := "20", id := "SV_916963/20", status := .derogated, subs := [] }
def art_21 : Art := { law := "SV_916963", num := "21", id := "SV_916963/21", status := .derogated, subs := [] }
def art_22 : Art := { law := "SV_916963", num := "22", id := "SV_916963/22", status := .derogated, subs := [] }
def art_23 : Art := { law := "SV_916963", num := "23", id := "SV_916963/23", status := .derogated, subs := [] }
def art_24 : Art := { law := "SV_916963", num := "24", id := "SV_916963/24", status := .derogated, subs := [] }
def art_25 : Art := { law := "SV_916963", num := "25", id := "SV_916963/25", status := .derogated, subs := [] }
def art_26 : Art := { law := "SV_916963", num := "26", id := "SV_916963/26", status := .derogated, subs := [] }
def art_27 : Art := { law := "SV_916963", num := "27", id := "SV_916963/27", status := .derogated, subs := [] }
def art_28 : Art := { law := "SV_916963", num := "28", id := "SV_916963/28", status := .derogated, subs := [] }
def art_29 : Art := { law := "SV_916963", num := "29", id := "SV_916963/29", status := .inForce, subs := [] }
def art_30 : Art := { law := "SV_916963", num := "30", id := "SV_916963/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "SV_916963", num := "31", id := "SV_916963/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "SV_916963", num := "32", id := "SV_916963/32", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_33 : Art := { law := "SV_916963", num := "33", id := "SV_916963/33", status := .inForce, subs := [] }
def art_34 : Art := { law := "SV_916963", num := "34", id := "SV_916963/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "SV_916963", num := "35", id := "SV_916963/35", status := .inForce, subs := [] }
def art_36 : Art := { law := "SV_916963", num := "36", id := "SV_916963/36", status := .inForce, subs := [] }
def art_37 : Art := { law := "SV_916963", num := "37", id := "SV_916963/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "SV_916963", num := "38", id := "SV_916963/38", status := .inForce, subs := [] }
def art_39 : Art := { law := "SV_916963", num := "39", id := "SV_916963/39", status := .inForce, subs := [] }
def art_40 : Art := { law := "SV_916963", num := "40", id := "SV_916963/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "SV_916963", num := "41", id := "SV_916963/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "SV_916963", num := "42", id := "SV_916963/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "SV_916963", num := "43", id := "SV_916963/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "SV_916963", num := "44", id := "SV_916963/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "SV_916963", num := "45", id := "SV_916963/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "SV_916963", num := "46", id := "SV_916963/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "SV_916963", num := "47", id := "SV_916963/47", status := .inForce, subs := [] }
def art_48 : Art := { law := "SV_916963", num := "48", id := "SV_916963/48", status := .inForce, subs := [] }
def art_49 : Art := { law := "SV_916963", num := "49", id := "SV_916963/49", status := .inForce, subs := [] }
def art_50 : Art := { law := "SV_916963", num := "50", id := "SV_916963/50", status := .inForce, subs := [] }
def art_51 : Art := { law := "SV_916963", num := "51", id := "SV_916963/51", status := .inForce, subs := [] }
def art_52 : Art := { law := "SV_916963", num := "52", id := "SV_916963/52", status := .inForce, subs := [] }
def art_53 : Art := { law := "SV_916963", num := "53", id := "SV_916963/53", status := .inForce, subs := [] }
def art_54 : Art := { law := "SV_916963", num := "54", id := "SV_916963/54", status := .inForce, subs := [] }
def art_55 : Art := { law := "SV_916963", num := "55", id := "SV_916963/55", status := .inForce, subs := [] }
def art_56 : Art := { law := "SV_916963", num := "56", id := "SV_916963/56", status := .inForce, subs := [] }
def art_57 : Art := { law := "SV_916963", num := "57", id := "SV_916963/57", status := .inForce, subs := [] }
def art_58 : Art := { law := "SV_916963", num := "58", id := "SV_916963/58", status := .inForce, subs := [] }
def art_59 : Art := { law := "SV_916963", num := "59", id := "SV_916963/59", status := .inForce, subs := [] }
def art_60 : Art := { law := "SV_916963", num := "60", id := "SV_916963/60", status := .inForce, subs := [] }
def art_61 : Art := { law := "SV_916963", num := "61", id := "SV_916963/61", status := .inForce, subs := [] }
def art_62 : Art := { law := "SV_916963", num := "62", id := "SV_916963/62", status := .inForce, subs := [] }
def art_63 : Art := { law := "SV_916963", num := "63", id := "SV_916963/63", status := .inForce, subs := [] }
def art_64 : Art := { law := "SV_916963", num := "64", id := "SV_916963/64", status := .inForce, subs := [] }
def art_65 : Art := { law := "SV_916963", num := "65", id := "SV_916963/65", status := .inForce, subs := [] }
def art_66 : Art := { law := "SV_916963", num := "66", id := "SV_916963/66", status := .inForce, subs := [] }
def art_67 : Art := { law := "SV_916963", num := "67", id := "SV_916963/67", status := .inForce, subs := [] }
def art_68 : Art := { law := "SV_916963", num := "68", id := "SV_916963/68", status := .inForce, subs := [] }
def art_69 : Art := { law := "SV_916963", num := "69", id := "SV_916963/69", status := .inForce, subs := [] }
def art_70 : Art := { law := "SV_916963", num := "70", id := "SV_916963/70", status := .inForce, subs := [] }
def art_71 : Art := { law := "SV_916963", num := "71", id := "SV_916963/71", status := .inForce, subs := [] }
def art_72 : Art := { law := "SV_916963", num := "72", id := "SV_916963/72", status := .inForce, subs := [] }
def art_73 : Art := { law := "SV_916963", num := "73", id := "SV_916963/73", status := .inForce, subs := [] }
def art_74 : Art := { law := "SV_916963", num := "74", id := "SV_916963/74", status := .inForce, subs := [] }
def art_75 : Art := { law := "SV_916963", num := "75", id := "SV_916963/75", status := .inForce, subs := [] }
def art_76 : Art := { law := "SV_916963", num := "76", id := "SV_916963/76", status := .inForce, subs := [] }
def art_77 : Art := { law := "SV_916963", num := "77", id := "SV_916963/77", status := .inForce, subs := [] }
def art_78 : Art := { law := "SV_916963", num := "78", id := "SV_916963/78", status := .inForce, subs := [] }
def art_79 : Art := { law := "SV_916963", num := "79", id := "SV_916963/79", status := .inForce, subs := [] }
def art_80 : Art := { law := "SV_916963", num := "80", id := "SV_916963/80", status := .inForce, subs := [] }
def art_81 : Art := { law := "SV_916963", num := "81", id := "SV_916963/81", status := .inForce, subs := [] }
def art_82 : Art := { law := "SV_916963", num := "82", id := "SV_916963/82", status := .inForce, subs := [] }
def art_83 : Art := { law := "SV_916963", num := "83", id := "SV_916963/83", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_84 : Art := { law := "SV_916963", num := "84", id := "SV_916963/84", status := .inForce, subs := [] }
def art_85 : Art := { law := "SV_916963", num := "85", id := "SV_916963/85", status := .inForce, subs := [] }
def art_86 : Art := { law := "SV_916963", num := "86", id := "SV_916963/86", status := .inForce, subs := [] }
def art_87 : Art := { law := "SV_916963", num := "87", id := "SV_916963/87", status := .inForce, subs := [] }
def art_88 : Art := { law := "SV_916963", num := "88", id := "SV_916963/88", status := .inForce, subs := [] }
def art_89 : Art := { law := "SV_916963", num := "89", id := "SV_916963/89", status := .inForce, subs := [] }
def art_90 : Art := { law := "SV_916963", num := "90", id := "SV_916963/90", status := .inForce, subs := [] }
def art_91 : Art := { law := "SV_916963", num := "91", id := "SV_916963/91", status := .inForce, subs := [] }
def art_92 : Art := { law := "SV_916963", num := "92", id := "SV_916963/92", status := .inForce, subs := [] }
def art_93 : Art := { law := "SV_916963", num := "93", id := "SV_916963/93", status := .inForce, subs := [] }
def art_94 : Art := { law := "SV_916963", num := "94", id := "SV_916963/94", status := .inForce, subs := [] }
def art_95 : Art := { law := "SV_916963", num := "95", id := "SV_916963/95", status := .inForce, subs := [] }
def art_96 : Art := { law := "SV_916963", num := "96", id := "SV_916963/96", status := .inForce, subs := [] }
def art_97 : Art := { law := "SV_916963", num := "97", id := "SV_916963/97", status := .inForce, subs := [] }
def art_98 : Art := { law := "SV_916963", num := "98", id := "SV_916963/98", status := .inForce, subs := [] }
def art_99 : Art := { law := "SV_916963", num := "99", id := "SV_916963/99", status := .inForce, subs := [] }
def art_100 : Art := { law := "SV_916963", num := "100", id := "SV_916963/100", status := .inForce, subs := [] }
def art_101 : Art := { law := "SV_916963", num := "101", id := "SV_916963/101", status := .inForce, subs := [] }
def art_102 : Art := { law := "SV_916963", num := "102", id := "SV_916963/102", status := .inForce, subs := [] }
def art_103 : Art := { law := "SV_916963", num := "103", id := "SV_916963/103", status := .derogated, subs := [] }
def art_104 : Art := { law := "SV_916963", num := "104", id := "SV_916963/104", status := .derogated, subs := [] }
def art_105 : Art := { law := "SV_916963", num := "105", id := "SV_916963/105", status := .derogated, subs := [] }
def art_106 : Art := { law := "SV_916963", num := "106", id := "SV_916963/106", status := .derogated, subs := [] }
def art_107 : Art := { law := "SV_916963", num := "107", id := "SV_916963/107", status := .derogated, subs := [] }
def art_108 : Art := { law := "SV_916963", num := "108", id := "SV_916963/108", status := .inForce, subs := [] }
def art_109 : Art := { law := "SV_916963", num := "109", id := "SV_916963/109", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_110 : Art := { law := "SV_916963", num := "110", id := "SV_916963/110", status := .inForce, subs := [] }
def art_111 : Art := { law := "SV_916963", num := "111", id := "SV_916963/111", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_112 : Art := { law := "SV_916963", num := "112", id := "SV_916963/112", status := .inForce, subs := [] }
def art_113 : Art := { law := "SV_916963", num := "113", id := "SV_916963/113", status := .inForce, subs := [] }
def art_114 : Art := { law := "SV_916963", num := "114", id := "SV_916963/114", status := .inForce, subs := [] }
def art_115 : Art := { law := "SV_916963", num := "115", id := "SV_916963/115", status := .inForce, subs := [] }
def art_116 : Art := { law := "SV_916963", num := "116", id := "SV_916963/116", status := .inForce, subs := [] }
def art_117 : Art := { law := "SV_916963", num := "117", id := "SV_916963/117", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_118 : Art := { law := "SV_916963", num := "118", id := "SV_916963/118", status := .inForce, subs := [] }
def art_119 : Art := { law := "SV_916963", num := "119", id := "SV_916963/119", status := .inForce, subs := [] }
def art_120 : Art := { law := "SV_916963", num := "120", id := "SV_916963/120", status := .inForce, subs := [] }
def art_121 : Art := { law := "SV_916963", num := "121", id := "SV_916963/121", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_122 : Art := { law := "SV_916963", num := "122", id := "SV_916963/122", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce)] }
def art_123 : Art := { law := "SV_916963", num := "123", id := "SV_916963/123", status := .inForce, subs := [] }
def art_124 : Art := { law := "SV_916963", num := "124", id := "SV_916963/124", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_125 : Art := { law := "SV_916963", num := "125", id := "SV_916963/125", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_126 : Art := { law := "SV_916963", num := "126", id := "SV_916963/126", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_127 : Art := { law := "SV_916963", num := "127", id := "SV_916963/127", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce)] }
def art_128 : Art := { law := "SV_916963", num := "128", id := "SV_916963/128", status := .inForce, subs := [] }
def art_129 : Art := { law := "SV_916963", num := "129", id := "SV_916963/129", status := .inForce, subs := [] }
def art_130 : Art := { law := "SV_916963", num := "130", id := "SV_916963/130", status := .inForce, subs := [] }
def art_131 : Art := { law := "SV_916963", num := "131", id := "SV_916963/131", status := .inForce, subs := [] }
def art_132 : Art := { law := "SV_916963", num := "132", id := "SV_916963/132", status := .inForce, subs := [] }
def art_133 : Art := { law := "SV_916963", num := "133", id := "SV_916963/133", status := .inForce, subs := [] }
def art_134 : Art := { law := "SV_916963", num := "134", id := "SV_916963/134", status := .inForce, subs := [] }
def art_135 : Art := { law := "SV_916963", num := "135", id := "SV_916963/135", status := .inForce, subs := [] }
def art_136 : Art := { law := "SV_916963", num := "136", id := "SV_916963/136", status := .inForce, subs := [] }
def art_137 : Art := { law := "SV_916963", num := "137", id := "SV_916963/137", status := .inForce, subs := [] }
end EsLawNational.SV_916963
