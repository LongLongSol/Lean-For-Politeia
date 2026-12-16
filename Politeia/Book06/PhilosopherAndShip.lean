/-
  Politeia — Book VI (484a–497a): The Philosophical Nature & The Ship of State
  =============================================================================
  Distilling the first half of Book VI in Lean 4 (zero Mathlib, zero `sorry`).

  1. Unity of the Philosophical Nature (485a–487a):
     Socrates argues via the "channel metaphor" (485d) that anyone who genuinely loves
     truth channels all desire toward learning, leaving none for wealth, bodily pleasure,
     or cowardice — hence the truth-lover is necessarily moderate, courageous, and just.
     Lean exposes the hidden assumption (`LoveOfTruthEntailsAllMoralVirtues`) and refutes
     its necessity via a finite counter-model (`greedyCowardlyScholarModel`: a truth-loving
     scholar who nevertheless lacks moderation, courage, and justice).
  2. The Ship of State (487e–489c):
     Adeimantus objects that philosophers look useless in practice (487d). Socrates replies
     with the Ship of State: sailors who lack navigational knowledge mock the true stargazing
     pilot as useless while competing to win the shipowner's favor, yet only the navigator
     is qualified to hold the helm.
     Lean exposes the hidden assumption (`PoliticalRuleIsPureTechne`: equating political rule
     with a single-goal navigation craft while ignoring plural citizen value goals) and
     constructs a finite counter-model (`pluralistPolisModel`).
-/

namespace Politeia.Book06.PhilosopherAndShip

/-!
================================================================================
STAGE 1: Unity of the Philosophical Nature (485a–487a)
================================================================================
Explicit premises:
  - A lover of truth hates falsehood (485b–c).
  - By the channel metaphor (485d), a truth-lover's desires flow strongly toward learning.
Conclusion:
  - Every truth-lover possesses all moral virtues: moderation, courage, and justice (485d–486b).

Hidden assumption exposed by Lean:
  - `LoveOfTruthEntailsAllMoralVirtues` (485d–486b): intellectual love of truth and the
    channeling of desire toward learning necessarily extinguish all worldly appetites and
    fears, entailing moderation, courage, and justice.
  - Without it, a finite 2-type counter-model (`greedyCowardlyScholarModel`) satisfies all
    explicit premises while harboring a truth-loving scholar who is neither moderate,
    courageous, nor just.
-/

section Stage1

structure PhilosopherNatureBase (Person : Type) where
  /-- Predicate: `p` genuinely loves eternal truth / reality (485a–b). -/
  LovesTruth : Person → Prop
  /-- Predicate: `p` hates falsehood and refuses to accept it willingly (485c). -/
  HatesFalsehood : Person → Prop
  /-- Predicate: `p`'s desires flow strongly toward learning (channel metaphor, 485d). -/
  DesiresFlowToLearning : Person → Prop
  /-- Predicate: `p` is moderate and indifferent to wealth and bodily pleasures (485d–e). -/
  Moderate : Person → Prop
  /-- Predicate: `p` is courageous and magnanimous, not fearing death (486a–b). -/
  Courageous : Person → Prop
  /-- Predicate: `p` is just, gentle, and fair in dealings (486b). -/
  Just : Person → Prop
  /-- [EXPLICIT 485b–c] Anyone who loves truth hates falsehood. -/
  truth_lover_hates_falsehood : ∀ p, LovesTruth p → HatesFalsehood p
  /-- [EXPLICIT 485d] Channel metaphor: a truth-lover's desires flow toward learning. -/
  truth_lover_channels_desire : ∀ p, LovesTruth p → DesiresFlowToLearning p

/-- Conjunction of the moral virtues Socrates attributes to the true philosopher (485d–486b). -/
def HasAllMoralVirtues {Person : Type} (B : PhilosopherNatureBase Person) (p : Person) : Prop :=
  B.Moderate p ∧ B.Courageous p ∧ B.Just p

/-- [HIDDEN ASSUMPTION 485d–486b] Moral unity from intellectual eros:
    loving truth and channeling desire toward learning necessarily overwhelm all worldly
    appetites and fears, entailing moderation, courage, and justice. -/
def LoveOfTruthEntailsAllMoralVirtues {Person : Type} (B : PhilosopherNatureBase Person) : Prop :=
  ∀ p, B.LovesTruth p → B.DesiresFlowToLearning p → HasAllMoralVirtues B p

/-- Socrates's conclusion (486b–487a): WITH `LoveOfTruthEntailsAllMoralVirtues`,
    every lover of truth possesses all moral virtues. -/
