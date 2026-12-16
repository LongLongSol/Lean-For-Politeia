/-
  Politeia — Book VII (521c–535a): Summoners, Mathematics & Dialectic
  ============================================================================
  1. Divergent sensory appearances prompt a question about large and small
     (523a–525a). Relative comparisons can prompt inquiry without positing Forms.
  2. The five mathematical studies leave hypotheses in place. Dialectic
     examines them and ascends to the first principle (531c–534e).
-/

namespace Politeia.Book07.CurriculumAndDialectic

/-!
================================================================================
STAGE 1: The Summoners of Thought (523a–525a)
================================================================================
-/

section Stage1

inductive InquiryTopic where
  | fingerhood
  | size

structure SummonersPremises (Finger : Type) where
  /-- The first finger appears larger in comparison with the second. -/
  AppearsLargerThan : Finger → Finger → Prop
  /-- For size, the awakened question is what large and small themselves are. -/
  PromptsInquiry : Finger → InquiryTopic → Prop
  /-- The Forms of large and small exist independently of the comparisons. -/
  IndependentSizeForms : Prop
  middleFinger : Finger
  smallerFinger : Finger
  largerFinger : Finger
  /-- [EXPLICIT 523e–524a] The same finger looks large beside a smaller one. -/
  middle_appears_large : AppearsLargerThan middleFinger smallerFinger
  /-- [EXPLICIT 523e–524a] It also looks small beside a larger one. -/
  middle_appears_small : AppearsLargerThan largerFinger middleFinger
  /-- [EXPLICIT 524b–d] Opposed appearances of size summon thought to inquire. -/
  mixed_size_prompts_inquiry : ∀ finger smaller larger,
    AppearsLargerThan finger smaller → AppearsLargerThan larger finger →
      PromptsInquiry finger .size
  /-- [EXPLICIT 523c–d] Simply recognizing something as a finger provokes no such inquiry. -/
  mere_fingerhood_does_not_prompt : ∀ finger, ¬ PromptsInquiry finger .fingerhood

theorem middle_finger_summons_intellect
    {Finger : Type} (B : SummonersPremises Finger) :
    B.PromptsInquiry B.middleFinger .size ∧ ¬ B.PromptsInquiry B.middleFinger .fingerhood :=
  ⟨B.mixed_size_prompts_inquiry B.middleFinger B.smallerFinger B.largerFinger
      B.middle_appears_large B.middle_appears_small,
    B.mere_fingerhood_does_not_prompt B.middleFinger⟩

/-- [HIDDEN ASSUMPTION 524b–d] The inquiry awakened by opposed appearances
    requires Forms of large and small with existence independent of comparison. -/
def SensoryContradictionLeadsToForms {Finger : Type} (B : SummonersPremises Finger) : Prop :=
  ∀ finger smaller larger,
    B.AppearsLargerThan finger smaller → B.AppearsLargerThan larger finger →
      B.PromptsInquiry finger .size → B.IndependentSizeForms

theorem independent_size_forms_with_bridge
    {Finger : Type} (B : SummonersPremises Finger)
    (hForms : SensoryContradictionLeadsToForms B) :
    B.IndependentSizeForms :=
  hForms B.middleFinger B.smallerFinger B.largerFinger
    B.middle_appears_large B.middle_appears_small (middle_finger_summons_intellect B).1

inductive SampleFinger where
  | short
  | middle
  | long

def fingerLength : SampleFinger → Nat
  | .short => 1
  | .middle => 2
  | .long => 3

/-- Comparison to two different fingers gives opposite appearances. Inquiry
    tracks this pattern of binary relations. -/
def relationalSizeModel : SummonersPremises SampleFinger where
  AppearsLargerThan finger reference := fingerLength reference < fingerLength finger
  PromptsInquiry finger topic :=
    match topic with
    | .fingerhood => False
    | .size => ∃ smaller larger : SampleFinger,
        fingerLength smaller < fingerLength finger ∧ fingerLength finger < fingerLength larger
  IndependentSizeForms := False
  middleFinger := .middle
  smallerFinger := .short
  largerFinger := .long
  middle_appears_large := by decide
  middle_appears_small := by decide
  mixed_size_prompts_inquiry _ smaller larger hLarge hSmall := ⟨smaller, larger, hLarge, hSmall⟩
  mere_fingerhood_does_not_prompt _ h := h

theorem relational_size_countermodel :
    relationalSizeModel.PromptsInquiry .middle .size ∧
    ¬ relationalSizeModel.PromptsInquiry .middle .fingerhood ∧
    ¬ relationalSizeModel.IndependentSizeForms ∧
    ¬ SensoryContradictionLeadsToForms relationalSizeModel := by
  obtain ⟨hInquiry, hFingerhood⟩ := middle_finger_summons_intellect relationalSizeModel
  have hNoForms : ¬ relationalSizeModel.IndependentSizeForms := fun h => h
  exact ⟨hInquiry, hFingerhood, hNoForms,
    fun hBridge => hNoForms (independent_size_forms_with_bridge relationalSizeModel hBridge)⟩

