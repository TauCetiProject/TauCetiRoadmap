import Mathlib
import TauCeti.Analysis.Complex.Laurent.Basic
import TauCeti.Analysis.Complex.Laurent.Series
import TauCeti.Analysis.Complex.Laurent.Expansion
import TauCeti.Analysis.Contour.Residue.Basic
import TauCeti.Analysis.Contour.Residue.Theorem

/-!
# The Z-transform in one and two dimensions (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the prose corollaries of the README are targets of the same standing, stated in prose.

The bilateral Z-transform of a sequence `x : ℤ → ℂ` is `∑' n : ℤ, x n * z ^ (-n)`, in the
engineering convention with negative powers of `z`. `HasZTransform x z w` says that `z ≠ 0`, that
the family is summable, and that its sum is `w`; `bilateralZTransform x z` is the total sum, which
equals `0` where the family is not summable and equals `x 0` at `z = 0` (since `0 ^ 0 = 1` and
every nonzero-index term vanishes), while `HasZTransform` and `ZTransformConvergent` exclude
`z = 0` and no statement uses the total function outside `zROC x`. The unilateral transform of
`x : ℕ → ℂ` is the bilateral transform of its extension by zero to negative indices, `zeroExtend x`.
The bare name `zTransform` is not used. The relation with Tau Ceti's
`TauCeti.Probability.pgf` is stated in README §1.4.

The radii of convergence are in `ℝ≥0∞`, through Mathlib's `FormalMultilinearSeries.radius`:
`innerRadius x` is the reciprocal of the radius of `∑ x n wⁿ` and `outerRadius x` the radius of
`∑ x (-m) wᵐ`. The full absolute-convergence set `zROC x` lies between the closed annulus
`innerRadius x ≤ ‖z‖ ≤ outerRadius x` (`z ≠ 0`) and its open interior
`interior (zROC x) = {z ≠ 0 | innerRadius x < ‖z‖ < outerRadius x}`; holomorphy and termwise
differentiation hold on `interior (zROC x)`, whereas boundary circles may still lie in `zROC x`.

Two-dimensional sequences are functions `ℤ × ℤ → ℂ`, and the two variables are a pair `ℂ × ℂ`.
Polynomials in two variables are `MvPolynomial (Fin 2) ℂ`, written in the delay variables.

Every theorem below is a target with a `sorry` proof; the definitions have real bodies. The
Schur–Cohn definitions and reduction theorem are owned by `RouthHurwitzAndStablePolynomials`
§§4.1–4.2; the general row conditions of the Jury table (4.5) are stated in prose in `README.md`,
following Jury (1964) §3.9, eqs. (3.76)–(3.78).
-/

noncomputable section

open Complex Filter Set Polynomial
open scoped Topology ENNReal Real DiscreteConvolution

namespace TauCetiRoadmap.ZTransformInOneAndTwoDimensions

/-! ## Layer 1: definitions, convergence and regions of convergence -/

/-- The extension by zero of a sequence on `ℕ` to a sequence on `ℤ`. -/
def zeroExtend (x : ℕ → ℂ) : ℤ → ℂ := fun n ↦ if 0 ≤ n then x n.toNat else 0

/-- **1.1** `HasZTransform x z w`: `z ≠ 0`, the family `n ↦ x n * z ^ (-n)` is summable over `ℤ`,
and its sum is `w`. -/
def HasZTransform (x : ℤ → ℂ) (z w : ℂ) : Prop :=
  z ≠ 0 ∧ Summable (fun n : ℤ ↦ x n * z ^ (-n)) ∧ ∑' n : ℤ, x n * z ^ (-n) = w

/-- **1.1** The bilateral Z-transform, the sum of `x n * z ^ (-n)` over `ℤ`. -/
def bilateralZTransform (x : ℤ → ℂ) (z : ℂ) : ℂ := ∑' n : ℤ, x n * z ^ (-n)

/-- **1.1** The unilateral Z-transform of a sequence on `ℕ`. -/
def unilateralZTransform (x : ℕ → ℂ) (z : ℂ) : ℂ := bilateralZTransform (zeroExtend x) z

/-- **1.1** Convergence of the bilateral Z-transform at `z`. -/
def ZTransformConvergent (x : ℤ → ℂ) (z : ℂ) : Prop := ∃ w, HasZTransform x z w

/-- **1.1** The region of absolute convergence. -/
def zROC (x : ℤ → ℂ) : Set ℂ := {z | ZTransformConvergent x z}

/-- **1.2** The inner radius of the region of convergence, in `ℝ≥0∞`. -/
def innerRadius (x : ℤ → ℂ) : ℝ≥0∞ :=
  ((FormalMultilinearSeries.ofScalars ℂ fun n : ℕ ↦ x n).radius)⁻¹

/-- **1.2** The outer radius of the region of convergence, in `ℝ≥0∞`. -/
def outerRadius (x : ℤ → ℂ) : ℝ≥0∞ :=
  (FormalMultilinearSeries.ofScalars ℂ fun m : ℕ ↦ x (-(m : ℤ))).radius

