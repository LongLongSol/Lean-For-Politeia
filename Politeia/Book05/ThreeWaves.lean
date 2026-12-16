/-
  Politeia — Book V (451c–474b): Three Waves

  The three arguments move from task-relevant aptitude to guardian households
  and then to the union of philosophy and political power.
-/

namespace Politeia.Book05.ThreeWaves

section FirstWave

inductive Sex where
  | female
  | male

inductive Task where
  | guarding
  | shoemaking

structure GuardianPremises (Person : Type) where
  SexOf : Person → Sex
  SameOtherAptitudes : Person → Person → Prop
  RelevantDifference : Person → Person → Task → Prop
  Eligible : Person → Task → Prop
  /-- [EXPLICIT 454c–e] Among otherwise matched candidates, a difference
      irrelevant to the task does not change eligibility. Baldness and long hair
      in shoemaking illustrate why relevance has to be assessed task by task. -/
  irrelevant_difference_preserves_eligibility :
    ∀ a b task, SameOtherAptitudes a b → ¬ RelevantDifference a b task →
      (Eligible a task ↔ Eligible b task)

/-- [HIDDEN ASSUMPTION 454d–456a] Among candidates matched in other aptitudes,
    the remaining sex difference makes no relevant difference to guardian work. -/
def SexDifferenceIrrelevantToGuarding {Person : Type} (B : GuardianPremises Person) : Prop :=
  ∀ woman man, B.SexOf woman = .female → B.SexOf man = .male →
    B.SameOtherAptitudes woman man → ¬ B.RelevantDifference woman man .guarding

def WomenEligibleForGuarding {Person : Type} (B : GuardianPremises Person) : Prop :=
  ∀ woman man, B.SexOf woman = .female → B.SexOf man = .male →
    B.SameOtherAptitudes woman man → B.Eligible man .guarding → B.Eligible woman .guarding

theorem women_eligible_for_guarding_with_bridge
    {Person : Type} (B : GuardianPremises Person) (hSex : SexDifferenceIrrelevantToGuarding B) :
    WomenEligibleForGuarding B := by
  intro woman man hWoman hMan hMatched hEligible
  exact (B.irrelevant_difference_preserves_eligibility woman man .guarding hMatched
    (hSex woman man hWoman hMan hMatched)).mpr hEligible

inductive TwoCandidates where
  | woman
  | man
  deriving DecidableEq

/-- Hypothetical case: the remaining difference is relevant to guard duty alone.
    Both candidates are eligible for shoemaking despite that same difference. -/
def relevantSexDifferenceModel : GuardianPremises TwoCandidates where
  SexOf := fun
    | .woman => .female
    | .man => .male
  SameOtherAptitudes _ _ := True
  RelevantDifference a b task := task = .guarding ∧ a ≠ b
  Eligible := fun
    | .woman, .guarding => False
    | _, _ => True
  irrelevant_difference_preserves_eligibility a b task _ hIrrelevant := by
    cases task with
    | shoemaking => cases a <;> cases b <;> exact Iff.rfl
    | guarding =>
      by_cases hSame : a = b
      · subst b
        exact Iff.rfl
      · exact False.elim (hIrrelevant ⟨rfl, hSame⟩)

theorem guarding_countermodel :
    ¬ WomenEligibleForGuarding relevantSexDifferenceModel ∧
    ¬ SexDifferenceIrrelevantToGuarding relevantSexDifferenceModel := by
  constructor
  · intro hEligible
    exact hEligible .woman .man rfl rfl trivial trivial
  · intro hIrrelevant
    apply hIrrelevant .woman .man rfl rfl trivial
    exact ⟨rfl, fun h => nomatch h⟩

end FirstWave

section SecondWave

structure CityUnityPremises (Arrangement : Type) where
  AbolishesGuardianFamilies : Arrangement → Prop
  SharesJoysAndSorrows : Arrangement → Prop
  MaximallyUnified : Arrangement → Prop
  MaximizesCityGood : Arrangement → Prop
  /-- [EXPLICIT 462a–e] Sharing pleasure and pain about the same events to the
      greatest possible extent binds citizens into a maximally unified city. -/
  shared_feeling_unifies : ∀ a, SharesJoysAndSorrows a → MaximallyUnified a

