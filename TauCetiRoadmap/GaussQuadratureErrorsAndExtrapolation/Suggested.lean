module

public import Mathlib

/-!
# Gauss quadrature errors and extrapolation: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib, with `sorry` proofs, together with the
definitions those statements need; every definition has a real body. The README's other
headlines are targets of the same standing, stated in prose.

Conventions (README, Conventions). A quadrature rule with `m` nodes is a pair of weights and
nodes `w x : Fin m → ℝ`, applied to `f` as `∑ i, w i * f (x i)`; its error is the integral minus
the rule. Measures are `μ : Measure ℝ`; a measure concentrated on `[a, b]` is one with
`∀ᵐ t ∂μ, t ∈ Icc a b`. Derivatives of a function on `[a, b]` are taken within `[a, b]`
(`iteratedDerivWithin k f (Icc a b)`), and `C^k` on `[a, b]` is `ContDiffOn ℝ k f (Icc a b)`.
The composite trapezoidal rule is Mathlib's `trapezoidal_integral f N a b`, Bernoulli numbers are
Mathlib's `bernoulli`, the Chebyshev points are Mathlib's `Polynomial.Chebyshev.node n j`, and
Lebesgue measure on `[-1, 1]` is `legendreMeasure`.

Local copies. `IsOrthogonalityMeasure`, `pairing`, `monic`, `normSq`, `zeros` and
`christoffelNumber` are verbatim copies of the definitions of
SpecialFunctionsOrthogonalPolynomialsGeneral (its 2.1, 2.2, 2.3, 5.1 and 5.3). `polyDegLE` and
`bestApproxError` are verbatim copies of the definitions of
PolynomialInterpolationAndBestApproximation (its 2.1). `bernsteinEllipse` is a verbatim copy of
the definition of ChebyshevSeriesAndRationalApproximation (its 5.1). They live in this roadmap's
namespace under their short names.

Mathlib supplies `trapezoidal_integral`, `trapezoidal_error_le_of_c2`, `bernoulli`,
`exists_eq_const_mul_setIntegral_of_nonneg`, `Lagrange.basis`, `Polynomial.Chebyshev.T`,
`Polynomial.Chebyshev.node`, `Polynomial.Chebyshev.integral_eq_sumZeroes`,
`AbsolutelyContinuousOnInterval`, `eVariationOn` and `Set.IccExtend`. The names of 1.1 and 3.1
follow `NASC.exists_gauss_remainder` and `NASC.exists_compositeTrapezoid_eulerMaclaurin` of
lean-NASC (`NASC/Quadrature.lean`, commit 609a366), which prove those targets in another form.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.GaussQuadratureErrorsAndExtrapolation

open Polynomial MeasureTheory Filter Topology Set Asymptotics
open scoped BigOperators Nat

/-! ## Local copies of definitions owned elsewhere -/

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 2.1: an orthogonality measure
(DLMF 18.2.4_5), every moment finite and the support infinite. -/
structure IsOrthogonalityMeasure (μ : Measure ℝ) : Prop where
  integrable_pow : ∀ n : ℕ, Integrable (fun x : ℝ => x ^ n) μ
  support_infinite : μ.support.Infinite

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 2.1: the moment pairing
`⟨p, q⟩ = ∫ p(x) q(x) dμ(x)`. -/
def pairing (μ : Measure ℝ) (p q : ℝ[X]) : ℝ :=
  ∫ x, p.eval x * q.eval x ∂μ

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 2.2: the monic orthogonal
polynomials, by Gram–Schmidt applied to the monomials. -/
def monic (μ : Measure ℝ) : ℕ → ℝ[X]
  | n => X ^ n - ∑ k : Fin n,
      C (pairing μ (X ^ n) (monic μ k) / pairing μ (monic μ k) (monic μ k)) * monic μ k
decreasing_by exact k.isLt

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 2.3: `h_n` (DLMF 18.2.5). -/
def normSq (μ : Measure ℝ) (p : ℕ → ℝ[X]) (n : ℕ) : ℝ :=
  pairing μ (p n) (p n)

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 5.1: the zeros of `monic μ n` in
increasing order. -/
def zeros (μ : Measure ℝ) (n : ℕ) (i : Fin n) : ℝ :=
  ((monic μ n).roots.sort (· ≤ ·)).getD i 0

