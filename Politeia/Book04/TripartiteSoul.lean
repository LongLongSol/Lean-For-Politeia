/-
  Politeia — Book IV (435a–445e): Principle of Opposites, Tripartite Soul & Psychic Justice
  =========================================================================================
  Distilling the second half of Book IV in Lean 4 (zero Mathlib, zero `sorry`).

  1. The Principle of Opposites & Bipartition of the Soul (436b–437a, 439a–d):
     Nothing can simultaneously do or undergo opposites in the same respect toward the same
     object. Valid deduction: a thirsty soul that simultaneously desires to drink and refrains
     from drinking must contain at least two distinct parts (reason vs. appetite).
  2. Independence of Spirit (Thumos) & Tripartition of the Soul (439e–441c):
     Using the Leontius corpse example (spirit opposes appetite) and the Odysseus example
     (reason opposes spirit), Lean machine-checks the pairwise distinctness of all three
     parts (reason, spirit, appetite) and verifies consistency via a 3-part finite model.
  3. Psychic Harmony, "Justice Is Beneficial", and the Sachs Fallacy (441d–445e):
     - Valid deduction (444d–445b): Psychic harmony (Platonic internal justice) is psychic
       health, and psychic health is intrinsically beneficial.
     - The Sachs Fallacy (442e–443b): Bridging Platonic psychic harmony (`HasPsychicHarmony`)
       to conventional moral behavior (`HasVulgarJustice`: not stealing, not betraying trusts)
       requires an unproven bridge (`PsychicHarmonyImpliesVulgarJustice`), and answering
       Glaucon's Book II challenge for vulgar justice requires the converse bridge
       (`VulgarJusticeImpliesPsychicHarmony`).
     - A 2-agent finite counter-model (`sachsIndependenceModel`: a `coldRationalThief` and a
       `conflictedLawAbider`) proves full logical independence between internal psychic harmony
       and conventional moral justice!
-/

namespace Politeia.Book04.TripartiteSoul

/-!
================================================================================
STAGE 1: Principle of Opposites & Bipartition of the Soul (436b–437a, 439a–d)
================================================================================
-/

section Stage1

/-- Axiomatic core of Plato's Principle of Opposites (436b). -/
structure SoulConflictBase (Part Object Action : Type) where
  /-- Predicate: part `p` performs action `a` toward object `o` (at the same time, in the same respect). -/
  ActsToward : Part → Action → Object → Prop
  /-- Predicate: actions `a₁` and `a₂` are opposites (e.g., pulling toward vs. pushing away). -/
  AreOpposites : Action → Action → Prop
  /-- [EXPLICIT 436b] Principle of Opposites: no single part simultaneously performs opposite
      actions in the same respect toward the same object. -/
  principle_of_opposites :
    ∀ p a₁ a₂ o, AreOpposites a₁ a₂ → ActsToward p a₁ o → ¬ ActsToward p a₂ o

/-- Machine-checked valid deduction (436b–437a): whenever two opposite actions occur
    simultaneously toward the same object, they must belong to distinct parts of the soul. -/
theorem opposites_require_distinct_parts
    {Part Object Action : Type} (B : SoulConflictBase Part Object Action)
    {p₁ p₂ : Part} {a₁ a₂ : Action} {o : Object}
    (hOpp : B.AreOpposites a₁ a₂)
    (hAct1 : B.ActsToward p₁ a₁ o)
    (hAct2 : B.ActsToward p₂ a₂ o) :
    p₁ ≠ p₂ := by
  intro hEq
  rw [hEq] at hAct1
  exact B.principle_of_opposites p₂ a₁ a₂ o hOpp hAct1 hAct2

/-- The thirsty person who refrains from drinking (439a–d). -/
structure ThirstConflictPremises (Part Object Action : Type) where
  base : SoulConflictBase Part Object Action
  reason : Part
  appetite : Part
  drink : Object
  restrainFromDrink : Action
  pullToDrink : Action
  /-- [EXPLICIT 437b–c] Restraining from drink and pulling toward drink are opposite actions. -/
  restrain_pull_opposite : base.AreOpposites restrainFromDrink pullToDrink
  /-- [EXPLICIT 439c–d] Reason restrains the thirsty soul from drinking. -/
  reason_restrains : base.ActsToward reason restrainFromDrink drink
  /-- [EXPLICIT 439a–b] Appetite pulls the thirsty soul toward drink. -/
  appetite_pulls : base.ActsToward appetite pullToDrink drink

