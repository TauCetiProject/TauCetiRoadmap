import Mathlib
import TauCeti.MeasureTheory.Measure.CharacteristicFunction.Lattice.Law
import TauCeti.Probability.Distributions.Chi.Basic
import TauCeti.Probability.IndependentSeries.PartialSum
import TauCeti.Probability.Process.MarkovChain
import TauCeti.Probability.Renewal.Measure

/-!
# Random walks conditioned to stay positive

These are suggested signatures. The roadmap is `README.md`, which is definitive and contains
the full list of targets. Theorems with `sorry` are targets. Definitions have real bodies.

The sample point is an increment sequence. Position prefixes include the starting point.
The Boolean `strict` says whether the positions at times 1 through n must be positive
(`true`) or nonnegative (`false`). The corresponding *descending ladder* test is reversed:
weak for `true`, strict for `false`. In particular both walks can start at zero.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal NNReal Topology
open TauCeti.Probability (partialSum prefixLaw markovChainLaw chiPDFReal chiMeasure)

namespace TauCetiRoadmap.RandomWalksConditionedToStayPositive

/-! ## Layer 1. Killed walks and descending ladders -/

/-- §1.1. The hypotheses on the probability law of one increment. -/
def CenteredFiniteVariance (μ : Measure ℝ) : Prop :=
  MemLp id 2 μ ∧ (∫ x, x ∂μ) = 0 ∧ 0 < ∫ x, x ^ 2 ∂μ

/-- §1.1. The standard deviation under the centering hypothesis. -/
def sigma (μ : Measure ℝ) : ℝ := Real.sqrt (∫ x, x ^ 2 ∂μ)

/-- §1.1. Reflection changes a descending ladder into an ascending one. -/
abbrev reflected (μ : Measure ℝ) : Measure ℝ := μ.map (fun x ↦ -x)

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

/-- §1.1. The canonical independent increments, indexed from zero. -/
abbrev steps : Measure (ℕ → ℝ) := Measure.infinitePi fun _ : ℕ ↦ μ

/-- §1.1. The position at time n uses increments 0 through n−1. -/
def position (x : ℝ) (n : ℕ) (w : ℕ → ℝ) : ℝ :=
  x + partialSum (fun i (u : ℕ → ℝ) ↦ u i) n w

/-- §1.1. Allowed positions at a positive time. -/
def allowed (strict : Bool) : Set ℝ := if strict then Ioi 0 else Ici 0

/-- §1.1. A path is tested after each of its first n steps. -/
def survives (strict : Bool) (x : ℝ) (n : ℕ) : Set (ℕ → ℝ) :=
  {w | ∀ j ∈ Icc 1 n, position x j w ∈ allowed strict}

/-- §1.1. Stay nonnegative, also stay at or above y after time qn, and end in [y+a,y+b]. -/
def splitWindow (q x y a b : ℝ) (n : ℕ) : Set (ℕ → ℝ) :=
  {w | w ∈ survives false x n ∧
    (∀ j : ℕ, q * (n : ℝ) < j → j ≤ n → y ≤ position x j w) ∧
    position x n w ∈ Icc (y + a) (y + b)}

/-- §1.1. Proved check. Starting at zero, only the first increment is tested at time one. -/
theorem survives_one_check (w : ℕ → ℝ) :
    (w ∈ survives false 0 1 ↔ 0 ≤ w 0) ∧ (w ∈ survives true 0 1 ↔ 0 < w 0) := by
  simp [survives, position, partialSum, allowed]

/-- §1.1. Subprobability measure of the endpoint after killing. -/
def killed (strict : Bool) (x : ℝ) (n : ℕ) : Measure ℝ :=
  ((steps μ).restrict (survives strict x n)).map (position x n)

/-- §1.1. Probability of surviving through time n. -/
def survival (strict : Bool) (x : ℝ) (n : ℕ) : ℝ :=
  (steps μ).real (survives strict x n)