/-- Local copy of SpecialFunctionsOrthogonalPolynomialsGeneral 5.3: the Christoffel numbers
(DLMF 18.2.37). -/
def christoffelNumber (μ : Measure ℝ) (n : ℕ) (i : Fin n) : ℝ :=
  (∫ x, ((monic μ n /ₘ (X - C (zeros μ n i))).eval x) ∂μ) /
    (derivative (monic μ n)).eval (zeros μ n i)

/-- Local copy of PolynomialInterpolationAndBestApproximation 2.1: the polynomials of degree at
most `n`, as continuous functions on `[a, b]`. -/
def polyDegLE (a b : ℝ) (n : ℕ) : Set C(Icc a b, ℝ) :=
  {g | ∃ p : ℝ[X], p.natDegree ≤ n ∧ p.toContinuousMapOn (Icc a b) = g}

/-- Local copy of PolynomialInterpolationAndBestApproximation 2.1: the error `Eₙ(f)` of best
uniform approximation of `f` on `[a, b]` by polynomials of degree at most `n`: the distance in
the supremum norm from `f` to `polyDegLE a b n`. -/
def bestApproxError (a b : ℝ) (n : ℕ) (f : C(Icc a b, ℝ)) : ℝ :=
  Metric.infDist f (polyDegLE a b n)

/-- Local copy of ChebyshevSeriesAndRationalApproximation 5.1: the open Bernstein ellipse with
foci `±1` and semi-axis sum `ρ` (for `ρ > 1`). -/
def bernsteinEllipse (ρ : ℝ) : Set ℂ := {z | ‖z - 1‖ + ‖z + 1‖ < ρ + ρ⁻¹}

/-! ## Layer 1: the errors of the Gauss, Radau and Lobatto rules -/

/-- 1.1 The Gauss error formula (Gautschi, *Orthogonal Polynomials*, Corollary to
Theorem 1.48): for `μ` concentrated on `[a, b]` and `f` of class `C^{2n}` there, the error of the
`n`-point Gauss rule is `f^{(2n)}(ξ)/(2n)! · ∫ π_n² dμ` for some `ξ ∈ (a, b)`. -/
theorem exists_gauss_remainder {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) (n : ℕ) {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ (2 * n : ℕ) f (Icc a b)) :
    ∃ ξ ∈ Ioo a b, (∫ x, f x ∂μ) - ∑ i, christoffelNumber μ n i * f (zeros μ n i) =
      iteratedDerivWithin (2 * n) f (Icc a b) ξ / (2 * n)! * normSq μ (monic μ) n := by
  sorry

/-- 1.2 The interpolatory weights of the nodes `x` for `μ`: `w_i = ∫ ℓ_i dμ`, with `ℓ_i` the
Lagrange basis polynomials of the nodes. -/
def interpWeight (μ : Measure ℝ) {m : ℕ} (x : Fin m → ℝ) (i : Fin m) : ℝ :=
  ∫ t, (Lagrange.basis Finset.univ x i).eval t ∂μ

/-- 1.2 The Radau measure `|t − a| dμ(t)`. -/
def radauMeasure (μ : Measure ℝ) (a : ℝ) : Measure ℝ :=
  μ.withDensity fun x => ENNReal.ofReal |a - x|

/-- 1.2 The Lobatto measure `|t − a| |t − b| dμ(t)`. -/
def lobattoMeasure (μ : Measure ℝ) (a b : ℝ) : Measure ℝ :=
  μ.withDensity fun x => ENNReal.ofReal (|a - x| * |b - x|)

/-- 1.2 The `n + 1` Radau nodes: `a` followed by the zeros of the `n`-th monic orthogonal
polynomial of the Radau measure. -/
def radauNode (μ : Measure ℝ) (a : ℝ) (n : ℕ) : Fin (n + 1) → ℝ :=
  Fin.cons (α := fun _ => ℝ) a (zeros (radauMeasure μ a) n)