/-- **1.1** The unilateral transform is the sum over `ℕ`. -/
theorem hasZTransform_zeroExtend_iff (x : ℕ → ℂ) (z w : ℂ) :
    HasZTransform (zeroExtend x) z w ↔
      z ≠ 0 ∧ Summable (fun n : ℕ ↦ x n * z ^ (-(n : ℤ))) ∧
        ∑' n : ℕ, x n * z ^ (-(n : ℤ)) = w :=
  sorry

/-- **1.2** Convergence depends only on `‖z‖`. -/
theorem zTransformConvergent_iff_norm {x : ℤ → ℂ} {z z' : ℂ} (h : ‖z‖ = ‖z'‖) :
    ZTransformConvergent x z ↔ ZTransformConvergent x z' :=
  sorry

/-- **1.2** The interior of the region of convergence is the open annulus between the two radii. -/
theorem interior_zROC_eq (x : ℤ → ℂ) :
    interior (zROC x) =
      {z : ℂ | z ≠ 0 ∧ innerRadius x < (‖z‖₊ : ℝ≥0∞) ∧ (‖z‖₊ : ℝ≥0∞) < outerRadius x} :=
  sorry

/-- **1.2** Every point of `zROC x` lies in the closed annulus between the two radii. -/
theorem zROC_subset_closedAnnulus (x : ℤ → ℂ) {z : ℂ} (hz : z ∈ zROC x) :
    z ≠ 0 ∧ innerRadius x ≤ (‖z‖₊ : ℝ≥0∞) ∧ (‖z‖₊ : ℝ≥0∞) ≤ outerRadius x :=
  sorry

/-- **1.2** The interior of the region of convergence of a unilateral transform is the open
exterior of a disc. -/
theorem interior_zROC_zeroExtend_eq (x : ℕ → ℂ) :
    interior (zROC (zeroExtend x)) =
      {z : ℂ | z ≠ 0 ∧ innerRadius (zeroExtend x) < (‖z‖₊ : ℝ≥0∞)} :=
  sorry

/-- **1.3** The transform is holomorphic on the interior of its region of convergence. -/
theorem analyticOnNhd_bilateralZTransform (x : ℤ → ℂ) :
    AnalyticOnNhd ℂ (bilateralZTransform x) (interior (zROC x)) :=
  sorry

/-- **1.3** When the interior of the region of convergence is nonempty, the transform is a Laurent
series on that open annulus, with coefficients `a k = x (-k)`. -/
theorem hasLaurentSeriesOnAnnulus_bilateralZTransform (x : ℤ → ℂ)
    (h : (interior (zROC x)).Nonempty) :
    TauCeti.HasLaurentSeriesOnAnnulus (bilateralZTransform x) (fun k ↦ x (-k)) 0
      (innerRadius x).toReal (outerRadius x) :=
  sorry

/-- **1.3** The derivative of the transform on the interior of its region of convergence. -/
theorem deriv_bilateralZTransform {x : ℤ → ℂ} {z : ℂ} (hz : z ∈ interior (zROC x)) :
    deriv (bilateralZTransform x) z = ∑' n : ℤ, (-n : ℂ) * x n * z ^ (-n - 1) :=
  sorry

/-- **1.4** The impulse `δ₀` has transform `1` everywhere except `0`. -/
theorem bilateralZTransform_delta (z : ℂ) (hz : z ≠ 0) :
    HasZTransform (fun n : ℤ ↦ if n = 0 then 1 else 0) z 1 :=
  sorry

/-- **1.4** The geometric sequence `aⁿ u(n)` has transform `z / (z - a)` for `‖a‖ < ‖z‖`. -/
theorem hasZTransform_geometric (a z : ℂ) (h : ‖a‖ < ‖z‖) :
    HasZTransform (zeroExtend fun n : ℕ ↦ a ^ n) z (z / (z - a)) :=
  sorry

/-- **1.4** The unit step has transform `z / (z - 1)` for `1 < ‖z‖`. -/
theorem hasZTransform_unitStep (z : ℂ) (h : 1 < ‖z‖) :
    HasZTransform (zeroExtend fun _ : ℕ ↦ 1) z (z / (z - 1)) :=
  sorry

/-- **1.4** The sequence `n aⁿ u(n)` has transform `a z / (z - a)²` for `‖a‖ < ‖z‖`. -/
theorem hasZTransform_natCast_mul_geometric (a z : ℂ) (h : ‖a‖ < ‖z‖) :
    HasZTransform (zeroExtend fun n : ℕ ↦ n * a ^ n) z (a * z / (z - a) ^ 2) :=
  sorry

/-- **1.4** The anticausal geometric sequence `x n = -aⁿ` for `n ≤ -1`, `0` otherwise, has
transform `z / (z - a)` for `0 < ‖z‖ < ‖a‖`. -/
theorem hasZTransform_anticausal_geometric (a z : ℂ) (hz : z ≠ 0) (h : ‖z‖ < ‖a‖) :
    HasZTransform (fun n : ℤ ↦ if n ≤ -1 then -(a ^ n) else 0) z (z / (z - a)) :=
  sorry