/-- [HIDDEN ASSUMPTION 462a–c] Maximizing unity suffices to maximize the city's
    overall good. The ranking of unity as the greatest good is stated in the
    dialogue. The assumption isolates the resulting sufficiency claim. -/
def UnityMaximizesCityGood {Arrangement : Type} (B : CityUnityPremises Arrangement) : Prop :=
  ∀ a, B.MaximallyUnified a → B.MaximizesCityGood a

/-- [HIDDEN ASSUMPTION 463c–464b] Abolishing separate guardian households produces
    genuine shared joys and sorrows, the kind of sharing that yields civic unity. -/
def AbolishingFamilyCreatesUnity {Arrangement : Type} (B : CityUnityPremises Arrangement) : Prop :=
  ∀ a, B.AbolishesGuardianFamilies a → B.SharesJoysAndSorrows a

def AbolitionMaximizesCityGood {Arrangement : Type} (B : CityUnityPremises Arrangement) : Prop :=
  ∀ a, B.AbolishesGuardianFamilies a → B.MaximizesCityGood a

theorem abolishing_family_maximizes_good_with_bridges
    {Arrangement : Type} (B : CityUnityPremises Arrangement)
    (hFamily : AbolishingFamilyCreatesUnity B) (hUnity : UnityMaximizesCityGood B) :
    AbolitionMaximizesCityGood B := by
  intro a hAbolished
  exact hUnity a (B.shared_feeling_unifies a (hFamily a hAbolished))

inductive GuardianArrangement where
  | privateFamilies
  | commonFamilies

/-- Each index supplies a guardian and a child of the corresponding household. -/
inductive Household where
  | first
  | second

def DilutionNamesAsKin (a : GuardianArrangement) (guardian child : Household) : Prop :=
  a = .commonFamilies ∨ guardian = child

def DilutionCaresFor (a : GuardianArrangement) (guardian child : Household) : Prop :=
  a = .privateFamilies ∧ guardian = child

/-- Aristotle, Politics II.3 (1262b): common kinship names can coexist with
    diluted attachment. Here shared feeling requires each guardian to care for
    some child, and common families leave every child without that care. -/
def dilutedKinshipModel : CityUnityPremises GuardianArrangement where
  AbolishesGuardianFamilies a := a = .commonFamilies
  SharesJoysAndSorrows a := ∀ guardian, ∃ child, DilutionCaresFor a guardian child
  MaximallyUnified a := a = .privateFamilies
  MaximizesCityGood a := a = .privateFamilies
  shared_feeling_unifies _ hShared := by
    obtain ⟨_, hCare⟩ := hShared .first
    exact hCare.1

theorem diluted_kinship_names_without_care :
    ∀ guardian child, DilutionNamesAsKin .commonFamilies guardian child ∧
      ¬ DilutionCaresFor .commonFamilies guardian child := by
  intro guardian child
  refine ⟨Or.inl rfl, ?_⟩
  intro hCare
  cases hCare.1

theorem diluted_kinship_countermodel :
    UnityMaximizesCityGood dilutedKinshipModel ∧
    ¬ AbolishingFamilyCreatesUnity dilutedKinshipModel ∧
    ¬ AbolitionMaximizesCityGood dilutedKinshipModel := by
  refine ⟨fun _ hUnified => hUnified, ?_, ?_⟩
  · intro hFamily
    obtain ⟨child, hCare⟩ := hFamily .commonFamilies rfl .first
    exact (diluted_kinship_names_without_care .first child).2 hCare
  · intro hBest
    have hImpossible : GuardianArrangement.commonFamilies = .privateFamilies :=
      hBest .commonFamilies rfl
    cases hImpossible

/-- In this comparison common households achieve shared feeling and maximal
    unity, while the overall ranking favors the private-family arrangement. -/