end Stage1

/-!
================================================================================
STAGE 2: The Five Mathematical Studies and Dialectic (521c–535a)
================================================================================
-/

section Stage2

/-- [EXPLICIT 522c–531c] The five mathematical studies preparing for dialectic. -/
inductive MathematicalArt where
  | arithmetic
  | planeGeometry
  | solidGeometry
  | astronomy
  | harmonics

inductive InquiryMethod where
  | mathematics (art : MathematicalArt)
  | dialectic

structure CurriculumPremises where
  TreatsHypothesesAsUnquestioned : InquiryMethod → Prop
  ReachesFirstPrinciple : InquiryMethod → Prop
  AccountsForEssence : InquiryMethod → Prop
  HasStrictKnowledge : InquiryMethod → Prop
  /-- [EXPLICIT 533b–c] The mathematical arts leave their starting hypotheses standing. -/
  mathematics_leaves_hypotheses : ∀ art, TreatsHypothesesAsUnquestioned (.mathematics art)
  /-- [EXPLICIT 533c–d] Dialectic lifts the hypotheses and ascends to the first principle. -/
  dialectic_lifts_hypotheses : ¬ TreatsHypothesesAsUnquestioned .dialectic
  /-- [EXPLICIT 533c–d] Dialectic reaches the first principle. -/
  dialectic_reaches_first_principle : ReachesFirstPrinciple .dialectic
  /-- [EXPLICIT 533b–534b] Dialectic at its goal gives an account of what a thing is. -/
  dialectic_accounts_from_first_principle :
    ReachesFirstPrinciple .dialectic → AccountsForEssence .dialectic
  /-- [EXPLICIT 533d–534b] Successful dialectical understanding counts as knowledge. -/
  dialectical_account_is_knowledge : AccountsForEssence .dialectic → HasStrictKnowledge .dialectic

/-- [HIDDEN ASSUMPTION 533c–d] Strict knowledge requires an ultimate foundation
    whose authority rests on no unquestioned hypothesis. -/
def TrueKnowledgeRequiresUnassumedFoundation (B : CurriculumPremises) : Prop :=
  ∀ method, B.HasStrictKnowledge method →
    B.ReachesFirstPrinciple method ∧ ¬ B.TreatsHypothesesAsUnquestioned method

theorem dialectic_gives_an_account_from_first_principle (B : CurriculumPremises) :
    B.ReachesFirstPrinciple .dialectic ∧ B.AccountsForEssence .dialectic :=
  ⟨B.dialectic_reaches_first_principle,
    B.dialectic_accounts_from_first_principle B.dialectic_reaches_first_principle⟩

theorem strict_knowledge_only_with_dialectic
    (B : CurriculumPremises) (hFoundation : TrueKnowledgeRequiresUnassumedFoundation B) :
    ∀ method, B.HasStrictKnowledge method ↔ method = .dialectic := by
  intro method
  constructor
  · intro hKnowledge
    cases method with
    | mathematics art =>
      exact ((hFoundation (.mathematics art) hKnowledge).2 (B.mathematics_leaves_hypotheses art)).elim
    | dialectic => rfl
  · intro hDialectic
    subst method
    exact B.dialectical_account_is_knowledge (dialectic_gives_an_account_from_first_principle B).2

/-- Six methods. The model recognizes a result proved by arithmetic within
    its fixed starting rules as knowledge. -/
def axiomaticMathematicsModel : CurriculumPremises where
  TreatsHypothesesAsUnquestioned method :=
    match method with
    | .mathematics _ => True
    | .dialectic => False
  ReachesFirstPrinciple method := method = .dialectic
  AccountsForEssence method := method = .dialectic
  HasStrictKnowledge method :=
    match method with
    | .mathematics .arithmetic => (1 : Nat) + 1 = 2
    | .mathematics _ => False
    | .dialectic => True
  mathematics_leaves_hypotheses _ := trivial
  dialectic_lifts_hypotheses h := h
  dialectic_reaches_first_principle := rfl
  dialectic_accounts_from_first_principle h := h
  dialectical_account_is_knowledge _ := trivial

theorem axiomatic_mathematics_countermodel :
    ¬ (∀ method, axiomaticMathematicsModel.HasStrictKnowledge method ↔ method = .dialectic) ∧
    ¬ TrueKnowledgeRequiresUnassumedFoundation axiomaticMathematicsModel := by
  have hArithmetic : axiomaticMathematicsModel.HasStrictKnowledge (.mathematics .arithmetic) := rfl
  constructor
  · intro hOnly
    have h := (hOnly (.mathematics .arithmetic)).mp hArithmetic
    cases h
  · intro hFoundation
    exact (hFoundation (.mathematics .arithmetic) hArithmetic).2
      (axiomaticMathematicsModel.mathematics_leaves_hypotheses .arithmetic)

end Stage2

end Politeia.Book07.CurriculumAndDialectic
