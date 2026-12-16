# Lean For Πολιτεία

用 Lean 4 对柏拉图《理想国》（*Πολιτεία*）进行形式化推理蒸馏：剥离修辞与类比，只保留论证骨架、显式前提、被迫补全的隐含假设，以及无法从前提推出时的有限反模型与逻辑缺口。

## 方法约定

每段论证按 Stephanus 页码切分，包含四部分：

1. 原文定位与核心主张
2. 辩论双方明说的前提
3. 为通过 Lean 类型检查而显式标出的隐含假设
4. 形式化定理证明，以及去掉隐含假设后的有限反模型（反证该假设不可省略）

所有模块均不使用全局 `axiom`、不使用 `sorry`，仅依赖 Lean 4 核心库（不引入 Mathlib）。

## 当前进度（全书第一至十卷完结）

- **第一卷（331c–354a）**：克法洛斯、玻勒马霍斯与色拉叙马霍斯完整交锋
  - 代码：[CephalusPolemarchus.lean](Politeia/Book01/CephalusPolemarchus.lean)、[Thrasymachus.lean](Politeia/Book01/Thrasymachus.lean)、[PleonexiaAndRobbers.lean](Politeia/Book01/PleonexiaAndRobbers.lean)
  - 笔记：[Notes/Book01.md](Notes/Book01.md)
- **第二卷（357a–383c）**：格劳孔的挑战、城邦起源与神学审查
  - 代码：[GlauconChallenge.lean](Politeia/Book02/GlauconChallenge.lean)、[CityAndTheology.lean](Politeia/Book02/CityAndTheology.lean)
  - 笔记：[Notes/Book02.md](Notes/Book02.md)
- **第三卷（386a–417b）**：诗歌审查、模仿禁令、高贵谎言与护卫者公产制
  - 代码：[MimesisAndCensorship.lean](Politeia/Book03/MimesisAndCensorship.lean)、[NobleLieAndGuardians.lean](Politeia/Book03/NobleLieAndGuardians.lean)
  - 笔记：[Notes/Book03.md](Notes/Book03.md)
- **第四卷（419a–445e）**：城邦四德、非矛盾律与灵魂三分
  - 代码：[FourVirtues.lean](Politeia/Book04/FourVirtues.lean)、[TripartiteSoul.lean](Politeia/Book04/TripartiteSoul.lean)
  - 笔记：[Notes/Book04.md](Notes/Book04.md)
- **第五卷（449a–480a）**：三次浪潮与知识、意见、无知的区分
  - 代码：[ThreeWaves.lean](Politeia/Book05/ThreeWaves.lean)、[KnowledgeAndOpinion.lean](Politeia/Book05/KnowledgeAndOpinion.lean)
  - 笔记：[Notes/Book05.md](Notes/Book05.md)
- **第六卷（484a–511e）**：哲学家本性、船喻、善的理型与线段比喻
  - 代码：[PhilosopherAndShip.lean](Politeia/Book06/PhilosopherAndShip.lean)、[SunAndDividedLine.lean](Politeia/Book06/SunAndDividedLine.lean)
  - 笔记：[Notes/Book06.md](Notes/Book06.md)
- **第七卷（514a–541b）**：洞穴比喻、重返张力与辩证法
  - 代码：[CaveAndReturn.lean](Politeia/Book07/CaveAndReturn.lean)、[CurriculumAndDialectic.lean](Politeia/Book07/CurriculumAndDialectic.lean)
  - 笔记：[Notes/Book07.md](Notes/Book07.md)
- **第八卷（543a–569c）**：结婚数必然衰败与五种政体退化链
  - 代码：[DecayAndRegimes.lean](Politeia/Book08/DecayAndRegimes.lean)
  - 笔记：[Notes/Book08.md](Notes/Book08.md)
- **第九卷（571a–592b）**：三重幸福证明与格劳孔挑战闭环
  - 代码：[ThreeProofsOfHappiness.lean](Politeia/Book09/ThreeProofsOfHappiness.lean)
  - 笔记：[Notes/Book09.md](Notes/Book09.md)
- **第十卷（595a–621d）**：三张床、灵魂不朽证明与厄尔神话
  - 代码：[PoetryAndImmortality.lean](Politeia/Book10/PoetryAndImmortality.lean)
  - 笔记：[Notes/Book10.md](Notes/Book10.md)

## 构建与核验

工具链锁定在 `lean-toolchain`（`leanprover/lean4:v4.37.0`）：

```bash
lake build
```