def unityWithOtherGoodsModel : CityUnityPremises GuardianArrangement where
  AbolishesGuardianFamilies a := a = .commonFamilies
  SharesJoysAndSorrows a := a = .commonFamilies
  MaximallyUnified a := a = .commonFamilies
  MaximizesCityGood a := a = .privateFamilies
  shared_feeling_unifies _ hShared := hShared

theorem unity_with_other_goods_countermodel :
    AbolishingFamilyCreatesUnity unityWithOtherGoodsModel ∧
    ¬ UnityMaximizesCityGood unityWithOtherGoodsModel ∧
    ¬ AbolitionMaximizesCityGood unityWithOtherGoodsModel := by
  refine ⟨fun _ hAbolished => hAbolished, ?_, ?_⟩
  · intro hUnity
    have hImpossible : GuardianArrangement.commonFamilies = .privateFamilies :=
      hUnity .commonFamilies rfl
    cases hImpossible
  · intro hBest
    have hImpossible : GuardianArrangement.commonFamilies = .privateFamilies :=
      hBest .commonFamilies rfl
    cases hImpossible

end SecondWave

section ThirdWave

structure PhilosopherRulePremises (City : Type) where
  PhilosophersBecomeRulers : City → Prop
  RulersBecomePhilosophers : City → Prop
  CivicIllsCease : City → Prop
  /-- [EXPLICIT 473d–e] Civic ills cease only if political power and genuine
      philosophy coincide, by either route. -/
  cure_requires_philosophy :
    ∀ c, CivicIllsCease c → PhilosophersBecomeRulers c ∨ RulersBecomePhilosophers c

def PhilosophyInPower {City : Type} (B : PhilosopherRulePremises City) (c : City) : Prop :=
  B.PhilosophersBecomeRulers c ∨ B.RulersBecomePhilosophers c

/-- [HIDDEN ASSUMPTION 473c–e] On the sufficient-condition reading, either route
    gives philosophy enough political efficacy to end the city's ills. -/
def PhilosopherKnowledgeGuaranteesGoodRule {City : Type} (B : PhilosopherRulePremises City) :
    Prop :=
  ∀ c, PhilosophyInPower B c → B.CivicIllsCease c

theorem civic_ills_cease_iff_philosophy_rules
    {City : Type} (B : PhilosopherRulePremises City)
    (hGoodRule : PhilosopherKnowledgeGuaranteesGoodRule B) :
    ∀ c, B.CivicIllsCease c ↔ PhilosophyInPower B c :=
  fun c => ⟨B.cure_requires_philosophy c, hGoodRule c⟩

inductive TwoCities where
  | supported
  | obstructed

/-- Philosophical rule is effective in the supported city. An existing ruler
    becomes a philosopher in the obstructed city, where civic ills persist. -/
def obstructedPhilosopherRuleModel : PhilosopherRulePremises TwoCities where
  PhilosophersBecomeRulers c := c = .supported
  RulersBecomePhilosophers c := c = .obstructed
  CivicIllsCease c := c = .supported
  cure_requires_philosophy _ hCured := Or.inl hCured

theorem philosopher_rule_countermodel :
    ¬ (∀ c, obstructedPhilosopherRuleModel.CivicIllsCease c ↔
      PhilosophyInPower obstructedPhilosopherRuleModel c) ∧
    ¬ PhilosopherKnowledgeGuaranteesGoodRule obstructedPhilosopherRuleModel := by
  have hPower : PhilosophyInPower obstructedPhilosopherRuleModel .obstructed := Or.inr rfl
  have hIllsPersist : ¬ obstructedPhilosopherRuleModel.CivicIllsCease .obstructed :=
    fun h => nomatch h
  exact ⟨fun hIff => hIllsPersist ((hIff .obstructed).mpr hPower),
    fun hGoodRule => hIllsPersist (hGoodRule .obstructed hPower)⟩

end ThirdWave

end Politeia.Book05.ThreeWaves
