module

import Mathlib

/-!
# Exponential Riesz bases and Kadec's theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib, each with `sorry`, together with the definitions they need: Riesz bases in a
Hilbert space (§1.1), the exponential `t ↦ exp (i r t)` as an element of `L²(−π, π)` (§3.1), and
band-limited functions (§4.1, copied verbatim from SamplingAndDiscreteFourierAnalysis §6.1).

Theorems stated here: the characterisation of Riesz bases by two-sided square-sum bounds (§1.1);
the Paley–Wiener stability theorem (§1.2); Ingham's upper and lower inequalities (§2.1, §2.2);
Kadec's estimate, Kadec's 1/4 theorem with its Riesz bounds, and the failure of the Riesz basis
property for `n + sign(n)/4` (§3.1–§3.3); stable sampling and unique interpolation of band-limited
functions on Kadec sequences (§4.1, §4.2).
-/

namespace TauCetiRoadmap.ExponentialRieszBasesAndKadec

noncomputable section

open MeasureTheory Complex Real Set Filter
open scoped FourierTransform

/-! ## Layer 1: Riesz bases and their stability -/

/-- 1.1 A family `f : ι → E` in an inner product space over `𝕜` is a Riesz basis when it is the
image of a Hilbert basis indexed by the same type under a bounded linear operator of `E` with a
bounded inverse: `f i = T (b i)` for every `i`. -/
def IsRieszBasis (𝕜 : Type*) {ι E : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
    [InnerProductSpace 𝕜 E] (f : ι → E) : Prop :=
  ∃ (b : HilbertBasis ι 𝕜 E) (T : E ≃L[𝕜] E), ∀ i, T (b i) = f i

/-- 1.1 Characterisation of Riesz bases: in a Hilbert space, a family is a Riesz basis exactly
when its span is dense and there are constants `A > 0` and `B` with
`A ∑ |cᵢ|² ≤ ‖∑ cᵢ fᵢ‖² ≤ B ∑ |cᵢ|²` for every finite set of indices and all coefficients. -/
theorem isRieszBasis_iff {𝕜 ι E : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
    [InnerProductSpace 𝕜 E] [CompleteSpace E] (f : ι → E) :
    IsRieszBasis 𝕜 f ↔
      (Submodule.span 𝕜 (Set.range f)).topologicalClosure = ⊤ ∧
        ∃ A B : ℝ, 0 < A ∧ ∀ (s : Finset ι) (c : ι → 𝕜),
          A * ∑ i ∈ s, ‖c i‖ ^ 2 ≤ ‖∑ i ∈ s, c i • f i‖ ^ 2 ∧
            ‖∑ i ∈ s, c i • f i‖ ^ 2 ≤ B * ∑ i ∈ s, ‖c i‖ ^ 2 := by
  sorry

/-- 1.2 The Paley–Wiener stability theorem: let `x` have dense span in a Banach space and let
`0 ≤ r < 1`. If `‖∑ cᵢ (xᵢ − yᵢ)‖ ≤ r ‖∑ cᵢ xᵢ‖` for every finite set of indices and all
coefficients, then a bounded linear operator `T` with bounded inverse sends each `xᵢ` to `yᵢ`, and
`‖T‖ ≤ 1 + r`, `‖T⁻¹‖ ≤ (1 − r)⁻¹`. -/
theorem paleyWiener_stability {𝕜 β X : Type*} [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup X] [NormedSpace 𝕜 X] [CompleteSpace X] (x y : β → X)
    (hx : (Submodule.span 𝕜 (Set.range x)).topologicalClosure = ⊤) {r : ℝ} (hr0 : 0 ≤ r)
    (hr1 : r < 1)
    (h : ∀ (s : Finset β) (c : β → 𝕜),
      ‖∑ i ∈ s, c i • (x i - y i)‖ ≤ r * ‖∑ i ∈ s, c i • x i‖) :
    ∃ T : X ≃L[𝕜] X, (∀ i, T (x i) = y i) ∧ ‖(T : X →L[𝕜] X)‖ ≤ 1 + r ∧
      ‖(T.symm : X →L[𝕜] X)‖ ≤ (1 - r)⁻¹ := by
  sorry

/-! ## Layer 2: Ingham's inequality -/

/-- 2.1 Ingham's upper inequality: for finitely many real frequencies `μₖ` at mutual distance at
least `γ > 0` and every `T ≥ 0`,
`∫_{−T}^{T} |∑ aₖ exp(i μₖ t)|² dt ≤ (4 T + 4 π / γ) ∑ |aₖ|²`. -/
theorem ingham_upper {ι : Type*} (s : Finset ι) (μ : ι → ℝ) {γ : ℝ} (hγ : 0 < γ)
    (hsep : ∀ j ∈ s, ∀ k ∈ s, j ≠ k → γ ≤ |μ j - μ k|) (a : ι → ℂ) {T : ℝ} (hT : 0 ≤ T) :
    (∫ t in -T..T, ‖∑ k ∈ s, a k * exp (μ k * t * I)‖ ^ 2) ≤
      (4 * T + 4 * π / γ) * ∑ k ∈ s, ‖a k‖ ^ 2 := by
  sorry

/-- 2.2 Ingham's lower inequality: for finitely many real frequencies `μₖ` at mutual distance at
least `γ > 0` and every `T > π / γ`,
`(π³ / (4γ)) (1 − π² / (γT)²) ∑ |aₖ|² ≤ ∫_{−T}^{T} |∑ aₖ exp(i μₖ t)|² dt`. -/
theorem ingham_lower {ι : Type*} (s : Finset ι) (μ : ι → ℝ) {γ : ℝ} (hγ : 0 < γ)
    (hsep : ∀ j ∈ s, ∀ k ∈ s, j ≠ k → γ ≤ |μ j - μ k|) (a : ι → ℂ) {T : ℝ} (hT : π / γ < T) :
    π ^ 3 / (4 * γ) * (1 - π ^ 2 / (γ * T) ^ 2) * ∑ k ∈ s, ‖a k‖ ^ 2 ≤
      ∫ t in -T..T, ‖∑ k ∈ s, a k * exp (μ k * t * I)‖ ^ 2 := by
  sorry

/-! ## Layer 3: Kadec's 1/4 theorem -/

/-- 3.1 The exponential `t ↦ exp (i r t)` as an element of `L²(−π, π)`, the `L²` space of Lebesgue
measure restricted to `(−π, π]`. -/
def expL2 (r : ℝ) : Lp ℂ 2 (volume.restrict (Ioc (-π) π)) :=
  MemLp.toLp (fun t : ℝ => exp (r * t * I))
    (MemLp.of_bound (by fun_prop) 1 (Eventually.of_forall fun t => by
      rw [← ofReal_mul, norm_exp_ofReal_mul_I]))

/-- 3.1 Kadec's estimate: if `|λₙ − n| ≤ L ≤ 1/4` for every integer `n`, then for every finite
set of integers and all coefficients
`‖∑ cₙ (e_n − e_{λₙ})‖ ≤ (1 − cos πL + sin πL) ‖∑ cₙ e_n‖` in `L²(−π, π)`. -/
theorem kadec_estimate (lam : ℤ → ℝ) {L : ℝ} (hL : L ≤ 1 / 4) (hlam : ∀ n, |lam n - n| ≤ L)
    (s : Finset ℤ) (c : ℤ → ℂ) :
    ‖∑ n ∈ s, c n • (expL2 n - expL2 (lam n))‖ ≤
      (1 - Real.cos (π * L) + Real.sin (π * L)) * ‖∑ n ∈ s, c n • expL2 n‖ := by
  sorry

/-- 3.2 Kadec's 1/4 theorem: if `|λₙ − n| ≤ L < 1/4` for every integer `n`, the exponentials
`exp (i λₙ t)` form a Riesz basis of `L²(−π, π)`, with
`2π (cos πL − sin πL)² ∑ |cₙ|² ≤ ‖∑ cₙ e_{λₙ}‖² ≤ 2π (2 − cos πL + sin πL)² ∑ |cₙ|²`. -/
theorem kadec_one_quarter (lam : ℤ → ℝ) {L : ℝ} (hL : L < 1 / 4)
    (hlam : ∀ n, |lam n - n| ≤ L) :
    IsRieszBasis ℂ (fun n => expL2 (lam n)) ∧
      ∀ (s : Finset ℤ) (c : ℤ → ℂ),
        2 * π * (Real.cos (π * L) - Real.sin (π * L)) ^ 2 * ∑ n ∈ s, ‖c n‖ ^ 2 ≤
            ‖∑ n ∈ s, c n • expL2 (lam n)‖ ^ 2 ∧
          ‖∑ n ∈ s, c n • expL2 (lam n)‖ ^ 2 ≤
            2 * π * (2 - Real.cos (π * L) + Real.sin (π * L)) ^ 2 * ∑ n ∈ s, ‖c n‖ ^ 2 := by
  sorry

/-- 3.3 The constant `1/4` cannot be reached: for `λₙ = n + sign(n)/4` the exponentials
`exp (i λₙ t)` are not a Riesz basis of `L²(−π, π)`; the lower bound fails, as there are finite
combinations with `∑ |cₙ|² = 1` and `‖∑ cₙ e_{λₙ}‖²` arbitrarily small. -/
theorem not_isRieszBasis_quarter :
    ¬ IsRieszBasis ℂ (fun n : ℤ => expL2 (n + Int.sign n / 4)) ∧
      ∀ ε > 0, ∃ (s : Finset ℤ) (c : ℤ → ℂ), ∑ n ∈ s, ‖c n‖ ^ 2 = 1 ∧
        ‖∑ n ∈ s, c n • expL2 (n + Int.sign n / 4)‖ ^ 2 < ε := by
  sorry

/-! ## Layer 4: Sampling and interpolation on Kadec sequences -/

/-- 4.1 `f` is band-limited to `[-B, B]`: it is the inverse Fourier transform of a
square-integrable function vanishing outside `[-B, B]` (copied verbatim from
SamplingAndDiscreteFourierAnalysis §6.1). -/
def IsBandLimited (B : ℝ) (f : ℝ → ℂ) : Prop :=
  ∃ G : ℝ → ℂ, MemLp G 2 ∧ (∀ ξ, B < |ξ| → G ξ = 0) ∧ f = 𝓕⁻ G

/-- 4.1 Stable sampling on a Kadec sequence: if `|λₙ − n| ≤ L < 1/4` for every integer `n` and
`f` is band-limited to `[−1/2, 1/2]`, the samples `f (λₙ)` are square-summable and
`(cos πL − sin πL)² ∫ |f|² ≤ ∑ |f (λₙ)|² ≤ (2 − cos πL + sin πL)² ∫ |f|²`. -/
theorem kadec_sampling (lam : ℤ → ℝ) {L : ℝ} (hL : L < 1 / 4) (hlam : ∀ n, |lam n - n| ≤ L)
    {f : ℝ → ℂ} (hf : IsBandLimited (1 / 2) f) :
    Summable (fun n => ‖f (lam n)‖ ^ 2) ∧
      (Real.cos (π * L) - Real.sin (π * L)) ^ 2 * (∫ t, ‖f t‖ ^ 2) ≤
          (∑' n, ‖f (lam n)‖ ^ 2) ∧
        (∑' n, ‖f (lam n)‖ ^ 2) ≤
          (2 - Real.cos (π * L) + Real.sin (π * L)) ^ 2 * (∫ t, ‖f t‖ ^ 2) := by
  sorry

/-- 4.2 Interpolation on a Kadec sequence: if `|λₙ − n| ≤ L < 1/4` for every integer `n`, every
square-summable `c : ℤ → ℂ` is the sequence of values `f (λₙ)` of exactly one function `f`
band-limited to `[−1/2, 1/2]`. -/
theorem kadec_interpolation (lam : ℤ → ℝ) {L : ℝ} (hL : L < 1 / 4)
    (hlam : ∀ n, |lam n - n| ≤ L) (c : ℤ → ℂ) (hc : Summable fun n => ‖c n‖ ^ 2) :
    ∃! f : ℝ → ℂ, IsBandLimited (1 / 2) f ∧ ∀ n, f (lam n) = c n := by
  sorry

end

end TauCetiRoadmap.ExponentialRieszBasesAndKadec
