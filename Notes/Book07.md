# 第七卷完整蒸馏笔记（514a–541b）

对应代码

- [CaveAndReturn.lean](../Politeia/Book07/CaveAndReturn.lean)（514a–521b）
- [CurriculumAndDialectic.lean](../Politeia/Book07/CurriculumAndDialectic.lean)（521c–535a）

第七卷从洞穴中的教育转向讲到哲学家为何必须重返洞穴，随后规定通往辩证法的课程及执政者的选拔制度。既然哲学生活更好，城邦凭什么要求哲学家离开它去执政？格劳孔的质问贯穿全卷的政治设计。

---

## 1. 洞穴比喻与整个灵魂的转向（514a–518d）

- **原文主张**　囚徒把墙上的影子当作实在。获释者先因光而眩目，逐渐看清影像、实物，最终直视太阳。苏格拉底用太阳比拟善的理型。正如眼睛须随全身转动，教育也要让整个灵魂带着已有的认识能力转向善（`periagoge`）。[洞穴比喻（514a）](https://plato.johnhboyer.com/Republic/book/7/#col-514a)、[教育的转向（518c）](https://plato.johnhboyer.com/Republic/book/7/#col-518c)
- **隐含假设**（`TurningTowardGoodGuaranteesVision`）　若要仅凭已有理性能力和朝向善就推出对善的知识，还须保证这样的朝向足以让人无障碍地看清善。形式化把朝向、看清、获得知识分别写成三个谓词。
- **Lean 结论**　补上这项保证，`turning_yields_knowledge_with_bridge` 从已有能力与转向推出知识。反模型 `dazzlingLightModel` 中，两名学习者都已转向善，一人仍然眩目，另一人已适应光线。`turning_toward_good_countermodel` 证伪转向保证，也证伪仅凭已有能力与转向即可获得知识的推论。这个反例对应比喻本身安排的适应过程。

## 2. 重返洞穴与正义的幸福张力（519c–521b）

- **明说前提**　哲学家愿留在洞外沉思善。格劳孔把强迫他们下洞视为迫使他们过较差的生活（519d），苏格拉底也承认未来的统治者有优于执政的生活（521a–b）。城邦的法律着眼于全城福祉（519e–520a），城邦培养了这些哲学家，故有正当理由要求他们轮流治理（520a–c）。苏格拉底同时主张，统治者最不热衷掌权的城邦治理得最好（520d）。[重返洞穴（519c–521b）](https://plato.johnhboyer.com/Republic/book/7/#col-519c)
- **归谬**（`justice_and_immediate_maximization_incompatible`）　模型把比较固定在轮值当下的两个行动，并把沉思的优势写成严格不等式。`justice_requires_return` 从培养与轮值义务推出此时执政才正义。若每次行义都最大化个人当下幸福，正义的执政至少与继续沉思一样幸福，同一个比较便产生矛盾。归谬针对逐次行动最大化这一强命题。全书关于正义人生整体是否更幸福的问题仍可单独提出。
- **化解桥接**（`CivicDebtOverridesPersonalContemplation`）　将苏格拉底的公民义务答复写成比较时的约束。合法轮值到来时，执政是合乎义务的选项，继续纯沉思被排除在这一比较之外。`just_return_maximizes_admissible_happiness_with_bridge` 证明执政既是正义所要求的，也在合乎公民义务的选项中最大化当下幸福。`civic_priority_keeps_just_return_and_personal_cost` 给出这个受约束结论与严格个人代价并存的有限模型。
- **有限反模型**（`unrestricted_return_countermodel`）　一个城邦培养一名正在轮值的哲学家。执政是正义的，幸福值为 0，继续沉思的幸福值为 1。两项行动都纳入比较时，轮值义务仍然成立，当下幸福最大化、桥接条件与受约束的最大化结论都失败。`reluctant_rulers_govern_best` 单独记录城邦治理的主张。

## 3. 感觉经验中的召唤者（523a–525a）

- **明说前提**　同一根手指在较短的手指旁显得大，在较长的手指旁显得小。大小交错促使理智追问大和小本身是什么。仅仅辨认出一根手指时，感觉已经足以回答眼前的问题。`middle_finger_summons_intellect` 给出这组对照。苏格拉底随后用“一”与“多”在感觉中的并现引出算术训练。[召唤理智（523a–525a）](https://plato.johnhboyer.com/Republic/book/7/#col-523a)
- **隐含假设**（`SensoryContradictionLeadsToForms`）　要从理智开始发问推出大与小有独立存在的理型，还须承认这种追问必然要求一个独立于具体比较关系的对象。`independent_size_forms_with_bridge` 给出这一步。
- **有限反模型**（`relational_size_countermodel`）　三根手指的长度分别为 1、2、3。长度为 2 的手指同时满足“大于第一根”和“小于第三根”，因而唤起对大小的追问。模型仅用带比较对象的关系解释两种呈现，独立理型的结论和桥接条件都不成立。

## 4. 数学五艺与辩证法（521c–535a）

- **课程次序**　算术与数使灵魂思考单位，平面几何研究恒常的对象，立体几何研究有深度的形体，天文研究立体的运动，和声研究数的比例与协和。天文和和声都要从可见、可闻的材料进到理智可研究的问题。五艺的相互关系也在预备训练之列（522c–531d）。[算术起点（522c）](https://plato.johnhboyer.com/Republic/book/7/#col-522c)、[五艺与辩证法的衔接（531c）](https://plato.johnhboyer.com/Republic/book/7/#col-531c)
- **明说前提**　数学诸艺使用假设并让它们作为既定的推导起点（`TreatsHypothesesAsUnquestioned`）。辩证法撤去假设作为最终依据的地位，追问到第一原理，并能说明对象的本质（`AccountsForEssence`）。苏格拉底把数学的推理性思维（`dianoia`）放在意见与严格知识之间。对于善，辩证者还须能辨明善的理型，并使其说明经受诘难（533b–534d）。[假设、第一原理与知识（533c–534d）](https://plato.johnhboyer.com/Republic/book/7/#col-533c)
- **隐含假设**（`TrueKnowledgeRequiresUnassumedFoundation`）　严格知识必须有一个可追溯至第一原理、无未经审问假设的基础。`strict_knowledge_only_with_dialectic` 用这个条件排除五艺的严格知识资格，并在所比较的六种方法中确认辩证法的资格。
- **有限反模型**（`axiomatic_mathematics_countermodel`）　六种方法都保有原文描述的方法特征。模型承认算术在既定规则下确立的结果，例如一加一等于二，也可算作知识。于是严格知识的基础条件与辩证法独占知识的结论同时失败。

## 5. 哲学家的选拔、实务训练与轮值（535a–541b）

- **选拔与学习**　苏格拉底要求兼有学习能力与坚毅品格，主张儿童在游戏中接触预备科目。二十岁筛选后综观各学科的关联，三十岁再筛选并学习五年辩证法。他担心过早接触诘辩会让年轻人把反驳当作游戏，瓦解既有信念后又无从找到新的依据（535a–539e）。[选拔与学习（535a–539e）](https://plato.johnhboyer.com/Republic/book/7/#col-535a)
- **重返洞穴的安排**　候选人随后在军事与其他公职中历练十五年。五十岁时，通过考验者以善本身为范型安排城邦和自身的生活，大部分时间从事哲学，轮到自己便承担政务并培养继任者。同一安排适用于具备相应资质的女性（539e–540c）。[实务训练与轮值（539e–540c）](https://plato.johnhboyer.com/Republic/book/7/#col-539e)
- **建城设想**　卷末设想由掌权的哲学家把年逾十岁的居民送往乡间，使留下的孩子依新制度成长。格劳孔以条件语气同意这个建城方案（540d–541b）。[建城设想（540d–541b）](https://plato.johnhboyer.com/Republic/book/7/#col-540d)
