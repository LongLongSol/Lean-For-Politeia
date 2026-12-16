/-
  Politeia — Book X (595a–621d): Poetry, Immortality & the Myth of Er
  =================================================================
  1. The three beds, the standing of user, maker and imitator, and poetic habituation.
  2. The proper evil argument and two independent finite counter-models.
  3. Restoration of reputation and rewards, and responsibility for choosing a life.
-/

namespace Politeia.Book10.PoetryAndImmortality

/-!
================================================================================
STAGE 1: The Three Beds and the Critique of Imitation (595a–608b)
================================================================================
-/

section Stage1

inductive BedLevel where
  | form
  | madeBed
  | paintedAppearance

inductive BedProducer where
  | god
  | carpenter
  | painter

/-- Ordinal place in the descent from reality (597b–e). -/
def bedRank : BedLevel → Nat
  | .form => 1
  | .madeBed => 2
  | .paintedAppearance => 3

inductive ArtifactRole where
  | user
  | maker
  | imitator

inductive EpistemicStanding where
  | knowledge
  | rightOpinion
  | ignorance

/-- Standing with respect to an artifact's excellence in use (601d–602b). -/
def epistemicRank : EpistemicStanding → Nat
  | .knowledge => 2
  | .rightOpinion => 1
  | .ignorance => 0

structure MimesisBase (Work : Type) where
  producer : BedLevel → BedProducer
  LooksTo : BedLevel → BedLevel → Prop
  standing : ArtifactRole → EpistemicStanding
  IsArt : Work → Prop
  CopiesSensibleAppearance : Work → Prop
  DirectlyDisclosesUniversal : Work → Prop
  paintedBed : Work
  /-- [EXPLICIT 596b–597b] The god produces the Form, and the carpenter makes the bed. -/
  form_and_bed_producers : producer .form = .god ∧ producer .madeBed = .carpenter
  /-- [EXPLICIT 597d–e] The painter is the producer of the painted appearance. -/
  appearance_producer : producer .paintedAppearance = .painter
  /-- [EXPLICIT 596b, 598a–b] The carpenter looks to the Form, the painter to how the bed looks. -/
  bed_dependencies : LooksTo .madeBed .form ∧ LooksTo .paintedAppearance .madeBed
  /-- [EXPLICIT 601d–602a] The user knows the artifact's excellence, and the maker has right opinion. -/
  user_and_maker_standing : standing .user = .knowledge ∧ standing .maker = .rightOpinion
  /-- [EXPLICIT 602a–b] The imitator has neither knowledge nor right opinion of its excellence. -/
  imitator_standing : standing .imitator = .ignorance
  /-- [EXPLICIT 598a–c] The painted bed exemplifies depiction of a sensible appearance. -/
  painted_bed_copies_appearance : IsArt paintedBed ∧ CopiesSensibleAppearance paintedBed

/-- The two dependencies descend strictly in the order of reality (596b–598b). -/
theorem three_beds_ontological_order {Work : Type} (B : MimesisBase Work) :
    B.producer .form = .god ∧
    B.producer .madeBed = .carpenter ∧
    B.producer .paintedAppearance = .painter ∧
    (B.LooksTo .madeBed .form ∧ bedRank .form < bedRank .madeBed) ∧
    (B.LooksTo .paintedAppearance .madeBed ∧ bedRank .madeBed < bedRank .paintedAppearance) :=
  ⟨B.form_and_bed_producers.1, B.form_and_bed_producers.2, B.appearance_producer,
    ⟨B.bed_dependencies.1, Nat.lt_succ_self 1⟩, ⟨B.bed_dependencies.2, Nat.lt_succ_self 2⟩⟩

/-- The three roles descend strictly in epistemic standing (601d–602b). -/
theorem user_maker_imitator_epistemic_order {Work : Type} (B : MimesisBase Work) :
    epistemicRank (B.standing .maker) < epistemicRank (B.standing .user) ∧
    epistemicRank (B.standing .imitator) < epistemicRank (B.standing .maker) := by
  rw [B.user_and_maker_standing.1, B.user_and_maker_standing.2, B.imitator_standing]
  exact ⟨Nat.lt_succ_self 1, Nat.lt_succ_self 0⟩

