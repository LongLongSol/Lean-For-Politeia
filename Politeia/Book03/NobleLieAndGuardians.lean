/-
  Politeia — Book III (389b, 414b–417b): The Noble Lie & Guardians' Property
  ==========================================================================
  Distilling the political climax of Book III in Lean 4 (zero Mathlib, zero `sorry`).

  1. The Noble Lie / Myth of the Metals (389b, 414b–415d vs. Book II 382a–d):
     - Consistency check: Separating "true lie in the soul" (ignorance) from "verbal medicinal lie"
       avoids a formal contradiction with Book II's ban on true lies.
     - Hidden assumption (`RulersInfalliblyGood`): Granting rulers an exclusive monopoly on
       deception ("for the city's benefit") requires assuming rulers never abuse lies for private
       gain. Without it, a finite counter-model (`corruptRulerLieModel`) shows the Noble Lie
       privilege collapses straight back into Thrasymachus's "advantage of the stronger"!
  2. Abolition of Private Property for Guardians (416a–417b):
     - Socrates argues that guardians who own private land/gold inevitably turn from
       watchdogs into wolves preying on citizens.
     - Lean exposes `PrivatePropertyCorruptsGuardians` and constructs a finite counter-model
       (`virtuousPropertyHolderModel`) showing that private property + civic virtue does not
       logically entail predation without that empirical/psychological bridge.
-/

namespace Politeia.Book03.NobleLieAndGuardians

/-!
================================================================================
STAGE 1: The Noble Lie (γενναῖον ψεῦδος) — Consistency & Abuse Risk (389b, 414b–415d)
================================================================================
-/

section Stage1

structure NobleLieSystem (Agent Speech : Type) where
  IsRuler : Agent → Prop
  /-- [Book II 382a–b] Ignorance/falsehood in the soul about what really is ("true lie"). -/
  IsTrueLieInSoul : Speech → Prop
  /-- [Book II 382c–d, Book III 389b] Verbal falsehood used as a medicine (φάρμακον). -/
  IsVerbalLie : Speech → Prop
  /-- Predicate: speech `s` genuinely benefits the whole city. -/
  BenefitsCity : Speech → Prop
  /-- Predicate: speech `s` is permitted for agent `a`. -/
  Permitted : Agent → Speech → Prop
  /-- [EXPLICIT 382a–b] True lies in the soul are NEVER permitted for anyone. -/
  true_lie_banned : ∀ a s, IsTrueLieInSoul s → ¬ Permitted a s
  /-- [EXPLICIT 389b, 414b] Verbal lies are permitted ONLY for rulers. -/
  verbal_lie_ruler_monopoly : ∀ a s, IsVerbalLie s → Permitted a s → IsRuler a

/-- Consistency check: Book II's ban on true lies in the soul is formally COMPATIBLE
    with Book III's permission for rulers to tell a verbal Noble Lie (e.g., Myth of Metals),
    precisely because `IsTrueLieInSoul` and `IsVerbalLie` are distinct predicates. -/
def nobleLieConsistentModel : NobleLieSystem Unit Unit where
  IsRuler _ := True
  IsTrueLieInSoul _ := False
  IsVerbalLie _ := True
  BenefitsCity _ := True
  Permitted _ _ := True
  true_lie_banned _ _ h _ := h
  verbal_lie_ruler_monopoly _ _ _ _ := trivial

theorem noble_lie_consistent_with_book2 :
    nobleLieConsistentModel.IsRuler () ∧
    nobleLieConsistentModel.IsVerbalLie () ∧
    nobleLieConsistentModel.Permitted () () ∧
    ¬ nobleLieConsistentModel.IsTrueLieInSoul () := by
  exact ⟨trivial, trivial, trivial, fun h => h⟩

/-- [HIDDEN ASSUMPTION 389b, 414b–c] Benevolent infallibility of rulers:
    every verbal lie permitted to a ruler genuinely benefits the whole city (never self-serving). -/
def RulersLieOnlyForCityGood {Agent Speech : Type} (S : NobleLieSystem Agent Speech) : Prop :=
  ∀ a s, S.IsRuler a → S.IsVerbalLie s → S.Permitted a s → S.BenefitsCity s

/-- Plato's intended safeguard: WITH `RulersLieOnlyForCityGood`, any permitted verbal lie benefits the city. -/
theorem noble_lie_safe_with_benevolence
    {Agent Speech : Type} (S : NobleLieSystem Agent Speech)
    (hBen : RulersLieOnlyForCityGood S)
    (a : Agent) (s : Speech) (hLie : S.IsVerbalLie s) (hPerm : S.Permitted a s) :
    S.BenefitsCity s :=
  hBen a s (S.verbal_lie_ruler_monopoly a s hLie hPerm) hLie hPerm

