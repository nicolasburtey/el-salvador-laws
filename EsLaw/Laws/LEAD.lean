import EsLaw.Kernel.Basic

/-! # Ley de Emision de Activos Digitales (LEAD) — D.L. No. 643 (2023) -/

namespace EsLaw.LEAD

def index : LawIndex := {
  law := "LEAD",
  title := "Ley de Activos Digitales",
  nums := ["1", "2", "3", "4", "5", "6", "6-A", "6-B", "7", "8", "9", "10", "11", "12", "13", "13-A", "13-B", "14", "15", "16", "17", "18", "19", "19-A", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47"]
}

def art_1 : Art := { law := "LEAD", num := "1", id := "LEAD/1", status := .inForce, subs := [] }
def art_2 : Art := { law := "LEAD", num := "2", id := "LEAD/2", status := .inForce, subs := [] }
def art_3 : Art := { law := "LEAD", num := "3", id := "LEAD/3", status := .inForce, subs := [] }
def art_4 : Art := { law := "LEAD", num := "4", id := "LEAD/4", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_5 : Art := { law := "LEAD", num := "5", id := "LEAD/5", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("lit:w", .inForce), ("lit:x", .inForce), ("lit:y", .inForce), ("lit:z", .inForce)] }
def art_6 : Art := { law := "LEAD", num := "6", id := "LEAD/6", status := .inForce, subs := [] }
def art_6_A : Art := { law := "LEAD", num := "6-A", id := "LEAD/6-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_6_B : Art := { law := "LEAD", num := "6-B", id := "LEAD/6-B", status := .inForce, subs := [] }
def art_7 : Art := { law := "LEAD", num := "7", id := "LEAD/7", status := .inForce, subs := [] }
def art_8 : Art := { law := "LEAD", num := "8", id := "LEAD/8", status := .inForce, subs := [] }
def art_9 : Art := { law := "LEAD", num := "9", id := "LEAD/9", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce), ("lit:s", .inForce), ("lit:t", .inForce), ("lit:u", .inForce), ("lit:v", .inForce)] }
def art_10 : Art := { law := "LEAD", num := "10", id := "LEAD/10", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_11 : Art := { law := "LEAD", num := "11", id := "LEAD/11", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce)] }
def art_12 : Art := { law := "LEAD", num := "12", id := "LEAD/12", status := .inForce, subs := [("num:1", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("num:2", .inForce), ("lit:a", .inForce), ("lit:b", .inForce)] }
def art_13 : Art := { law := "LEAD", num := "13", id := "LEAD/13", status := .inForce, subs := [] }
def art_13_A : Art := { law := "LEAD", num := "13-A", id := "LEAD/13-A", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_13_B : Art := { law := "LEAD", num := "13-B", id := "LEAD/13-B", status := .inForce, subs := [] }
def art_14 : Art := { law := "LEAD", num := "14", id := "LEAD/14", status := .inForce, subs := [] }
def art_15 : Art := { law := "LEAD", num := "15", id := "LEAD/15", status := .inForce, subs := [] }
def art_16 : Art := { law := "LEAD", num := "16", id := "LEAD/16", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce)] }
def art_17 : Art := { law := "LEAD", num := "17", id := "LEAD/17", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce)] }
def art_18 : Art := { law := "LEAD", num := "18", id := "LEAD/18", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_19 : Art := { law := "LEAD", num := "19", id := "LEAD/19", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce)] }
def art_19_A : Art := { law := "LEAD", num := "19-A", id := "LEAD/19-A", status := .inForce, subs := [] }
def art_20 : Art := { law := "LEAD", num := "20", id := "LEAD/20", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_21 : Art := { law := "LEAD", num := "21", id := "LEAD/21", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce), ("lit:i", .inForce), ("lit:j", .inForce), ("lit:k", .inForce), ("lit:l", .inForce), ("lit:m", .inForce), ("lit:n", .inForce), ("lit:o", .inForce), ("lit:p", .inForce), ("lit:q", .inForce), ("lit:r", .inForce)] }
def art_22 : Art := { law := "LEAD", num := "22", id := "LEAD/22", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_23 : Art := { law := "LEAD", num := "23", id := "LEAD/23", status := .inForce, subs := [] }
def art_24 : Art := { law := "LEAD", num := "24", id := "LEAD/24", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce)] }
def art_25 : Art := { law := "LEAD", num := "25", id := "LEAD/25", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_26 : Art := { law := "LEAD", num := "26", id := "LEAD/26", status := .inForce, subs := [] }
def art_27 : Art := { law := "LEAD", num := "27", id := "LEAD/27", status := .inForce, subs := [] }
def art_28 : Art := { law := "LEAD", num := "28", id := "LEAD/28", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_29 : Art := { law := "LEAD", num := "29", id := "LEAD/29", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce)] }
def art_30 : Art := { law := "LEAD", num := "30", id := "LEAD/30", status := .inForce, subs := [] }
def art_31 : Art := { law := "LEAD", num := "31", id := "LEAD/31", status := .inForce, subs := [] }
def art_32 : Art := { law := "LEAD", num := "32", id := "LEAD/32", status := .inForce, subs := [] }
def art_33 : Art := { law := "LEAD", num := "33", id := "LEAD/33", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce), ("lit:f", .inForce), ("lit:g", .inForce), ("lit:h", .inForce)] }
def art_34 : Art := { law := "LEAD", num := "34", id := "LEAD/34", status := .inForce, subs := [] }
def art_35 : Art := { law := "LEAD", num := "35", id := "LEAD/35", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_36 : Art := { law := "LEAD", num := "36", id := "LEAD/36", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("lit:e", .inForce)] }
def art_37 : Art := { law := "LEAD", num := "37", id := "LEAD/37", status := .inForce, subs := [] }
def art_38 : Art := { law := "LEAD", num := "38", id := "LEAD/38", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("num:3", .inForce), ("num:4", .inForce), ("num:5", .inForce), ("lit:c", .inForce), ("lit:d", .inForce), ("num:1", .inForce), ("num:2", .inForce), ("lit:e", .inForce)] }
def art_39 : Art := { law := "LEAD", num := "39", id := "LEAD/39", status := .inForce, subs := [("lit:a", .inForce), ("lit:b", .inForce), ("lit:c", .inForce), ("lit:d", .inForce)] }
def art_40 : Art := { law := "LEAD", num := "40", id := "LEAD/40", status := .inForce, subs := [] }
def art_41 : Art := { law := "LEAD", num := "41", id := "LEAD/41", status := .inForce, subs := [] }
def art_42 : Art := { law := "LEAD", num := "42", id := "LEAD/42", status := .inForce, subs := [] }
def art_43 : Art := { law := "LEAD", num := "43", id := "LEAD/43", status := .inForce, subs := [] }
def art_44 : Art := { law := "LEAD", num := "44", id := "LEAD/44", status := .inForce, subs := [] }
def art_45 : Art := { law := "LEAD", num := "45", id := "LEAD/45", status := .inForce, subs := [] }
def art_46 : Art := { law := "LEAD", num := "46", id := "LEAD/46", status := .inForce, subs := [] }
def art_47 : Art := { law := "LEAD", num := "47", id := "LEAD/47", status := .inForce, subs := [] }

end EsLaw.LEAD
