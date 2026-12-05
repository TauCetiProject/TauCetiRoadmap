import Mathlib

/-!
# Dimension of Brownian paths: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib, each with `sorry`, with copies of the three definitions they use.

The headlines: almost surely, the range of a standard Brownian motion in a real inner-product
space of dimension at least two has Hausdorff dimension `2` on every time set with nonempty
interior (`ae_dimH_image_eq_two`); for a fixed closed time set `A` with `2 dimH A` at most the
dimension, almost surely `dimH B(A) = 2 dimH A` (McKean, `ae_dimH_image_eq_two_mul`); the graph
of linear Brownian motion over a time set with nonempty interior has Hausdorff dimension `3/2`,
and box-counting dimension `3/2` when the time set is bounded (`ae_dimH_graph_eq`); for each
fixed level, almost surely the level set of linear Brownian motion has dimension at most `1/2`
(`ae_upperBoxDim_levelSet_le`); the record times in `[0, T]` have dimension at least `1/2`
(`ae_le_dimH_recordTimes`).
-/

noncomputable section

open MeasureTheory ProbabilityTheory Metric Set Filter
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.DimensionOfBrownianPaths

section Copied

variable {Ω : Type*} [mΩ : MeasurableSpace Ω]

/-- 1.1: standard Brownian motion in `d` coordinates (copied verbatim from StochasticCalculus
§6.4): each coordinate is a native scalar Brownian motion and the coordinate paths are
independent as path-valued random variables. -/
def IsBrownianVector {d : ℕ} (P : Measure Ω) (B : Fin d → ℝ≥0 → Ω → ℝ) : Prop :=
  (∀ i, IsBrownianReal (B i) P) ∧ iIndepFun (fun i ω => (fun t => B i t ω : ℝ≥0 → ℝ)) P

end Copied

/-- 1.1: the upper box-counting dimension (copied verbatim from FractalGeometry §2.1). -/
noncomputable def upperBoxDim {X : Type*} [PseudoEMetricSpace X] (A : Set X) : ℝ≥0∞ :=
  ⨅ (d : ℝ≥0) (_ : ∀ᶠ ε : ℝ≥0 in 𝓝[>] 0,
    (coveringNumber ε A : ℝ≥0∞) ≤ (ε : ℝ≥0∞)⁻¹ ^ (d : ℝ)), (d : ℝ≥0∞)

/-- 1.1: the lower box-counting dimension (copied verbatim from FractalGeometry §2.1). -/
noncomputable def lowerBoxDim {X : Type*} [PseudoEMetricSpace X] (A : Set X) : ℝ≥0∞ :=
  ⨅ (d : ℝ≥0) (_ : ∃ᶠ ε : ℝ≥0 in 𝓝[>] 0,
    (coveringNumber ε A : ℝ≥0∞) ≤ (ε : ℝ≥0∞)⁻¹ ^ (d : ℝ)), (d : ℝ≥0∞)

/-! ## Layer 1: Gaussian negative moments -/

