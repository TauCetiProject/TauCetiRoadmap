import Mathlib.Probability.ProductMeasure

/-!
# First-passage percolation: time constant and shape theorem: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and each with `sorry`, the theorems of the README,
together with the simple definitions they need.

Edge weights on `ℤ^d = Fin d → ℤ` are functions `τ : Fin d × (Fin d → ℤ) → ℝ≥0`; the edge `(i, z)`
joins `z` and `z + eᵢ`. The weights are i.i.d. with a law `ν` on `ℝ≥0`: their joint law is
`Measure.infinitePi fun _ ↦ ν`. The time constant `μ` is defined from the means of passage times:
`timeConstantAt ν x = inf_{n ≥ 1} E T(0, n x) / n` on lattice points, and `timeConstantFun ν` on
`ℝ^d` is the limit of `timeConstantAt ν ⌊n y⌋ / n`. The wet region at time `t` is the set of
`y ∈ ℝ^d` whose lattice point `⌊y⌋` (coordinatewise) is reached from `0` by time `t`.

The lattice paths, travel times, passage times and the axial time constant are copied verbatim
from SubadditiveAndMultiplicativeErgodicTheorems §7.2, which owns them; each copy is to be
replaced by that declaration.
-/

noncomputable section

open MeasureTheory Filter Topology
open scoped ENNReal NNReal Pointwise

namespace TauCetiRoadmap.FirstPassagePercolationShapeTheorem

/-! ## Layer 1: the time constant in every direction -/

section Passage

variable {d : ℕ} [NeZero d]

/-- 1.1 (copied from SubadditiveAndMultiplicativeErgodicTheorems §7.2, to be replaced by that
declaration): the unit step in direction `i`, forward for `b = true` and backward for
`b = false`. -/
def stepVec (i : Fin d) (b : Bool) : Fin d → ℤ :=
  if b then Pi.single i 1 else -Pi.single i 1

/-- 1.1 (copied from SubadditiveAndMultiplicativeErgodicTheorems §7.2, to be replaced by that
declaration): the endpoint of the lattice path from `x` with the given steps. -/
def pathEnd (x : Fin d → ℤ) (p : List (Fin d × Bool)) : Fin d → ℤ :=
  x + (p.map fun s ↦ stepVec s.1 s.2).sum

/-- 1.1 (copied from SubadditiveAndMultiplicativeErgodicTheorems §7.2, to be replaced by that
declaration): the travel time of the lattice path from `x` with the given steps, for edge
weights `τ`. The edge `(i, z)` joins `z` and `z + eᵢ`. -/
def pathWeight (τ : Fin d × (Fin d → ℤ) → ℝ≥0) : (Fin d → ℤ) → List (Fin d × Bool) → ℝ≥0
  | _, [] => 0
  | x, s :: p => τ (s.1, if s.2 then x else x - Pi.single s.1 1) +
      pathWeight τ (x + stepVec s.1 s.2) p

/-- 1.1 (copied from SubadditiveAndMultiplicativeErgodicTheorems §7.2, to be replaced by that
declaration): the first-passage time from `x` to `y`, the infimum of travel times of lattice
paths. -/
def passageTime (τ : Fin d × (Fin d → ℤ) → ℝ≥0) (x y : Fin d → ℤ) : ℝ≥0 :=
  ⨅ p : {p : List (Fin d × Bool) // pathEnd x p = y}, pathWeight τ x p.1

/-- 1.1 (copied from SubadditiveAndMultiplicativeErgodicTheorems §7.2, to be replaced by that
declaration): the time constant along the first axis for i.i.d. edge weights of law `ν`,
`inf_{n ≥ 1} E T(0, n e₀) / n`, in `ℝ≥0∞`. -/
def timeConstant (ν : Measure ℝ≥0) : ℝ≥0∞ :=
  ⨅ (n : ℕ) (_ : 0 < n), (∫⁻ τ, (passageTime τ 0 (n • Pi.single 0 1) : ℝ≥0∞)
    ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν)) / n

end Passage

section TimeConstant

variable {d : ℕ}

/-- 1.1: the time constant in the lattice direction `x`, `inf_{n ≥ 1} E T(0, n x) / n`, in
`ℝ≥0∞`. At `x = e₀` it is `timeConstant ν`. -/
def timeConstantAt (ν : Measure ℝ≥0) (x : Fin d → ℤ) : ℝ≥0∞ :=
  ⨅ (n : ℕ) (_ : 0 < n), (∫⁻ τ, (passageTime τ 0 (n • x) : ℝ≥0∞)
    ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν)) / n

/-- 1.1: the time constant on `ℝ^d`, the limit of `timeConstantAt ν ⌊n y⌋ / n` as `n → ∞`, with
`⌊·⌋` taken coordinatewise. -/
def timeConstantFun (ν : Measure ℝ≥0) (y : Fin d → ℝ) : ℝ :=
  limUnder atTop fun n : ℕ ↦ (timeConstantAt ν fun i ↦ ⌊(n : ℝ) * y i⌋).toReal / n

