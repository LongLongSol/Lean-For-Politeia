/-
  Politeia — Book VIII (543a–569c): Nuptial Decay & the Five-Regime Degradation Chain
  ====================================================================================
  Distilling Book VIII in pure Lean 4 core (v4.37.0, zero Mathlib, zero `sorry`, zero axioms).

  1. Inevitable Decay of Kallipolis — The Nuptial Number & Speech of the Muses (546a–547a):
     - Explicit premises: everything generated eventually perishes (546a); rulers calculate
       breeding times using reasoning mixed with sense perception and will err (546b–c);
       mixing of metals (gold, silver, bronze, iron) produces civil strife in the ruling class (547a).
     - Hidden assumption (`GeneratedPoliticalOrderNecessarilyDecays`): mortal perishability plus
       sense-based calculation error inevitably yields irreversible bloodline/metal mixture,
       ruling out institutional error-correction or meritocratic re-screening mechanisms.
     - Refuted by a finite counter-model (`selfCorrectingCityModel`).

  2. Isomorphic Five-Regime / Five-Soul Degradation Chain (547b–569c):
     - Formalizes the 5 regimes (`aristocracy`, `timocracy`, `oligarchy`, `democracy`, `tyranny`)
       and their 5 corresponding dominant soul drives (`reason`, `honor`, `necessaryWealth`,
       `indiscriminateFreedom`, `lawlessTyrannical`).
     - Proves bijection, rank-order preservation, strict acyclicity of the degradation DAG,
       terminality of tyranny, and the full 4-step path from aristocracy to tyranny.

  3. Oligarchy & the "Two Cities" Split (551d–e):
     - Valid deduction: once a city is split into mutually hostile rich and poor cities, rulers
       fear arming the majority and the city loses external defense capability.
     - Hidden assumption (`WealthInequalityPreventsSolidarity`): wealth polarization inevitably
       destroys all civic solidarity and forces the two-city split.
     - Refuted by a finite counter-model (`solidarityCommercialRepublicModel`).

  4. Excess Turns to Its Opposite — Democracy to Tyranny (563e–564a):
     - Plato invokes the general law `ExcessTurnsToOpposite` to infer
       `ExtremeFreedomNecessarilyYieldsTyranny`.
     - Hidden assumptions (`ExcessTurnsToOpposite` and `ExtremeFreedomNecessarilyYieldsTyranny`):
       extreme freedom in a democracy inevitably tips into extreme slavery and tyranny.
     - Refuted by a 2-polity finite counter-model (`constitutionalDemocracyModel`) distinguishing
       a high-freedom constitutional democracy with institutional checks from unchecked demagogy.
-/

namespace Politeia.Book08.DecayAndRegimes

/-!
================================================================================
STAGE 1: Inevitable Decay of Kallipolis — The Nuptial Number (546a–547a)
================================================================================
-/

section Stage1

structure NuptialDecayBase (City : Type) where
  /-- Predicate: `c` is a generated (coming-into-being) thing. -/
  IsGenerated : City → Prop
  /-- Predicate: `c` eventually perishes. -/
  EventuallyPerishes : City → Prop
  /-- Predicate: rulers of `c` determine breeding times via calculation mixed with sense perception. -/
  UsesSenseCalc : City → Prop
  /-- Predicate: rulers of `c` commit a breeding-time (nuptial number) calculation error. -/
  BreedingCalcError : City → Prop
  /-- Predicate: `c` possesses an institutional error-correction / meritocratic re-screening mechanism. -/
  HasCorrectionMechanism : City → Prop
  /-- Predicate: gold, silver, bronze, and iron become mixed in the ruling class of `c`. -/
  MetalsMixed : City → Prop
  /-- Predicate: internal faction / civil strife (`stasis`) breaks out in the ruling class of `c`. -/
  SuffersStasis : City → Prop
  /-- The ideal city (Kallipolis). -/
  idealCity : City
  /-- [EXPLICIT 546a] Kallipolis is a generated political order. -/
  ideal_is_generated : IsGenerated idealCity
  /-- [EXPLICIT 546a] Everything that comes into being eventually perishes. -/
  generated_eventually_perishes : ∀ c, IsGenerated c → EventuallyPerishes c
  /-- [EXPLICIT 546b–c] The rulers of Kallipolis rely on calculation mixed with sense perception. -/
  ideal_uses_sense_calc : UsesSenseCalc idealCity
  /-- [EXPLICIT 546b–c] Sense-based calculation of the nuptial number will eventually err. -/
  sense_calc_errs : ∀ c, UsesSenseCalc c → BreedingCalcError c
  /-- [EXPLICIT 547a] Mixing of metals in the ruling class breeds civil strife (`stasis`). -/
  metals_mixed_causes_stasis : ∀ c, MetalsMixed c → SuffersStasis c

