# 第一卷完整蒸馏笔记（331c–354a）

对应代码：
- [CephalusPolemarchus.lean](../Politeia/Book01/CephalusPolemarchus.lean)（331c–335e）
- [Thrasymachus.lean](../Politeia/Book01/Thrasymachus.lean)（338c–343c，352d–354a）
- [PleonexiaAndRobbers.lean](../Politeia/Book01/PleonexiaAndRobbers.lean)（349b–352d）

第一卷共推进三轮定义与七段核心论证。按 Lean 4 核验结果，其中三段是严格严密的归谬，四段藏有必须显式补全的隐含假设或词义滑动。

---

## 1. 克法洛斯：欠债还钱（331c–d）

- **明说前提**：正义等价于归还所欠之物（331c）；归还发疯朋友的武器属于归还所欠，却不是正义的（331c）。
- **隐含假设**：无。
- **Lean 结论**（`cephalus_refuted`）：严格归谬，单靠发疯朋友反例即推出 `False`。

## 2. 玻勒马霍斯：助友害敌（332a–335e）

### 2a. “看起来像朋友”的误判陷阱（334c–335a）
- **明说前提**：伤害看起来是坏人的人是正义的；人会看走眼（把真好人误判为坏人）；伤害真好人绝非正义。
- **隐含假设**：无。
- **Lean 结论**（`polemarchus_seeming_refuted`）：严格归谬，逼迫玻勒马霍斯把“朋友”修正为“看起来好且实际上也好的人”。

### 2b. “正义者绝不伤害任何人”（335b–e）
- **隐含假设**（`HarmDegradesJustice`）：原文希腊词 `βλάπτειν`（伤害）发生词义滑动——从“造成物质/利益损失”（`InflictsLoss`）滑向“败坏人的道德德性/正义”（`DegradesJustice`）。
- **Lean 结论**：补上 `HarmDegradesJustice` 可推出 `polemarchus_never_harm_with_bridge`；去掉它后，`deterrentPenaltyModel`（对侵略者施加正当威慑惩罚，造成利益损失却不败坏其德性）直接证伪苏格拉底的绝对禁令。

## 3. 色拉叙马霍斯：统治者犯错归谬（338c–339e）

- **明说前提**：正义即强者利益（338c）；服从统治者法律是正义的（339b）；统治者会犯错（339c）。
- **隐含假设**：无。
- **Lean 结论**（`stage1_inconsistent`）：严格归谬，逼迫色拉叙马霍斯退守“严格意义上的统治者不会犯错”（340d）。

## 4. 技艺类比与牧羊人反模型（341c–343c）

- **隐含假设**（`PureCraftAltruism`）：每门技艺的唯一受益者必然是它直接照料的对象。
- **Lean 结论**：补上该假设推出 `stage2_socrates_with_hidden_axiom`；去掉后，2 元反模型 `shepherdModel`（牧羊人与羊，对应 343b 原文当场甩出的反例）证明仅靠技艺结构推不出苏格拉底的结论。

## 5. 贪婪类比（Pleonexia，349b–350d）

- **明说前提**：正义者不压过同类（正义者），只压过异类（不正义者）；音乐家等专家也不压过同行，只压过外行。
- **隐含假设**（`SharedPatternImpliesVirtue`）：仅因两类人共享“不压过同类”这一形式特征，就推出前者必然像后者一样智慧且良善（典型的中项不周延/类比跃迁）。
- **Lean 结论**：2 元反模型 `arbitraryRuleFollowerModel`（机械遵守内部惯例的规则遵循者，与专家共享同类克制模式，却既不智慧也不良善）证明 `SharedPatternImpliesVirtue` 不可由前提推出。

## 6. 强盗团伙论证（351c–352d）

- **合法核心**（`total_injustice_paralyzes`）：完全的不正义（连团伙内部也互相坑害）必然引发内讧（`στάσις`），导致彻底无法协同行动。这一步严密成立。
- **隐含假设**（`ExternalSpillsToInternal`）：苏格拉底试图从“完全不正义会瘫痪”滑向“对外不正义的团伙也无力行动”，但这需要假设对外不正义必然传染到内部（排除了“盗亦有道”）。
- **Lean 结论**：1 元反模型 `selectiveRobberModel`（内部讲规矩、对外掠夺、完全能协同行动，对应 352c 柏拉图自己半承认的“半恶之人”）精确划定了该论证的边界。

## 7. 灵魂功能论证（Ergon，352d–354a）

- **隐含假设**（`EuZenBridge`）：`εὖ ζῆν`（活得好）在 353e 指伦理功能上做得好（`LivesEthically`），在 354a 滑成幸福兴旺（`IsHappy`）。
- **Lean 结论**：不作弊时只能推出 `stage3_valid_core`（正义的灵魂在伦理功能上活得好）；去掉 `EuZenBridge` 后，1 元反模型 `sufferingJustManModel` 证明原论证并未闭合——这个未被色拉叙马霍斯当场抓包的漏洞，将在第二卷开篇被格劳孔彻底引爆。
