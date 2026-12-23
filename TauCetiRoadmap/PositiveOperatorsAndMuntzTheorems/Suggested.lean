module

public import Mathlib
public import TauCeti.Analysis.InnerProductSpace.Gram.Projection

/-!
# Positive operators and Müntz theorems: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry` but one
whose proof is given (5.2), the headlines of the README that carry a Lean name, each with every
conclusion the README attaches to it, together with the definitions their statements need.
The README's targets in prose are of the same standing, stated there with their locators or
proof routes, and are not stated here: the continuity of positive maps and their norm (1.1),
Korovkin's theorem on compact subsets of `ℝᵈ` (1.2), the tail bound of the Bernstein weights
(2.1), the Taylor expansion of `Bₙ f` in forward differences (2.2), the pointwise form of
simultaneous approximation (2.3), preservation of monotonicity of order `k` (3.1), and the
uniform form of Voronovskaya's theorem and the localization principle (4.1).

The conventions of the README are used throughout. Positive operators are Mathlib's positive
linear maps `C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)`; convergence of operators is convergence along an arbitrary
filter in the topology of `C(X, ℝ)`, which for compact `X` is uniform convergence. The Bernstein
polynomial of a function `f : ℝ → ℝ` is the real polynomial `bernsteinPoly n f`, built from
Mathlib's `bernsteinPolynomial` and the values `f (k / n)`; with Lean's `k / 0 = 0` the case
`n = 0` gives the constant `f 0`, as Mathlib's `bernsteinApproximation` does. Real powers are
`Real.rpow`, and `L²` and `Lᵖ` statements on `[0, 1]` use `eLpNorm` for the restricted Lebesgue
measure, so that no element of `Lp` has to be built. The modulus of continuity is a verbatim
local copy of the definition of PolynomialInterpolationAndBestApproximation §5.1. The definitions
carry no `sorry`. The first headline of 5.2, `det_gram_sumElim_eq_mul_infDist_sq`, is the
one-vector case of Tau Ceti's `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`; it is a
target whose proof is given here, to be moved as it stands. The implementation namespace of the
README is `TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Set Finset Topology Polynomial
open scoped ENNReal NNReal

namespace TauCetiRoadmap.PositiveOperatorsAndMuntzTheorems

/-! ## Local copy from PolynomialInterpolationAndBestApproximation -/

/-- 5.1 The modulus of continuity `ω(f, δ)`: the supremum of `|f x - f y|` over pairs at
distance at most `δ`. It is used for continuous functions on compact spaces, where this set of
reals is bounded.

Verbatim local copy of `modulusOfContinuity` of the roadmap
PolynomialInterpolationAndBestApproximation, §5.1, which owns it. -/
def modulusOfContinuity {X : Type*} [PseudoMetricSpace X] (f : X → ℝ) (δ : ℝ) : ℝ :=
  sSup {d | ∃ x y, dist x y ≤ δ ∧ d = |f x - f y|}

/-! ## Layer 1: positive linear operators and Korovkin's theorem -/

section Korovkin

/-- 1.1: a positive linear map satisfies `|L f| ≤ L |f|`. -/
theorem abs_apply_le_apply_abs {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (L : C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)) (f : C(X, ℝ)) : |L f| ≤ L |f| := by
  sorry

/-- 1.1: a positive linear map between spaces of continuous functions on compact spaces is
bounded, with `‖L f‖ ≤ ‖L 1‖ ‖f‖`. -/
theorem norm_apply_le {X Y : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y]
    [CompactSpace Y] (L : C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)) (f : C(X, ℝ)) : ‖L f‖ ≤ ‖L 1‖ * ‖f‖ := by
  sorry

/-- 1.2 Korovkin's theorem on a compact space (DeVore–Lorentz, Chapter 1, Theorem 3.1). If the
functions `Pᵧ(x) = ∑ i, a i y * g i x` are nonnegative and vanish exactly on the diagonal, then
positive linear maps converging to the identity on the test functions `g i` converge to the
identity on every continuous function. -/
theorem tendsto_of_forall_tendsto_test {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [Nontrivial X] {ι : Type*} [Fintype ι] (g a : ι → C(X, ℝ))
    (hP : ∀ x y, 0 ≤ ∑ i, a i y * g i x) (hP₀ : ∀ x y, ∑ i, a i y * g i x = 0 ↔ x = y)
    {α : Type*} {l : Filter α} {L : α → C(X, ℝ) →ₚ[ℝ] C(X, ℝ)}
    (hL : ∀ i, Tendsto (fun n ↦ L n (g i)) l (𝓝 (g i))) (f : C(X, ℝ)) :
    Tendsto (fun n ↦ L n f) l (𝓝 f) := by
  sorry

/-- 1.3 Korovkin's theorem on an interval: positive linear maps of `C([a, b])` converge to the
identity exactly when they do on `1`, `x` and `x²`. -/
theorem tendsto_iff_tendsto_one_id_sq {a b : ℝ} {α : Type*} {l : Filter α}
    (L : α → C(Icc a b, ℝ) →ₚ[ℝ] C(Icc a b, ℝ)) :
    (∀ f, Tendsto (fun n ↦ L n f) l (𝓝 f)) ↔
      Tendsto (fun n ↦ L n 1) l (𝓝 1) ∧
      Tendsto (fun n ↦ L n ⟨fun x ↦ (x : ℝ), continuous_subtypeVal⟩) l
        (𝓝 ⟨fun x ↦ (x : ℝ), continuous_subtypeVal⟩) ∧
      Tendsto (fun n ↦ L n ⟨fun x ↦ (x : ℝ) ^ 2, by fun_prop⟩) l
        (𝓝 ⟨fun x ↦ (x : ℝ) ^ 2, by fun_prop⟩) := by
  sorry

/-- 1.3 Korovkin's theorem for `2π`-periodic functions: positive linear maps of
`C(Real.Angle, ℝ)` converge to the identity exactly when they do on `1`, `cos` and `sin`. -/
theorem tendsto_iff_tendsto_one_cos_sin {α : Type*} {l : Filter α}
    (L : α → C(Real.Angle, ℝ) →ₚ[ℝ] C(Real.Angle, ℝ)) :
    (∀ f, Tendsto (fun n ↦ L n f) l (𝓝 f)) ↔
      Tendsto (fun n ↦ L n 1) l (𝓝 1) ∧
      Tendsto (fun n ↦ L n ⟨Real.Angle.cos, Real.Angle.continuous_cos⟩) l
        (𝓝 ⟨Real.Angle.cos, Real.Angle.continuous_cos⟩) ∧
      Tendsto (fun n ↦ L n ⟨Real.Angle.sin, Real.Angle.continuous_sin⟩) l
        (𝓝 ⟨Real.Angle.sin, Real.Angle.continuous_sin⟩) := by
  sorry

/-- 1.4 The quantitative Korovkin estimate (of Shisha–Mond type): for a positive linear map of
`C([a, b])`, `δ > 0` and `x ∈ [a, b]`,
`|L f x - f x| ≤ |f x| |L 1 x - 1| + (L 1 x + δ⁻² L((· - x)²) x) ω(f, δ)`. -/
theorem abs_apply_sub_le {a b : ℝ} (L : C(Icc a b, ℝ) →ₚ[ℝ] C(Icc a b, ℝ)) (f : C(Icc a b, ℝ))
    {δ : ℝ} (hδ : 0 < δ) (x : Icc a b) :
    |L f x - f x| ≤ |f x| * |L 1 x - 1| +
      (L 1 x + δ⁻¹ ^ 2 * L ⟨fun t ↦ ((t : ℝ) - x) ^ 2, by fun_prop⟩ x) *
        modulusOfContinuity f δ := by
  sorry

end Korovkin

/-! ## Layer 2: the calculus of Bernstein polynomials -/

section BernsteinCalculus

/-- The Bernstein polynomial `Bₙ f = ∑ₖ f(k/n) bₙ,ₖ` of a real function `f`, with Mathlib's
Bernstein basis polynomials `bₙ,ₖ = (n choose k) Xᵏ (1 - X)ⁿ⁻ᵏ`. For `n = 0` it is the constant
`f 0`. -/
def bernsteinPoly (n : ℕ) (f : ℝ → ℝ) : ℝ[X] :=
  ∑ k ∈ range (n + 1), C (f (k / n)) * bernsteinPolynomial ℝ n k

/-- The central moment `Tₙ,ₛ = ∑ₖ (k - nX)ˢ bₙ,ₖ` of the Bernstein basis. -/
def bernsteinCentralMoment (n s : ℕ) : ℝ[X] :=
  ∑ k ∈ range (n + 1), (C (k : ℝ) - C (n : ℝ) * X) ^ s * bernsteinPolynomial ℝ n k

/-- 2.1 The recurrence of the central moments (DeVore–Lorentz, Chapter 10, proof of
Theorem 1.1): `Tₙ,ₛ₊₂ = x (1 - x) (T'ₙ,ₛ₊₁ + n (s + 1) Tₙ,ₛ)`. -/
theorem bernsteinCentralMoment_add_two (n s : ℕ) :
    bernsteinCentralMoment n (s + 2) = X * (1 - X) *
      (derivative (bernsteinCentralMoment n (s + 1)) +
        C ((n : ℝ) * (s + 1)) * bernsteinCentralMoment n s) := by
  sorry

/-- 2.1 The growth of the central moments (DeVore–Lorentz, Chapter 10, (1.5)):
`|Tₙ,ₛ(x)| ≤ Aₛ n^⌊s/2⌋` on `[0, 1]`. -/
theorem exists_abs_eval_bernsteinCentralMoment_le (s : ℕ) :
    ∃ A : ℝ, ∀ n : ℕ, ∀ x ∈ Icc (0 : ℝ) 1,
      |(bernsteinCentralMoment n s).eval x| ≤ A * (n : ℝ) ^ (s / 2) := by
  sorry

/-- 2.2 The derivatives of a Bernstein polynomial (DeVore–Lorentz, Chapter 10, (2.3)):
`(Bₙ f)⁽ᵏ⁾ = n (n - 1) ⋯ (n - k + 1) ∑_{ν ≤ n - k} Δₕᵏ f(ν/n) bₙ₋ₖ,ᵥ` with `h = 1/n`. -/
theorem iterate_derivative_bernsteinPoly (n k : ℕ) (f : ℝ → ℝ) :
    derivative^[k] (bernsteinPoly n f) = (n.descFactorial k : ℝ) •
      ∑ ν ∈ range (n - k + 1),
        C ((fwdDiff (1 / n : ℝ))^[k] f (ν / n)) * bernsteinPolynomial ℝ (n - k) ν := by
  sorry

/-- 2.2 Bernstein operators do not raise the degree of a polynomial, and keep it when `n` is at
least the degree (DeVore–Lorentz, Chapter 10, p. 306). -/
theorem natDegree_bernsteinPoly_eval (p : ℝ[X]) (n : ℕ) :
    (bernsteinPoly n (fun x ↦ p.eval x)).natDegree ≤ p.natDegree ∧
      (p.natDegree ≤ n → (bernsteinPoly n (fun x ↦ p.eval x)).natDegree = p.natDegree) := by
  sorry

/-- 2.3 Simultaneous approximation (DeVore–Lorentz, Chapter 10, Theorem 2.1 (i)): for
`f ∈ Cᵏ[0, 1]`, `(Bₙ f)⁽ᵏ⁾ → f⁽ᵏ⁾` uniformly on `[0, 1]`. -/
theorem tendstoUniformlyOn_iterate_derivative_bernsteinPoly (k : ℕ) {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ k f (Icc 0 1)) :
    TendstoUniformlyOn (fun n x ↦ (derivative^[k] (bernsteinPoly n f)).eval x)
      (iteratedDerivWithin k f (Icc 0 1)) atTop (Icc 0 1) := by
  sorry

end BernsteinCalculus

/-! ## Layer 3: shape preservation -/

section Shape

/-- 3.1: `Bₙ f` is increasing on `[0, 1]` when `f` is (DeVore–Lorentz, Chapter 10,
Theorem 3.3 (i)). -/
theorem monotoneOn_eval_bernsteinPoly {f : ℝ → ℝ} (hf : MonotoneOn f (Icc 0 1)) (n : ℕ) :
    MonotoneOn (fun x ↦ (bernsteinPoly n f).eval x) (Icc 0 1) := by
  sorry

/-- 3.1: for `n ≥ 1`, `Bₙ f` is strictly increasing on `[0, 1]` when `f` is (de Villiers,
Theorem 3.4.3). -/
theorem strictMonoOn_eval_bernsteinPoly {f : ℝ → ℝ} (hf : StrictMonoOn f (Icc 0 1)) {n : ℕ}
    (hn : 1 ≤ n) : StrictMonoOn (fun x ↦ (bernsteinPoly n f).eval x) (Icc 0 1) := by
  sorry

/-- 3.1: `Bₙ f` is convex on `[0, 1]` when `f` is (DeVore–Lorentz, Chapter 10,
Theorem 3.3 (ii), `k = 2`). -/
theorem convexOn_eval_bernsteinPoly {f : ℝ → ℝ} (hf : ConvexOn ℝ (Icc 0 1) f) (n : ℕ) :
    ConvexOn ℝ (Icc 0 1) (fun x ↦ (bernsteinPoly n f).eval x) := by
  sorry

/-- 3.2 Bernstein operators diminish variation (DeVore–Lorentz, Chapter 10,
Theorem 3.3 (iii)). -/
theorem eVariationOn_eval_bernsteinPoly_le (n : ℕ) (f : ℝ → ℝ) :
    eVariationOn (fun x ↦ (bernsteinPoly n f).eval x) (Icc 0 1) ≤ eVariationOn f (Icc 0 1) := by
  sorry

/-- 3.2 The number of zeros of `Bₙ f` in `(0, 1)`, counted with multiplicity, is at most the
number of sign changes of `f(0), f(1/n), …, f(1)` (Pólya–Schoenberg; DeVore–Lorentz,
Chapter 10, Theorem 3.3 (iv)). -/
theorem countP_roots_bernsteinPoly_le (n : ℕ) (f : ℝ → ℝ) :
    (bernsteinPoly n f).roots.countP (fun x ↦ 0 < x ∧ x < 1) ≤
      (∑ k ∈ range (n + 1), C (f (k / n)) * X ^ k).signVariations := by
  sorry

/-- 3.3 Averbach's formula (DeVore–Lorentz, Chapter 10, Theorem 4.1): for `n ≥ 1`,
`Bₙ f - Bₙ₊₁ f = X (1 - X) / (n (n + 1)) ∑ₖ f[k/n, (k+1)/(n+1), (k+1)/n] bₙ₋₁,ₖ`. -/
theorem bernsteinPoly_sub_bernsteinPoly_succ {n : ℕ} (hn : 1 ≤ n) (f : ℝ → ℝ) :
    bernsteinPoly n f - bernsteinPoly (n + 1) f =
      C (1 / ((n : ℝ) * (n + 1))) * X * (1 - X) *
        ∑ k ∈ range n,
          C ((slope f ((k + 1) / (n + 1)) ((k + 1) / n) - slope f (k / n) ((k + 1) / (n + 1))) /
              ((k + 1) / n - k / n)) * bernsteinPolynomial ℝ (n - 1) k := by
  sorry

/-- 3.3 For convex `f` and `n ≥ 1`, `f ≤ Bₙ₊₁ f ≤ Bₙ f` on `[0, 1]` (DeVore–Lorentz,
Chapter 10, Corollary 4.2). -/
theorem le_eval_bernsteinPoly_succ_le_of_convexOn {f : ℝ → ℝ} (hf : ConvexOn ℝ (Icc 0 1) f)
    {n : ℕ} (hn : 1 ≤ n) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) :
    f x ≤ (bernsteinPoly (n + 1) f).eval x ∧
      (bernsteinPoly (n + 1) f).eval x ≤ (bernsteinPoly n f).eval x := by
  sorry