/-- Valid sub-deduction (546a): Kallipolis eventually perishes. -/
theorem ideal_city_eventually_perishes
    {City : Type} (B : NuptialDecayBase City) :
    B.EventuallyPerishes B.idealCity :=
  B.generated_eventually_perishes B.idealCity B.ideal_is_generated

/-- Valid sub-deduction (546b–c): Kallipolis's rulers eventually commit a breeding calculation error. -/
theorem ideal_city_has_calc_error
    {City : Type} (B : NuptialDecayBase City) :
    B.BreedingCalcError B.idealCity :=
  B.sense_calc_errs B.idealCity B.ideal_uses_sense_calc

/-- [HIDDEN ASSUMPTION 546a–547a] Any generated city that eventually perishes and suffers a
    breeding calculation error inevitably falls into irreversible metal/bloodline mixture
    (ruling out institutional self-correction or meritocratic re-screening). -/
def GeneratedPoliticalOrderNecessarilyDecays {City : Type} (B : NuptialDecayBase City) : Prop :=
  ∀ c, B.EventuallyPerishes c → B.BreedingCalcError c → B.MetalsMixed c

/-- Speech of the Muses conclusion (547a): WITH `GeneratedPoliticalOrderNecessarilyDecays`,
    Kallipolis inevitably suffers civil strife in the ruling class. -/
theorem nuptial_decay_with_bridge
    {City : Type} (B : NuptialDecayBase City)
    (hBridge : GeneratedPoliticalOrderNecessarilyDecays B) :
    B.SuffersStasis B.idealCity :=
  B.metals_mixed_causes_stasis B.idealCity
    (hBridge B.idealCity (ideal_city_eventually_perishes B) (ideal_city_has_calc_error B))

/-- Concrete 1-element finite counter-model: a steady-state city with an institutional
    error-correction mechanism (`HasCorrectionMechanism`). It is generated, mortal in the
    cosmic sense, and its rulers do make a sense-based calculation slip, yet institutional
    re-screening prevents metal mixture and civil strife. -/
def selfCorrectingCityModel : NuptialDecayBase Unit where
  IsGenerated _ := True
  EventuallyPerishes _ := True
  UsesSenseCalc _ := True
  BreedingCalcError _ := True
  HasCorrectionMechanism _ := True
  MetalsMixed _ := False
  SuffersStasis _ := False
  idealCity := ()
  ideal_is_generated := trivial
  generated_eventually_perishes _ _ := trivial
  ideal_uses_sense_calc := trivial
  sense_calc_errs _ _ := trivial
  metals_mixed_causes_stasis _ h := h

/-- Machine-checked refutation: without the hidden assumption, a self-correcting city
    avoids ruling-class civil strife despite all explicit premises holding. -/
theorem nuptial_decay_countermodel :
    selfCorrectingCityModel.HasCorrectionMechanism selfCorrectingCityModel.idealCity ∧
    ¬ selfCorrectingCityModel.SuffersStasis selfCorrectingCityModel.idealCity :=
  ⟨trivial, fun h => h⟩

/-- Corollary: `GeneratedPoliticalOrderNecessarilyDecays` is strictly independent of `NuptialDecayBase`. -/
theorem nuptial_decay_bridge_not_derivable :
    ¬ GeneratedPoliticalOrderNecessarilyDecays selfCorrectingCityModel := by
  intro hBridge
  exact hBridge () trivial trivial

end Stage1

/-!
================================================================================
STAGE 2: Isomorphic Five-Regime & Five-Soul Degradation Chain (547b–569c)
================================================================================
-/

section Stage2

/-- Plato's five constitutions in descending order of excellence (544a–545c). -/
inductive Regime where
  | aristocracy
  | timocracy
  | oligarchy
  | democracy
  | tyranny
  deriving DecidableEq