/-- Machine-checked valid deduction (439d): the thirsty soul that refrains from drinking
    must contain at least two distinct parts (`reason ≠ appetite`). -/
theorem thirsty_soul_has_distinct_reason_and_appetite
    {Part Object Action : Type} (P : ThirstConflictPremises Part Object Action) :
    P.reason ≠ P.appetite :=
  opposites_require_distinct_parts
    P.base P.restrain_pull_opposite P.reason_restrains P.appetite_pulls

end Stage1

/-!
================================================================================
STAGE 2: Independence of Spirit (Thumos) & Tripartition (439e–441c)
================================================================================
-/

section Stage2

/-- Premises for the full tripartition of the soul (439a–441c):
    1. Thirst conflict (439a–d): reason opposes appetite.
    2. Leontius corpse example (439e–440a): spirit (thumos) opposes appetite.
    3. Odysseus anger example (441b–c): reason opposes spirit. -/
structure TripartiteSoulPremises (Part Object Action : Type) where
  base : SoulConflictBase Part Object Action
  reason : Part
  spirit : Part
  appetite : Part
  -- Conflict 1: Thirst (439a–d)
  drink : Object
  restrainFromDrink : Action
  pullToDrink : Action
  /-- [EXPLICIT 437b–c] Restraining from drink and pulling toward drink are opposites. -/
  thirst_opposite : base.AreOpposites restrainFromDrink pullToDrink
  /-- [EXPLICIT 439c–d] Reason restrains from drinking. -/
  reason_restrains_drink : base.ActsToward reason restrainFromDrink drink
  /-- [EXPLICIT 439a–b] Appetite pulls toward drinking. -/
  appetite_pulls_drink : base.ActsToward appetite pullToDrink drink
  -- Conflict 2: Leontius looking at corpses (439e–440a)
  corpses : Object
  recoilInAnger : Action
  gazeAtCorpses : Action
  /-- [EXPLICIT 439e–440a] Recoiling in anger and desiring to gaze at corpses are opposites. -/
  leontius_opposite : base.AreOpposites recoilInAnger gazeAtCorpses
  /-- [EXPLICIT 439e–440a] Leontius's spirit recoils in disgust and anger at his desire. -/
  spirit_recoils : base.ActsToward spirit recoilInAnger corpses
  /-- [EXPLICIT 439e–440a] Leontius's appetite desires to gaze at the corpses. -/
  appetite_gazes : base.ActsToward appetite gazeAtCorpses corpses
  -- Conflict 3: Odysseus rebuking his angry heart (441b–c)
  suitors : Object
  endureWithReason : Action
  strikeInAnger : Action
  /-- [EXPLICIT 441b–c] Enduring with reason and striking immediately in anger are opposites. -/
  odysseus_opposite : base.AreOpposites endureWithReason strikeInAnger
  /-- [EXPLICIT 441b–c] Odysseus's reason commands endurance. -/
  reason_endures : base.ActsToward reason endureWithReason suitors
  /-- [EXPLICIT 441b–c] Odysseus's spirit urges immediate angry retaliation. -/
  spirit_strikes : base.ActsToward spirit strikeInAnger suitors

/-- Machine-checked valid deduction (439e–440a): Leontius's conflict proves spirit is
    distinct from appetite (`spirit ≠ appetite`). -/
theorem leontius_spirit_distinct_from_appetite
    {Part Object Action : Type} (P : TripartiteSoulPremises Part Object Action) :
    P.spirit ≠ P.appetite :=
  opposites_require_distinct_parts
    P.base P.leontius_opposite P.spirit_recoils P.appetite_gazes

/-- Machine-checked valid deduction (441b–c): Odysseus's conflict proves reason is
    distinct from spirit (`reason ≠ spirit`). -/