/-- Concrete finite counter-model (Thrasymachean relapse):
    a ruler exercises the exclusive verbal-lie monopoly to tell a lie that does NOT benefit the city! -/
def corruptRulerLieModel : NobleLieSystem Unit Unit where
  IsRuler _ := True
  IsTrueLieInSoul _ := False
  IsVerbalLie _ := True
  BenefitsCity _ := False
  Permitted _ _ := True
  true_lie_banned _ _ h _ := h
  verbal_lie_ruler_monopoly _ _ _ _ := trivial

theorem noble_lie_abuse_countermodel :
    corruptRulerLieModel.IsRuler () ∧
    corruptRulerLieModel.IsVerbalLie () ∧
    corruptRulerLieModel.Permitted () () ∧
    ¬ corruptRulerLieModel.BenefitsCity () := by
  exact ⟨trivial, trivial, trivial, fun h => h⟩

theorem rulers_benevolence_not_derivable : ¬ RulersLieOnlyForCityGood corruptRulerLieModel := by
  intro hBen
  exact hBen () () trivial trivial trivial

end Stage1

/-!
================================================================================
STAGE 2: Abolition of Private Property for Guardians (416a–417b)
================================================================================
Socrates's argument:
  - Guardians are stronger than the rest of the citizens (like sheepdogs over sheep, 416a).
  - Guardians must NOT prey on citizens (must not become "wolves", 416a–b).
  - If guardians own private land, houses, or gold, they become householders/farmers and
    hostile masters/wolves toward citizens (417a–b).
  - Therefore, guardians must own no private property beyond bare necessities (416d).

Hidden assumption exposed by Lean:
  - `PrivatePropertyCorruptsGuardians` (417a): owning private property NECESSARILY turns a
    strong guardian into a predator ("wolf") against the citizens.
  - Without that psychological determinism, `virtuousPropertyHolderModel` satisfies
    strength and non-predation while allowing private ownership.
-/

section Stage2

structure GuardianPropertyBase (Guardian : Type) where
  /-- Predicate: guardian `g` holds superior force over citizens. -/
  StrongerThanCitizens : Guardian → Prop
  /-- Predicate: guardian `g` owns private land, housing, or gold. -/
  OwnsPrivateProperty : Guardian → Prop
  /-- Predicate: guardian `g` becomes a predatory master ("wolf") over citizens. -/
  BecomesWolf : Guardian → Prop
  /-- [EXPLICIT 416a] Every guardian is stronger than the citizens. -/
  guardians_are_stronger : ∀ g, StrongerThanCitizens g
  /-- [EXPLICIT 416a–b] Civic requirement: no guardian may become a wolf preying on citizens. -/
  guardians_must_not_prey : ∀ g, ¬ BecomesWolf g

/-- [HIDDEN ASSUMPTION 417a–b] Economic corruption determinism:
    any strong guardian who owns private property inevitably becomes a wolf. -/
def PrivatePropertyCorruptsGuardians {Guardian : Type} (B : GuardianPropertyBase Guardian) : Prop :=
  ∀ g, B.StrongerThanCitizens g → B.OwnsPrivateProperty g → B.BecomesWolf g

/-- Socrates's conclusion (416d–417b): WITH `PrivatePropertyCorruptsGuardians`,
    no guardian may own private property. -/
theorem abolish_guardian_property_with_bridge
    {Guardian : Type} (B : GuardianPropertyBase Guardian)
    (hCorr : PrivatePropertyCorruptsGuardians B)
    (g : Guardian) :
    ¬ B.OwnsPrivateProperty g := by
  intro hProp
  exact B.guardians_must_not_prey g (hCorr g (B.guardians_are_stronger g) hProp)

/-- Concrete 1-element counter-model: a strong guardian owns private property
    yet remains disciplined and does NOT become a wolf. -/
def virtuousPropertyHolderModel : GuardianPropertyBase Unit where
  StrongerThanCitizens _ := True
  OwnsPrivateProperty _ := True
  BecomesWolf _ := False
  guardians_are_stronger _ := trivial
  guardians_must_not_prey _ h := h

theorem guardian_property_countermodel :
    virtuousPropertyHolderModel.StrongerThanCitizens () ∧
    virtuousPropertyHolderModel.OwnsPrivateProperty () ∧
    ¬ virtuousPropertyHolderModel.BecomesWolf () := by
  exact ⟨trivial, trivial, fun h => h⟩

theorem property_corruption_not_derivable :
    ¬ PrivatePropertyCorruptsGuardians virtuousPropertyHolderModel := by
  intro hCorr
  exact hCorr () trivial trivial

end Stage2

end Politeia.Book03.NobleLieAndGuardians