theorem philosopher_virtues_with_bridge
    {Person : Type} (B : PhilosopherNatureBase Person)
    (hBridge : LoveOfTruthEntailsAllMoralVirtues B)
    (p : Person) (hTruth : B.LovesTruth p) :
    HasAllMoralVirtues B p :=
  hBridge p hTruth (B.truth_lover_channels_desire p hTruth)

/-- Concrete 2-type finite counter-model: alongside an ideal philosopher, there is a
    brilliant scholar who genuinely loves truth, hates falsehood, and channels desire into
    research, yet remains greedy (`¬ Moderate`), cowardly (`¬ Courageous`), and unfair (`¬ Just`). -/
inductive ScholarKind where
  | truePhilosopher
  | greedyCowardScholar
  deriving DecidableEq

def greedyCowardlyScholarModel : PhilosopherNatureBase ScholarKind where
  LovesTruth _ := True
  HatesFalsehood _ := True
  DesiresFlowToLearning _ := True
  Moderate s :=
    match s with
    | .truePhilosopher => True
    | .greedyCowardScholar => False
  Courageous s :=
    match s with
    | .truePhilosopher => True
    | .greedyCowardScholar => False
  Just s :=
    match s with
    | .truePhilosopher => True
    | .greedyCowardScholar => False
  truth_lover_hates_falsehood _ _ := trivial
  truth_lover_channels_desire _ _ := trivial

/-- Machine-checked refutation: without `LoveOfTruthEntailsAllMoralVirtues`, a truth-lover
    can satisfy every explicit premise while lacking moral virtue. -/
theorem philosopher_unity_countermodel :
    greedyCowardlyScholarModel.LovesTruth .greedyCowardScholar ∧
    greedyCowardlyScholarModel.HatesFalsehood .greedyCowardScholar ∧
    greedyCowardlyScholarModel.DesiresFlowToLearning .greedyCowardScholar ∧
    ¬ HasAllMoralVirtues greedyCowardlyScholarModel .greedyCowardScholar := by
  refine ⟨trivial, trivial, trivial, ?_⟩
  intro hVirt
  exact hVirt.1

/-- Corollary: `LoveOfTruthEntailsAllMoralVirtues` is strictly independent of `PhilosopherNatureBase`. -/
theorem love_of_truth_entails_virtues_not_derivable :
    ¬ LoveOfTruthEntailsAllMoralVirtues greedyCowardlyScholarModel := by
  intro hBridge
  have hVirt := hBridge .greedyCowardScholar trivial trivial
  exact hVirt.1

end Stage1

/-!
================================================================================
STAGE 2: The Ship of State (487e–489c)
================================================================================
Explicit premises:
  - A true navigator who knows the stars, seasons, and winds but lacks skill at winning
    votes is dismissed by sailors as a "useless stargazer" (488b–c).
  - There exists such an unpersuasive true navigator (488d–e).
  - There exists a vote-winning demagogue who lacks navigational knowledge (488b–d).
Conclusion:
  - The mocked stargazer IS qualified to hold the helm, and the vote-winning demagogue
    is NOT qualified to hold the helm (488e–489c).

Hidden assumption exposed by Lean:
  - `PoliticalRuleIsPureTechne` (488d–489c): assumes political governance is identical to a
    pure navigation craft with a single objective destination (ignoring plural citizen value
    goals), so technical/epistemic expertise is both necessary and sufficient for legitimate rule.
  - Without it, a 3-role finite counter-model (`pluralistPolisModel`) shows that in a polis
    with plural value goals, technical mastery alone does not confer authority over the helm.
-/

section Stage2

structure ShipOfStateBase (Person : Type) where
  /-- Predicate: `p` knows true navigation (seasons, sky, winds, stars, 488d). -/
  KnowsNavigation : Person → Prop
  /-- Predicate: `p` is skilled at persuading/winning votes from the shipowner or crew (488c–d). -/
  SkilledAtWinningVotes : Person → Prop
  /-- Predicate: `p` is mocked by the sailors as a "useless stargazer" (μετεωροσκόπος, 488e–489c). -/
  CalledUselessStargazer : Person → Prop
  /-- Predicate: `p` is legitimately qualified to hold the helm / rule the polis (488d–e). -/
  QualifiedToHoldHelm : Person → Prop
  /-- Predicate: citizens hold plural, competing value goals about which destination to pursue. -/
  PolisHasPluralValueGoals : Prop
  /-- [EXPLICIT 488b–c] A true navigator who does not flatter/win votes is called a useless stargazer. -/
  unpersuasive_navigator_mocked :
    ∀ p, KnowsNavigation p → ¬ SkilledAtWinningVotes p → CalledUselessStargazer p
  /-- [EXPLICIT 488d–e] There exists a true navigator who lacks vote-winning skill. -/
  true_navigator_unpersuasive : ∃ p, KnowsNavigation p ∧ ¬ SkilledAtWinningVotes p
  /-- [EXPLICIT 488b–d] There exists a vote-winning sailor who lacks navigational knowledge. -/
  demagogue_lacks_navigation : ∃ p, SkilledAtWinningVotes p ∧ ¬ KnowsNavigation p