/-! ## Layer 2: operational rules and convolution -/

/-- **2.1** The delay rule: the transform of `n ↦ x (n - k)` is `z ^ (-k)` times the transform. -/
theorem hasZTransform_shift (x : ℤ → ℂ) (k : ℤ) {z w : ℂ} :
    HasZTransform (fun n ↦ x (n - k)) z (z ^ (-k) * w) ↔ HasZTransform x z w :=
  sorry

/-- **2.1** The unilateral advance rule. -/
theorem hasZTransform_advance (x : ℕ → ℂ) (k : ℕ) {z w : ℂ}
    (h : HasZTransform (zeroExtend x) z w) :
    HasZTransform (zeroExtend fun n ↦ x (n + k)) z
      (z ^ k * (w - ∑ j ∈ Finset.range k, x j * z ^ (-(j : ℤ)))) :=
  sorry

/-- **2.1** Modulation: the transform of `aⁿ x n` at `z` is the transform of `x` at `z / a`. -/
theorem hasZTransform_modulation (x : ℤ → ℂ) {a : ℂ} (ha : a ≠ 0) (z w : ℂ) :
    HasZTransform (fun n ↦ a ^ n * x n) z w ↔ HasZTransform x (z / a) w :=
  sorry

/-- **2.1** Time reversal: the transform of `n ↦ x (-n)` at `z` is the transform of `x` at
`z⁻¹`. -/
theorem hasZTransform_reversal (x : ℤ → ℂ) {z : ℂ} (hz : z ≠ 0) (w : ℂ) :
    HasZTransform (fun n ↦ x (-n)) z w ↔ HasZTransform x z⁻¹ w :=
  sorry

/-- **2.2** Multiplication by `n`: on the interior of the region of convergence, the transform of
`n * x n` is `-z` times the derivative. -/
theorem hasZTransform_intCast_mul {x : ℤ → ℂ} {z : ℂ} (hz : z ∈ interior (zROC x)) :
    HasZTransform (fun n ↦ (n : ℂ) * x n) z (-z * deriv (bilateralZTransform x) z) :=
  sorry

/-- **2.2** Accumulation: for a causal sequence and `1 < ‖z‖`, `z ∈ zROC x`, the transform of the
partial sums is `z / (z - 1)` times the transform. -/
theorem hasZTransform_accumulation (x : ℕ → ℂ) {z : ℂ} (hz : 1 < ‖z‖)
    (hx : z ∈ zROC (zeroExtend x)) :
    HasZTransform (zeroExtend fun n ↦ ∑ k ∈ Finset.range (n + 1), x k) z
      (z / (z - 1) * unilateralZTransform x z) :=
  sorry

/-- **2.3** The convolution theorem on `ℤ`: the convolution `x ⋆ᵣ₊ y` exists everywhere and its
transform is the product. -/
theorem hasZTransform_addRingConvolution {x y : ℤ → ℂ} {z : ℂ}
    (hx : z ∈ zROC x) (hy : z ∈ zROC y) :
    DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) x y ∧
      HasZTransform (x ⋆ᵣ₊ y) z (bilateralZTransform x z * bilateralZTransform y z) :=
  sorry

/-- **2.4** The initial-value theorem: `x 0` is the limit of the unilateral transform at
infinity. -/
theorem tendsto_unilateralZTransform_cocompact (x : ℕ → ℂ)
    (h : ∃ z, z ∈ zROC (zeroExtend x)) :
    Tendsto (unilateralZTransform x) (cocompact ℂ) (𝓝 (x 0)) :=
  sorry

/-- **2.4** The final-value theorem: if the unilateral transform converges somewhere and
`(z - 1) X(z)` extends holomorphically to a neighbourhood of the closed exterior `1 ≤ ‖z‖`, then
`x n → F 1`. -/
theorem tendsto_finalValue (x : ℕ → ℂ) (hroc : ∃ z, z ∈ zROC (zeroExtend x)) {F : ℂ → ℂ}
    (hF : AnalyticOnNhd ℂ F {z : ℂ | 1 ≤ ‖z‖})
    (hXF : ∀ z ∈ zROC (zeroExtend x), F z = (z - 1) * unilateralZTransform x z) :
    Tendsto x atTop (𝓝 (F 1)) :=
  sorry

/-! ## Layer 3: inversion, uniqueness and the Fourier bridge -/

/-- **3.1** Inversion: on any circle in the region of convergence, `x n` is the Laurent
coefficient of order `-n`. -/
theorem eq_circleLaurentCoeff_neg {x : ℤ → ℂ} {r : ℝ} (hr : 0 < r)
    (h : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC x) (n : ℤ) :
    x n = TauCeti.circleLaurentCoeff (bilateralZTransform x) 0 r (-n) :=
  sorry

/-- **3.1** Explicit contour-integral inversion formula:
`x n = (2πi)⁻¹ ∮_{|z| = r} X(z) z^(n - 1) dz` on any circle `‖z‖ = r` in the region of
convergence. -/
theorem eq_circleIntegral {x : ℤ → ℂ} {r : ℝ} (hr : 0 < r)
    (h : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC x) (n : ℤ) :
    x n = (2 * Real.pi * Complex.I)⁻¹ *
      circleIntegral (fun z ↦ bilateralZTransform x z * z ^ (n - 1)) 0 r :=
  sorry

