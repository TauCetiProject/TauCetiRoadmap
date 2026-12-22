import Mathlib
import TauCeti.Analysis.PDE.HeatKernel.CauchyPotential

/-!
# The heat equation on the line: Tychonoff, Widder and the Appell transform (target signatures)

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need, every
theorem with `sorry` and every definition with a real body.

Functions on space-time are written time first, `u : ℝ → ℝ → ℝ` with `u t` the slice at time `t`.
The heat equation is `∂ₜu = ∂ₓ²u`; its kernel is Tau Ceti's `TauCeti.heatKernel` on `ℝ`,
`K_t(x) = (4πt)^(-1/2) exp(-x² / (4t))`, and the Gauss–Weierstrass integral of a function `g` is
Tau Ceti's `TauCeti.heatCauchyPotential g t x`, which equals `∫ K_t(x - y) g(y) dy` for `t > 0`
and `g x` for `t ≤ 0`.
-/

open MeasureTheory Set Real Polynomial
open scoped ContDiff

noncomputable section

namespace TauCetiRoadmap.HeatEquationOnTheLineAndWidder

/-! ## Conventions -/

/-- Conventions. `u` solves the heat equation `∂ₜu = ∂ₓ²u` at every point `(t, x)` of `S`: it is
differentiable in time and of class `C²` in space at the point, and the equation holds there. -/
def IsHeatSolutionOn (u : ℝ → ℝ → ℝ) (S : Set (ℝ × ℝ)) : Prop :=
  ∀ p ∈ S, DifferentiableAt ℝ (fun s ↦ u s p.2) p.1 ∧ ContDiffAt ℝ 2 (u p.1) p.2 ∧
    deriv (fun s ↦ u s p.2) p.1 = iteratedDeriv 2 (u p.1) p.2

/-- Conventions. The Gauss–Weierstrass integral `∫ K_t(x - y) dν(y)` of a measure `ν` on `ℝ`. -/
def gaussWeierstrass (ν : Measure ℝ) (t x : ℝ) : ℝ :=
  ∫ y, TauCeti.heatKernel t (x - y) ∂ν

/-- Conventions. The profile `exp(-1/t²)` for `t > 0`, extended by `0` for `t ≤ 0`. -/
def tychonoffProfile (t : ℝ) : ℝ :=
  if 0 < t then Real.exp (-(t ^ 2)⁻¹) else 0

/-- Conventions. Tychonoff's series `∑ₖ φ⁽ᵏ⁾(t) x²ᵏ / (2k)!` built from `tychonoffProfile`. -/
def tychonoffSolution (t x : ℝ) : ℝ :=
  ∑' k : ℕ, iteratedDeriv k tychonoffProfile t * x ^ (2 * k) / ((2 * k).factorial : ℝ)

/-- Conventions. The Appell transform `K_t(x) u(-1/t, x/t)`. -/
def appellTransform (u : ℝ → ℝ → ℝ) (t x : ℝ) : ℝ :=
  TauCeti.heatKernel t x * u (-t⁻¹) (x / t)