/-- [HIDDEN ASSUMPTION 488d–489c] Political rule is a pure techne:
    there are no plural value goals competing over the destination of the ship of state,
    and technical/philosophical knowledge is both necessary and sufficient to hold the helm. -/
def PoliticalRuleIsPureTechne {Person : Type} (B : ShipOfStateBase Person) : Prop :=
  ¬ B.PolisHasPluralValueGoals ∧
  (∀ p, B.KnowsNavigation p ↔ B.QualifiedToHoldHelm p)

/-- Socrates's conclusion (488e–489c): WITH `PoliticalRuleIsPureTechne`, the mocked stargazer
    is qualified to hold the helm, and the vote-winning demagogue is NOT qualified. -/
theorem ship_of_state_with_techne
    {Person : Type} (B : ShipOfStateBase Person)
    (hTechne : PoliticalRuleIsPureTechne B) :
    (∃ p, B.CalledUselessStargazer p ∧ B.QualifiedToHoldHelm p) ∧
    (∃ d, B.SkilledAtWinningVotes d ∧ ¬ B.QualifiedToHoldHelm d) := by
  constructor
  · obtain ⟨p, hNav, hNoVotes⟩ := B.true_navigator_unpersuasive
    exact ⟨p, B.unpersuasive_navigator_mocked p hNav hNoVotes, (hTechne.2 p).mp hNav⟩
  · obtain ⟨d, hVotes, hNoNav⟩ := B.demagogue_lacks_navigation
    refine ⟨d, hVotes, ?_⟩
    intro hHelm
    exact hNoNav ((hTechne.2 d).mpr hHelm)

/-- Concrete 3-role finite counter-model: the polis has plural value goals (choosing which port
    to sail to is a value question, not merely a technical calculation). The stargazer knows
    navigation and is mocked, yet authority to set the ship's course belongs to an accountable
    civic delegate rather than purely technical experts. -/
inductive ShipRole where
  | stargazer
  | demagogue
  | civicDelegate
  deriving DecidableEq

def pluralistPolisModel : ShipOfStateBase ShipRole where
  KnowsNavigation r :=
    match r with
    | .stargazer => True
    | .demagogue => False
    | .civicDelegate => False
  SkilledAtWinningVotes r :=
    match r with
    | .stargazer => False
    | .demagogue => True
    | .civicDelegate => True
  CalledUselessStargazer r :=
    match r with
    | .stargazer => True
    | .demagogue => False
    | .civicDelegate => False
  QualifiedToHoldHelm r :=
    match r with
    | .stargazer => False
    | .demagogue => False
    | .civicDelegate => True
  PolisHasPluralValueGoals := True
  unpersuasive_navigator_mocked r hNav _ := by
    cases r
    · exact trivial
    · exact hNav.elim
    · exact hNav.elim
  true_navigator_unpersuasive := ⟨.stargazer, trivial, fun h => h⟩
  demagogue_lacks_navigation := ⟨.demagogue, trivial, fun h => h⟩

/-- Machine-checked refutation: in `pluralistPolisModel`, the mocked stargazer has technical
    knowledge yet is NOT qualified to hold the helm. -/
theorem ship_of_state_countermodel :
    pluralistPolisModel.PolisHasPluralValueGoals ∧
    pluralistPolisModel.KnowsNavigation .stargazer ∧
    pluralistPolisModel.CalledUselessStargazer .stargazer ∧
    ¬ pluralistPolisModel.QualifiedToHoldHelm .stargazer := by
  exact ⟨trivial, trivial, trivial, fun h => h⟩

/-- Stronger refutation: Socrates's conclusion that some mocked stargazer is qualified to hold
    the helm fails globally in `pluralistPolisModel`. -/
theorem ship_of_state_conclusion_refuted :
    ¬ (∃ p, pluralistPolisModel.CalledUselessStargazer p ∧
            pluralistPolisModel.QualifiedToHoldHelm p) := by
  intro h
  obtain ⟨p, hMocked, hHelm⟩ := h
  cases p
  · exact hHelm
  · exact hMocked
  · exact hMocked

/-- Corollary: `PoliticalRuleIsPureTechne` is strictly independent of `ShipOfStateBase`. -/
theorem political_rule_pure_techne_not_derivable :
    ¬ PoliticalRuleIsPureTechne pluralistPolisModel := by
  intro hTechne
  exact hTechne.1 trivial

end Stage2

end Politeia.Book06.PhilosopherAndShip
