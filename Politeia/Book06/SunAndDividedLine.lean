/-
  Politeia — Book VI (504e–511e): The Form of the Good, Sun Analogy & Divided Line
  ================================================================================
  Distilling the metaphysical and epistemological climax of Book VI in Lean 4
  (zero Mathlib, zero `sorry`).

  1. Refuting Candidate Definitions of the Good (505b–c):
     - 1a (505b–c): Valid circularity reductio against "Good = Knowledge" (knowledge of what?
       Knowledge of the Good — a vicious definitional circle).
     - 1b (505c): Valid contradiction reductio against "Good = Pleasure" (some pleasures are bad).
  2. The Sun Analogy & The Form of the Good (507c–509c):
     Just as the sun grants visibility and growth to visible things, the Form of the Good
     grants truth and being to intelligible things, grants knowledge capacity to the knower,
     and transcends being in dignity and power (`epekeina tes ousias`, 509b).
     Lean exposes the quantifier-shift hidden assumption (`SingleUnifyingSourceOfTruthAndBeing`:
     upgrading "every intelligible has a source" to "one single supreme source governs all
     intelligibles") and refutes its necessity via a finite counter-model (`pluralSourcesModel`).
  3. The Divided Line (509d–511e):
     Formalizes the strict 4-tier epistemic hierarchy (`eikasia` < `pistis` < `dianoia` < `noesis`),
     contrasts mathematics (downward from hypotheses, using visible diagrams) with dialectic
     (upward from hypotheses toward an unhypothetical first principle `anhypotheton`), exposes
     the hidden assumption (`UnhypotheticalFirstPrincipleExists`), and refutes its necessity via
     both a finite mutual-grounding counter-model (`coherentistCycleModel`) and an acyclic
     infinite-regress counter-model (`infiniteRegressModel`).
-/

namespace Politeia.Book06.SunAndDividedLine

/-!
================================================================================
STAGE 1: Refuting "Good = Knowledge" & "Good = Pleasure" (505b–c)
================================================================================
Both refutations are machine-checked valid deductions requiring no hidden bridge.
-/

section Stage1

/-- Stage 1a (505b–c): The refined define the Good as knowledge/understanding (`φρόνησις`),
    but when pressed ("knowledge of what?") must answer "knowledge of the Good". -/
structure GoodAsKnowledgePremises (Concept : Type) where
  /-- `Defines x y` means concept `x` is defined as `y`. -/
  Defines : Concept → Concept → Prop
  /-- `DependsOn y x` means the content of `y` presupposes `x`. -/
  DependsOn : Concept → Concept → Prop
  good : Concept
  knowledgeOfGood : Concept
  /-- [EXPLICIT 505b] "Knowledge of the Good" presupposes the Good itself. -/
  knowledge_depends_on_good : DependsOn knowledgeOfGood good
  /-- [EXPLICIT 505b–c] Non-circularity of definition: a valid definition cannot
      presuppose the very concept being defined. -/
  valid_def_non_circular : ∀ x y, Defines x y → ¬ DependsOn y x

/-- Machine-checked valid refutation (505b–c): the Good cannot be defined as
    knowledge of the Good without vicious circularity. -/
theorem good_is_not_knowledge
    {Concept : Type} (P : GoodAsKnowledgePremises Concept) :
    ¬ P.Defines P.good P.knowledgeOfGood := by
  intro hDef
  exact P.valid_def_non_circular P.good P.knowledgeOfGood hDef P.knowledge_depends_on_good

/-- Stage 1b (505c): The many define the Good as pleasure (`ἡδονή`), yet admit that
    some pleasures are bad. -/
structure GoodAsPleasurePremises (Item : Type) where
  IsPleasure : Item → Prop
  IsGood : Item → Prop
  IsBad : Item → Prop
  /-- [EXPLICIT 505c] Even hedonists concede that bad pleasures exist. -/
  bad_pleasure_exists : ∃ x, IsPleasure x ∧ IsBad x
  /-- [EXPLICIT 505c] Nothing bad is good. -/
  bad_not_good : ∀ x, IsBad x → ¬ IsGood x

/-- Machine-checked valid refutation (505c): pleasure cannot be identical with the Good. -/
theorem good_is_not_pleasure
    {Item : Type} (P : GoodAsPleasurePremises Item) :
    ¬ (∀ x, P.IsPleasure x → P.IsGood x) := by
  intro hAllGood
  obtain ⟨x, hPleasure, hBad⟩ := P.bad_pleasure_exists
  exact P.bad_not_good x hBad (hAllGood x hPleasure)

end Stage1

/-!
================================================================================
STAGE 2: The Sun Analogy & The Form of the Good (507c–509c)
================================================================================
Explicit premises:
  - The sun provides visibility and growth to all visible things (508a–b, 509b).
  - Every intelligible object has a source of its truth and being (508e, 509b).
  - Any source that provides truth and being to ALL intelligible objects grants
    knowledge capacity and transcends being (`epekeina tes ousias`, 508e–509b).
Conclusion:
  - There exists a single supreme Form of the Good providing truth and being to all
    intelligible objects, granting knowledge capacity, and transcending being (509b).

Hidden assumption exposed by Lean:
  - `SingleUnifyingSourceOfTruthAndBeing` (508e–509b): a quantifier shift from
    `∀ x, ∃ s` (every intelligible has some source) to `∃ g, ∀ x` (a single supreme
    source unifies all intelligible domains).
  - Without it, a finite counter-model (`pluralSourcesModel`) gives mathematical forms
    and ethical forms distinct independent sources, refuting the existence of a single
    transcendent Form of the Good.
-/

section Stage2

structure SunAnalogyBase (Object Source : Type) where
  IsVisible : Object → Prop
  IsIntelligible : Object → Prop
  /-- `ProvidesVisibilityAndGrowth s o`: `s` grants visibility and growth to `o` (508a–b, 509b). -/
  ProvidesVisibilityAndGrowth : Source → Object → Prop
  /-- `ProvidesTruthAndBeing s o`: `s` grants truth and being to `o` (508e, 509b). -/
  ProvidesTruthAndBeing : Source → Object → Prop
  /-- `GrantsKnowledgeCapacity s`: `s` empowers the knower with the capacity for knowledge (508e). -/
  GrantsKnowledgeCapacity : Source → Prop
  /-- `TranscendsBeing s`: `s` is beyond being in dignity and power (`epekeina tes ousias`, 509b). -/
  TranscendsBeing : Source → Prop
  sun : Source
  /-- [EXPLICIT 508a–b, 509b] The sun provides visibility and growth to every visible thing. -/
  sun_governs_visible : ∀ x, IsVisible x → ProvidesVisibilityAndGrowth sun x
  /-- [EXPLICIT 508e, 509b] Every intelligible object has some source of truth and being. -/
  every_intelligible_has_source : ∀ x, IsIntelligible x → ∃ s, ProvidesTruthAndBeing s x
  /-- [EXPLICIT 508e–509b] A source of truth and being for all intelligibles grants knowledge
      capacity and transcends being (`epekeina tes ousias`). -/
  universal_source_grants_knowledge_and_transcends :
    ∀ s, (∀ x, IsIntelligible x → ProvidesTruthAndBeing s x) →
      GrantsKnowledgeCapacity s ∧ TranscendsBeing s

/-- [HIDDEN ASSUMPTION 508e–509b] Monistic unification of truth and being:
    all intelligible objects depend on a SINGLE supreme source (quantifier shift `∀∃ → ∃∀`). -/
def SingleUnifyingSourceOfTruthAndBeing {Object Source : Type}
    (B : SunAnalogyBase Object Source) : Prop :=
  ∃ g : Source, ∀ x, B.IsIntelligible x → B.ProvidesTruthAndBeing g x

/-- Socrates's conclusion (508e–509b): WITH `SingleUnifyingSourceOfTruthAndBeing`,
    there exists a supreme Form of the Good that illuminates all intelligibles, grants
    knowledge capacity, and transcends being (`epekeina tes ousias`). -/
theorem form_of_good_with_unifying_source
    {Object Source : Type} (B : SunAnalogyBase Object Source)
    (hSingle : SingleUnifyingSourceOfTruthAndBeing B) :
    ∃ g : Source,
      (∀ x, B.IsIntelligible x → B.ProvidesTruthAndBeing g x) ∧
      B.GrantsKnowledgeCapacity g ∧
      B.TranscendsBeing g := by
  obtain ⟨g, hProvidesAll⟩ := hSingle
  obtain ⟨hKnow, hTrans⟩ := B.universal_source_grants_knowledge_and_transcends g hProvidesAll
  exact ⟨g, hProvidesAll, hKnow, hTrans⟩

/-- Concrete finite counter-model (pluralistic ontology): visible things are governed by
    the physical sun, mathematical forms by `logicPrinciple`, and ethical forms by
    `valuePrinciple`. Every intelligible has a source, yet no single supreme source unifies
    them and nothing transcends being. -/
inductive AnalogyObject where
  | visibleThing
  | mathForm
  | ethicalForm
  deriving DecidableEq

inductive PluralSource where
  | physicalSun
  | logicPrinciple
  | valuePrinciple
  deriving DecidableEq

def pluralSourcesModel : SunAnalogyBase AnalogyObject PluralSource where
  IsVisible o :=
    match o with
    | .visibleThing => True
    | .mathForm => False
    | .ethicalForm => False
  IsIntelligible o :=
    match o with
    | .visibleThing => False
    | .mathForm => True
    | .ethicalForm => True
  ProvidesVisibilityAndGrowth s o :=
    match s, o with
    | .physicalSun, .visibleThing => True
    | _, _ => False
  ProvidesTruthAndBeing s o :=
    match s, o with
    | .logicPrinciple, .mathForm => True
    | .valuePrinciple, .ethicalForm => True
    | _, _ => False
  GrantsKnowledgeCapacity _ := False
  TranscendsBeing _ := False
  sun := .physicalSun
  sun_governs_visible x hVis := by
    cases x
    · exact trivial
    · exact hVis.elim
    · exact hVis.elim
  every_intelligible_has_source x hInt := by
    cases x
    · exact hInt.elim
    · exact ⟨.logicPrinciple, trivial⟩
    · exact ⟨.valuePrinciple, trivial⟩
  universal_source_grants_knowledge_and_transcends s hAll := by
    cases s
    · exact (hAll .mathForm trivial).elim
    · exact (hAll .ethicalForm trivial).elim
    · exact (hAll .mathForm trivial).elim

/-- Machine-checked refutation: without `SingleUnifyingSourceOfTruthAndBeing`, no transcendent
    Form of the Good unifying all intelligibles need exist. -/
theorem sun_analogy_countermodel :
    ¬ ∃ g : PluralSource,
      (∀ x, pluralSourcesModel.IsIntelligible x → pluralSourcesModel.ProvidesTruthAndBeing g x) ∧
      pluralSourcesModel.GrantsKnowledgeCapacity g ∧
      pluralSourcesModel.TranscendsBeing g := by
  intro h
  obtain ⟨g, _, hKnow, _⟩ := h
  exact hKnow

/-- Corollary: `SingleUnifyingSourceOfTruthAndBeing` is strictly independent of `SunAnalogyBase`. -/
theorem single_unifying_source_not_derivable :
    ¬ SingleUnifyingSourceOfTruthAndBeing pluralSourcesModel := by
  intro hSingle
  obtain ⟨g, hAll⟩ := hSingle
  cases g
  · exact hAll .mathForm trivial
  · exact hAll .ethicalForm trivial
  · exact hAll .mathForm trivial

end Stage2

/-!
================================================================================
STAGE 3: The Divided Line (509d–511e)
================================================================================
1. Four epistemic states in strict clarity order:
   `eikasia` (imagination) < `pistis` (belief) < `dianoia` (mathematics) < `noesis` (dialectic).
2. Structural contrast between mathematics (`dianoia`, 510c–511a) and dialectic (`noesis`, 511b–c):
   mathematics works downward from unexamined hypotheses using visible diagrams; dialectic
   uses hypotheses as stepping-stones to ascend toward an unhypothetical first principle
   (`anhypotheton`, 510b, 511b).
3. Hidden assumption exposed by Lean:
   - `UnhypotheticalFirstPrincipleExists` (511b–c): ascending from hypotheses must terminate
     at a unique unhypothetical first principle rather than looping in mutual justification or
     descending into infinite regress.
   - Refuted by both a 2-element finite counter-model (`coherentistCycleModel`) and an acyclic
     `Nat` counter-model (`infiniteRegressModel`).
-/

section Stage3

/-- The four epistemic states on the Divided Line (511d–e). -/
inductive EpistemicState where
  /-- Imagination (εἰκασία): grasping shadows and reflections (509e–510a). -/
  | eikasia
  /-- Belief (πίστις): grasping visible physical objects (510a). -/
  | pistis
  /-- Discursive thought / mathematics (διάνοια): deducing from hypotheses with diagrams (510c–511a). -/
  | dianoia
  /-- Dialectical understanding (νόησις): pure rational ascent to the first principle (511b–e). -/
  | noesis
  deriving DecidableEq

/-- Clarity/truth rank of each segment of the Divided Line (511e). -/
def EpistemicState.clarityRank : EpistemicState → Nat
  | .eikasia => 0
  | .pistis  => 1
  | .dianoia => 2
  | .noesis  => 3

/-- Strict hierarchy relation on the Divided Line: `s₂` is strictly clearer than `s₁`. -/
def StrictlyClearer (s₁ s₂ : EpistemicState) : Prop :=
  s₁.clarityRank < s₂.clarityRank

/-- Machine-checked strict 4-tier hierarchy: `eikasia < pistis < dianoia < noesis` (511d–e). -/
theorem divided_line_strict_hierarchy :
    StrictlyClearer .eikasia .pistis ∧
    StrictlyClearer .pistis .dianoia ∧
    StrictlyClearer .dianoia .noesis := by
  exact ⟨Nat.zero_lt_succ 0,
         Nat.succ_lt_succ (Nat.zero_lt_succ 0),
         Nat.succ_lt_succ (Nat.succ_lt_succ (Nat.zero_lt_succ 0))⟩

theorem strictly_clearer_trans {a b c : EpistemicState}
    (hab : StrictlyClearer a b) (hbc : StrictlyClearer b c) :
    StrictlyClearer a c :=
  Nat.lt_trans hab hbc

theorem strictly_clearer_irrefl (a : EpistemicState) : ¬ StrictlyClearer a a :=
  Nat.lt_irrefl a.clarityRank

/-- Whether an epistemic state relies on visible images or diagrams (510d–e). -/
def EpistemicState.usesVisibleDiagrams : EpistemicState → Bool
  | .eikasia => true
  | .pistis  => true
  | .dianoia => true
  | .noesis  => false

/-- Whether an epistemic state ascends above hypotheses toward an unhypothetical first
    principle rather than merely deducing downward from hypotheses (510b, 511b). -/
def EpistemicState.ascendsAboveHypotheses : EpistemicState → Bool
  | .eikasia => false
  | .pistis  => false
  | .dianoia => false
  | .noesis  => true

/-- Machine-checked contrast between mathematics (`dianoia`) and dialectic (`noesis`) (510c–511d). -/
theorem math_vs_dialectic_contrast :
    EpistemicState.dianoia.usesVisibleDiagrams = true ∧
    EpistemicState.dianoia.ascendsAboveHypotheses = false ∧
    EpistemicState.noesis.usesVisibleDiagrams = false ∧
    EpistemicState.noesis.ascendsAboveHypotheses = true ∧
    StrictlyClearer .dianoia .noesis := by
  exact ⟨rfl, rfl, rfl, rfl,
         Nat.succ_lt_succ (Nat.succ_lt_succ (Nat.zero_lt_succ 0))⟩

structure DialecticAscentBase (Principle : Type) where
  /-- `Grounds p q`: `p` is a higher principle grounding/justifying `q` (511b). -/
  Grounds : Principle → Principle → Prop
  /-- Predicate: `p` is a starting hypothesis (e.g., odd/even, geometric figures, 510c). -/
  IsHypothesis : Principle → Prop
  /-- Predicate: `p` is investigated with the aid of visible diagrams (510d–e). -/
  UsesVisibleDiagrams : Principle → Prop
  /-- [EXPLICIT 510c–e] Mathematics begins from hypotheses and relies on visible diagrams. -/
  math_starts_from_hypothesis : ∃ h, IsHypothesis h ∧ UsesVisibleDiagrams h
  /-- [EXPLICIT 511b] Dialectic treats every hypothesis as a stepping-stone, ascending
      to a principle that grounds it. -/
  dialectic_ascends_from_hypotheses : ∀ h, IsHypothesis h → ∃ p, Grounds p h

/-- An unhypothetical first principle (`anhypotheton`, 510b, 511b):
    not itself a mere hypothesis, and requiring no higher principle to ground it. -/
def IsUnhypothetical {Principle : Type}
    (B : DialecticAscentBase Principle) (a : Principle) : Prop :=
  ¬ B.IsHypothesis a ∧ ∀ q, ¬ B.Grounds q a

/-- [HIDDEN ASSUMPTION 511b–c] Termination and uniqueness of dialectical ascent:
    upward questioning from hypotheses terminates at a unique unhypothetical first
    principle (`anhypotheton`), ruling out mutual justification cycles and infinite regress. -/
def UnhypotheticalFirstPrincipleExists {Principle : Type}
    (B : DialecticAscentBase Principle) : Prop :=
  ∃ a : Principle,
    IsUnhypothetical B a ∧
    (∀ a', IsUnhypothetical B a' → a' = a)

/-- Socrates's conclusion (511b–c): WITH `UnhypotheticalFirstPrincipleExists`,
    dialectic reaches a unique unhypothetical first principle needing no further grounding. -/
theorem dialectic_reaches_anhypotheton_with_bridge
    {Principle : Type} (B : DialecticAscentBase Principle)
    (hAnhyp : UnhypotheticalFirstPrincipleExists B) :
    ∃ a : Principle,
      ¬ B.IsHypothesis a ∧
      (∀ q, ¬ B.Grounds q a) ∧
      (∀ a', IsUnhypothetical B a' → a' = a) := by
  obtain ⟨a, hUnhyp, hUniq⟩ := hAnhyp
  exact ⟨a, hUnhyp.1, hUnhyp.2, hUniq⟩

/-- Concrete 2-principle finite counter-model (coherentist mutual grounding):
    `hypB` grounds `hypA` and `hypA` grounds `hypB`. Both explicit premises hold, yet no
    unhypothetical first principle exists. -/
inductive TwoHypotheses where
  | hypA
  | hypB
  deriving DecidableEq

def coherentistCycleModel : DialecticAscentBase TwoHypotheses where
  Grounds p q := p ≠ q
  IsHypothesis _ := True
  UsesVisibleDiagrams _ := True
  math_starts_from_hypothesis := ⟨.hypA, trivial, trivial⟩
  dialectic_ascends_from_hypotheses h _ := by
    cases h
    · refine ⟨.hypB, ?_⟩
      intro hEq
      cases hEq
    · refine ⟨.hypA, ?_⟩
      intro hEq
      cases hEq

/-- Machine-checked finite refutation: without `UnhypotheticalFirstPrincipleExists`,
    no unhypothetical first principle need exist. -/
theorem divided_line_finite_countermodel :
    ¬ ∃ a : TwoHypotheses, IsUnhypothetical coherentistCycleModel a := by
  intro h
  obtain ⟨a, hUnhyp⟩ := h
  exact hUnhyp.1 trivial

/-- Corollary: `UnhypotheticalFirstPrincipleExists` is strictly independent of `DialecticAscentBase`. -/
theorem unhypothetical_first_principle_not_derivable :
    ¬ UnhypotheticalFirstPrincipleExists coherentistCycleModel := by
  intro hAnhyp
  obtain ⟨a, hUnhyp, _⟩ := hAnhyp
  exact hUnhyp.1 trivial

/-- Acyclic infinite-regress counter-model (Agrippa's regress horn):
    each principle `n` is grounded by `n + 1`, so ascent is strictly acyclic yet never
    terminates at an unhypothetical first principle. -/
def infiniteRegressModel : DialecticAscentBase Nat where
  Grounds p q := p = q + 1
  IsHypothesis _ := True
  UsesVisibleDiagrams _ := True
  math_starts_from_hypothesis := ⟨0, trivial, trivial⟩
  dialectic_ascends_from_hypotheses h _ := ⟨h + 1, rfl⟩

theorem infinite_regress_no_anhypotheton :
    ¬ UnhypotheticalFirstPrincipleExists infiniteRegressModel := by
  intro hAnhyp
  obtain ⟨a, hUnhyp, _⟩ := hAnhyp
  exact hUnhyp.2 (a + 1) rfl

end Stage3

end Politeia.Book06.SunAndDividedLine