/-- 1.1: **the time constant is a seminorm.** If the passage time to a neighbour has finite mean,
the time constant is finite in every lattice direction, the limit defining `timeConstantFun ν y`
exists for every `y`, `timeConstantFun ν` is a seminorm on `ℝ^d` that agrees with
`timeConstantAt ν` at lattice points, and it is invariant under permutations of the coordinates
and under changing the sign of one coordinate. -/
theorem exists_seminorm_eq_timeConstantFun [NeZero d] (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hν : ∫⁻ τ, (passageTime τ 0 (Pi.single (0 : Fin d) 1) : ℝ≥0∞)
      ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν) < ∞) :
    (∀ x : Fin d → ℤ, timeConstantAt ν x < ∞) ∧
    (∀ y : Fin d → ℝ, Tendsto (fun n : ℕ ↦ (timeConstantAt ν fun i ↦ ⌊(n : ℝ) * y i⌋).toReal / n)
      atTop (𝓝 (timeConstantFun ν y))) ∧
    (∃ p : Seminorm ℝ (Fin d → ℝ), ⇑p = timeConstantFun ν) ∧
    (∀ x : Fin d → ℤ, timeConstantFun ν (fun i ↦ (x i : ℝ)) = (timeConstantAt ν x).toReal) ∧
    (∀ (σ : Equiv.Perm (Fin d)) (y : Fin d → ℝ), timeConstantFun ν (y ∘ σ) = timeConstantFun ν y) ∧
    (∀ (i : Fin d) (y : Fin d → ℝ),
      timeConstantFun ν (Function.update y i (-y i)) = timeConstantFun ν y) := by
  sorry

/-- 1.2: **the time constant is zero or a norm.** If the passage time to a neighbour has finite
mean, `μ(e₀) ‖y‖ ≤ μ(y) ≤ μ(e₀) ‖y‖₁` for every `y ∈ ℝ^d`, where `‖y‖` is the largest and
`‖y‖₁` the sum of the `|yᵢ|`, and `μ(e₀)` is the axial time constant. -/
theorem timeConstant_mul_norm_le_timeConstantFun [NeZero d] (ν : Measure ℝ≥0)
    [IsProbabilityMeasure ν]
    (hν : ∫⁻ τ, (passageTime τ 0 (Pi.single (0 : Fin d) 1) : ℝ≥0∞)
      ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν) < ∞) (y : Fin d → ℝ) :
    (timeConstant (d := d) ν).toReal * ‖y‖ ≤ timeConstantFun ν y ∧
    timeConstantFun ν y ≤ (timeConstant (d := d) ν).toReal * ∑ i, |y i| := by
  sorry

/-- 1.3: **the limit in each lattice direction.** If the passage time to a neighbour has finite
mean, then almost surely, for every lattice point `x` at once, `T(0, n x) / n` converges to the
real value of `timeConstantAt ν x`, and for every `x` it converges to it in `L¹`. -/
theorem tendsto_passageTime_div_timeConstantAt [NeZero d] (ν : Measure ℝ≥0)
    [IsProbabilityMeasure ν]
    (hν : ∫⁻ τ, (passageTime τ 0 (Pi.single (0 : Fin d) 1) : ℝ≥0∞)
      ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν) < ∞) :
    (∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν), ∀ x : Fin d → ℤ,
      Tendsto (fun n : ℕ ↦ (passageTime τ 0 (n • x) : ℝ) / n) atTop
        (𝓝 (timeConstantAt ν x).toReal)) ∧
    ∀ x : Fin d → ℤ, Tendsto (fun n : ℕ ↦ ∫ τ, |(passageTime τ 0 (n • x) : ℝ) / n -
        (timeConstantAt ν x).toReal| ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν))
      atTop (𝓝 0) := by
  sorry

/-! ## Layer 2: bounds on the time constant -/

/-- 2.1: **Hammersley–Welsh.** In dimension `d ≥ 2`, if the weights have finite mean and their
law is not a point mass, the time constant is strictly smaller than the mean weight. -/
theorem timeConstant_lt_lintegral [NeZero d] (hd : 2 ≤ d) (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hmean : ∫⁻ t, (t : ℝ≥0∞) ∂ν < ∞) (hν : ∀ c : ℝ≥0, ν ≠ Measure.dirac c) :
    timeConstant (d := d) ν < ∫⁻ t, (t : ℝ≥0∞) ∂ν := by
  sorry

/-- 2.2: **positivity of the time constant.** If `(2d − 1) ν{0} < 1`, then almost surely
`T(0, n e₀) ≥ c n` for all large `n`, for a constant `c > 0`, and the time constant is
positive. -/
theorem timeConstant_pos [NeZero d] (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (h0 : ((2 * d - 1 : ℕ) : ℝ≥0∞) * ν {0} < 1) :
    0 < timeConstant (d := d) ν ∧
    ∃ c : ℝ≥0, 0 < c ∧ ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν),
      ∀ᶠ n : ℕ in atTop, c * n ≤ passageTime τ 0 (n • Pi.single 0 1) := by
  sorry

