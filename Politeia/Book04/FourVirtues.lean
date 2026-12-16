/-
  Politeia — Book IV (419a–434d): Whole-City Happiness & The Four Civic Virtues
  =============================================================================
  Distilling the first half of Book IV in Lean 4 (zero Mathlib, zero `sorry`).

  1. Whole-City Happiness vs. Part Happiness — The Painted Statue Analogy (419a–421c):
     Adeimantus objects that the guardians are not made maximally happy. Socrates replies
     that the founder aims at the happiness of the whole city, not any single class.
     Lean exposes the hidden holistic-override premise (`WholeOverridesPartHappiness`) and
     refutes its derivability via a rights-constrained counter-model (`partRightsConstraintModel`).
  2. The Four Civic Virtues & The Residue Argument (427e–434d):
     - 2a (428b–432b): Locating wisdom exclusively in rulers, courage exclusively in auxiliaries,
       and moderation across all three classes validly entails that these three virtues are
       pairwise distinct.
     - 2b (427e–428a, 432b–434d): Socrates identifies "doing one's own work" (`doingOnesOwn`)
       as the remaining civic virtue and concludes by elimination that it must be justice.
       Lean exposes the hidden exhaustiveness premise (`FourVirtuesExhaustive`: no fifth
       civic virtue exists) and refutes it via a 5-virtue finite counter-model
       (`fiveVirtueCityModel`, adding `piety` / ὁσιότης as in Plato's *Protagoras*).
-/

namespace Politeia.Book04.FourVirtues

/-!
================================================================================
STAGE 1: Whole-City Happiness vs. Part Happiness (419a–421c)
================================================================================
Explicit premises:
  - The Kallipolis arrangement (`statuePlan`) maximizes the happiness of the whole city (420b–c).
  - Under this arrangement, the guardian class does NOT receive maximal private/class happiness
    (419a, 421b–c).
Conclusion:
  - The Kallipolis arrangement is politically justified (420b–421c).

Hidden assumption exposed by Lean:
  - `WholeOverridesPartHappiness` (420b–421c): maximizing whole-city happiness is sufficient
    to justify an arrangement even when it sacrifices the individual happiness of the guardians.
  - Without it, a finite counter-model (`partRightsConstraintModel`) satisfies whole-city
    happiness and guardian sacrifice while rejecting political justification.
-/

section Stage1

structure WholeHappinessBase (Arrangement : Type) where
  /-- Predicate: arrangement `a` maximizes the happiness of the whole city. -/
  WholeHappy : Arrangement → Prop
  /-- Predicate: arrangement `a` maximizes the individual/class happiness of the guardians. -/
  GuardiansHappy : Arrangement → Prop
  /-- Predicate: arrangement `a` is politically justified. -/
  Justified : Arrangement → Prop
  /-- The Kallipolis arrangement defended via the painted-statue analogy (420c–d). -/
  statuePlan : Arrangement
  /-- [EXPLICIT 420b–c] The Kallipolis arrangement maximizes the happiness of the whole city. -/
  whole_city_happy : WholeHappy statuePlan
  /-- [EXPLICIT 419a, 421b–c] Under this arrangement, guardians do not receive maximal private happiness. -/
  guardians_sacrificed : ¬ GuardiansHappy statuePlan

/-- [HIDDEN ASSUMPTION 420b–421c] Holistic override principle:
    maximizing whole-city happiness justifies sacrificing the guardians' individual happiness. -/
def WholeOverridesPartHappiness {Arrangement : Type} (B : WholeHappinessBase Arrangement) : Prop :=
  ∀ a, B.WholeHappy a → ¬ B.GuardiansHappy a → B.Justified a

/-- Socrates's conclusion (420b–421c): WITH `WholeOverridesPartHappiness`,
    the Kallipolis arrangement is justified despite sacrificing guardian happiness. -/
theorem sacrificing_guardian_happiness_justified_with_bridge
    {Arrangement : Type} (B : WholeHappinessBase Arrangement)
    (hOverride : WholeOverridesPartHappiness B) :
    B.Justified B.statuePlan :=
  hOverride B.statuePlan B.whole_city_happy B.guardians_sacrificed

/-- Concrete 1-element counter-model (part-rights constraint):
    the whole city is maximally happy and guardians are sacrificed, yet the arrangement is NOT
    justified because a constituent class's happiness cannot be overridden for the aggregate. -/
def partRightsConstraintModel : WholeHappinessBase Unit where
  WholeHappy _ := True
  GuardiansHappy _ := False
  Justified _ := False
  statuePlan := ()
  whole_city_happy := trivial
  guardians_sacrificed h := h

/-- Machine-checked refutation: without `WholeOverridesPartHappiness`, the arrangement
    satisfies all explicit premises yet fails to be justified. -/
theorem whole_happiness_countermodel :
    partRightsConstraintModel.WholeHappy partRightsConstraintModel.statuePlan ∧
    ¬ partRightsConstraintModel.GuardiansHappy partRightsConstraintModel.statuePlan ∧
    ¬ partRightsConstraintModel.Justified partRightsConstraintModel.statuePlan :=
  ⟨trivial, fun h => h, fun h => h⟩

/-- Corollary: `WholeOverridesPartHappiness` is independent of `WholeHappinessBase`. -/
theorem whole_overrides_part_not_derivable :
    ¬ WholeOverridesPartHappiness partRightsConstraintModel := by
  intro hOverride
  exact hOverride () trivial (fun h => h)

end Stage1

/-!
================================================================================
STAGE 2: The Four Civic Virtues & The Residue Argument (427e–434d)
================================================================================
-/

section Stage2

/-- The three social classes of Kallipolis (428b–434c). -/
inductive CityClass where
  | rulers
  | auxiliaries
  | producers
  deriving DecidableEq

/-- Stage 2a (428b–432b): Class localization of Wisdom, Courage, and Moderation.
    Wisdom resides exclusively in the rulers (428b–429a), courage exclusively in the
    auxiliaries (429a–430c), and moderation across all three classes in concord (430d–432b). -/
structure ThreeVirtuesLocalization (Virtue : Type) where
  HasVirtue : CityClass → Virtue → Prop
  wisdom : Virtue
  courage : Virtue
  moderation : Virtue
  /-- [EXPLICIT 428b–429a] Civic wisdom resides exclusively in the ruling class. -/
  wisdom_only_rulers : ∀ c, HasVirtue c wisdom ↔ c = .rulers
  /-- [EXPLICIT 429a–430c] Civic courage resides exclusively in the auxiliary class. -/
  courage_only_auxiliaries : ∀ c, HasVirtue c courage ↔ c = .auxiliaries
  /-- [EXPLICIT 430d–432b] Moderation is concord spread across all classes of the city. -/
  moderation_all_classes : ∀ c, HasVirtue c moderation

/-- Machine-checked valid deduction (428b–432b): class localization entails that
    wisdom, courage, and moderation are pairwise distinct virtues. -/
theorem three_virtues_pairwise_distinct
    {Virtue : Type} (L : ThreeVirtuesLocalization Virtue) :
    L.wisdom ≠ L.courage ∧ L.wisdom ≠ L.moderation ∧ L.courage ≠ L.moderation := by
  refine ⟨?_, ?_, ?_⟩
  · intro hEq
    have hR : L.HasVirtue .rulers L.courage := by
      rw [← hEq]
      exact (L.wisdom_only_rulers .rulers).mpr rfl
    have hAux : CityClass.rulers = CityClass.auxiliaries :=
      (L.courage_only_auxiliaries .rulers).mp hR
    cases hAux
  · intro hEq
    have hW : L.HasVirtue .producers L.wisdom := by
      rw [hEq]
      exact L.moderation_all_classes .producers
    have hR : CityClass.producers = CityClass.rulers :=
      (L.wisdom_only_rulers .producers).mp hW
    cases hR
  · intro hEq
    have hC : L.HasVirtue .producers L.courage := by
      rw [hEq]
      exact L.moderation_all_classes .producers
    have hA : CityClass.producers = CityClass.auxiliaries :=
      (L.courage_only_auxiliaries .producers).mp hC
    cases hA

/-- Stage 2b (427e–428a, 432b–434d): The Residue Argument.
    Explicit premises:
      - Wisdom, courage, moderation, and justice are virtues of the good city (427e).
      - "Doing one's own work" (`doingOnesOwn`, τὸ τὰ αὑτοῦ πράττειν) is a genuine civic
        virtue (433a–b).
      - `doingOnesOwn` is distinct from wisdom, courage, and moderation (433a–b).
    Conclusion:
      - `doingOnesOwn = justice` (433b–434d).

    Hidden assumption exposed by Lean:
      - `FourVirtuesExhaustive` (427e–428a): there is NO fifth civic virtue beyond
        wisdom, courage, moderation, and justice. -/
structure CityVirtuesBase (Virtue : Type) where
  /-- Predicate: `v` is a genuine virtue of the completely good city. -/
  IsCivicVirtue : Virtue → Prop
  wisdom : Virtue
  courage : Virtue
  moderation : Virtue
  justice : Virtue
  /-- Doing one's own work (τὸ τὰ αὑτοῦ πράττειν, 433a–b). -/
  doingOnesOwn : Virtue
  /-- [EXPLICIT 427e] The good city is wise, courageous, moderate, and just. -/
  wisdom_is_virtue : IsCivicVirtue wisdom
  courage_is_virtue : IsCivicVirtue courage
  moderation_is_virtue : IsCivicVirtue moderation
  justice_is_virtue : IsCivicVirtue justice
  /-- [EXPLICIT 433a–b] Doing one's own work is a genuine civic virtue. -/
  doing_ones_own_is_virtue : IsCivicVirtue doingOnesOwn
  /-- [EXPLICIT 433a–b] Doing one's own work is distinct from wisdom, courage, and moderation. -/
  doing_ones_own_ne_wisdom : doingOnesOwn ≠ wisdom
  doing_ones_own_ne_courage : doingOnesOwn ≠ courage
  doing_ones_own_ne_moderation : doingOnesOwn ≠ moderation

/-- [HIDDEN ASSUMPTION 427e–428a] Exhaustiveness of the four cardinal virtues:
    every civic virtue of the good city is one of wisdom, courage, moderation, or justice
    (ruling out any fifth virtue such as piety / ὁσιότης). -/
def FourVirtuesExhaustive {Virtue : Type} (B : CityVirtuesBase Virtue) : Prop :=
  ∀ v, B.IsCivicVirtue v →
    v = B.wisdom ∨ v = B.courage ∨ v = B.moderation ∨ v = B.justice

/-- Socrates's Residue Argument (433a–434d): WITH `FourVirtuesExhaustive`,
    the remaining civic virtue (`doingOnesOwn`) must be identical to `justice`. -/
theorem residue_argument_with_exhaustiveness
    {Virtue : Type} (B : CityVirtuesBase Virtue)
    (hExh : FourVirtuesExhaustive B) :
    B.doingOnesOwn = B.justice :=
  match hExh B.doingOnesOwn B.doing_ones_own_is_virtue with
  | Or.inl hW => False.elim (B.doing_ones_own_ne_wisdom hW)
  | Or.inr (Or.inl hC) => False.elim (B.doing_ones_own_ne_courage hC)
  | Or.inr (Or.inr (Or.inl hM)) => False.elim (B.doing_ones_own_ne_moderation hM)
  | Or.inr (Or.inr (Or.inr hJ)) => hJ

/-- Concrete 5-virtue finite counter-model: a city possessing a fifth distinct civic virtue
    (`piety` / ὁσιότης, as in Plato's *Protagoras* 329c–330b). Here `doingOnesOwn` maps to
    the fifth virtue rather than `justice`, refuting elimination without exhaustiveness. -/
inductive FiveVirtues where
  | wisdom
  | courage
  | moderation
  | justice
  | piety
  deriving DecidableEq

def fiveVirtueCityModel : CityVirtuesBase FiveVirtues where
  IsCivicVirtue _ := True
  wisdom := .wisdom
  courage := .courage
  moderation := .moderation
  justice := .justice
  doingOnesOwn := .piety
  wisdom_is_virtue := trivial
  courage_is_virtue := trivial
  moderation_is_virtue := trivial
  justice_is_virtue := trivial
  doing_ones_own_is_virtue := trivial
  doing_ones_own_ne_wisdom h := by cases h
  doing_ones_own_ne_courage h := by cases h
  doing_ones_own_ne_moderation h := by cases h

/-- Machine-checked refutation: without `FourVirtuesExhaustive`, `doingOnesOwn`
    need NOT be identical to `justice`. -/
theorem residue_argument_countermodel :
    fiveVirtueCityModel.doingOnesOwn ≠ fiveVirtueCityModel.justice := by
  intro h
  cases h

/-- Corollary: `FourVirtuesExhaustive` is strictly independent of `CityVirtuesBase`. -/
theorem four_virtues_exhaustive_not_derivable :
    ¬ FourVirtuesExhaustive fiveVirtueCityModel := by
  intro hExh
  match hExh .piety trivial with
  | Or.inl hW => cases hW
  | Or.inr (Or.inl hC) => cases hC
  | Or.inr (Or.inr (Or.inl hM)) => cases hM
  | Or.inr (Or.inr (Or.inr hJ)) => cases hJ

end Stage2

end Politeia.Book04.FourVirtues