omit [IsProbabilityMeasure μ] in
/-- §1.1. Proved check. Any i.i.d. realization of the increments gives the canonical path law. -/
theorem hasLaw_position {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    (X : ℕ → Ω → ℝ) (hm : ∀ i, Measurable (X i))
    (hl : ∀ i, HasLaw (X i) μ P) (hi : iIndepFun X P) (x : ℝ) :
    HasLaw (fun ω n ↦ x + partialSum X n ω)
      ((steps μ).map fun w n ↦ position x n w) P := by
  have hw : HasLaw (fun ω i ↦ X i ω) (steps μ) P :=
    hi.hasLaw_infinitePi hl (measurable_pi_iff.mpr hm).aemeasurable
  have hp : Measurable (fun w n ↦ position x n w) := by
    unfold position partialSum
    fun_prop
  exact (hasLaw_map hp.aemeasurable).fun_comp hw

/-- §1.1. The endpoint maps are measurable subprobability kernels. -/
theorem exists_killedKernel (strict : Bool) (n : ℕ) :
    ∃ κ : Kernel ℝ ℝ, IsFiniteKernel κ ∧ (∀ x, κ x = killed μ strict x n) ∧
      ∀ x, κ x univ ≤ 1 := by
  sorry

/-- §1.1. Split a killed path at time m. -/
theorem killed_add (strict : Bool) (x : ℝ) (m n : ℕ) {A : Set ℝ} (hA : MeasurableSet A) :
    killed μ strict x (m + n) A =
      ∫⁻ y, killed μ strict y n A ∂killed μ strict x m := by
  sorry

/-- §1.1. A centered nonconstant walk survives each finite horizon with positive probability. -/
theorem survival_pos (h : CenteredFiniteVariance μ) (strict : Bool)
    {x : ℝ} (hx : 0 ≤ x) (n : ℕ) : 0 < survival μ strict x n := by
  sorry

/-- §1.2. Positions through time j reveal increments with indices strictly below j. -/
def past : Filtration ℕ (inferInstance : MeasurableSpace (ℕ → ℝ)) :=
  Filtration.natural (position 0) (by
    intro n
    unfold position partialSum
    fun_prop)

/-- §1.2. The next downward record must be strictly lower unless ties are allowed. -/
def lowerSet (weak : Bool) (a : ℝ) : Set ℝ := if weak then Iic a else Iio a

/-- §1.2. Consecutive descending ladder epochs. A failed search stays at infinity. -/
def ladderTime (weak : Bool) : ℕ → (ℕ → ℝ) → WithTop ℕ
  | 0 => fun _ ↦ 0
  | k + 1 => fun w ↦
    let t := ladderTime weak k w
    if t = ⊤ then ⊤ else
      let m := t.untopD 0
      hittingAfter (position 0) (lowerSet weak (position 0 m w)) (m + 1) w

/-- §1.2. Depth below the origin, set to zero at an infinite epoch. -/
def depth (weak : Bool) (k : ℕ) (w : ℕ → ℝ) : ℝ≥0 :=
  (-position 0 ((ladderTime weak k w).untopD 0) w).toNNReal

/-- §1.2. Successive time and depth increments, used on the event of finite epochs. -/
def ladderIncrement (weak : Bool) (k : ℕ) (w : ℕ → ℝ) : ℕ × ℝ≥0 :=
  ((ladderTime weak (k + 1) w).untopD 0 - (ladderTime weak k w).untopD 0,
    depth weak (k + 1) w - depth weak k w)

/-- §1.2. The first ladder-depth law, with possible atom at zero in the weak case. -/
abbrev depthLaw (weak : Bool) : Measure ℝ≥0 := (steps μ).map (depth weak 1)

/-- §1.2. The expected first ladder depth. -/
def meanDepth (weak : Bool) : ℝ := ∫ y, (y : ℝ) ∂depthLaw μ weak

/-- §1.2. The search for each record uses only steps already observed. -/
theorem ladderTime_isStoppingTime (weak : Bool) (k : ℕ) :
    IsStoppingTime past (ladderTime weak k) := by
  sorry

/-- §1.2. Each ladder epoch and depth is measurable on the space of increment sequences. -/
theorem measurable_ladderTime_depth (weak : Bool) (k : ℕ) :
    Measurable (ladderTime weak k) ∧ Measurable (depth weak k) := by
  sorry

/-- §1.2. The epochs are finite simultaneously, and the time-depth pairs are i.i.d. -/
theorem ladder_process (h : CenteredFiniteVariance μ) (weak : Bool) :
    (∀ᵐ w ∂steps μ, ∀ k, ladderTime weak k w ≠ ⊤) ∧
    iIndepFun (ladderIncrement weak) (steps μ) ∧
    ∀ k, IdentDistrib (ladderIncrement weak k) (ladderIncrement weak 0) (steps μ) (steps μ) := by
  sorry

/-- §1.3. Time zero is a record. Ties count exactly for the weak ladder. -/
def record (weak : Bool) (n : ℕ) : Set (ℕ → ℝ) :=
  {w | ∀ j < n, position 0 n w ∈ lowerSet weak (position 0 j w)}

/-- §1.3. Proved check. A zero first increment counts only for the weak ladder. -/
theorem record_one_check {w : ℕ → ℝ} (hw : w 0 = 0) :
    w ∈ record true 1 ∧ w ∉ record false 1 := by
  simp [record, position, partialSum, lowerSet, hw]

/-- §1.3. Reversal turns a record into a whole-path constraint. -/
theorem record_reversal (weak : Bool) (n : ℕ) {A : Set ℝ} (hA : MeasurableSet A) :
    steps μ {w | w ∈ record weak n ∧ position 0 n w ∈ A} =
    steps μ {w | (∀ j ∈ Icc 1 n, position 0 j w ∈ lowerSet weak 0) ∧ position 0 n w ∈ A} := by
  sorry

/-- §1.3. Count descending records by depth, including the record at time zero. -/
def recordMass (weak : Bool) (A : Set ℝ≥0) : ℝ≥0∞ :=
  ∑' n : ℕ, steps μ {w | w ∈ record weak n ∧ (-position 0 n w).toNNReal ∈ A}

/-- §1.3. Identification with the pinned renewal measure, including its zeroth power. -/
theorem recordMass_eq_renewalMeasure (h : CenteredFiniteVariance μ) (weak : Bool)
    {A : Set ℝ≥0} (hA : MeasurableSet A) :
    recordMass μ weak A = (∑' k : ℕ, steps μ {w | depth weak k w ∈ A}) ∧
    recordMass μ weak A = (depthLaw μ weak).renewalMeasure A := by
  sorry

/-- §1.3. Ties in the weak ladder have the same probability in either direction.
Conditioning the first weak descent to be positive in depth gives the strict law. -/
theorem depthLaw_ties (h : CenteredFiniteVariance μ) :
    depthLaw μ true {0} < 1 ∧ depthLaw μ true {0} = depthLaw (reflected μ) true {0} ∧
    ProbabilityTheory.cond (depthLaw μ true) {0}ᶜ = depthLaw μ false := by
  sorry

/-- §1.3. The first depth has a finite positive mean in either convention. -/
theorem depth_moment (h : CenteredFiniteVariance μ) (weak : Bool) :
    Integrable (fun y : ℝ≥0 ↦ (y : ℝ)) (depthLaw μ weak) ∧
    0 < meanDepth μ weak := by
  sorry

/-- §1.3. Pair one strict ladder and one weak ladder in opposite directions. -/
theorem meanDepth_mul_reflected (h : CenteredFiniteVariance μ) (weak : Bool) :
    meanDepth μ weak * meanDepth (reflected μ) (!weak) = sigma μ ^ 2 / 2 := by
  sorry

/-- §1.3. Extended mass before conversion to a real function. -/
def renewalMass (strict : Bool) (x : ℝ) : ℝ≥0∞ :=
  if x < 0 then 0 else if strict then
    if x = 0 then 1 else recordMass μ true (Iio x.toNNReal)
  else recordMass μ false (Iic x.toNNReal)

/-- §1.3. The normalized harmonic function for the indicated survival convention. -/
def R (strict : Bool) (x : ℝ) : ℝ := (renewalMass μ strict x).toReal

/-- §1.3. Local finiteness, normalization, monotonicity and growth. -/
theorem renewal_bounds (h : CenteredFiniteVariance μ) (strict : Bool) :
    (∀ x, renewalMass μ strict x ≠ ∞) ∧ R μ strict 0 = 1 ∧ Monotone (R μ strict) ∧
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ x : ℝ, 0 ≤ x →
      c * (1 + x) ≤ R μ strict x ∧ R μ strict x ≤ C * (1 + x) := by
  sorry

/-- §1.3. The slope is the reciprocal of the corresponding mean depth. -/
theorem tendsto_renewal_div (h : CenteredFiniteVariance μ) (strict : Bool) :
    Tendsto (fun x : ℝ ↦ R μ strict x / x) atTop (𝓝 (meanDepth μ strict)⁻¹) := by
  sorry

/-! ## Layer 2. Harmonic functions, conditioning and fluctuation identities -/

/-- §2.1. Invariance for the killed semigroup, including the entrance point zero. -/
theorem harmonic (h : CenteredFiniteVariance μ) (strict : Bool)
    {x : ℝ} (hx : 0 ≤ x) (n : ℕ) :
    Integrable (R μ strict) (killed μ strict x n) ∧
    (∫ y, R μ strict y ∂killed μ strict x n) = R μ strict x := by
  sorry

/-- §2.1. The killed harmonic process is a martingale for the observed steps. -/
theorem martingale_indicator_renewal (h : CenteredFiniteVariance μ) (strict : Bool)
    {x : ℝ} (hx : 0 ≤ x) :
    Martingale (fun n ↦ (survives strict x n).indicator (fun w ↦ R μ strict (position x n w)))
      past (steps μ) := by
  sorry

/-- §2.2. One Doob step. States below zero are made absorbing to get a kernel on all of ℝ. -/
def doobStep (strict : Bool) (x : ℝ) : Measure ℝ :=
  if 0 ≤ x then
    (killed μ strict x 1).withDensity (fun y ↦ ENNReal.ofReal (R μ strict y / R μ strict x))
  else Measure.dirac x

/-- §2.2. Existence and uniqueness of the prescribed Markov kernel. -/
theorem existsUnique_doobKernel (h : CenteredFiniteVariance μ) (strict : Bool) :
    ∃! κ : Kernel ℝ ℝ, IsMarkovKernel κ ∧ ∀ x, κ x = doobStep μ strict x := by
  sorry

/-- §2.2. The density of every prefix depends on its final position and on survival. -/
theorem doob_prefixLaw (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {x : ℝ} (hx : 0 ≤ x) (n : ℕ) :
    prefixLaw (markovChainLaw (Measure.dirac x) κ) (fun j w ↦ w j) (n + 1) =
      (prefixLaw ((steps μ).restrict (survives strict x n)) (position x) (n + 1)).withDensity
        (fun v ↦ ENNReal.ofReal (R μ strict (v (Fin.last n)) / R μ strict x)) := by
  sorry

/-- §2.2. The transformed walk stays in the indicated half-line at every positive time. -/
theorem doob_ae_survives (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {x : ℝ} (hx : 0 ≤ x) :
    ∀ᵐ w ∂markovChainLaw (Measure.dirac x) κ, ∀ j : ℕ, 0 < j → w j ∈ allowed strict := by
  sorry

/-- §2.3. Fluctuation identity. Only the endpoint of the unrestricted k-step block is tested. -/
theorem killed_fluctuation (strict : Bool) (n : ℕ) :
    n • killed μ strict 0 n =
      ∑ k ∈ Finset.Icc 1 n, killed μ strict 0 (n - k) ∗
        (((steps μ).map (position 0 k)).restrict (allowed strict)) := by
  sorry

/-- §2.3. Expected maximum, including the initial value zero. -/
theorem integral_maximum (h : CenteredFiniteVariance μ) (n : ℕ) :
    (∫ w, (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one
      (fun j ↦ position 0 j w) ∂steps μ) =
    ∑ k ∈ Finset.Icc 1 n, (∫ w, max (position 0 k w) 0 ∂steps μ) / (k : ℝ) := by
  sorry

/-! ## Layer 3. Survival and local limits -/

/-- §3.1. The survival constant at zero. -/
def survivalConstant (strict : Bool) : ℝ :=
  Real.sqrt (2 / (Real.pi * sigma μ ^ 2)) * meanDepth μ strict

/-- §3.1. Asymptotic for each fixed nonnegative starting point. -/
theorem tendsto_sqrt_mul_survival (h : CenteredFiniteVariance μ) (strict : Bool)
    {x : ℝ} (hx : 0 ≤ x) :
    Tendsto (fun n : ℕ ↦ Real.sqrt n * survival μ strict x n) atTop
      (𝓝 (survivalConstant μ strict * R μ strict x)) := by
  sorry

/-- §3.1. A uniform bound, including starting points on the diffusive scale. -/
theorem survival_le (h : CenteredFiniteVariance μ) (strict : Bool) :
    ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, 0 ≤ x → ∀ n : ℕ, 1 ≤ n →
      survival μ strict x n ≤ C * (1 + x) / Real.sqrt n := by
  sorry

/-- §3.1. Conditioning on longer survival converges on every fixed Borel cylinder. -/
theorem tendsto_cond_prefixLaw (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {x : ℝ} (hx : 0 ≤ x) (k : ℕ) {A : Set (Fin (k + 1) → ℝ)} (hA : MeasurableSet A) :
    Tendsto (fun n : ℕ ↦
      (prefixLaw (ProbabilityTheory.cond (steps μ) (survives strict x n))
        (position x) (k + 1)).real A) atTop
      (𝓝 ((prefixLaw (markovChainLaw (Measure.dirac x) κ) (fun j w ↦ w j) (k + 1)).real A)) := by
  sorry

/-- §3.1. Conditional endpoint law for a walk started at zero. -/
def endpointLaw (strict : Bool) (n : ℕ) : Measure ℝ :=
  (ProbabilityTheory.cond (steps μ) (survives strict 0 n)).map (position 0 n)

/-- §3.1. Diffusive normalization for finite positive variance. -/
def scale (n : ℕ) : ℝ := sigma μ * Real.sqrt n

/-- §3.1. The endpoint conditioned on survival, scaled by σ√n, has a Rayleigh limit. -/
theorem tendsto_integral_endpointLaw (h : CenteredFiniteVariance μ) (strict : Bool)
    (f : BoundedContinuousFunction ℝ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ r, f (r / scale μ n) ∂endpointLaw μ strict n) atTop
      (𝓝 (∫ y, f y ∂chiMeasure 2 1)) := by
  sorry

/-- §3.2. Nonlattice conditional local limit, uniformly over translated half-open intervals. -/
theorem localLimit_nonlattice (h : CenteredFiniteVariance μ) (strict : Bool)
    (hnl : ¬ μ.IsLatticeLaw) {d : ℝ} (hd : 0 < d) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ r : ℝ,
      |scale μ n * (endpointLaw μ strict n).real (Ico r (r + d)) -
        d * chiPDFReal 2 1 (r / scale μ n)| ≤ ε := by
  sorry

/-- §3.3. Lattice conditional local limit with maximal real span and drifting coset. -/
theorem localLimit_lattice (h : CenteredFiniteVariance μ) (strict : Bool)
    (a d : ℝ) (hd : 0 < d) (hlat : μ (range fun k : ℤ ↦ a + d * k)ᶜ = 0)
    (hmax : ∀ b e : ℝ, d < e → μ (range fun k : ℤ ↦ b + e * k)ᶜ ≠ 0) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ k : ℤ,
      let r := (n : ℝ) * a + d * k
      |scale μ n * (endpointLaw μ strict n).real {r} -
        d * chiPDFReal 2 1 (r / scale μ n)| ≤ ε := by
  sorry

/-! ## Layer 4. Endpoints under a barrier and occupation estimates -/

/-- §4.1. Unit windows, with both boundary factors capped at the diffusive scale. -/
theorem killed_unit_le (h : CenteredFiniteVariance μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ x a : ℝ, 0 ≤ x → 0 ≤ a → ∀ n : ℕ, 1 ≤ n →
      (killed μ false x n).real (Icc a (a + 1)) ≤
        C * min (1 + x) (Real.sqrt n) * min (1 + a) (Real.sqrt n) /
          ((n : ℝ) * Real.sqrt n) := by
  sorry

/-- §4.1. The corresponding cumulative bound from zero to b. -/
theorem killed_Iic_le (h : CenteredFiniteVariance μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ x b : ℝ, 0 ≤ x → 0 ≤ b → ∀ n : ℕ, 1 ≤ n →
      (killed μ false x n).real (Iic b) ≤
        C * min (1 + x) (Real.sqrt n) * min ((1 + b) ^ 2) (n : ℝ) /
          ((n : ℝ) * Real.sqrt n) := by
  sorry

/-- §4.1. Uniform first absolute moment of displacement on survival. -/
theorem killed_integral_abs_sub_le (h : CenteredFiniteVariance μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, 0 ≤ x → ∀ n : ℕ, 1 ≤ n →
      Integrable (fun z ↦ |z - x|) (killed μ false x n) ∧
      (∫ z, |z - x| ∂killed μ false x n) ≤ C * (1 + x) := by
  sorry

/-- §4.1. The bound is uniform in the second barrier. At y = 0 it gives the one-barrier bound. -/
theorem splitWindow_le (h : CenteredFiniteVariance μ) {q : ℝ} (hq : q ∈ Ioo 0 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ x y a b : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ a → a ≤ b →
      ∀ n : ℕ, 1 ≤ n → (steps μ).real (splitWindow q x y a b n) ≤
        C * (1 + x) * (1 + b - a) * (1 + b) / ((n : ℝ) * Real.sqrt n) := by
  sorry

/-- §4.2. Green operator for the walk killed below zero. The first minimum determines the
strict descending factor and the weak ascending factor. -/
theorem green_eq (h : CenteredFiniteVariance μ) {x : ℝ} (hx : 0 ≤ x)
    {f : ℝ → ℝ≥0∞} (hf : Measurable f) :
    (∑' n : ℕ, ∫⁻ z, f z ∂killed μ false x n) =
      ∫⁻ y in Iic x.toNNReal,
        (∫⁻ z, f (x - (y : ℝ≥0) + (z : ℝ≥0)) ∂(depthLaw (reflected μ) true).renewalMeasure)
        ∂(depthLaw μ false).renewalMeasure := by
  sorry

/-- §4.2. Total expected visits to [0,y], counting time zero. -/
theorem green_Iic_le (h : CenteredFiniteVariance μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ x y : ℝ, 0 ≤ x → 0 ≤ y →
      (∑' n : ℕ, killed μ false x n (Iic y)) ≤
        ENNReal.ofReal (C * (1 + y) * (1 + min x y)) := by
  sorry

/-- §4.3. The lower estimate at width d. Subtracting v from all positions gives start 0,
first barrier −v, second barrier u and final window [u,u+d]. -/
def SplitLowerBound (d : ℝ) : Prop :=
  ∀ A q : ℝ, 0 < A → q ∈ Ioo 0 1 → ∃ c : ℝ, 0 < c ∧
    ∀ᶠ n : ℕ in atTop, ∀ u v : ℝ, u ∈ Icc 0 (A * Real.sqrt n) → v ∈ Icc 0 (A * Real.sqrt n) →
      c * (1 + v) / ((n : ℝ) * Real.sqrt n) ≤
        (steps μ).real (splitWindow q v (v + u) 0 d n)

/-- §4.3. A law-dependent width works simultaneously for every compact diffusive range. -/
theorem exists_splitLowerBound (h : CenteredFiniteVariance μ) :
    ∃ d : ℝ, 0 < d ∧ SplitLowerBound μ d := by
  sorry

/-- §4.3. In the nonlattice case every positive width works. -/
theorem splitLowerBound_of_nonlattice (h : CenteredFiniteVariance μ)
    (hnl : ¬ μ.IsLatticeLaw) {d : ℝ} (hd : 0 < d) : SplitLowerBound μ d := by
  sorry

/-- §4.4. Closed survival and terminal tests, uniformly over subdiffusive starting points.
The constant test one gives uniform survival asymptotics. -/
theorem uniform_killed_endpoint (h : CenteredFiniteVariance μ)
    (b : ℕ → ℝ) (hb : ∀ n, 0 ≤ b n)
    (hsmall : Tendsto (fun n : ℕ ↦ b n / Real.sqrt n) atTop (𝓝 0))
    (f : BoundedContinuousFunction ℝ ℝ) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ x ∈ Icc 0 (b n),
      |Real.sqrt n / R μ false x * (∫ y, f (y / scale μ n) ∂killed μ false x n) -
        survivalConstant μ false * (∫ y, f y ∂chiMeasure 2 1)| ≤ ε := by
  sorry

/-- §4.5. Expected visits of the Doob chain to [0,r], including time zero.
The lower bound holds eventually for each start, with a common constant. -/
theorem doob_visits (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ x : ℝ, 0 ≤ x →
      let visits := fun r : ℝ ↦ ∑' n : ℕ,
        markovChainLaw (Measure.dirac x) κ {w | w n ∈ Icc 0 r}
      (∀ r : ℝ, 0 ≤ r → visits r ≤
        ENNReal.ofReal (C * (1 + r) ^ 2 * (1 + min x r) / (1 + x))) ∧
      ∀ᶠ r : ℝ in atTop, ENNReal.ofReal (c * r ^ 2) ≤ visits r := by
  sorry

/-- §4.5. A finite weighted integral gives a finite expected occupation sum,
which tends to zero as the start tends to infinity. -/
theorem doob_occupation (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {f : ℝ → ℝ} (hf : Measurable f) (hn : ∀ y ∈ Ici (0 : ℝ), 0 ≤ f y)
    (hd : AntitoneOn f (Ici 0))
    (hi : (∫⁻ y in Ici (0 : ℝ), ENNReal.ofReal (y * f y)) < ∞) :
    let potential := fun x : ℝ ↦ ∫⁻ w, (∑' n : ℕ, ENNReal.ofReal (f (w n)))
      ∂markovChainLaw (Measure.dirac x) κ
    (∀ x : ℝ, 0 ≤ x → potential x < ∞) ∧ Tendsto potential atTop (𝓝 0) := by
  sorry

/-- §4.5. Integral test for almost sure divergence along the Doob chain. -/
theorem doob_occupation_test (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {f : ℝ → ℝ} (hf : Measurable f) (hn : ∀ y ∈ Ici (0 : ℝ), 0 ≤ f y)
    (hd : AntitoneOn f (Ici 0)) {x : ℝ} (hx : 0 ≤ x) :
    ∀ᵐ w ∂markovChainLaw (Measure.dirac x) κ,
      (∑' n : ℕ, ENNReal.ofReal (f (w n))) = ∞ ↔
        (∫⁻ y in Ici (0 : ℝ), ENNReal.ofReal (y * f y)) = ∞ := by
  sorry

/-- §4.6. Almost surely the Doob chain eventually exceeds every logarithmic curve. -/
theorem doob_eventually_above_log (h : CenteredFiniteVariance μ) (strict : Bool)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = doobStep μ strict x)
    {x : ℝ} (hx : 0 ≤ x) :
    ∀ᵐ w ∂markovChainLaw (Measure.dirac x) κ, ∀ c : ℝ, 0 < c →
      ∀ᶠ n : ℕ in atTop, c * Real.log (n : ℝ) < w n := by
  sorry

end TauCetiRoadmap.RandomWalksConditionedToStayPositive