/-! ## Layer 3: the shape theorem -/

/-- 3.1: **local bound on passage times.** Under an exponential moment there is a constant `C`
such that, for every `ε > 0`, almost surely `T(x, y) ≤ C ε ‖x‖₁` for all lattice points `x, y`
with `‖x − y‖₁ ≤ ε ‖x‖₁` and `‖x‖₁` large. -/
theorem exists_passageTime_le_of_near (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hexp : ∃ s : ℝ, 0 < s ∧ Integrable (fun t : ℝ≥0 ↦ Real.exp (s * t)) ν) :
    ∃ C : ℝ, ∀ ε : ℝ, 0 < ε → ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν),
      ∃ R : ℝ, ∀ x y : Fin d → ℤ, R ≤ ∑ i, |(x i : ℝ)| →
        ∑ i, |(y i : ℝ) - x i| ≤ ε * ∑ i, |(x i : ℝ)| →
          (passageTime τ x y : ℝ) ≤ C * ε * ∑ i, |(x i : ℝ)| := by
  sorry

/-- 3.2: **uniform convergence in all directions.** Under an exponential moment, almost surely
`|T(0, x) − μ(x)| / ‖x‖₁ → 0` as `x` leaves every finite subset of `ℤ^d`. -/
theorem tendsto_passageTime_sub_timeConstantFun (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hexp : ∃ s : ℝ, 0 < s ∧ Integrable (fun t : ℝ≥0 ↦ Real.exp (s * t)) ν) :
    ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν),
      Tendsto (fun x : Fin d → ℤ ↦
        |(passageTime τ 0 x : ℝ) - timeConstantFun ν (fun i ↦ (x i : ℝ))| / ∑ i, |(x i : ℝ)|)
        cofinite (𝓝 0) := by
  sorry

/-- 3.3: the limit shape `{y | μ(y) ≤ 1}`. -/
def limitShape (ν : Measure ℝ≥0) : Set (Fin d → ℝ) :=
  {y | timeConstantFun ν y ≤ 1}

/-- 3.3: the wet region at time `t`: the points of `ℝ^d` whose coordinatewise integer part is
reached from the origin by time `t`. -/
def wetRegion (τ : Fin d × (Fin d → ℤ) → ℝ≥0) (t : ℝ) : Set (Fin d → ℝ) :=
  {y | (passageTime τ 0 (fun i ↦ ⌊y i⌋) : ℝ) ≤ t}

/-- 3.3: **the shape theorem.** Under an exponential moment and a positive time constant, for
every `0 < ε < 1`, almost surely `(1 − ε) B_μ ⊆ B(t) / t ⊆ (1 + ε) B_μ` for all large `t`. -/
theorem shape_theorem [NeZero d] (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hexp : ∃ s : ℝ, 0 < s ∧ Integrable (fun t : ℝ≥0 ↦ Real.exp (s * t)) ν)
    (hpos : 0 < timeConstant (d := d) ν) {ε : ℝ} (hε : 0 < ε) (hε1 : ε < 1) :
    ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν), ∀ᶠ t in atTop,
      (1 - ε) • limitShape (d := d) ν ⊆ t⁻¹ • wetRegion τ t ∧
        t⁻¹ • wetRegion τ t ⊆ (1 + ε) • limitShape (d := d) ν := by
  sorry

/-- 3.4: **the shape theorem for a zero time constant.** Under an exponential moment, if the time
constant vanishes, almost surely `B(t) / t` contains every ball centred at the origin for all
large `t`. -/
theorem closedBall_subset_wetRegion_of_timeConstant_eq_zero [NeZero d] (ν : Measure ℝ≥0)
    [IsProbabilityMeasure ν]
    (hexp : ∃ s : ℝ, 0 < s ∧ Integrable (fun t : ℝ≥0 ↦ Real.exp (s * t)) ν)
    (h0 : timeConstant (d := d) ν = 0) :
    ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν), ∀ M : ℝ, ∀ᶠ t in atTop,
      Metric.closedBall (0 : Fin d → ℝ) M ⊆ t⁻¹ • wetRegion τ t := by
  sorry

/-- 3.5: **a moment condition is necessary.** If the `d`-th moment of the smallest weight of the
`2d` edges at the origin is infinite, then almost surely, for every `C`, infinitely many lattice
points `x` have `T(0, x) > C ‖x‖₁`. -/
theorem frequently_lt_passageTime_of_lintegral_eq_top (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (hmin : ∫⁻ τ, ((⨅ i : Fin d, min (τ (i, 0)) (τ (i, -Pi.single i 1)) : ℝ≥0) : ℝ≥0∞) ^ d
      ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν) = ∞) :
    ∀ᵐ τ ∂(Measure.infinitePi fun _ : Fin d × (Fin d → ℤ) ↦ ν), ∀ C : ℝ,
      ∃ᶠ x in cofinite, C * ∑ i, |(x i : ℝ)| < passageTime τ 0 x := by
  sorry

end TimeConstant

end TauCetiRoadmap.FirstPassagePercolationShapeTheorem
