/-
  Politeia — Book I (338c–354a): Socrates vs. Thrasymachus
  ========================================================
  Distilling rhetoric into pure formal inference in Lean 4 (zero Mathlib, zero `sorry`).

  Design discipline:
  - No global `axiom` declarations. Every philosophical commitment is packaged into an
    explicit `structure` so we can both prove Socrates's deductions AND construct
    machine-checked finite counter-models when a hidden assumption is removed.
  - Every premise is tagged with its Stephanus page reference and whether it is
    [EXPLICIT] in the dialogue or a [HIDDEN ASSUMPTION] required by the Lean kernel.
-/

namespace Politeia.Book01.Thrasymachus

/-!
================================================================================
STAGE 1: The Infallibility Trap (338c–339e)
================================================================================
Socrates exposes a genuine formal inconsistency in Thrasymachus's initial claim
("justice is the advantage of the stronger") once combined with legal positivism
("obeying the rulers' laws is just") and human fallibility ("rulers sometimes err").

Result: Valid reductio. No hidden bridge is needed beyond the three stated premises.
This forces Thrasymachus to retreat (340d–341a) to the "ruler in the strict sense"
who never makes mistakes.
-/

section Stage1

structure InfallibilityPremises (Action : Type) where
  /-- Predicate: action `a` is just (δίκαιον). -/
  IsJust : Action → Prop
  /-- Predicate: action `a` is commanded by the rulers' law. -/
  LawCommanded : Action → Prop
  /-- Predicate: action `a` genuinely benefits the stronger / rulers. -/
  BenefitsStronger : Action → Prop
  /-- [EXPLICIT 338c] Thrasymachus's thesis: justice is the advantage of the stronger. -/
  thrasymachus_thesis : ∀ a, IsJust a ↔ BenefitsStronger a
  /-- [EXPLICIT 339b] Legal obedience: obeying whatever the rulers enact is just. -/
  obey_law_is_just : ∀ a, LawCommanded a → IsJust a
  /-- [EXPLICIT 339c] Fallibility: rulers sometimes enact laws that fail to benefit themselves. -/
  rulers_err : ∃ a, LawCommanded a ∧ ¬ BenefitsStronger a

/-- Machine-checked reductio (339d–e): Thrasymachus's initial three commitments are inconsistent. -/
theorem stage1_inconsistent {Action : Type} (P : InfallibilityPremises Action) : False := by
  obtain ⟨a, hLaw, hNotBenefit⟩ := P.rulers_err
  have hJust : P.IsJust a := P.obey_law_is_just a hLaw
  have hBenefit : P.BenefitsStronger a := (P.thrasymachus_thesis a).mp hJust
  exact hNotBenefit hBenefit

end Stage1

/-!
================================================================================
STAGE 2: The Craft (Techne) Argument & The Shepherd Counter-Model (341c–343c)
================================================================================
After Thrasymachus retreats to "ruler in the strict sense" (340d–e), Socrates argues:
  1. Every craft (τέχνη) governs a weaker object (medicine → body, ruling → subjects).
  2. A craft in the strict sense lacks nothing, so it seeks ONLY its object's good,
     never its own advantage.
  3. Therefore, ruling seeks the advantage of the ruled (the weaker), NOT the ruler.

Where the rhetoric hides an assumption:
  - Socrates's conclusion requires [HIDDEN ASSUMPTION 342b/342e]:
    (a) every craft's sole beneficiary is the object it directly tends (`craft_seeks_only_object_good`),
    and (b) a ruler acts exclusively through that pure craft (`ruler_acts_only_as_craft`).
  - At 343a–b, Thrasymachus immediately constructs a counter-example: the **shepherd**
    who tends sheep not for the sheep's good, but for the banquet and profit of the
    shepherd/master.