theorem odysseus_reason_distinct_from_spirit
    {Part Object Action : Type} (P : TripartiteSoulPremises Part Object Action) :
    P.reason ≠ P.spirit :=
  opposites_require_distinct_parts
    P.base P.odysseus_opposite P.reason_endures P.spirit_strikes

/-- Machine-checked valid deduction (439a–441c): the three parts of the soul
    (reason, spirit, appetite) are pairwise distinct. -/
theorem soul_has_three_distinct_parts
    {Part Object Action : Type} (P : TripartiteSoulPremises Part Object Action) :
    P.reason ≠ P.appetite ∧ P.spirit ≠ P.appetite ∧ P.reason ≠ P.spirit :=
  ⟨opposites_require_distinct_parts P.base P.thirst_opposite P.reason_restrains_drink P.appetite_pulls_drink,
   leontius_spirit_distinct_from_appetite P,
   odysseus_reason_distinct_from_spirit P⟩

/-- Concrete 3-part finite model witnessing consistency of `TripartiteSoulPremises`. -/
inductive SoulPart where
  | reason
  | spirit
  | appetite
  deriving DecidableEq

inductive SoulObject where
  | drink
  | corpses
  | suitors
  deriving DecidableEq

inductive SoulAction where
  | restrainFromDrink
  | pullToDrink
  | recoilInAnger
  | gazeAtCorpses
  | endureWithReason
  | strikeInAnger
  deriving DecidableEq

def tripartiteSoulBase : SoulConflictBase SoulPart SoulObject SoulAction where
  ActsToward p a o :=
    match a with
    | .restrainFromDrink => p = .reason ∧ o = .drink
    | .pullToDrink => p = .appetite ∧ o = .drink
    | .recoilInAnger => p = .spirit ∧ o = .corpses
    | .gazeAtCorpses => p = .appetite ∧ o = .corpses
    | .endureWithReason => p = .reason ∧ o = .suitors
    | .strikeInAnger => p = .spirit ∧ o = .suitors
  AreOpposites a₁ a₂ :=
    (a₁ = .restrainFromDrink ∧ a₂ = .pullToDrink) ∨
    (a₁ = .recoilInAnger ∧ a₂ = .gazeAtCorpses) ∨
    (a₁ = .endureWithReason ∧ a₂ = .strikeInAnger)
  principle_of_opposites p a₁ a₂ o hOpp h1 h2 := by
    cases hOpp with
    | inl h =>
      cases h with
      | intro hA1 hA2 =>
        subst hA1
        subst hA2
        have hEq : SoulPart.reason = SoulPart.appetite := h1.1.symm.trans h2.1
        cases hEq
    | inr h =>
      cases h with
      | inl h =>
        cases h with
        | intro hA1 hA2 =>
          subst hA1
          subst hA2
          have hEq : SoulPart.spirit = SoulPart.appetite := h1.1.symm.trans h2.1
          cases hEq
      | inr h =>
        cases h with
        | intro hA1 hA2 =>
          subst hA1
          subst hA2
          have hEq : SoulPart.reason = SoulPart.spirit := h1.1.symm.trans h2.1
          cases hEq

def tripartiteSoulModel : TripartiteSoulPremises SoulPart SoulObject SoulAction where
  base := tripartiteSoulBase
  reason := .reason
  spirit := .spirit
  appetite := .appetite
  drink := .drink
  restrainFromDrink := .restrainFromDrink
  pullToDrink := .pullToDrink
  thirst_opposite := Or.inl ⟨rfl, rfl⟩
  reason_restrains_drink := ⟨rfl, rfl⟩
  appetite_pulls_drink := ⟨rfl, rfl⟩
  corpses := .corpses
  recoilInAnger := .recoilInAnger
  gazeAtCorpses := .gazeAtCorpses
  leontius_opposite := Or.inr (Or.inl ⟨rfl, rfl⟩)
  spirit_recoils := ⟨rfl, rfl⟩
  appetite_gazes := ⟨rfl, rfl⟩
  suitors := .suitors
  endureWithReason := .endureWithReason
  strikeInAnger := .strikeInAnger
  odysseus_opposite := Or.inr (Or.inr ⟨rfl, rfl⟩)
  reason_endures := ⟨rfl, rfl⟩
  spirit_strikes := ⟨rfl, rfl⟩