/-- **3.1** Uniqueness. -/
theorem eq_of_bilateralZTransform_eqOn {x y : ℤ → ℂ} {r : ℝ} (hr : 0 < r)
    (hx : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC x) (hy : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC y)
    (h : ∀ z : ℂ, ‖z‖ = r → bilateralZTransform x z = bilateralZTransform y z) :
    x = y :=
  sorry

/-- **3.1** Uniqueness of the unilateral Z-transform on any circle inside both exterior regions
of convergence. -/
theorem eq_of_unilateralZTransform_eqOn {x y : ℕ → ℂ} {r : ℝ} (hr : 0 < r)
    (hx : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC (zeroExtend x))
    (hy : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC (zeroExtend y))
    (h : ∀ z : ℂ, ‖z‖ = r → unilateralZTransform x z = unilateralZTransform y z) :
    x = y :=
  sorry

/-- **3.2** Inversion by residues: if `F` agrees with `bilateralZTransform x` on the circle
`‖z‖ = r` inside `zROC x`, and `z ↦ F z * z ^ (n - 1)` is meromorphic on the closed disc of
radius `r` with all poles (points of negative meromorphic order) in the finite set `S` inside
the open disc, then `x n` is the sum of the residues over `S`. -/
theorem eq_sum_residue {x : ℤ → ℂ} {r : ℝ} (hr : 0 < r)
    (h : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC x) (n : ℤ) (F : ℂ → ℂ)
    (hF : ∀ z : ℂ, ‖z‖ = r → F z = bilateralZTransform x z) (S : Finset ℂ)
    (hm : MeromorphicOn (fun z ↦ F z * z ^ (n - 1)) (Metric.closedBall 0 r))
    (hS : (S : Set ℂ) ⊆ Metric.ball 0 r)
    (hpole : ∀ z ∈ Metric.closedBall (0 : ℂ) r,
      meromorphicOrderAt (fun z ↦ F z * z ^ (n - 1)) z < 0 → z ∈ S) :
    x n = ∑ s ∈ S, TauCeti.Contour.residue (fun z ↦ F z * z ^ (n - 1)) s :=
  sorry

local instance : Fact (0 < 2 * Real.pi) := ⟨Real.two_pi_pos⟩

/-- **3.3** The Fourier bridge: when the unit circle lies in the region of convergence, `x n` is
the `(-n)`-th Fourier coefficient of `θ ↦ X (e^{iθ})` on `AddCircle (2π)`. -/
theorem eq_fourierCoeff_comp_toCircle {x : ℤ → ℂ}
    (h : ∀ z : ℂ, ‖z‖ = 1 → z ∈ zROC x) (n : ℤ) :
    x n = AddCircle.fourierCoeff (T := 2 * Real.pi)
      (fun θ ↦ bilateralZTransform x ((AddCircle.toCircle θ : Circle) : ℂ)) (-n) :=
  sorry

/-- **3.3** Parseval's identity on a circle of radius `r` in the region of convergence. -/
theorem hasSum_parseval {x : ℤ → ℂ} {r : ℝ} (hr : 0 < r)
    (h : ∀ z : ℂ, ‖z‖ = r → z ∈ zROC x) :
    HasSum (fun n : ℤ ↦ ‖x n‖ ^ 2 * r ^ (-2 * n))
      ((2 * Real.pi)⁻¹ * ∫ θ in (0 : ℝ)..2 * Real.pi,
        ‖bilateralZTransform x (r * Complex.exp (θ * I))‖ ^ 2) :=
  sorry

/-! ## Layer 4: rational transforms, difference equations and stability -/

/-- **4.2** A sequence `x : ℕ → ℂ` satisfies the linear recurrence with coefficients
`a 0, …, a d` (`a 0 ≠ 0`) and forcing `g` when `∑_{j=0}^{d} a j * x (n + d - j) = g (n + d)`. -/
def SatisfiesRecurrence (d : ℕ) (a : ℕ → ℂ) (g x : ℕ → ℂ) : Prop :=
  ∀ n : ℕ, ∑ j ∈ Finset.range (d + 1), a j * x (n + d - j) = g (n + d)

/-- **4.3** The transfer function `H(z) = C (z I - A)⁻¹ B + D` of a discrete-time state-space
system. -/
def stateSpaceTransfer {ι μ ν : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (B : Matrix ι μ ℂ) (C : Matrix ν ι ℂ) (D : Matrix ν μ ℂ) (z : ℂ) :
    Matrix ν μ ℂ :=
  C * (z • (1 : Matrix ι ι ℂ) - A)⁻¹ * B + D

/-- **4.4** A convolution system `h` is BIBO stable when, for every bounded input `u`, the
convolution `h ⋆ u` exists at every point and is bounded. -/
def IsBIBOStable (h : ℤ → ℂ) : Prop :=
  ∀ u : ℤ → ℂ, Bornology.IsBounded (range u) →
    DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) h u ∧
      Bornology.IsBounded (range (h ⋆ᵣ₊ u))