/-- The five corresponding dominant psychic drives (544e–569c). -/
inductive SoulDrive where
  | reason
  | honor
  | necessaryWealth
  | indiscriminateFreedom
  | lawlessTyrannical
  deriving DecidableEq

/-- Mapping each regime to its dominant psychic drive (544d–e, 547b–569c). -/
def dominantDrive : Regime → SoulDrive
  | .aristocracy => .reason
  | .timocracy   => .honor
  | .oligarchy   => .necessaryWealth
  | .democracy   => .indiscriminateFreedom
  | .tyranny     => .lawlessTyrannical

/-- Inverse mapping from dominant psychic drive back to its corresponding regime. -/
def regimeOfDrive : SoulDrive → Regime
  | .reason                => .aristocracy
  | .honor                 => .timocracy
  | .necessaryWealth       => .oligarchy
  | .indiscriminateFreedom => .democracy
  | .lawlessTyrannical     => .tyranny

/-- Degradation rank of each regime (0 = best, 4 = worst). -/
def regimeRank : Regime → Nat
  | .aristocracy => 0
  | .timocracy   => 1
  | .oligarchy   => 2
  | .democracy   => 3
  | .tyranny     => 4

/-- Degradation rank of each dominant soul drive (0 = best, 4 = worst). -/
def soulRank : SoulDrive → Nat
  | .reason                => 0
  | .honor                 => 1
  | .necessaryWealth       => 2
  | .indiscriminateFreedom => 3
  | .lawlessTyrannical     => 4

/-- Left inverse: regime-to-soul-to-regime is the identity. -/
theorem regime_soul_bijection_left (r : Regime) :
    regimeOfDrive (dominantDrive r) = r := by
  cases r <;> rfl

/-- Right inverse: soul-to-regime-to-soul is the identity. -/
theorem regime_soul_bijection_right (d : SoulDrive) :
    dominantDrive (regimeOfDrive d) = d := by
  cases d <;> rfl

/-- Injectivity of the regime-to-soul correspondence. -/
theorem dominantDrive_injective {r₁ r₂ : Regime}
    (h : dominantDrive r₁ = dominantDrive r₂) :
    r₁ = r₂ := by
  have h' : regimeOfDrive (dominantDrive r₁) = regimeOfDrive (dominantDrive r₂) :=
    congrArg regimeOfDrive h
  rw [regime_soul_bijection_left, regime_soul_bijection_left] at h'
  exact h'

/-- Order isomorphism: the regime-to-soul correspondence strictly preserves degradation rank. -/
theorem regime_soul_rank_isomorphism (r : Regime) :
    soulRank (dominantDrive r) = regimeRank r := by
  cases r <;> rfl

/-- Single-step regime degradation relation in Book VIII (547b–569c). -/
inductive DecayStep : Regime → Regime → Prop where
  | aristo_to_timo : DecayStep .aristocracy .timocracy
  | timo_to_oligo  : DecayStep .timocracy .oligarchy
  | oligo_to_demo  : DecayStep .oligarchy .democracy
  | demo_to_tyran  : DecayStep .democracy .tyranny

/-- Every single degradation step strictly increases degradation rank. -/
theorem decayStep_strictly_increases_rank {r₁ r₂ : Regime}
    (h : DecayStep r₁ r₂) :
    regimeRank r₁ < regimeRank r₂ := by
  cases h with
  | aristo_to_timo => exact Nat.lt_succ_self 0
  | timo_to_oligo  => exact Nat.lt_succ_self 1
  | oligo_to_demo  => exact Nat.lt_succ_self 2
  | demo_to_tyran  => exact Nat.lt_succ_self 3

/-- Tyranny is a terminal (absorbing) state in the degradation state machine. -/
theorem tyranny_is_terminal : ∀ r, ¬ DecayStep .tyranny r := by
  intro r h
  cases h

/-- Multi-step transitive degradation path. -/
inductive DecayPath : Regime → Regime → Prop where
  | single {r₁ r₂ : Regime} : DecayStep r₁ r₂ → DecayPath r₁ r₂
  | trans  {r₁ r₂ r₃ : Regime} : DecayPath r₁ r₂ → DecayPath r₂ r₃ → DecayPath r₁ r₃