/-- 1.2 The `n + 2` Lobatto nodes: `a`, the zeros of the `n`-th monic orthogonal polynomial of
the Lobatto measure, and `b`. -/
def lobattoNode (μ : Measure ℝ) (a b : ℝ) (n : ℕ) : Fin (n + 2) → ℝ :=
  Fin.cons (α := fun _ => ℝ) a (Fin.snoc (α := fun _ => ℝ) (zeros (lobattoMeasure μ a b) n) b)

/-- 1.2 The Radau and Lobatto measures are orthogonality measures, and the Radau and Lobatto
nodes are distinct, with the interior nodes in `(a, b)`. -/
theorem radau_lobatto_spec {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) :
    IsOrthogonalityMeasure (radauMeasure μ a) ∧ IsOrthogonalityMeasure (lobattoMeasure μ a b) ∧
      ∀ n, Function.Injective (radauNode μ a n) ∧ Function.Injective (lobattoNode μ a b n) ∧
        (∀ i, zeros (radauMeasure μ a) n i ∈ Ioo a b) ∧
          ∀ i, zeros (lobattoMeasure μ a b) n i ∈ Ioo a b := by
  sorry

/-- 1.3 The `(n + 1)`-point Radau rule is exact for every polynomial of degree at most `2n`
(Gautschi, *Orthogonal Polynomials*, (1.4.21) and p. 26), and its weights are positive. -/
theorem radau_exact {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) (n : ℕ) :
    (∀ q : ℝ[X], q.natDegree ≤ 2 * n →
      ∫ t, q.eval t ∂μ =
        ∑ i, interpWeight μ (radauNode μ a n) i * q.eval (radauNode μ a n i)) ∧
      ∀ i, 0 < interpWeight μ (radauNode μ a n) i := by
  sorry

/-- 1.3 The Radau error (Gautschi, *Orthogonal Polynomials*, (1.4.23)): for `f` of class
`C^{2n+1}` on `[a, b]` the error is `γ f^{(2n+1)}(ξ)/(2n+1)!` with `γ = ∫ π_n(·; μ_a)² dμ_a > 0`
and some `ξ ∈ [a, b]`. -/
theorem exists_radau_remainder {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) (n : ℕ) {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ (2 * n + 1 : ℕ) f (Icc a b)) :
    0 < normSq (radauMeasure μ a) (monic (radauMeasure μ a)) n ∧
      ∃ ξ ∈ Icc a b, (∫ x, f x ∂μ) -
          ∑ i, interpWeight μ (radauNode μ a n) i * f (radauNode μ a n i) =
        iteratedDerivWithin (2 * n + 1) f (Icc a b) ξ / (2 * n + 1)! *
          normSq (radauMeasure μ a) (monic (radauMeasure μ a)) n := by
  sorry

/-- 1.4 The `(n + 2)`-point Lobatto rule is exact for every polynomial of degree at most
`2n + 1` (Gautschi, *Orthogonal Polynomials*, (1.4.22) and p. 26). -/
theorem lobatto_exact {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) (n : ℕ) (q : ℝ[X]) (hq : q.natDegree ≤ 2 * n + 1) :
    ∫ t, q.eval t ∂μ =
      ∑ i, interpWeight μ (lobattoNode μ a b n) i * q.eval (lobattoNode μ a b n i) := by
  sorry

/-- 1.4 The Lobatto error (Gautschi, *Orthogonal Polynomials*, (1.4.24)): for `f` of class
`C^{2n+2}` on `[a, b]` the error is `−γ f^{(2n+2)}(ξ)/(2n+2)!` with
`γ = ∫ π_n(·; μ_{a,b})² dμ_{a,b} > 0` and some `ξ ∈ [a, b]`. -/
theorem exists_lobatto_remainder {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) (n : ℕ) {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ (2 * n + 2 : ℕ) f (Icc a b)) :
    0 < normSq (lobattoMeasure μ a b) (monic (lobattoMeasure μ a b)) n ∧
      ∃ ξ ∈ Icc a b, (∫ x, f x ∂μ) -
          ∑ i, interpWeight μ (lobattoNode μ a b n) i * f (lobattoNode μ a b n i) =
        -(iteratedDerivWithin (2 * n + 2) f (Icc a b) ξ / (2 * n + 2)! *
          normSq (lobattoMeasure μ a b) (monic (lobattoMeasure μ a b)) n) := by
  sorry

