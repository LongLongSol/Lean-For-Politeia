/-
  Politeia — Book VII (514a–521b): The Cave, Education & Return
  ============================================================================
  1. Education turns an existing capacity toward the Good (514a–518d).
     A dazzled learner can face the light before being able to see clearly.
  2. Returning to govern is a just civic duty with an immediate personal cost
     (519c–521b). Treating the duty as a constraint on the choice preserves
     the strict immediate advantage of contemplation.
-/

namespace Politeia.Book07.CaveAndReturn

/-!
================================================================================
STAGE 1: Education as Turning the Whole Soul (514a–518d)
================================================================================
-/

section Stage1

structure EducationPremises (Soul : Type) where
  HasRationalCapacity : Soul → Prop
  /-- The whole soul is oriented toward the Good. -/
  periagoge : Soul → Prop
  SeesGoodClearly : Soul → Prop
  KnowsGood : Soul → Prop
  /-- [EXPLICIT 518c–d] The power of learning is already present in each soul. -/
  rational_capacity_already_present : ∀ s, HasRationalCapacity s
  /-- [EXPLICIT 517b–c] Clear intellectual vision of the Good is knowledge of it. -/
  vision_of_good_yields_knowledge : ∀ s, SeesGoodClearly s → KnowsGood s

/-- [HIDDEN ASSUMPTION 515c–516b, 518c–d] For a soul with the capacity to learn,
    orientation toward the Good suffices for clear vision. -/
def TurningTowardGoodGuaranteesVision {Soul : Type} (B : EducationPremises Soul) : Prop :=
  ∀ s, B.HasRationalCapacity s → B.periagoge s → B.SeesGoodClearly s

theorem turning_yields_knowledge_with_bridge
    {Soul : Type} (B : EducationPremises Soul)
    (hVision : TurningTowardGoodGuaranteesVision B) :
    ∀ s, B.periagoge s → B.KnowsGood s :=
  fun s hTurn =>
    B.vision_of_good_yields_knowledge s (hVision s (B.rational_capacity_already_present s) hTurn)

inductive Learner where
  | dazzled
  | acclimated

/-- Both learners have turned toward the Good. The first is still dazzled. -/
def dazzlingLightModel : EducationPremises Learner where
  HasRationalCapacity _ := True
  periagoge _ := True
  SeesGoodClearly s := s = .acclimated
  KnowsGood s := s = .acclimated
  rational_capacity_already_present _ := trivial
  vision_of_good_yields_knowledge _ hClear := hClear

theorem turning_toward_good_countermodel :
    ¬ (∀ s, dazzlingLightModel.periagoge s → dazzlingLightModel.KnowsGood s) ∧
    ¬ TurningTowardGoodGuaranteesVision dazzlingLightModel := by
  constructor
  · intro hKnowledge
    have h : Learner.dazzled = Learner.acclimated := hKnowledge .dazzled trivial
    cases h
  · intro hVision
    have h : Learner.dazzled = Learner.acclimated :=
      hVision .dazzled (dazzlingLightModel.rational_capacity_already_present .dazzled) trivial
    cases h

end Stage1

/-!
================================================================================
STAGE 2: Just Rotation and the Cost of Returning (519c–521b)
================================================================================
-/

section Stage2

/-- The two available actions at a philosopher's turn to serve. -/
inductive Activity where
  | contemplate
  | govern