/-- Any multi-step degradation path strictly increases degradation rank. -/
theorem decayPath_strictly_increases_rank {r₁ r₂ : Regime}
    (h : DecayPath r₁ r₂) :
    regimeRank r₁ < regimeRank r₂ := by
  induction h with
  | single hStep => exact decayStep_strictly_increases_rank hStep
  | trans _ _ ih₁ ih₂ => exact Nat.lt_trans ih₁ ih₂

/-- Acyclicity: no regime can degenerate back to itself. -/
theorem decayPath_irrefl (r : Regime) : ¬ DecayPath r r := by
  intro hPath
  exact Nat.lt_irrefl (regimeRank r) (decayPath_strictly_increases_rank hPath)

/-- Full 4-step degradation chain from aristocracy to tyranny (547b–569c). -/
theorem aristocracy_reaches_tyranny : DecayPath .aristocracy .tyranny :=
  DecayPath.trans
    (DecayPath.trans
      (DecayPath.single DecayStep.aristo_to_timo)
      (DecayPath.single DecayStep.timo_to_oligo))
    (DecayPath.trans
      (DecayPath.single DecayStep.oligo_to_demo)
      (DecayPath.single DecayStep.demo_to_tyran))

end Stage2

/-!
================================================================================
STAGE 3: Oligarchy & the "Two Cities" Split (551d–e)
================================================================================
-/

section Stage3

structure OligarchyBase (City : Type) where
  /-- Predicate: `c` is an oligarchy (rule based on property qualification). -/
  IsOligarchy : City → Prop
  /-- Predicate: `c` exhibits severe wealth polarization between rich and poor. -/
  HasWealthPolarization : City → Prop
  /-- Predicate: rich and poor citizens of `c` retain shared civic solidarity. -/
  HasCivicSolidarity : City → Prop
  /-- Predicate: `c` splits into two mutually hostile cities (one of the rich, one of the poor). -/
  SplitIntoTwoHostileCities : City → Prop
  /-- Predicate: rulers of `c` cannot safely arm the majority against foreign foes. -/
  CannotArmMajority : City → Prop
  /-- Predicate: `c` loses external military defense capability. -/
  LosesExternalDefense : City → Prop
  /-- [EXPLICIT 550c–551d] Every oligarchy produces wealth polarization. -/
  oligarchy_has_polarization : ∀ c, IsOligarchy c → HasWealthPolarization c
  /-- [EXPLICIT 551d] Wealth polarization without civic solidarity splits the city into two hostile cities. -/
  no_solidarity_splits_polarized : ∀ c, HasWealthPolarization c → ¬ HasCivicSolidarity c → SplitIntoTwoHostileCities c
  /-- [EXPLICIT 551d–e] A city split into two hostile cities cannot safely arm the majority. -/
  split_prevents_arming : ∀ c, SplitIntoTwoHostileCities c → CannotArmMajority c
  /-- [EXPLICIT 551e] A city that cannot arm its majority loses external defense capability. -/
  cannot_arm_loses_defense : ∀ c, CannotArmMajority c → LosesExternalDefense c

/-- Machine-checked valid deduction (551d–e): once a city is split into two mutually hostile
    cities, it necessarily loses external defense capability (no hidden assumption needed). -/
theorem split_city_loses_external_defense
    {City : Type} (B : OligarchyBase City) {c : City}
    (hSplit : B.SplitIntoTwoHostileCities c) :
    B.LosesExternalDefense c :=
  B.cannot_arm_loses_defense c (B.split_prevents_arming c hSplit)

/-- [HIDDEN ASSUMPTION 551d] Wealth inequality necessarily destroys all shared civic solidarity
    between rich and poor (ruling out constitutional cohesion or solidarity under external threat). -/
def WealthInequalityPreventsSolidarity {City : Type} (B : OligarchyBase City) : Prop :=
  ∀ c, B.HasWealthPolarization c → ¬ B.HasCivicSolidarity c

/-- Plato's conclusion (551d–e): WITH `WealthInequalityPreventsSolidarity`, every oligarchy
    splits into two hostile cities and loses external defense capability. -/
theorem oligarchy_loses_defense_with_bridge
    {City : Type} (B : OligarchyBase City)
    (hBridge : WealthInequalityPreventsSolidarity B) {c : City}
    (hOlig : B.IsOligarchy c) :
    B.SplitIntoTwoHostileCities c ∧ B.LosesExternalDefense c := by
  have hPol : B.HasWealthPolarization c := B.oligarchy_has_polarization c hOlig
  have hNoSol : ¬ B.HasCivicSolidarity c := hBridge c hPol
  have hSplit : B.SplitIntoTwoHostileCities c := B.no_solidarity_splits_polarized c hPol hNoSol
  exact ⟨hSplit, split_city_loses_external_defense B hSplit⟩