/-! ## Layer 2: convergence of positive rules -/

/-- 2.1 Steklov's theorem (Kress, *Linear Integral Equations*, Corollary 12.5): for rules with
nonnegative weights and nodes in `[a, b]` whose weight sums converge to `μ(ℝ)`, convergence for
every continuous function is equivalent to convergence on a dense subset of `C([a, b])`. -/
theorem tendsto_sum_iff_of_nonneg {μ : Measure ℝ} [IsFiniteMeasure μ] {a b : ℝ} (hab : a ≤ b)
    (hμ : ∀ᵐ t ∂μ, t ∈ Icc a b) {m : ℕ → ℕ} {w x : (n : ℕ) → Fin (m n) → ℝ}
    (hx : ∀ n i, x n i ∈ Icc a b) (hw : ∀ n i, 0 ≤ w n i)
    (h1 : Tendsto (fun n => ∑ i, w n i) atTop (𝓝 (μ univ).toReal))
    {D : Set C(Icc a b, ℝ)} (hD : Dense D) :
    (∀ f : ℝ → ℝ, ContinuousOn f (Icc a b) →
      Tendsto (fun n => ∑ i, w n i * f (x n i)) atTop (𝓝 (∫ t, f t ∂μ))) ↔
      ∀ g ∈ D, Tendsto (fun n => ∑ i, w n i * IccExtend hab g (x n i)) atTop
        (𝓝 (∫ t, IccExtend hab g t ∂μ)) := by
  sorry

/-- 2.1 Positive rules that are eventually exact on every polynomial converge for every
continuous function (Kress, Corollary 12.5, with the polynomials as the dense set). -/
theorem tendsto_sum_of_nonneg_of_exact {μ : Measure ℝ} [IsFiniteMeasure μ] {a b : ℝ}
    (hμ : ∀ᵐ t ∂μ, t ∈ Icc a b) {m : ℕ → ℕ} {w x : (n : ℕ) → Fin (m n) → ℝ}
    (hx : ∀ n i, x n i ∈ Icc a b) (hw : ∀ n i, 0 ≤ w n i)
    (hexact : ∀ p : ℝ[X], ∀ᶠ n in atTop, ∫ t, p.eval t ∂μ = ∑ i, w n i * p.eval (x n i))
    {f : ℝ → ℝ} (hf : ContinuousOn f (Icc a b)) :
    Tendsto (fun n => ∑ i, w n i * f (x n i)) atTop (𝓝 (∫ t, f t ∂μ)) := by
  sorry

/-- 2.2 The Gauss rule is near-best (Gautschi, *Numerical Analysis*, §3.2.3(c)):
`|E_n(f)| ≤ 2 μ(ℝ) E_{2n−1}(f)` for `n ≥ 1` and `f` continuous on `[a, b]`. -/
theorem abs_integral_sub_gauss_le {μ : Measure ℝ} (hμ : IsOrthogonalityMeasure μ) {a b : ℝ}
    (hab : ∀ᵐ x ∂μ, x ∈ Icc a b) {n : ℕ} (hn : 1 ≤ n) {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc a b)) :
    |(∫ x, f x ∂μ) - ∑ i, christoffelNumber μ n i * f (zeros μ n i)| ≤
      2 * (μ univ).toReal *
        bestApproxError a b (2 * n - 1) ⟨(Icc a b).domRestrict f, hf.domRestrict⟩ := by
  sorry

/-! ## Layer 3: the Euler–Maclaurin expansion of the trapezoidal rule -/