/-- Consistency witness: `tripartiteSoulModel` satisfies all tripartition premises
    with three pairwise distinct parts. -/
theorem tripartite_soul_consistent :
    tripartiteSoulModel.reason ≠ tripartiteSoulModel.appetite ∧
    tripartiteSoulModel.spirit ≠ tripartiteSoulModel.appetite ∧
    tripartiteSoulModel.reason ≠ tripartiteSoulModel.spirit :=
  soul_has_three_distinct_parts tripartiteSoulModel

end Stage2

/-!
================================================================================
STAGE 3: Psychic Harmony, "Justice Is Beneficial" & The Sachs Fallacy (441d–445e)
================================================================================
Explicit premises:
  - Psychic harmony (each part of the soul doing its own work: reason ruling, spirit
    supporting reason, appetite obeying) is the health of the soul (444d).
  - Psychic health is intrinsically beneficial (life with a ruined soul is not worth
    living, 445a–b).
Valid deduction:
  - Psychic harmony is intrinsically beneficial (`psychic_harmony_is_beneficial`).

Hidden assumptions exposed by Lean (David Sachs 1963, "A Fallacy in Plato's Republic"):
  1. `PsychicHarmonyImpliesVulgarJustice` (442e–443b): Plato asserts without proof that a
     psychically harmonious person will never steal, embezzle, betray trusts, or commit
     sacrilege.
  2. `VulgarJusticeImpliesPsychicHarmony` (needed to answer Glaucon's Book II challenge):
     showing that conventional moral justice makes one happy requires that vulgar justice
     entails psychic harmony.
  - A 2-agent finite counter-model (`sachsIndependenceModel`) with a `coldRationalThief`
    and a `conflictedLawAbider` proves both bridges are underivable — establishing full
    logical independence between internal psychic harmony and vulgar moral justice!
-/

section Stage3

structure PsychicJusticeBase (Agent : Type) where
  /-- [443c–e] Platonic internal justice: psychic harmony of reason, spirit, and appetite. -/
  HasPsychicHarmony : Agent → Prop
  /-- [444d–e] Health of the soul (analogue of bodily health). -/
  HasPsychicHealth : Agent → Prop
  /-- [445a–b] Intrinsic benefit / flourishing (eudaimonia). -/
  IsIntrinsicallyBeneficial : Agent → Prop
  /-- [442e–443b] Vulgar / conventional moral justice (not stealing, betraying, or committing sacrilege). -/
  HasVulgarJustice : Agent → Prop
  /-- [EXPLICIT 444d] Psychic harmony constitutes the health of the soul. -/
  harmony_is_health : ∀ a, HasPsychicHarmony a → HasPsychicHealth a
  /-- [EXPLICIT 445a–b] Psychic health is intrinsically beneficial to its possessor. -/
  health_is_beneficial : ∀ a, HasPsychicHealth a → IsIntrinsicallyBeneficial a

/-- Machine-checked valid deduction (444d–445b): psychic harmony is intrinsically beneficial. -/
theorem psychic_harmony_is_beneficial
    {Agent : Type} (B : PsychicJusticeBase Agent)
    (a : Agent) (hHarm : B.HasPsychicHarmony a) :
    B.IsIntrinsicallyBeneficial a :=
  B.health_is_beneficial a (B.harmony_is_health a hHarm)

/-- [HIDDEN ASSUMPTION 442e–443b] Forward Sachs bridge:
    internal psychic harmony guarantees abstaining from vulgar injustice (theft, betrayal, etc.). -/
def PsychicHarmonyImpliesVulgarJustice {Agent : Type} (B : PsychicJusticeBase Agent) : Prop :=
  ∀ a, B.HasPsychicHarmony a → B.HasVulgarJustice a

/-- [HIDDEN ASSUMPTION 442e–445b] Converse Sachs bridge (required for Glaucon's Book II challenge):
    conventional moral justice entails internal psychic harmony. -/
def VulgarJusticeImpliesPsychicHarmony {Agent : Type} (B : PsychicJusticeBase Agent) : Prop :=
  ∀ a, B.HasVulgarJustice a → B.HasPsychicHarmony a

/-- Plato's claim (442e–443b): WITH `PsychicHarmonyImpliesVulgarJustice`, every psychically
    harmonious agent exhibits conventional moral justice. -/
theorem psychic_to_vulgar_with_bridge
    {Agent : Type} (B : PsychicJusticeBase Agent)
    (hBridge : PsychicHarmonyImpliesVulgarJustice B)
    (a : Agent) (hHarm : B.HasPsychicHarmony a) :
    B.HasVulgarJustice a :=
  hBridge a hHarm

/-- Answering Glaucon's challenge: WITH `VulgarJusticeImpliesPsychicHarmony`, conventional
    moral justice is intrinsically beneficial. -/
theorem vulgar_justice_beneficial_with_bridge
    {Agent : Type} (B : PsychicJusticeBase Agent)
    (hConv : VulgarJusticeImpliesPsychicHarmony B)
    (a : Agent) (hVulg : B.HasVulgarJustice a) :
    B.IsIntrinsicallyBeneficial a :=
  psychic_harmony_is_beneficial B a (hConv a hVulg)

/-- Concrete 2-agent finite counter-model proving full logical independence between
    Platonic psychic harmony and vulgar moral justice (Sachs Fallacy):
    - `coldRationalThief`: internally harmonious and healthy, yet steals/betrays when useful.
    - `conflictedLawAbider`: obeys conventional moral rules out of fear, yet lacks psychic harmony. -/
inductive TwoAgents where
  | coldRationalThief
  | conflictedLawAbider
  deriving DecidableEq

def sachsIndependenceModel : PsychicJusticeBase TwoAgents where
  HasPsychicHarmony a :=
    match a with
    | .coldRationalThief => True
    | .conflictedLawAbider => False
  HasPsychicHealth a :=
    match a with
    | .coldRationalThief => True
    | .conflictedLawAbider => False
  IsIntrinsicallyBeneficial a :=
    match a with
    | .coldRationalThief => True
    | .conflictedLawAbider => False
  HasVulgarJustice a :=
    match a with
    | .coldRationalThief => False
    | .conflictedLawAbider => True
  harmony_is_health a :=
    match a with
    | .coldRationalThief => fun _ => trivial
    | .conflictedLawAbider => fun h => h
  health_is_beneficial a :=
    match a with
    | .coldRationalThief => fun _ => trivial
    | .conflictedLawAbider => fun h => h

/-- Machine-checked refutation (forward direction): `coldRationalThief` has psychic harmony
    and intrinsic benefit yet lacks vulgar moral justice. -/
theorem cold_thief_countermodel :
    sachsIndependenceModel.HasPsychicHarmony .coldRationalThief ∧
    sachsIndependenceModel.IsIntrinsicallyBeneficial .coldRationalThief ∧
    ¬ sachsIndependenceModel.HasVulgarJustice .coldRationalThief :=
  ⟨trivial, trivial, fun h => h⟩

/-- Corollary: `PsychicHarmonyImpliesVulgarJustice` is independent of `PsychicJusticeBase`. -/
theorem psychic_harmony_implies_vulgar_not_derivable :
    ¬ PsychicHarmonyImpliesVulgarJustice sachsIndependenceModel := by
  intro hBridge
  exact hBridge .coldRationalThief trivial

/-- Machine-checked refutation (converse direction): `conflictedLawAbider` has vulgar
    moral justice yet lacks psychic harmony and intrinsic benefit. -/
theorem conflicted_law_abider_countermodel :
    sachsIndependenceModel.HasVulgarJustice .conflictedLawAbider ∧
    ¬ sachsIndependenceModel.HasPsychicHarmony .conflictedLawAbider ∧
    ¬ sachsIndependenceModel.IsIntrinsicallyBeneficial .conflictedLawAbider :=
  ⟨trivial, fun h => h, fun h => h⟩

/-- Corollary: `VulgarJusticeImpliesPsychicHarmony` is independent of `PsychicJusticeBase`. -/
theorem vulgar_justice_implies_psychic_not_derivable :
    ¬ VulgarJusticeImpliesPsychicHarmony sachsIndependenceModel := by
  intro hConv
  exact hConv .conflictedLawAbider trivial

end Stage3

end Politeia.Book04.TripartiteSoul
