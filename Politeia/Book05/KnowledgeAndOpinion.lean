/-
  Politeia — Book V (476a–480a): Knowledge, Opinion, and Ignorance

  A faculty has a function and a range of objects. Distinct functions can
  distinguish faculties even when their ranges overlap.
-/

namespace Politeia.Book05.KnowledgeAndOpinion

inductive Faculty where
  | Episteme
  | Doxa
  | Agnoia

/-- The three ontological statuses used in the argument. The non-being case
    marks the limit of intentional reference in this model. -/
inductive BeingStatus where
  | fullyBeing
  | intermediate
  | fullyNonBeing

structure FacultyPremises (Object Function : Type) where
  ActsOn : Faculty → Object → Prop
  FunctionOf : Faculty → Function
  StatusOf : Object → BeingStatus
  /-- [EXPLICIT 477c–478a] Faculties are identified by both their object range
      and their function. Differing functions suffice to distinguish them. -/
  same_faculty_iff_same_profile :
    ∀ f g, f = g ↔ ((∀ x, ActsOn f x ↔ ActsOn g x) ∧ FunctionOf f = FunctionOf g)
  /-- [EXPLICIT 476e–477b, 478a] Knowledge corresponds to what fully is. -/
  episteme_corresponds_to_being :
    ∀ x, ActsOn .Episteme x ↔ StatusOf x = .fullyBeing
  /-- [EXPLICIT 477a–b, 478c] Ignorance corresponds to what fully is not. -/
  agnoia_corresponds_to_nonbeing :
    ∀ x, ActsOn .Agnoia x ↔ StatusOf x = .fullyNonBeing
  /-- [EXPLICIT 478b–c] An opinion is about something, so complete non-being
      cannot be an object of opinion. -/
  doxa_excludes_nonbeing :
    ∀ x, ActsOn .Doxa x → StatusOf x ≠ .fullyNonBeing
  /-- [EXPLICIT 477a–b, 478d–e] An intermediate object has a corresponding
      cognitive capacity. The field leaves the identity of that capacity open. -/
  intermediate_has_faculty :
    ∀ x, StatusOf x = .intermediate → ∃ f, ActsOn f x

/-- The middle status represents the sensible many of 479a–d: the same sensible
    can bear an opposed characterization in different respects. -/
def PartakesInBeingAndNotBeing {Object Function : Type}
    (B : FacultyPremises Object Function) (x : Object) : Prop :=
  B.StatusOf x = .intermediate

/-- [HIDDEN ASSUMPTION 477b, 477d–478b] Distinct faculties have pointwise
    disjoint object ranges. Distinct profiles alone allow shared objects. -/
def DistinctFacultiesDisjointObjects {Object Function : Type}
    (B : FacultyPremises Object Function) : Prop :=
  ∀ f g, f ≠ g → ∀ x, B.ActsOn f x → ¬ B.ActsOn g x

def DoxaCorrespondsToIntermediate {Object Function : Type}
    (B : FacultyPremises Object Function) : Prop :=
  ∀ x, B.ActsOn .Doxa x ↔ PartakesInBeingAndNotBeing B x

theorem doxa_corresponds_to_intermediate_with_disjointness
    {Object Function : Type} (B : FacultyPremises Object Function)
    (hDisjoint : DistinctFacultiesDisjointObjects B) :
    DoxaCorrespondsToIntermediate B := by
  intro x
  change B.ActsOn .Doxa x ↔ B.StatusOf x = .intermediate
  constructor
  · intro hDoxa
    have hDoxaNeEpisteme : Faculty.Doxa ≠ Faculty.Episteme := fun h => nomatch h
    have hNotBeing : B.StatusOf x ≠ .fullyBeing := by
      intro hBeing
      exact hDisjoint .Doxa .Episteme hDoxaNeEpisteme x hDoxa
        ((B.episteme_corresponds_to_being x).mpr hBeing)
    have hNotNonBeing := B.doxa_excludes_nonbeing x hDoxa
    revert hNotBeing hNotNonBeing
    cases B.StatusOf x with
    | fullyBeing => exact fun hNotBeing _ => (hNotBeing rfl).elim
    | intermediate => exact fun _ _ => rfl
    | fullyNonBeing => exact fun _ hNotNonBeing => (hNotNonBeing rfl).elim
  · intro hMiddle
    obtain ⟨f, hObject⟩ := B.intermediate_has_faculty x hMiddle
    cases f with
    | Episteme =>
      have hImpossible : BeingStatus.fullyBeing = .intermediate :=
        ((B.episteme_corresponds_to_being x).mp hObject).symm.trans hMiddle
      cases hImpossible
    | Doxa => exact hObject
    | Agnoia =>
      have hImpossible : BeingStatus.fullyNonBeing = .intermediate :=
        ((B.agnoia_corresponds_to_nonbeing x).mp hObject).symm.trans hMiddle
      cases hImpossible