/-- 3.1 The Euler–Maclaurin formula on a uniform mesh with a mean value remainder
(Stoer–Bulirsch, (3.3.4)): for `f` of class `C^{2m+2}` on `[a, b]`, `N ≥ 1` and
`h = (b − a)/N`,
`T(h) = ∫ f + Σ_{l=1}^m B_{2l}/(2l)! h^{2l} (f^{(2l−1)}(b) − f^{(2l−1)}(a))` plus
`B_{2m+2}/(2m+2)! h^{2m+2} (b − a) f^{(2m+2)}(ξ)` for some `ξ ∈ (a, b)`. -/
theorem exists_compositeTrapezoid_eulerMaclaurin {a b : ℝ} (hab : a < b) {N : ℕ} (hN : 0 < N)
    (m : ℕ) {f : ℝ → ℝ} (hf : ContDiffOn ℝ (2 * m + 2 : ℕ) f (Icc a b)) :
    ∃ ξ ∈ Ioo a b, trapezoidal_integral f N a b =
      (∫ x in a..b, f x) +
        ∑ l ∈ Finset.Icc 1 m, (bernoulli (2 * l) : ℝ) / (2 * l)! * ((b - a) / N) ^ (2 * l) *
          (iteratedDerivWithin (2 * l - 1) f (Icc a b) b -
            iteratedDerivWithin (2 * l - 1) f (Icc a b) a) +
        (bernoulli (2 * m + 2) : ℝ) / (2 * m + 2)! * ((b - a) / N) ^ (2 * m + 2) * (b - a) *
          iteratedDerivWithin (2 * m + 2) f (Icc a b) ξ := by
  sorry

/-- 3.2 The periodic case: for a `(b − a)`-periodic `f` of class `C^{2m+2}` on `ℝ`, the
trapezoidal error is `B_{2m+2}/(2m+2)! h^{2m+2} (b − a) f^{(2m+2)}(ξ)` for some `ξ ∈ (a, b)`, and
`|T(h) − ∫ f| ≤ |B_{2m+2}| (b − a) M h^{2m+2}/(2m+2)!` whenever `|f^{(2m+2)}| ≤ M`. -/
theorem trapezoidal_sub_integral_of_periodic {a b : ℝ} (hab : a < b) {N : ℕ} (hN : 0 < N)
    (m : ℕ) {f : ℝ → ℝ} (hf : ContDiff ℝ (2 * m + 2 : ℕ) f) (hper : Function.Periodic f (b - a)) :
    (∃ ξ ∈ Ioo a b, trapezoidal_integral f N a b - ∫ x in a..b, f x =
        (bernoulli (2 * m + 2) : ℝ) / (2 * m + 2)! * ((b - a) / N) ^ (2 * m + 2) * (b - a) *
          iteratedDeriv (2 * m + 2) f ξ) ∧
      ∀ M : ℝ, (∀ x, |iteratedDeriv (2 * m + 2) f x| ≤ M) →
        |trapezoidal_integral f N a b - ∫ x in a..b, f x| ≤
          |(bernoulli (2 * m + 2) : ℝ)| * (b - a) * M * ((b - a) / N) ^ (2 * m + 2) /
            (2 * m + 2)! := by
  sorry

/-! ## Layer 4: Richardson extrapolation and Romberg integration -/

/-- 4.1 The Richardson tableau of a sequence `A j = A(h_j)` on the geometric steps
`h_j = q^j h₀`, eliminating the exponents `p 0, p 1, …` in turn:
`T_{j,0} = A j` and `T_{j,k+1} = T_{j,k} + (T_{j,k} − T_{j−1,k})/(q^{−p k} − 1)`. It is used for
`j ≥ k`. -/
def richardsonTableau (A : ℕ → ℝ) (q : ℝ) (p : ℕ → ℝ) : ℕ → ℕ → ℝ
  | j, 0 => A j
  | j, k + 1 => richardsonTableau A q p j k +
      (richardsonTableau A q p j k - richardsonTableau A q p (j - 1) k) / (q ^ (-p k) - 1)

/-- 4.1 Repeated Richardson extrapolation (Gautschi, *Numerical Analysis*, Theorem 3.2.2): if
`A j` has the asymptotic expansion `a₀ + Σ_i c_i h_j^{p i}` through the exponent `p K`, with
`0 < p 0 < p 1 < ⋯` and `h_j = q^j`, `0 < q < 1`, then column `k ≤ K` of the tableau converges to
`a₀` with order `h^{p k}`. -/
theorem richardsonTableau_sub_isBigO {A : ℕ → ℝ} {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1)
    {p : ℕ → ℝ} (hp : StrictMono p) (hp0 : 0 < p 0) {a₀ : ℝ} {c : ℕ → ℝ} {K : ℕ}
    (hA : ∀ k ≤ K, (fun j => A j - (a₀ + ∑ i ∈ Finset.range k, c i * (q ^ j) ^ p i)) =O[atTop]
      fun j => (q ^ j) ^ p k) :
    ∀ k ≤ K, (fun j => richardsonTableau A q p (j + k) k - a₀) =O[atTop]
      fun j => (q ^ j) ^ p k := by
  sorry

