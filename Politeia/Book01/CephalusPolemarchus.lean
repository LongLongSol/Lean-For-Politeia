/-
  Politeia — Book I (331c–335e): Cephalus & Polemarchus
  =====================================================
  Distilling the opening two definitions of justice in Lean 4 (zero Mathlib, zero `sorry`).

  1. Cephalus (331c–d): Justice = telling the truth and returning what is owed.
     Refuted cleanly by Socrates's mad-friend weapon counter-example.
  2. Polemarchus (332a–335e): Justice = helping friends and harming enemies.
     - 2a (334c–335a): Valid reductio against "seeming friends" (human fallibility).
     - 2b (335b–e): Socrates's "a just person never harms anyone" argument, which
       relies on a hidden equivocation between material harm and moral corruption.
-/

namespace Politeia.Book01.CephalusPolemarchus

/-!
================================================================================
STAGE 1: Cephalus — Returning What Is Owed (331c–d)
================================================================================
Result: Valid refutation. A single witness (returning weapons to a mad friend)
falsifies the universal biconditional `IsJust a ↔ ReturnsDebt a`.
-/

section Stage1

structure CephalusPremises (Action : Type) where
  /-- Predicate: action `a` is just (δίκαιον). -/
  IsJust : Action → Prop
  /-- Predicate: action `a` returns what was borrowed / owed. -/
  ReturnsDebt : Action → Prop
  /-- [EXPLICIT 331c] Cephalus's proposed definition: justice is returning what is owed. -/
  cephalus_def : ∀ a, IsJust a ↔ ReturnsDebt a
  /-- [EXPLICIT 331c] Socrates's counter-example: returning weapons to a mad friend
      returns what is owed, yet is NOT just. -/
  mad_friend_weapons : ∃ a, ReturnsDebt a ∧ ¬ IsJust a

/-- Machine-checked refutation (331c–d): Cephalus's definition is inconsistent with the mad-friend case. -/
theorem cephalus_refuted {Action : Type} (P : CephalusPremises Action) : False := by
  obtain ⟨a, hDebt, hNotJust⟩ := P.mad_friend_weapons
  exact hNotJust ((P.cephalus_def a).mpr hDebt)

end Stage1

/-!
================================================================================
STAGE 2a: Polemarchus — Seeming Friends vs. Real Friends (334c–335a)
================================================================================
Polemarchus defines justice as benefiting friends and harming enemies (332d).
When "friend" is glossed as "someone who seems good", human fallibility yields
a genuine contradiction with the assumption that harming genuinely good people
is unjust. This forces Polemarchus to revise "friend" to "both seems and is good".
-/

section Stage2a

structure SeemingFriendPremises (Person : Type) where
  /-- Predicate: `p` appears good to the agent. -/
  SeemsGood : Person → Prop
  /-- Predicate: `p` is genuinely good. -/
  ActuallyGood : Person → Prop
  /-- Predicate: it is just to harm `p`. -/
  JustToHarm : Person → Prop
  /-- [EXPLICIT 334c] Polemarchus's initial rule: it is just to harm anyone who seems bad (¬ SeemsGood). -/
  harm_seeming_enemy : ∀ p, ¬ SeemsGood p → JustToHarm p
  /-- [EXPLICIT 334d] Human fallibility: some genuinely good person seems bad to us. -/
  misjudged_good_person : ∃ p, ActuallyGood p ∧ ¬ SeemsGood p
  /-- [EXPLICIT 334d] Normative boundary: it is NEVER just to harm someone who is actually good. -/
  never_harm_actually_good : ∀ p, ActuallyGood p → ¬ JustToHarm p

/-- Machine-checked reductio (334d–e): Polemarchus's unrevised "seeming friend" rule is inconsistent. -/
theorem polemarchus_seeming_refuted {Person : Type} (P : SeemingFriendPremises Person) : False := by
  obtain ⟨p, hGood, hSeemsBad⟩ := P.misjudged_good_person
  exact P.never_harm_actually_good p hGood (P.harm_seeming_enemy p hSeemsBad)

end Stage2a

/-!
================================================================================
STAGE 2b: Polemarchus — "A Just Person Never Harms Anyone" (335b–e)
================================================================================
Socrates's famous knockout against Polemarchus:
  1. Harming a horse makes it worse in equine virtue; harming a human makes them
     worse in human virtue, which is justice (335b–c).
  2. Just as heat cannot cool and dryness cannot moisten, justice cannot make
     anyone unjust (335d).
  3. Therefore, it is never the function of a just person to harm anyone (335e).

Hidden assumptions exposed by Lean:
  - Greek `βλάπτειν` (harm) slides between inflicting material/prudential loss
    (`InflictsLoss`) and degrading moral character (`DegradesJustice`).
  - `HarmDegradesJustice` (335c): assumes every act of inflicting loss on a person
    necessarily makes them morally less just.
  - Without `HarmDegradesJustice`, a concrete 1-action finite counter-model
    (`deterrentPenaltyModel`: penalizing an aggressor inflicts material loss
    without degrading their moral justice) falsifies Socrates's blanket ban.
-/

section Stage2b

structure HarmArgumentBase (Action : Type) where
  /-- Predicate: action `a` inflicts material or prudential loss on its target (βλάπτειν₁). -/
  InflictsLoss : Action → Prop
  /-- Predicate: action `a` degrades the target's moral virtue / makes them unjust (βλάπτειν₂). -/
  DegradesJustice : Action → Prop
  /-- Predicate: action `a` is permitted for / performed by a just person. -/
  JustAction : Action → Prop
  /-- [EXPLICIT 335d] Causal-likeness principle: justice cannot produce moral injustice. -/
  justice_cannot_degrade : ∀ a, JustAction a → ¬ DegradesJustice a

/-- [HIDDEN ASSUMPTION 335c] Equivocation bridge: inflicting any loss on a human
    necessarily degrades their human virtue (justice). -/
def HarmDegradesJustice {Action : Type} (B : HarmArgumentBase Action) : Prop :=
  ∀ a, B.InflictsLoss a → B.DegradesJustice a

/-- Socrates's conclusion (335e): WITH `HarmDegradesJustice`, no just action ever inflicts loss. -/
theorem polemarchus_never_harm_with_bridge
    {Action : Type} (B : HarmArgumentBase Action)
    (hBridge : HarmDegradesJustice B) :
    ∀ a, B.JustAction a → ¬ B.InflictsLoss a := by
  intro a hJust hLoss
  exact B.justice_cannot_degrade a hJust (hBridge a hLoss)

/-- Concrete finite counter-model: a just deterrent penalty inflicts material loss
    on an aggressor without making them morally less just. -/
def deterrentPenaltyModel : HarmArgumentBase Unit where
  InflictsLoss _ := True
  DegradesJustice _ := False
  JustAction _ := True
  justice_cannot_degrade _ _ hDeg := hDeg

/-- Machine-checked refutation: without `HarmDegradesJustice`, a just action CAN inflict loss. -/
theorem polemarchus_harm_countermodel :
    deterrentPenaltyModel.JustAction () ∧
    deterrentPenaltyModel.InflictsLoss () ∧
    ¬ deterrentPenaltyModel.DegradesJustice () := by
  exact ⟨trivial, trivial, fun h => h⟩

/-- Corollary: `HarmDegradesJustice` is independent of `HarmArgumentBase`. -/
theorem polemarchus_harm_bridge_not_derivable : ¬ HarmDegradesJustice deterrentPenaltyModel := by
  intro hBridge
  exact hBridge () trivial

end Stage2b

end Politeia.Book01.CephalusPolemarchus
