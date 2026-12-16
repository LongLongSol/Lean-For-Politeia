/-
  Politeia — Book IX (571a–592b): Three Proofs of Happiness & Closing Glaucon's Challenge
  =======================================================================================
  Distilling the grand climax of the Republic in Lean 4 (zero Mathlib, zero `sorry`).

  1. First Proof — The Tyrannical Soul Is Most Miserable (571a–580c):
     By the city-soul analogy, the tyrannical city is most enslaved, impoverished, and fearful;
     Plato infers that the tyrannical soul is internally enslaved and therefore maximally
     miserable (contrasted with the kingly/philosophical soul as maximally happy).
     Lean exposes two independent hidden assumptions:
     - `TyrannicalSoulMirrorsTyrannicalCity` (city-to-soul transfer of enslavement), refuted
       by `innerOuterDecoupledModel`.
     - `UnhappinessFollowsInnerEnslavement` (inner enslavement entails maximal misery), refuted
       by `contentedWantonModel` (subjective satisfaction without rational mastery).
  2. Second Proof — The Philosopher as Supreme Judge of Three Pleasures (580d–583a):
     Three soul types correspond to three pleasures (wisdom, honor, gain). Good judgment
     requires experience (`empeiria`), prudence (`phronesis`), and argument (`logos`).
     Plato argues only the philosopher satisfies all criteria.
     Lean exposes two independent hidden assumptions:
     - `PhilosopherFullyExperiencesOtherPleasures` (experiential completeness across peak
       pleasures of honor and gain), refuted by `experientialAsymmetryModel`.
     - `NoBiasInJudgment` (impartiality free from self-privileging standards), refuted by
       `biasedPhilosopherModel`.
  3. Third Proof — True Pleasure vs. Illusory Replenishment Pleasure (583b–588a):
     Distinguishes relief from pain (moving to the neutral midpoint) from `TruePleasure`
     (filling the soul with eternal Being).
     Lean exposes `MetaphysicalRealityMeasuresPleasure` (ontological permanence determines
     subjective hedonic truth and height) and refutes its necessity via `sensoryIntensityModel`.
  4. Closing — The Many-Headed Beast, City in Heaven & Glaucon's Challenge (588b–592b):
     Directly imports Book II's `MeetsGlauconChallenge` and proves the exact bridge axioms
     (`JusticeEntailsInnerHumanRule` and `InnerRuleSufficientForHappiness`) required to
     discharge Glaucon's reputation-stripped proof obligation, with finite counter-models
     (`unmasteredJustModel`, `sufferingJustManModel`) showing each bridge is indispensable.
-/

import Politeia.Book02.GlauconChallenge

namespace Politeia.Book09.ThreeProofsOfHappiness

/-!
================================================================================
STAGE 1: First Proof — The Tyrannical Soul Is Most Miserable (571a–580c)
================================================================================
Explicit premises:
  - Every tyrannical city is enslaved, impoverished, and full of fear (577c–578a).
  - Every tyrannical soul mirrors a corresponding tyrannical city (577c).
  - Every kingly/philosophical soul is internally free (ruled by reason) and thus
    maximally happy (576d–e, 580b–c).
  - Maximal happiness and maximal misery are mutually exclusive (580b–c).
Conclusion:
  - Every tyrannical soul is maximally miserable (and not maximally happy) (580b–c).

Hidden assumptions exposed by Lean:
  - `TyrannicalSoulMirrorsTyrannicalCity` (577c–d): city-level enslavement and fear
    transfer directly to internal enslavement of the mirroring soul.
  - `UnhappinessFollowsInnerEnslavement` (577d–578a, 579d–580a): internal enslavement
    to non-rational appetites entails maximal misery.
-/

section Stage1