/-- 3.3 For strictly convex `f` and `n ≥ 1`, `f < Bₙ₊₁ f < Bₙ f` on `(0, 1)` (DeVore–Lorentz,
Chapter 10, Corollary 4.2). -/
theorem lt_eval_bernsteinPoly_succ_lt_of_strictConvexOn {f : ℝ → ℝ}
    (hf : StrictConvexOn ℝ (Icc 0 1) f) {n : ℕ} (hn : 1 ≤ n) {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) :
    f x < (bernsteinPoly (n + 1) f).eval x ∧
      (bernsteinPoly (n + 1) f).eval x < (bernsteinPoly n f).eval x := by
  sorry

end Shape

/-! ## Layer 4: Voronovskaya's theorem and saturation -/

section Voronovskaya

/-- 4.1 Voronovskaya's theorem (DeVore–Lorentz, Chapter 10, Theorem 3.1): if `f` is bounded on
`[0, 1]`, differentiable near `x ∈ (0, 1)` and twice differentiable at `x`, then
`n (Bₙ f(x) - f(x)) → x (1 - x) f''(x) / 2`. -/
theorem tendsto_mul_eval_bernsteinPoly_sub {f f' : ℝ → ℝ} {M : ℝ}
    (hM : ∀ t ∈ Icc (0 : ℝ) 1, |f t| ≤ M) {x f₂ : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1)
    (hf' : ∀ᶠ y in 𝓝 x, HasDerivAt f (f' y) y) (hf₂ : HasDerivAt f' f₂ x) :
    Tendsto (fun n : ℕ ↦ (n : ℝ) * ((bernsteinPoly n f).eval x - f x)) atTop
      (𝓝 (x * (1 - x) / 2 * f₂)) := by
  sorry

/-- 4.2 Videnskij's quantitative form (Gupta–Tachev, Theorem 4.2): for `f ∈ C²[0, 1]`,
`n ≥ 1` and `x ∈ [0, 1]`,
`|n (Bₙ f(x) - f(x)) - x (1 - x) f''(x) / 2| ≤ x (1 - x) ω(f'', √(2/n))`. -/
theorem abs_mul_eval_bernsteinPoly_sub_sub_le {f : ℝ → ℝ} (hf : ContDiffOn ℝ 2 f (Icc 0 1))
    {n : ℕ} (hn : 1 ≤ n) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) :
    |(n : ℝ) * ((bernsteinPoly n f).eval x - f x) -
        x * (1 - x) / 2 * iteratedDerivWithin 2 f (Icc 0 1) x| ≤
      x * (1 - x) * modulusOfContinuity
        (fun t : Icc (0 : ℝ) 1 ↦ iteratedDerivWithin 2 f (Icc 0 1) t) (Real.sqrt (2 / n)) := by
  sorry

