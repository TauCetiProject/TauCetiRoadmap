import Mathlib
import TauCeti.Probability.BrownianMotion.Vector.InnerProduct
import TauCeti.Topology.MetricSpace.BoxCountingDimension

/-!
# Dimension of Brownian paths: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, on Tau Ceti's Brownian motion in an
inner-product space (`TauCeti.Probability.IsBrownian`) and its box-counting dimensions
(`TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim`). It declares no definition.

The headlines: almost surely, the range of a standard Brownian motion in a finite-dimensional
real inner-product space of dimension at least two has Hausdorff dimension `2` on every time set
with nonempty interior (`ae_dimH_image_eq_two`); for a fixed closed time set `A` with `2 dimH A`
at most the dimension, almost surely `dimH X(A) = 2 dimH A` (McKean, `ae_dimH_image_eq_two_mul`);
the graph of linear Brownian motion over a time set with nonempty interior has Hausdorff
dimension `3/2`, and box-counting dimension `3/2` when the time set is bounded
(`ae_dimH_graph_eq`); for each fixed level, almost surely the level set of linear Brownian motion
has dimension at most `1/2` (`ae_upperBoxDim_levelSet_le`); the record times in `[0, T]` have
dimension at least `1/2` (`ae_le_dimH_recordTimes`).
-/

noncomputable section

open MeasureTheory ProbabilityTheory Metric Set Filter
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.DimensionOfBrownianPaths

/-! ## Layer 2: the range and dimension doubling -/

section Range

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {X : ℝ≥0 → Ω → E}

/-- 2.1: almost surely, simultaneously for every time set `A`, Brownian motion at most doubles
the Hausdorff dimension of `A`. -/
theorem ae_forall_dimH_image_le (hX : TauCeti.Probability.IsBrownian X P) :
    ∀ᵐ ω ∂P, ∀ A : Set ℝ≥0, dimH ((fun t => X t ω) '' A) ≤ 2 * dimH A := by
  sorry

/-- 2.2: McKean's dimension doubling: for a closed time set `A` with `2 dimH A ≤ d`, almost
surely `dimH X(A) = 2 dimH A`; `d` is the dimension of `E`. -/
theorem ae_dimH_image_eq_two_mul (hX : TauCeti.Probability.IsBrownian X P) {A : Set ℝ≥0}
    (hA : IsClosed A) (hdim : 2 * dimH A ≤ Module.finrank ℝ E) :
    ∀ᵐ ω ∂P, dimH ((fun t => X t ω) '' A) = 2 * dimH A := by
  sorry

/-- 2.3: in dimension at least two, almost surely the image of every time set with nonempty
interior has Hausdorff dimension `2`. -/
theorem ae_dimH_image_eq_two (hd : 2 ≤ Module.finrank ℝ E)
    (hX : TauCeti.Probability.IsBrownian X P) :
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
        TauCeti.lowerBoxDim ((fun t : ℝ≥0 => ((t : ℝ), B t ω)) '' I) = 3 / 2 ∧
        TauCeti.upperBoxDim ((fun t : ℝ≥0 => ((t : ℝ), B t ω)) '' I) = 3 / 2) := by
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
        TauCeti.upperBoxDim ({t | B t ω = c} ∩ I) ≤ 2⁻¹) ∧
      dimH {t | B t ω = c} ≤ 2⁻¹ := by
  sorry

/-- 4.4: almost surely, for every `T > 0`, the record times of linear Brownian motion in
`[0, T]` have Hausdorff dimension at least `1/2`. -/
theorem ae_le_dimH_recordTimes (hB : IsBrownianReal B P) :
    ∀ᵐ ω ∂P, ∀ T : ℝ≥0, 0 < T → 2⁻¹ ≤ dimH {t | t ≤ T ∧ ∀ s ≤ t, B s ω ≤ B t ω} := by
  sorry

end Linear

end TauCetiRoadmap.DimensionOfBrownianPaths