/-- [HIDDEN ASSUMPTION 598a–c, 601d–602b] The painter's relation to a sensible appearance
    exhausts what art can do. Art cannot directly disclose a universal. -/
def ArtOnlyCopiesSensibleAppearances {Work : Type} (B : MimesisBase Work) : Prop :=
  ∀ w, B.IsArt w → B.CopiesSensibleAppearance w ∧ ¬ B.DirectlyDisclosesUniversal w

theorem art_cannot_disclose_universals_with_bridge
    {Work : Type} (B : MimesisBase Work) (hArt : ArtOnlyCopiesSensibleAppearances B) :
    ∀ w, B.IsArt w → ¬ B.DirectlyDisclosesUniversal w :=
  fun w hw => (hArt w hw).2

inductive ExampleWork where
  | bedPainting
  | abstractStudy

/-- The painter copies the sensible bed. An abstract study makes a universal structure
    available to intuition, while the three roles keep their standing regarding artifact use. -/
def abstractArtModel : MimesisBase ExampleWork where
  producer b :=
    match b with
    | .form => .god
    | .madeBed => .carpenter
    | .paintedAppearance => .painter
  LooksTo b target :=
    match b, target with
    | .madeBed, .form => True
    | .paintedAppearance, .madeBed => True
    | _, _ => False
  standing role :=
    match role with
    | .user => .knowledge
    | .maker => .rightOpinion
    | .imitator => .ignorance
  IsArt _ := True
  CopiesSensibleAppearance w :=
    match w with
    | .bedPainting => True
    | .abstractStudy => False
  DirectlyDisclosesUniversal w :=
    match w with
    | .bedPainting => False
    | .abstractStudy => True
  paintedBed := .bedPainting
  form_and_bed_producers := ⟨rfl, rfl⟩
  appearance_producer := rfl
  bed_dependencies := ⟨trivial, trivial⟩
  user_and_maker_standing := ⟨rfl, rfl⟩
  imitator_standing := rfl
  painted_bed_copies_appearance := ⟨trivial, trivial⟩

theorem abstract_art_countermodel :
    ¬ (∀ w, abstractArtModel.IsArt w → ¬ abstractArtModel.DirectlyDisclosesUniversal w) := by
  intro h
  exact h .abstractStudy trivial trivial

theorem art_only_copies_not_derivable : ¬ ArtOnlyCopiesSensibleAppearances abstractArtModel :=
  fun h => abstract_art_countermodel (art_cannot_disclose_universals_with_bridge abstractArtModel h)

structure PoeticHabituationBase (Poem Audience : Type) where
  IndulgesOnHearing : Poem → Audience → Prop
  StrengthensUnrulyPart : Poem → Audience → Prop
  UnderminesSelfRule : Poem → Audience → Prop
  /-- [EXPLICIT 605c–606b] Indulging in represented grief nourishes the disposition to grieve. -/
  indulgence_feeds_disposition : ∀ p a, IndulgesOnHearing p a → StrengthensUnrulyPart p a
  /-- [EXPLICIT 606b–d] Nourishing what ought to be governed makes self-government worse. -/
  nourished_disposition_undermines_rule : ∀ p a, StrengthensUnrulyPart p a → UnderminesSelfRule p a

/-- The psychological inference applies to the audience that indulges in the representation. -/
theorem poetic_indulgence_undermines_self_rule
    {Poem Audience : Type} (B : PoeticHabituationBase Poem Audience) :
    ∀ p a, B.IndulgesOnHearing p a → B.UnderminesSelfRule p a :=
  fun p a h => B.nourished_disposition_undermines_rule p a (B.indulgence_feeds_disposition p a h)

end Stage1

/-!
================================================================================
STAGE 2: The Proper Evil Argument for Immortality (608c–611a)
================================================================================
`Destroys x e` means that `e` can make `x` cease to exist. It covers possible
destructive mechanisms, including the loss of a supporting body.
-/

section Stage2

