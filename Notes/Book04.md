# 第四卷完整蒸馏笔记（419a–445e）

对应代码：
- [FourVirtues.lean](../Politeia/Book04/FourVirtues.lean)（419a–434d）
- [TripartiteSoul.lean](../Politeia/Book04/TripartiteSoul.lean)（435a–445e）

第四卷是《理想国》全书论证结构最严密的一卷：前半段在城邦层面确立四德与“各司其职”的正义定义，后半段借非矛盾律（对立原则）严格推出灵魂三分，并把城邦正义映射回灵魂和谐以回应“正义是否有益”。用 Lean 4 剥离修辞后可以看到：柏拉图在“对立原则与灵魂三分”和“心理和谐即心理健康”两处走的是极其扎实的演绎推导，但在“整体压倒局部幸福”、“四德排除法”与“内心和谐到世俗不作恶（萨克斯谬误）”三处，都依赖未加证明的强桥接公理。

---

## 1. 整体幸福与局部幸福：雕像涂色类比（419a–421c）

- **明说前提**：理想国方案（`statuePlan`）使城邦整体达到最大幸福（420b–c）；在该方案下，护卫者阶层并未获得最大的个人私产与局部幸福（419a，421b–c）。
- **隐含假设**（`WholeOverridesPartHappiness`）：只要某种制度安排最大化了整体幸福，即便牺牲护卫者阶层的个体幸福，该安排依然在政治上是正当的（整体主义压倒个体权利原则）。
- **Lean 结论**：补上 `WholeOverridesPartHappiness` 可严格推出 `sacrificing_guardian_happiness_justified_with_bridge`；去掉该前提后，1 元反模型 `partRightsConstraintModel`（整体幸福但因牺牲构成阶层幸福而不获正当性的权利约束模型）同时证伪目标结论与该桥接公理，表明雕像类比属于规范价值预设而非逻辑必然。

## 2. 城邦四德与排除法（427e–434d）

### 2a. 智慧、勇敢与节制的阶层定位（428b–432b）
- **明说前提**：智慧专属于统治者（428b–429a），勇敢专属于辅助者（429a–430c），节制贯通全体三个阶层（430d–432b）。
- **Lean 结论**（`three_virtues_pairwise_distinct`）：由三者在 `CityClass`（`rulers`、`auxiliaries`、`producers`）上的分布特征，可直接严格推出智慧、勇敢、节制两两互异，无任何隐含缺口。

### 2b. 排除法论证（Residue Argument，427e–428a，432b–434d）
- **明说前提**：好城邦具有智慧、勇敢、节制、正义四德（427e）；“各司其职”（`doingOnesOwn`，τὸ τὰ αὑτοῦ πράττειν）是一项真正的城邦德性，且不同于智慧、勇敢与节制（433a–b）。
- **隐含假设**（`FourVirtuesExhaustive`）：城邦的全部德性仅限于智慧、勇敢、节制、正义四者，**不存在第五种城邦德性**（例如柏拉图自己在《普罗泰戈拉篇》329c–330b 列入的虔敬 `piety` / ὁσιότης）。
- **Lean 结论**：补上 `FourVirtuesExhaustive` 可严格推出 `residue_argument_with_exhaustiveness`（`doingOnesOwn = justice`）；去掉该完备性假设后，5 德有限反模型 `fiveVirtueCityModel`（包含第五种德性 `piety`，并令 `doingOnesOwn` 对应 `piety`）满足全部明说前提却使 `doingOnesOwn ≠ justice`，直接证伪排除法的无条件有效性。

## 3. 对立原则与灵魂二分（436b–437a，439a–d）

- **明说前提**：对立原则（`principle_of_opposites`，436b）断言同一主体不能在同一时间、同一方面、对同一对象同时做出或承受相反的动作；口渴却克制不喝的灵魂同时受到“拉向饮水”（欲望）与“克制不喝”（理智）两种相反驱动（439a–d）。
- **Lean 结论**（`opposites_require_distinct_parts` 与 `thirsty_soul_has_distinct_reason_and_appetite`）：这是严格成立的演绎证明，直接推出理智与欲望必为灵魂中两个不同的部分（`reason ≠ appetite`），无需额外隐含假设。

## 4. 激情的独立性与灵魂三分（439e–441c）

- **明说前提**：在口渴例（理智与欲望对立，439a–d）之外，莱昂提俄斯看尸体例给出激情（`spirit` / θυμός）与欲望对立（439e–440a），奥德修斯责备怒心例给出理智与激情对立（441b–c）。
- **Lean 结论**：
  1. `leontius_spirit_distinct_from_appetite` 与 `odysseus_reason_distinct_from_spirit` 分别严格证出 `spirit ≠ appetite` 与 `reason ≠ spirit`。
  2. `soul_has_three_distinct_parts` 合并给出理智、激情、欲望三者两两互异。
  3. 3 元有限见证模型 `tripartiteSoulModel`（`tripartite_soul_consistent`）核验整套三分前提在形式逻辑上是相容的。

## 5. 灵魂正义即心理健康与萨克斯谬误（441d–445e）

- **有效演绎**（`psychic_harmony_is_beneficial`，444d–445b）：柏拉图将灵魂正义定义为理智统治、激情辅助、欲望服从的“灵魂和谐”（`HasPsychicHarmony`），将其等同于灵魂健康（`HasPsychicHealth`），再由灵魂健康具有内在益处推出灵魂和谐具有内在益处（`IsIntrinsicallyBeneficial`）。这一步在逻辑上完全成立。
- **经典鸿沟（萨克斯谬误，David Sachs 1963）**：
  1. **正向隐含假设**（`PsychicHarmonyImpliesVulgarJustice`，442e–443b）：柏拉图未经证明便断言，拥有灵魂和谐的人绝不会偷窃、侵吞托管财物、背信弃义或亵渎神明（即必然满足世俗道德正义 `HasVulgarJustice`）。补上该公理推出 `psychic_to_vulgar_with_bridge`。
  2. **反向隐含假设**（`VulgarJusticeImpliesPsychicHarmony`）：要真正回答第二卷格劳孔关于“世俗正义本身是否有益”的挑战，还必须假设世俗道德正义必然蕴含灵魂和谐。补上该公理推出 `vulgar_justice_beneficial_with_bridge`。
- **Lean 结论**：2 元有限反模型 `sachsIndependenceModel` 同时构造了两个行动者——冷静理性但愿意行窃背信的 `coldRationalThief`（有心理和谐与内在益处，却无世俗正义）与因畏罚守法但内心冲突的 `conflictedLawAbider`（有世俗正义，却无心理和谐与内在益处）——通过 `psychic_harmony_implies_vulgar_not_derivable` 与 `vulgar_justice_implies_psychic_not_derivable` 严格证明“内心和谐”与“世俗道德正义”在逻辑上彼此独立。