/-- **4.1** A proper rational function `B(z) / A(z)` (`B.natDegree ≤ A.natDegree`, `A ≠ 0`) is
the unilateral transform of a causal sequence on the exterior of the disc through the outermost
root of `A`. -/
theorem exists_hasZTransform_rational (B A : ℂ[X]) (hA : A ≠ 0)
    (hdeg : B.natDegree ≤ A.natDegree) :
    ∃ x : ℕ → ℂ, ∀ z : ℂ, z ≠ 0 → (∀ w : ℂ, A.IsRoot w → ‖w‖ < ‖z‖) →
      HasZTransform (zeroExtend x) z (B.eval z / A.eval z) :=
  sorry

/-- **4.1** Any rational function `B(z) / A(z)` (`A ≠ 0`, possibly improper) is the bilateral
transform of a sequence supported on `n ≥ -N` for some `N : ℕ`, on the exterior of the disc
through the outermost root of `A`. -/
theorem exists_hasZTransform_rational_bilateral (B A : ℂ[X]) (hA : A ≠ 0) :
    ∃ x : ℤ → ℂ, (∃ N : ℕ, ∀ n : ℤ, n < -(N : ℤ) → x n = 0) ∧
      ∀ z : ℂ, z ≠ 0 → (∀ w : ℂ, A.IsRoot w → ‖w‖ < ‖z‖) →
        HasZTransform x z (B.eval z / A.eval z) :=
  sorry

/-- **4.2** The transform of the solution of a recurrence is rational in the transforms of the
forcing and the initial data. -/
theorem unilateralZTransform_recurrence {d : ℕ} {a : ℕ → ℂ} {g x : ℕ → ℂ} (ha : a 0 ≠ 0)
    (hrec : SatisfiesRecurrence d a g x) {z : ℂ} (hx : z ∈ zROC (zeroExtend x))
    (hg : z ∈ zROC (zeroExtend g)) :
    (∑ j ∈ Finset.range (d + 1), a j * z ^ (-(j : ℤ))) * unilateralZTransform x z =
      unilateralZTransform g z - ∑ j ∈ Finset.range d, g j * z ^ (-(j : ℤ)) +
        ∑ j ∈ Finset.range d, ∑ k ∈ Finset.range (j + 1),
          a k * x (j - k) * z ^ (-(j : ℤ)) :=
  sorry

/-- **4.3** Outside the spectral radius of `A`, the state-space transfer function equals the
Markov-parameter Z-transform series `D + ∑' k : ℕ, z ^ (-(k + 1 : ℤ)) • (C * A ^ k * B)`. -/
theorem stateSpaceTransfer_eq_tsum {ι μ ν : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype μ] [Fintype ν] (A : Matrix ι ι ℂ) (B : Matrix ι μ ℂ)
    (C : Matrix ν ι ℂ) (D : Matrix ν μ ℂ) (z : ℂ)
    (hz : spectralRadius ℂ A < (‖z‖₊ : ℝ≥0∞)) :
    stateSpaceTransfer A B C D z =
      D + ∑' k : ℕ, z ^ (-(k + 1 : ℤ)) • (C * A ^ k * B) :=
  sorry

/-- **4.4** A causal rational filter is BIBO stable iff every pole of `B / A` lies in the open
unit disc: when `B ≠ 0`, every root of `A` whose multiplicity in `A` exceeds its multiplicity
in `B` satisfies `‖w‖ < 1`. -/
theorem isBIBOStable_iff_poles_in_unitDisc (B A : ℂ[X]) (hA : A ≠ 0) (x : ℕ → ℂ)
    (hx : ∀ z : ℂ, z ≠ 0 → (∀ w : ℂ, A.IsRoot w → ‖w‖ < ‖z‖) →
      HasZTransform (zeroExtend x) z (B.eval z / A.eval z)) :
    IsBIBOStable (zeroExtend x) ↔
      ∀ w : ℂ, A.IsRoot w → B ≠ 0 →
        analyticOrderNatAt (fun z ↦ B.eval z) w < analyticOrderNatAt (fun z ↦ A.eval z) w →
          ‖w‖ < 1 :=
  sorry

/-- **4.5** The Jury conditions in degree two (`n = 2` of Jury 1964, (3.78)): every complex root
of `X² + b X + c` has modulus less than `1` iff `|c| < 1` and `|b| < 1 + c`. -/
theorem isSchurStablePoly_quadratic_iff (b c : ℝ) :
    (∀ z : ℂ, ((X ^ 2 + C b * X + C c : ℝ[X]).map (algebraMap ℝ ℂ)).IsRoot z → ‖z‖ < 1) ↔
      |c| < 1 ∧ |b| < 1 + c :=
  sorry

