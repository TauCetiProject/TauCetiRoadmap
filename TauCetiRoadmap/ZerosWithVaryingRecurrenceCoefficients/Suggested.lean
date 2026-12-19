import Mathlib
import TauCeti.Analysis.Polynomial.RootMeasure
import TauCeti.RingTheory.Polynomial.ThreeTermRecurrence
import TauCeti.RingTheory.Polynomial.Laguerre.Basic
import TauCeti.RingTheory.Polynomial.Jacobi.Basic
import TauCeti.Probability.Distributions.Semicircle.LocationScale
import TauCeti.Probability.Distributions.MarchenkoPastur.Basic

/-!
# Zeros of orthogonal polynomials with varying recurrence coefficients: target signatures

The README is the roadmap; this file is not, nor an exhaustive checklist. It states the numbered
targets against the pinned APIs. Every headline is statable at the pins, nothing is copied from
another roadmap, and the one definition, `ratioFilter`, is new.

Zero distributions of monic polynomials `monicThreeTerm α β n` whose recurrence coefficients
depend on a second parameter `N` and converge after the rescaling `k / N → t`
(Kuijlaars–Van Assche), and the three classical instances: Hermite zeros and the semicircle
law, Laguerre zeros with a varying parameter and the Marchenko–Pastur law, Jacobi zeros with
varying parameters.

Conventions: a doubly indexed family of coefficients is `α β : ℕ → ℕ → ℝ`, read `α N k`; the
polynomial of degree `n` in family `N` is `monicThreeTerm (α N) (β N) n`. The limit `b` of `β`
is the limit of the off-diagonal *squares*, so the arcsine law of the limit has centre `a t` and
half-width `2 √(b t)`. Hypotheses on `β` are stated on `β N (k + 1)`, the coefficients that the
recurrence reads, so `β N 0` is never constrained; positivity is asked for all large `N`.
-/

open Polynomial MeasureTheory Filter Topology
open scoped NNReal BoundedContinuousFunction

namespace TauCetiRoadmap.ZerosWithVaryingRecurrenceCoefficients

/-- §2.1. The filter on pairs `(n, N)` along which `N → ∞` and `n / N → t`. -/
noncomputable def ratioFilter (t : ℝ) : Filter (ℕ × ℕ) :=
  comap Prod.snd atTop ⊓ comap (fun p : ℕ × ℕ => (p.1 : ℝ) / p.2) (𝓝 t)

/-! ## Layer 1: finite degree -/

/-- §1.1. Root location from the recurrence, for real coefficients of any sign: every real root
`x` of `monicThreeTerm α β n` lies within `√|β k| + √|β (k + 1)|` of `α k` for some `k < n`, where
the terms `β 0` and `β n` are left out. -/
theorem exists_abs_sub_le_of_mem_roots_monicThreeTerm {α β : ℕ → ℝ} {n : ℕ} {x : ℝ}
    (hx : x ∈ (monicThreeTerm α β n).roots) :
    ∃ k < n, |x - α k| ≤
      (if k = 0 then 0 else √|β k|) + (if k + 1 = n then 0 else √|β (k + 1)|) := by
  sorry

/-- §1.2. Deleting the first `m` steps of the recurrence moves the count of zeros at most `x`
by at most `m`: for positive `β`, the polynomial of degree `n` and the associated polynomial of
degree `n - m` built from the shifted coefficients have root counts in `Iic x` within `m`. -/
theorem card_roots_le_sub_card_roots_shift_le {α β : ℕ → ℝ} (hβ : ∀ k, 0 < β (k + 1))
    {m n : ℕ} (hmn : m ≤ n) (x : ℝ) :
    |(((monicThreeTerm α β n).roots.filter (· ≤ x)).card : ℤ) -
      ((monicThreeTerm (fun k => α (k + m)) (fun k => β (k + m)) (n - m)).roots.filter
        (· ≤ x)).card| ≤ m := by
  sorry

/-! ## Layer 2: varying coefficients -/

