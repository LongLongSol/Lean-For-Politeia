# 第一卷蒸馏笔记：苏格拉底与色拉叙马霍斯（338c–354a）

对应代码：[Politeia/Book01/Thrasymachus.lean](../Politeia/Book01/Thrasymachus.lean)

本节是全书第一个完整跑通 Lean 4 类型检查的演示模块，挑选《理想国》第一卷中修辞与逻辑缠绕最紧密的三段核心交锋。代码不引入全局 `axiom`，也不使用 `sorry`：所有前提均封装进结构体，凡是原文未明说却被 Lean 编译器逼出来的隐含假设，一律单独显式标出，并用**有限反模型（finite counter-model）**证明“删掉该假设后，苏格拉底的结论严格不可推”。

---

## 第一幕：统治者会犯错的归谬（338c–339e）

- **原文主张**：色拉叙马霍斯声称“正义就是强者的利益”（338c）。
- **明说前提**（`InfallibilityPremises`）：
  1. 正义等价于对强者有利（338c）。
  2. 服从统治者制定的法律是正义的（339b）。
  3. 统治者会犯错，有时立下的法律实际上对自己不利（339c）。
- **被迫补全的隐含假设**：无。
- **Lean 核验结论**（`stage1_inconsistent`）：
  这是一次完全严密、没有修辞滑坡的归谬。三条前提合在一起直接推出 `False`，逼得色拉叙马霍斯在 340d–341a 被迫后撤，发明“严格意义上的统治者不会犯错”这套防线。

---

## 第二幕：技艺（Techne）类比与牧羊人反模型（341c–343c）

- **原文主张**：苏格拉底借“严格意义上的技艺”反杀，宣称任何技艺只谋求其对象的利益，因此统治术只谋求被统治者（弱者）的利益，不谋求统治者（强者）的利益（342e）。
- **明说结构前提**（`CraftBase`）：
  1. 每门技艺都有施术者（`practitioner`）、治理对象（`governed`）与实际受益者（`beneficiary`）。
  2. 技艺治理的对象不同于施术者本身（强者治理弱者，342c）。
- **被迫补全的隐含假设**：
  `PureCraftAltruism`（342b–e）——假设**每一门技艺的唯一受益者必然是它直接照料的对象**（`∀ c, beneficiary c = governed c`）。
- **Lean 核验结论**：
  1. 补上 `PureCraftAltruism` 后，苏格拉底的结论 `stage2_socrates_with_hidden_axiom` 顺利通过类型检查。
  2. 去掉 `PureCraftAltruism` 后，我们直接构造了一个 2 元有限反模型 `shepherdModel`（`shepherd` 与 `sheep`，对应色拉叙马霍斯在 343b 甩出的**牧羊人反例**）：牧羊人照料羊群，但受益者是牧羊人自己而非羊。Lean 核验 `stage2_shepherd_countermodel` 与 `stage2_pure_craft_not_derivable`，严格证明仅靠无争议的技艺结构推不出苏格拉底的结论。

---

## 第三幕：灵魂功能论证（Ergon）与 `εὖ ζῆν` 词义滑动（352d–354a）

- **原文主张**：第一卷收官论证——正义是灵魂的德性，所以正义者“活得好”，而“活得好”的人就是幸福的，因此正义比不正义更有利（354a）。
- **明说前提**（`ErgonBase`）：
  1. 有专属德性的事物就能把自身功能做好（353b–c）。
  2. 正义是灵魂的专属德性（353e，沿用 350d 的争议结论）。
- **被迫补全的隐含假设**：
  `EuZenBridge`（353e–354a）——原文里希腊词 `εὖ ζῆν`（活得好）发生了一次著名的**词义滑动**：
  - 在 353e，它指功能/伦理意义上的“把生活这件事干好”（`LivesEthically`）；
  - 到 354a，它被直接等同为福祉意义上的“幸福/兴旺”（`IsHappy`，`εὐδαίμων`）。
  在 Lean 里这是两个不同谓词，不显式注入桥接假设 `∀ s, LivesEthically s → IsHappy s`，定理根本编不过。
- **Lean 核验结论**：
  1. 不作弊时，仅能合法推出 `stage3_valid_core`：正义的灵魂在伦理功能上活得好（`LivesEthically`）。
  2. 显式注入 `EuZenBridge` 后，`stage3_socrates_with_bridge` 推出 `IsHappy`。
  3. 去掉 `EuZenBridge` 后，构造 1 元有限反模型 `sufferingJustManModel`（一个正义、有德性、伦理上活得好但并不幸福的人——恰好就是第二卷开篇 361b–d 格劳孔用来掀翻苏格拉底的“受苦的正义者”），经 `stage3_equivocation_countermodel` 和 `stage3_bridge_not_derivable` 机器核验，证明第一卷结尾并未真正堵死色拉叙马霍斯的追问。