/-- **4.5** The Jury conditions in degree three (`n = 3` of (3.77)–(3.78)): every complex root of
`X³ + a X² + b X + c` has modulus less than `1` iff `|c| < 1`, `1 + a + b + c > 0`,
`1 - a + b - c > 0` and `|b - a c| < 1 - c²`. -/
theorem isSchurStablePoly_cubic_iff (a b c : ℝ) :
    (∀ z : ℂ,
      ((X ^ 3 + C a * X ^ 2 + C b * X + C c : ℝ[X]).map (algebraMap ℝ ℂ)).IsRoot z → ‖z‖ < 1) ↔
      |c| < 1 ∧ 0 < 1 + a + b + c ∧ 0 < 1 - a + b - c ∧ |b - a * c| < 1 - c ^ 2 :=
  sorry

/-- **4.5** The Jury conditions in degree four (`n = 4` of (3.77)–(3.78)): every complex root of
`X⁴ + a X³ + b X² + c X + d` has modulus less than `1` iff `|d| < 1`,
`1 + a + b + c + d > 0`, `1 - a + b - c + d > 0`, `|b₃| < |b₀|` and `|c₂| < |c₀|`, where
`(b₀, b₁, b₂, b₃)` and `(c₀, c₁, c₂)` are rows 3 and 5 of the constant-first table. -/
theorem isSchurStablePoly_quartic_iff (a b c d : ℝ) :
    (∀ z : ℂ,
      ((X ^ 4 + C a * X ^ 3 + C b * X ^ 2 + C c * X + C d : ℝ[X]).map
        (algebraMap ℝ ℂ)).IsRoot z → ‖z‖ < 1) ↔
      let b₀ := 1 - d ^ 2
      let b₁ := a - c * d
      let b₂ := b * (1 - d)
      let b₃ := c - a * d
      |d| < 1 ∧ 0 < 1 + a + b + c + d ∧ 0 < 1 - a + b - c + d ∧
        |b₃| < |b₀| ∧ |b₀ * b₂ - b₃ * b₁| < |b₀ ^ 2 - b₃ ^ 2| :=
  sorry

/-! ## Layer 5: the 2D Z-transform -/

/-- **5.1** `Has2DZTransform x z w`: `z.1 ≠ 0`, `z.2 ≠ 0`, the family
`(n₁, n₂) ↦ x (n₁, n₂) * z.1 ^ (-n₁) * z.2 ^ (-n₂)` is summable over `ℤ × ℤ`, and its sum is
`w`. -/
def Has2DZTransform (x : ℤ × ℤ → ℂ) (z : ℂ × ℂ) (w : ℂ) : Prop :=
  z.1 ≠ 0 ∧ z.2 ≠ 0 ∧
    Summable (fun n : ℤ × ℤ ↦ x n * z.1 ^ (-n.1) * z.2 ^ (-n.2)) ∧
      ∑' n : ℤ × ℤ, x n * z.1 ^ (-n.1) * z.2 ^ (-n.2) = w

/-- **5.1** The 2D bilateral Z-transform. -/
def bilateral2DZTransform (x : ℤ × ℤ → ℂ) (z : ℂ × ℂ) : ℂ :=
  ∑' n : ℤ × ℤ, x n * z.1 ^ (-n.1) * z.2 ^ (-n.2)

/-- **5.1** The region of absolute convergence of the 2D transform. -/
def zROC2D (x : ℤ × ℤ → ℂ) : Set (ℂ × ℂ) := {z | ∃ w, Has2DZTransform x z w}

/-- **5.1** The extension by zero of a first-quadrant sequence. -/
def zeroExtend2D (x : ℕ × ℕ → ℂ) : ℤ × ℤ → ℂ :=
  fun n ↦ if 0 ≤ n.1 ∧ 0 ≤ n.2 then x (n.1.toNat, n.2.toNat) else 0