/-- §2.1. Convergence along `ratioFilter s` for every `s ≥ 0` is uniform on bounded ranges of
`k / N`: for every `T` and `ε > 0`, eventually in `N`, every `k ≤ T N` has
`|α N k - a (k / N)| < ε`. -/
theorem eventually_forall_abs_sub_lt {α : ℕ → ℕ → ℝ} {a : ℝ → ℝ}
    (hα : ∀ s, 0 ≤ s → Tendsto (fun p : ℕ × ℕ => α p.2 p.1) (ratioFilter s) (𝓝 (a s)))
    (T : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ k : ℕ, (k : ℝ) ≤ T * N → |α N k - a ((k : ℝ) / N)| < ε := by
  sorry

/-- §2.2. Moments under varying coefficients: for a family that is positive for all large `N`,
when `α N k → a s` and `β N (k + 1) → b s` along every `ratioFilter s` with `s ≥ 0`, then for
`t > 0` the `j`-th moment of the root measure of the degree-`n` polynomial of family `N` tends,
as `n / N → t`, to the average over `s ∈ [0, t]` of the `j`-th moment of the arcsine law with
centre `a s` and half-width `2 √(b s)` (the case `f = xʲ` of §2.3). -/
theorem tendsto_integral_pow_rootMeasure {α β : ℕ → ℕ → ℝ} {a b : ℝ → ℝ}
    (hβ : ∀ᶠ N in atTop, ∀ k, 0 < β N (k + 1))
    (hα : ∀ s, 0 ≤ s → Tendsto (fun p : ℕ × ℕ => α p.2 p.1) (ratioFilter s) (𝓝 (a s)))
    (hβlim : ∀ s, 0 ≤ s →
      Tendsto (fun p : ℕ × ℕ => β p.2 (p.1 + 1)) (ratioFilter s) (𝓝 (b s)))
    {t : ℝ} (ht : 0 < t) (j : ℕ) :
    Tendsto (fun p : ℕ × ℕ => ∫ x, x ^ j ∂(monicThreeTerm (α p.2) (β p.2) p.1).rootMeasure)
      (ratioFilter t)
      (𝓝 (t⁻¹ * ∫ s in (0 : ℝ)..t,
        Real.pi⁻¹ * ∫ x, (a s + 2 * √(b s) * x) ^ j ∂Chebyshev.measureT)) := by
  sorry

/-- §2.3. The Kuijlaars–Van Assche theorem with limits at every `t ≥ 0`: under the
hypotheses of §2.2, for every continuous `f` the integrals of `f` against the root measures
tend, as `n / N → t > 0`, to the average over `s ∈ [0, t]` of the integral of `f` against the
arcsine law with centre `a s` and half-width `2 √(b s)`. -/
theorem tendsto_integral_rootMeasure {α β : ℕ → ℕ → ℝ} {a b : ℝ → ℝ}
    (hβ : ∀ᶠ N in atTop, ∀ k, 0 < β N (k + 1))
    (hα : ∀ s, 0 ≤ s → Tendsto (fun p : ℕ × ℕ => α p.2 p.1) (ratioFilter s) (𝓝 (a s)))
    (hβlim : ∀ s, 0 ≤ s →
      Tendsto (fun p : ℕ × ℕ => β p.2 (p.1 + 1)) (ratioFilter s) (𝓝 (b s)))
    {t : ℝ} (ht : 0 < t) {f : ℝ → ℝ} (hf : Continuous f) :
    Tendsto (fun p : ℕ × ℕ => ∫ x, f x ∂(monicThreeTerm (α p.2) (β p.2) p.1).rootMeasure)
      (ratioFilter t)
      (𝓝 (t⁻¹ * ∫ s in (0 : ℝ)..t,
        Real.pi⁻¹ * ∫ x, f (a s + 2 * √(b s) * x) ∂Chebyshev.measureT)) := by
  sorry

/-- §2.4. The general limit (the Kuijlaars–Van Assche theorem, with no continuity asked of the
limits): the limits are asked for only at `s > 0`, so `a` and `b` may be unbounded near `0`; the
conclusion holds for every bounded continuous `f`. -/
theorem tendsto_integral_rootMeasure_of_pos {α β : ℕ → ℕ → ℝ} {a b : ℝ → ℝ}
    (hβ : ∀ᶠ N in atTop, ∀ k, 0 < β N (k + 1))
    (hα : ∀ s, 0 < s → Tendsto (fun p : ℕ × ℕ => α p.2 p.1) (ratioFilter s) (𝓝 (a s)))
    (hβlim : ∀ s, 0 < s →
      Tendsto (fun p : ℕ × ℕ => β p.2 (p.1 + 1)) (ratioFilter s) (𝓝 (b s)))
    {t : ℝ} (ht : 0 < t) (f : ℝ →ᵇ ℝ) :
    Tendsto (fun p : ℕ × ℕ => ∫ x, f x ∂(monicThreeTerm (α p.2) (β p.2) p.1).rootMeasure)
      (ratioFilter t)
      (𝓝 (t⁻¹ * ∫ s in (0 : ℝ)..t,
        Real.pi⁻¹ * ∫ x, f (a s + 2 * √(b s) * x) ∂Chebyshev.measureT)) := by
  sorry

/-! ## Layer 3: the two mixtures in closed form -/

/-- §3.1. Averaging the arcsine laws on `[-2 √s, 2 √s]` over `s ∈ [0, t]` gives the semicircle
law of variance `t`. -/
theorem integral_arcsine_mixture_eq_semicircle {t : ℝ≥0} (ht : 0 < t) {f : ℝ → ℝ}
    (hf : Continuous f) :
    (t : ℝ)⁻¹ * ∫ s in (0 : ℝ)..t, Real.pi⁻¹ * ∫ x, f (2 * √s * x) ∂Chebyshev.measureT =
      ∫ x, f x ∂TauCeti.Probability.semicircleReal 0 t := by
  sorry

/-- §3.2. For `c ≥ 0`, averaging the arcsine laws with centre `2 s + c` and half-width
`2 √(s (s + c))` over `s ∈ [0, 1]` gives the Marchenko–Pastur law of ratio `1 / (1 + c)`
dilated by `1 + c`. -/
theorem integral_arcsine_mixture_eq_marchenkoPastur {c : ℝ} (hc : 0 ≤ c) {f : ℝ → ℝ}
    (hf : Continuous f) :
    ∫ s in (0 : ℝ)..1,
        Real.pi⁻¹ * ∫ x, f (2 * s + c + 2 * √(s * (s + c)) * x) ∂Chebyshev.measureT =
      ∫ x, f ((1 + c) * x) ∂TauCeti.Probability.marchenkoPastur (Real.toNNReal (1 + c)⁻¹) := by
  sorry

/-! ## Layer 4: the classical families -/

/-- §4.1. Hermite zeros and the semicircle law: the zeros of the probabilists' Hermite
polynomial `Heₙ`, divided by `2 √n`, are distributed in the limit by the semicircle law on
`[-1, 1]`. -/
theorem tendsto_integral_rootMeasure_hermite {f : ℝ → ℝ} (hf : Continuous f) :
    Tendsto (fun n : ℕ =>
        ∫ x, f (x / (2 * √n)) ∂((hermite n).map (Int.castRingHom ℝ)).rootMeasure)
      atTop (𝓝 (∫ x, f x ∂TauCeti.Probability.semicircleMeasure)) := by
  sorry

/-- §4.2. The Laguerre polynomial `Lₙ^{(α)}` is `(-1)ⁿ / n!` times the monic polynomial of the
recurrence with diagonal `2 k + α + 1` and off-diagonal squares `k (k + α)`. -/
theorem laguerre_eq_C_mul_monicThreeTerm (α : ℝ) (n : ℕ) :
    laguerre α n = C ((-1) ^ n / (n.factorial : ℝ)) *
      monicThreeTerm (fun k : ℕ => 2 * k + α + 1) (fun k : ℕ => k * (k + α)) n := by
  sorry

/-- §4.3. Laguerre zeros with a varying parameter: if eventually `αₙ > -1`, and `αₙ / n → c`,
the zeros of
`Lₙ^{(αₙ)}` divided by `n` are distributed in the limit by the Marchenko–Pastur law of
ratio `1 / (1 + c)` dilated by `1 + c`. -/
theorem tendsto_integral_rootMeasure_laguerre {α : ℕ → ℝ} (hα : ∀ᶠ n in atTop, -1 < α n) {c : ℝ}
    (hc : Tendsto (fun n : ℕ => α n / n) atTop (𝓝 c)) {f : ℝ → ℝ} (hf : Continuous f) :
    Tendsto (fun n : ℕ => ∫ x, f (x / n) ∂(laguerre (α n) n).rootMeasure) atTop
      (𝓝 (∫ x, f ((1 + c) * x)
        ∂TauCeti.Probability.marchenkoPastur (Real.toNNReal (1 + c)⁻¹))) := by
  sorry

/-- §4.4. Jacobi zeros with varying parameters: if eventually `αₙ, βₙ > -1`, `αₙ / n → A` and
`βₙ / n → B`, the zeros of `Pₙ^{(αₙ, βₙ)}` are distributed in the limit by the average over
`s ∈ [0, 1]` of the arcsine laws with centre `(B² - A²) / (2 s + A + B)²` and squared half-width
`16 s (s + A) (s + B) (s + A + B) / (2 s + A + B)⁴`. -/
theorem tendsto_integral_rootMeasure_jacobi {α β : ℕ → ℝ} (hα : ∀ᶠ n in atTop, -1 < α n)
    (hβ : ∀ᶠ n in atTop, -1 < β n) {A B : ℝ} (hA : Tendsto (fun n : ℕ => α n / n) atTop (𝓝 A))
    (hB : Tendsto (fun n : ℕ => β n / n) atTop (𝓝 B)) (f : ℝ →ᵇ ℝ) :
    Tendsto (fun n : ℕ => ∫ x, f x ∂(jacobi (α n) (β n) n).rootMeasure) atTop
      (𝓝 (∫ s in (0 : ℝ)..1, Real.pi⁻¹ * ∫ x,
        f ((B ^ 2 - A ^ 2) / (2 * s + A + B) ^ 2 +
          2 * √(4 * s * (s + A) * (s + B) * (s + A + B) / (2 * s + A + B) ^ 4) * x)
        ∂Chebyshev.measureT)) := by
  sorry

/-- §4.5. The largest zero of `Heₙ` divided by `√n` tends to `2`: eventually every zero is below
`(2 + ε) √n` and some zero is above `(2 - ε) √n`. -/
theorem hermite_largest_zero {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop,
      (∀ x ∈ ((hermite n).map (Int.castRingHom ℝ)).roots, x ≤ (2 + ε) * √n) ∧
      ∃ x ∈ ((hermite n).map (Int.castRingHom ℝ)).roots, (2 - ε) * √n ≤ x := by
  sorry

/-- §4.5. The extreme zeros of `Lₙ^{(αₙ)}` divided by `n` tend to the edges
`(√(1 + c) ∓ 1)²` of the dilated Marchenko–Pastur law, under the hypotheses of §4.3. -/
theorem laguerre_extreme_zeros {α : ℕ → ℝ} (hα : ∀ᶠ n in atTop, -1 < α n) {c : ℝ}
    (hc : Tendsto (fun n : ℕ => α n / n) atTop (𝓝 c)) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop,
      (∀ x ∈ (laguerre (α n) n).roots,
        (√(1 + c) - 1) ^ 2 - ε ≤ x / n ∧ x / n ≤ (√(1 + c) + 1) ^ 2 + ε) ∧
      (∃ x ∈ (laguerre (α n) n).roots, x / n ≤ (√(1 + c) - 1) ^ 2 + ε) ∧
      ∃ x ∈ (laguerre (α n) n).roots, (√(1 + c) + 1) ^ 2 - ε ≤ x / n := by
  sorry

end TauCetiRoadmap.ZerosWithVaryingRecurrenceCoefficients