/-- 4.3 A converse of Voronovskaya's theorem (DeVore–Lorentz, Chapter 10, Theorem 4.3): if `f`
is bounded on `[0, 1]`, continuous on `[a, b] ⊆ [0, 1]`, and for every `x ∈ (a, b)` and `ε > 0`
frequently `n (Bₙ f(x) - f(x)) ≥ -ε`, then `f` is convex on `[a, b]`. -/
theorem convexOn_of_frequently_le_mul_eval_bernsteinPoly_sub {f : ℝ → ℝ} {M a b : ℝ}
    (hM : ∀ t ∈ Icc (0 : ℝ) 1, |f t| ≤ M) (ha : 0 ≤ a) (hb : b ≤ 1)
    (hf : ContinuousOn f (Icc a b))
    (h : ∀ x ∈ Ioo a b, ∀ ε > (0 : ℝ),
      ∃ᶠ n : ℕ in atTop, -ε ≤ (n : ℝ) * ((bernsteinPoly n f).eval x - f x)) :
    ConvexOn ℝ (Icc a b) f := by
  sorry

/-- 4.3 Saturation (DeVore–Lorentz, Chapter 10, p. 311): for `f ∈ C[0, 1]`,
`n (Bₙ f(x) - f(x)) → 0` at every `x ∈ [0, 1]` exactly when `f` is affine on `[0, 1]`. -/
theorem tendsto_mul_eval_bernsteinPoly_sub_zero_iff {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc 0 1)) :
    (∀ x ∈ Icc (0 : ℝ) 1,
        Tendsto (fun n : ℕ ↦ (n : ℝ) * ((bernsteinPoly n f).eval x - f x)) atTop (𝓝 0)) ↔
      ∃ c d : ℝ, ∀ x ∈ Icc (0 : ℝ) 1, f x = c + d * x := by
  sorry