structure ImmortalityBase (Thing Evil : Type) where
  ProperEvil : Thing → Evil → Prop
  Corrupts : Thing → Evil → Prop
  Destroys : Thing → Evil → Prop
  soul : Thing
  moralVice : Evil
  /-- [EXPLICIT 608e–609a] A thing has an evil proper to it, such as rust for iron. -/
  each_has_proper_evil : ∀ x, ∃ e, ProperEvil x e
  /-- [EXPLICIT 609a–b] A thing's proper evil makes it worse. -/
  proper_evil_corrupts : ∀ x e, ProperEvil x e → Corrupts x e
  /-- [EXPLICIT 609c] Moral vice is an evil proper to the soul. -/
  moral_vice_is_proper : ProperEvil soul moralVice
  /-- [EXPLICIT 609c–610e] Moral vice can corrupt the soul without dissolving it. -/
  moral_vice_cannot_destroy : ¬ Destroys soul moralVice

/-- [HIDDEN ASSUMPTION 609a–b, 609e–610c] Destruction must occur through an evil proper
    to the thing itself. An external trigger would have to operate through such an evil. -/
def OnlyProperEvilCanDestroy {Thing Evil : Type} (B : ImmortalityBase Thing Evil) : Prop :=
  ∀ x e, B.Destroys x e → B.ProperEvil x e

/-- [HIDDEN ASSUMPTION 609c, 610b–e] Moral vice, treated as one class of causes,
    exhausts the evils proper to the soul. -/
def MoralViceIsOnlyProperEvilOfSoul {Thing Evil : Type} (B : ImmortalityBase Thing Evil) : Prop :=
  ∀ e, B.ProperEvil B.soul e → e = B.moralVice

def Immortal {Thing Evil : Type} (B : ImmortalityBase Thing Evil) (x : Thing) : Prop :=
  ∀ e, ¬ B.Destroys x e

/-- The general inference stated at 609b follows from the restriction on destructive causes. -/
theorem indestructible_if_proper_evils_cannot_destroy
    {Thing Evil : Type} (B : ImmortalityBase Thing Evil)
    (hOnly : OnlyProperEvilCanDestroy B) (x : Thing)
    (hResists : ∀ e, B.ProperEvil x e → ¬ B.Destroys x e) :
    Immortal B x :=
  fun e hDestroys => hResists e (hOnly x e hDestroys) hDestroys

theorem soul_resists_proper_evils_with_exhaustiveness
    {Thing Evil : Type} (B : ImmortalityBase Thing Evil)
    (hVice : MoralViceIsOnlyProperEvilOfSoul B) :
    ∀ e, B.ProperEvil B.soul e → ¬ B.Destroys B.soul e := by
  intro e hProper
  rw [hVice e hProper]
  exact B.moral_vice_cannot_destroy

/-- The soul's immortality (610e–611a) uses both restrictions. -/
theorem soul_immortality_with_bridges
    {Thing Evil : Type} (B : ImmortalityBase Thing Evil)
    (hOnly : OnlyProperEvilCanDestroy B) (hVice : MoralViceIsOnlyProperEvilOfSoul B) :
    Immortal B B.soul :=
  indestructible_if_proper_evils_cannot_destroy B hOnly B.soul
    (soul_resists_proper_evils_with_exhaustiveness B hVice)

inductive SoulEvil where
  | moralVice
  | carrierBreakdown

/-- Carrier breakdown destroys the soul even though the soul resists its sole proper evil. -/
def externalDestructionModel : ImmortalityBase Unit SoulEvil where
  ProperEvil _ e := e = .moralVice
  Corrupts _ _ := True
  Destroys _ e := e = .carrierBreakdown
  soul := ()
  moralVice := .moralVice
  each_has_proper_evil _ := ⟨.moralVice, rfl⟩
  proper_evil_corrupts _ _ _ := trivial
  moral_vice_is_proper := rfl
  moral_vice_cannot_destroy := by
    intro h
    cases h

theorem external_destruction_preserves_moral_vice_exhaustiveness :
    MoralViceIsOnlyProperEvilOfSoul externalDestructionModel :=
  fun _ h => h

theorem external_destruction_countermodel :
    (∀ e, externalDestructionModel.ProperEvil externalDestructionModel.soul e →
      ¬ externalDestructionModel.Destroys externalDestructionModel.soul e) ∧
    ¬ Immortal externalDestructionModel externalDestructionModel.soul :=
  ⟨soul_resists_proper_evils_with_exhaustiveness externalDestructionModel
      external_destruction_preserves_moral_vice_exhaustiveness,
    fun h => h .carrierBreakdown rfl⟩