/-- 4.2 The Romberg tableau: the Richardson tableau of the trapezoidal sums with `2^j`
subintervals, `q = 1/2` and the exponents `2k + 2`. -/
def romberg (f : ℝ → ℝ) (a b : ℝ) : ℕ → ℕ → ℝ :=
  richardsonTableau (fun j => trapezoidal_integral f (2 ^ j) a b) (1 / 2) (fun k => 2 * k + 2)

/-- 4.2 The Romberg error (Stoer–Bulirsch, (3.4.7); Brass–Petras, Theorem 7.6.5): for `k ≤ i`
and `f` of class `C^{2k+2}` on `[a, b]`, with `h_j = (b − a)/2^j`,
`T_{ik} − ∫ f = (b − a) h_{i−k}² ⋯ h_i² (−1)^k B_{2k+2}/(2k+2)! f^{(2k+2)}(ξ)`, `ξ ∈ [a, b]`. -/
theorem exists_romberg_sub_integral_eq {a b : ℝ} (hab : a < b) {i k : ℕ} (hki : k ≤ i)
    {f : ℝ → ℝ} (hf : ContDiffOn ℝ (2 * k + 2 : ℕ) f (Icc a b)) :
    ∃ ξ ∈ Icc a b, romberg f a b i k - ∫ x in a..b, f x =
      (b - a) * (∏ j ∈ Finset.Icc (i - k) i, ((b - a) / 2 ^ j) ^ 2) *
        ((-1) ^ k * (bernoulli (2 * k + 2) : ℝ) / (2 * k + 2)!) *
          iteratedDerivWithin (2 * k + 2) f (Icc a b) ξ := by
  sorry

/-! ## Layer 5: Clenshaw–Curtis and Gauss–Legendre quadrature on `[-1, 1]` -/

/-- 5.1 Lebesgue measure on `[-1, 1]`, the orthogonality measure of the Legendre polynomials. -/
def legendreMeasure : Measure ℝ := volume.restrict (Icc (-1) 1)

/-- 5.1 The integrals of the Chebyshev polynomials: `∫_{-1}^1 T_k = 2/(1 − k²)` for even `k`
and `0` for odd `k` (Trefethen, *ATAP*, (19.6)). -/
theorem integral_chebyshevT (k : ℕ) :
    ∫ x in (-1 : ℝ)..1, (Chebyshev.T ℝ k).eval x = if Even k then 2 / (1 - (k : ℝ) ^ 2) else 0 := by
  sorry

/-- 5.2 The `n + 1` Clenshaw–Curtis nodes, the Chebyshev points `cos (jπ/n)`. -/
def ccNode (n : ℕ) (j : Fin (n + 1)) : ℝ := Chebyshev.node n j

/-- 5.2 The Clenshaw–Curtis weights, the interpolatory weights of the Chebyshev points for
Lebesgue measure on `[-1, 1]`. -/
def ccWeight (n : ℕ) : Fin (n + 1) → ℝ := interpWeight legendreMeasure (ccNode n)

/-- 5.2 For `n ≥ 1` the Clenshaw–Curtis weights are positive (Brass–Petras, Theorem 5.4.1) and
symmetric, and the rule is exact for every polynomial of degree at most `n`, and of degree at
most `n + 1` when `n` is even. -/
theorem ccWeight_pos_and_exact {n : ℕ} (hn : 1 ≤ n) :
    (∀ j, 0 < ccWeight n j) ∧ (∀ j, ccWeight n j = ccWeight n j.rev) ∧
      (∀ q : ℝ[X], q.natDegree ≤ n →
        ∫ x in (-1 : ℝ)..1, q.eval x = ∑ j, ccWeight n j * q.eval (ccNode n j)) ∧
      (Even n → ∀ q : ℝ[X], q.natDegree ≤ n + 1 →
        ∫ x in (-1 : ℝ)..1, q.eval x = ∑ j, ccWeight n j * q.eval (ccNode n j)) := by
  sorry

