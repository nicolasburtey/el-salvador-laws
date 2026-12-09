# `law-es` — Formal Verification of El Salvador Law in Lean 4

Applying the formal statutory verification methodology of [Lexifina (`lexifina/lean-us-law`)](https://lexifina.com/blog/logical-errors-in-us-law) to **El Salvador's entire national body of *Vigente* legislation** (with deep semantic verification and bill-linting for Banking & Financial Law) using **Lean 4.35.0** and reproducible Nix tooling (`flake.nix`).

## Two Verification Libraries

1. **`EsLaw` (Deep Banking & Financial Law Suite)** — 25 core financial/banking statutes + Constitution (`2,316` articles, `708` sound refs proved, `38` kernel-proved structural faults, `6` mathematical prudential/logic theorems in `BankingLogic.lean`, and live March 2026 `LB Art. 10` repeal bill linter in `LBArt10Repeal.lean`). See [REPORT.md](REPORT.md).
2. **`EsLawNational` (Full National Corpus — All 33 Legal Domains of El Salvador)** — **1,066 official *Vigente* PDFs** harvested from the Corte Suprema de Justicia (CENDOC, `jurisprudencia.gob.sv`) + May 2026 Constitution:
   - **1,055 statutes** modeled across **49 balanced Lean 4 shards** (`40,477` articles, `1,239` derogated, `39,724` subdivisions)
   - **7,467 cross-references formally proved sound** in Lean 4's kernel
   - **532 kernel-proved structural faults** (triaged into **206 confirmed genuine** across 30 domains, 115 official PDF compilation defects, 135 multi-section/bundle, 76 parser artifacts) + **769 outdated institutional/repealed-law/colones findings**
   - **7 nationwide Hohfeldian semantic conflict theorems** (`EsLawNational/Semantics/NationalConflicts.lean`) + **16 deep domain Hohfeldian `Norm` theorems** (`EsLaw/Kernel/Hohfeld.lean` + `EsLawNational/Norms/{Crypto,Tax,Penal,Labor}.lean`) + **74 multi-statute overlapping legal terms** mined from 1,490 statutory definitions
   - Full `lake build` (218 jobs) compiles in ~15–25s with **0 `sorry`, 0 `native_decide`, 0 custom axioms**. See [NATIONAL_REPORT.md](NATIONAL_REPORT.md).

## Interactive Web Explorer (`docs/`)

Live on GitHub Pages: **https://nicolasburtey.github.io/el-salvador-laws/**

Browse all 206 confirmed genuine faults (with verbatim PDF quotes, second-reading triage reasons, official PDF links, and inline syntax-highlighted Lean 4 proofs), all **30 formal semantic & Hohfeldian theorems** with **6 live interactive proof playgrounds** (2025 `LIR Art. 37/41` Tax Cliff Simulator, `Código Penal Art. 66` Empty Interval Checker, March 2026 `LB Art. 10` Bill Linter, `LESFGD Art. 18` Vacuous Solvency Simulator, `FOSOFAMILIA Art. 2` `(50, 51)` Dead-Zone Slider, and `Datos Personales` Scope Matrix), 74 multi-statute term overlaps, and the full 1,066-statute catalog:

```bash
# Rebuild docs/data/*.json from Lean & triage outputs and serve locally at http://localhost:8080
make serve
```

GitHub Pages: enable **Settings → Pages → Deploy from a branch → `main` / `/docs`** to publish live at `https://nicolasburtey.github.io/el-salvador-laws/`.

## Quick Start

```bash
# Enter the reproducible Nix dev shell (Lean 4.35.0, poppler-utils, python3+pypdf, alejandra)
nix develop

# Re-run Banking & Financial Law verification
make verify          # or: nix run .#verify-laws

# Re-run Full Nationwide verification (all 1,066 Vigente laws of El Salvador)
make verify-national # or: nix run .#verify-national

# Format & check Nix files
nix flake check
```

## Architecture

- `EsLaw/Kernel/` — Core Lean 4 verification kernel (`Basic.lean`, `Fault.lean`, `Norm.lean`): provisions (`Art`), law indices (`LawIndex`), O(1)-checked locations (`Loc`), cross-references (`Ref`), kernel-decidable fault certificates (`Fault`, `Evidence`), and Hohfeld-style typed rules (`Norm`).
- `EsLaw/Laws/*.lean` — Generated Lean 4 structural representations of all 25 statutes.
- `EsLaw/Refs/*.lean` — **708 cross-references formally proved sound** (`validRefs_ok` & `validRefs_sound`).
- `EsLaw/Faults/Mechanical.lean` — **38 kernel-proved structural faults** (`by decide`, zero false positives).
- `EsLaw/Faults/Outdated.lean` — **85 outdated institutional, repealed-law, and pre-dollarization findings**.
- `EsLaw/Semantics/BankingLogic.lean` — Substantive banking arithmetic & logic theorems (vacuous solvency trigger in `LESFGD Art. 18(a)(i)`, `LBI` vs `LB` capital adequacy boundary, `LB Art. 197` collateral invariants, `LPB Art. 3` vs `LB Art. 10` contradiction, `LIM Art. 1` colones-to-USD inexactness, and 6 second-reading confirmed substantive defects).
- `EsLaw/BillLint/LBArt10Repeal.lean` — Live bill-linting walkthrough for the **March 2026 repeal of `LB Art. 10`**, proving 4 broken references across `LB` and `LBCSAC` in the unamended repeal and `[]` (zero errors) after conforming edits.

See [REPORT.md](REPORT.md) for the full catalog of verified findings and [results/faults.csv](results/faults.csv) for machine-readable exports.