/-- 1.2: a standard Gaussian vector `G` in a nonzero finite-dimensional real inner-product space
has `E ‖G‖^(-α) < ∞` exactly when `α` is below the dimension. -/
theorem lintegral_norm_rpow_neg_stdGaussian_lt_top_iff {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [Nontrivial E] [MeasurableSpace E]
    [BorelSpace E] (α : ℝ) :
    ∫⁻ x, ‖x‖ₑ ^ (-α) ∂(stdGaussian E) < ∞ ↔ α < Module.finrank ℝ E := by
  sorry

/-! ## Layer 2: the range and dimension doubling -/

section Range

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {d : ℕ}

/-- 2.1: almost surely, simultaneously for every time set `A`, Brownian motion at most doubles
the Hausdorff dimension of `A`. -/
theorem ae_forall_dimH_image_le (b : OrthonormalBasis (Fin d) ℝ E) {X : ℝ≥0 → Ω → E}
    (hX : IsBrownianVector P (fun i t ω => b.repr (X t ω) i)) :
    ∀ᵐ ω ∂P, ∀ A : Set ℝ≥0, dimH ((fun t => X t ω) '' A) ≤ 2 * dimH A := by
  sorry

/-- 2.2: McKean's dimension doubling: for a closed time set `A` with `2 dimH A ≤ d`, almost
surely `dimH B(A) = 2 dimH A`. -/
theorem ae_dimH_image_eq_two_mul (b : OrthonormalBasis (Fin d) ℝ E) {X : ℝ≥0 → Ω → E}
    (hX : IsBrownianVector P (fun i t ω => b.repr (X t ω) i)) {A : Set ℝ≥0} (hA : IsClosed A)
    (hdim : 2 * dimH A ≤ d) :
    ∀ᵐ ω ∂P, dimH ((fun t => X t ω) '' A) = 2 * dimH A := by
  sorry

/-- 2.3: in dimension at least two, almost surely the image of every time set with nonempty
interior has Hausdorff dimension `2`. -/
theorem ae_dimH_image_eq_two (b : OrthonormalBasis (Fin d) ℝ E) (hd : 2 ≤ d)
    {X : ℝ≥0 → Ω → E} (hX : IsBrownianVector P (fun i t ω => b.repr (X t ω) i)) :
    ∀ᵐ ω ∂P, ∀ I : Set ℝ≥0, (interior I).Nonempty → dimH ((fun t => X t ω) '' I) = 2 := by
  sorry

end Range

/-! ## Layer 3: the graph -/

section Linear

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {B : ℝ≥0 → Ω → ℝ}

/-- 3.1: almost surely, over every time set with nonempty interior the graph of linear Brownian
motion has Hausdorff dimension `3/2`, and over every bounded such set both box-counting
dimensions are `3/2`. -/
theorem ae_dimH_graph_eq (hB : IsBrownianReal B P) :
    ∀ᵐ ω ∂P, ∀ I : Set ℝ≥0, (interior I).Nonempty →
      dimH ((fun t : ℝ≥0 => ((t : ℝ), B t ω)) '' I) = 3 / 2 ∧
      (Bornology.IsBounded I →
        lowerBoxDim ((fun t : ℝ≥0 => ((t : ℝ), B t ω)) '' I) = 3 / 2 ∧
        upperBoxDim ((fun t : ℝ≥0 => ((t : ℝ), B t ω)) '' I) = 3 / 2) := by
  sorry

/-! ## Layer 4: level sets and record times -/

/-- 4.1: the probability that linear Brownian motion vanishes somewhere in `[a, a + ε]`,
`a > 0`, is `(2/π) arctan √(ε/a)`. -/
theorem measure_exists_eq_zero_eq (hB : IsBrownianReal B P) {a : ℝ≥0} (ha : 0 < a)
    (ε : ℝ≥0) :
    P {ω | ∃ t, a ≤ t ∧ t ≤ a + ε ∧ B t ω = 0} =
      ENNReal.ofReal (2 / Real.pi * Real.arctan (Real.sqrt (ε / a))) := by
  sorry

/-- 4.2: for every level `c`, the probability that linear Brownian motion takes the value `c`
somewhere in `[a, a + ε]`, `a > 0`, is at most `(2/π) √(ε/a)`. -/
theorem measure_exists_eq_le (hB : IsBrownianReal B P) (c : ℝ) {a : ℝ≥0} (ha : 0 < a)
    (ε : ℝ≥0) :
    P {ω | ∃ t, a ≤ t ∧ t ≤ a + ε ∧ B t ω = c} ≤
      ENNReal.ofReal (2 / Real.pi * Real.sqrt (ε / a)) := by
  sorry

/-- 4.3: for every level `c`, almost surely the level set `{t | B t = c}` has upper
box-counting dimension at most `1/2` on every bounded time set, and Hausdorff dimension at
most `1/2`. -/
theorem ae_upperBoxDim_levelSet_le (hB : IsBrownianReal B P) (c : ℝ) :
    ∀ᵐ ω ∂P, (∀ I : Set ℝ≥0, Bornology.IsBounded I →
        upperBoxDim ({t | B t ω = c} ∩ I) ≤ 2⁻¹) ∧
      dimH {t | B t ω = c} ≤ 2⁻¹ := by
  sorry

/-- 4.4: almost surely, for every `T > 0`, the record times of linear Brownian motion in
`[0, T]` have Hausdorff dimension at least `1/2`. -/
theorem ae_le_dimH_recordTimes (hB : IsBrownianReal B P) :
    ∀ᵐ ω ∂P, ∀ T : ℝ≥0, 0 < T → 2⁻¹ ≤ dimH {t | t ≤ T ∧ ∀ s ≤ t, B s ω ≤ B t ω} := by
  sorry

end Linear

end TauCetiRoadmap.DimensionOfBrownianPaths
