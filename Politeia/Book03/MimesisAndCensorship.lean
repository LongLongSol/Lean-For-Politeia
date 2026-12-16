/-
  Politeia — Book III (386a–395d): Censorship of Myths & The Ban on Mimesis
  =========================================================================
  Distilling Plato's poetic censorship and imitation (μίμησις) arguments in Lean 4
  (zero Mathlib, zero `sorry`).

  1. Censorship of Hades Myths (386a–387c):
     Valid conditional deduction that terrifying Hades tales must be banned IF poetry
     automatically induces literal fear of death. Lean exposes the hidden psychological
     premise (`PoetryInducesLiteralFear`) and refutes necessity via a fictional-distancing
     counter-model.
  2. The Mimesis-Habit Argument (394e–395d):
     Socrates argues that imitating shameful characters settles into habits and character
     (ἔθος καὶ φύσις), so guardians must never imitate base roles.
     Lean exposes `MimesisInevitablyCorrupts` and constructs a critical-actor counter-model
     showing that dramatic depiction does not logically entail internalizing the vice.
-/

namespace Politeia.Book03.MimesisAndCensorship

/-!
================================================================================
STAGE 1: Censorship of Terrifying Hades Myths (386a–387c)
================================================================================
Explicit premises:
  - Guardians must be courageous (386a).
  - Anyone who fears death is NOT courageous (386a).
  - Any educational practice that destroys guardians' courage must be banned (386b–c).

Hidden assumption exposed by Lean:
  - `PoetryInducesLiteralFear` (386b–c): hearing poetic depictions of a terrifying Hades
    necessarily makes a guardian fear death (no aesthetic/fictional distancing).
-/

section Stage1

structure HadesCensorshipBase (Tale Guardian : Type) where
  /-- Predicate: `t` depicts Hades as terrifying. -/
  DepictsTerrifyingHades : Tale → Prop
  /-- Predicate: `g` hears tale `t` in education. -/
  HearsTale : Guardian → Tale → Prop
  /-- Predicate: `g` fears death. -/
  FearsDeath : Guardian → Prop
  /-- Predicate: `g` is courageous. -/
  IsCourageous : Guardian → Prop
  /-- Predicate: tale `t` must be censored from guardian education. -/
  MustBeCensored : Tale → Prop
  /-- [EXPLICIT 386a] Fear of death is incompatible with courage. -/
  fear_destroys_courage : ∀ g, FearsDeath g → ¬ IsCourageous g
  /-- [EXPLICIT 386b–c] Any tale that renders an exposed guardian non-courageous must be censored. -/
  censor_if_destroys_courage : ∀ t, (∃ g, HearsTale g t ∧ ¬ IsCourageous g) → MustBeCensored t

/-- [HIDDEN ASSUMPTION 386b–c] Unmediated poetic absorption: hearing a terrifying Hades tale
    automatically causes the listener to fear death. -/
def PoetryInducesLiteralFear {Tale Guardian : Type} (B : HadesCensorshipBase Tale Guardian) : Prop :=
  ∀ t g, B.DepictsTerrifyingHades t → B.HearsTale g t → B.FearsDeath g

/-- Socrates's conclusion (386c): WITH `PoetryInducesLiteralFear`, any terrifying Hades tale
    heard by a guardian must be censored. -/
theorem censor_hades_with_bridge
    {Tale Guardian : Type} (B : HadesCensorshipBase Tale Guardian)
    (hBridge : PoetryInducesLiteralFear B)
    (t : Tale) (hHades : B.DepictsTerrifyingHades t)
    (hExposed : ∃ g, B.HearsTale g t) :
    B.MustBeCensored t := by
  obtain ⟨g, hHears⟩ := hExposed
  have hFear : B.FearsDeath g := hBridge t g hHades hHears
  have hNotCour : ¬ B.IsCourageous g := B.fear_destroys_courage g hFear
  exact B.censor_if_destroys_courage t ⟨g, hHears, hNotCour⟩

/-- Concrete 1-element counter-model (fictional distancing): a guardian hears Homer's Hades tale,
    recognizes it as poetic fiction without fearing death, remains courageous, and no ban is forced. -/