structure FirstProofBase (City Soul : Type) where
  /-- Predicate: city `c` is a tyrannical city. -/
  IsTyrannicalCity : City → Prop
  /-- Predicate: city `c` is enslaved, impoverished, and full of fear (577c–578a). -/
  CityIsEnslavedAndFearful : City → Prop
  /-- Predicate: soul `s` is a tyrannical soul ruled by lawless eros (573b–576a). -/
  IsTyrannicalSoul : Soul → Prop
  /-- Predicate: soul `s` is a kingly/philosophical soul ruled by reason (576d–580c). -/
  IsKinglySoul : Soul → Prop
  /-- Structural correspondence between soul `s` and city `c` (577c). -/
  Mirrors : Soul → City → Prop
  /-- Predicate: soul `s` is internally enslaved and unable to do what it truly wills (577d–e). -/
  SoulInternallyEnslaved : Soul → Prop
  /-- Predicate: soul `s` is internally free and self-mastered by reason (580b–c). -/
  SoulInternallyFree : Soul → Prop
  /-- Predicate: soul `s` is maximally miserable (580b–c). -/
  IsMostMiserable : Soul → Prop
  /-- Predicate: soul `s` is maximally happy (580b–c). -/
  IsMostHappy : Soul → Prop
  /-- [EXPLICIT 577c–578a] Every tyrannical city is enslaved, impoverished, and fearful. -/
  tyrannical_city_enslaved : ∀ c, IsTyrannicalCity c → CityIsEnslavedAndFearful c
  /-- [EXPLICIT 577c] Every tyrannical soul has a corresponding tyrannical city. -/
  tyrannical_soul_has_city : ∀ s, IsTyrannicalSoul s → ∃ c, IsTyrannicalCity c ∧ Mirrors s c
  /-- [EXPLICIT 580b–c] Every kingly/philosophical soul is internally free. -/
  kingly_soul_free : ∀ s, IsKinglySoul s → SoulInternallyFree s
  /-- [EXPLICIT 580b–c] Internal rational freedom constitutes maximal happiness. -/
  free_soul_is_happy : ∀ s, SoulInternallyFree s → IsMostHappy s
  /-- [EXPLICIT 580b–c] Maximal happiness and maximal misery are incompatible. -/
  happy_not_miserable : ∀ s, IsMostHappy s → ¬ IsMostMiserable s

/-- [HIDDEN ASSUMPTION 577c–d] City-soul transfer for tyranny:
    if a soul mirrors a city that is enslaved and fearful, then the soul itself is
    internally enslaved and unable to do what it truly wills. -/
def TyrannicalSoulMirrorsTyrannicalCity {City Soul : Type} (B : FirstProofBase City Soul) : Prop :=
  ∀ s c, B.Mirrors s c → B.CityIsEnslavedAndFearful c → B.SoulInternallyEnslaved s

/-- [HIDDEN ASSUMPTION 577d–578a, 579d–580a] Normative misery bridge:
    internal enslavement to non-rational appetites entails maximal misery
    (ruling out a contented wanton whose subjective satisfaction does not require rational rule). -/
def UnhappinessFollowsInnerEnslavement {City Soul : Type} (B : FirstProofBase City Soul) : Prop :=
  ∀ s, B.SoulInternallyEnslaved s → B.IsMostMiserable s

/-- Machine-checked valid deduction (580b–c): the kingly/philosophical soul is maximally happy
    and not maximally miserable. -/
theorem kingly_soul_most_happy
    {City Soul : Type} (B : FirstProofBase City Soul)
    (s : Soul) (hKing : B.IsKinglySoul s) :
    B.IsMostHappy s ∧ ¬ B.IsMostMiserable s := by
  have hHappy := B.free_soul_is_happy s (B.kingly_soul_free s hKing)
  exact ⟨hHappy, B.happy_not_miserable s hHappy⟩

/-- Plato's First Proof (580b–c): WITH both `TyrannicalSoulMirrorsTyrannicalCity` and
    `UnhappinessFollowsInnerEnslavement`, every tyrannical soul is maximally miserable
    and not maximally happy. -/
theorem tyrannical_soul_most_miserable_with_bridges
    {City Soul : Type} (B : FirstProofBase City Soul)
    (hMirror : TyrannicalSoulMirrorsTyrannicalCity B)
    (hUnhappy : UnhappinessFollowsInnerEnslavement B)
    (s : Soul) (hTyr : B.IsTyrannicalSoul s) :
    B.IsMostMiserable s ∧ ¬ B.IsMostHappy s := by
  obtain ⟨c, hTyrCity, hCorr⟩ := B.tyrannical_soul_has_city s hTyr
  have hCityEnslaved := B.tyrannical_city_enslaved c hTyrCity
  have hSoulEnslaved := hMirror s c hCorr hCityEnslaved
  have hMis := hUnhappy s hSoulEnslaved
  exact ⟨hMis, fun hHap => B.happy_not_miserable s hHap hMis⟩

/-- Finite counter-model 1a (inner-outer decoupling):
    the tyrannical city is enslaved and fearful, and `UnhappinessFollowsInnerEnslavement`
    holds vacuously, yet the tyrant's soul is NOT internally enslaved and NOT miserable. -/
def innerOuterDecoupledModel : FirstProofBase Unit Unit where
  IsTyrannicalCity _ := True
  CityIsEnslavedAndFearful _ := True
  IsTyrannicalSoul _ := True
  IsKinglySoul _ := False
  Mirrors _ _ := True
  SoulInternallyEnslaved _ := False
  SoulInternallyFree _ := False
  IsMostMiserable _ := False
  IsMostHappy _ := False
  tyrannical_city_enslaved _ _ := trivial
  tyrannical_soul_has_city _ _ := ⟨(), trivial, trivial⟩
  kingly_soul_free _ h := h
  free_soul_is_happy _ h := h
  happy_not_miserable _ h _ := h