structure ReturnPremises (Philosopher City : Type) where
  idealCity : City
  CultivatedBy : Philosopher → City → Prop
  MayRequireRotation : City → Philosopher → Prop
  OnRotation : Philosopher → Prop
  IsJust : Philosopher → Activity → Prop
  ImmediateHappiness : Philosopher → Activity → Nat
  CivicallyAdmissible : Philosopher → Activity → Prop
  LeastEagerRulers : City → Prop
  BestGoverned : City → Prop
  /-- [EXPLICIT 519d, 521a–b] The preference for the philosophical life is
      represented as a strict immediate advantage in the choice at hand. -/
  contemplation_happier : ∀ p, ImmediateHappiness p .govern < ImmediateHappiness p .contemplate
  /-- [EXPLICIT 520a–c] The ideal city has educated its philosophers. -/
  city_cultivated_philosophers : ∀ p, CultivatedBy p idealCity
  /-- [EXPLICIT 520a–c] That education gives the city a just claim to service. -/
  cultivation_justifies_rotation : ∀ p, CultivatedBy p idealCity → MayRequireRotation idealCity p
  /-- [EXPLICIT 520c–e] A just demand binds the philosopher whose turn it is.
      In this two-action choice, remaining in contemplation would evade the duty. -/
  just_rotation_binds : ∀ p, MayRequireRotation idealCity p → OnRotation p →
    IsJust p .govern ∧ ¬ IsJust p .contemplate
  /-- [EXPLICIT 520c] Each takes a turn. The modeled rotation has a current incumbent. -/
  some_philosopher_on_rotation : ∃ p, OnRotation p
  /-- [EXPLICIT 520d] A city with the least eager rulers is best governed. -/
  least_eager_rule_is_best : ∀ c, LeastEagerRulers c → BestGoverned c
  /-- [EXPLICIT 520e–521b] The chosen philosophers regard holding office as a necessity. -/
  ideal_city_rulers_least_eager : LeastEagerRulers idealCity

/-- The thesis tested by the return: every just action maximizes immediate personal
    happiness over both available actions. -/
def JusticeMaximizesImmediateHappiness {Philosopher City : Type}
    (B : ReturnPremises Philosopher City) : Prop :=
  ∀ p action, B.IsJust p action →
    ∀ alternative, B.ImmediateHappiness p alternative ≤ B.ImmediateHappiness p action

/-- On their turn, philosophers are justly bound to govern in the two-action choice. -/
def JusticeRequiresReturn {Philosopher City : Type} (B : ReturnPremises Philosopher City) : Prop :=
  ∀ p, B.OnRotation p → B.IsJust p .govern ∧ ¬ B.IsJust p .contemplate

theorem justice_requires_return
    {Philosopher City : Type} (B : ReturnPremises Philosopher City) :
    JusticeRequiresReturn B :=
  fun p hTurn =>
    B.just_rotation_binds p (B.cultivation_justifies_rotation p (B.city_cultivated_philosophers p)) hTurn

theorem reluctant_rulers_govern_best
    {Philosopher City : Type} (B : ReturnPremises Philosopher City) :
    B.BestGoverned B.idealCity :=
  B.least_eager_rule_is_best B.idealCity B.ideal_city_rulers_least_eager

theorem justice_and_immediate_maximization_incompatible
    {Philosopher City : Type} (B : ReturnPremises Philosopher City) :
    ¬ (JusticeMaximizesImmediateHappiness B ∧ JusticeRequiresReturn B) := by
  intro hPrinciples
  obtain ⟨p, hTurn⟩ := B.some_philosopher_on_rotation
  have hJust := (hPrinciples.2 p hTurn).1
  have hMax := hPrinciples.1 p .govern hJust .contemplate
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (B.contemplation_happier p) hMax)

/-- [HIDDEN ASSUMPTION 519e–520e] In a happiness comparison constrained by civic
    duty, a rightful demand on one's turn makes governing admissible and excludes
    uninterrupted contemplation. -/
def CivicDebtOverridesPersonalContemplation {Philosopher City : Type}
    (B : ReturnPremises Philosopher City) : Prop :=
  ∀ p, B.MayRequireRotation B.idealCity p → B.OnRotation p →
    B.CivicallyAdmissible p .govern ∧ ¬ B.CivicallyAdmissible p .contemplate

def ReturnMaximizesAdmissibleHappiness {Philosopher City : Type}
    (B : ReturnPremises Philosopher City) : Prop :=
  ∀ p, B.OnRotation p → B.CivicallyAdmissible p .govern ∧
    ∀ alternative, B.CivicallyAdmissible p alternative →
      B.ImmediateHappiness p alternative ≤ B.ImmediateHappiness p .govern