end Voronovskaya

/-! ## Layer 5: Cauchy determinants and the `L²` Müntz theorem -/

section MuntzL2

/-- 5.1 Cauchy's determinant (DeVore–Lorentz, Chapter 11, (5.9)):
`det (1/(aᵢ + bⱼ)) = ∏_{i<j} (aⱼ - aᵢ)(bⱼ - bᵢ) / ∏_{i,j} (aᵢ + bⱼ)`. -/
theorem det_cauchy {K : Type*} [Field K] {n : ℕ} (a b : Fin n → K)
    (h : ∀ i j, a i + b j ≠ 0) :
    (Matrix.of fun i j ↦ (a i + b j)⁻¹).det =
      (∏ i, ∏ j ∈ Ioi i, (a j - a i) * (b j - b i)) / ∏ i, ∏ j, (a i + b j) := by
  sorry

/-- 5.2 The Gram determinant of a family completed by one vector is the Gram determinant of the
family times the squared distance of that vector to the span of the family (DeVore–Lorentz,
Chapter 11, Proposition 5.3, in product form; for a dependent family both sides are `0`). The
one-vector case of Tau Ceti's `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`; the proof
is given. -/
theorem det_gram_sumElim_eq_mul_infDist_sq {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
    [InnerProductSpace 𝕜 E] {n : ℕ} (v : Fin n → E) (g : E) :
    (Matrix.gram 𝕜 (Sum.elim v fun _ : Unit ↦ g)).det =
      (Matrix.gram 𝕜 v).det *
        ((Metric.infDist g (Submodule.span 𝕜 (Set.range v) : Set E) ^ 2 : ℝ) : 𝕜) := by
  have : FiniteDimensional 𝕜 (Submodule.span 𝕜 (Set.range v)) :=
    FiniteDimensional.span_of_finite 𝕜 (Set.finite_range v)
  rw [Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection v (fun _ : Unit ↦ g) rfl]
  congr 1
  rw [Matrix.det_unique, Matrix.gram_apply, inner_self_eq_norm_sq_to_K,
    Submodule.starProjection_orthogonal_val, ← dist_eq_norm,
    Submodule.dist_starProjection_eq_infDist]
  push_cast
  rfl

/-- 5.2 The `L²[0, 1]` distance from `xᑫ` to the span of distinct powers `x^λₖ`, all exponents
greater than `-1/2` (DeVore–Lorentz, Chapter 11, Theorem 5.4):
`inf_c ∫₀¹ (xᑫ - ∑ₖ cₖ x^λₖ)² = (2q + 1)⁻¹ ∏ₖ ((q - λₖ)/(q + λₖ + 1))²`. -/
theorem iInf_integral_sq_rpow_sub_sum {n : ℕ} {q : ℝ} (hq : -1 / 2 < q) {lam : Fin n → ℝ}
    (hlam : ∀ k, -1 / 2 < lam k) (hinj : Function.Injective lam) :
    ⨅ c : Fin n → ℝ, ∫ x in (0 : ℝ)..1, (x ^ q - ∑ k, c k * x ^ lam k) ^ 2 =
      (2 * q + 1)⁻¹ * ∏ k, ((q - lam k) / (q + lam k + 1)) ^ 2 := by
  sorry

/-- 5.3 The full Müntz theorem in `L²[0, 1]` (Borwein–Erdélyi, Theorem 4.2.2): for distinct
exponents `λₖ > -1/2`, the span of the `x^λₖ` is dense in `L²[0, 1]` exactly when
`∑ₖ (2λₖ + 1)/((2λₖ + 1)² + 1) = ∞`. -/
theorem forall_exists_eLpNorm_sub_lt_iff_not_summable {lam : ℕ → ℝ}
    (hinj : Function.Injective lam) (hlam : ∀ k, -1 / 2 < lam k) :
    (∀ f : ℝ → ℝ, MemLp f 2 (volume.restrict (Icc 0 1)) → ∀ ε > (0 : ℝ),
        ∃ s : Finset ℕ, ∃ c : ℕ → ℝ,
          eLpNorm (fun x ↦ f x - ∑ k ∈ s, c k * x ^ lam k) 2 (volume.restrict (Icc 0 1)) <
            ENNReal.ofReal ε) ↔
      ¬ Summable (fun k ↦ (2 * lam k + 1) / ((2 * lam k + 1) ^ 2 + 1)) := by
  sorry

end MuntzL2

/-! ## Layer 6: uniform and `Lᵖ` Müntz theorems -/

section MuntzUniform

/-- 6.1 Golitschek's estimate (DeVore–Lorentz, Chapter 11, (5.3) in the proof of
Proposition 5.2): for `q ≥ 0` and
distinct positive exponents, `xᑫ` is within `∏ₖ |1 - q/λₖ|` of the span of the `x^λₖ`
uniformly on `[0, 1]`. -/
theorem exists_abs_rpow_sub_sum_le_prod {n : ℕ} {q : ℝ} (hq : 0 ≤ q) {lam : Fin n → ℝ}
    (hlam : ∀ k, 0 < lam k) (hinj : Function.Injective lam) :
    ∃ c : Fin n → ℝ, ∀ x ∈ Icc (0 : ℝ) 1,
      |x ^ q - ∑ k, c k * x ^ lam k| ≤ ∏ k, |1 - q / lam k| := by
  sorry