inductive ThreeObjects where
  | formOfBeauty
  | beautifulSight
  | pureNonBeing

inductive CognitiveFunction where
  | infallibleUnderstanding
  | fallibleJudgment
  | failureToKnow

def overlapObjectStatus : ThreeObjects → BeingStatus
  | .formOfBeauty => .fullyBeing
  | .beautifulSight => .intermediate
  | .pureNonBeing => .fullyNonBeing

/-- Episteme and Doxa can both address the form of beauty. Doxa additionally
    addresses a sensible sight, and the two faculties have different functions. -/
def overlappingObjectsModel : FacultyPremises ThreeObjects CognitiveFunction where
  ActsOn := fun faculty x =>
    match faculty with
    | .Episteme => overlapObjectStatus x = .fullyBeing
    | .Doxa =>
      match x with
      | .formOfBeauty => True
      | .beautifulSight => True
      | .pureNonBeing => False
    | .Agnoia => overlapObjectStatus x = .fullyNonBeing
  FunctionOf := fun
    | .Episteme => .infallibleUnderstanding
    | .Doxa => .fallibleJudgment
    | .Agnoia => .failureToKnow
  StatusOf := overlapObjectStatus
  same_faculty_iff_same_profile := by
    intro f g
    constructor
    · intro hEqual
      cases hEqual
      exact ⟨fun _ => Iff.rfl, rfl⟩
    · intro hProfile
      have hFunction := hProfile.2
      cases f <;> cases g <;> cases hFunction <;> rfl
  episteme_corresponds_to_being _ := Iff.rfl
  agnoia_corresponds_to_nonbeing _ := Iff.rfl
  doxa_excludes_nonbeing x hDoxa hNonBeing := by
    cases x with
    | formOfBeauty => cases hNonBeing
    | beautifulSight => cases hNonBeing
    | pureNonBeing => exact hDoxa
  intermediate_has_faculty x hMiddle := by
    cases x with
    | formOfBeauty => cases hMiddle
    | beautifulSight => exact ⟨.Doxa, trivial⟩
    | pureNonBeing => cases hMiddle

theorem episteme_and_doxa_share_an_object :
    ∃ x, overlappingObjectsModel.ActsOn .Episteme x ∧
      overlappingObjectsModel.ActsOn .Doxa x :=
  ⟨.formOfBeauty, rfl, trivial⟩

theorem distinct_faculties_countermodel :
    ¬ DoxaCorrespondsToIntermediate overlappingObjectsModel ∧
    ¬ DistinctFacultiesDisjointObjects overlappingObjectsModel := by
  constructor
  · intro hDoxa
    have hImpossible : BeingStatus.fullyBeing = .intermediate :=
      (hDoxa .formOfBeauty).mp trivial
    cases hImpossible
  · intro hDisjoint
    obtain ⟨x, hKnowledge, hOpinion⟩ := episteme_and_doxa_share_an_object
    have hDistinct : Faculty.Episteme ≠ Faculty.Doxa := fun h => nomatch h
    exact hDisjoint .Episteme .Doxa hDistinct x hKnowledge hOpinion

end Politeia.Book05.KnowledgeAndOpinion
