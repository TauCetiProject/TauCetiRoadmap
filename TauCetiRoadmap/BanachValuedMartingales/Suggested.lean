/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.MeasureTheory.Constructions.UnitInterval.Dyadic

/-!
# Banach-valued martingales: suggested target signatures

The README is the roadmap. These are suggested forms for selected targets.

`RelativeExpectation` tests Mathlib's conditional expectation on each integrable piece
(OperatorsOnBochnerSpaces §1.2). Section 4.3 uses the interval density characterization
of `TauCeti.HasRNP`. The martingale type and cotype interpolation theorem is stated in
README §7.1. Its Lean formulation requires `TauCeti.CompatibleCouple.ComplexMethodSpace`
and `TauCeti.CompatibleCouple.KMethodSpace`.

The type and cotype predicates take finite exponents. At cotype ∞ the maximum jump estimate
follows from conditional contraction (§7.1). The finite RMF test uses the Bochner L² norm
of independent signs. Time truncations use ordered finite intervals.
-/

public section

noncomputable section

open MeasureTheory Filter Set
open scoped ENNReal NNReal Topology BigOperators

namespace TauCetiRoadmap.BanachValuedMartingales

universe u

variable {Ω E Y : Type*} [m : MeasurableSpace Ω]
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-! ## Layer 1: Martingale differences and stopping -/

/-- A strongly measurable representative of the relative conditional expectation on a σ-finite
conditioning level, tested on an integrable cover as in OperatorsOnBochnerSpaces §1.2. -/
def RelativeExpectation [CompleteSpace E] (μ : Measure Ω) (a : MeasurableSpace Ω) (f g : Ω → E) : Prop :=
  ∃ ha : a ≤ m, SigmaFinite (μ.trim ha) ∧ StronglyMeasurable[a] g ∧ ∃ s : ℕ → Set Ω,
    (∀ᵐ ω ∂μ, ∃ n, ω ∈ s n) ∧ ∀ n, MeasurableSet[a] (s n) ∧
      IntegrableOn f (s n) μ ∧ μ[(s n).indicator f | a] =ᵐ[μ] (s n).indicator g

/-- All earlier conditioning levels are tested, including for nonintegrable processes. -/
def MartingaleOnCover [CompleteSpace E] {ι : Type*} [Preorder ι] (μ : Measure Ω) (F : Filtration ι m)
    (f : ι → Ω → E) : Prop :=
  StronglyAdapted F f ∧ ∀ i j, i ≤ j → RelativeExpectation μ (F i) (f j) (f i)

/-- §1.1. Agreement after choosing strongly adapted representatives. -/
theorem martingaleOnCover_iff [CompleteSpace E] (μ : Measure Ω) {ι : Type*} [Preorder ι]
    (F : Filtration ι m) [SigmaFiniteFiltration μ F] (f : ι → Ω → E)
    (hint : ∀ i, Integrable (f i) μ) :
    MartingaleOnCover μ F f ↔ Martingale f F μ := by
  constructor
  · rintro ⟨hadapted, hrel⟩
    refine ⟨hadapted, fun {i j} hij => ?_⟩
    obtain ⟨_, _, _, s, hcover, hs⟩ := hrel i j hij
    have hpiece (k : ℕ) :
        (s k).indicator (μ[f j | F i]) =ᵐ[μ] (s k).indicator (f i) :=
      (condExp_indicator (hint j) (hs k).1).symm.trans (hs k).2.2
    filter_upwards [hcover, ae_all_iff.2 hpiece] with ω ⟨k, hk⟩ heq
    simpa only [Set.indicator_of_mem hk] using heq k
  · intro hf
    refine ⟨hf.stronglyAdapted, fun i j hij => ?_⟩
    refine ⟨F.le i, inferInstance, hf.stronglyAdapted i, fun _ => univ, ?_, ?_⟩
    · exact Eventually.of_forall fun ω => ⟨0, mem_univ ω⟩
    · intro _
      exact ⟨MeasurableSet.univ, (hint j).integrableOn, by simpa using hf.condExp_ae_eq hij⟩

/-- The jump at integer time j. -/
def diff (f : ℤ → Ω → E) (j : ℤ) (ω : Ω) : E := f j ω - f (j - 1) ω

