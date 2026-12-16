/-
  Politeia — Book II (368d–383c): City-Soul Analogy, Specialization & Theology
  ============================================================================
  Distilling the constructive turn of Book II in Lean 4 (zero Mathlib, zero `sorry`).

  1. The City-Soul Analogy (368d–369a):
     Socrates reads justice in the "larger letters" of the city to find justice in the soul.
     Lean exposes the hidden isomorphism (`CitySoulIsomorphism`) and refutes necessity via
     an emergent-property counter-model (fallacy of division).
  2. Origin of the City & Specialization — One Person, One Craft (369b–370c):
     Non-self-sufficiency + differing aptitudes do NOT alone entail strict one-person-one-craft
     optimality without ruling out polymaths / zero switching costs.
  3. Theology — God Causes Only Good & Divine Immutability (379a–381c):
     - 3a (379b–c): Valid deduction that God causes only good (with distinction between
       true evil and beneficial discipline at 380b).
     - 3b (380d–381c): Divine immutability ("God cannot change because any change from the
       best must be for the worse") hides a uniqueness assumption (`UniqueBestState`)!
       Without uniqueness, a 2-state finite counter-model lets God change between two
       equally-best states without becoming worse.
-/

namespace Politeia.Book02.CityAndTheology

/-!
================================================================================
STAGE 1: The City-Soul Analogy (368d–369a)
================================================================================
-/

section Stage1

structure CitySoulBase (City Soul : Type) where
  CityJust : City → Prop
  SoulJust : Soul → Prop
  /-- Structural correspondence between a city and a soul. -/
  Corresponds : City → Soul → Prop

/-- [HIDDEN ASSUMPTION 368e–369a] Methodological isomorphism:
    justice in the city has the exact same form as justice in the soul. -/
def CitySoulIsomorphism {City Soul : Type} (B : CitySoulBase City Soul) : Prop :=
  ∀ c s, B.Corresponds c s → (B.CityJust c ↔ B.SoulJust s)

/-- Socrates's inference (369a): WITH `CitySoulIsomorphism`, finding justice in the city
    transfers directly to the corresponding soul. -/
theorem city_to_soul_with_isomorphism
    {City Soul : Type} (B : CitySoulBase City Soul)
    (hIso : CitySoulIsomorphism B) {c : City} {s : Soul}
    (hCorr : B.Corresponds c s) (hCity : B.CityJust c) :
    B.SoulJust s :=
  (hIso c s hCorr).mp hCity

/-- Concrete finite counter-model (fallacy of division / emergent macro-property):
    a macro-level collective property (`CityJust`) holds without transferring to the micro-level (`SoulJust`). -/
def emergentPropertyModel : CitySoulBase Unit Unit where
  CityJust _ := True
  SoulJust _ := False
  Corresponds _ _ := True

theorem city_soul_isomorphism_not_derivable : ¬ CitySoulIsomorphism emergentPropertyModel := by
  intro hIso
  exact (hIso () () trivial).mp trivial

end Stage1

/-!
================================================================================
STAGE 2: Origin of the City & Specialization (369b–370c)
================================================================================
Explicit premises:
  - No individual is self-sufficient (369b).
  - Individuals differ in natural aptitudes (370a–b).
Conclusion:
  - Strict specialization (each person performs at most one craft) is strictly optimal (370c).

Hidden assumption exposed by Lean:
  - `NoVersatileOptimalAgent` (370b–c): no individual can perform two crafts optimally
    (assuming prohibitive switching costs / strict comparative advantage).
  - Without it, a 2-craft finite model (`versatileArtisanModel`) satisfies non-self-sufficiency
    and differing aptitudes while a versatile artisan outperforms strict single-craft division.
-/

section Stage2

structure CityOriginBase (Citizen Craft : Type) where
  /-- Predicate: `c` is self-sufficient alone. -/
  SelfSufficient : Citizen → Prop
  /-- Predicate: `c` has natural aptitude for craft `k`. -/
  HasAptitude : Citizen → Craft → Prop
  /-- Predicate: strict one-person-one-craft assignment is strictly optimal. -/
  StrictSpecializationOptimal : Prop
  /-- [EXPLICIT 369b] No individual is self-sufficient. -/
  none_self_sufficient : ∀ c, ¬ SelfSufficient c
  /-- [EXPLICIT 370a–b] There exist two citizens with differing natural aptitudes. -/
  aptitudes_differ : ∃ c₁ c₂ k, HasAptitude c₁ k ∧ ¬ HasAptitude c₂ k

/-- [HIDDEN ASSUMPTION 370b–c] Strict specialization law: non-self-sufficiency plus
    differing aptitudes force one-person-one-craft to be strictly optimal. -/
def SpecializationBridge {Citizen Craft : Type} (B : CityOriginBase Citizen Craft) : Prop :=
  (∀ c, ¬ B.SelfSufficient c) →
  (∃ c₁ c₂ k, B.HasAptitude c₁ k ∧ ¬ B.HasAptitude c₂ k) →
  B.StrictSpecializationOptimal

theorem specialization_with_bridge
    {Citizen Craft : Type} (B : CityOriginBase Citizen Craft)
    (hBridge : SpecializationBridge B) :
    B.StrictSpecializationOptimal :=
  hBridge B.none_self_sufficient B.aptitudes_differ

inductive TwoCitizens where
  | polymath
  | specialist
  deriving DecidableEq

inductive TwoCrafts where
  | farming
  | weaving
  deriving DecidableEq

/-- Concrete finite counter-model: neither citizen is self-sufficient and their aptitudes differ
    (polymath can weave, specialist cannot), yet strict one-craft restriction is NOT optimal. -/
def versatileArtisanModel : CityOriginBase TwoCitizens TwoCrafts where
  SelfSufficient _ := False
  HasAptitude c k :=
    match c, k with
    | .polymath, _ => True
    | .specialist, .farming => True
    | .specialist, .weaving => False
  StrictSpecializationOptimal := False
  none_self_sufficient _ h := h
  aptitudes_differ := ⟨.polymath, .specialist, .weaving, trivial, fun h => h⟩

theorem specialization_not_derivable : ¬ SpecializationBridge versatileArtisanModel := by
  intro hBridge
  exact hBridge versatileArtisanModel.none_self_sufficient versatileArtisanModel.aptitudes_differ

end Stage2

/-!
================================================================================
STAGE 3: Theology — God Causes Only Good & Divine Immutability (379a–381c)
================================================================================
-/

section Stage3

/-- Stage 3a (379b–c): God is good, and what is good causes no true evil.
    Valid deduction once "true evil" is separated from beneficial punishment (380b). -/
structure TheologyGoodPremises (Entity Event : Type) where
  IsGood : Entity → Prop
  Causes : Entity → Event → Prop
  IsTrueEvil : Event → Prop
  god : Entity
  /-- [EXPLICIT 379b] God is good. -/
  god_is_good : IsGood god
  /-- [EXPLICIT 379b] Nothing good is the cause of true evil. -/
  good_causes_no_evil : ∀ x e, IsGood x → Causes x e → ¬ IsTrueEvil e

/-- Machine-checked valid deduction (379c): God causes no true evil. -/
theorem god_causes_no_true_evil
    {Entity Event : Type} (P : TheologyGoodPremises Entity Event) :
    ∀ e, P.Causes P.god e → ¬ P.IsTrueEvil e :=
  fun e hCause => P.good_causes_no_evil P.god e P.god_is_good hCause

/-- Stage 3b (380d–381c): Divine Immutability.
    Socrates argues: God is in the best state, and a perfect being never willingly changes
    to a worse state; therefore God NEVER changes state at all.

    Hidden assumption exposed by Lean:
    - `UniqueBestState` (381b–c): assumes there is AT MOST ONE maximally good state
      (a strict total order at the top, no ties).
    - Without `UniqueBestState`, a 2-state finite counter-model (`twoEquallyBestStatesModel`)
      satisfies all of Socrates's premises while allowing God to change from one best state
      to another distinct best state without ever becoming worse! -/
structure ImmutabilityBase (State : Type) where
  /-- Predicate: state `s` is maximally good ("in the best possible condition"). -/
  IsBest : State → Prop
  /-- Predicate: state `s₂` is strictly worse than `s₁`. -/
  StrictlyWorse : State → State → Prop
  /-- God's initial state. -/
  godState : State
  /-- Predicate: God can willingly transition to state `s`. -/
  GodCanChangeTo : State → Prop
  /-- [EXPLICIT 381b] God is in a best state. -/
  god_is_best : IsBest godState
  /-- [EXPLICIT 381c] Any non-best state is strictly worse than a best state. -/
  non_best_is_worse : ∀ s₁ s₂, IsBest s₁ → ¬ IsBest s₂ → StrictlyWorse s₂ s₁
  /-- [EXPLICIT 381c] God will not willingly change to a state strictly worse than God's current state. -/
  god_refuses_worse : ∀ s, StrictlyWorse s godState → ¬ GodCanChangeTo s

/-- [HIDDEN ASSUMPTION 381b–c] Uniqueness of the best state: no two distinct states are both best. -/
def UniqueBestState {State : Type} (B : ImmutabilityBase State) : Prop :=
  ∀ s₁ s₂, B.IsBest s₁ → B.IsBest s₂ → s₁ = s₂

/-- Socrates's conclusion (381c): WITH `UniqueBestState`, God cannot willingly change to any distinct state. -/
theorem divine_immutability_with_uniqueness
    {State : Type} (B : ImmutabilityBase State)
    (hUniq : UniqueBestState B)
    (s : State) (hDiff : s ≠ B.godState) :
    ¬ B.GodCanChangeTo s := by
  have hNotBest : ¬ B.IsBest s := by
    intro hBest
    exact hDiff (hUniq s B.godState hBest B.god_is_best)
  exact B.god_refuses_worse s (B.non_best_is_worse B.godState s B.god_is_best hNotBest)

/-- Concrete 2-state finite counter-model: two distinct states (`bestA`, `bestB`) are
    EQUALLY best. God transitions from `bestA` to `bestB` without becoming worse! -/
inductive TwoBestStates where
  | bestA
  | bestB
  deriving DecidableEq

def twoEquallyBestStatesModel : ImmutabilityBase TwoBestStates where
  IsBest _ := True
  StrictlyWorse _ _ := False
  godState := .bestA
  GodCanChangeTo s := s = .bestB
  god_is_best := trivial
  non_best_is_worse _ _ _ hNotBest := hNotBest trivial
  god_refuses_worse _ hWorse _ := hWorse

/-- Machine-checked refutation: without `UniqueBestState`, God CAN change to a distinct state. -/
theorem divine_immutability_countermodel :
    TwoBestStates.bestB ≠ twoEquallyBestStatesModel.godState ∧
    twoEquallyBestStatesModel.GodCanChangeTo .bestB := by
  refine ⟨?_, rfl⟩
  intro h
  cases h

/-- Corollary: `UniqueBestState` is strictly independent of `ImmutabilityBase`. -/
theorem unique_best_state_not_derivable : ¬ UniqueBestState twoEquallyBestStatesModel := by
  intro hUniq
  have h := hUniq .bestA .bestB trivial trivial
  cases h

end Stage3

end Politeia.Book02.CityAndTheology