/-- Conventions. The heat polynomial `vₙ(t, x) = ∑_{k ≤ n/2} n! / (k! (n - 2k)!) xⁿ⁻²ᵏ tᵏ`. -/
def heatPolynomial (n : ℕ) (t x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range (n / 2 + 1),
    (n.factorial : ℝ) / ((k.factorial : ℝ) * ((n - 2 * k).factorial : ℝ)) *
      x ^ (n - 2 * k) * t ^ k

/-! ## Layer 1: Gauss–Weierstrass integrals of growing data -/

/-- 1.1. The Gauss–Weierstrass integral of a measure `ν` with `∫ exp(-c y²) dν < ∞` is a smooth,
nonnegative solution of the heat equation for `0 < t < 1/(4c)`, bounded by
`(4πt)^(-1/2) (∫ exp(-c y²) dν) exp(c x² / (1 - 4ct))`. -/
theorem gaussWeierstrass_isHeatSolutionOn {ν : Measure ℝ} {c : ℝ} (hc : 0 < c)
    (hν : Integrable (fun y ↦ Real.exp (-c * y ^ 2)) ν) :
    ContDiffOn ℝ ∞ (Function.uncurry (gaussWeierstrass ν)) (Ioo 0 (1 / (4 * c)) ×ˢ univ) ∧
    IsHeatSolutionOn (gaussWeierstrass ν) (Ioo 0 (1 / (4 * c)) ×ˢ univ) ∧
    ∀ t ∈ Ioo 0 (1 / (4 * c)), ∀ x : ℝ, 0 ≤ gaussWeierstrass ν t x ∧
      gaussWeierstrass ν t x ≤ (Real.sqrt (4 * π * t))⁻¹ *
        (∫ y, Real.exp (-c * y ^ 2) ∂ν) * Real.exp (c * x ^ 2 / (1 - 4 * c * t)) := by
  sorry

/-- 1.2. For continuous `g` with `exp(-c y²) g(y)` integrable, the Gauss–Weierstrass integral
`u = heatCauchyPotential g` is smooth and solves the heat equation for `0 < t < 1/(4c)`, is
jointly continuous on `[0, 1/(4c)) × ℝ` (so it takes the initial values `g`), and satisfies
`|u(t, x)| ≤ (4πt)^(-1/2) (∫ exp(-c y²) |g y| dy) exp(c x² / (1 - 4ct))`. -/
theorem heatCauchyPotential_isHeatSolutionOn {g : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hg : Continuous g) (hint : Integrable (fun y ↦ Real.exp (-c * y ^ 2) * g y)) :
    ContDiffOn ℝ ∞ (Function.uncurry (TauCeti.heatCauchyPotential g))
      (Ioo 0 (1 / (4 * c)) ×ˢ univ) ∧
    IsHeatSolutionOn (TauCeti.heatCauchyPotential g) (Ioo 0 (1 / (4 * c)) ×ˢ univ) ∧
    ContinuousOn (Function.uncurry (TauCeti.heatCauchyPotential g))
      (Ico 0 (1 / (4 * c)) ×ˢ univ) ∧
    ∀ t ∈ Ioo 0 (1 / (4 * c)), ∀ x : ℝ, |TauCeti.heatCauchyPotential g t x| ≤
      (Real.sqrt (4 * π * t))⁻¹ * (∫ y, Real.exp (-c * y ^ 2) * |g y|) *
        Real.exp (c * x ^ 2 / (1 - 4 * c * t)) := by
  sorry

/-! ## Layer 2: Tychonoff's uniqueness class and its sharpness -/

/-- 2.1. **Tychonoff's comparison principle.** A subsolution `∂ₜu ≤ ∂ₓ²u` on `(0, T) × ℝ`,
continuous on `[0, T) × ℝ`, with `u ≤ C exp(a x²)` on `(0, T) × ℝ` and `u(0, ·) ≤ 0`, satisfies
`u ≤ 0` on `[0, T) × ℝ`. -/
theorem tychonoff_comparison {u : ℝ → ℝ → ℝ} {T C a : ℝ}
    (hcont : ContinuousOn (Function.uncurry u) (Ico 0 T ×ˢ univ))
    (hdiff : ∀ t ∈ Ioo 0 T, ∀ x, DifferentiableAt ℝ (fun s ↦ u s x) t)
    (hcd : ∀ t ∈ Ioo 0 T, ∀ x, ContDiffAt ℝ 2 (u t) x)
    (hsub : ∀ t ∈ Ioo 0 T, ∀ x, deriv (fun s ↦ u s x) t ≤ iteratedDeriv 2 (u t) x)
    (hgrowth : ∀ t ∈ Ioo 0 T, ∀ x, u t x ≤ C * Real.exp (a * x ^ 2))
    (hinit : ∀ x, u 0 x ≤ 0) :
    ∀ t ∈ Ico 0 T, ∀ x, u t x ≤ 0 := by
  sorry

/-- 2.2. A solution on `(0, T) × ℝ`, continuous on `[0, T) × ℝ`, with `|u| ≤ C exp(a x²)` there
(`a > 0`), is the Gauss–Weierstrass integral of each earlier slice over time steps shorter than
`1/(4a)`: `u(t, x) = ∫ K_{t-s}(x - y) u(s, y) dy` for `0 ≤ s < t < T`, `t - s < 1/(4a)`. -/
theorem eq_heatCauchyPotential_of_growth {u : ℝ → ℝ → ℝ} {T C a : ℝ} (ha : 0 < a)
    (hcont : ContinuousOn (Function.uncurry u) (Ico 0 T ×ˢ univ))
    (hsol : IsHeatSolutionOn u (Ioo 0 T ×ˢ univ))
    (hgrowth : ∀ t ∈ Ico 0 T, ∀ x, |u t x| ≤ C * Real.exp (a * x ^ 2))
    {s t : ℝ} (hs : 0 ≤ s) (hst : s < t) (htT : t < T) (hshort : t - s < 1 / (4 * a))
    (x : ℝ) :
    u t x = TauCeti.heatCauchyPotential (u s) (t - s) x := by
  sorry

/-- 2.3. **Tychonoff's example.** The series defining `tychonoffSolution` converges everywhere;
its sum is smooth on `ℝ²`, solves the heat equation everywhere, vanishes for `t ≤ 0`, and equals
`exp(-1/t²)` at `x = 0` for `t > 0`. -/
theorem tychonoff_nonuniqueness :
    (∀ t x : ℝ, Summable fun k : ℕ ↦
      iteratedDeriv k tychonoffProfile t * x ^ (2 * k) / ((2 * k).factorial : ℝ)) ∧
    ContDiff ℝ ∞ (Function.uncurry tychonoffSolution) ∧
    IsHeatSolutionOn tychonoffSolution univ ∧
    (∀ t ≤ 0, ∀ x, tychonoffSolution t x = 0) ∧
    ∀ t > 0, tychonoffSolution t 0 = Real.exp (-(t ^ 2)⁻¹) := by
  sorry

/-! ## Layer 3: Widder's theorems on nonnegative solutions -/

/-- 3.1. **Widder's uniqueness theorem.** A nonnegative solution on `(0, T) × ℝ` of class `C²`
there and continuous on `[0, T) × ℝ` has `exp(-c y²) u(0, y)` integrable for every
`c > 1/(4T)`, and is the Gauss–Weierstrass integral of its initial values. -/
theorem eq_heatCauchyPotential_of_nonneg {u : ℝ → ℝ → ℝ} {T : ℝ} (hT : 0 < T)
    (hcont : ContinuousOn (Function.uncurry u) (Ico 0 T ×ˢ univ))
    (hreg : ContDiffOn ℝ 2 (Function.uncurry u) (Ioo 0 T ×ˢ univ))
    (hsol : IsHeatSolutionOn u (Ioo 0 T ×ˢ univ))
    (hnn : ∀ t ∈ Ioo 0 T, ∀ x, 0 ≤ u t x) :
    (∀ c, 1 / (4 * T) < c → Integrable (fun y ↦ Real.exp (-c * y ^ 2) * u 0 y)) ∧
    ∀ t ∈ Ioo 0 T, ∀ x, u t x = TauCeti.heatCauchyPotential (u 0) t x := by
  sorry

/-- 3.2. **Widder's representation theorem.** A nonnegative solution on `(0, T) × ℝ` of class
`C²` there is the Gauss–Weierstrass integral of exactly one measure `ν` among those with
`∫ exp(-c y²) dν < ∞` for every `c > 1/(4T)`. -/
theorem widder_representation {u : ℝ → ℝ → ℝ} {T : ℝ} (hT : 0 < T)
    (hreg : ContDiffOn ℝ 2 (Function.uncurry u) (Ioo 0 T ×ˢ univ))
    (hsol : IsHeatSolutionOn u (Ioo 0 T ×ˢ univ))
    (hnn : ∀ t ∈ Ioo 0 T, ∀ x, 0 ≤ u t x) :
    ∃! ν : Measure ℝ, (∀ c, 1 / (4 * T) < c → Integrable (fun y ↦ Real.exp (-c * y ^ 2)) ν) ∧
      ∀ t ∈ Ioo 0 T, ∀ x, u t x = gaussWeierstrass ν t x := by
  sorry

/-! ## Layer 4: the Appell transform, heat polynomials and ancient solutions -/

/-- 4.1. **The Appell transform.** If `u` is of class `C²` on an open set `S` and solves the heat
equation there, then `appellTransform u` is of class `C²` and solves the heat equation on
`{(t, x) | t > 0, (-1/t, x/t) ∈ S}`. -/
theorem appellTransform_isHeatSolutionOn {u : ℝ → ℝ → ℝ} {S : Set (ℝ × ℝ)} (hS : IsOpen S)
    (hreg : ContDiffOn ℝ 2 (Function.uncurry u) S) (hsol : IsHeatSolutionOn u S) :
    ContDiffOn ℝ 2 (Function.uncurry (appellTransform u))
      {p : ℝ × ℝ | 0 < p.1 ∧ (-p.1⁻¹, p.2 / p.1) ∈ S} ∧
    IsHeatSolutionOn (appellTransform u) {p : ℝ × ℝ | 0 < p.1 ∧ (-p.1⁻¹, p.2 / p.1) ∈ S} := by
  sorry

/-- 4.2. **Heat polynomials.** Each `vₙ` solves the heat equation on `ℝ²` and is the
Gauss–Weierstrass integral of `yⁿ` for `t ≥ 0`; `∑ₙ vₙ(t, x) zⁿ / n! = exp(xz + tz²)`; and
`vₙ(-1/2, x)` is the probabilists' Hermite polynomial `Heₙ(x)`. -/
theorem heatPolynomial_properties :
    (∀ n : ℕ, IsHeatSolutionOn (heatPolynomial n) univ) ∧
    (∀ (n : ℕ) (t : ℝ), 0 ≤ t → ∀ x : ℝ,
      TauCeti.heatCauchyPotential (fun y : ℝ ↦ y ^ n) t x = heatPolynomial n t x) ∧
    (∀ t x z : ℝ, HasSum (fun n : ℕ ↦ heatPolynomial n t x * z ^ n / (n.factorial : ℝ))
      (Real.exp (x * z + t * z ^ 2))) ∧
    ∀ (n : ℕ) (x : ℝ), heatPolynomial n (-1 / 2) x = aeval x (hermite n) := by
  sorry

/-- 4.3. **Widder's representation of nonnegative ancient solutions.** A nonnegative solution on
`(-∞, 0) × ℝ` of class `C²` there is `u(t, x) = ∫ exp(xz + tz²) dα(z)` for exactly one measure
`α` for which all these integrals converge. -/
theorem widder_ancient_representation {u : ℝ → ℝ → ℝ}
    (hreg : ContDiffOn ℝ 2 (Function.uncurry u) (Iio 0 ×ˢ univ))
    (hsol : IsHeatSolutionOn u (Iio 0 ×ˢ univ))
    (hnn : ∀ t < 0, ∀ x, 0 ≤ u t x) :
    ∃! α : Measure ℝ, (∀ t < 0, ∀ x : ℝ, Integrable (fun z ↦ Real.exp (x * z + t * z ^ 2)) α) ∧
      ∀ t < 0, ∀ x, u t x = ∫ z, Real.exp (x * z + t * z ^ 2) ∂α := by
  sorry

/-- 4.4. **A Liouville theorem for ancient solutions.** A solution on `(-∞, 0) × ℝ` of class `C²`
there, bounded below, and bounded above on one time slice `t₀ < 0`, is constant. -/
theorem ancient_eq_const_of_bddAbove_slice {u : ℝ → ℝ → ℝ}
    (hreg : ContDiffOn ℝ 2 (Function.uncurry u) (Iio 0 ×ˢ univ))
    (hsol : IsHeatSolutionOn u (Iio 0 ×ˢ univ)) {B : ℝ}
    (hbelow : ∀ t < 0, ∀ x, -B ≤ u t x) {t₀ M : ℝ} (ht₀ : t₀ < 0)
    (habove : ∀ x, u t₀ x ≤ M) :
    ∃ c : ℝ, ∀ t < 0, ∀ x, u t x = c := by
  sorry

end TauCetiRoadmap.HeatEquationOnTheLineAndWidder
