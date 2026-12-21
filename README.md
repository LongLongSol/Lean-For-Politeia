# Lean For Πολιτεία

[![Lean 4 CI](https://github.com/LongLongSol/Lean-For-Politeia/actions/workflows/ci.yml/badge.svg)](https://github.com/LongLongSol/Lean-For-Politeia/actions/workflows/ci.yml)

**用 Lean 4 对柏拉图《理想国》（*Πολιτεία*，全十卷 331c–621d）进行机器核验的修辞蒸馏与具体反模型分析。**

剥离修辞、比喻与戏剧性铺陈，只保留严格论证骨架、显式前提、为通过类型检查被迫补全的隐含假设，以及去掉这些隐含假设后经 Lean 内核核验的具体反模型。

---

## 核心亮点

- **全十卷完整覆盖（331c–621d）：** 共 10 卷、18 个 Lean 4 模块、4,957 行 Lean 4 代码、**173 个经机器核验的定理**、**45 个显式隐含假设桥接**与 **48 个具体模型**（44 个有限反模型、1 个基于 `Nat` 的无限回归反模型，以及 3 个有限一致性见证模型）。
- **零 `sorry`、零全局 `axiom`、零 Mathlib：** 仅依赖 Lean 4 核心库（`v4.37.0`）。每段论证的前提都封装进显式 `structure`；167/173 个定理为纯构造证明（零公理），6/173 个定理仅依赖 Lean 标准核心公理（`[propext, Classical.choice]`）。
- **双向形式化分析：** 对 Lean 类型检查器暴露出的每一处隐含假设或词义滑动，都同时证明：
  1. **正向充分性：** 显式补上隐含桥接后，原文结论可以严格推出。
  2. **独立性与反模型：** 构造一个具体的有限 `inductive` 或 `Unit` 模型（无限回归情形使用 `Nat`），满足原文全部明说前提，同时证伪隐含桥接与结论。
- **配套论文与逐卷笔记：**
  - 完整英文 LaTeX 论文（含综述、背景、方法论、十卷目录、定量审计与参考文献）：[Paper/main.tex](Paper/main.tex) | [Paper/references.bib](Paper/references.bib) | [Paper/main.pdf](Paper/main.pdf)
  - 逐卷中文蒸馏笔记：[Notes/Book01.md](Notes/Book01.md) 至 [Notes/Book10.md](Notes/Book10.md)

---

## 仓库结构

```text
Lean-For-Politeia/
├── .github/
│   └── workflows/ci.yml          # GitHub Actions：自动执行 lake build 与公理审计
├── Politeia.lean                 # 根模块，统一重导出全部 18 个章节模块
├── Politeia/
│   ├── Book01/                   # 331c–354a：克法洛斯、玻勒马霍斯、色拉叙马霍斯
│   ├── Book02/                   # 357a–383c：格劳孔的挑战、城邦起源与神学
│   ├── Book03/                   # 386a–417b：审查、模仿、高贵谎言与护卫者
│   ├── Book04/                   # 419a–445e：四主德、矛盾律与三分灵魂
│   ├── Book05/                   # 449a–480a：三次浪潮、知识与意见
│   ├── Book06/                   # 484a–511e：哲学家本性、城邦之舟、太阳喻与线段喻
│   ├── Book07/                   # 514a–541b：洞穴喻、回归张力与辩证法
│   ├── Book08/                   # 543a–569c：婚姻数与五种政体蜕变链
│   ├── Book09/                   # 571a–592b：幸福三证与回应格劳孔挑战
│   └── Book10/                   # 595a–621d：三张床、灵魂不朽与厄尔神话
├── Notes/                        # 每卷一份权威中文蒸馏笔记（Book01–Book10）
├── Paper/                        # LaTeX 论文源码（main.tex、references.bib）与已编译 PDF（main.pdf）
├── scripts/
│   └── audit_axioms.py           # 可复现的 #print axioms 与零 sorry 审计脚本
├── lakefile.toml                 # Lake 5.0 包配置（零外部依赖）
├── lean-toolchain                # 固定的 Lean 4 工具链版本（leanprover/lean4:v4.37.0）
├── CITATION.cff                  # 学术引用元数据
└── LICENSE                       # MIT 许可证
```

---

## 分卷索引

| 卷次 | Stephanus 页码 | Lean 模块 | 定理数 | 关键隐含假设与发现 | 中文笔记 |
|---|---|---|---:|---|---|
| **第一卷** | 331c–354a | [CephalusPolemarchus](Politeia/Book01/CephalusPolemarchus.lean)、[Thrasymachus](Politeia/Book01/Thrasymachus.lean)、[PleonexiaAndRobbers](Politeia/Book01/PleonexiaAndRobbers.lean) | 20 | `HarmDegradesJustice`、`PureCraftAltruism`、`SharedPatternImpliesVirtue`、`ExternalSpillsToInternal`、`EuZenBridge` | [Book01.md](Notes/Book01.md) |
| **第二卷** | 357a–383c | [GlauconChallenge](Politeia/Book02/GlauconChallenge.lean)、[CityAndTheology](Politeia/Book02/CityAndTheology.lean) | 13 | `PureEgoismUnderImpunity`（古革斯之戒窃题）、`CitySoulIsomorphism`、`SpecializationBridge`、`UniqueBestState` | [Book02.md](Notes/Book02.md) |
| **第三卷** | 386a–417b | [MimesisAndCensorship](Politeia/Book03/MimesisAndCensorship.lean)、[NobleLieAndGuardians](Politeia/Book03/NobleLieAndGuardians.lean) | 13 | `PoetryInducesLiteralFear`、`MimesisInevitablyCorrupts`、`RulersLieOnlyForCityGood`、`PrivatePropertyCorruptsGuardians` | [Book03.md](Notes/Book03.md) |
| **第四卷** | 419a–445e | [FourVirtues](Politeia/Book04/FourVirtues.lean)、[TripartiteSoul](Politeia/Book04/TripartiteSoul.lean) | 20 | `FourVirtuesExhaustive`、双向萨克斯谬误（`PsychicHarmonyImpliesVulgarJustice` 及其逆命题） | [Book04.md](Notes/Book04.md) |
| **第五卷** | 449a–480a | [ThreeWaves](Politeia/Book05/ThreeWaves.lean)、[KnowledgeAndOpinion](Politeia/Book05/KnowledgeAndOpinion.lean) | 11 | `SexDifferenceIrrelevantToGuarding`、亲属稀释反模型、`DistinctFacultiesDisjointObjects` | [Book05.md](Notes/Book05.md) |
| **第六卷** | 484a–511e | [PhilosopherAndShip](Politeia/Book06/PhilosopherAndShip.lean)、[SunAndDividedLine](Politeia/Book06/SunAndDividedLine.lean) | 20 | `LoveOfTruthEntailsAllMoralVirtues`、`PoliticalRuleIsPureTechne`、`SingleUnifyingSourceOfTruthAndBeing`、`UnhypotheticalFirstPrincipleExists` | [Book06.md](Notes/Book06.md) |
| **第七卷** | 514a–541b | [CaveAndReturn](Politeia/Book07/CaveAndReturn.lean)、[CurriculumAndDialectic](Politeia/Book07/CurriculumAndDialectic.lean) | 14 | 洞穴回归不相容性（`justice_and_immediate_maximization_incompatible`）、`SensoryContradictionLeadsToForms`、`TrueKnowledgeRequiresUnassumedFoundation` | [Book07.md](Notes/Book07.md) |
| **第八卷** | 543a–569c | [DecayAndRegimes](Politeia/Book08/DecayAndRegimes.lean) | 24 | `GeneratedPoliticalOrderNecessarilyDecays`、`WealthInequalityPreventsSolidarity`、`ExcessTurnsToOpposite`、`ExtremeFreedomNecessarilyYieldsTyranny` | [Book08.md](Notes/Book08.md) |
| **第九卷** | 571a–592b | [ThreeProofsOfHappiness](Politeia/Book09/ThreeProofsOfHappiness.lean) | 17 | `PhilosopherFullyExperiencesOtherPleasures`、`MetaphysicalRealityMeasuresPleasure`、`plato_729_calculation`、回应格劳孔挑战闭合 | [Book09.md](Notes/Book09.md) |
| **第十卷** | 595a–621d | [PoetryAndImmortality](Politeia/Book10/PoetryAndImmortality.lean) | 21 | `ArtOnlyCopiesSensibleAppearances`、`OnlyProperEvilCanDestroy`（灵魂不朽缺口）、`FreeChoiceWithoutPriorDeterminism` | [Book10.md](Notes/Book10.md) |

---

## 快速开始与复现验证

### 1. 构建并审计 Lean 4 形式化代码

需要安装 [elan](https://github.com/leanprover/elan)（会按 `lean-toolchain` 自动拉取 `leanprover/lean4:v4.37.0`）和 Python 3.10+。由于不依赖 Mathlib，全新构建只需数秒，内存占用低于 500 MB。

```bash
lake build
python3 scripts/audit_axioms.py --verbose
```

预期输出：

```text
Audited 173/173 theorems: 167 pure zero-axiom, 6 standard-core-only, 0 violations.
```

### 2. 编译论文

论文使用开源 TeX Live 字体（`Libertinus Serif`、`Libertinus Sans`、`Libertinus Mono`），原生支持多音符希腊文，不依赖特定操作系统的专有字体。可使用 [Tectonic](https://tectonic-typesetting.github.io/)（或 XeLaTeX + BibTeX）编译：

```bash
tectonic Paper/main.tex
```

---

## 引用与许可

本项目采用 [MIT 许可证](LICENSE) 开源。学术引用信息见 [CITATION.cff](CITATION.cff)。