/-- Concrete 1-element finite counter-model: a wealth-unequal commercial republic that preserves
    shared civic solidarity (e.g., rule of law and common defense identity), avoiding the
    two-city split and retaining external defense capability. -/
def solidarityCommercialRepublicModel : OligarchyBase Unit where
  IsOligarchy _ := True
  HasWealthPolarization _ := True
  HasCivicSolidarity _ := True
  SplitIntoTwoHostileCities _ := False
  CannotArmMajority _ := False
  LosesExternalDefense _ := False
  oligarchy_has_polarization _ _ := trivial
  no_solidarity_splits_polarized _ _ hNoSol := hNoSol trivial
  split_prevents_arming _ h := h
  cannot_arm_loses_defense _ h := h

/-- Machine-checked refutation: without `WealthInequalityPreventsSolidarity`, an oligarchy
    does not necessarily split or lose external defense capability. -/
theorem oligarchy_defense_loss_countermodel :
    solidarityCommercialRepublicModel.IsOligarchy () ∧
    ¬ solidarityCommercialRepublicModel.SplitIntoTwoHostileCities () ∧
    ¬ solidarityCommercialRepublicModel.LosesExternalDefense () :=
  ⟨trivial, fun h => h, fun h => h⟩

/-- Corollary: `WealthInequalityPreventsSolidarity` is strictly independent of `OligarchyBase`. -/
theorem wealth_inequality_prevents_solidarity_not_derivable :
    ¬ WealthInequalityPreventsSolidarity solidarityCommercialRepublicModel := by
  intro hBridge
  exact hBridge () trivial trivial

end Stage3

/-!
================================================================================
STAGE 4: Excess Turns to Its Opposite — Democracy to Tyranny (563e–564a)
================================================================================
-/

section Stage4

structure DemocracyCollapseBase (Polity : Type) where
  /-- Predicate: `p` is a democracy. -/
  IsDemocracy : Polity → Prop
  /-- Predicate: `p` pursues extreme (unrestrained) freedom. -/
  HasExtremeFreedom : Polity → Prop
  /-- Predicate: `p` exhibits excess in its defining principle. -/
  HasExcess : Polity → Prop
  /-- Predicate: `p` has constitutional checks and balances / rule of law. -/
  HasConstitutionalChecks : Polity → Prop
  /-- Predicate: `p` swings into the opposite extreme (extreme slavery). -/
  TurnsToExtremeSlavery : Polity → Prop
  /-- Predicate: `p` collapses into tyranny. -/
  BecomesTyranny : Polity → Prop
  /-- [EXPLICIT 562b–563e] Democracy's insatiable desire for freedom drives it to extreme freedom. -/
  democracy_pursues_extreme_freedom : ∀ p, IsDemocracy p → HasExtremeFreedom p
  /-- [EXPLICIT 563e] Extreme freedom constitutes excess in the polity's principle. -/
  extreme_freedom_is_excess : ∀ p, HasExtremeFreedom p → HasExcess p
  /-- [EXPLICIT 564a] Turning into extreme slavery constitutes becoming a tyranny. -/
  extreme_slavery_is_tyranny : ∀ p, TurnsToExtremeSlavery p → BecomesTyranny p

/-- [HIDDEN ASSUMPTION 563e–564a] Plato's pendulum law of excess: excessive pursuit of any
    condition in seasons, bodies, or constitutions necessarily turns into its opposite extreme. -/
def ExcessTurnsToOpposite {Polity : Type} (B : DemocracyCollapseBase Polity) : Prop :=
  ∀ p, B.HasExcess p → B.TurnsToExtremeSlavery p

/-- [HIDDEN ASSUMPTION 563e–564a] Political collapse bridge: extreme freedom in a polity
    necessarily yields tyranny. -/
def ExtremeFreedomNecessarilyYieldsTyranny {Polity : Type} (B : DemocracyCollapseBase Polity) : Prop :=
  ∀ p, B.HasExtremeFreedom p → B.BecomesTyranny p