theorem only_proper_evil_not_derivable : ¬ OnlyProperEvilCanDestroy externalDestructionModel :=
  fun h => external_destruction_countermodel.2
    (indestructible_if_proper_evils_cannot_destroy externalDestructionModel h
      externalDestructionModel.soul external_destruction_countermodel.1)

/-- Here the soul is understood as constituted by its carrier. Loss of that organization
    counts as a second proper evil. -/
def constitutiveDestructionModel : ImmortalityBase Unit SoulEvil where
  ProperEvil _ _ := True
  Corrupts _ _ := True
  Destroys _ e := e = .carrierBreakdown
  soul := ()
  moralVice := .moralVice
  each_has_proper_evil _ := ⟨.moralVice, trivial⟩
  proper_evil_corrupts _ _ _ := trivial
  moral_vice_is_proper := trivial
  moral_vice_cannot_destroy := by
    intro h
    cases h

theorem constitutive_destruction_preserves_proper_evil_restriction :
    OnlyProperEvilCanDestroy constitutiveDestructionModel :=
  fun _ _ _ => trivial

theorem constitutive_destruction_countermodel :
    ¬ Immortal constitutiveDestructionModel constitutiveDestructionModel.soul :=
  fun h => h .carrierBreakdown rfl

theorem moral_vice_exhaustiveness_not_derivable :
    ¬ MoralViceIsOnlyProperEvilOfSoul constitutiveDestructionModel :=
  fun h => constitutive_destruction_countermodel
    (soul_immortality_with_bridges constitutiveDestructionModel
      constitutive_destruction_preserves_proper_evil_restriction h)

end Stage2

/-!
================================================================================
STAGE 3: Reputation Restored and Responsibility in the Myth of Er (612a–621d)
================================================================================
-/

section Stage3

inductive ReputationContext where
  | maskedComparison
  | restored

/-- The agents are the subjects of the comparison between justice and injustice. -/
structure ReputationRestorationBase (Agent : Type) where
  IsJust : Agent → Prop
  IntrinsicBenefit : Agent → Prop
  AppearsJust : ReputationContext → Agent → Prop
  ExternalReward : Agent → Prop
  /-- [EXPLICIT 612b] The completed comparison credits justice with a benefit to the soul itself. -/
  justice_benefits_the_soul : ∀ a, IsJust a → IntrinsicBenefit a
  /-- [EXPLICIT 612c–d] In the comparison, the just seem unjust and the unjust seem just. -/
  comparison_reverses_reputation : ∀ a, AppearsJust .maskedComparison a ↔ ¬ IsJust a
  /-- [EXPLICIT 612d] The dialogue restores the repute of justice. -/
  restored_reputation : ∀ a, IsJust a → AppearsJust .restored a
  /-- [EXPLICIT 612c–d] The restored repute brings the prizes attached to it. -/
  restored_reputation_brings_rewards : ∀ a, AppearsJust .restored a → ExternalReward a

theorem justice_benefits_even_with_reputation_reversed
    {Agent : Type} (B : ReputationRestorationBase Agent) {a : Agent} (hJust : B.IsJust a) :
    B.IntrinsicBenefit a ∧ ¬ B.AppearsJust .maskedComparison a :=
  ⟨B.justice_benefits_the_soul a hJust, fun h => (B.comparison_reverses_reputation a).mp h hJust⟩

theorem reputation_and_rewards_restored
    {Agent : Type} (B : ReputationRestorationBase Agent) {a : Agent} (hJust : B.IsJust a) :
    B.IntrinsicBenefit a ∧ B.AppearsJust .restored a ∧ B.ExternalReward a := by
  have hEsteem := B.restored_reputation a hJust
  exact ⟨B.justice_benefits_the_soul a hJust, hEsteem, B.restored_reputation_brings_rewards a hEsteem⟩

structure ErChoiceBase (Soul Habit Lot Life : Type) where
  priorHabit : Soul → Habit
  drawnLot : Soul → Lot
  chosenLife : Soul → Life
  Offered : Lot → Life → Prop
  CanChoose : Habit → Lot → Life → Prop
  DivinelyAssigned : Soul → Prop
  /-- [EXPLICIT 617d–e] Choice is among lives on offer at a soul's turn in the order. -/
  effective_choices_are_offered : ∀ h l v, CanChoose h l v → Offered l v
  /-- [EXPLICIT 617e, 620a–d] Each soul makes a selection from its effective options. -/
  chosen_life_is_possible : ∀ s, CanChoose (priorHabit s) (drawnLot s) (chosenLife s)
  /-- [EXPLICIT 617e] The divinity does not assign a soul the life it selects. -/
  god_does_not_assign_life : ∀ s, ¬ DivinelyAssigned s