/-- 6.2 The Müntz–Szász theorem in `C[0, 1]` (DeVore–Lorentz, Chapter 11, Theorem 5.1;
Borwein–Erdélyi, Theorem 4.2.1): for distinct exponents `λₖ ≥ δ > 0`, the span of `1` and the
`x^λₖ` is dense in `C[0, 1]` exactly when `∑ₖ 1/λₖ = ∞`. -/
theorem dense_span_one_rpow_iff {lam : ℕ → ℝ} (hinj : Function.Injective lam) {δ : ℝ}
    (hδ : 0 < δ) (hlam : ∀ k, δ ≤ lam k) :
    Dense (Submodule.span ℝ (insert 1 (Set.range fun k ↦
        (⟨fun x : Icc (0 : ℝ) 1 ↦ (x : ℝ) ^ lam k,
          (Real.continuous_rpow_const (hδ.le.trans (hlam k))).comp continuous_subtypeVal⟩ :
            C(Icc (0 : ℝ) 1, ℝ)))) : Set C(Icc (0 : ℝ) 1, ℝ)) ↔
      ¬ Summable (fun k ↦ 1 / lam k) := by
  sorry

/-- 6.3 The Müntz theorem in `Lᵖ[0, 1]`, `1 ≤ p < ∞` (DeVore–Lorentz, Chapter 11,
Theorem 5.1): for distinct exponents, each `0` or at least `δ > 0`, the span of the `x^λₖ` is
dense in `Lᵖ[0, 1]` exactly when `∑ₖ 1/λₖ = ∞` (a zero exponent contributes `1/0 = 0`). The
bound `δ` is a convenience of the route: Borwein–Erdélyi, Theorem 4.2.4, does without it. -/
theorem forall_exists_eLpNorm_sub_lt_iff_not_summable_one_div {p : ℝ≥0∞} (hp : 1 ≤ p)
    (hp' : p ≠ ∞) {lam : ℕ → ℝ} (hinj : Function.Injective lam) {δ : ℝ} (hδ : 0 < δ)
    (hlam : ∀ k, lam k = 0 ∨ δ ≤ lam k) :
    (∀ f : ℝ → ℝ, MemLp f p (volume.restrict (Icc 0 1)) → ∀ ε > (0 : ℝ),
        ∃ s : Finset ℕ, ∃ c : ℕ → ℝ,
          eLpNorm (fun x ↦ f x - ∑ k ∈ s, c k * x ^ lam k) p (volume.restrict (Icc 0 1)) <
            ENNReal.ofReal ε) ↔
      ¬ Summable (fun k ↦ 1 / lam k) := by
  sorry

/-- 6.4 The closure of a nondense Müntz space (Clarkson–Erdős; DeVore–Lorentz, Chapter 11,
Theorem 6.2): for strictly increasing natural exponents with `∑ₖ 1/λₖ < ∞`, a function
`f ∈ C[0, 1]` lies in the closed span of the `x^λₖ` exactly when it is the sum of a power
series `∑ₖ aₖ x^λₖ` at every `x ∈ [0, 1)`. -/
theorem mem_topologicalClosure_span_pow_iff {lam : ℕ → ℕ} (hlam : StrictMono lam)
    (hsum : Summable (fun k ↦ 1 / (lam k : ℝ))) (f : C(Icc (0 : ℝ) 1, ℝ)) :
    f ∈ (Submodule.span ℝ (Set.range fun k ↦
        (⟨fun x : Icc (0 : ℝ) 1 ↦ (x : ℝ) ^ lam k, by fun_prop⟩ :
          C(Icc (0 : ℝ) 1, ℝ)))).topologicalClosure ↔
      ∃ a : ℕ → ℝ, ∀ x : Icc (0 : ℝ) 1, (x : ℝ) < 1 →
        HasSum (fun k ↦ a k * (x : ℝ) ^ lam k) (f x) := by
  sorry

end MuntzUniform

-- Supplier contracts: the Mathlib declarations that the README names as route tools, present
-- at the pinned revision.

#check @PositiveLinearMap
#check @banach_steinhaus
#check @ContinuousMap.norm_le
#check @ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn
#check @IsCompact.exists_isMinOn
#check @Real.Angle.cos
#check @Real.Angle.sin
#check @Real.Angle.continuous_cos
#check @Real.Angle.continuous_sin
#check @bernsteinPolynomial
#check @bernsteinPolynomial.sum
#check @bernsteinPolynomial.sum_smul
#check @bernsteinPolynomial.variance
#check @bernsteinPolynomial.derivative_succ
#check @bernsteinPolynomial.derivative_zero
#check @bernsteinApproximation
#check @bernsteinApproximation_uniform
#check @bernstein_nonneg
#check @fwdDiff
#check @fwdDiff_iter_eq_sum_shift
#check @Polynomial.fwdDiff_iter_degree_eq_factorial
#check @Polynomial.fwdDiff_iter_eq_zero_of_degree_lt
#check @exists_hasDerivAt_eq_slope
#check @monotoneOn_of_deriv_nonneg
#check @strictMonoOn_of_deriv_pos
#check @convexOn_of_deriv2_nonneg
#check @ConvexOn.slope_mono_adjacent
#check @ConvexOn.map_sum_le
#check @StrictConvexOn.map_sum_lt
#check @eVariationOn
#check @Polynomial.signVariations
#check @Polynomial.roots_countP_pos_le_signVariations
#check @taylor_isLittleO
#check @taylor_mean_remainder_lagrange
#check @Matrix.det_succ_row
#check @Matrix.det_updateRow_add_smul_self
#check @Matrix.det_fromBlocks_zero₂₁
#check @Matrix.gram
#check @Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection
#check @Submodule.starProjection_orthogonal_val
#check @Submodule.dist_starProjection_eq_infDist
#check @integral_rpow
#check @polynomialFunctions_closure_eq_top
#check @MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le
#check @MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le
#check @Real.add_one_le_exp
#check @intervalIntegral.norm_integral_le_integral_norm
#check @CompactSpace.uniformContinuous_of_continuous

end TauCetiRoadmap.PositiveOperatorsAndMuntzTheorems