/-- Machine-checked refutation: without `TyrannicalSoulMirrorsTyrannicalCity`, the tyrannical
    soul need not be miserable even when `UnhappinessFollowsInnerEnslavement` holds. -/
theorem first_proof_mirror_countermodel :
    UnhappinessFollowsInnerEnslavement innerOuterDecoupledModel ∧
    innerOuterDecoupledModel.IsTyrannicalSoul () ∧
    ¬ innerOuterDecoupledModel.IsMostMiserable () ∧
    ¬ TyrannicalSoulMirrorsTyrannicalCity innerOuterDecoupledModel := by
  refine ⟨fun _ h => h, trivial, fun h => h, ?_⟩
  intro hMirror
  exact hMirror () () trivial trivial

/-- Finite counter-model 1b (contented wanton: satisfaction ≠ rational mastery):
    `TyrannicalSoulMirrorsTyrannicalCity` holds (the tyrant's soul IS internally enslaved),
    yet subjective appetitive satisfaction prevents the tyrant from being maximally miserable. -/
def contentedWantonModel : FirstProofBase Unit Unit where
  IsTyrannicalCity _ := True
  CityIsEnslavedAndFearful _ := True
  IsTyrannicalSoul _ := True
  IsKinglySoul _ := False
  Mirrors _ _ := True
  SoulInternallyEnslaved _ := True
  SoulInternallyFree _ := False
  IsMostMiserable _ := False
  IsMostHappy _ := False
  tyrannical_city_enslaved _ _ := trivial
  tyrannical_soul_has_city _ _ := ⟨(), trivial, trivial⟩
  kingly_soul_free _ h := h
  free_soul_is_happy _ h := h
  happy_not_miserable _ h _ := h

/-- Machine-checked refutation: without `UnhappinessFollowsInnerEnslavement`, an internally
    enslaved tyrannical soul need not be maximally miserable even when city-soul mirroring holds. -/
theorem first_proof_unhappiness_countermodel :
    TyrannicalSoulMirrorsTyrannicalCity contentedWantonModel ∧
    contentedWantonModel.IsTyrannicalSoul () ∧
    contentedWantonModel.SoulInternallyEnslaved () ∧
    ¬ contentedWantonModel.IsMostMiserable () ∧
    ¬ UnhappinessFollowsInnerEnslavement contentedWantonModel := by
  refine ⟨fun _ _ _ _ => trivial, trivial, trivial, fun h => h, ?_⟩
  intro hUnhappy
  exact hUnhappy () trivial

end Stage1

/-!
================================================================================
STAGE 2: Second Proof — The Philosopher as Supreme Judge of Pleasures (580d–583a)
================================================================================
Explicit premises:
  - Three soul types correspond to three pleasures: wisdom, honor, and gain (580d–581c).
  - Every life-type has experienced its own pleasure (582b–c).
  - Neither the gain-lover nor the honor-lover has experienced the philosopher's pleasure
    of contemplating truth (582b–c).
  - The philosopher possesses prudence (`phronesis`) and rational argument (`logos`) (582d–e).
  - A judge's verdict is authoritative iff the judge has full experience of all three
    pleasures, possesses `phronesis` and `logos`, and judges without bias (582a, 583a).
Conclusion:
  - The philosopher is the unique authoritative judge of the three pleasures (583a).

Hidden assumptions exposed by Lean:
  - `PhilosopherFullyExperiencesOtherPleasures` (582b–d): the philosopher genuinely
    experiences the *peak* pleasures of honor and gain, not merely minimal/incidental tastes.
  - `NoBiasInJudgment` (582d–583a): the philosopher judges impartially rather than using
    reason's own preferred criteria to circularly privilege wisdom.
-/

section Stage2

/-- Plato's three primary life-types and corresponding pleasures (581a–c). -/
inductive SoulLifeKind where
  /-- Wisdom-lover / philosopher (φιλόσοφος, 581b). -/
  | wisdomLover
  /-- Honor-lover / victory-lover (φιλόνικος, 581a–b). -/
  | honorLover
  /-- Gain-lover / money-lover (φιλοκερδής, 581a). -/
  | gainLover
  deriving DecidableEq

structure SecondProofBase where
  /-- Predicate: life-type `j` has genuine, full experience (`ἐμπειρία`) of the peak pleasure of `p`. -/
  HasFullExperience : SoulLifeKind → SoulLifeKind → Prop
  /-- Predicate: life-type `j` possesses prudence (`φρόνησις`, 582a). -/
  HasPhronesis : SoulLifeKind → Prop
  /-- Predicate: life-type `j` possesses rational argument (`λόγος`, 582a). -/
  HasLogos : SoulLifeKind → Prop
  /-- Predicate: life-type `j` judges without self-serving bias toward its own life-type. -/
  IsUnbiased : SoulLifeKind → Prop
  /-- Predicate: `j`'s verdict ranking its own pleasure highest is authoritative (583a). -/
  VerdictAuthoritative : SoulLifeKind → Prop
  /-- [EXPLICIT 582b–c] Every life-type experiences its own pleasure. -/
  experiences_own : ∀ j, HasFullExperience j j
  /-- [EXPLICIT 582b] The gain-lover has not experienced the philosopher's pleasure of truth. -/
  gain_lacks_wisdom_exp : ¬ HasFullExperience .gainLover .wisdomLover
  /-- [EXPLICIT 582c] The honor-lover has not experienced the philosopher's pleasure of truth. -/
  honor_lacks_wisdom_exp : ¬ HasFullExperience .honorLover .wisdomLover
  /-- [EXPLICIT 582d–e] The philosopher possesses prudence (`phronesis`). -/
  philosopher_has_phronesis : HasPhronesis .wisdomLover
  /-- [EXPLICIT 582d–e] The philosopher possesses rational argument (`logos`). -/
  philosopher_has_logos : HasLogos .wisdomLover
  /-- [EXPLICIT 582a, 583a] Necessary and sufficient criteria for an authoritative judge:
      full experience of all three pleasures, prudence, argument, and impartiality. -/
  authoritative_iff :
    ∀ j, VerdictAuthoritative j ↔
      (∀ p, HasFullExperience j p) ∧ HasPhronesis j ∧ HasLogos j ∧ IsUnbiased j

/-- [HIDDEN ASSUMPTION 582b–d] Experiential completeness:
    the philosopher genuinely experiences the peak pleasures of both the honor-lover
    and the gain-lover. -/
def PhilosopherFullyExperiencesOtherPleasures (B : SecondProofBase) : Prop :=
  B.HasFullExperience .wisdomLover .honorLover ∧
  B.HasFullExperience .wisdomLover .gainLover

/-- [HIDDEN ASSUMPTION 582d–583a] Absence of bias in judgment:
    the philosopher evaluates the three pleasures impartially without circularly
    privileging wisdom's own instruments (`phronesis` and `logos`). -/
def NoBiasInJudgment (B : SecondProofBase) : Prop :=
  B.IsUnbiased .wisdomLover

/-- Machine-checked valid deduction (582b–c): neither the gain-lover nor the honor-lover
    can be an authoritative judge of the three pleasures. -/
theorem non_philosophers_not_authoritative (B : SecondProofBase) :
    ¬ B.VerdictAuthoritative .gainLover ∧ ¬ B.VerdictAuthoritative .honorLover := by
  refine ⟨?_, ?_⟩
  · intro hAuth
    exact B.gain_lacks_wisdom_exp (((B.authoritative_iff .gainLover).mp hAuth).1 .wisdomLover)
  · intro hAuth
    exact B.honor_lacks_wisdom_exp (((B.authoritative_iff .honorLover).mp hAuth).1 .wisdomLover)

/-- Plato's Second Proof (583a): WITH `PhilosopherFullyExperiencesOtherPleasures` and
    `NoBiasInJudgment`, the philosopher is the unique authoritative judge of the three pleasures. -/
theorem philosopher_authoritative_with_bridges
    (B : SecondProofBase)
    (hExp : PhilosopherFullyExperiencesOtherPleasures B)
    (hNoBias : NoBiasInJudgment B) :
    B.VerdictAuthoritative .wisdomLover ∧
    (∀ j, B.VerdictAuthoritative j → j = .wisdomLover) := by
  have hAllExp : ∀ p, B.HasFullExperience .wisdomLover p := by
    intro p
    cases p with
    | wisdomLover => exact B.experiences_own .wisdomLover
    | honorLover => exact hExp.1
    | gainLover => exact hExp.2
  have hPhilAuth : B.VerdictAuthoritative .wisdomLover :=
    (B.authoritative_iff .wisdomLover).mpr
      ⟨hAllExp, B.philosopher_has_phronesis, B.philosopher_has_logos, hNoBias⟩
  refine ⟨hPhilAuth, ?_⟩
  intro j hAuth
  cases j with
  | wisdomLover => rfl
  | honorLover =>
    exact False.elim
      (B.honor_lacks_wisdom_exp (((B.authoritative_iff .honorLover).mp hAuth).1 .wisdomLover))
  | gainLover =>
    exact False.elim
      (B.gain_lacks_wisdom_exp (((B.authoritative_iff .gainLover).mp hAuth).1 .wisdomLover))

/-- Finite counter-model 2a (experiential asymmetry / value incommensurability):
    each life-type can only fully experience the peak pleasure of its own defining devotion.
    Even though the philosopher is unbiased and has `phronesis` and `logos`, the philosopher
    never experiences the peak thrill of the conqueror or tycoon — so no one is authoritative. -/
def experientialAsymmetryModel : SecondProofBase where
  HasFullExperience j p := j = p
  HasPhronesis j := j = .wisdomLover
  HasLogos j := j = .wisdomLover
  IsUnbiased _ := True
  VerdictAuthoritative _ := False
  experiences_own _ := rfl
  gain_lacks_wisdom_exp := by intro h; cases h
  honor_lacks_wisdom_exp := by intro h; cases h
  philosopher_has_phronesis := rfl
  philosopher_has_logos := rfl
  authoritative_iff j := by
    constructor
    · intro h
      exact h.elim
    · intro ⟨hAll, _, _, _⟩
      cases j with
      | wisdomLover =>
        have h := hAll .honorLover
        cases h
      | honorLover =>
        have h := hAll .wisdomLover
        cases h
      | gainLover =>
        have h := hAll .wisdomLover
        cases h

/-- Machine-checked refutation: without `PhilosopherFullyExperiencesOtherPleasures`, the
    philosopher's verdict is NOT authoritative even when `NoBiasInJudgment` holds. -/
theorem second_proof_experience_countermodel :
    NoBiasInJudgment experientialAsymmetryModel ∧
    ¬ experientialAsymmetryModel.VerdictAuthoritative .wisdomLover ∧
    ¬ PhilosopherFullyExperiencesOtherPleasures experientialAsymmetryModel := by
  refine ⟨trivial, fun h => h, ?_⟩
  intro ⟨hHonor, _⟩
  cases hHonor

/-- Finite counter-model 2b (self-referential bias in judgment):
    the philosopher experiences all three pleasures (`PhilosopherFullyExperiencesOtherPleasures`
    holds), yet is biased by privileging his own faculty (`logos`) as the sole courtroom standard. -/
def biasedPhilosopherModel : SecondProofBase where
  HasFullExperience j p := j = .wisdomLover ∨ j = p
  HasPhronesis j := j = .wisdomLover
  HasLogos j := j = .wisdomLover
  IsUnbiased _ := False
  VerdictAuthoritative _ := False
  experiences_own _ := Or.inr rfl
  gain_lacks_wisdom_exp := by
    intro h
    cases h with
    | inl h1 => cases h1
    | inr h2 => cases h2
  honor_lacks_wisdom_exp := by
    intro h
    cases h with
    | inl h1 => cases h1
    | inr h2 => cases h2
  philosopher_has_phronesis := rfl
  philosopher_has_logos := rfl
  authoritative_iff _ := ⟨fun h => h.elim, fun ⟨_, _, _, hUnb⟩ => hUnb⟩

/-- Machine-checked refutation: without `NoBiasInJudgment`, the philosopher's verdict is
    NOT authoritative even when `PhilosopherFullyExperiencesOtherPleasures` holds. -/
theorem second_proof_bias_countermodel :
    PhilosopherFullyExperiencesOtherPleasures biasedPhilosopherModel ∧
    ¬ biasedPhilosopherModel.VerdictAuthoritative .wisdomLover ∧
    ¬ NoBiasInJudgment biasedPhilosopherModel :=
  ⟨⟨Or.inl rfl, Or.inl rfl⟩, fun h => h, fun h => h⟩

end Stage2

/-!
================================================================================
STAGE 3: Third Proof — True Pleasure vs. Illusory Replenishment Pleasure (583b–588a)
================================================================================
Explicit premises:
  - Pain, calm/neutral midpoint, and genuine pleasure are three distinct states; relief from
    pain reaches only the neutral midpoint, not genuine pleasure (583c–584a).
  - Intellectual pleasures (filling the soul with eternal Being) possess higher ontological
    reality than bodily replenishment pleasures (filled with perishable things) (585b–d).
  - True pleasure is strictly higher than non-true (illusory) pleasure (585e).
Conclusion:
  - Intellectual pleasure is true pleasure and strictly superior to bodily replenishment
    pleasure (585e–586c).

Hidden assumption exposed by Lean:
  - `MetaphysicalRealityMeasuresPleasure` (585b–e): the ontological reality/permanence of the
    object determines the truth and height of subjective pleasure.
-/

section Stage3

/-- Plato's three-tier hedonic scale (583c–584a): pain (below), calm/neutral midpoint,
    and genuine pleasure (above). -/
inductive HedonicState where
  | pain
  | neutral
  | genuinePleasure
  deriving DecidableEq

/-- Transitioning from pain to the neutral midpoint (`hesychia`) is mere relief from pain,
    mistaken for pleasure only by contrast (`skiagraphia`, 583b–584a). -/
def IsReliefIllusion (before after : HedonicState) : Prop :=
  before = .pain ∧ after = .neutral

/-- Machine-checked valid distinction (583d–584a): mere relief from pain never reaches
    `genuinePleasure`. -/
theorem relief_is_not_genuine_pleasure :
    ∀ b a, IsReliefIllusion b a → a ≠ .genuinePleasure := by
  intro b a ⟨_, hAfter⟩ hGen
  rw [hAfter] at hGen
  cases hGen

/-- Plato's famous rhetorical calculation of the king-to-tyrant happiness ratio (587b–e):
    distance 3 × 3 = 9, cubed to 9³ = 729. -/
theorem plato_729_calculation : 9 * 9 * 9 = 729 := rfl

structure ThirdProofBase (Pleasure : Type) where
  /-- Predicate: `p` is a bodily replenishment pleasure (perishable filling, 585b). -/
  IsReplenishmentPleasure : Pleasure → Prop
  /-- Predicate: `p` is an intellectual pleasure (filling the soul with eternal Being, 585c–e). -/
  IsIntellectualPleasure : Pleasure → Prop
  /-- Predicate: `p₁` has higher ontological reality (`μᾶλλον ὄντος`) than `p₂` (585b–d). -/
  HigherOntologicalReality : Pleasure → Pleasure → Prop
  /-- Predicate: `p` is a true, pure pleasure (`ἀληθὴς ἡδονή`, 583b, 585e). -/
  TruePleasure : Pleasure → Prop
  /-- Predicate: `p₁` is strictly superior in hedonic value/intensity to `p₂`. -/
  HigherPleasure : Pleasure → Pleasure → Prop
  /-- [EXPLICIT 585b–d] Intellectual pleasures (of eternal Being) possess higher ontological
      reality than bodily replenishment pleasures (of perishable objects). -/
  intellect_more_real_than_body :
    ∀ p₁ p₂, IsIntellectualPleasure p₁ → IsReplenishmentPleasure p₂ →
      HigherOntologicalReality p₁ p₂
  /-- [EXPLICIT 585e] True pleasure is strictly superior to non-true (illusory) pleasure. -/
  true_beats_illusory :
    ∀ p₁ p₂, TruePleasure p₁ → ¬ TruePleasure p₂ → HigherPleasure p₁ p₂

/-- [HIDDEN ASSUMPTION 585b–e] Ontological-hedonic bridge:
    higher metaphysical reality of the object guarantees `TruePleasure` and denies `TruePleasure`
    to the ontologically lesser object. -/
def MetaphysicalRealityMeasuresPleasure {Pleasure : Type} (B : ThirdProofBase Pleasure) : Prop :=
  ∀ p₁ p₂, B.HigherOntologicalReality p₁ p₂ → B.TruePleasure p₁ ∧ ¬ B.TruePleasure p₂

/-- Plato's Third Proof (585e–586c): WITH `MetaphysicalRealityMeasuresPleasure`, every
    intellectual pleasure is a `TruePleasure`, every bodily replenishment pleasure is not,
    and intellectual pleasure is strictly superior to bodily replenishment pleasure. -/
theorem intellectual_pleasure_superior_with_bridge
    {Pleasure : Type} (B : ThirdProofBase Pleasure)
    (hBridge : MetaphysicalRealityMeasuresPleasure B)
    (p₁ p₂ : Pleasure)
    (hInt : B.IsIntellectualPleasure p₁)
    (hRep : B.IsReplenishmentPleasure p₂) :
    B.TruePleasure p₁ ∧ ¬ B.TruePleasure p₂ ∧ B.HigherPleasure p₁ p₂ := by
  have hReal := B.intellect_more_real_than_body p₁ p₂ hInt hRep
  obtain ⟨hTrue1, hNotTrue2⟩ := hBridge p₁ p₂ hReal
  exact ⟨hTrue1, hNotTrue2, B.true_beats_illusory p₁ p₂ hTrue1 hNotTrue2⟩

/-- Two-element pleasure domain for the sensory-intensity counter-model. -/
inductive TwoPleasures where
  | contemplation
  | sensoryFeast
  deriving DecidableEq

/-- Finite counter-model (higher subjective intensity of transient sensory pleasure):
    contemplation genuinely has higher ontological reality than a sensory feast, yet both
    are genuinely experienced pleasures and the transient sensory feast has strictly higher
    subjective hedonic intensity than contemplation. -/
def sensoryIntensityModel : ThirdProofBase TwoPleasures where
  IsIntellectualPleasure p := p = .contemplation
  IsReplenishmentPleasure p := p = .sensoryFeast
  HigherOntologicalReality p₁ p₂ := p₁ = .contemplation ∧ p₂ = .sensoryFeast
  TruePleasure _ := True
  HigherPleasure p₁ p₂ := p₁ = .sensoryFeast ∧ p₂ = .contemplation
  intellect_more_real_than_body _ _ h1 h2 := ⟨h1, h2⟩
  true_beats_illusory _ _ _ hNotTrue := False.elim (hNotTrue trivial)

/-- Machine-checked refutation: without `MetaphysicalRealityMeasuresPleasure`, a transient
    sensory pleasure can strictly exceed contemplation in subjective hedonic intensity. -/
theorem third_proof_sensory_countermodel :
    sensoryIntensityModel.IsIntellectualPleasure .contemplation ∧
    sensoryIntensityModel.IsReplenishmentPleasure .sensoryFeast ∧
    sensoryIntensityModel.HigherPleasure .sensoryFeast .contemplation ∧
    ¬ sensoryIntensityModel.HigherPleasure .contemplation .sensoryFeast ∧
    ¬ MetaphysicalRealityMeasuresPleasure sensoryIntensityModel := by
  refine ⟨rfl, rfl, ⟨rfl, rfl⟩, ?_, ?_⟩
  · intro ⟨h, _⟩
    cases h
  · intro hBridge
    obtain ⟨_, hNotTrue⟩ := hBridge .contemplation .sensoryFeast ⟨rfl, rfl⟩
    exact hNotTrue trivial

end Stage3

/-!
================================================================================
STAGE 4: Closing — Many-Headed Beast, City in Heaven & Glaucon's Challenge (588b–592b)
================================================================================
Directly connects Book IX's finale to Book II's `MeetsGlauconChallenge`:
  `∀ a, T.IsJust a → ¬ T.HasGoodReputation a → T.IsHappy a`

Explicit premises (588b–592b):
  - Ordering one's soul by the paradigm of the City in Heaven (`ἐν οὐρανῷ παράδειγμα`, 592b)
    establishes the rule of the inner human being (`InnerHumanRules`).
  - Rule of the inner human being is incompatible with enslavement to the many-headed beast
    (`BeastRules`, 589a–b).
  - Injustice feeds and empowers the many-headed beast (588e–589a, 589d–e).

Book IX bridge axioms required to close Book II's `MeetsGlauconChallenge`:
  1. `JusticeEntailsInnerHumanRule` (589a–b): being just in Glaucon's sense guarantees that
     the inner human being rules the soul (echoing Book IV's converse Sachs bridge).
  2. `InnerRuleSufficientForHappiness` (580b–c, 588b–592b): inner rational rule (and its
     true pleasure) is *sufficient* for happiness regardless of external reputation or fortune.
-/

section Stage4

open Politeia.Book02.GlauconChallenge (ReputationTest MeetsGlauconChallenge)

structure GlauconClosureBase (Agent : Type) where
  /-- Book II's exact reputation-stripped test (`IsJust`, `HasGoodReputation`, `IsHappy`). -/
  rep : ReputationTest Agent
  /-- Predicate: the inner human being (reason) rules the lion and many-headed beast (589a–b). -/
  InnerHumanRules : Agent → Prop
  /-- Predicate: the many-headed beast (lawless appetite) rules the soul (588e–589a). -/
  BeastRules : Agent → Prop
  /-- Predicate: the agent orders their inner constitution by the City in Heaven (592b). -/
  LooksToHeavenlyCity : Agent → Prop
  /-- [EXPLICIT 592b] Looking to the paradigm in heaven establishes inner rational rule. -/
  heavenly_city_internalizes_rule : ∀ a, LooksToHeavenlyCity a → InnerHumanRules a
  /-- [EXPLICIT 589a–b] Inner rational rule is incompatible with rule by the many-headed beast. -/
  beast_incompatible_with_inner_rule : ∀ a, InnerHumanRules a → ¬ BeastRules a
  /-- [EXPLICIT 588e–589a, 589d–e] Injustice feeds and empowers the many-headed beast. -/
  injustice_feeds_beast : ∀ a, ¬ rep.IsJust a → BeastRules a

/-- [HIDDEN ASSUMPTION 589a–b] Book IX closure bridge 1:
    being just (in Glaucon's sense) guarantees that the inner human being rules the soul. -/
def JusticeEntailsInnerHumanRule {Agent : Type} (B : GlauconClosureBase Agent) : Prop :=
  ∀ a, B.rep.IsJust a → B.InnerHumanRules a

/-- [HIDDEN ASSUMPTION 580b–c, 588b–592b] Book IX closure bridge 2:
    inner rational rule (combining the First, Second, and Third Proofs) is *sufficient* for
    happiness regardless of external reputation or bodily fortune. -/
def InnerRuleSufficientForHappiness {Agent : Type} (B : GlauconClosureBase Agent) : Prop :=
  ∀ a, B.InnerHumanRules a → B.rep.IsHappy a

/-- Machine-checked valid deduction (588e–589b): an unjust agent cannot have the inner human
    ruling the soul (since injustice empowers the many-headed beast). -/
theorem unjust_cannot_have_inner_rule
    {Agent : Type} (B : GlauconClosureBase Agent)
    (a : Agent) (hUnjust : ¬ B.rep.IsJust a) :
    ¬ B.InnerHumanRules a := by
  intro hRule
  exact B.beast_incompatible_with_inner_rule a hRule (B.injustice_feeds_beast a hUnjust)

/-- City-in-Heaven corollary (592a–b): WITH `InnerRuleSufficientForHappiness`, an agent who
    orders their soul by the heavenly paradigm is happy even without good reputation. -/
theorem heavenly_city_agent_happy_without_reputation
    {Agent : Type} (B : GlauconClosureBase Agent)
    (hSuff : InnerRuleSufficientForHappiness B)
    (a : Agent) (hHeaven : B.LooksToHeavenlyCity a) (_hNoRep : ¬ B.rep.HasGoodReputation a) :
    B.rep.IsHappy a :=
  hSuff a (B.heavenly_city_internalizes_rule a hHeaven)

/-- Grand Closure of Book II's Glaucon Challenge (361b–d → 588b–592b):
    WITH `JusticeEntailsInnerHumanRule` and `InnerRuleSufficientForHappiness`, Book IX
    discharges Book II's exact `MeetsGlauconChallenge` without relying on external reputation. -/
theorem book9_closes_glaucon_challenge
    {Agent : Type} (B : GlauconClosureBase Agent)
    (hJustRule : JusticeEntailsInnerHumanRule B)
    (hSuff : InnerRuleSufficientForHappiness B) :
    MeetsGlauconChallenge B.rep := by
  intro a hJust _hNoRep
  exact hSuff a (hJustRule a hJust)

/-- Finite counter-model 4a (conventional justice without inner rational rule):
    `InnerRuleSufficientForHappiness` holds vacuously, yet a conventionally just agent
    lacking inner rational mastery fails `MeetsGlauconChallenge`. -/
def unmasteredJustModel : GlauconClosureBase Unit where
  rep := { IsJust := fun _ => True, HasGoodReputation := fun _ => False, IsHappy := fun _ => False }
  InnerHumanRules _ := False
  BeastRules _ := False
  LooksToHeavenlyCity _ := False
  heavenly_city_internalizes_rule _ h := h
  beast_incompatible_with_inner_rule _ h _ := h
  injustice_feeds_beast _ hNotJust := hNotJust trivial

/-- Machine-checked refutation: without `JusticeEntailsInnerHumanRule`, Book II's
    `MeetsGlauconChallenge` fails even when `InnerRuleSufficientForHappiness` holds. -/
theorem glaucon_closure_justice_rule_countermodel :
    InnerRuleSufficientForHappiness unmasteredJustModel ∧
    ¬ MeetsGlauconChallenge unmasteredJustModel.rep ∧
    ¬ JusticeEntailsInnerHumanRule unmasteredJustModel := by
  refine ⟨fun _ h => h, ?_, ?_⟩
  · intro hMeets
    exact hMeets () trivial (fun hRep => hRep)
  · intro hJustRule
    exact hJustRule () trivial

/-- Finite counter-model 4b (Glaucon's suffering just person under extreme external ruin):
    `JusticeEntailsInnerHumanRule` holds and the agent looks to the City in Heaven, yet
    extreme external infamy/torture (361e–362a) prevents `IsHappy` — falsifying both
    `InnerRuleSufficientForHappiness` and `MeetsGlauconChallenge`. -/
def sufferingJustManModel : GlauconClosureBase Unit where
  rep := { IsJust := fun _ => True, HasGoodReputation := fun _ => False, IsHappy := fun _ => False }
  InnerHumanRules _ := True
  BeastRules _ := False
  LooksToHeavenlyCity _ := True
  heavenly_city_internalizes_rule _ _ := trivial
  beast_incompatible_with_inner_rule _ _ hBeast := hBeast
  injustice_feeds_beast _ hNotJust := hNotJust trivial

/-- Machine-checked refutation: without `InnerRuleSufficientForHappiness`, Book II's
    `MeetsGlauconChallenge` fails even when `JusticeEntailsInnerHumanRule` holds. -/
theorem glaucon_closure_sufficiency_countermodel :
    JusticeEntailsInnerHumanRule sufferingJustManModel ∧
    sufferingJustManModel.LooksToHeavenlyCity () ∧
    ¬ MeetsGlauconChallenge sufferingJustManModel.rep ∧
    ¬ InnerRuleSufficientForHappiness sufferingJustManModel := by
  refine ⟨fun _ _ => trivial, trivial, ?_, ?_⟩
  · intro hMeets
    exact hMeets () trivial (fun hRep => hRep)
  · intro hSuff
    exact hSuff () trivial

end Stage4

end Politeia.Book09.ThreeProofsOfHappiness