/-- [HIDDEN ASSUMPTION 617e, 619b–620d] Holding the soul's habits and lot fixed leaves
    it able to choose a life other than the one it selects. -/
def FreeChoiceWithoutPriorDeterminism {Soul Habit Lot Life : Type}
    (B : ErChoiceBase Soul Habit Lot Life) : Prop :=
  ∀ s, ∃ v, B.CanChoose (B.priorHabit s) (B.drawnLot s) v ∧ v ≠ B.chosenLife s

/-- Responsibility in the sense of control over the selection. -/
def ChooserResponsible {Soul Habit Lot Life : Type}
    (B : ErChoiceBase Soul Habit Lot Life) (s : Soul) : Prop :=
  B.CanChoose (B.priorHabit s) (B.drawnLot s) (B.chosenLife s) ∧
    ∃ v, B.CanChoose (B.priorHabit s) (B.drawnLot s) v ∧ v ≠ B.chosenLife s

/-- The divinity bears no responsibility as the assigner of the life selected. -/
def GodBlamelessForChoice {Soul Habit Lot Life : Type}
    (B : ErChoiceBase Soul Habit Lot Life) (s : Soul) : Prop :=
  ¬ B.DivinelyAssigned s

/-- Aitia helomenou, theos anaitios (617e), read as responsibility for the selection. -/
theorem er_choice_responsibility_with_free_choice
    {Soul Habit Lot Life : Type} (B : ErChoiceBase Soul Habit Lot Life)
    (hFree : FreeChoiceWithoutPriorDeterminism B) :
    ∀ s, ChooserResponsible B s ∧ GodBlamelessForChoice B s :=
  fun s => ⟨⟨B.chosen_life_is_possible s, hFree s⟩, B.god_does_not_assign_life s⟩

inductive PriorHabit where
  | entrenched
  | deliberative

inductive ChoiceLot where
  | first
  | last

inductive LifePattern where
  | tyrannical
  | moderate

/-- Both lives are on offer at the first turn. Entrenched habit leaves the chooser with
    only the tyrannical life as an effective option at that turn. -/
def determinedLifeChoiceModel : ErChoiceBase Unit PriorHabit ChoiceLot LifePattern where
  priorHabit _ := .entrenched
  drawnLot _ := .first
  chosenLife _ := .tyrannical
  Offered l v :=
    match l with
    | .first => True
    | .last => v = .moderate
  CanChoose h l v :=
    match h, l with
    | .entrenched, .first => v = .tyrannical
    | .deliberative, .first => True
    | _, .last => v = .moderate
  DivinelyAssigned _ := False
  effective_choices_are_offered h l _ hCan := by
    cases l with
    | first => trivial
    | last => cases h <;> exact hCan
  chosen_life_is_possible _ := rfl
  god_does_not_assign_life _ h := h

theorem determined_life_lacks_chooser_control :
    determinedLifeChoiceModel.Offered .first .moderate ∧
    GodBlamelessForChoice determinedLifeChoiceModel () ∧
    ¬ ChooserResponsible determinedLifeChoiceModel () := by
  refine ⟨trivial, determinedLifeChoiceModel.god_does_not_assign_life (), ?_⟩
  intro hResponsible
  obtain ⟨v, hCan, hDifferent⟩ := hResponsible.2
  exact hDifferent hCan

theorem er_choice_responsibility_countermodel :
    ¬ (∀ s, ChooserResponsible determinedLifeChoiceModel s ∧
      GodBlamelessForChoice determinedLifeChoiceModel s) :=
  fun h => determined_life_lacks_chooser_control.2.2 (h ()).1

theorem free_choice_not_derivable : ¬ FreeChoiceWithoutPriorDeterminism determinedLifeChoiceModel :=
  fun h => er_choice_responsibility_countermodel
    (er_choice_responsibility_with_free_choice determinedLifeChoiceModel h)

end Stage3

end Politeia.Book10.PoetryAndImmortality
