/-
  Politeia — Book II (357a–367e): Glaucon's Challenge
  ===================================================
  Distilling Glaucon's revival of Thrasymachus's case in Lean 4 (zero Mathlib, zero `sorry`).

  1. Tripartite Classification of Goods (357b–358a):
     Distinguishing intrinsic-only, intrinsic-and-instrumental, and instrumental-only goods.
  2. The Ring of Gyges & Social Contract (358e–360d):
     Glaucon argues that under total impunity (invisibility), the "just" and "unjust" person
     behave identically — proving justice is valued only for fear of punishment.
     Lean exposes Glaucon's own hidden assumption (`PureEgoismUnderImpunity`): his thought
     experiment assumes what it sets out to prove (no agent has intrinsic respect for justice).
  3. Stripping Reputation — The Extreme Comparison (360e–362c):
     Glaucon formally states the exact proof obligation Socrates failed to discharge in Book I:
     show that justice yields happiness EVEN WHEN stripped of all good reputation.
-/

namespace Politeia.Book02.GlauconChallenge

/-!
================================================================================
STAGE 1: Tripartite Classification of Goods (357b–358a)
================================================================================
-/

section Stage1

/-- Glaucon's three classes of goods (357b–d). -/
inductive GoodKind where
  /-- Welcomed solely for its own sake (e.g., harmless pleasures). -/
  | intrinsicOnly
  /-- Welcomed both for its own sake AND for its consequences (e.g., sight, health). -/
  | intrinsicAndInstrumental
  /-- Burdensome in itself, welcomed only for wages/consequences (e.g., medical treatment). -/
  | instrumentalOnly
  deriving DecidableEq

/-- Whether a good is valued for its own sake (intrinsically). -/
def GoodKind.isIntrinsic : GoodKind → Bool
  | .intrinsicOnly => true
  | .intrinsicAndInstrumental => true
  | .instrumentalOnly => false

/-- Socrates places justice in `intrinsicAndInstrumental` (358a), while the many place it
    in `instrumentalOnly` (358a). They disagree strictly on whether justice is intrinsic. -/
theorem socrates_vs_many_disagreement :
    GoodKind.intrinsicAndInstrumental.isIntrinsic = true ∧
    GoodKind.instrumentalOnly.isIntrinsic = false := by
  exact ⟨rfl, rfl⟩

end Stage1

/-!
================================================================================
STAGE 2: The Ring of Gyges Thought Experiment (358e–360d)
================================================================================
Glaucon's argument:
  1. Give both a "just" person and an "unjust" person the Ring of Gyges (complete impunity).
  2. Neither will resist taking whatever they want; both will act unjustly (360b–c).
  3. Therefore, nobody is willingly just — people obey justice only from compulsion / fear of punishment.

Hidden assumption exposed by Lean:
  - Glaucon's conclusion requires `PureEgoismUnderImpunity`: any agent freed from
    external sanctions (`HasImpunity`) acts unjustly (`ActsUnjustly`).
  - Without that assumption, a finite 1-agent counter-model (`intrinsicJusticeAgentModel`:
    an agent who has complete impunity yet still refrains from injustice) satisfies the
    setup of the Ring of Gyges while falsifying Glaucon's conclusion.
  - Thus the Ring of Gyges is a rhetorical intuition pump, not a deductive proof:
    it begs the question against intrinsic moral motivation.
-/

section Stage2

structure GygesBase (Agent : Type) where
  /-- Predicate: `a` possesses the Ring of Gyges (complete impunity from detection/punishment). -/
  HasImpunity : Agent → Prop
  /-- Predicate: `a` commits injustice (pleonexia). -/
  ActsUnjustly : Agent → Prop
  /-- Predicate: `a` is willingly / intrinsically just (refrains from injustice even under impunity). -/
  WillinglyJust : Agent → Prop
  /-- [EXPLICIT 360c] Definition of being willingly just: if you have impunity, you still do not act unjustly. -/
  willingly_just_def : ∀ a, WillinglyJust a → HasImpunity a → ¬ ActsUnjustly a

/-- [HIDDEN ASSUMPTION 360b–c] Psychological egoism under impunity:
    every agent given the Ring of Gyges will act unjustly. -/
def PureEgoismUnderImpunity {Agent : Type} (B : GygesBase Agent) : Prop :=
  ∀ a, B.HasImpunity a → B.ActsUnjustly a

/-- Glaucon's conclusion (360c): WITH `PureEgoismUnderImpunity`, no agent with the Ring is willingly just. -/
theorem gyges_glaucon_with_egoism
    {Agent : Type} (B : GygesBase Agent)
    (hEgo : PureEgoismUnderImpunity B)
    (a : Agent) (hRing : B.HasImpunity a) :
    ¬ B.WillinglyJust a := by
  intro hWill
  exact B.willingly_just_def a hWill hRing (hEgo a hRing)

/-- Concrete 1-agent counter-model: an intrinsically just agent holds the Ring of Gyges
    (full impunity) and still refuses to commit injustice. -/
def intrinsicJusticeAgentModel : GygesBase Unit where
  HasImpunity _ := True
  ActsUnjustly _ := False
  WillinglyJust _ := True
  willingly_just_def _ _ _ hUnjust := hUnjust

/-- Machine-checked refutation: the Ring of Gyges setup alone does NOT rule out willing justice. -/
theorem gyges_countermodel :
    intrinsicJusticeAgentModel.HasImpunity () ∧
    intrinsicJusticeAgentModel.WillinglyJust () ∧
    ¬ intrinsicJusticeAgentModel.ActsUnjustly () := by
  exact ⟨trivial, trivial, fun h => h⟩

/-- Corollary: `PureEgoismUnderImpunity` is strictly independent of `GygesBase`. -/
theorem gyges_egoism_not_derivable : ¬ PureEgoismUnderImpunity intrinsicJusticeAgentModel := by
  intro hEgo
  exact hEgo () trivial

end Stage2

/-!
================================================================================
STAGE 3: Stripping Reputation — The Exact Proof Obligation (360e–362c)
================================================================================
Glaucon demands that Socrates compare:
  - A completely just person who appears completely unjust (stripped of reputation), vs.
  - A completely unjust person who appears completely just (rewarded by reputation).

This formally separates "happiness caused by good reputation" from "happiness caused
by justice itself". If a model only guarantees `HasGoodReputation a → IsHappy a`,
it FAILS Glaucon's test — proving why Book I's superficial victory could not stand.
-/

section Stage3

structure ReputationTest (Agent : Type) where
  IsJust : Agent → Prop
  HasGoodReputation : Agent → Prop
  IsHappy : Agent → Prop

/-- Glaucon's Challenge (361b–d, 367b–e): prove justice makes an agent happy
    EVEN WITHOUT good reputation. -/
def MeetsGlauconChallenge {Agent : Type} (T : ReputationTest Agent) : Prop :=
  ∀ a, T.IsJust a → ¬ T.HasGoodReputation a → T.IsHappy a

/-- A purely reputational account of justice (`IsHappy a ↔ HasGoodReputation a`)
    strictly FAILS Glaucon's challenge on the suffering just person. -/
def reputationalOnlyModel : ReputationTest Unit where
  IsJust _ := True
  HasGoodReputation _ := False
  IsHappy _ := False

theorem reputational_account_fails_glaucon : ¬ MeetsGlauconChallenge reputationalOnlyModel := by
  intro hMeets
  exact hMeets () trivial (fun h => h)

end Stage3

end Politeia.Book02.GlauconChallenge