/-- **5.2** The region of convergence is invariant under phase rotations (Reinhardt symmetry). -/
theorem mem_zROC2D_iff_norm {x : ℤ × ℤ → ℂ} {z z' : ℂ × ℂ}
    (h1 : ‖z.1‖ = ‖z'.1‖) (h2 : ‖z.2‖ = ‖z'.2‖) :
    z ∈ zROC2D x ↔ z' ∈ zROC2D x :=
  sorry

/-- **5.2** The region of convergence is logarithmically convex. -/
theorem logConvex_zROC2D (x : ℤ × ℤ → ℂ) {z w : ℂ × ℂ} (hz : z ∈ zROC2D x) (hw : w ∈ zROC2D x)
    {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {v : ℂ × ℂ} (hv1 : v.1 ≠ 0) (hv2 : v.2 ≠ 0)
    (hlog1 : Real.log ‖v.1‖ = t * Real.log ‖z.1‖ + (1 - t) * Real.log ‖w.1‖)
    (hlog2 : Real.log ‖v.2‖ = t * Real.log ‖z.2‖ + (1 - t) * Real.log ‖w.2‖) :
    v ∈ zROC2D x :=
  sorry

/-- **5.3** The 2D transform is holomorphic on the interior of its region of convergence. -/
theorem analyticOnNhd_bilateral2DZTransform (x : ℤ × ℤ → ℂ) :
    AnalyticOnNhd ℂ (bilateral2DZTransform x) (interior (zROC2D x)) :=
  sorry

/-- **5.3** Every function holomorphic on an open product of concentric annuli
`r.1 < ‖z.1‖ < R.1`, `r.2 < ‖z.2‖ < R.2` (`R.i` allowed to be `⊤`) has a unique convergent
two-variable Laurent series there. Uniqueness of 2D Z-transform coefficients on an unbounded
`interior (zROC2D x)` is the case `R.i = ⊤`, equivalently restriction to every finite
sub-annulus. -/
theorem existsUnique_laurent2D {f : ℂ × ℂ → ℂ} {r : ℝ × ℝ} {R : ℝ≥0∞ × ℝ≥0∞}
    (hr1 : 0 ≤ r.1) (hr2 : 0 ≤ r.2)
    (h1 : ENNReal.ofReal r.1 < R.1) (h2 : ENNReal.ofReal r.2 < R.2)
    (hf : AnalyticOnNhd ℂ f
      {z : ℂ × ℂ | r.1 < ‖z.1‖ ∧ (‖z.1‖₊ : ℝ≥0∞) < R.1 ∧
        r.2 < ‖z.2‖ ∧ (‖z.2‖₊ : ℝ≥0∞) < R.2}) :
    ∃! a : ℤ × ℤ → ℂ, ∀ z : ℂ × ℂ,
      r.1 < ‖z.1‖ → (‖z.1‖₊ : ℝ≥0∞) < R.1 →
      r.2 < ‖z.2‖ → (‖z.2‖₊ : ℝ≥0∞) < R.2 →
        HasSum (fun n : ℤ × ℤ ↦ a n * z.1 ^ n.1 * z.2 ^ n.2) (f z) :=
  sorry

/-! ## Layer 6: 2D rules, inversion and Parseval -/

/-- **6.1** Separable products. -/
theorem bilateral2DZTransform_separable (x y : ℤ → ℂ) {z : ℂ × ℂ}
    (hx : z.1 ∈ zROC x) (hy : z.2 ∈ zROC y) :
    Has2DZTransform (fun n ↦ x n.1 * y n.2) z
      (bilateralZTransform x z.1 * bilateralZTransform y z.2) :=
  sorry

/-- **6.1** The 2D shift rule. -/
theorem has2DZTransform_shift (x : ℤ × ℤ → ℂ) (k : ℤ × ℤ) {z : ℂ × ℂ} {w : ℂ} :
    Has2DZTransform (fun n ↦ x (n.1 - k.1, n.2 - k.2)) z (z.1 ^ (-k.1) * z.2 ^ (-k.2) * w) ↔
      Has2DZTransform x z w :=
  sorry

/-- **6.2** The 2D convolution theorem: the convolution `x ⋆ᵣ₊ y` exists everywhere on `ℤ × ℤ`
and its transform is the product. -/
theorem has2DZTransform_addRingConvolution {x y : ℤ × ℤ → ℂ} {z : ℂ × ℂ}
    (hx : z ∈ zROC2D x) (hy : z ∈ zROC2D y) :
    DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) x y ∧
      Has2DZTransform (x ⋆ᵣ₊ y) z (bilateral2DZTransform x z * bilateral2DZTransform y z) :=
  sorry

/-- **6.3** Inversion by the double contour integral over a torus in the region of
convergence. -/
theorem eq_contourIntegral2D {x : ℤ × ℤ → ℂ} {r : ℝ × ℝ} (hr1 : 0 < r.1) (hr2 : 0 < r.2)
    (h : ∀ z : ℂ × ℂ, ‖z.1‖ = r.1 → ‖z.2‖ = r.2 → z ∈ zROC2D x) (n : ℤ × ℤ) :
    x n = (2 * Real.pi * I : ℂ)⁻¹ ^ 2 *
      ∮ z₁ in C((0 : ℂ), r.1), ∮ z₂ in C((0 : ℂ), r.2),
        bilateral2DZTransform x (z₁, z₂) * z₁ ^ (n.1 - 1) * z₂ ^ (n.2 - 1) :=
  sorry

/-- **6.3** 2D Parseval on the unit torus, when it lies in the region of convergence. -/
theorem hasSum_parseval2D {x : ℤ × ℤ → ℂ}
    (h : ∀ z : ℂ × ℂ, ‖z.1‖ = 1 → ‖z.2‖ = 1 → z ∈ zROC2D x) :
    HasSum (fun n : ℤ × ℤ ↦ ‖x n‖ ^ 2)
      ((2 * Real.pi)⁻¹ ^ 2 * ∫ θ₁ in (0 : ℝ)..2 * Real.pi, ∫ θ₂ in (0 : ℝ)..2 * Real.pi,
        ‖bilateral2DZTransform x (Complex.exp (θ₁ * I), Complex.exp (θ₂ * I))‖ ^ 2) :=
  sorry

/-! ## Layer 7: 2D rational transforms and stability -/

/-- **7.2** 2D BIBO stability of convolution on `ℤ × ℤ`. -/
def Is2DBIBOStable (h : ℤ × ℤ → ℂ) : Prop :=
  ∀ u : ℤ × ℤ → ℂ, Bornology.IsBounded (range u) →
    DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) h u ∧
      Bornology.IsBounded (range (h ⋆ᵣ₊ u))

