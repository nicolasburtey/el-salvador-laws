# Formal Verification Report: El Salvador Banking & Financial Law

**Verification Engine:** Lean 4.35.0 (`lake build`, 63 modules, 0 `sorry`, 0 `native_decide`, 0 custom axioms)  
**Corpus:** 25 consolidated statutes (`2,316` articles, `124` derogated, `2,863` subdivisions, `743` cross-references)

---

## Executive Summary

| Metric | Count | Verification Basis |
|---|---|---|
| Consolidated statutes modeled | 25 | Official SSF & Asamblea Legislativa PDFs |
| Articles / Subdivisions | 2,316 / 2,863 | Parsed from official UTF-8 PDF text |
| Sound cross-references | **708** | **Proved in Lean 4 kernel** (`Ref.all_sound`) |
| Structural faults (reference & numbering) | **38** | **Proved in Lean 4 kernel** (`Fault.ok`, `Evidence.proves`) |
| Substantive logic / semantic / wording defects | **6** | **Confirmed on second reading** (+ Lean mathematical proofs) |
| Outdated institutional / repealed-law / colones refs | **85** | Mechanical scan of live articles |
| March 2026 `LB Art. 10` repeal bill-lint findings | **4** | **Proved in Lean 4 kernel** (`EsLaw.BillLint.LBArt10Repeal`) |

---

## Top Verified Findings

### 1. Logic & Semantic Defects (Proved / Confirmed in `EsLaw/Semantics/BankingLogic.lean`)

1. **Vacuous Solvency Trigger — `LESFGD Art. 18(a)(i)` (2024/2025, published SSF Jan 2026)**
   - **Text:** *"Que la relación entre el **fondo patrimonial requerido** y la suma de los activos ponderados sea inferior al mínimo requerido por Ley"*
   - **Defect (`impossibleRule`):** Compares the *required* capital (`fondo patrimonial requerido`) rather than the bank's *actual* capital (`fondo patrimonial`) to the legal minimum. Proved mathematically unsatisfiable for all banks in `lesfgd_art18_a_i_vacuous`.
   - **Fix:** Delete the word *"requerido"* after *"fondo patrimonial"* (matching items `ii` and `iii` immediately below it).

2. **Mis-aimed Cross-Reference — `LBI Art. 24(b)` (Ley de Bancos de Inversión, D.L. 376, Aug 2025)**
   - **Text:** *"los créditos a Bancos de Inversión excepto los préstamos convertibles en acciones, los cuales se ponderarán por el ciento por ciento, **según lo establecido en el artículo 43 de la presente ley**"*
   - **Defect (`wrongReference`):** `LBI Art. 43` solely defines short/medium/long loan maturity terms (≤1 yr, 1–5 yrs, >5 yrs) and says nothing about convertible loans. Artifact of adapting `LB Art. 41(b)` (which cited repealed `LB Art. 86`).
   - **Fix:** Define convertible subordinated loan conditions directly or cite the applicable prudential rule in `LBI` / `LESFGD`.