/-- Running supremum of the norms up to time n, including an unbounded past. -/
def runningMax (f : ℤ → Ω → E) (n : ℤ) (ω : Ω) : ℝ≥0∞ :=
  ⨆ j : {i : ℤ // i ≤ n}, ‖f j ω‖ₑ

/-- §1.2. A stopping time with two infinite endpoints, described by its integer sublevels. -/
def TwoSidedStoppingTime (F : Filtration ℤ m) (τ : Ω → WithBot (WithTop ℤ)) : Prop :=
  ∀ k : ℤ, MeasurableSet[F k] {ω | τ ω ≤ ((k : WithTop ℤ) : WithBot (WithTop ℤ))}

/-- Stop using the supplied backward value on the event that the time is minus infinity. -/
def stoppedPath (τ : Ω → WithBot (WithTop ℤ)) (u : Ω → E) (f : ℤ → Ω → E)
    (k : ℤ) (ω : Ω) : E :=
  match τ ω with
  | none => u ω
  | some none => f k ω
  | some (some j) => f (min j k) ω

/-- §1.2. The stopped, started, and started stopped martingales have adapted versions.
The bound at each earlier time uses the terminal Lᵖ norm of the original path. -/
theorem stop_start [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f) (τ σ : Ω → WithBot (WithTop ℤ))
    (hτ : TwoSidedStoppingTime F τ) (hσ : TwoSidedStoppingTime F σ) (u : Ω → E)
    (hu : ∀ᵐ ω ∂μ, τ ω = ⊥ ∨ σ ω = ⊥ → Tendsto (fun j => f j ω) atBot (𝓝 (u ω))) :
    ∃ s t h : ℤ → Ω → E, MartingaleOnCover μ F s ∧ MartingaleOnCover μ F t ∧
      MartingaleOnCover μ F h ∧
      (∀ j, s j =ᵐ[μ] stoppedPath τ u f j ∧ t j =ᵐ[μ] f j - stoppedPath σ u f j ∧
        h j =ᵐ[μ] stoppedPath τ u f j - stoppedPath (fun ω => min (τ ω) (σ ω)) u f j) ∧
      ∀ p : ℝ≥0∞, 1 ≤ p → (∀ j, MemLp (f j) p μ) → ∀ i j : ℤ, i ≤ j →
        eLpNorm (s i) p μ ≤ eLpNorm (f j) p μ ∧ eLpNorm (t i) p μ ≤ 2 * eLpNorm (f j) p μ ∧
          eLpNorm (h i) p μ ≤ 2 * eLpNorm (f j) p μ := by sorry

/-! ## Layer 2: Doob and John–Nirenberg inequalities -/

/-- Distributional weak Lᵖ seminorm for finite positive p. -/
def weakNorm {V : Type*} [ENorm V] (μ : Measure Ω) (p : ℝ) (u : Ω → V) : ℝ≥0∞ :=
  ⨆ t : ℝ≥0, (t : ℝ≥0∞) * μ {ω | (t : ℝ≥0∞) < ‖u ω‖ₑ} ^ (1 / p)

/-- The positive conditional expectation of an extended weight, specified by its set integrals. -/
def ConditionalWeight (μ : Measure Ω) (F : Filtration ℤ m) (w : Ω → ℝ≥0∞)
    (v : ℤ → Ω → ℝ≥0∞) : Prop :=
  ∀ k, Measurable[F k] (v k) ∧ ∀ s, MeasurableSet[F k] s →
    ∫⁻ ω in s, v k ω ∂μ = ∫⁻ ω in s, w ω ∂μ

/-- Nonnegative scalar submartingale with conditional expectations localized at earlier times. -/
def NonnegativeSubmartingaleOnCover (μ : Measure Ω) (F : Filtration ℤ m)
    (u : ℤ → Ω → ℝ) : Prop :=
  StronglyAdapted F u ∧ (∀ i, 0 ≤ᵐ[μ] u i) ∧
    ∀ i j, i ≤ j → ∃ c, RelativeExpectation μ (F i) (u j) c ∧ u i ≤ᵐ[μ] c

/-- §2.1. The lifted weight is integrated on the crossing set itself. -/
theorem weighted_doob_level (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (u : ℤ → Ω → ℝ) (hu : NonnegativeSubmartingaleOnCover μ F u)
    (w : Ω → ℝ≥0∞) (hw : Measurable w) (v : ℤ → Ω → ℝ≥0∞)
    (hv : ConditionalWeight μ F w v) (n : ℤ) (t : ℝ≥0) (ht : 0 < t) :
    let A := {ω | (t : ℝ≥0∞) < runningMax u n ω}
    (t : ℝ≥0∞) * ∫⁻ ω in A, w ω ∂μ ≤
      ∫⁻ ω in A, ENNReal.ofReal (u n ω) * (⨆ i : {j : ℤ // j ≤ n}, v i ω) ∂μ := by sorry

/-- §2.1. The weighted Doob bounds use the same lifted weight. The strong supremum
norm estimate has constant one, including for weights that vanish on a set. -/
theorem weighted_doob [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f)
    (w : Ω → ℝ≥0∞) (hw : Measurable w) (v : ℤ → Ω → ℝ≥0∞)
    (hv : ConditionalWeight μ F w v) (n : ℤ) :
    let ν := μ.withDensity (fun ω => ⨆ i : {j : ℤ // j ≤ n}, v i ω)
    (∀ p : ℝ, 1 ≤ p →
      weakNorm (μ.withDensity w) p (runningMax f n) ≤ eLpNorm (f n) (.ofReal p) ν ∧
        (1 < p → eLpNorm (runningMax f n) (.ofReal p) (μ.withDensity w) ≤
          ENNReal.ofReal (p / (p-1)) * eLpNorm (f n) (.ofReal p) ν) ∧
        (1 < p → weakNorm (μ.withDensity w) p (runningMax f n) ≤
          ENNReal.ofReal (p / (p-1)) * weakNorm ν p (f n))) ∧
      eLpNorm (runningMax f n) ∞ (μ.withDensity w) ≤ eLpNorm (f n) ∞ ν := by sorry

/-- §2.1. On a σ-finite filtration the unit weight gives the ordinary weak estimate
and the strong Doob estimate for finite exponents. -/
theorem doob_unweighted [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f)
    (n : ℤ) (p : ℝ) (hp : 1 ≤ p) :
    weakNorm μ p (runningMax f n) ≤ eLpNorm (f n) (.ofReal p) μ ∧
      (1 < p → eLpNorm (runningMax f n) (.ofReal p) μ ≤
        ENNReal.ofReal (p / (p - 1)) * eLpNorm (f n) (.ofReal p) μ) := by
  have hw : ConditionalWeight μ F 1 (fun _ _ => 1) :=
    fun _ => ⟨measurable_const, fun _ _ => rfl⟩
  let : Nonempty {i : ℤ // i ≤ n} := ⟨⟨n, le_rfl⟩⟩
  have h := (weighted_doob μ F f hf 1 measurable_const _ hw n).1 p hp
  simpa [withDensity_one] using And.intro h.1 h.2.1

/-- §2.2. Dimension-free finite-coordinate Doob estimate in the strong mixed norm. -/
theorem sequence_doob (p q : ℝ) (hp : 1 < p) (hq : 1 < q) :
    ∃ C : ℝ≥0, ∀ (S : Type*) [a : MeasurableSpace S] (ν : Measure S)
      (F : Filtration ℤ a) [SigmaFiniteFiltration ν F] (d : ℕ) (u : Fin d → ℤ → S → ℝ)
      (_hu : ∀ i, NonnegativeSubmartingaleOnCover ν F (u i)) (n : ℤ),
      eLpNorm (fun ω => (∑ i, (runningMax (u i) n ω) ^ q) ^ (1/q)) (.ofReal p) ν ≤
        (C : ℝ≥0∞) * eLpNorm (fun ω => (∑ i, ‖u i n ω‖ₑ ^ q) ^ (1/q)) (.ofReal p) ν := by sorry

/-- §2.2. At the inner supremum endpoint the scalar supremum satisfies the strong Lᵖ bound,
even if the coordinatewise maximum has no Bochner-measurable version. -/
theorem sequence_doob_sup (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (u : ℕ → ℤ → Ω → ℝ) (hu : ∀ i, NonnegativeSubmartingaleOnCover μ F (u i))
    (p : ℝ) (hp : 1 < p) (n : ℤ) :
    eLpNorm (fun ω => ⨆ i, runningMax (u i) n ω) (.ofReal p) μ ≤
      ENNReal.ofReal (p/(p-1)) * eLpNorm (fun ω => ⨆ i, ‖u i n ω‖ₑ) (.ofReal p) μ := by sorry

/-- §2.2. A totally bounded past in the supremum norm gives a strongly measurable
version of the coordinatewise running maximum. -/
theorem measurable_sup_of_totallyBounded (μ : Measure Ω) (f : ℤ → Ω → lp (fun _ : ℕ => ℝ) ∞)
    (hf : ∀ j, AEStronglyMeasurable (f j) μ) (n : ℤ)
    (hpast : ∀ᵐ ω ∂μ, TotallyBounded (range fun k : ℕ => f (n - k) ω)) :
    ∃ g : Ω → lp (fun _ : ℕ => ℝ) ∞, AEStronglyMeasurable g μ ∧
      ∀ᵐ ω ∂μ, ∀ i : ℕ, (g ω) i = ⨆ j : {k : ℤ // k ≤ n}, |(f j ω) i| := by sorry

/-- §2.2. A backward limit in the supremum norm gives a totally bounded past. -/
theorem measurable_sup_of_backward_limit (μ : Measure Ω) (f : ℤ → Ω → lp (fun _ : ℕ => ℝ) ∞)
    (hf : ∀ j, AEStronglyMeasurable (f j) μ) (b : Ω → lp (fun _ : ℕ => ℝ) ∞)
    (hb : ∀ᵐ ω ∂μ, Tendsto (fun j => f j ω) atBot (𝓝 (b ω))) (n : ℤ) :
    ∃ g : Ω → lp (fun _ : ℕ => ℝ) ∞, AEStronglyMeasurable g μ ∧
      ∀ᵐ ω ∂μ, ∀ i : ℕ, (g ω) i = ⨆ j : {k : ℤ // k ≤ n}, |(f j ω) i| := by
  have htime : Tendsto (fun k : ℕ => n - (k : ℤ)) atTop atBot := by
    refine tendsto_atBot.2 fun j => ?_
    filter_upwards [eventually_ge_atTop (n - j).toNat] with k hk
    omega
  apply measurable_sup_of_totallyBounded μ f hf n
  filter_upwards [hb] with ω hω
  exact (hω.comp htime).cauchySeq.totallyBounded_range

/-- §2.2. Dual Doob for nonnegative finite sums on a σ-finite filtration.
Each conditional term is specified on its own integrable cover. -/
theorem sum_condExp_le (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (s : Finset ℤ) (g h : ℤ → Ω → ℝ)
    (hcond : ∀ i ∈ s, RelativeExpectation μ (F i) (g i) (h i))
    (hpos : ∀ i ∈ s, 0 ≤ᵐ[μ] g i) (p : ℝ) (hp : 1 ≤ p) :
    eLpNorm (fun ω => ∑ i ∈ s, h i ω) (.ofReal p) μ ≤
      ENNReal.ofReal p * eLpNorm (fun ω => ∑ i ∈ s, g i ω) (.ofReal p) μ := by sorry

/-- §2.2. The weak-to-weak constant is sharp on the half-line. The
filtration may depend on the proposed smaller bound. -/
theorem exists_weak_doob_counterexample (p : ℝ) (hp : 1 < p) (C : ℝ≥0)
    (hC : (C : ℝ) < p/(p-1)) :
    let ν := volume.restrict (Ioi (0 : ℝ))
    ∃ (F : Filtration ℤ (inferInstance : MeasurableSpace ℝ)) (f : ℤ → ℝ → ℝ),
      SigmaFiniteFiltration ν F ∧ Martingale f F ν ∧ weakNorm ν p (f 0) < ∞ ∧
        (C : ℝ≥0∞) * weakNorm ν p (f 0) < weakNorm ν p (runningMax f 0) := by sorry

/-- §2.3. Conditional oscillations over sets of positive finite measure. -/
def oscillation (μ : Measure Ω) (F : Filtration ℤ m) (f : ℤ → Ω → E)
    (p : ℝ) (maximal : Bool) : ℝ≥0∞ :=
  ⨆ k : ℤ, ⨆ s : {A : Set Ω // MeasurableSet[F k] A ∧ 0 < μ A ∧ μ A < ∞},
    let avg := fun h : Ω → ℝ≥0∞ => ((∫⁻ ω in (s : Set Ω), h ω ^ p ∂μ) / μ s) ^ (1/p)
    let osc := fun (n : {j : ℤ // k ≤ j}) ω => ‖f n ω - f (k-1) ω‖ₑ
    if maximal then avg (fun ω => ⨆ n, osc n ω) else ⨆ n, avg (osc n)

/-- A distributional oscillation bound tested at arbitrary future stopping times.
Only finite values of the stopping time enter the event. -/
def StoppedOscillationBound (μ : Measure Ω) (F : Filtration ℤ m) (f : ℤ → Ω → E)
    (a η : ℝ≥0) : Prop :=
  ∀ (k : ℤ) (A : Set Ω), MeasurableSet[F k] A →
    ∀ τ : Ω → WithTop ℤ, (∀ j : ℤ, MeasurableSet[F j] {ω | τ ω ≤ j}) →
      (∀ ω ∈ A, (k : WithTop ℤ) ≤ τ ω) →
      μ (A ∩ {ω | ∃ j : ℤ, τ ω = j ∧ (a : ℝ≥0∞) < ‖f j ω - f (k-1) ω‖ₑ}) ≤
        (η : ℝ≥0∞) * μ A

/-- §2.3. A deterministic-time oscillation bound survives stopping, at double height and fraction. -/
theorem stopped_oscillation_of_levels (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : StronglyAdapted F f)
    (a η : ℝ≥0) (ha : 0 < a) (hη : 0 < η)
    (h : ∀ k n : ℤ, k ≤ n → ∀ A, MeasurableSet[F k] A →
      μ (A ∩ {ω | (a : ℝ≥0∞) < ‖f n ω - f (k-1) ω‖ₑ}) ≤ (η : ℝ≥0∞) * μ A) :
    StoppedOscillationBound μ F f (2*a) (2*η) := by sorry

/-- §2.3. The normalized stopped q-moment, counted only at finite values of the time. -/
theorem stopped_oscillation_moment (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → E) (hf : StronglyAdapted F f) (q : ℝ) (hq : 0 < q)
    (k : ℤ) (A : Set Ω) (hA : MeasurableSet[F k] A) (hμ : 0 < μ A ∧ μ A < ∞)
    (τ : Ω → WithTop ℤ) (hτ : ∀ j : ℤ, MeasurableSet[F j] {ω | τ ω ≤ j})
    (hk : ∀ ω ∈ A, (k : WithTop ℤ) ≤ τ ω) :
    let stopped := fun ω => match τ ω with
      | none => (0 : ℝ≥0∞)
      | some j => ‖f j ω - f (k-1) ω‖ₑ
    ((∫⁻ ω in A, (stopped ω) ^ q ∂μ) / μ A) ^ (1/q) ≤
      ENNReal.ofReal ((2 : ℝ) ^ max 1 (1/q)) * oscillation μ F f q false := by sorry

/-- §2.3. Successive crossings turn stopped oscillation control into recursive decay. -/
theorem oscillation_tail_step (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → E) (hf : StronglyAdapted F f) (a η : ℝ≥0) (ha : 0 < a)
    (h : StoppedOscillationBound μ F f a η) (k : ℤ) (A : Set Ω) (hA : MeasurableSet[F k] A)
    (t : ℝ≥0) (ht : 0 < t) :
    let M := fun ω => ⨆ j : {i : ℤ // k ≤ i}, ‖f j ω - f (k-1) ω‖ₑ
    μ (A ∩ {ω | (t + a : ℝ≥0∞) < M ω}) ≤ (η : ℝ≥0∞) * μ (A ∩ {ω | (t : ℝ≥0∞) < M ω}) := by sorry

/-- §2.3. A recursion for distribution functions gives a quantitative moment estimate. -/
theorem moment_of_tail_step (μ : Measure Ω) (A : Set Ω) (hA : MeasurableSet A)
    (f : Ω → ℝ≥0∞) (hf : AEMeasurable f μ) (hs : ∀ᵐ ω ∂μ, ω ∉ A → f ω = 0)
    (a η : ℝ≥0) (ha : 0 < a) (hη : 0 < η) (hη' : η < 1)
    (h : ∀ t : ℝ≥0, 0 < t → μ {ω | (t + a : ℝ≥0∞) < f ω} ≤ (η : ℝ≥0∞) * μ {ω | (t : ℝ≥0∞) < f ω})
    (p : ℝ) (hp : 1 ≤ p) :
    eLpNorm f (.ofReal p) μ ≤ ENNReal.ofReal ((1-(η : ℝ)^(1/p))⁻¹) *
      a * (μ A) ^ (1/p) := by sorry

/-- §2.3. The stopped-moment and geometric-tail factors for positive p and q. -/
def johnNirenbergFactor (p q : ℝ) : ℝ :=
  let m := max p 1
  (2 : ℝ) ^ max 1 (1/q) * (1 + q/m) ^ (m/q) * (1 + m/q)

/-- §2.3. This estimate uses adapted sequences and allows exponents below one. -/
theorem adapted_johnNirenberg (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → E) (hf : StronglyAdapted F f) (p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    oscillation μ F f p false ≤ oscillation μ F f p true ∧
      oscillation μ F f p true ≤
        ENNReal.ofReal (johnNirenbergFactor p q) * oscillation μ F f q false := by sorry

/-! ## Layer 3: Paley–Walsh martingales and finite models -/

/-- §3.1. On a probability space the level algebras of a binary filtration agree,
up to null sets, with those generated by the prefixes of an independent bit sequence.
Nonpositive times carry the initial algebra. -/
def GeneratesBinaryFiltration (μ : Measure Ω) (F : Filtration ℤ m) (r : ℕ → Ω → Bool) : Prop :=
  (∀ i, Measurable (r i)) ∧ ProbabilityTheory.iIndepFun r μ ∧
    (∀ i, μ {ω | r i ω = true} = 1/2 ∧ μ {ω | r i ω = false} = 1/2) ∧
    ∀ j (s : Set Ω), (∃ A, MeasurableSet[F j] A ∧ A =ᵐ[μ] s) ↔
      ∃ A, MeasurableSet[⨆ i : Fin j.toNat, MeasurableSpace.comap (r i) (⊤ : MeasurableSpace Bool)] A ∧
        A =ᵐ[μ] s

/-- Up to time b the filtration reveals a finite string of uniform bits, one per
positive level, then stays flat. Only the bits actually revealed must exist. -/
def BinaryFiltrationThrough (μ : Measure Ω) (F : Filtration ℤ m) (b : ℤ) : Prop :=
  ∃ (N : ℕ) (r : Fin N → Ω → Bool), N ≤ b.toNat ∧ (∀ i, Measurable (r i)) ∧
    (∀ e : Fin N → Bool, μ {ω | ∀ i, r i ω = e i} = 1 / (2 : ℝ≥0∞) ^ N) ∧
    ∀ j ≤ b, ∀ s : Set Ω, (∃ A, MeasurableSet[F j] A ∧ A =ᵐ[μ] s) ↔
      ∃ A, MeasurableSet[⨆ i : Fin N, ⨆ (_ : (i.val : ℤ) < j),
        MeasurableSpace.comap (r i) (⊤ : MeasurableSpace Bool)] A ∧ A =ᵐ[μ] s

/-- §3.1. Each binary martingale difference is the new sign times a function of earlier signs. -/
theorem paleyWalsh_difference_repr [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Filtration ℤ m) (r : ℕ → Ω → Bool) (hr : GeneratesBinaryFiltration μ F r)
    (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f) :
    ∃ (x : E) (v : (n : ℕ) → (Fin n → Bool) → E), (f 0 =ᵐ[μ] fun _ => x) ∧
      ∀ n : ℕ, (fun ω => f ((n : ℤ) + 1) ω - f n ω) =ᵐ[μ] fun ω =>
        let y := v n (fun i => r i ω)
        if r n ω then y else -y := by sorry

/-- §3.2. Prefix atoms, their masses and their terminal averages specify a finite binary
martingale on a measurable set. The process is extended by zero to the original space. -/
def BinaryModel [CompleteSpace E] (μ : Measure Ω) (s : Set Ω) (N : ℕ) (g : ℕ → Ω → E) : Prop :=
  MeasurableSet s ∧ 0 < μ s ∧ μ s < ∞ ∧ ∃ bit : ℕ → Ω → Bool,
    (∀ i, Measurable (bit i)) ∧ ∀ j ≤ N, ∃ val : (Fin j → Bool) → E,
      (∀ᵐ ω ∂μ, g j ω = s.indicator (fun x => val (fun i => bit i x)) ω) ∧
      ∀ e : Fin j → Bool, let cell := s ∩ {ω | ∀ i : Fin j, bit i ω = e i}
      μ cell = μ s / (2 : ℝ≥0∞) ^ j ∧
        ∫ ω in cell, g j ω ∂μ = ∫ ω in cell, g N ω ∂μ

/-- A level of a dyadic filtration on a probability space has a partition into 2ᵏ
equal-mass atoms. Its measurable sets may differ from unions of those atoms on null sets. -/
def DyadicLevel (μ : Measure Ω) (a : MeasurableSpace Ω) : Prop :=
  ∃ (k : ℕ) (D : Fin (2^k) → Set Ω), (∀ i, MeasurableSet[a] (D i) ∧ μ (D i) = (2 : ℝ≥0∞)⁻¹ ^ k) ∧
    Pairwise (fun i j => Disjoint (D i) (D j)) ∧ (⋃ i, D i) = univ ∧
    ∀ A, MeasurableSet[a] A → ∃ I : Set (Fin (2^k)), A =ᵐ[μ] ⋃ i ∈ I, D i

/-- §3.2. A scalar transform at finite natural time with its initial contribution. -/
def scalarTransform {𝕜 : Type*} [RCLike 𝕜] [NormedSpace 𝕜 E] (v : ℕ → Ω → 𝕜)
    (f : ℕ → Ω → E) (n : ℕ) (ω : Ω) : E :=
  v 0 ω • f 0 ω + ∑ j ∈ Finset.range n, v (j+1) ω • (f (j+1) ω - f j ω)

/-- §3.2–3.3. Common finite-support approximation on the original time set.
Each multiplier keeps its own bound. Taking all multipliers zero gives simple martingale approximation. -/
theorem finite_scalar_transform_approximation {𝕜 : Type*} [RCLike 𝕜] [NormedSpace 𝕜 E]
    [IsScalarTower ℝ 𝕜 E] [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (n : ℕ) (p : ℝ≥0∞) (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f) (hL : ∀ j ≤ n, MemLp (f j) p μ)
    (v : ℕ → Ω → 𝕜) (hv0 : StronglyMeasurable[F 0] (v 0))
    (hv : ∀ j < n, StronglyMeasurable[F j] (v (j+1))) (hB : ∀ j ≤ n, eLpNorm (v j) ∞ μ < ∞)
    (ε : ℝ≥0) (hε : 0 < ε) :
    ∃ (s : Set Ω) (G : Filtration ℕ m) (g : ℕ → Ω → E) (w : ℕ → Ω → 𝕜),
      MeasurableSet[F 0] s ∧ μ s < ∞ ∧ Martingale g G (μ.restrict s) ∧
      StronglyMeasurable[G 0] (w 0) ∧ (∀ j < n, StronglyMeasurable[G j] (w (j+1))) ∧
      (∀ j ≤ n, {A : Set Ω | MeasurableSet[G j] A}.Finite ∧ (range (g j)).Finite ∧
        (∀ ω ∉ s, g j ω = 0 ∧ w j ω = 0) ∧ eLpNorm (w j) ∞ μ ≤ eLpNorm (v j) ∞ μ ∧
        eLpNorm (f j-g j) p μ < ε ∧ eLpNorm (scalarTransform v f j-scalarTransform w g j) p μ < ε) ∧
      (f 0 =ᵐ[μ] 0 → g 0 =ᵐ[μ] 0) := by sorry

/-- §3.2. A finite simple martingale on a divisible probability space admits a
filtration all of whose levels are divisible, on the same underlying space. -/
theorem simple_martingale_divisible_levels [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hdiv : ∀ A, MeasurableSet A → ∀ t ≤ μ A, ∃ B ⊆ A, MeasurableSet B ∧ μ B = t)
    (F : Filtration ℕ m) (n : ℕ) (f : ℕ → Ω → E) (hf : Martingale f F μ)
    (hs : ∀ j ≤ n, (range (f j)).Finite) :
    ∃ G : Filtration ℕ m, Martingale (fun j => f (min j n)) G μ ∧ ∀ j A,
      MeasurableSet[G j] A → ∀ t ≤ μ A, ∃ B ⊆ A, MeasurableSet[G j] B ∧ μ B = t := by sorry

/-- §3.2. Approximate a simple function while refining a specified dyadic algebra. -/
theorem simple_dyadic_refinement [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hdiv : ∀ A, MeasurableSet A → ∀ t ≤ μ A, ∃ B ⊆ A, MeasurableSet B ∧ μ B = t)
    (a : MeasurableSpace Ω) (ha : a ≤ m) (hdy : DyadicLevel (m := m) μ a)
    (f : Ω → E) (hf : StronglyMeasurable[m] f) (hs : (range f).Finite)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hfin : p ≠ ∞) (ε : ℝ≥0) (hε : 0 < ε) :
    ∃ H : MeasurableSpace Ω, a ≤ H ∧ H ≤ m ∧ DyadicLevel (m := m) μ H ∧ ∃ g : Ω → E,
      StronglyMeasurable[H] g ∧ (range g).Finite ∧ eLpNorm (f-g) p μ < ε := by sorry

/-- §3.2. Approximate a simple martingale by dyadic algebras inside the original levels. -/
theorem simple_martingale_dyadic_approximation [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Filtration ℕ m) (n : ℕ) (hdiv : ∀ j ≤ n, ∀ A, MeasurableSet[F j] A →
      ∀ t ≤ μ A, ∃ B ⊆ A, MeasurableSet[F j] B ∧ μ B = t) (f : ℕ → Ω → E)
    (hf : Martingale f F μ) (hs : ∀ j ≤ n, (range (f j)).Finite)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hfin : p ≠ ∞) (ε : ℝ≥0) (hε : 0 < ε) :
    ∃ (G : Filtration ℕ m) (g : ℕ → Ω → E), Martingale g G μ ∧
      (∀ j ≤ n, G j ≤ F j ∧ DyadicLevel μ (G j) ∧ (range (g j)).Finite ∧ eLpNorm (f j-g j) p μ < ε) ∧
      (f 0 =ᵐ[μ] 0 → g 0 =ᵐ[μ] 0) := by sorry

/-- §3.2. Sampling a finite binary martingale recovers a given dyadic martingale exactly. -/
theorem dyadic_martingale_binary_refinement [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Filtration ℕ m) (n : ℕ) (hdy : ∀ j ≤ n, DyadicLevel μ (F j))
    (f : ℕ → Ω → E) (hf : Martingale f F μ) :
    ∃ (N : ℕ) (g : ℕ → Ω → E) (t : Fin (n+1) → ℕ), BinaryModel μ univ N g ∧ Monotone t ∧
      t (Fin.last n) = N ∧ (∀ j : Fin (n+1), f j =ᵐ[μ] g (t j)) ∧
      ((∃ x : E, f 0 =ᵐ[μ] fun _ => x) → t 0 = 0) := by sorry

/-- §3.2. Approximate prescribed time levels on an atomless space within one binary model. -/
theorem paleyWalsh_approximation [CompleteSpace E] (μ : Measure Ω)
    (hdiv : ∀ s, MeasurableSet s → μ s < ∞ → ∀ t ≤ μ s,
      ∃ A ⊆ s, MeasurableSet A ∧ μ A = t)
    (hμ : μ ≠ 0) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    (n : ℕ) (p : ℝ≥0∞) (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f) (hL : ∀ k ≤ n, MemLp (f k) p μ)
    (ε : ℝ≥0) (hε : 0 < ε) :
    ∃ (s : Set Ω) (N : ℕ) (g : ℕ → Ω → E) (t : Fin (n+1) → ℕ),
      BinaryModel μ s N g ∧ StrictMono t ∧ t (Fin.last n) = N ∧
      (∀ k : Fin (n+1), eLpNorm (f k - g (t k)) p μ < ε) ∧
      (f 0 =ᵐ[μ] 0 → g 0 =ᵐ[μ] 0) := by sorry

/-- §3.2. Every smaller strong Doob constant fails on the full binary generations of
the standard Lebesgue interval filtration. -/
theorem exists_binary_doob_counterexample (p : ℝ) (hp : 1 < p) (C : ℝ≥0)
    (hC : (C : ℝ) < p/(p-1)) :
    ∃ (N : ℕ) (g : ℕ → unitInterval → ℝ),
      Martingale g TauCeti.unitInterval.dyadicFiltration volume ∧ MemLp (g (2^N)) (.ofReal p) volume ∧
      (C : ℝ≥0∞) * eLpNorm (g (2^N)) (.ofReal p) volume <
        eLpNorm (fun ω => ⨆ j : Fin (N+1), ‖g (2^(j : ℕ)) ω‖ₑ) (.ofReal p) volume := by sorry

/-- §3.3. A finite partition of the support at each time. Each refinement splits just
one atom. Atom masses can differ. -/
def OneSplitPartitions (s : Set Ω) (N : ℕ) (P : ℕ → Finset (Set Ω)) : Prop :=
  (∀ j ≤ N, (∀ A ∈ P j, MeasurableSet A ∧ A.Nonempty ∧ A ⊆ s) ∧
    ∀ ω ∈ s, ∃! A : Set Ω, A ∈ P j ∧ ω ∈ A) ∧
  ∀ j < N, (P (j+1)).card = (P j).card + 1 ∧ ∀ A ∈ P (j+1), ∃ B ∈ P j, A ⊆ B

/-- §3.3. Split one atom at a time, preserving the martingale and its transform at sampled times.
Each refined coefficient comes from the given multiplier. Normalize the finite support to mass one. -/
theorem exact_scalar_transform_refinement {𝕜 : Type*} [RCLike 𝕜] [NormedSpace 𝕜 E]
    [IsScalarTower ℝ 𝕜 E] [CompleteSpace E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : Filtration ℕ m) (n : ℕ) (hfin : ∀ j ≤ n, {A : Set Ω | MeasurableSet[F j] A}.Finite)
    (f : ℕ → Ω → E) (hf : Martingale f F μ) (v : ℕ → Ω → 𝕜)
    (hv0 : StronglyMeasurable[F 0] (v 0)) (hv : ∀ j < n, StronglyMeasurable[F j] (v (j+1))) :
    ∃ (N : ℕ) (P : ℕ → Finset (Set Ω)) (g : ℕ → Ω → E) (w : ℕ → Ω → 𝕜)
      (t : Fin (n+1) → ℕ), OneSplitPartitions univ N P ∧ Monotone t ∧ t (Fin.last n) = N ∧
      (∀ j ≤ N, ∀ A ∈ P j, (∃ x, ∀ᵐ ω ∂μ.restrict A, g j ω = x) ∧
        (∫ ω in A, g j ω ∂μ) = ∫ ω in A, g N ω ∂μ) ∧
      (∀ A ∈ P 0, ∃ c : 𝕜, (∃ k ≤ n, c ∈ range (v k)) ∧ ∀ᵐ ω ∂μ.restrict A, w 0 ω = c) ∧
      (∀ j < N, ∃ c : 𝕜, (∃ k ≤ n, c ∈ range (v k)) ∧ (w (j+1) = fun _ => c)) ∧
      (∀ j : Fin (n+1), f j =ᵐ[μ] g (t j) ∧ scalarTransform v f j =ᵐ[μ] scalarTransform w g (t j)) ∧
      (f 0 =ᵐ[μ] 0 → g 0 =ᵐ[μ] 0) ∧ ((∃ c : 𝕜, v 0 = fun _ => c) → (P 0).card = 1) := by sorry

/-- §3.3. Approximation on an incremental finite filtration preserves both the input
and its scalar transform. Original time levels may map to the same refined time. -/
theorem approximate_scalar_transform {𝕜 : Type*} [RCLike 𝕜] [NormedSpace 𝕜 E]
    [IsScalarTower ℝ 𝕜 E] [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (n : ℕ) (p : ℝ≥0∞) (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f) (hL : ∀ j ≤ n, MemLp (f j) p μ)
    (v : ℕ → Ω → 𝕜) (hv0 : StronglyMeasurable[F 0] (v 0))
    (hv : ∀ j < n, StronglyMeasurable[F j] (v (j+1)))
    (B : ℝ≥0) (hB : ∀ j ≤ n, eLpNorm (v j) ∞ μ ≤ B) (ε : ℝ≥0) (hε : 0 < ε) :
    ∃ (s : Set Ω) (N : ℕ) (P : ℕ → Finset (Set Ω)) (g : ℕ → Ω → E)
      (w : ℕ → Ω → 𝕜) (t : Fin (n+1) → ℕ),
      MeasurableSet[F 0] s ∧ μ s < ∞ ∧ OneSplitPartitions s N P ∧
      Monotone t ∧ t (Fin.last n) = N ∧
      (∀ j ≤ N, (∀ᵐ ω ∂μ, ω ∉ s → g j ω = 0 ∧ w j ω = 0) ∧
        eLpNorm (w j) ∞ μ ≤ B ∧ ∀ A ∈ P j,
          (∃ x, ∀ᵐ ω ∂μ.restrict A, g j ω = x) ∧
          (∫ ω in A, g j ω ∂μ) = ∫ ω in A, g N ω ∂μ) ∧
      (∀ A ∈ P 0, ∃ a : 𝕜, ∀ᵐ ω ∂μ.restrict A, w 0 ω = a) ∧
      (∀ j < N, ∃ a : 𝕜, ∀ᵐ ω ∂μ.restrict s, w (j+1) ω = a) ∧
      (∀ j : Fin (n+1), eLpNorm (f j - g (t j)) p μ < ε ∧
        eLpNorm (scalarTransform v f j - scalarTransform w g (t j)) p μ < ε) ∧
      (f 0 =ᵐ[μ] 0 → g 0 =ᵐ[μ] 0) ∧
      ((∃ a : 𝕜, v 0 =ᵐ[μ] fun _ => a) → (P 0).card ≤ 1) := by sorry

/-! ## Layer 4: Forward and backward convergence -/

/-- §4.1. Generated martingales for relatively integrable inputs and their norm limit. -/
theorem forward_conditional_limits [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (u g : Ω → E) (f : ℕ → Ω → E)
    (hf : ∀ n, RelativeExpectation μ (F n) u (f n))
    (hg : RelativeExpectation μ (⨆ n, F n) u g) :
    (∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atTop (𝓝 (g ω))) ∧
    ∀ p : ℝ≥0∞, 1 ≤ p → p ≠ ∞ → MemLp u p μ →
      Tendsto (fun n => eLpNorm (f n - g) p μ) atTop (𝓝 0) := by sorry

/-- §4.1. An Lᵖ limit generates the given martingale at every finite level. -/
theorem generated_by_Lp_limit [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hfinite : p ≠ ∞) (hL : ∀ n, MemLp (f n) p μ)
    (u : Ω → E) (hu : MemLp u p μ)
    (hlim : Tendsto (fun n => eLpNorm (f n - u) p μ) atTop (𝓝 0)) :
    ∀ i, RelativeExpectation μ (F i) u (f i) := by sorry

/-- §4.1. On a σ-finite tail, local backward conditioning and the finite Lᵖ limits
have the same terminal value, including p = 1. -/
theorem backward_sigmaFinite [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f) (u : Ω → E) (n : ℤ)
    (hu : RelativeExpectation μ (⨅ j, F j) (f n) u) :
    (∀ᵐ ω ∂μ, Tendsto (fun j => f j ω) atBot (𝓝 (u ω))) ∧
    ∀ p : ℝ≥0∞, 1 ≤ p → p ≠ ∞ → MemLp (f n) p μ →
      Tendsto (fun j => eLpNorm (f j - u) p μ) atBot (𝓝 0) := by sorry

/-- §4.1. Across both parts of the backward tail, the finite-Lᵖ limit is the tail
expectation on its σ-finite part and zero elsewhere. Norm convergence is global for p > 1. -/
theorem backward_Lp_limit [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hfinite : p ≠ ∞) (hL : ∀ n, MemLp (f n) p μ) :
    ∃ (s : Set Ω) (g : Ω → E), MeasurableSet[⨅ j, F j] s ∧ MemLp g p μ ∧
      (∀ A, MeasurableSet[⨅ j, F j] A → (μ.restrict sᶜ) A ≠ 0 → (μ.restrict sᶜ) A = ∞) ∧
      (∀ n, RelativeExpectation (μ.restrict s) (⨅ j, F j) (f n) g) ∧ g =ᵐ[μ.restrict sᶜ] 0 ∧
      (∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atBot (𝓝 (g ω))) ∧
      Tendsto (fun n => eLpNorm (f n - g) p (μ.restrict s)) atBot (𝓝 0) ∧
      (1 < p → Tendsto (fun n => eLpNorm (f n - g) p μ) atBot (𝓝 0)) := by sorry

/-- §4.1. When the levels have limits at both ends, their differences sum to the
difference of the limits over independently varying integer endpoints. -/
theorem tendsto_sum_Ioc_differences {G : Type*} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
    (x : ℤ → G) {l u : G} (hl : Tendsto x atBot (𝓝 l)) (hu : Tendsto x atTop (𝓝 u)) :
    Tendsto (fun t : ℤ × ℤ => ∑ j ∈ Finset.Ioc t.1 t.2, (x j - x (j - 1)))
      (atBot ×ˢ atTop) (𝓝 (u - l)) := by
  have telescope (a b : ℤ) (hab : a ≤ b) :
      ∑ j ∈ Finset.Ioc a b, (x j - x (j - 1)) = x b - x a := by
    induction b, hab using Int.leInduction with
    | base => simp
    | succ b hab ih =>
      have hi := Finset.insert_Ioc_right_eq_Ioc_succ hab
      rw [Order.succ_eq_add_one] at hi
      rw [← hi, Finset.sum_insert (by simp), ih]
      simp [sub_add_sub_cancel]
  apply ((hu.comp tendsto_snd).sub (hl.comp tendsto_fst)).congr'
  filter_upwards [tendsto_fst.eventually (eventually_le_atBot (0 : ℤ)),
    tendsto_snd.eventually (eventually_ge_atTop (0 : ℤ))] with t ha hb
  exact (telescope t.1 t.2 (ha.trans hb)).symm

/-- The circle average over rotations by multiples of 1/m, in the unit-interval coordinates. -/
def rotationAverage (m : ℕ) (u : ℝ → E) (t : ℝ) : E :=
  (m : ℝ)⁻¹ • ∑ j ∈ Finset.range m, u (Int.fract (t + j / (m : ℝ)))

/-- §4.1. Each finite rotation average is a contraction, including on L∞. -/
theorem rotationAverage_contraction (m : ℕ) (hm : 0 < m) (p : ℝ≥0∞) (hp : 1 ≤ p)
    (u : ℝ → E) (hu : MemLp u p (volume.restrict (Ico (0 : ℝ) 1))) :
    let ν := volume.restrict (Ico (0 : ℝ) 1)
    MemLp (rotationAverage m u) p ν ∧ eLpNorm (rotationAverage m u) p ν ≤ eLpNorm u p ν := by sorry

/-- §4.1. Rotation averages on the circle converge in every finite Lᵖ as their orders grow.
Successive divisibility also gives convergence almost everywhere. -/
theorem jessen [CompleteSpace E] (u : ℝ → E) (h : IntegrableOn u (Ico 0 1) volume)
    (denom : ℕ → ℕ) (hm : ∀ n, 0 < denom n) (hlim : Tendsto denom atTop atTop) :
    let ν := volume.restrict (Ico (0 : ℝ) 1)
    let mean := ∫ x, u x ∂ν
    ((∀ n, denom n ∣ denom (n+1)) → ∀ᵐ t ∂ν, Tendsto (fun n => rotationAverage (denom n) u t) atTop (𝓝 mean)) ∧
      ∀ p : ℝ≥0∞, 1 ≤ p → p ≠ ∞ → MemLp u p ν →
        Tendsto (fun n => eLpNorm (fun t => rotationAverage (denom n) u t - mean) p ν) atTop (𝓝 0) := by sorry

/-- Convergence in measure on each ambient measurable set of finite measure. -/
def ConvergesLocallyInMeasure {V : Type*} [PseudoMetricSpace V] (μ : Measure Ω)
    (f : ℕ → Ω → V) (g : Ω → V) : Prop :=
  ∀ s, MeasurableSet s → μ s < ∞ → TendstoInMeasure (μ.restrict s) f atTop g

/-- §4.2. Setwise limits on the terminal σ-algebra define a vector measure.
The dominating integral bounds its variation on every measurable set. -/
theorem martingale_limit_vectorMeasure [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (hgen : (⨆ n, F n) = m) (f : ℕ → Ω → E)
    (hf : Martingale f F μ) (hmax : (∫⁻ ω, ⨆ n, ‖f n ω‖ₑ ∂μ) < ∞) :
    ∃ v : VectorMeasure Ω E, v.variation ≪ μ ∧ ∀ A, MeasurableSet A →
      Tendsto (fun n => ∫ ω in A, f n ω ∂μ) atTop (𝓝 (v A)) ∧
        v.variation A ≤ ∫⁻ ω in A, ⨆ n, ‖f n ω‖ₑ ∂μ := by sorry

/-- §4.2. Scalar convergence locally in measure gives a terminal-measurable version
even for adapted sequences without a martingale assumption. -/
theorem scalar_limit_terminal_version [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (f : ℕ → Ω → E) (hf : StronglyAdapted F f)
    (g : Ω → E) (hg : AEStronglyMeasurable g μ)
    (hlim : ∀ l : E →L[ℝ] ℝ, ConvergesLocallyInMeasure μ (fun n ω => l (f n ω)) (fun ω => l (g ω))) :
    ∃ h : Ω → E, StronglyMeasurable[⨆ n, F n] h ∧ h =ᵐ[μ] g := by sorry

/-- §4.2. The convergence equivalences only need uniform local L¹ bounds at the first
conditioning level. The exceptional set in a scalar test may depend on the functional. -/
theorem itoNisio_local_equivalences [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f)
    (hlocal : ∀ s, MeasurableSet[F 0] s → μ s < ∞ → ∃ C : ℝ≥0,
      ∀ n, eLpNorm (f n) 1 (μ.restrict s) ≤ C)
    (g : Ω → E) (hg : AEStronglyMeasurable g μ) :
    let strong := ∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atTop (𝓝 (g ω))
    (strong ↔ ConvergesLocallyInMeasure μ f g) ∧
      (strong ↔ ∀ l : E →L[ℝ] ℝ, ∀ᵐ ω ∂μ,
        Tendsto (fun n => l (f n ω)) atTop (𝓝 (l (g ω)))) ∧
      (strong ↔ ∀ l : E →L[ℝ] ℝ,
        ConvergesLocallyInMeasure μ (fun n ω => l (f n ω)) (fun ω => l (g ω))) := by sorry

/-- §4.2. Scalar convergence locally in measure gives a.e. norm convergence for an Lᵖ-bounded
martingale. Each scalar test may have its own exceptional set. -/
theorem itoNisio_of_scalar_tests [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hL : ∃ C : ℝ≥0, ∀ n, eLpNorm (f n) p μ ≤ C)
    (g : Ω → E) (hg : AEStronglyMeasurable g μ)
    (hw : ∀ l : E →L[ℝ] ℝ, ConvergesLocallyInMeasure μ (fun n ω => l (f n ω)) (fun ω => l (g ω))) :
    (∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atTop (𝓝 (g ω))) ∧
      eLpNorm g p μ ≤ Filter.liminf (fun n => eLpNorm (f n) p μ) atTop := by sorry

/-- §4.3. On a given filtration, every bounded Lᵖ martingale converges in the stated sense.
At the L¹ norm endpoint the tests have uniformly small tails both in value and off finite sets. -/
def BoundedMartingalesConverge (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    (μ : Measure Ω) (F : Filtration ℕ m) (p : ℝ≥0∞) (inNorm : Bool) : Prop :=
  ∀ f : ℕ → Ω → X, MartingaleOnCover μ F f → (∃ C : ℝ≥0, ∀ n, eLpNorm (f n) p μ ≤ C) →
    (p = 1 → inNorm = true → ∀ ε : ℝ≥0, 0 < ε →
      (∃ K : ℝ≥0, ∀ n, (∫⁻ ω in {x | (K : ℝ≥0∞) < ‖f n x‖ₑ}, ‖f n ω‖ₑ ∂μ) ≤ ε) ∧
      ∃ s, MeasurableSet s ∧ μ s < ∞ ∧ ∀ n, (∫⁻ ω in sᶜ, ‖f n ω‖ₑ ∂μ) ≤ ε) →
    ∃ g : Ω → X, MemLp g p μ ∧
      if inNorm then Tendsto (fun n => eLpNorm (f n - g) p μ) atTop (𝓝 0)
      else ∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atTop (𝓝 (g ω))

/-- §4.3. Each exponent and each convergence test characterizes the interval density property,
both on arbitrary σ-finite filtrations and on the fixed Lebesgue dyadic filtration.
The left side is the interval condition in `TauCeti.hasRNP_def`, written using variation and density. -/
theorem rnp_iff_bounded_martingale_convergence [CompleteSpace E] (p : ℝ≥0∞) (hp : 1 ≤ p)
    (hp' : p ≠ ∞) (inNorm : Bool) :
    let intervalMeasure := volume.restrict (Icc (0 : ℝ) 1)
    let density := ∀ v : VectorMeasure ℝ E, v.variation univ < ∞ → v.variation ≪ intervalMeasure →
      ∃ g : ℝ → E, Integrable g intervalMeasure ∧ v = intervalMeasure.withDensityᵥ g
    (density ↔ (∀ (S : Type u) [a : MeasurableSpace S] (ν : Measure S) (F : Filtration ℕ a)
      [SigmaFiniteFiltration ν F], BoundedMartingalesConverge E ν F p inNorm)) ∧
    (density ↔ BoundedMartingalesConverge E volume TauCeti.unitInterval.dyadicFiltration p inNorm) := by sorry

/-! ## Layer 5: Gundy and Davis decompositions -/

/-- §5.1. Three martingales, including the split of the backward limit at the threshold. -/
theorem gundy_decomposition [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : Martingale f F μ)
    (u : Ω → E) (hu : ∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atBot (𝓝 (u ω)))
    (a : ℝ≥0) (ha : 0 < a) :
    ∃ g b h : ℤ → Ω → E, Martingale g F μ ∧ Martingale b F μ ∧ Martingale h F μ ∧
      (∀ n, f n =ᵐ[μ] g n + b n + h n) ∧
      (∀ᵐ ω ∂μ, Tendsto (fun n => g n ω) atBot (𝓝 (if ‖u ω‖ < a then u ω else 0)) ∧
        Tendsto (fun n => b n ω) atBot (𝓝 (if ‖u ω‖ < a then 0 else u ω)) ∧
        Tendsto (fun n => h n ω) atBot (𝓝 0)) ∧
      ∀ n, eLpNorm (g n) ∞ μ ≤ 2 * (a : ℝ≥0∞) ∧ eLpNorm (g n) 1 μ ≤ 4 * eLpNorm (f n) 1 μ ∧
        (a : ℝ≥0∞) * μ {ω | 0 < runningMax b n ω} ≤ 3 * eLpNorm (f n) 1 μ ∧
        (∑' j : {k : ℤ // k ≤ n}, eLpNorm (diff h j) 1 μ) ≤ 4 * eLpNorm (f n) 1 μ := by sorry

/-- §5.2. The same Davis decomposition works at every admissible exponent.
The predictable majorant is twice the preceding running maximum. -/
theorem davis_decomposition [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f)
    (u : Ω → E) (hu : ∀ᵐ ω ∂μ, Tendsto (fun n => f n ω) atBot (𝓝 (u ω)))
    (hL : ∃ p₀ : ℝ, 1 ≤ p₀ ∧ ∀ n, eLpNorm (runningMax f n) (.ofReal p₀) μ < ∞) :
    let v := fun (n : ℤ) (ω : Ω) => 2 * (runningMax f (n-1) ω).toReal
    ∃ g h : ℤ → Ω → E, MartingaleOnCover μ F g ∧ MartingaleOnCover μ F h ∧
      (∀ n, f n =ᵐ[μ] g n + h n) ∧
      (∀ j, f j =ᵐ[μ] f (j-1) → g j =ᵐ[μ] g (j-1) ∧ h j =ᵐ[μ] h (j-1)) ∧
      (∀ᵐ ω ∂μ, Tendsto (fun n => g n ω) atBot (𝓝 0) ∧
        Tendsto (fun n => h n ω) atBot (𝓝 (u ω))) ∧
      ∀ n, StronglyMeasurable[F (n-1)] (v n) ∧ (∀ᵐ ω ∂μ, ‖diff g n ω‖ ≤ v n ω) ∧
        ∀ p : ℝ, 1 ≤ p →
          eLpNorm (fun ω => ‖u ω‖ₑ + ∑' j : {k : ℤ // k ≤ n}, ‖diff h j ω‖ₑ) (.ofReal p) μ ≤
            ENNReal.ofReal (p+1) * eLpNorm (runningMax f n) (.ofReal p) μ ∧
          eLpNorm (fun ω => max (runningMax g n ω) (runningMax v n ω)) (.ofReal p) μ ≤
            ENNReal.ofReal (p+2) * eLpNorm (runningMax f n) (.ofReal p) μ := by sorry

/-- §5.2. Any jump factor below two forces arbitrarily large expected variation on a
finite martingale with all levels of norm one. The fibre is the fixed real ℓ¹ space. -/
theorem davis_jump_factor_sharp (c A : ℝ≥0) (hc : c < 2) :
    let X := lp (fun _ : ℕ => ℝ) 1
    ∃ (N n : ℕ) (μ : Measure (Fin N)) (F : Filtration ℕ (inferInstance : MeasurableSpace (Fin N)))
      (f : ℕ → Fin N → X),
        IsProbabilityMeasure μ ∧ Martingale f F μ ∧ (∀ j ≤ n, ∀ ω, ‖f j ω‖ = 1) ∧
        ∀ g h : ℕ → Fin N → X, (∀ j ≤ n, f j =ᵐ[μ] g j + h j) →
          (∀ j < n, ∀ᵐ ω ∂μ, ‖g (j+1) ω - g j ω‖ ≤ (c : ℝ)) →
          (A : ℝ≥0∞) < ∫⁻ ω, ∑ j ∈ Finset.range n, ‖h (j+1) ω - h j ω‖ₑ ∂μ := by sorry

/-! ## Layer 6: Operator-valued martingale transforms -/

/-- §6.1. On a splitting set the test difference is measurable for the finer sigma algebra. -/
theorem exists_difference_on_split (μ : Measure Ω) (a b : MeasurableSpace Ω)
    (hab : a ≤ b) (hbm : b ≤ m) [SigmaFinite (μ.trim (hab.trans hbm))]
    (F G : Set Ω) (hF : MeasurableSet[a] F) (hG : MeasurableSet[b] G) (hGF : G ⊆ F)
    (hsplit : ¬ ∃ A, MeasurableSet[a] A ∧ A =ᵐ[μ] G)
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ A ⊆ F, MeasurableSet[a] A ∧ μ A < ∞ ∧ ∃ d : Ω → ℝ,
      StronglyMeasurable[b] d ∧ MemLp d ∞ μ ∧ Integrable d μ ∧
      (∀ᵐ ω ∂μ, ω ∉ A → d ω = 0) ∧ ¬ (d =ᵐ[μ] 0) ∧ μ[d | a] =ᵐ[μ] 0 ∧
      ∀ p : ℝ, 1 ≤ p → eLpNorm d (.ofReal p) μ ≤
        ENNReal.ofReal ((2 : ℝ) ^ (1 / p) + δ) * weakNorm (m := m) μ p d := by sorry

/-- §6.1. Parseval for a two-sided Hilbert-valued martingale, including its backward limit.
The forward limit is the projection onto the terminal σ-algebra for a generated martingale. -/
theorem martingale_difference_parseval {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H]
    [InnerProductSpace 𝕜 H] [NormedSpace ℝ H] [IsScalarTower ℝ 𝕜 H] [CompleteSpace H]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (f : ℤ → Ω → H) (hf : MartingaleOnCover μ F f) (hL : ∀ j, MemLp (f j) 2 μ)
    (l u : Ω → H) (hl : MemLp l 2 μ) (hu : MemLp u 2 μ)
    (hleft : Tendsto (fun j => eLpNorm (f j-l) 2 μ) atBot (𝓝 0))
    (hright : Tendsto (fun j => eLpNorm (f j-u) 2 μ) atTop (𝓝 0)) :
    (∀ i j : ℤ, i ≠ j → (∫ ω, inner 𝕜 (diff f i ω) (diff f j ω) ∂μ) = 0) ∧
      eLpNorm u 2 μ ^ 2 = eLpNorm l 2 μ ^ 2 + ∑' j : ℤ, eLpNorm (diff f j) 2 μ ^ 2 := by sorry

/-- §6.1. Pull a random operator through relative conditional expectation.
The essential bound is tested on each fixed vector, allowing a different null set per vector. -/
theorem relativeExpectation_operator [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (a : MeasurableSpace Ω) (v : Ω → E →L[ℝ] Y) (hv : ∀ x, StronglyMeasurable[a] (fun ω => v ω x))
    (C : ℝ≥0) (hC : ∀ x, eLpNorm (fun ω => v ω x) ∞ μ ≤ (C : ℝ≥0∞) * ‖x‖ₑ)
    (f g : Ω → E) (hf : RelativeExpectation (m := m) μ a f g) :
    RelativeExpectation (m := m) μ a (fun ω => v ω (f ω)) (fun ω => v ω (g ω)) := by sorry

/-- §6.1. A fixed sequence of real-linear multipliers also covers complex-linear ones by
restriction of scalars. Each level has its own essential bound before extrapolation. -/
def PredictableField (μ : Measure Ω) (F : Filtration ℤ m)
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) : Prop :=
  (∀ x, StronglyMeasurable[⨅ k, F k] (fun ω => z ω x)) ∧
  (∀ k x, StronglyMeasurable[F (k-1)] (fun ω => v k ω x)) ∧
  (∃ C : ℝ≥0, ∀ x, eLpNorm (fun ω => z ω x) ∞ μ ≤ (C : ℝ≥0∞) * ‖x‖ₑ) ∧
  ∀ k, ∃ C : ℝ≥0, ∀ x, eLpNorm (fun ω => v k ω x) ∞ μ ≤ (C : ℝ≥0∞) * ‖x‖ₑ

/-- §6.1. A process with a finite interval of differences and a terminal Lᵖ level. -/
def FiniteTest [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m) (p : ℝ) (a b : ℤ)
    (f : ℤ → Ω → E) : Prop :=
  a ≤ b ∧ MartingaleOnCover μ F f ∧ MemLp (f b) (.ofReal p) μ ∧
    (∀ j ≤ a, f j =ᵐ[μ] f a) ∧ (∀ j, b ≤ j → f j =ᵐ[μ] f b)

/-- One finite transform with the initial level and its separate coefficient. -/
def transformAt (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y)
    (a n : ℤ) (f : ℤ → Ω → E) (ω : Ω) : Y :=
  z ω (f a ω) + ∑ j ∈ Finset.Ioc a n, v j ω (diff f j ω)

/-- §6.1. Scalar pairing with the pointwise adjoints on finite tests, including both
dual endpoint pairs. Predictability on vectors suffices for the scalar integrals. -/
theorem transform_adjoint_pairing [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (a b : ℤ) (hab : a ≤ b)
    (f : ℤ → Ω → E) (g : ℤ → Ω → (Y →L[ℝ] ℝ)) (hf : MartingaleOnCover μ F f)
    (hg : MartingaleOnCover μ F g)
    (hflat : ∀ j ≤ a, f j =ᵐ[μ] f a ∧ g j =ᵐ[μ] g a)
    (p q : ℝ≥0∞) (hp : 1 ≤ p) (hq : 1 ≤ q) (hpq : p⁻¹ + q⁻¹ = 1)
    (hfp : MemLp (f b) p μ) (hgq : MemLp (g b) q μ) :
    let dual := fun (A : E →L[ℝ] Y) => (ContinuousLinearMap.compL ℝ E Y ℝ).flip A
    ∫ ω, g b ω (transformAt z v a b f ω) ∂μ =
      ∫ ω, transformAt (fun x => dual (z x)) (fun j x => dual (v j x)) a b g ω (f b ω) ∂μ := by sorry

/-- §6.1. A fixed representative vanishes on nonsplitting past sets and on the purely
infinite tail. Every finite-test bound controls all evaluations of that representative. -/
theorem normalize_transform_coefficients [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (z : Ω → E →L[ℝ] Y)
    (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v) :
    ∃ (z' : Ω → E →L[ℝ] Y) (v' : ℤ → Ω → E →L[ℝ] Y), PredictableField μ F z' v' ∧
      (∀ a b f, ∀ p : ℝ, 1 ≤ p → FiniteTest μ F p a b f →
        transformAt z' v' a b f =ᵐ[μ] transformAt z v a b f) ∧
      (∀ j A, MeasurableSet[F (j-1)] A →
        (∀ B ⊆ A, MeasurableSet[F j] B → ∃ D, MeasurableSet[F (j-1)] D ∧ D =ᵐ[μ] B) →
        ∀ x, ∀ᵐ ω ∂μ.restrict A, v' j ω x = 0) ∧
      (∀ A, MeasurableSet[⨅ j, F j] A →
        (∀ B ⊆ A, MeasurableSet[⨅ j, F j] B → μ B ≠ ∞ → μ B = 0) →
        ∀ x, ∀ᵐ ω ∂μ.restrict A, z' ω x = 0) ∧
      ∀ (p : ℝ) (hp : 1 ≤ p) (K : ℝ≥0) (weak : Bool),
        (∀ a b f, FiniteTest μ F p a b f →
          (if weak then weakNorm μ p (transformAt z v a b f) else eLpNorm (transformAt z v a b f) (.ofReal p) μ)
            ≤ (K : ℝ≥0∞) * eLpNorm (runningMax f b) (.ofReal p) μ) →
        let L := (if weak then ENNReal.ofReal ((2 : ℝ)^(1/p)) else 1) * K
        ∀ x, eLpNorm (fun ω => z' ω x) ∞ μ ≤ L * ‖x‖ₑ ∧
          ∀ j, eLpNorm (fun ω => v' j ω x) ∞ μ ≤ L * ‖x‖ₑ := by sorry

/-- Conditional distribution of a transform started at a deterministic time.
The terminal differences omit its value at the starting time. -/
def StartedDistributionBound [CompleteSpace E] (μ : Measure Ω) (F : Filtration ℤ m)
    (v : ℤ → Ω → E →L[ℝ] Y) (α η : ℝ≥0∞) : Prop :=
  ∀ (k b : ℤ), k ≤ b → ∀ f : ℤ → Ω → E, MartingaleOnCover μ F f →
    ∀ A, MeasurableSet[F k] A → μ A < ∞ →
      μ (A ∩ {ω | α * eLpNorm (f b - f k) ∞ μ <
        ‖∑ j ∈ Finset.Ioc k b, v j ω (diff f j ω)‖ₑ}) ≤ η * μ A

/-- §6.2. Localizing a weak Hardy bound to a conditioning set gives the started test. -/
theorem started_distribution_of_weak [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (z : Ω → E →L[ℝ] Y)
    (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v) (q : ℝ) (hq : 1 ≤ q) (K α : ℝ≥0)
    (hα : 0 < α) (hw : ∀ a b f, FiniteTest μ F q a b f →
      weakNorm μ q (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (runningMax f b) (.ofReal q) μ) :
    StartedDistributionBound μ F v α (((K : ℝ≥0∞) / α) ^ q) := by sorry

/-- §6.2. The good-λ estimate uses a predictable jump majorant. At the initial
crossing the level is bounded by the tail multiplier applied to the initial value. -/
theorem goodLambda_transform [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω) (F : Filtration ℤ m)
    [SigmaFiniteFiltration μ F] (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y)
    (hv : PredictableField μ F z v) (L α η θ δ t : ℝ≥0)
    (hL : ∀ x, eLpNorm (fun ω => z ω x) ∞ μ ≤ (L : ℝ≥0∞)*‖x‖ₑ ∧
      ∀ j, eLpNorm (fun ω => v j ω x) ∞ μ ≤ (L : ℝ≥0∞)*‖x‖ₑ)
    (hα : 0 < α) (hη : 0 < η) (hθ : 1 < θ) (hδ : 0 < δ) (ht : 0 < t)
    (hscale : δ * (3*α + L) ≤ θ-1) (hd : StartedDistributionBound μ F v α η)
    (a b : ℤ) (hab : a ≤ b) (f : ℤ → Ω → E) (hf : MartingaleOnCover μ F f)
    (w : ℤ → Ω → ℝ≥0) (hw : ∀ j, StronglyMeasurable[F (j-1)] (w j))
    (hmaj : ∀ j ∈ Finset.Ioc a b, ∀ᵐ ω ∂μ, ‖diff f j ω‖ₑ ≤ w j ω) :
    let M := runningMax (fun j => transformAt z v a j f) b
    let B := fun ω => max (runningMax f b ω) (⨆ j ∈ Finset.Ioc a b, (w j ω : ℝ≥0∞))
    μ {ω | (θ * t : ℝ≥0∞) < M ω ∧ B ω ≤ (δ*t : ℝ≥0∞)} ≤
      (η : ℝ≥0∞) * μ {ω | (t : ℝ≥0∞) < M ω} := by sorry

/-- §6.2. Integrating the good-λ bound gives the maximal estimate with a predictable majorant. -/
theorem maximal_transform_with_majorant [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (z : Ω → E →L[ℝ] Y)
    (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v) (q p : ℝ) (hq : 1 ≤ q)
    (hp : 1 ≤ p) (K : ℝ≥0) (hw : ∀ a b f, FiniteTest μ F q a b f →
      weakNorm μ q (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (runningMax f b) (.ofReal q) μ)
    (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F p a b f) (w : ℤ → Ω → ℝ≥0)
    (hw' : ∀ j, StronglyMeasurable[F (j-1)] (w j))
    (hmaj : ∀ j ∈ Finset.Ioc a b, ∀ᵐ ω ∂μ, ‖diff f j ω‖ₑ ≤ w j ω) :
    eLpNorm (runningMax (fun j => transformAt z v a j f) b) (.ofReal p) μ ≤
      ENNReal.ofReal ((2 : ℝ) ^ (1/p + 1/q) * (3 * Real.exp 1 + 1) * (1+p/q)) * K * eLpNorm (fun ω =>
        max (runningMax f b ω) (⨆ j ∈ Finset.Ioc a b, (w j ω : ℝ≥0∞))) (.ofReal p) μ := by sorry

/-- §6.2. The terminal transform satisfies the weak L¹ estimate with factor 36. -/
theorem terminal_transform_weak_one [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (q : ℝ) (hq : 1 < q) (K : ℝ≥0)
    (hw : ∀ a b f, FiniteTest μ F q a b f →
      weakNorm μ q (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (f b) (.ofReal q) μ)
    (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F 1 a b f) :
    weakNorm μ 1 (transformAt z v a b f) ≤ 36 * K * eLpNorm (f b) 1 μ := by sorry

/-- §6.2. Maximal conditional moments, using nonnegative conditional expectation on σ-finite levels. -/
def conditionalMaxPower (μ : Measure Ω) (F : Filtration ℤ m) (δ : ℝ) (g : Ω → E)
    (ω : Ω) : ℝ≥0∞ :=
  ⨆ j : ℤ, (condLExp (F j) μ (fun x => ‖g x‖ₑ ^ δ) ω) ^ (1/δ)

/-- §6.2. Pointwise control of maximal truncations by conditional moments. -/
theorem cotlar_transform [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y)
    (hv : PredictableField μ F z v) (K : ℝ≥0)
    (hw : ∀ a b f, FiniteTest μ F 1 a b f →
      weakNorm μ 1 (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (f b) 1 μ)
    (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F 1 a b f)
    (δ : ℝ) (hδ : 0 < δ) (hδ' : δ < 1) :
    ∀ᵐ ω ∂μ, runningMax (fun j => transformAt z v a j f) b ω ≤
      (2 : ℝ≥0∞) ^ (1/δ-1) * conditionalMaxPower μ F δ (transformAt z v a b f) ω +
      ENNReal.ofReal ((2/(1-δ)) ^ (1/δ)) * K * conditionalMaxPower μ F 1 (f b) ω := by sorry

/-- §6.3. A single terminal weak bound on Hardy tests controls maximal truncations at
every finite exponent including the Hardy endpoint. The coefficient sequence is fixed. -/
theorem extrapolate_maximal_transform [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (q : ℝ) (hq : 1 ≤ q) (K : ℝ≥0)
    (hw : ∀ a b f, FiniteTest μ F q a b f →
      weakNorm μ q (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (runningMax f b) (.ofReal q) μ)
    (p : ℝ) (hp : 1 ≤ p) (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F p a b f) :
    eLpNorm (runningMax (fun j => transformAt z v a j f) b) (.ofReal p) μ ≤
      ENNReal.ofReal (113 * (1+p/q) * p) * K * eLpNorm (runningMax f b) (.ofReal p) μ := by sorry

/-- §6.3. Weak L¹ for the maximal truncation from a weak Lᑫ terminal bound on Lᑫ tests. -/
theorem maximal_transform_weak_one [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (q : ℝ) (hq : 1 ≤ q) (K : ℝ≥0)
    (hw : ∀ a b f, FiniteTest μ F q a b f →
      weakNorm μ q (transformAt z v a b f) ≤ (K : ℝ≥0∞) * eLpNorm (f b) (.ofReal q) μ)
    (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F 1 a b f) :
    weakNorm μ 1 (runningMax (fun j => transformAt z v a j f) b) ≤
      (if q = 1 then 48 else 1728) * K * eLpNorm (f b) 1 μ := by sorry

/-- §6.3. A strong terminal bound at one interior exponent controls a second.
The better binary estimate uses atom-average representatives for the adjoints. -/
theorem compare_strong_transform [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (p q : ℝ) (hp : 1 < p) (hq : 1 < q) (K : ℝ≥0)
    (hK : ∀ a b f, FiniteTest μ F q a b f →
      eLpNorm (transformAt z v a b f) (.ofReal q) μ ≤ (K : ℝ≥0∞) * eLpNorm (f b) (.ofReal q) μ)
    (a b : ℤ) (f : ℤ → Ω → E) (hf : FiniteTest μ F p a b f) :
    let bound := fun (c : ℝ) => eLpNorm (transformAt z v a b f) (.ofReal p) μ ≤
      ENNReal.ofReal c * K * eLpNorm (f b) (.ofReal p) μ
    ((∃ (z' : Ω → (Y →L[ℝ] ℝ) →L[ℝ] (E →L[ℝ] ℝ))
        (v' : ℤ → Ω → (Y →L[ℝ] ℝ) →L[ℝ] (E →L[ℝ] ℝ)), PredictableField μ F z' v' ∧
        (∀ ω l x, z' ω l x = l (z ω x)) ∧ (∀ j ω l x, v' j ω l x = l (v j ω x))) →
      bound (226*p*(p/(p-1)))) ∧
    (IsProbabilityMeasure μ → BinaryFiltrationThrough μ F b →
      bound (8 * (3 * Real.exp 1 + 1) * (p/q + (p/(p-1))/(q/(q-1))))) := by sorry

/-- §6.3. Extend a transform from finite tests to ordered two-ended intervals of a
generated martingale. At L¹ only pointwise convergence is asserted. -/
theorem transform_ordered_limits [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F]
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (K : ℝ≥0) (hw : ∀ a b f, FiniteTest μ F 1 a b f →
      weakNorm μ 1 (runningMax (fun j => transformAt z v a j f) b) ≤
        (K : ℝ≥0∞) * eLpNorm (f b) 1 μ)
    (p : ℝ) (hp : 1 ≤ p) (u : Ω → E) (hu : MemLp u (.ofReal p) μ)
    (f : ℤ → Ω → E) (hf : ∀ j, RelativeExpectation μ (F j) u (f j))
    (b : Ω → E) (hb : ∀ᵐ ω ∂μ, Tendsto (fun j => f j ω) atBot (𝓝 (b ω))) :
    let trunc := fun (t : ℤ × ℤ) (ω : Ω) =>
      z ω (b ω) + ∑ j ∈ Finset.Ioc t.1 t.2, v j ω (diff f j ω)
    let intervals : Filter (ℤ × ℤ) := (atBot : Filter ℤ) ×ˢ (atTop : Filter ℤ)
    ∃ g : Ω → Y, AEStronglyMeasurable g μ ∧
      (∀ᵐ ω ∂μ, Tendsto (fun t => trunc t ω) intervals (𝓝 (g ω))) ∧
      (1 < p → MemLp g (.ofReal p) μ ∧
        Tendsto (fun t => eLpNorm (trunc t - g) (.ofReal p) μ) intervals (𝓝 0)) := by sorry

/-- §6.3. For a generating filtration the bounded transform has a unique extension to Lᵖ.
It keeps the finite-test norm bound and agrees with the ordered limit on every input. -/
theorem transform_Lp_extension [CompleteSpace E] [CompleteSpace Y]
    (μ : Measure Ω) (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (hgen : (⨆ i, F i) = m)
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : 1 < p) (hfinite : p ≠ ∞) (K : ℝ≥0)
    (hK : ∀ a b f, FiniteTest μ F p.toReal a b f →
      eLpNorm (transformAt z v a b f) p μ ≤ (K : ℝ≥0∞) * eLpNorm (f b) p μ) :
    let agrees := fun (T : Lp E p μ →L[ℝ] Lp Y p μ) =>
      ∀ a b f, FiniteTest μ F p.toReal a b f → ∀ u : Lp E p μ,
        (⇑u) =ᵐ[μ] f b → (⇑(T u)) =ᵐ[μ] transformAt z v a b f
    ∃ T : Lp E p μ →L[ℝ] Lp Y p μ, agrees T ∧ (∀ S, agrees S → S = T) ∧
      ‖T‖ₑ ≤ (K : ℝ≥0∞) ∧ ∀ (u : Lp E p μ) (f : ℤ → Ω → E),
        (∀ j, RelativeExpectation μ (F j) (⇑u) (f j)) →
        ∀ b : Ω → E, (∀ᵐ ω ∂μ, Tendsto (fun j => f j ω) atBot (𝓝 (b ω))) →
          Tendsto (fun t : ℤ × ℤ => eLpNorm
            (fun ω => (z ω (b ω) + ∑ j ∈ Finset.Ioc t.1 t.2, v j ω (diff f j ω)) - T u ω) p μ)
            (atBot ×ˢ atTop) (𝓝 0) := by sorry

/-- §6.3. The lower truncations determine the transformed path. Its forward limit is
the terminal transform. Both outputs are unique up to almost-everywhere equality. -/
def IsTransformPath (μ : Measure Ω) (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y)
    (f : ℤ → Ω → E) (g : ℤ → Ω → Y) (t : Ω → Y) : Prop :=
  (∀ j, AEStronglyMeasurable (g j) μ) ∧ AEStronglyMeasurable t μ ∧
    ∀ᵐ ω ∂μ, ∃ l : E, Tendsto (fun j => f j ω) atBot (𝓝 l) ∧
      (∀ j, Tendsto (fun a => z ω l + ∑ k ∈ Finset.Ioc a j, v k ω (diff f k ω))
        atBot (𝓝 (g j ω))) ∧ Tendsto (fun j => g j ω) atTop (𝓝 (t ω))

/-- §6.3. For a fixed field on a generating filtration the four bounds are equivalent.
The strong H¹ endpoint tests inputs with integrable maximal function. The weak L¹
endpoint tests every integrable input. -/
theorem transform_boundedness_iff [CompleteSpace E] [CompleteSpace Y] (μ : Measure Ω)
    (F : Filtration ℤ m) [SigmaFiniteFiltration μ F] (hgen : (⨆ i, F i) = m)
    (z : Ω → E →L[ℝ] Y) (v : ℤ → Ω → E →L[ℝ] Y) (hv : PredictableField μ F z v) :
    let bound := fun (p : ℝ) (input : (Ω → E) → (ℤ → Ω → E) → ℝ≥0∞)
        (output : (Ω → Y) → (ℤ → Ω → Y) → ℝ≥0∞) =>
      ∃ K : ℝ≥0, ∀ u : Ω → E, MemLp u (.ofReal p) μ → ∀ f : ℤ → Ω → E,
        (∀ j, RelativeExpectation μ (F j) u (f j)) → input u f < ∞ →
        ∃ (g : ℤ → Ω → Y) (t : Ω → Y), IsTransformPath μ z v f g t ∧
          output t g ≤ (K : ℝ≥0∞) * input u f
    let hardy := fun (p : ℝ) (_ : Ω → E) (f : ℤ → Ω → E) =>
      eLpNorm (fun ω => ⨆ j : ℤ, ‖f j ω‖ₑ) (.ofReal p) μ
    let terminal := fun (p : ℝ) (u : Ω → E) (_ : ℤ → Ω → E) => eLpNorm u (.ofReal p) μ
    let maximal := fun (p : ℝ) (_ : Ω → Y) (g : ℤ → Ω → Y) =>
      eLpNorm (fun ω => ⨆ j : ℤ, ‖g j ω‖ₑ) (.ofReal p) μ
    let weakHardy := ∃ q : ℝ, 1 ≤ q ∧ bound q (hardy q) (fun t _ => weakNorm μ q t)
    (weakHardy ↔ ∀ p : ℝ, 1 < p → bound p (terminal p) (maximal p)) ∧
      (weakHardy ↔ bound 1 (hardy 1) (maximal 1)) ∧
      (weakHardy ↔ bound 1 (terminal 1) (fun _ g => weakNorm μ 1 (fun ω => ⨆ j : ℤ, ‖g j ω‖ₑ))) := by sorry

/-! ## Layer 7: Martingale type, cotype and the Rademacher maximal function -/

/-- §7.1. The initial value is a separate entry of the pointwise jump norm. -/
def jumpNorm (f : ℕ → Ω → E) (N : ℕ) (s : ℝ) (ω : Ω) : ℝ≥0∞ :=
  (‖f 0 ω‖ₑ ^ s + ∑ j ∈ Finset.range N, ‖f (j+1) ω - f j ω‖ₑ ^ s) ^ (1/s)

/-- Uniform test on finite probability spaces. Approximation by finite filtrations gives the
same constants on sigma-finite filtrations. -/
def TypeBound (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X] (t r : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (S : Type) [Fintype S] [a : MeasurableSpace S] (ν : Measure S) [IsProbabilityMeasure ν]
    (F : Filtration ℕ a) (f : ℕ → S → X), Martingale f F ν → ∀ n : ℕ,
    eLpNorm (f n) (.ofReal r) ν ≤ (C : ℝ≥0∞) * eLpNorm (jumpNorm f n t) (.ofReal r) ν

/-- §7.1. The reverse jump inequality on finite probability spaces. -/
def CotypeBound (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X] (q r : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (S : Type) [Fintype S] [a : MeasurableSpace S] (ν : Measure S) [IsProbabilityMeasure ν]
    (F : Filtration ℕ a) (f : ℕ → S → X), Martingale f F ν → ∀ n : ℕ,
    eLpNorm (jumpNorm f n q) (.ofReal r) ν ≤ (C : ℝ≥0∞) * eLpNorm (f n) (.ofReal r) ν

/-- §7.1. Finite probability tests preserve each admissible bound for general σ-finite
filtrations, including when the terminal values are outside global L¹. -/
theorem type_cotype_finite_tests [CompleteSpace E] (s r : ℝ) (hs : 1 ≤ s) (hr : 1 ≤ r) (C : ℝ≥0) :
    let general := fun (cotype : Bool) =>
      ∀ (S : Type u) [a : MeasurableSpace S] (ν : Measure S) (F : Filtration ℕ a)
        [SigmaFiniteFiltration ν F] (n : ℕ) (f : ℕ → S → E), MartingaleOnCover ν F f →
        (∀ j ≤ n, MemLp (f j) (.ofReal r) ν) →
        let terminal := eLpNorm (f n) (.ofReal r) ν
        let jumps := eLpNorm (jumpNorm f n s) (.ofReal r) ν
        if cotype then jumps ≤ (C : ℝ≥0∞) * terminal else terminal ≤ (C : ℝ≥0∞) * jumps
    (TypeBound E s r C ↔ general false) ∧ (CotypeBound E s r C ↔ general true) := by sorry

/-- §7.1. The coordinatewise conditional differences give a projection on Bochner sequence spaces.
Jensen and dual Doob give the first bound, and duality gives the second. -/
theorem conditional_difference_projection (s r : ℝ≥0∞) [Fact (1 ≤ s)] [Fact (1 ≤ r)]
    (hs : s ≠ ∞) (hr : r ≠ ∞) (h : s = 1 ∨ 1 < r) :
    let K := if s ≤ r then 2 * (r / s) ^ (1 / s.toReal)
      else 2 * (r.conjExponent / s.conjExponent) ^ (1 / s.conjExponent.toReal)
    ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
      (S : Type*) [a : MeasurableSpace S] (ν : Measure S) (F : Filtration ℕ a) [SigmaFiniteFiltration ν F],
      ∃ P : Lp (lp (fun _ : ℕ => X) s) r ν →L[ℝ] Lp (lp (fun _ : ℕ => X) s) r ν,
        ‖P‖ₑ ≤ K ∧ (∀ u, P (P u) = P u) ∧ ∀ u : Lp (lp (fun _ : ℕ => X) s) r ν,
          (∃ h, RelativeExpectation ν (F 0) (fun ω => (u ω) 0) h ∧
            (fun ω => (P u ω) 0) =ᵐ[ν] h) ∧
          ∀ j : ℕ, ∃ h g, RelativeExpectation ν (F (j+1)) (fun ω => (u ω) (j+1)) h ∧
            RelativeExpectation ν (F j) (fun ω => (u ω) (j+1)) g ∧
            (fun ω => (P u ω) (j+1)) =ᵐ[ν] fun ω => h ω - g ω := by sorry

/-- §7.1. Finite tests with ℓ¹ fibres rule out every projection bound below 2r.
The zeroth input coordinate is zero and u j occupies coordinate j+1. -/
theorem conditional_difference_projection_l1_sharp (r : ℝ≥0∞) (hr : 1 ≤ r) (hr' : r ≠ ∞)
    (C : ℝ≥0) (hC : (C : ℝ≥0∞) < 2*r) :
    ∃ (N k : ℕ) (μ : Measure (Fin N)) (F : Filtration ℕ (inferInstance : MeasurableSpace (Fin N)))
      (u : Fin k → Fin N → lp (fun _ : ℕ => ℝ) 1), IsProbabilityMeasure μ ∧
        (C : ℝ≥0∞) * eLpNorm (fun ω => ∑ j, ‖u j ω‖ₑ) r μ <
          eLpNorm (fun ω => ∑ j : Fin k,
            ‖(μ[u j | F (j.val+1)]) ω - (μ[u j | F j.val]) ω‖ₑ) r μ := by sorry

/-- §7.1. The factor in changing the outer exponent is independent of the Banach space. -/
theorem type_cotype_change_exponent (s r : ℝ) (hs : 1 < s) (hr : 1 < r) :
    ∃ K : ℝ≥0, ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
      (C : ℝ≥0),
      (s ≤ 2 → ((TypeBound X s s C → TypeBound X s r (K*C)) ∧
        (TypeBound X s r C → TypeBound X s s (K*C)))) ∧
      (2 ≤ s → ((CotypeBound X s s C → CotypeBound X s r (K*C)) ∧
        (CotypeBound X s r C → CotypeBound X s s (K*C)))) := by sorry

/-- §7.1. Duality on the finite test spaces with the loss of at most two. -/
theorem type_dual_cotype [CompleteSpace E] (t : ℝ) (ht : 1 < t) (ht' : t ≤ 2) (C : ℝ≥0) :
    let q := t/(t-1)
    (TypeBound E t t C → CotypeBound (E →L[ℝ] ℝ) q q (2*C)) ∧
      (CotypeBound (E →L[ℝ] ℝ) q q C → TypeBound E t t C) := by sorry

/-- §7.1. At fixed outer exponent r, passage to Bochner Lʳ preserves each admissible
constant. The inner exponent becomes a minimum for type and a maximum for cotype. -/
theorem type_cotype_bochnerLp_mixed [CompleteSpace E] (ν : Measure Ω) (r : ℝ≥0∞)
    [Fact (1 ≤ r)] (hr : r ≠ ∞) (s : ℝ) (C : ℝ≥0) :
    (1 ≤ s → s ≤ 2 → TypeBound E s r.toReal C →
      TypeBound (Lp E r ν) (min s r.toReal) r.toReal C) ∧
    (2 ≤ s → CotypeBound E s r.toReal C →
      CotypeBound (Lp E r ν) (max s r.toReal) r.toReal C) := by sorry

/-- §7.1. Changing the outer exponent in the mixed bounds gives the usual type and cotype. -/
theorem type_cotype_bochnerLp [CompleteSpace E] (ν : Measure Ω) (r : ℝ≥0∞) [Fact (1 ≤ r)]
    (hr : 1 < r) (hr' : r ≠ ∞) (s : ℝ) :
    (1 ≤ s → s ≤ 2 → (∃ C, TypeBound E s s C) →
      ∃ D, TypeBound (Lp E r ν) (min s r.toReal) (min s r.toReal) D) ∧
    (2 ≤ s → (∃ C, CotypeBound E s s C) →
      ∃ D, CotypeBound (Lp E r ν) (max s r.toReal) (max s r.toReal) D) := by
  have hr₁ : 1 < r.toReal := by
    simpa using (ENNReal.toReal_lt_toReal ENNReal.one_ne_top hr').2 hr
  constructor
  · intro hs hs₂ ⟨C, hC⟩
    rcases hs.eq_or_lt with rfl | hs₁
    · rw [min_eq_left hr₁.le]
      refine ⟨1, ?_⟩
      intro S _ _ ν _ F f hf n
      rw [ENNReal.coe_one, one_mul]
      apply eLpNorm_mono_enorm (hf.integrable n).aestronglyMeasurable
      intro ω
      let d := fun j : ℕ => f (j+1) ω - f j ω
      have hsum : ∑ j ∈ Finset.range n, d j = f n ω - f 0 ω := Finset.sum_range_sub (fun k => f k ω) n
      calc
        ‖f n ω‖ₑ = ‖f 0 ω + ∑ j ∈ Finset.range n, d j‖ₑ := by rw [hsum, add_sub_cancel]
        _ ≤ ‖f 0 ω‖ₑ + ∑ j ∈ Finset.range n, ‖d j‖ₑ :=
          (enorm_add_le _ _).trans (add_le_add le_rfl (enorm_sum_le _ _))
        _ = ‖jumpNorm f n 1 ω‖ₑ := by simp [jumpNorm, d]
    obtain ⟨K, hK⟩ := type_cotype_change_exponent s r.toReal hs₁ hr₁
    have h := (type_cotype_bochnerLp_mixed (E := E) ν r hr' s (K*C)).1 hs hs₂
      (((hK E C).1 hs₂).1 hC)
    obtain ⟨L, hL⟩ := type_cotype_change_exponent (min s r.toReal) r.toReal (lt_min hs₁ hr₁) hr₁
    exact ⟨_, ((hL (Lp E r ν) (K*C)).1 ((min_le_left _ _).trans hs₂)).2 h⟩
  · intro hs₂ ⟨C, hC⟩
    have hs₁ : 1 < s := lt_of_lt_of_le one_lt_two hs₂
    obtain ⟨K, hK⟩ := type_cotype_change_exponent s r.toReal hs₁ hr₁
    have h := (type_cotype_bochnerLp_mixed (E := E) ν r hr' s (K*C)).2 hs₂
      (((hK E C).2 hs₂).1 hC)
    obtain ⟨L, hL⟩ := type_cotype_change_exponent (max s r.toReal) r.toReal
      (hs₁.trans_le (le_max_left _ _)) hr₁
    exact ⟨_, ((hL (Lp E r ν) (K*C)).2 (hs₂.trans (le_max_left _ _))).2 h⟩

/-- §7.2. If T is bounded below by δ, its adjoint maps the dual unit ball onto
a set containing the closed ball of radius δ. -/
theorem exists_dual_lift_of_bound_below {𝕜 X Z : Type*} [RCLike 𝕜]
    [NormedAddCommGroup X] [NormedSpace 𝕜 X] [NormedAddCommGroup Z] [NormedSpace 𝕜 Z]
    (T : X →L[𝕜] Z) {δ : ℝ} (hδ : 0 < δ) (hT : ∀ x, δ * ‖x‖ ≤ ‖T x‖)
    (φ : StrongDual 𝕜 X) (hφ : ‖φ‖ ≤ δ) :
    ∃ ψ : StrongDual 𝕜 Z, ‖ψ‖ ≤ 1 ∧ ψ.comp T = φ := by
  have hinj : Function.Injective T := by
    intro x y hxy
    have h := hT (x - y)
    rw [map_sub, hxy, sub_self, norm_zero] at h
    exact sub_eq_zero.mp (norm_eq_zero.mp (by nlinarith [norm_nonneg (x - y)]))
  let e := LinearEquiv.ofInjective T.toLinearMap hinj
  have he (x : X) : ((e x : T.toLinearMap.range) : Z) = T x := rfl
  let L := φ.toLinearMap.comp e.symm.toLinearMap
  have bound (z : T.toLinearMap.range) : ‖L z‖ ≤ 1 * ‖z‖ := by
    obtain ⟨x, rfl⟩ := e.surjective z
    simpa [L, he] using
      (φ.le_opNorm x).trans ((mul_le_mul_of_nonneg_right hφ (norm_nonneg x)).trans (hT x))
  obtain ⟨ψ, hψ, hnorm⟩ := exists_extension_norm_eq _ (L.mkContinuous 1 bound)
  refine ⟨ψ, hnorm.le.trans (L.mkContinuous_norm_le zero_le_one bound), ?_⟩
  ext x
  simpa [L, he] using hψ (e x)

/-- §7.2. The optimal dilation of the complex absolutely convex hull of the real sign cube
that contains every complex polydisc is π/2, uniformly over the dimension. -/
theorem polydisc_sign_hull_iff (C : ℝ≥0) :
    (∀ n (a : Fin n → ℂ), (∀ i, ‖a i‖ ≤ 1) →
      ∃ w : (Fin n → Bool) → ℂ, (∑ e, ‖w e‖) ≤ (C : ℝ) ∧
        ∀ i, a i = ∑ e, w e * (if e i then 1 else -1)) ↔ Real.pi / 2 ≤ (C : ℝ) := by sorry

/-- §7.2. Complex coefficients acting on independent real signs, including the supremum norm. -/
theorem complex_contraction_real_signs {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (n : ℕ) (r : Fin n → Ω → ℝ)
    (hr : ∀ i, Measurable (r i)) (hind : ProbabilityTheory.iIndepFun r μ)
    (hs : ∀ i, μ {ω | r i ω = 1} = 1/2 ∧ μ {ω | r i ω = -1} = 1/2)
    (x : Fin n → X) (c : Fin n → ℂ) (hc : ∀ i, ‖c i‖ ≤ 1) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    eLpNorm (fun ω => ∑ i, (c i * (r i ω : ℂ)) • x i) p μ ≤
      ENNReal.ofReal (Real.pi/2) * eLpNorm (fun ω => ∑ i, (r i ω : ℂ) • x i) p μ := by sorry

/-- §7.2. A finite sign cube with a complex sup-norm fibre witnesses failure of any
smaller contraction constant, simultaneously for all exponents from one to infinity. -/
theorem exists_complex_contraction_counterexample (C : ℝ≥0) (hC : (C : ℝ) < Real.pi / 2) :
    ∃ (n : ℕ) (x : Fin n → (Fin n → Bool) → ℂ) (c : Fin n → ℂ), (∀ i, ‖c i‖ ≤ 1) ∧
      let μ := Measure.uniformOfFinset (Finset.univ : Finset (Fin n → Bool))
      let sums := fun (a : Fin n → ℂ) (r : Fin n → Bool) =>
        ∑ i, (if r i then a i else -a i) • x i
      ∀ p : ℝ≥0∞, 1 ≤ p →
        (C : ℝ≥0∞) * eLpNorm (sums 1) p μ < eLpNorm (sums c) p μ := by sorry

/-- §7.2. Complex unit-circle variables with Haar marginal laws. Rotation invariance
specifies the normalization on any probability space. -/
def IndependentPhases {S : Type*} [MeasurableSpace S] (ν : Measure S) {n : ℕ}
    (r : Fin n → S → Circle) : Prop :=
  (∀ i, Measurable (r i)) ∧ ProbabilityTheory.iIndepFun r ν ∧
    ∀ i (a : Circle), ν.map (fun ω => a * r i ω) = ν.map (r i)

/-- §7.2. Contraction for complex coefficients and unit-circle variables, including L∞. -/
theorem phase_contraction {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ} (r : Fin n → Ω → Circle)
    (hr : IndependentPhases μ r) (x : Fin n → X) (c : Fin n → ℂ) (hc : ∀ i, ‖c i‖ ≤ 1)
    (p : ℝ≥0∞) (hp : 1 ≤ p) :
    eLpNorm (fun ω => ∑ i, (c i * (r i ω : ℂ)) • x i) p μ ≤
      eLpNorm (fun ω => ∑ i, (r i ω : ℂ) • x i) p μ := by sorry

/-- §7.2. All positive moments of a phase sum are equivalent. For p ≥ q ≥ 1 the
comparison constant is at most an absolute multiple of p/q. -/
theorem phase_moment_comparison :
    ∃ B : ℝ≥0, ∀ p q : ℝ, 0 < p → 0 < q → ∃ K : ℝ≥0,
      (1 ≤ q → q ≤ p → (K : ℝ) ≤ B*(p/q)) ∧
      ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] (S : Type*) [MeasurableSpace S]
        (ν : Measure S) [IsProbabilityMeasure ν] (n : ℕ) (r : Fin n → S → Circle),
        IndependentPhases ν r → ∀ x : Fin n → X,
          eLpNorm (fun ω => ∑ i, (r i ω : ℂ) • x i) (.ofReal p) ν ≤
            (K : ℝ≥0∞) * eLpNorm (fun ω => ∑ i, (r i ω : ℂ) • x i) (.ofReal q) ν := by sorry

/-- §7.3. Test the columns on the scalar Euclidean unit ball. The signs live on a second
probability space and the L² norm uses the native Bochner seminorm. -/
def finiteRadMaximum {R : Type*} [MeasurableSpace R] (𝕜 : Type*) [RCLike 𝕜]
    [NormedSpace 𝕜 E] (ρ : Measure R) (sign : ℕ → R → ℝ) (N : ℕ) (f : ℕ → Ω → E)
    (ω : Ω) : ℝ≥0∞ :=
  ⨆ a : {v : Fin (N+1) → 𝕜 // ∑ i, ‖v i‖^2 ≤ 1},
    eLpNorm (fun z => ∑ i : Fin (N+1), (algebraMap ℝ 𝕜 (sign i z) * a.val i) • f i ω) 2 ρ

/-- §7.3. A bound for the columns determined by r on binary probability models. This is the RMF
bound when r consists of independent fair signs, as required in the theorems below. -/
def BinaryRMFBound {R : Type*} [MeasurableSpace R] (𝕜 : Type*) [RCLike 𝕜]
    (X : Type*) [NormedAddCommGroup X] [NormedSpace 𝕜 X] [NormedSpace ℝ X] [CompleteSpace X]
    (ρ : Measure R) (r : ℕ → R → ℝ) (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (S : Type) [_a : MeasurableSpace S] (ν : Measure S) [IsProbabilityMeasure ν]
    (N : ℕ) (g : ℕ → S → X), BinaryModel ν univ N g →
    eLpNorm (finiteRadMaximum 𝕜 ρ r N g) (.ofReal p) ν ≤
      (C : ℝ≥0∞) * eLpNorm (g N) (.ofReal p) ν

/-- §7.3. The same constant works on arbitrary finite paths when it works on binary
probability models. -/
theorem rmf_of_binary_tests {R : Type*} [MeasurableSpace R] (𝕜 : Type*) [RCLike 𝕜]
    [NormedSpace 𝕜 E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]
    (ρ : Measure R) [IsProbabilityMeasure ρ] (r : ℕ → R → ℝ) (hr : ∀ i, Measurable (r i))
    (hind : ProbabilityTheory.iIndepFun r ρ)
    (hs : ∀ i, ρ {z | r i z = 1} = 1/2 ∧ ρ {z | r i z = -1} = 1/2)
    (p : ℝ) (hp : 1 < p) (C : ℝ≥0)
    (hbin : BinaryRMFBound 𝕜 E ρ r p C)
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] (N : ℕ)
    (f : ℕ → Ω → E) (hf : MartingaleOnCover μ F f) (hL : ∀ j ≤ N, MemLp (f j) (.ofReal p) μ) :
    eLpNorm (finiteRadMaximum 𝕜 ρ r N f) (.ofReal p) μ ≤ (C : ℝ≥0∞) * eLpNorm (f N) (.ofReal p) μ := by sorry

/-- §7.3. A fixed Lebesgue dyadic interval tests the same constant as all finite
binary paths. Their prefix-cell versions preserve terminal and maximal norms and
transfer to the full binary generations of the interval. -/
theorem binaryRMFBound_iff_interval {R : Type*} [MeasurableSpace R] (𝕜 : Type*) [RCLike 𝕜]
    [NormedSpace 𝕜 E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]
    (ρ : Measure R) [IsProbabilityMeasure ρ] (r : ℕ → R → ℝ) (hr : ∀ i, Measurable (r i))
    (hind : ProbabilityTheory.iIndepFun r ρ)
    (hs : ∀ i, ρ {z | r i z = 1} = 1/2 ∧ ρ {z | r i z = -1} = 1/2)
    (p : ℝ) (hp : 1 < p) (C : ℝ≥0) :
    BinaryRMFBound 𝕜 E ρ r p C ↔
      ∀ (g : ℕ → unitInterval → E), Martingale g TauCeti.unitInterval.dyadicFiltration volume →
        ∀ N, eLpNorm (finiteRadMaximum 𝕜 ρ r N (fun j => g (2^j))) (.ofReal p) volume ≤
          (C : ℝ≥0∞) * eLpNorm (g (2^N)) (.ofReal p) volume := by sorry

/-- §7.3. The loss from changing the exponent depends only on the two exponents. -/
theorem rmf_change_exponent (p q : ℝ) (hp : 1 < p) (hq : 1 < q) :
    ∃ K : ℝ≥0, ∀ (𝕜 : Type*) [RCLike 𝕜] (X : Type*) [NormedAddCommGroup X]
      [NormedSpace ℝ X] [NormedSpace 𝕜 X] [IsScalarTower ℝ 𝕜 X] [CompleteSpace X]
      (R : Type*) [MeasurableSpace R] (ρ : Measure R) [IsProbabilityMeasure ρ]
      (r : ℕ → R → ℝ) (_hr : ∀ i, Measurable (r i)) (_hind : ProbabilityTheory.iIndepFun r ρ)
      (_hs : ∀ i, ρ {z | r i z = 1} = 1/2 ∧ ρ {z | r i z = -1} = 1/2) (C : ℝ≥0),
      BinaryRMFBound 𝕜 X ρ r q C → BinaryRMFBound 𝕜 X ρ r p (K*C) := by sorry

/-! ## Layer 8: Mean oscillation and Euclidean maximal estimates -/

/-- §8.1. One shifted grid captures a prescribed cube at a scale common to all coordinates. -/
def shiftedCube {d : ℕ} (a : Fin d → Fin 3) (j : ℤ) (k : Fin d → ℤ) : Set (Fin d → ℝ) :=
  {x | ∀ i, let h := (2 : ℝ) ^ (-j)
            let l := h * ((k i : ℝ) + (-1 : ℝ)^j * (a i : ℕ)/3)
            x i ∈ Set.Ico l (l+h)}

/-- §8.1. Three shifts in each coordinate suffice at a single scale. -/
theorem exists_adjacent_cube {d : ℕ} (x : Fin d → ℝ) (r : ℝ) (hr : 0 < r) :
    ∃ (a : Fin d → Fin 3) (j : ℤ) (k : Fin d → ℤ),
      (3/2 : ℝ)*r < (2 : ℝ)^(-j) ∧ (2 : ℝ)^(-j) ≤ 3*r ∧
      {y | ∀ i, y i ∈ Set.Icc (x i) (x i+r)} ⊆ shiftedCube a j k := by sorry

/-- §8.1. The uncentred cube maximal function takes input weight Mw and output weight w.
The product sup-norm balls give the defining averages of Tau Ceti's uncentred operator. -/
theorem weighted_cube_maximal {d : ℕ} (hd : 0 < d)
    (f : (Fin d → ℝ) → E) (hf : AEMeasurable (fun x => ‖f x‖ₑ) volume)
    (w : (Fin d → ℝ) → ℝ≥0∞) (hw : Measurable w) :
    let M := fun (u : (Fin d → ℝ) → ℝ≥0∞) (x : Fin d → ℝ) =>
      ⨆ (c : Fin d → ℝ) (r : ℝ) (_ : x ∈ Metric.ball c r), ⨍⁻ y in Metric.ball c r, u y ∂volume
    let Mf := M (fun x => ‖f x‖ₑ)
    let output := volume.withDensity w
    let input := volume.withDensity (M w)
    weakNorm output 1 Mf ≤ (9 : ℝ≥0∞)^d * eLpNorm f 1 input ∧
      (∀ p : ℝ, 1 < p → eLpNorm Mf (.ofReal p) output ≤
        ENNReal.ofReal ((3 : ℝ)^d * 3^((d : ℝ)/p) * (p/(p-1))) * eLpNorm f (.ofReal p) input) ∧
      eLpNorm Mf ∞ output ≤ eLpNorm f ∞ input := by sorry

/-- §8.1. Coordinatewise uncentred cube maxima of one Bochner Lᵖ(ℓ∞) input have
a strongly measurable ℓ∞ version. The open balls for the product sup norm are open cubes. -/
theorem cube_maximal_lInfty {d : ℕ} (hd : 0 < d) (p : ℝ) (hp : 1 < p) :
    ∃ C : ℝ≥0, ∀ f : (Fin d → ℝ) → lp (fun _ : ℕ => ℝ) ∞,
      MemLp f (.ofReal p) volume → ∃ g : (Fin d → ℝ) → lp (fun _ : ℕ => ℝ) ∞,
        MemLp g (.ofReal p) volume ∧ eLpNorm g (.ofReal p) volume ≤ (C : ℝ≥0∞) * eLpNorm f (.ofReal p) volume ∧
        ∀ᵐ x ∂volume, ∀ i : ℕ, 0 ≤ g x i ∧ ‖g x i‖ₑ =
          ⨆ (c : Fin d → ℝ) (r : ℝ) (_ : x ∈ Metric.ball c r), ⨍⁻ y in Metric.ball c r, ‖f y i‖ₑ ∂volume := by sorry

/-- §8.2. Mean oscillation on axis-parallel cubes (sup-norm balls). -/
def cubeOscillation [CompleteSpace E] {d : ℕ} (f : (Fin d → ℝ) → E) (p : ℝ) : ℝ≥0∞ :=
  ⨆ c : Fin d → ℝ, ⨆ r : {t : ℝ // 0 < t},
    let Q := Metric.ball c r.val
    let avg := (volume Q).toReal⁻¹ • ∫ y in Q, f y ∂volume
    ((∫⁻ y in Q, ‖f y - avg‖ₑ ^ p ∂volume) / volume Q) ^ (1/p)

/-- §8.2. Comparing positive moments by rooting the dyadic filtration at the tested cube. -/
theorem cube_relative_moments [CompleteSpace E] {d : ℕ} (hd : 0 < d)
    (f : (Fin d → ℝ) → E) (hf : LocallyIntegrable f volume)
    (p q : ℝ) (hq : 0 < q) (hqp : q ≤ p) :
    let childFactor := if 1 ≤ q then (2 : ℝ) ^ ((d : ℝ)/q) else (1 + (2 : ℝ)^d) ^ (1/q)
    let K := if p = q then 1 else johnNirenbergFactor p q * childFactor
    cubeOscillation f q ≤ cubeOscillation f p ∧
      cubeOscillation f p ≤ ENNReal.ofReal K * cubeOscillation f q := by sorry

end TauCetiRoadmap.BanachValuedMartingales
