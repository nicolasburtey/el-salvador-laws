# Nationwide Formal Verification Report: All *Vigente* Laws of El Salvador

**Verification Engine:** Lean 4.35.0 (`lake build`, 212 parallel build jobs, 0 `sorry`, 0 `native_decide`, 0 custom axioms)  
**Source:** Corte Suprema de Justicia — Centro de Documentación Judicial (CENDOC, `jurisprudencia.gob.sv`, all 33 legal domains, `Vigencia = Vigente`, through Oct/Dec 2026) + Constitución de la República (Asamblea Legislativa, May 2026)

---

## Executive Summary

| Metric | Count | Verification Basis |
|---|---|---|
| Official *Vigente* PDFs downloaded & extracted | **1,066** (202.6 MB, 39.35M chars, **0 scans**) | Direct official CSJ CENDOC + Asamblea PDFs |
| Statutes modeled in Lean 4 (`EsLawNational`) | **1,055** across **33 legal domains** (49 balanced shards) | 64-bucket `BucketIndex` + `Art` structs |
| Articles / Derogated articles / Subdivisions | **40,477** / **1,239** / **39,724** | Parsed from official UTF-8 PDF texts |
| Cross-references formally proved sound | **7,467** | **Proved in Lean 4 kernel** (`Ref.all_sound`) |
| Structural faults formally proved in Lean | **532** (`refToDerogated`: 89, `danglingRef`: 138, `duplicateArticle`: 222, `articleGap`: 64, `subdivisionGap`: 19) | **Proved in Lean 4 kernel** (`Fault.ok`, `Evidence.proves`) |
| Outdated institutional / repealed-law / colones refs | **769** | Mechanical scan of live articles |

---

## Headline Second-Reading Verified Defects Across El Salvador's Major National Codes

Every defect below was **proved in Lean 4's kernel** (`EsLawNational/Faults/*.lean`) and **verified word-for-word against the raw official CENDOC PDF**:

| Statute & Domain | Provision(s) | Fault Kind | Verified Defect |
|---|---|---|---|
| **Código Penal** *(Penal)* | `Arts. 227-A & 227-B` | `danglingRef` | Felony copyright-circumvention offenses (2–4 yrs prison) cite **`Arts. 85-D` and `85-E` of the *Ley de Propiedad Intelectual*** for legal safe-harbor exceptions — neither article exists in the current 2024 *Ley de Propiedad Intelectual*. |
| **Código de Familia** *(Familia)* | `Art. 239` & `Art. 27` | `refToDerogated` | `Art. 239` (extinguishment of parental authority upon adoption) cites the exception in **`Art. 170`** (`DEROGADO (15)`); `Art. 27` cites **`Art. 18`** (`DEROGADO (17)`). |
| **Código Civil** *(Civil)* | `Arts. 945, 1031, 1035` (+ 6 more) | `refToDerogated` / `danglingRef` | Live articles still cite repealed articles (`Art. 836`, `Art. 1023`, and `Arts. 268, 394, 402, 424, 426, 462` removed when *Código de Familia* carved out Books I & IV). |
| **Código de Comercio** *(Mercantil)* | `Art. 125` | `refToDerogated` | Core *Sociedad de Responsabilidad Limitada* (LLC) rule applies **`Art. 70`** of the Commercial Code, which is **`DEROGADO (29)`**. |
| **Código de Trabajo** *(Laboral)* | `Art. 189` | `refToDerogated` | Collective annual vacation rule cites **`Art. 186`**, which is **`DEROGADO (8)`**. |
| **Código Municipal** *(Municipal)* | `Art. 30` | `refToDerogated` | Municipal Council powers cite **`Art. 18`**, which is **`DEROGADO (7)`**. |
| **Código de Salud** *(Salud)* | `Art. 15` | `refToDerogated` | Live Health Code rule cites **`literal x)` of `Art. 14`**, which is derogated. |
| **Ley de Impuesto sobre la Renta** *(Tributaria)* | `Art. 105-A` | `refToDerogated` | Tax withholding (*Pago a Cuenta*) penalty cites **`Art. 107`**, which is **`DEROGADO (12)`**. |
| **Ley de Bancos** *(Bancaria — live 2026 CENDOC PDF)* | `Art. 13` (+ 11 Title IV/VI refs) | `refToDerogated` | Confirms in the live 2026 consolidated text that repealing `Art. 10` left **`Art. 13`** still citing derogated `Art. 10` (matching our [LBArt10Repeal.lean](EsLaw/BillLint/LBArt10Repeal.lean) bill linter!), alongside 11 live citations to `LESFGD`-repealed Titles IV & VI. |
| **Ley de Bancos de Inversión** *(Economía, Aug 2025)* | `Art. 71` & `Art. 24(b)` | `refToDerogated` + `wrongReference` | `Art. 71` incorporates **`LB Art. 238`** (repealed in 2011 by `LSRSF Art. 121(d)`); `Art. 24(b)` mis-cites `LBI Art. 43` (loan maturity buckets) for convertible-loan risk weighting. |
| **Ley de Navegación** *(Marítimo, 2023/2024)* | `Arts. 225–228` | `duplicateArticle` + `articleGap` | Enacted final articles are numbered **`225 → 228 → 227 → 228`** (duplicate `Art. 228`, skipped `Art. 226`). |
| **Ley para la Estabilidad del Sistema Financiero (`LESFGD`)** *(Financiera, 2024/2025)* | `Art. 13 / 113` & `Art. 18(a)(i)` | `duplicateArticle` + `articleGap` + `impossibleRule` | Misnumbers `Art. 113` as a duplicate `Art. 13`; `Art. 18(a)(i)` compares *required* capital instead of *actual* capital (vacuous condition proved in [BankingLogic.lean](EsLaw/Semantics/BankingLogic.lean)). |
| **Municipal Tax Laws** *(Tributaria — Chirilagua, Santa Rosa de Lima, etc.)* | `Arts. 24, 29, 30` | `danglingRef` | Cite **`Art. 435 del Código Penal`** — the current 1998 Penal Code ends at **`Art. 409`** (remnant citation to the 1973 Penal Code repealed 28 years ago). |

