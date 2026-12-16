# 第三卷完整蒸馏笔记（386a–417b）

对应代码：
- [MimesisAndCensorship.lean](../Politeia/Book03/MimesisAndCensorship.lean)（386a–395d）
- [NobleLieAndGuardians.lean](../Politeia/Book03/NobleLieAndGuardians.lean)（389b，414b–417b）

第三卷从护卫者的文艺教育收束到政治制度设计（高贵谎言与护卫者公产制）。把修辞蒸馏掉后可以看到：柏拉图在文艺审查里高度依赖“单向心理决定论”，而在“高贵谎言”一节，则与第一卷的色拉叙马霍斯幽灵形成了尖锐的闭环张力。

---

## 1. 冥界神话审查（386a–387c）

- **明说前提**：护卫者必须勇敢（386a）；畏死与勇敢不相容（386a）；凡破坏护卫者勇气的教材都必须删禁（386b–c）。
- **隐含假设**（`PoetryInducesLiteralFear`）：听见描绘恐怖冥界的诗篇，就会不经批判中介地直接产生畏死心理。
- **Lean 结论**：补上该假设推出 `censor_hades_with_bridge`；去掉后，反模型 `fictionalDistancingModel`（把荷马史诗作为虚构文学欣赏、具备审美距离而不畏死的护卫者）说明审查禁令并非纯逻辑必然。

## 2. 模仿禁令与习惯内化（394e–395d）

- **明说前提**：护卫者不可染上卑劣品性（395c）。
- **隐含假设**（`MimesisInevitablyCorrupts`）：只要扮演/模仿卑劣角色，就必然将其内化为自身习惯与本性（395d）。
- **Lean 结论**：补上该假设推出 `ban_shameful_mimesis_with_bridge`；去掉后，反模型 `criticalActorModel`（以批判性认知方式演示恶行而不堕落的表演者——柏拉图自己在 396a 也承认护卫者需要“知恶而不行恶”）证伪模仿与堕落的必然绑定。

## 3. 高贵谎言（γενναῖον ψεῦδος）与第二卷禁谎令的张力（389b，414b–415d）

- **一致性核验**（`noble_lie_consistent_with_book2`）：第二卷（382a–d）区分了“灵魂中的真谎言”（对实在的无知，`IsTrueLieInSoul`）与“言辞上的药用谎言”（`IsVerbalLie`）。Lean 构造的 `nobleLieConsistentModel` 证明：把两者建成不同谓词后，禁止灵魂真谎言与允许统治者独占言辞谎言在形式逻辑上是**相容的**，没有自相矛盾。
- **隐含假设**（`RulersLieOnlyForCityGood`）：把说谎垄断权单方面交给统治者，且断言这不会沦为暴政，必须额外假设统治者绝不会为了私利滥用谎言。
- **Lean 结论**：去掉该假设后，反模型 `corruptRulerLieModel`（统治者行使合法的言辞说谎垄断权，编造对城邦无益的谎言）表明：只要缺少统治者绝对仁慈的保障，第三卷的“高贵谎言”在结构上立刻坍缩回第一卷色拉叙马霍斯的“强者的利益”。

## 4. 护卫者废除私有财产（416a–417b）

- **明说前提**：护卫者武力强于普通公民（牧羊犬之于羊群，416a）；护卫者绝不可变成掠夺公民的恶狼（416a–b）。
- **隐含假设**（`PrivatePropertyCorruptsGuardians`）：拥有私人土地、房屋或金银，必然使掌握武力的护卫者蜕变为恶狼（417a–b）。
- **Lean 结论**：补上该经济心理决定论假设，推出 `abolish_guardian_property_with_bridge`（彻底禁绝私有财产）；去掉后，反模型 `virtuousPropertyHolderModel`（有产但守纪的护卫者）说明废除私产建立在柏拉图对人性诱惑的经验判断之上，而非纯概念推导。