3. **Direct Normative Contradiction — `LPB Art. 3` vs `LB Arts. 10–11`**
   - **Text:** `LPB Art. 3` (still published as active law on SSF's portal) prohibits any natural or legal person from owning **> 5%** of a bank's shares, directly contradicting `LB Arts. 10–11` (permitting ≥ 51% single-bank ownership). Proved mutually exclusive in `lpb_art3_contradicts_lb_art10`.

4. **Missing Currency Unit in Minimum Capital Clause — `LB Art. 36` (Official SSF PDF)**
   - **Text:** *"Art. 36.- El monto del capital social pagado de un banco no podrá ser inferior a cien millones de"* (omits *"colones."* at the end of paragraph 1).

5. **Drafting / Repeated-Word Slip — `LESFGD Art. 19(b)`**
   - **Text:** *"...que examine su situación determine, las medidas necesarias para superar los problemas detectados **situación**, y elabore un Plan de actuación..."* (missing *"y"* and stray repeated word *"situación"*).

6. **Inexact Pre-Dollarization Thresholds — `LIM Art. 1` (`₡8.75 = US$1.00`)**
   - Proved in `pre_dollarization_thresholds_inexact`: `LB Art. 36` (`₡100M`), `LBCSAC Art. 157(d)` (`₡25M`), `LB Art. 56(j)` (`₡20,000`), and `LB Art. 188` (`₡1M`) all fail exact integer USD-cent conversion (repeating decimals because `7 ∤ 10^k`), with 35 live banking articles still printing colones 25+ years after dollarization.

---

### 2. Kernel-Proved Numbering Faults (`EsLaw/Faults/Mechanical.lean`)

1. **Duplicate `Art. 13` & Skipped `Art. 113` in `LESFGD` (Jan 2026 PDF, p. 56)**
   - `LESFGD` contains **two** `Art. 13`s (*Plan de Resolución* on p. 6 and *Reserva de la información* on p. 56, between `Art. 112` and `Art. 114`) and completely skips `Art. 113`.
   - Proved by Lean's kernel via `.duplicateArt "13" LESFGD.index` and `.artGap LESFGD.index "112" "113" "114"`.
2. **Skipped Literal `i)` in `LRSIHC Art. 19`** (*Ley de Regulación de los Servicios de Información sobre el Historial de Crédito*)
   - Prohibitions jump directly from literal `h)` to literal `j)`, skipping `i)`. Proved via `.subGap LRSIHC.art_19 "lit:h" "lit:i" "lit:j"`.

---

### 3. Kernel-Proved Reference Faults (`EsLaw/Faults/Mechanical.lean`, 35 total)

1. **Brand-New Aug 2025 `LBI Art. 71` Incorporates a Repealed Article (`LB Art. 238`)**
   - `LBI Art. 71` applies 19 articles of `Ley de Bancos` to Investment Banks, including **`LB Art. 238`** — which was **repealed in 2011** by `LSRSF Art. 121(d)`.
2. **Orphaned References to `LB` Titles IV & VI Repealed by `LESFGD Art. 120` (12 references)**
   - `LESFGD Art. 120` repealed Titles IV (`Arts. 75–112`) and VI (`Arts. 153–183`) of `Ley de Bancos` without conforming edits, leaving **11 live citations inside `LB`** (`Arts. 37, 40, 41, 116, 121 [×2], 126, 190, 248 [×2], 252`) plus **`LOBCR Art. 51`** (the Central Bank's sole lender-of-last-resort exception, citing repealed `LB Art. 179`) pointing to repealed provisions!
3. **Broken Central Bank Organic Law References (`LOBCR`, 3 faults)**
   - `LOBCR Art. 3` (core BCR mandate) cites **`LOBCR Art. 35`**, derogated in 2000 by `LIM Art. 23`.
   - `LOBCR Arts. 97 & 99` cite **`literal a)` and `literal b)` of `LOBCR Art. 76`**, which no longer exist after `Art. 76` was rewritten into a single-sentence article with zero subdivisions.
4. **Other Repealed-Article Citations (3 faults)**
   - `LBCSAC Art. 161` cites `LBCSAC Art. 58` (derogated in 2011 by `LSRSF Art. 121(e)`).
   - `LFI Art. 125` cites `LMV Arts. 113-A` and `113-B` (both derogated).
5. **15 Dangling References in Surviving `LICOA` Title IV (`Arts. 206, 211, 233, 234, 235`)**
   - D.L. 198 (1992) repealed `LICOA Arts. 1–205` and `236–254`, leaving Title IV (`Arts. 206–235`) live on SSF's portal with 15 citations pointing to repealed articles (`Arts. 7, 45, 177, 178, 184, 194–196, 198–200, 202–205`).

---

### 4. Live Bill-Linting Walkthrough: March 2026 Repeal of `LB Art. 10` (`EsLaw/BillLint/LBArt10Repeal.lean`)

Running our Lean 4 bill linter against the March 2026 repeal of `LB Art. 10` (removing the 51% Salvadoran/Central American bank ownership requirement) flags **4 broken references across 2 statutes**:

| # | Statute & Article | Broken Reference | Required Conforming Edit |
|---|---|---|---|
| 1 | `LB Art. 13` | `"...excepto lo dispuesto en los Artículos 10, 11, 12 y 125..."` | Remove `10,` |
| 2 | `LB Art. 189` (inc. 1) | `"...infracción a los Artículos 10, 11 y 12..."` | Remove `10,` |
| 3 | `LB Art. 189` (inc. 2) | `"...causales que, según los Artículos 10 y 11..."` | Change to `"según el Artículo 11"` |
| 4 | `LBCSAC Art. 157` | `"...completar el 51%... contemplado en el artículo 10 de la Ley de Bancos"` | Delete/revise obsolete 51% foreign-foundation exception |

After applying all 4 conforming edits (`revisedBill`), Lean 4 proves `lintBill revisedBill = []`.