/-- 5.2 The Clenshaw–Curtis rules converge for every continuous function on `[-1, 1]`: positive
weights and exactness on the polynomials, through 2.1. -/
theorem tendsto_clenshawCurtis {f : ℝ → ℝ} (hf : ContinuousOn f (Icc (-1) 1)) :
    Tendsto (fun n => ∑ j, ccWeight n j * f (ccNode n j)) atTop
      (𝓝 (∫ x in (-1 : ℝ)..1, f x)) := by
  sorry

/-- 5.3 Analytic integrands (Trefethen, *ATAP*, Theorem 19.3): if `f` is analytic and bounded
by `M` on the Bernstein ellipse `E_ρ`, the `(n + 1)`-point Clenshaw–Curtis error is at most
`(64/15) M ρ^{1−n}/(ρ² − 1)` for `n ≥ 2`, and the `(n + 1)`-point Gauss–Legendre error at most
`(64/15) M ρ^{−2n}/(ρ² − 1)` for `n ≥ 1`. -/
theorem norm_integral_sub_quadrature_le_of_analyticOnEllipse {f : ℂ → ℂ} {ρ M : ℝ} (hρ : 1 < ρ)
    (hf : AnalyticOnNhd ℂ f (bernsteinEllipse ρ)) (hM : ∀ z ∈ bernsteinEllipse ρ, ‖f z‖ ≤ M) :
    (∀ n, 2 ≤ n →
      ‖(∫ x in (-1 : ℝ)..1, f x) - ∑ j, (ccWeight n j : ℂ) * f (ccNode n j)‖ ≤
        64 / 15 * M * ρ ^ (1 - (n : ℤ)) / (ρ ^ 2 - 1)) ∧
    ∀ n, 1 ≤ n →
      ‖(∫ x in (-1 : ℝ)..1, f x) - ∑ i, (christoffelNumber legendreMeasure (n + 1) i : ℂ) *
          f (zeros legendreMeasure (n + 1) i)‖ ≤
        64 / 15 * M * ρ ^ (-(2 * (n : ℤ))) / (ρ ^ 2 - 1) := by
  sorry

/-- 5.4 Integrands with a derivative of bounded variation (Trefethen, *ATAP*, Theorem 19.4, with
the Gauss exponent corrected): if `f, …, f^{(ν−1)}` are absolutely continuous on `[-1, 1]` and
`f^{(ν)}` agrees almost everywhere with a function of finite variation `V`, `ν ≥ 1`, then the
`(n + 1)`-point Clenshaw–Curtis error is at most `(32/15) V/(πν(n − ν)^ν)` for `n > ν`, and the
`(n + 1)`-point Gauss–Legendre error at most `(32/15) V/(πν(2n + 1 − ν)^ν)` for `2n ≥ ν`. -/
theorem abs_integral_sub_quadrature_le_of_boundedVariation {f g : ℝ → ℝ} {ν : ℕ} (hν : 1 ≤ ν)
    (hac : ∀ j < ν,
      AbsolutelyContinuousOnInterval (iteratedDerivWithin j f (Icc (-1) 1)) (-1) 1)
    (hg : ∀ᵐ x ∂(volume.restrict (Icc (-1 : ℝ) 1)),
      iteratedDerivWithin ν f (Icc (-1) 1) x = g x)
    (hV : eVariationOn g (Icc (-1) 1) ≠ ⊤) :
    (∀ n, ν < n →
      |(∫ x in (-1 : ℝ)..1, f x) - ∑ j, ccWeight n j * f (ccNode n j)| ≤
        32 / 15 * (eVariationOn g (Icc (-1) 1)).toReal /
          (Real.pi * ν * ((n : ℝ) - ν) ^ ν)) ∧
    ∀ n, ν ≤ 2 * n →
      |(∫ x in (-1 : ℝ)..1, f x) -
          ∑ i, christoffelNumber legendreMeasure (n + 1) i * f (zeros legendreMeasure (n + 1) i)| ≤
        32 / 15 * (eVariationOn g (Icc (-1) 1)).toReal /
          (Real.pi * ν * (2 * (n : ℝ) + 1 - ν) ^ ν) := by
  sorry

end TauCetiRoadmap.GaussQuadratureErrorsAndExtrapolation
