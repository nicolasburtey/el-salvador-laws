import EsLaw.Kernel.Fault
import EsLaw.Structure

/-! # Outdated Institutional, Repealed-Law, and Pre-Dollarization References -/

namespace EsLaw.Faults.Outdated

def faults : List Fault := [
  {
    id := "es-74f3e61ac7e7",
    kind := .staleInstitution,
    site := { art := EsLaw.LAEVC.art_1, path := "", idx := none },
    words := "s de Corredores de Bolsa, “Casas”; a la Superintendencia de Valores, “Superintendencia”; y al Banco Central de Reserva de El Sa",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LAEVC/1 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-a4e6ba55f5f9",
    kind := .supersededLawRef,
    site := { art := EsLaw.LAFT.art_61, path := "", idx := none },
    words := "La presente ley deroga la Ley Contra el Lavado de Dinero y de Activos contenida en el Decreto Legislativo n.° 498, de fecha 2 de",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LAFT/61 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-c424c91f6020",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_1, path := "", idx := none },
    words := "do de Valores, en la Ley Orgánica de la Superintendencia de Valores y en la Ley de Saneamiento y Fortalecimiento de Bancos Come",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/1 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-e27560d1a2c1",
    kind := .supersededLawRef,
    site := { art := EsLaw.LB.art_1, path := "", idx := none },
    words := "entral de Reserva de El Salvador, en la Ley Orgánica de la Superintendencia del Sistema Financiero, en la Ley de Privatización de Bancos Comerciales y de las",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LB/1 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-1c68e04af187",
    kind := .supersededLawRef,
    site := { art := EsLaw.LB.art_1, path := "", idx := none },
    words := "en la Ley del Mercado de Valores, en la Ley Orgánica de la Superintendencia de Valores y en la Ley de Saneamiento y Fortalecimiento de Bancos Come",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LB/1 still refers to Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-29cc8fbd379d",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_24, path := "", idx := none },
    words := "al Artículo 3 de la Ley Orgánica de la Superintendencia de Valores les corresponda ser supervisadas por dicha Superintendencia",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/24 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-a8cc055c4c33",
    kind := .supersededLawRef,
    site := { art := EsLaw.LB.art_24, path := "", idx := none },
    words := "ades que de acuerdo al Artículo 3 de la Ley Orgánica de la Superintendencia de Valores les corresponda ser supervisadas por dicha Superintendencia",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LB/24 still refers to Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-64d4e5700e00",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_35, path := "", idx := none },
    words := "SERVAS DE CAPITAL Capital Social Mínimo colones.",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/35 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-fa83326d8b97",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_56, path := "", idx := none },
    words := "uenta de ahorro hasta la suma de veinte mil colones, solo podrán ser embargadas para hacer efectiva la obligaci",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/56 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-e8ab041e5b8c",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_133, path := "", idx := none },
    words := "Superintendencia, previa opinión de la Superintendencia de Valores y de la Superintendencia de Pensiones, podrá emitir las nor",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/133 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-09f3b74d9b2e",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_133, path := "", idx := none },
    words := "la Superintendencia de Valores y de la Superintendencia de Pensiones, podrá emitir las normas para facilitar la aplicación de es",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/133 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-40787c8dca6a",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_135, path := "", idx := none },
    words := "rintendencia del Sistema Financiero, la Superintendencia de Valores o la Superintendencia de Pensiones, en sus respectivas comp",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/135 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-c1a464d0c98a",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_135, path := "", idx := none },
    words := "ro, la Superintendencia de Valores o la Superintendencia de Pensiones, en sus respectivas competencias, de conformidad al procedi",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/135 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-66e82cba79d3",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_188, path := "", idx := none },
    words := "onadas con multas de hasta un millón de colones, de conformidad al procedimiento establecido en la Ley Orgá",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/188 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-57ea970bcd16",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_192, path := "", idx := none },
    words := "onados con multas de hasta un millón de colones, sin perjuicio de cancelar o suspender la promoción. Sanci",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/192 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-c3260509824b",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_193, path := "", idx := none },
    words := "ado con una multa de hasta un millón de colones sin perjuicio de que se proceda al cierre de las oficinas q",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/193 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-bcc0b6b70d8c",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_202, path := "", idx := none },
    words := "S CUYO VALOR NO EXCEDA DE CUATROCIENTOS MIL COLONES. (3) Los bancos no podrán tener en su cartera créditos, ava",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/202 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-1e513e6364dd",
    kind := .supersededLawRef,
    site := { art := EsLaw.LB.art_233, path := "", idx := none },
    words := "ro a que se refiere el Artículo 2 de la Ley Orgánica de la Superintendencia del Sistema Financiero y asimismo a los créditos que los bancos otorguen sobre los",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LB/233 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-25162b0415d6",
    kind := .staleInstitution,
    site := { art := EsLaw.LB.art_235, path := "", idx := none },
    words := "Registro Público Bursátil que lleva la Superintendencia de Valores. La Superintendencia podrá requerir otra calificación cuand",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LB/235 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-8fded97ef550",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_245, path := "", idx := none },
    words := "umentar su capital social pagado a cien millones de colones, debiendo cubrir por lo menos cada año una tercera parte de",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/245 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-0e6a02ed8389",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_252, path := "", idx := none },
    words := "Ley, mediante cinco cuotas de cincuenta millones de colones cada una, debiendo pagar la primera en el transcurso de los",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/252 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-0ed2dbeeede0",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LB.art_253, path := "", idx := none },
    words := "pleto, será como máximo, de dos y medio millones de colones. En caso que la Superintendencia requiera la decisión alter",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LB/253 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-f19fbc376dd0",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_2, path := "", idx := none },
    words := "S Y APORTACIONES EXCEDAN DE SEISCIENTOS MILLONES DE COLONES. b) LAS SOCIEDADES DE AHORRO Y CRÉDITO. c) LAS FEDERACI",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/2 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-4af6183b5409",
    kind := .supersededLawRef,
    site := { art := EsLaw.LBCSAC.art_3, path := "", idx := none },
    words := "on las disposiciones establecidas en la Ley Contra el Lavado de Dinero y de Activos. Denominaciones",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LBCSAC/3 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-eb89d98462cd",
    kind := .supersededLawRef,
    site := { art := EsLaw.LBCSAC.art_15, path := "", idx := none },
    words := "delitos conexos y los tipificados en la Ley Contra el Lavado de Dinero y de Activos; i) Quienes hayan sido sancionados administrativa o judic",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LBCSAC/15 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-13b1e46b0d38",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_16, path := "", idx := none },
    words := "esta Ley no podrá ser inferior a cinco millones de colones. El Consejo Directivo de la Superintendencia, cada dos años",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/16 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-680bc959d334",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_37, path := "", idx := none },
    words := "uenta de ahorro hasta la suma de veinte mil colones, solo podrán ser embargadas para hacer efectiva la obligaci",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/37 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-a1f106d5e3c4",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_103, path := "", idx := none },
    words := "epositantes hasta por cincuenta y cinco mil colones; e) Los saldos adeudados a todos los depositantes en exce",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/103 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-7fc204a57735",
    kind := .supersededLawRef,
    site := { art := EsLaw.LBCSAC.art_144, path := "", idx := none },
    words := "Sistema Financiero, a que se refiere la Ley Orgánica de la Superintendencia del Sistema Financiero, y a los créditos que las cooperativas otorguen sobre los q",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LBCSAC/144 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-e4a5be874947",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_150, path := "", idx := none },
    words := "STRAR UN CAPITAL MÍNIMO PAGADO DE CINCO MILLONES DE COLONES. LA PARTICIPACIÓN DE CADA AFILIADO EN EL CAPITAL SOCIAL DE",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/150 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-29bbe684ed0d",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LBCSAC.art_157, path := "", idx := none },
    words := "ial pagado será como mínimo veinticinco millones de colones; e) La relación entre fondo patrimonial y activos pondera",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LBCSAC/157 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-70d98e0b71a0",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LCCME.art_5, path := "", idx := none },
    words := "ión de las Casas de Cambio será de Cien Mil Colones pagado totalmente, no pudiéndose disminuir en ningún caso.",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LCCME/5 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-dab1887cdd94",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LCCME.art_21, path := "", idx := none },
    words := "a multa aplicable será de Un Mil a Cien Mil Colones para cada partícipe. Las anteriores multas se impondrán sin",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LCCME/21 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-45c4e5cebf92",
    kind := .supersededLawRef,
    site := { art := EsLaw.LFI.art_25, path := "", idx := none },
    words := "y, l) Cumplir con lo dispuesto en la Ley Contra el Lavado de Dinero y de Activos, para lo cual implementará procedimientos para verificar la",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LFI/25 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-908550e39d3a",
    kind := .supersededLawRef,
    site := { art := EsLaw.LFI.art_26, path := "", idx := none },
    words := "deberán cumplir con lo dispuesto en la Ley Contra el Lavado de Dinero y de Activos, para lo cual implementará procedimientos para verificar la",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LFI/26 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-72d1163d3e0c",
    kind := .supersededLawRef,
    site := { art := EsLaw.LFIF.art_2, path := "", idx := none },
    words := "bligados de acuerdo al artículo 2 de la Ley Contra el Lavado de Dinero y de Activos. Los bancos, los bancos cooperativos, y las sociedades de",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LFIF/2 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-8eb20948eeef",
    kind := .supersededLawRef,
    site := { art := EsLaw.LFIF.art_20_B, path := "", idx := none },
    words := "DE LAS OBLIGACIONES PROVENIENTES DE LA LEY CONTRA EL LAVADO DE DINERO Y DE ACTIVOS, SU REGLAMENTO, ASÍ COMO LA NORMATIVA DEL COMITÉ DE NORMAS",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LFIF/20-B still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-0d42e161baa3",
    kind := .supersededLawRef,
    site := { art := EsLaw.LMV.art_18, path := "", idx := none },
    words := "o establecido en el Capítulo VIII de la Ley Orgánica de la Superintendencia del Sistema Financiero, con las siguientes modificaciones: 1. El juicio se iniciar",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LMV/18 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-b3850f6396dc",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_22, path := "", idx := none },
    words := "ocial mínimo de dos millones quinientos mil colones, íntegramente suscrito y pagado, en efectivo cuando se trat",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/22 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-68d464b300e0",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_52, path := "", idx := none },
    words := "acción respectiva con un mínimo de cien mil colones, sin perjuicio de la responsabilidad penal. También le ser",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/52 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-bf1f6e19585e",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_56, path := "", idx := none },
    words := "n capital social mínimo de un millón de colones íntegramente suscrito y pagado, en efectivo cuando se trat",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/56 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-6d445c1e6412",
    kind := .supersededLawRef,
    site := { art := EsLaw.LMV.art_60_A, path := "", idx := none },
    words := "para dicho efecto lo establecido en la Ley contra el Lavado de Dinero y de Activos, especialmente en lo referente al conocimiento de los inver",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LMV/60-A still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-2a80ccbb35b1",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_63, path := "", idx := none },
    words := "onto inicial equivalente a un millón de colones y responderá única y exclusivamente por responsabilidades a",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/63 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-c15c00532004",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_74, path := "", idx := none },
    words := "n capital social mínimo de un millón de colones, íntegramente suscrito y pagado, en efectivo cuando se trat",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/74 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-1bb062541b39",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_88, path := "", idx := none },
    words := "un capital social mínimo de quinientos mil colones íntegramente suscrito y pagado en efectivo cuando se trate",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/88 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-c0af3509b095",
    kind := .supersededLawRef,
    site := { art := EsLaw.LMV.art_97, path := "", idx := none },
    words := "te lo dispuesto en el artículo 28 de la Ley Orgánica de la Superintendencia del Sistema Financiero, el valor así calculado aumentará el límite del presupuesto",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LMV/97 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-8206f766c865",
    kind := .supersededLawRef,
    site := { art := EsLaw.LMV.art_101, path := "", idx := none },
    words := "o establecido en el capítulo VIII de la Ley Orgánica de la Superintendencia del Sistema Financiero, con las modificaciones establecidas en el artículo 18 de e",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LMV/101 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-0a51148158d4",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_101, path := "", idx := none },
    words := "de éstas, con multa de hasta quinientos mil colones, de conformidad con el procedimiento establecido en el capí",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/101 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-d35fc71253cb",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_107, path := "", idx := none },
    words := "cción respectiva, con un mínimo de cien mil colones. a. Los que maliciosamente proporcionaren antecedentes fals",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/107 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-57d72470c3d8",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LMV.art_108, path := "", idx := none },
    words := "ufrirán multa de por lo menos cincuenta mil colones o de hasta dos veces el monto de la operación o transacción",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LMV/108 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-7e6cde954b6d",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LOBCR.art_44, path := "", idx := none },
    words := "por una cantidad no mayor de quinientos colones. Sin embargo, las oficinas fiscales y municipales deberán r",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LOBCR/44 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-b6caab1d31c1",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LOBCR.art_75, path := "", idx := none },
    words := "al Banco pagar cualquier obligación en colones o en moneda extranjera, por cuenta del Estado, Institucione",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LOBCR/75 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-6e986f775f66",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSGR.art_47, path := "", idx := none },
    words := "delitos conexos y los tipificados en la Ley Contra el Lavado de Dinero y de Activos; h) Quienes hayan sido sancionados administrativa o judic",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LSGR/47 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-ed104082b19b",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_44, path := "", idx := none },
    words := "es y Asociaciones de Ahorro y Préstamo; Ley Contra el Lavado de Dinero y de Activos; Ley del Instituto Salvadoreño del Seguro Social en lo rela",
    evidence := .staleEntity "Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998)" "Superseded by Ley Especial LA/FT/FPADM (2025/2026)",
    note := "LSRSF/44 still refers to Ley Contra el Lavado de Dinero y de Activos (D.L. 498/1998) (Superseded by Ley Especial LA/FT/FPADM (2025/2026))"
  },
  {
    id := "es-eed0233b7c19",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_101, path := "", idx := none },
    words := "presente Ley, le eran atribuidas a la Superintendencia de Valores, a la Superintendencia de Pensiones y a la Superintendencia",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/101 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-bdd0130abc41",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_101, path := "", idx := none },
    words := "a la Superintendencia de Valores, a la Superintendencia de Pensiones y a la Superintendencia del Sistema Financiero creada por D",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/101 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-3b081deaf6fb",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_102, path := "", idx := none },
    words := "s establecidos en la Ley Orgánica de la Superintendencia de Valores y en la Ley Orgánica de la Superintendencia de Pensiones qu",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/102 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-923412c870f5",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_102, path := "", idx := none },
    words := "a de Valores y en la Ley Orgánica de la Superintendencia de Pensiones que por esta Ley se derogan, deberá entenderse que se hace",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/102 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-afbc312132c5",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_102, path := "", idx := none },
    words := "ncia al procedimiento establecido en la Ley Orgánica de la Superintendencia del Sistema Financiero, a los procedimientos establecidos en la Ley Orgánica de la",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/102 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-60520607b27b",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_102, path := "", idx := none },
    words := "a los procedimientos establecidos en la Ley Orgánica de la Superintendencia de Valores y en la Ley Orgánica de la Superintendencia de Pensiones qu",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/102 still refers to Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-de5c7b605002",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_102, path := "", idx := none },
    words := "la Superintendencia de Valores y en la Ley Orgánica de la Superintendencia de Pensiones que por esta Ley se derogan, deberá entenderse que se hace",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Pensiones (D.L. 926/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/102 still refers to Ley Orgánica de la Superintendencia de Pensiones (D.L. 926/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-5e0a341b9636",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_103, path := "", idx := none },
    words := "a Superintendencia de Pensiones y de la Superintendencia de Valores, cuyas leyes orgánicas se derogan por esta Ley, mantendrán",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/103 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-b07b2008505c",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_103, path := "", idx := none },
    words := "y por las autoridades competentes de la Superintendencia de Pensiones y de la Superintendencia de Valores, cuyas leyes orgánicas",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/103 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-d0e9a09bf5ec",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_103, path := "", idx := none },
    words := "demás fiscalizadas de conformidad a la Ley Orgánica de la Superintendencia de Valores que por esta Ley se deroga o cualquier otro reglamento apli",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/103 still refers to Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-b1ba8d2b7b20",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_109, path := "", idx := none },
    words := "ta contrae todas las obligaciones de la Superintendencia de Valores, de la Superintendencia de Pensiones y de la Superintendenc",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/109 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-d967a4d0fe7f",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_109, path := "", idx := none },
    words := "e la Superintendencia de Valores, de la Superintendencia de Pensiones y de la Superintendencia del Sistema Financiero, creada por",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/109 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-fd5a5cd76fad",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_114, path := "", idx := none },
    words := "rintendencia del Sistema Financiero, la Superintendencia de Valores y la Superintendencia de Pensiones en base a las leyes orgá",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/114 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-e2fe7710ab20",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_114, path := "", idx := none },
    words := "ro, la Superintendencia de Valores y la Superintendencia de Pensiones en base a las leyes orgánicas que las regían y a los recurs",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/114 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-b230d38a7905",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_118, path := "", idx := none },
    words := "endencia del Sistema Financiero y de la Superintendencia de Valores, se continuarán tramitando ante el Comité de Apelaciones, r",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/118 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-af74c5cbfad1",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_125, path := "", idx := none },
    words := "ema Financiero, a la Ley Orgánica de la Superintendencia de Valores y a la Ley Orgánica de la Superintendencia de Pensiones, se",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/125 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-6015c9e543d1",
    kind := .staleInstitution,
    site := { art := EsLaw.LSRSF.art_125, path := "", idx := none },
    words := "ia de Valores y a la Ley Orgánica de la Superintendencia de Pensiones, se entenderá que la Ley aplicable es la presente; de igual",
    evidence := .staleEntity "Superintendencia de Pensiones" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LSRSF/125 still refers to Superintendencia de Pensiones (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  },
  {
    id := "es-8c836e3988ea",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_125, path := "", idx := none },
    words := "mientos legales se haga referencia a la Ley Orgánica de la Superintendencia del Sistema Financiero, a la Ley Orgánica de la Superintendencia de Valores y a la",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/125 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-c1cbf55f15e7",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_125, path := "", idx := none },
    words := "ntendencia del Sistema Financiero, a la Ley Orgánica de la Superintendencia de Valores y a la Ley Orgánica de la Superintendencia de Pensiones, se",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/125 still refers to Ley Orgánica de la Superintendencia de Valores (D.L. 806/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-55c5d9a60fd7",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSRSF.art_125, path := "", idx := none },
    words := "e la Superintendencia de Valores y a la Ley Orgánica de la Superintendencia de Pensiones, se entenderá que la Ley aplicable es la presente; de igual",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia de Pensiones (D.L. 926/1996)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSRSF/125 still refers to Ley Orgánica de la Superintendencia de Pensiones (D.L. 926/1996) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-b6414f6482ea",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_14, path := "", idx := none },
    words := "ito y pagado en efectivo, de: a) Siete millones de colones para las sociedades de seguros generales, incluidas las ope",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/14 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-79b5ac283e96",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_31, path := "", idx := none },
    words := "siniestral supera el equivalente a cien millones de colones, suma que variará de conformidad con lo establecido por el",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/31 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-ec200e8fee96",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSS.art_34, path := "", idx := none },
    words := "las demás disposiciones señaladas en la Ley de Bancos y Financieras relacionadas con operaciones de crédito. Los valores en qu",
    evidence := .staleEntity "Ley de Bancos y Financieras (D.L. 765/1991)" "Repealed by Ley de Bancos (D.L. 697, 1999)",
    note := "LSS/34 still refers to Ley de Bancos y Financieras (D.L. 765/1991) (Repealed by Ley de Bancos (D.L. 697, 1999))"
  },
  {
    id := "es-b2ba3ee5bbb9",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_48, path := "", idx := none },
    words := "la prima anual sea superior a cincuenta mil colones, o su equivalente en moneda extranjera debiendo en estos ca",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/48 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-092a832c567f",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_68, path := "", idx := none },
    words := "adamente por montos hasta por cuarenta mil colones; c) Pago de las reservas matemáticas en los seguros de vid",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/68 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-d77ec59a3d9a",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSS.art_74, path := "", idx := none },
    words := "y y de las entidades autorizadas por la Ley de Bancos y Financieras, otorgar fianzas mercantiles a título oneroso.",
    evidence := .staleEntity "Ley de Bancos y Financieras (D.L. 765/1991)" "Repealed by Ley de Bancos (D.L. 697, 1999)",
    note := "LSS/74 still refers to Ley de Bancos y Financieras (D.L. 765/1991) (Repealed by Ley de Bancos (D.L. 697, 1999))"
  },
  {
    id := "es-b58052f151be",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_75, path := "", idx := none },
    words := "stradores con multa de hasta quinientos mil colones, de conformidad con el procedimiento establecido en el capí",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/75 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-b6b88e1ecfa0",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_103, path := "", idx := none },
    words := "odrá aplicarle una multa de mil a cinco mil colones. En caso de que el reclamante no comparezca a ninguna de la",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/103 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-19d1db3606d3",
    kind := .preDollarizationFigure,
    site := { art := EsLaw.LSS.art_120, path := "", idx := none },
    words := ", para estas asociaciones será de cinco millones de colones, debiendo cumplir con los plazos y gradualidad establecida",
    evidence := .staleEntity "Monetary amount denominated in Colones (SVC)" "USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001)",
    note := "LSS/120 still refers to Monetary amount denominated in Colones (SVC) (USD adopted at fixed rate ₡8.75 = US$1.00 by Ley de Integración Monetaria (2001))"
  },
  {
    id := "es-8e2eec4aa430",
    kind := .supersededLawRef,
    site := { art := EsLaw.LSTC.art_52, path := "", idx := none },
    words := "entos sancionatorios establecidos en la Ley Orgánica de la Superintendencia del Sistema Financiero, la Superintendencia de Obligaciones Mercantiles y el Insti",
    evidence := .staleEntity "Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990)" "Repealed by LSRSF Art. 113 (D.L. 592, 2011)",
    note := "LSTC/52 still refers to Ley Orgánica de la Superintendencia del Sistema Financiero (D.L. 628/1990) (Repealed by LSRSF Art. 113 (D.L. 592, 2011))"
  },
  {
    id := "es-50ceefe52111",
    kind := .staleInstitution,
    site := { art := EsLaw.LTA.art_3, path := "", idx := none },
    words := "La Superintendencia de Valores, en lo sucesivo denominada Ala Superintendencia@, es la aut",
    evidence := .staleEntity "Superintendencia de Valores" "Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011)",
    note := "LTA/3 still refers to Superintendencia de Valores (Merged into Superintendencia del Sistema Financiero (LSRSF D.L. 592, 2011))"
  }
]

theorem faults_ok : faults.all Fault.ok = true := by decide

end EsLaw.Faults.Outdated
