# 第二卷完整蒸馏笔记（357a–383c）

对应代码：
- [GlauconChallenge.lean](../Politeia/Book02/GlauconChallenge.lean)（357a–367e）
- [CityAndTheology.lean](../Politeia/Book02/CityAndTheology.lean)（368d–383c）

第二卷前半段由格劳孔与阿德曼托斯掀翻第一卷的草率胜利，给出整部《理想国》真正的证明义务；后半段苏格拉底转向城邦建构与神学审查。有趣的是，Lean 不仅抓出了苏格拉底的隐含假设，也同样抓出了格劳孔“古各斯之戒”思想实验里的循环预设。

---

## 1. 善的三分法（357b–358a）

- **形式化**（`GoodKind`）：将善分为三类——仅因自身被喜爱（`intrinsicOnly`）、因自身与结果被喜爱（`intrinsicAndInstrumental`）、仅因结果被喜爱（`instrumentalOnly`）。
- **Lean 结论**（`socrates_vs_many_disagreement`）：苏格拉底把正义归入第二类，世人归入第三类，双方分歧精确锁定在 `isIntrinsic` 这一布尔属性上。

## 2. 古各斯之戒与社会契约论（358e–360d）

- **原文主张**：格劳孔声称，只要戴上隐身戒指获得完全免罚权（`HasImpunity`），所谓正义者与不正义者都会肆无忌惮地作恶，证明没人自愿行义。
- **隐含假设**（`PureEgoismUnderImpunity`）：格劳孔偷偷塞进了“任何行动者只要免受外部惩罚就必然作恶”的心理利己主义公理。
- **Lean 结论**：补上该公理可推出 `gyges_glaucon_with_egoism`（无人自愿行义）；去掉它后，1 元反模型 `intrinsicJusticeAgentModel`（握有隐身戒仍拒绝作恶的内在正义者）证明“古各斯之戒”只是修辞直觉泵，并非演绎证明——它实际上乞题预设了不存在内在道德动机。

## 3. 剥离名誉：极限对照测试（360e–362c）

- **形式化**（`MeetsGlauconChallenge`）：要求证明 `∀ a, IsJust a → ¬ HasGoodReputation a → IsHappy a`。
- **Lean 结论**（`reputational_account_fails_glaucon`）：任何只靠名声兑现幸福的模型（`reputationalOnlyModel`）都严格通不过格劳孔测试，从而把第一卷 `EuZenBridge` 留下的缺口正式钉死为全书后续七卷的总目标。

## 4. 城邦—灵魂类比（368d–369a）

- **原文主张**：先在“大字”（城邦）里找正义，再读回“小字”（个人灵魂）。
- **隐含假设**（`CitySoulIsomorphism`）：预设宏观政治共同体的正义结构与微观个体灵魂的正义结构同构。
- **Lean 结论**：反模型 `emergentPropertyModel` 展示宏观涌现属性不必下传到微观个体（分解谬误），证明同构桥不能免费获得。

## 5. 城邦起源与分工原则（369b–370c）

- **明说前提**：个体无法自给自足（369b）；人与人天赋不同（370a–b）。
- **隐含假设**（`SpecializationBridge`）：从“不能自给 + 天赋有别”跳到“一人一艺（`StrictSpecializationOptimal`）严格最优”，隐含了零切换弹性、不存在通才等强条件。
- **Lean 结论**：2 人 2 艺反模型 `versatileArtisanModel`（通才与专才并存，满足全部明说前提，但严格一人一艺并非最优）证明分工律需要额外经济学假设。

## 6. 神学审查：神只致善与神不变易（379a–381c）

### 6a. 神只为善因，不为恶因（379b–c）
- **Lean 结论**（`god_causes_no_true_evil`）：在区分“真正之恶”（`IsTrueEvil`）与“有益的惩戒”（380b）之后，由“神是善的 + 善物不致真恶”可直接严格推出“神不导致任何真恶”，无逻辑缺口。

### 6b. 神不变易论证（380d–381c）
- **原文主张**：神处于最佳状态，完美存在绝不愿变向更差的状态，因此神绝不改变自身形态。
- **隐含假设**（`UniqueBestState`）：Lean 直接抓出了一个极隐蔽的序理论前提——苏格拉底默认“最佳状态”是**唯一**的（顶层没有并列最优）。
- **Lean 结论**：补上 `UniqueBestState` 推出 `divine_immutability_with_uniqueness`；去掉唯一性后，2 状态有限反模型 `twoEquallyBestStatesModel`（存在两个同等最佳的状态 `bestA` 与 `bestB`）允许神在两个最佳状态间自由切换而毫不堕落，直接证伪原推论的必然性。