/-- **7.2** BIBO stability on `ℤ × ℤ` is absolute summability of the impulse response. -/
theorem summable_norm_iff_is2DBIBOStable (h : ℤ × ℤ → ℂ) :
    Summable (fun n ↦ ‖h n‖) ↔ Is2DBIBOStable h :=
  sorry

/-- Evaluation of a polynomial in the delay variables at `(z₁⁻¹, z₂⁻¹)`. -/
def delayEval (A : MvPolynomial (Fin 2) ℂ) (z : ℂ × ℂ) : ℂ :=
  MvPolynomial.eval ![z.1⁻¹, z.2⁻¹] A

/-- **7.2, Shanks' theorem.** A first-quadrant filter `B / A`, with `A`, `B` polynomials in the
delay variables and `A(0, 0) ≠ 0`, whose numerator and denominator have no common zero with
`‖w₁‖ ≤ 1` and `‖w₂‖ ≤ 1`, and whose 2D Z-transform equals `B(z₁⁻¹, z₂⁻¹) / A(z₁⁻¹, z₂⁻¹)` on
some exterior bidisc `‖z₁‖ > R`, `‖z₂‖ > R`, is BIBO stable iff `A` has no zero in the closed
unit bidisc. -/
theorem is2DBIBOStable_iff_shanks (B A : MvPolynomial (Fin 2) ℂ)
    (hA0 : MvPolynomial.eval 0 A ≠ 0)
    (hcop : ∀ w : Fin 2 → ℂ, (∀ i, ‖w i‖ ≤ 1) → MvPolynomial.eval w A = 0 →
      MvPolynomial.eval w B ≠ 0)
    (h : ℤ × ℤ → ℂ)
    (hsupp : ∀ n : ℤ × ℤ, ¬(0 ≤ n.1 ∧ 0 ≤ n.2) → h n = 0)
    (hh : ∃ R : ℝ, 0 < R ∧ ∀ z : ℂ × ℂ, R < ‖z.1‖ → R < ‖z.2‖ →
      Has2DZTransform h z (delayEval B z / delayEval A z)) :
    Is2DBIBOStable h ↔ ∀ w : Fin 2 → ℂ, (∀ i, ‖w i‖ ≤ 1) → MvPolynomial.eval w A ≠ 0 :=
  sorry

/-- **7.2, Huang's theorem.** In delay variables, `A ≠ 0` on the closed unit bidisc iff
`A(w₁, w₂) ≠ 0` for `‖w₁‖ = 1`, `‖w₂‖ ≤ 1`, and `A(w₁, 0) ≠ 0` for `‖w₁‖ ≤ 1`
(Huang 1972 as in Jury 1978, eq. (17): the face `w₂ = 0`, not `w₂ = 1`). -/
theorem huang_criterion (A : MvPolynomial (Fin 2) ℂ) (hA0 : MvPolynomial.eval 0 A ≠ 0) :
    (∀ w : Fin 2 → ℂ, (∀ i, ‖w i‖ ≤ 1) → MvPolynomial.eval w A ≠ 0) ↔
      (∀ w : Fin 2 → ℂ, ‖w 0‖ = 1 → ‖w 1‖ ≤ 1 → MvPolynomial.eval w A ≠ 0) ∧
        ∀ w : Fin 2 → ℂ, ‖w 0‖ ≤ 1 → w 1 = 0 → MvPolynomial.eval w A ≠ 0 :=
  sorry

/-- **7.2, Strintzis–DeCarlo criterion** (`a = b = 1`). In delay variables, `A ≠ 0` on the closed
unit bidisc iff `A` has no zero on the distinguished boundary `‖w₁‖ = ‖w₂‖ = 1`,
`A(w₁, 1) ≠ 0` for `‖w₁‖ ≤ 1`, and `A(1, w₂) ≠ 0` for `‖w₂‖ ≤ 1`
(Jury 1978, eqs. (18)–(19); not Goodman 1977). -/
theorem strintzis_decarlo_criterion (A : MvPolynomial (Fin 2) ℂ)
    (hA0 : MvPolynomial.eval 0 A ≠ 0) :
    (∀ w : Fin 2 → ℂ, (∀ i, ‖w i‖ ≤ 1) → MvPolynomial.eval w A ≠ 0) ↔
      (∀ w : Fin 2 → ℂ, ‖w 0‖ = 1 → ‖w 1‖ = 1 → MvPolynomial.eval w A ≠ 0) ∧
        (∀ w : Fin 2 → ℂ, ‖w 0‖ ≤ 1 → w 1 = 1 → MvPolynomial.eval w A ≠ 0) ∧
          ∀ w : Fin 2 → ℂ, w 0 = 1 → ‖w 1‖ ≤ 1 → MvPolynomial.eval w A ≠ 0 :=
  sorry

end TauCetiRoadmap.ZTransformInOneAndTwoDimensions