/-- Plato's derivation (563e–564a): the general law `ExcessTurnsToOpposite` entails
    `ExtremeFreedomNecessarilyYieldsTyranny`. -/
theorem excess_law_implies_extreme_freedom_tyranny
    {Polity : Type} (B : DemocracyCollapseBase Polity)
    (hExcess : ExcessTurnsToOpposite B) :
    ExtremeFreedomNecessarilyYieldsTyranny B :=
  fun p hFree =>
    B.extreme_slavery_is_tyranny p (hExcess p (B.extreme_freedom_is_excess p hFree))

/-- Plato's conclusion (564a): WITH `ExtremeFreedomNecessarilyYieldsTyranny`, every democracy
    inevitably collapses into tyranny. -/
theorem democracy_becomes_tyranny_with_bridge
    {Polity : Type} (B : DemocracyCollapseBase Polity)
    (hBridge : ExtremeFreedomNecessarilyYieldsTyranny B) {p : Polity}
    (hDemo : B.IsDemocracy p) :
    B.BecomesTyranny p :=
  hBridge p (B.democracy_pursues_extreme_freedom p hDemo)

/-- Direct corollary: WITH `ExcessTurnsToOpposite`, every democracy collapses into tyranny. -/
theorem democracy_becomes_tyranny_with_excess_law
    {Polity : Type} (B : DemocracyCollapseBase Polity)
    (hExcess : ExcessTurnsToOpposite B) {p : Polity}
    (hDemo : B.IsDemocracy p) :
    B.BecomesTyranny p :=
  democracy_becomes_tyranny_with_bridge B (excess_law_implies_extreme_freedom_tyranny B hExcess) hDemo

/-- Two-polity finite universe contrasting a constitutionally checked high-freedom democracy
    with an unchecked demagogic democracy. -/
inductive TwoPolities where
  | constitutionalDemocracy
  | uncheckedDemagogy
  deriving DecidableEq

/-- Concrete 2-polity finite counter-model: both polities are high-freedom democracies satisfying
    all explicit premises; `uncheckedDemagogy` collapses into tyranny, whereas
    `constitutionalDemocracy` possesses institutional checks and balances and resists tyranny. -/
def constitutionalDemocracyModel : DemocracyCollapseBase TwoPolities where
  IsDemocracy _ := True
  HasExtremeFreedom _ := True
  HasExcess _ := True
  HasConstitutionalChecks p :=
    match p with
    | .constitutionalDemocracy => True
    | .uncheckedDemagogy       => False
  TurnsToExtremeSlavery p :=
    match p with
    | .constitutionalDemocracy => False
    | .uncheckedDemagogy       => True
  BecomesTyranny p :=
    match p with
    | .constitutionalDemocracy => False
    | .uncheckedDemagogy       => True
  democracy_pursues_extreme_freedom _ _ := trivial
  extreme_freedom_is_excess _ _ := trivial
  extreme_slavery_is_tyranny p h := by
    cases p <;> exact h

/-- Machine-checked refutation: a high-freedom democracy with constitutional checks and balances
    does NOT collapse into tyranny. -/
theorem constitutional_democracy_resists_tyranny :
    constitutionalDemocracyModel.IsDemocracy .constitutionalDemocracy ∧
    constitutionalDemocracyModel.HasExtremeFreedom .constitutionalDemocracy ∧
    constitutionalDemocracyModel.HasConstitutionalChecks .constitutionalDemocracy ∧
    ¬ constitutionalDemocracyModel.BecomesTyranny .constitutionalDemocracy :=
  ⟨trivial, trivial, trivial, fun h => h⟩

/-- Corollary 1: `ExtremeFreedomNecessarilyYieldsTyranny` is strictly independent of `DemocracyCollapseBase`. -/
theorem extreme_freedom_tyranny_not_derivable :
    ¬ ExtremeFreedomNecessarilyYieldsTyranny constitutionalDemocracyModel := by
  intro hBridge
  exact hBridge .constitutionalDemocracy trivial

/-- Corollary 2: `ExcessTurnsToOpposite` is strictly independent of `DemocracyCollapseBase`. -/
theorem excess_turns_to_opposite_not_derivable :
    ¬ ExcessTurnsToOpposite constitutionalDemocracyModel := by
  intro hExcess
  exact hExcess .constitutionalDemocracy trivial

end Stage4

end Politeia.Book08.DecayAndRegimes
