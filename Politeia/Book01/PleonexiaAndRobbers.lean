/-
  Politeia — Book I (349b–352d): Pleonexia & The Band of Robbers
  ==============================================================
  Completing the middle section of the Thrasymachus debate in Lean 4 (zero Mathlib, zero `sorry`).

  1. The Outdoing / Pleonexia Argument (349b–350d):
     Socrates argues that because the just person (like the skilled musician) does not
     try to outdo their like, the just person must resemble the wise and good.
     Lean exposes the hidden analogical leap (`SharedPatternImpliesVirtue`).
  2. The Band-of-Robbers Argument (351c–352d):
     Socrates proves that TOTAL injustice destroys collective action via internal faction,
     then slides toward claiming injustice is always weaker than justice.
     Lean verifies the valid core (`total_injustice_paralyzes`) and constructs a finite
     counter-model of "selective / in-group justice" (352c's half-wicked robbers) that
     remains externally unjust yet fully effective.
-/

namespace Politeia.Book01.PleonexiaAndRobbers

/-!
================================================================================
STAGE 1: The Outdoing (Pleonexia) Analogy (349b–350d)
================================================================================
Socrates's explicit premises:
  - A skilled craftsman (musician/doctor) does NOT try to outdo another skilled
    craftsman, only the unskilled (349e–350b).
  - The just person does NOT try to outdo another just person, only the unjust (349b–c).
  - Both share the structural pattern `RestrainsAmongLikes`.

Hidden assumption exposed by Lean:
  - `SharedPatternImpliesVirtue` (350c): sharing a single relational pattern
    ("does not outdo one's like") with the wise/good entails being wise/good oneself.
  - This is a classic undistributed-middle / analogical leap: any arbitrary convention
    follower satisfies `RestrainsAmongLikes` without being wise or virtuous.
-/

section Stage1

structure PleonexiaBase (Agent : Type) where
  /-- Predicate: `a` is just. -/
  IsJust : Agent → Prop
  /-- Predicate: `a` is wise and good (σοφὸς καὶ ἀγαθός). -/
  IsWiseAndGood : Agent → Prop
  /-- Predicate: `a` does not try to outdo its own kind (only its opposite). -/
  RestrainsAmongLikes : Agent → Prop
  /-- [EXPLICIT 349b–c] The just person does not try to outdo another just person. -/
  just_restrains : ∀ a, IsJust a → RestrainsAmongLikes a
  /-- [EXPLICIT 350b] The wise/good expert does not try to outdo another expert. -/
  wise_restrains : ∀ a, IsWiseAndGood a → RestrainsAmongLikes a

/-- [HIDDEN ASSUMPTION 350c] Analogical leap: anyone sharing the `RestrainsAmongLikes`
    pattern with the wise and good must themselves be wise and good. -/
def SharedPatternImpliesVirtue {Agent : Type} (B : PleonexiaBase Agent) : Prop :=
  ∀ a, B.RestrainsAmongLikes a → B.IsWiseAndGood a

/-- Socrates's conclusion (350c–d): WITH `SharedPatternImpliesVirtue`, every just agent is wise and good. -/
theorem pleonexia_socrates_with_bridge
    {Agent : Type} (B : PleonexiaBase Agent)
    (hBridge : SharedPatternImpliesVirtue B) :
    ∀ a, B.IsJust a → B.IsWiseAndGood a := by
  intro a hJust
  exact hBridge a (B.just_restrains a hJust)

/-- Concrete 2-element counter-model: an expert (`musician`) is wise and restrains among peers,
    while a `ruleFollower` is just and restrains among peers, yet is NOT wise/good. -/
inductive PatternAgent where
  | musician
  | ruleFollower
  deriving DecidableEq

def arbitraryRuleFollowerModel : PleonexiaBase PatternAgent where
  IsJust a := a = .ruleFollower
  IsWiseAndGood a := a = .musician
  RestrainsAmongLikes _ := True
  just_restrains _ _ := trivial
  wise_restrains _ _ := trivial

/-- Machine-checked refutation: sharing the restraint pattern does NOT entail being wise and good. -/
theorem pleonexia_countermodel :
    arbitraryRuleFollowerModel.IsJust .ruleFollower ∧
    arbitraryRuleFollowerModel.RestrainsAmongLikes .ruleFollower ∧
    ¬ arbitraryRuleFollowerModel.IsWiseAndGood .ruleFollower := by
  refine ⟨rfl, trivial, ?_⟩
  intro h
  cases h

/-- Corollary: `SharedPatternImpliesVirtue` is strictly independent of `PleonexiaBase`. -/
theorem pleonexia_bridge_not_derivable : ¬ SharedPatternImpliesVirtue arbitraryRuleFollowerModel := by
  intro hBridge
  have h := hBridge .ruleFollower trivial
  cases h

end Stage1

/-!
================================================================================
STAGE 2: The Band-of-Robbers Argument (351c–352d)
================================================================================
Socrates argues:
  - Injustice breeds faction (στάσις) and hatred wherever it arises (351d).
  - A group paralyzed by internal faction cannot accomplish any joint action (351d–352a).
  - Therefore, a completely unjust band of robbers is powerless.

What Lean verifies vs. what it exposes:
  - `total_injustice_paralyzes`: VALID. If injustice holds universally (even inside
    the band), internal faction prevents collective action.
  - Hidden slide (352b–c): Concluding that "no effective group can be externally unjust"
    requires `NoSelectiveInjustice` (no group can be fair internally while predatory
    externally). Plato himself half-acknowledges this at 352c ("half-wicked", ἡμιμόχθηροι).
  - We construct `selectiveRobberModel` (internally fair, externally predatory,
    fully capable of joint action) to prove the exact boundary of Socrates's argument.
-/

section Stage2

structure RobberBandBase (Band : Type) where
  /-- Predicate: members treat EACH OTHER unjustly (internal injustice). -/
  InternallyUnjust : Band → Prop
  /-- Predicate: members treat outsiders/victims unjustly (external injustice). -/
  ExternallyUnjust : Band → Prop
  /-- Predicate: the band suffers internal faction (στάσις). -/
  HasInternalFaction : Band → Prop
  /-- Predicate: the band can execute coordinated joint action. -/
  CanActJointly : Band → Prop
  /-- [EXPLICIT 351d] Internal injustice causes internal faction. -/
  internal_injustice_causes_faction : ∀ b, InternallyUnjust b → HasInternalFaction b
  /-- [EXPLICIT 351d–352a] Internal faction prevents coordinated joint action. -/
  faction_blocks_action : ∀ b, HasInternalFaction b → ¬ CanActJointly b

/-- Valid core (351c–352a): a TOTALLY unjust band (unjust even internally) cannot act jointly. -/
theorem total_injustice_paralyzes
    {Band : Type} (B : RobberBandBase Band) (b : Band)
    (hTotal : B.InternallyUnjust b ∧ B.ExternallyUnjust b) :
    ¬ B.CanActJointly b :=
  B.faction_blocks_action b (B.internal_injustice_causes_faction b hTotal.1)

/-- [HIDDEN ASSUMPTION 352b–c] Spillover premise: external injustice inevitably infects
    internal relations (ruling out "honor among thieves"). -/
def ExternalSpillsToInternal {Band : Type} (B : RobberBandBase Band) : Prop :=
  ∀ b, B.ExternallyUnjust b → B.InternallyUnjust b

/-- Stronger conclusion: WITH `ExternalSpillsToInternal`, even externally unjust bands are paralyzed. -/
theorem robbers_paralyzed_with_spillover
    {Band : Type} (B : RobberBandBase Band)
    (hSpill : ExternalSpillsToInternal B) (b : Band)
    (hExt : B.ExternallyUnjust b) :
    ¬ B.CanActJointly b :=
  B.faction_blocks_action b (B.internal_injustice_causes_faction b (hSpill b hExt))

/-- Concrete 1-element counter-model ("honor among thieves" / 352c half-wicked band):
    fair internally, predatory externally, and fully capable of joint action. -/
def selectiveRobberModel : RobberBandBase Unit where
  InternallyUnjust _ := False
  ExternallyUnjust _ := True
  HasInternalFaction _ := False
  CanActJointly _ := True
  internal_injustice_causes_faction _ h := h
  faction_blocks_action _ h _ := h

/-- Machine-checked refutation: without `ExternalSpillsToInternal`, an externally unjust band CAN act jointly. -/
theorem robbers_selective_countermodel :
    selectiveRobberModel.ExternallyUnjust () ∧
    selectiveRobberModel.CanActJointly () ∧
    ¬ selectiveRobberModel.InternallyUnjust () := by
  exact ⟨trivial, trivial, fun h => h⟩

/-- Corollary: `ExternalSpillsToInternal` is independent of `RobberBandBase`. -/
theorem robbers_spillover_not_derivable : ¬ ExternalSpillsToInternal selectiveRobberModel := by
  intro hSpill
  exact hSpill () trivial

end Stage2

end Politeia.Book01.PleonexiaAndRobbers
