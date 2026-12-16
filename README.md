# Lean For Πολιτεία

[![Lean 4 CI](https://github.com/LongLongSol/Lean-For-Politeia/actions/workflows/ci.yml/badge.svg)](https://github.com/LongLongSol/Lean-For-Politeia/actions/workflows/ci.yml)

**Machine-Checked Rhetoric Distillation and Counter-Model Analysis of Plato's *Republic* (Books I–X) in Lean 4.**

用 Lean 4 对柏拉图《理想国》（*Πολιτεία*，全十卷 331c–621d）进行形式化推理蒸馏：剥离修辞与类比，保留严格论证骨架、显式前提、被迫补全的隐含假设，以及去掉隐含假设后经机器核验的具体反模型。

---

## Highlights

- **Full-Text Coverage (Books I–X, 331c–621d):** 10 books, 18 Lean 4 modules, 4,957 lines of Lean 4 code, **173 machine-checked theorems**, **45 explicit hidden-assumption bridges**, and **48 concrete models** (44 finite counter-models, 1 infinite regress counter-model over `Nat`, and 3 finite consistency witnesses).
- **Zero `sorry`, Zero Global `axiom`, Zero Mathlib:** Pure Lean 4 core library (`v4.37.0`). Every premise is packaged into an explicit `structure`; 167/173 theorems are purely constructive (zero axioms), and 6/173 use only standard Lean core axioms (`[propext, Classical.choice]`).
- **Bidirectional Formal Analysis:** For every hidden assumption or equivocation exposed by Lean's type checker, we prove both:
  1. **Forward derivation:** the classical conclusion holds once the hidden bridge is explicitly granted.
  2. **Independence via finite counter-model:** a concrete finite `inductive` or `Unit` model satisfies all stated premises while falsifying both the hidden bridge and the conclusion.
- **Accompanying Academic Paper & Bilingual Notes:**
  - Full LaTeX paper (survey, background, methodology, 10-book catalog, quantitative audit, bibliography): [Paper/main.tex](Paper/main.tex) | [Paper/references.bib](Paper/references.bib) | [Paper/main.pdf](Paper/main.pdf)
  - Per-book Chinese distillation notes: [Notes/Book01.md](Notes/Book01.md) through [Notes/Book10.md](Notes/Book10.md)

---

## Repository Structure

```text
Lean-For-Politeia/
├── .github/
│   └── workflows/ci.yml          # GitHub Actions: lake build + axiom audit
├── Politeia.lean                 # Root module re-exporting all 18 chapter modules
├── Politeia/
│   ├── Book01/                   # 331c–354a: Cephalus, Polemarchus, Thrasymachus
│   ├── Book02/                   # 357a–383c: Glaucon's Challenge, City Origin, Theology
│   ├── Book03/                   # 386a–417b: Censorship, Mimesis, Noble Lie, Guardians
│   ├── Book04/                   # 419a–445e: Four Virtues, Non-Contradiction, Tripartite Soul
│   ├── Book05/                   # 449a–480a: Three Waves, Knowledge vs. Opinion
│   ├── Book06/                   # 484a–511e: Philosopher Nature, Ship, Sun, Divided Line
│   ├── Book07/                   # 514a–541b: Cave Allegory, Return Tension, Dialectic
│   ├── Book08/                   # 543a–569c: Nuptial Number & Five-Regime Decay Chain
│   ├── Book09/                   # 571a–592b: Three Proofs of Happiness & Glaucon Closure
│   └── Book10/                   # 595a–621d: Three Beds, Soul Immortality, Myth of Er
├── Notes/                        # One authoritative Chinese distillation note per book (Book01–Book10)
├── Paper/                        # LaTeX source (main.tex, references.bib) and compiled PDF (main.pdf)
├── scripts/
│   └── audit_axioms.py           # Reproducible #print axioms & zero-sorry verifier
├── lakefile.toml                 # Lake 5.0 package manifest (zero external dependencies)
├── lean-toolchain                # Pinned Lean 4 toolchain (leanprover/lean4:v4.37.0)
├── CITATION.cff                  # Academic citation metadata
└── LICENSE                       # MIT License
```

---

## Book-by-Book Index

| Book | Stephanus | Modules | Theorems | Key Hidden Assumptions / Findings | Notes |
|---|---|---|---|---|---|
| **Book I** | 331c–354a | [CephalusPolemarchus](Politeia/Book01/CephalusPolemarchus.lean), [Thrasymachus](Politeia/Book01/Thrasymachus.lean), [PleonexiaAndRobbers](Politeia/Book01/PleonexiaAndRobbers.lean) | 20 | `HarmDegradesJustice`, `PureCraftAltruism`, `SharedPatternImpliesVirtue`, `ExternalSpillsToInternal`, `EuZenBridge` | [Book01.md](Notes/Book01.md) |
| **Book II** | 357a–383c | [GlauconChallenge](Politeia/Book02/GlauconChallenge.lean), [CityAndTheology](Politeia/Book02/CityAndTheology.lean) | 13 | `PureEgoismUnderImpunity` (Gyges begs the question), `CitySoulIsomorphism`, `SpecializationBridge`, `UniqueBestState` | [Book02.md](Notes/Book02.md) |
| **Book III** | 386a–417b | [MimesisAndCensorship](Politeia/Book03/MimesisAndCensorship.lean), [NobleLieAndGuardians](Politeia/Book03/NobleLieAndGuardians.lean) | 13 | `PoetryInducesLiteralFear`, `MimesisInevitablyCorrupts`, `RulersLieOnlyForCityGood`, `PrivatePropertyCorruptsGuardians` | [Book03.md](Notes/Book03.md) |
| **Book IV** | 419a–445e | [FourVirtues](Politeia/Book04/FourVirtues.lean), [TripartiteSoul](Politeia/Book04/TripartiteSoul.lean) | 20 | `FourVirtuesExhaustive`, bidirectional Sachs Fallacy (`PsychicHarmonyImpliesVulgarJustice` & converse) | [Book04.md](Notes/Book04.md) |
| **Book V** | 449a–480a | [ThreeWaves](Politeia/Book05/ThreeWaves.lean), [KnowledgeAndOpinion](Politeia/Book05/KnowledgeAndOpinion.lean) | 11 | `SexDifferenceIrrelevantToGuarding`, diluted-kinship counter-model, `DistinctFacultiesDisjointObjects` | [Book05.md](Notes/Book05.md) |
| **Book VI** | 484a–511e | [PhilosopherAndShip](Politeia/Book06/PhilosopherAndShip.lean), [SunAndDividedLine](Politeia/Book06/SunAndDividedLine.lean) | 20 | `LoveOfTruthEntailsAllMoralVirtues`, `PoliticalRuleIsPureTechne`, `SingleUnifyingSourceOfTruthAndBeing`, `UnhypotheticalFirstPrincipleExists` | [Book06.md](Notes/Book06.md) |
| **Book VII** | 514a–541b | [CaveAndReturn](Politeia/Book07/CaveAndReturn.lean), [CurriculumAndDialectic](Politeia/Book07/CurriculumAndDialectic.lean) | 14 | Cave-return incompatibility (`justice_and_immediate_maximization_incompatible`), `SensoryContradictionLeadsToForms`, `TrueKnowledgeRequiresUnassumedFoundation` | [Book07.md](Notes/Book07.md) |
| **Book VIII** | 543a–569c | [DecayAndRegimes](Politeia/Book08/DecayAndRegimes.lean) | 24 | `GeneratedPoliticalOrderNecessarilyDecays`, `WealthInequalityPreventsSolidarity`, `ExtremeFreedomNecessarilyYieldsTyranny` | [Book08.md](Notes/Book08.md) |
| **Book IX** | 571a–592b | [ThreeProofsOfHappiness](Politeia/Book09/ThreeProofsOfHappiness.lean) | 17 | `PhilosopherFullyExperiencesOtherPleasures`, `MetaphysicalRealityMeasuresPleasure`, `plato_729_calculation`, Glaucon closure | [Book09.md](Notes/Book09.md) |
| **Book X** | 595a–621d | [PoetryAndImmortality](Politeia/Book10/PoetryAndImmortality.lean) | 21 | `ArtOnlyCopiesSensibleAppearances`, `OnlyProperEvilCanDestroy` (immortality gap), `FreeChoiceWithoutPriorDeterminism` | [Book10.md](Notes/Book10.md) |

---

## Quick Start & Verification

### 1. Build and Audit the Lean 4 Formalization

Requires [elan](https://github.com/leanprover/elan) (automatically installs `leanprover/lean4:v4.37.0` from `lean-toolchain`) and Python 3.10+. Because the project does not depend on Mathlib, a clean build completes in a few seconds with <500 MB RAM.

```bash
lake build
python3 scripts/audit_axioms.py --verbose
```

Expected output:

```text
Audited 173/173 theorems: 167 pure zero-axiom, 6 standard-core-only, 0 violations.
```

### 2. Compile the Paper

Uses open-source TeX Live fonts (`Libertinus Serif`, `Libertinus Sans`, `Libertinus Mono`) with full polytonic Greek support—no proprietary OS fonts required. Compile with [Tectonic](https://tectonic-typesetting.github.io/) (or XeLaTeX + BibTeX):

```bash
tectonic Paper/main.tex
```

---

## Citation & License

Released under the [MIT License](LICENSE). See [CITATION.cff](CITATION.cff) for BibTeX/CFF citation details.