theorem just_return_maximizes_admissible_happiness_with_bridge
    {Philosopher City : Type} (B : ReturnPremises Philosopher City)
    (hDebt : CivicDebtOverridesPersonalContemplation B) :
    JusticeRequiresReturn B ∧ ReturnMaximizesAdmissibleHappiness B := by
  refine ⟨justice_requires_return B, ?_⟩
  intro p hTurn
  have hClaim := B.cultivation_justifies_rotation p (B.city_cultivated_philosophers p)
  obtain ⟨hGovern, hContemplate⟩ := hDebt p hClaim hTurn
  refine ⟨hGovern, ?_⟩
  intro alternative hAdmissible
  cases alternative with
  | contemplate => exact (hContemplate hAdmissible).elim
  | govern => exact Nat.le_refl _

/-- One philosopher, one city, and two actions. Both actions enter the comparison,
    and contemplation scores one while governing scores zero. -/
def unrestrictedReturnModel : ReturnPremises Unit Unit where
  idealCity := ()
  CultivatedBy _ _ := True
  MayRequireRotation _ _ := True
  OnRotation _ := True
  IsJust _ a := a = .govern
  ImmediateHappiness _ a :=
    match a with
    | .contemplate => 1
    | .govern => 0
  CivicallyAdmissible _ _ := True
  LeastEagerRulers _ := True
  BestGoverned _ := True
  contemplation_happier _ := by decide
  city_cultivated_philosophers _ := trivial
  cultivation_justifies_rotation _ _ := trivial
  just_rotation_binds _ _ _ := ⟨rfl, fun h => nomatch h⟩
  some_philosopher_on_rotation := ⟨(), trivial⟩
  least_eager_rule_is_best _ _ := trivial
  ideal_city_rulers_least_eager := trivial

theorem unrestricted_return_countermodel :
    JusticeRequiresReturn unrestrictedReturnModel ∧
    ¬ JusticeMaximizesImmediateHappiness unrestrictedReturnModel ∧
    ¬ CivicDebtOverridesPersonalContemplation unrestrictedReturnModel ∧
    ¬ ReturnMaximizesAdmissibleHappiness unrestrictedReturnModel := by
  have hReturn := justice_requires_return unrestrictedReturnModel
  have hNotMax : ¬ ((1 : Nat) ≤ 0) := by decide
  refine ⟨hReturn, ?_, ?_, ?_⟩
  · intro hMax
    exact justice_and_immediate_maximization_incompatible unrestrictedReturnModel ⟨hMax, hReturn⟩
  · intro hDebt
    exact (hDebt () trivial trivial).2 trivial
  · intro hMax
    exact hNotMax ((hMax () trivial).2 .contemplate trivial)

def civicPriorityModel : ReturnPremises Unit Unit :=
  { unrestrictedReturnModel with CivicallyAdmissible := fun _ a => a = .govern }

theorem civic_priority_keeps_just_return_and_personal_cost :
    CivicDebtOverridesPersonalContemplation civicPriorityModel ∧
    JusticeRequiresReturn civicPriorityModel ∧
    ReturnMaximizesAdmissibleHappiness civicPriorityModel ∧
    civicPriorityModel.ImmediateHappiness () .govern <
      civicPriorityModel.ImmediateHappiness () .contemplate := by
  have hDebt : CivicDebtOverridesPersonalContemplation civicPriorityModel :=
    fun _ _ _ => ⟨rfl, fun h => nomatch h⟩
  obtain ⟨hReturn, hMax⟩ := just_return_maximizes_admissible_happiness_with_bridge civicPriorityModel hDebt
  exact ⟨hDebt, hReturn, hMax, civicPriorityModel.contemplation_happier ()⟩

end Stage2

end Politeia.Book07.CaveAndReturn