Below we prove BOTH:
  - `stage2_socrates_with_hidden_axiom`: WITH the pure-craft assumption, Socrates's
    conclusion compiles and holds.
  - `stage2_shepherd_countermodel`: WITHOUT the pure-craft assumption, a concrete
    2-entity finite model (Shepherd & Sheep) satisfies all of Socrates's uncontroversial
    structural premises while FALSIFYING his conclusion.
-/

section Stage2

/-- Uncontroversial structural premises about crafts and ruling (341c–342c). -/
structure CraftBase (Agent : Type) (Craft : Type) where
  /-- Which agent practices a craft. -/
  practitioner : Craft → Agent
  /-- Which agent is the object governed by a craft (e.g., patient, horse, subject). -/
  governed : Craft → Agent
  /-- Which agent's advantage the craft actually aims at. -/
  beneficiary : Craft → Agent
  /-- [EXPLICIT 342c] Every craft governs an object distinct from its practitioner (stronger over weaker). -/
  governs_distinct : ∀ c, practitioner c ≠ governed c
  /-- The designated craft of ruling (or tending). -/
  ruling : Craft

/-- [HIDDEN ASSUMPTION 342b–e] Pure-craft altruism: every craft seeks ONLY the good of its governed object. -/
def PureCraftAltruism {Agent Craft : Type} (B : CraftBase Agent Craft) : Prop :=
  ∀ c, B.beneficiary c = B.governed c

/-- Socrates's conclusion (342e): ruling aims at the governed's advantage, NOT the practitioner's. -/
theorem stage2_socrates_with_hidden_axiom
    {Agent Craft : Type} (B : CraftBase Agent Craft)
    (hPure : PureCraftAltruism B) :
    B.beneficiary B.ruling = B.governed B.ruling ∧
    B.beneficiary B.ruling ≠ B.practitioner B.ruling := by
  have hBen : B.beneficiary B.ruling = B.governed B.ruling := hPure B.ruling
  refine ⟨hBen, ?_⟩
  intro hEq
  have hSame : B.practitioner B.ruling = B.governed B.ruling := hEq.symm.trans hBen
  exact B.governs_distinct B.ruling hSame

/-- Finite 2-element domain for Thrasymachus's Shepherd Counter-Model (343b). -/
inductive PastoralAgent where
  | shepherd
  | sheep
  deriving DecidableEq

inductive PastoralCraft where
  | shepherding
  deriving DecidableEq

/-- Concrete counter-model: the shepherd governs the sheep, yet fattens them for the shepherd's own gain. -/
def shepherdModel : CraftBase PastoralAgent PastoralCraft where
  practitioner _ := .shepherd
  governed _ := .sheep
  beneficiary _ := .shepherd
  governs_distinct c := by
    cases c
    intro h
    cases h
  ruling := .shepherding

/-- Machine-checked refutation of necessity: `CraftBase` alone does NOT entail Socrates's conclusion. -/
theorem stage2_shepherd_countermodel :
    shepherdModel.beneficiary shepherdModel.ruling = shepherdModel.practitioner shepherdModel.ruling ∧
    shepherdModel.beneficiary shepherdModel.ruling ≠ shepherdModel.governed shepherdModel.ruling := by
  constructor
  · rfl
  · intro h
    cases h

/-- Corollary: `PureCraftAltruism` is strictly independent of `CraftBase` (false in `shepherdModel`). -/
theorem stage2_pure_craft_not_derivable : ¬ PureCraftAltruism shepherdModel := by
  intro hPure
  have h := hPure .shepherding
  cases h

end Stage2

/-!
================================================================================
STAGE 3: The Function (Ergon) Argument & The `eu zēn` Equivocation (352d–354a)
================================================================================
Book I closes with Socrates's "knockout" proof that the just person is happier
than the unjust person:
  1. Every entity with a function (ἔργον) performs it well iff it has its proper virtue (ἀρετή) (353b–c).
  2. The soul's function is living / managing (353d).
  3. Justice is the soul's proper virtue (353e, carried over from 350d).
  4. Therefore, a just soul "lives well" (εὖ ζῆν) (353e).
  5. Whoever "lives well" is blessed and happy (εὐδαίμων) (354a).
  6. Therefore, the just person is happy (354a).