---

## Nationwide Outdated References Scan (769 Live Articles Across All 33 Domains)

| Outdated Reference | Live Articles | Legal Status |
|---|---:|---|
| Monetary amounts denominated in **Colones (`₡`)** | **502** | Dollarized at `₡8.75 = US$1.00` by *Ley de Integración Monetaria* (2001) |
| **Código de Procedimientos Civiles (1881)** | **95** | Repealed in 2010 by *Código Procesal Civil y Mercantil* |
| **LACAP** (*Ley de Adquisiciones y Contrataciones...*) | **60** | Repealed in 2023 by *Ley de Compras Públicas* (D.L. 652) |
| **Ley Contra el Lavado de Dinero y de Activos (1998)** | **33** | Superseded by *Ley Especial LA/FT/FPADM* (2025/2026) |
| **Superintendencia de Valores** / **Superintendencia de Pensiones** | **22** / **14** | Merged into SSF by `LSRSF` (2011) |
| **Guardia Nacional / Policía de Hacienda / Policía Nacional** | **13** | Dissolved by the 1992 Peace Accords; replaced by PNC |
| **Ley Orgánica de la SSF (1990)** / **Ley de Procedimientos Mercantiles** | **8** / **8** | Repealed in 2011 (`LSRSF`) and 2010 (`CPCM`) |
| **Ley de la Jurisdicción Contencioso Administrativa (1978)** | **8** | Replaced by new LJCA (D.L. 760/2017) |
| **Ley de Bancos y Financieras (1991)** / **Ley de Casación (1953)** | **4** / **2** | Repealed in 1999 (`LB`) and 2010 (`CPCM`) |

---

## Reproducing the Full Nationwide Verification

```bash
# 1. Enter reproducible Nix devShell (Lean 4.35.0, poppler-utils, python3+pypdf, alejandra)
nix develop

# 2. (Optional) Re-harvest catalog & download all 1,066 PDFs from CSJ CENDOC
make fetch-national
make download-national

# 3. Extract text, parse all 1,066 statutes, generate 49 Lean shards, compile all 212 jobs & audit axioms
make verify-national
# Or via Nix app:
nix run .#verify-national
```

Machine-readable nationwide exports:
- Full CSV of all 1,301 national findings (532 kernel-proved + 769 outdated): [results/national/faults.csv](results/national/faults.csv)
- JSON summary by domain, fault kind, and top statutes: [results/national/summary.json](results/national/summary.json)
- Complete official statute catalog: [laws/national_manifest.json](laws/national_manifest.json)