def fictionalDistancingModel : HadesCensorshipBase Unit Unit where
  DepictsTerrifyingHades _ := True
  HearsTale _ _ := True
  FearsDeath _ := False
  IsCourageous _ := True
  MustBeCensored _ := False
  fear_destroys_courage _ hFear _ := hFear
  censor_if_destroys_courage _ h := by
    obtain ⟨_, _, hNotCour⟩ := h
    exact hNotCour trivial

theorem hades_censorship_countermodel :
    fictionalDistancingModel.DepictsTerrifyingHades () ∧
    fictionalDistancingModel.HearsTale () () ∧
    fictionalDistancingModel.IsCourageous () ∧
    ¬ fictionalDistancingModel.MustBeCensored () := by
  exact ⟨trivial, trivial, trivial, fun h => h⟩

theorem poetry_fear_bridge_not_derivable : ¬ PoetryInducesLiteralFear fictionalDistancingModel := by
  intro hBridge
  exact hBridge () () trivial trivial

end Stage1

/-!
================================================================================
STAGE 2: The Mimesis-Habit Argument (394e–395d)
================================================================================
Socrates argues:
  - Guardians must not become cowardly or shameful in character (395c).
  - Imitations (μιμήσεις), if continued from youth, settle into habits and nature
    (ἔθος καὶ φύσις), corrupting character (395d).
  - Therefore, guardians must be forbidden from imitating shameful roles (395c–d).

Hidden assumption exposed by Lean:
  - `MimesisInevitablyCorrupts` (395d): every act of dramatically imitating a base role
    necessarily causes the imitator to internalize that vice.
  - Without it, `criticalActorModel` shows a guardian who depicts a base role strictly
    for critical understanding / recognition (which Socrates himself admits guardians need
    for knowledge of badness at 396a!) without becoming corrupt.
-/

section Stage2

structure MimesisBase (Guardian Role : Type) where
  /-- Predicate: `r` is a shameful / base dramatic role. -/
  IsShamefulRole : Role → Prop
  /-- Predicate: guardian `g` imitates (performs) role `r`. -/
  Imitates : Guardian → Role → Prop
  /-- Predicate: guardian `g` acquires shameful character / vice. -/
  BecomesCorrupt : Guardian → Prop
  /-- [EXPLICIT 395c] Guardians must not become corrupt. -/
  guardians_must_not_corrupt : ∀ g, ¬ BecomesCorrupt g

/-- [HIDDEN ASSUMPTION 395d] Inevitable character assimilation: imitating a shameful role
    necessarily makes the imitator corrupt. -/
def MimesisInevitablyCorrupts {Guardian Role : Type} (B : MimesisBase Guardian Role) : Prop :=
  ∀ g r, B.IsShamefulRole r → B.Imitates g r → B.BecomesCorrupt g

/-- Socrates's ban (395c–d): WITH `MimesisInevitablyCorrupts`, no guardian may imitate a shameful role. -/
theorem ban_shameful_mimesis_with_bridge
    {Guardian Role : Type} (B : MimesisBase Guardian Role)
    (hBridge : MimesisInevitablyCorrupts B)
    (g : Guardian) (r : Role) (hShame : B.IsShamefulRole r) :
    ¬ B.Imitates g r := by
  intro hImit
  exact B.guardians_must_not_corrupt g (hBridge g r hShame hImit)

/-- Concrete 1-element counter-model (detached / critical performance):
    a guardian imitates a shameful role analytically without becoming corrupt. -/
def criticalActorModel : MimesisBase Unit Unit where
  IsShamefulRole _ := True
  Imitates _ _ := True
  BecomesCorrupt _ := False
  guardians_must_not_corrupt _ h := h

theorem mimesis_countermodel :
    criticalActorModel.IsShamefulRole () ∧
    criticalActorModel.Imitates () () ∧
    ¬ criticalActorModel.BecomesCorrupt () := by
  exact ⟨trivial, trivial, fun h => h⟩

theorem mimesis_corruption_not_derivable : ¬ MimesisInevitablyCorrupts criticalActorModel := by
  intro hBridge
  exact hBridge () () trivial trivial

end Stage2

end Politeia.Book03.MimesisAndCensorship