Where the rhetoric hides an equivocation (famous in Plato scholarship):
  - Greek `εὖ ζῆν` ("to live well") slides between two distinct meanings:
      (a) `LivesEthically`: performing the soul's moral/functional role well.
      (b) `IsHappy`: flourishing / being blessed / faring well in life (εὐδαίμων).
  - Lean's type system refuses to conflate `LivesEthically` and `IsHappy` unless we
    explicitly supply a bridge axiom: `∀ s, LivesEthically s → IsHappy s`.
  - Without that bridge, a 1-element counter-model (a just soul that performs its
    moral function well yet is not happy — anticipating Glaucon's suffering just man
    in Book II, 361b–d) satisfies all non-equivocating premises and refutes the conclusion.
-/

section Stage3

structure ErgonBase (Soul : Type) where
  /-- Predicate: soul `s` is just. -/
  IsJust : Soul → Prop
  /-- Predicate: soul `s` has its proper virtue (ἀρετή). -/
  HasProperVirtue : Soul → Prop
  /-- Predicate: soul `s` performs its function of living well in the moral/functional sense. -/
  LivesEthically : Soul → Prop
  /-- Predicate: soul `s` flourishes / is happy (εὐδαίμων). -/
  IsHappy : Soul → Prop
  /-- [EXPLICIT 353b–c] Function principle: having proper virtue ensures performing one's function well. -/
  virtue_enables_function : ∀ s, HasProperVirtue s → LivesEthically s
  /-- [EXPLICIT 353e (contested from 350d)] Justice is the soul's proper virtue. -/
  justice_is_soul_virtue : ∀ s, IsJust s → HasProperVirtue s

/-- [HIDDEN EQUIVOCATION BRIDGE 353e–354a]
    Identifies functional/ethical "living well" with eudaimonistic "being happy". -/
def EuZenBridge {Soul : Type} (E : ErgonBase Soul) : Prop :=
  ∀ s, E.LivesEthically s → E.IsHappy s

/-- What legitimately follows from `ErgonBase` WITHOUT equivocation: a just soul lives ethically. -/
theorem stage3_valid_core {Soul : Type} (E : ErgonBase Soul) (s : Soul) (hJust : E.IsJust s) :
    E.LivesEthically s :=
  E.virtue_enables_function s (E.justice_is_soul_virtue s hJust)

/-- Socrates's full Book I conclusion (354a): holds IF AND ONLY IF we grant `EuZenBridge`. -/
theorem stage3_socrates_with_bridge
    {Soul : Type} (E : ErgonBase Soul)
    (hBridge : EuZenBridge E)
    (s : Soul) (hJust : E.IsJust s) :
    E.IsHappy s :=
  hBridge s (stage3_valid_core E s hJust)

/-- Concrete 1-element counter-model (foreshadowing Glaucon's suffering just man, Book II 361b–d):
    the soul is just, has proper virtue, lives ethically, yet is NOT happy. -/
def sufferingJustManModel : ErgonBase Unit where
  IsJust _ := True
  HasProperVirtue _ := True
  LivesEthically _ := True
  IsHappy _ := False
  virtue_enables_function _ _ := trivial
  justice_is_soul_virtue _ _ := trivial

/-- Machine-checked refutation: without `EuZenBridge`, a just soul need not be happy. -/
theorem stage3_equivocation_countermodel :
    sufferingJustManModel.IsJust () ∧
    sufferingJustManModel.LivesEthically () ∧
    ¬ sufferingJustManModel.IsHappy () := by
  exact ⟨trivial, trivial, fun h => h⟩

/-- Corollary: `EuZenBridge` is strictly independent of `ErgonBase`. -/
theorem stage3_bridge_not_derivable : ¬ EuZenBridge sufferingJustManModel := by
  intro hBridge
  exact hBridge () trivial

end Stage3

end Politeia.Book01.Thrasymachus
