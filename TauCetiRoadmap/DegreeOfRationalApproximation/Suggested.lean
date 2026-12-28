import Mathlib

/-!
# Degree of rational approximation: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib, with `sorry` proofs, together with the
definitions those statements need; every definition has a real body. The README's other
headlines are targets of the same standing, stated in prose: Rivlin's lower bound (3.36) and the
two-sided bound `1/(4π) ≤ n Eₙ(|x|) ≤ 2/π` (each a composition of two headlines here), the
rate `E_{n+1,n}(|x|) ≤ 3 e^{-√n}` (the membership and bound of §3.1), the two-sided forms of
Newman's theorem in §3.3 and of Braess's bound in §3.4 (each §3.3 composed with §3.1 or §3.4 and
an inclusion of rational sets), the root asymptotics `E_{0n}(e^{-x})^{1/n} → 1/3` (a limit of the
bounds of §5.2), and the rate `E_{nn}(e^{-x}) ≤ 3^{-n}` for `3 ∣ n` (§5.3 with an inclusion).

Conventions (README, Conventions). Uniform approximation on `[a, b]` takes place in
`C(Icc a b, ℝ)` with its supremum norm, and the error of best approximation from a set `A` is
`Metric.infDist f A`. On the unbounded interval `[0, ∞)` no supremum is taken: an error bound is
a pointwise bound for all `x ≥ 0`, and the error of best approximation of `e^{-x}` is the infimum
of the admissible bounds (`expDecayError m n`), a set that contains `1` and is bounded below by `0`.
Rational functions are elements of `RatFunc ℝ`, evaluated through `RatFunc.num` and
`RatFunc.denom`, so in lowest terms.

Local copies. `polyDegLE` and `bestApproxError` are verbatim copies of the definitions of
PolynomialInterpolationAndBestApproximation 2.1. `chebyshevCoeff` and `chebyshevProj` are
verbatim copies of the definitions of ChebyshevSeriesAndRationalApproximation 3.1, and
`rationalDefect`, `IsRationalOn` and `rationalSet` of the definitions of its 7.1. They live in
this roadmap's namespace under their short names. `padeNum` and `padeDen` are verbatim copies of
the definitions of MatrixFunctionsAndMatrixEquations 4.1, which owns their order condition.
-/

noncomputable section

open Polynomial Set Real Filter Topology MeasureTheory
open scoped BigOperators ComplexOrder

namespace TauCetiRoadmap.DegreeOfRationalApproximation

attribute [local instance] Classical.propDecidable

/-! ## Local copies of definitions owned elsewhere -/

/-- Local copy of PolynomialInterpolationAndBestApproximation 2.1: the polynomials of degree at
most `n`, as continuous functions on `[a, b]`. -/
def polyDegLE (a b : ℝ) (n : ℕ) : Set C(Icc a b, ℝ) :=
  {g | ∃ p : ℝ[X], p.natDegree ≤ n ∧ p.toContinuousMapOn (Icc a b) = g}

/-- Local copy of PolynomialInterpolationAndBestApproximation 2.1: the error `Eₙ(f)` of best
uniform approximation of `f` on `[a, b]` by polynomials of degree at most `n`: the distance in the
supremum norm from `f` to `polyDegLE a b n`. -/
def bestApproxError (a b : ℝ) (n : ℕ) (f : C(Icc a b, ℝ)) : ℝ :=
  Metric.infDist f (polyDegLE a b n)

section ChebyshevCopies

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Local copy of ChebyshevSeriesAndRationalApproximation 3.1: the Chebyshev coefficient
`a_k = (c_k/π) ∫₀^π cos(kθ) f(cos θ) dθ`, with `c₀ = 1` and `c_k = 2` for `k ≥ 1`. -/
def chebyshevCoeff (f : ℝ → E) (k : ℕ) : E :=
  ((if k = 0 then 1 else 2) / π) • ∫ θ in (0 : ℝ)..π, Real.cos (k * θ) • f (Real.cos θ)

/-- Local copy of ChebyshevSeriesAndRationalApproximation 3.1: the Chebyshev projection
(truncated Chebyshev series) of degree `n`. -/
def chebyshevProj (f : ℝ → E) (n : ℕ) (x : ℝ) : E :=
  ∑ k ∈ Finset.range (n + 1), (Chebyshev.T ℝ k).eval x • chebyshevCoeff f k

end ChebyshevCopies

/-- Local copy of ChebyshevSeriesAndRationalApproximation 7.1: the defect of a rational function
in `R_{mn}`: `min (m - μ) (n - ν)` for exact type `(μ, ν)`, and `n` for `r = 0`. -/
def rationalDefect {K : Type*} [Field K] (m n : ℕ) (r : RatFunc K) : ℕ :=
  if r = 0 then n else min (m - r.num.natDegree) (n - r.denom.natDegree)

/-- Local copy of ChebyshevSeriesAndRationalApproximation 7.1: `r` lies in `R_{mn}` and has no
pole on `[a, b]`. -/
def IsRationalOn (a b : ℝ) (m n : ℕ) (r : RatFunc ℝ) : Prop :=
  r.num.natDegree ≤ m ∧ r.denom.natDegree ≤ n ∧ ∀ x ∈ Icc a b, r.denom.eval x ≠ 0

/-- Local copy of ChebyshevSeriesAndRationalApproximation 7.1: the real rational functions of
type `(m, n)` without poles in `[a, b]`, as continuous functions on `[a, b]`. -/
def rationalSet (a b : ℝ) (m n : ℕ) : Set C(Icc a b, ℝ) :=
  {g | ∃ r : RatFunc ℝ, IsRationalOn a b m n r ∧
    ∀ x : Icc a b, g x = r.num.eval (x : ℝ) / r.denom.eval (x : ℝ)}

/-! ## Layer 1: polynomial approximation of `|x|` -/

section Polynomial

/-- 1.1 The de la Vallée Poussin mean `τ_{2n-1}(f) = (s_n + ⋯ + s_{2n-1})/n` of the Chebyshev
projections `s_k` of degree `k`. -/
def valleePoussinMean (f : ℝ → ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  (n : ℝ)⁻¹ * ∑ k ∈ Finset.Ico n (2 * n), chebyshevProj f k x

/-- 1.1 For `n ≥ 1` the de la Vallée Poussin mean reproduces the polynomials of degree at most
`n`, is bounded by three times the supremum of `f`, and is within `4 Eₙ(f)` of `f`. -/
theorem valleePoussinMean_reproduce_and_bound {n : ℕ} (hn : 1 ≤ n) :
    (∀ p : ℝ[X], p.natDegree ≤ n → ∀ x ∈ Icc (-1 : ℝ) 1,
      valleePoussinMean (fun y => p.eval y) n x = p.eval x) ∧
    (∀ f : ℝ → ℝ, ContinuousOn f (Icc (-1) 1) → ∀ M : ℝ, (∀ y ∈ Icc (-1 : ℝ) 1, |f y| ≤ M) →
      ∀ x ∈ Icc (-1 : ℝ) 1, |valleePoussinMean f n x| ≤ 3 * M) ∧
    (∀ f : ℝ → ℝ, ∀ hf : ContinuousOn f (Icc (-1) 1), ∀ x ∈ Icc (-1 : ℝ) 1,
      |f x - valleePoussinMean f n x| ≤
        4 * bestApproxError (-1) 1 n ⟨(Icc (-1 : ℝ) 1).domRestrict f, hf.domRestrict⟩) := by
  sorry

/-- 1.2 Rivlin's coefficient bound: `(π/4) |a_{n+1}(f)| ≤ Eₙ(f)`. -/
theorem pi_div_four_mul_abs_chebyshevCoeff_le_bestApproxError {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc (-1) 1)) (n : ℕ) :
    π / 4 * |chebyshevCoeff f (n + 1)| ≤
      bestApproxError (-1) 1 n ⟨(Icc (-1 : ℝ) 1).domRestrict f, hf.domRestrict⟩ := by
  sorry

/-- 1.3 The Chebyshev projections of `|x|`: their error is at most `2/(π(2⌊n/2⌋ + 1))` on
`[-1, 1]`, with equality at `x = 0`. -/
theorem abs_sub_chebyshevProj_abs_le_and_eq (n : ℕ) :
    (∀ x ∈ Icc (-1 : ℝ) 1, |(|x|) - chebyshevProj (fun y : ℝ => |y|) n x| ≤
      2 / (π * (2 * ((n / 2 : ℕ) : ℝ) + 1))) ∧
    |chebyshevProj (fun y : ℝ => |y|) n 0| = 2 / (π * (2 * ((n / 2 : ℕ) : ℝ) + 1)) := by
  sorry

/-- 1.3 The lower bound `Eₙ(|x|) ≥ 1/(2π(2n - 1))` (negative, hence trivial, at `n = 0`). -/
theorem le_bestApproxError_abs (n : ℕ) :
    1 / (2 * π * (2 * (n : ℝ) - 1)) ≤
      bestApproxError (-1) 1 n ((ContinuousMap.mk (fun y : ℝ => |y|) continuous_abs).restrict
        (Icc (-1) 1)) := by
  sorry

end Polynomial

/-! ## Layer 2: tools for rational approximation -/

section Tools

/-- 2.1 de la Vallée Poussin's lower bound for rational functions: if `f - g`, `g` given by a
pole-free `r ∈ R_{mn}` of defect `d`, alternates strictly in sign at `m + n + 2 - d` increasing
points, then every common lower bound of the `|f - g|` there is at most the distance from `f` to
the rational functions of type `(m, n)`. -/
theorem le_infDist_rationalSet_of_alternating {a b : ℝ} (m n : ℕ) (f : C(Icc a b, ℝ))
    {r : RatFunc ℝ} (hr : IsRationalOn a b m n r) {g : C(Icc a b, ℝ)}
    (hg : ∀ x : Icc a b, g x = r.num.eval (x : ℝ) / r.denom.eval (x : ℝ))
    {k : ℕ} (hk : k = m + n + 2 - rationalDefect m n r) (x : Fin k → Icc a b)
    (hx : StrictMono x)
    (halt : ∀ i j : Fin k, (j : ℕ) = i + 1 → (f - g) (x i) * (f - g) (x j) < 0)
    {c : ℝ} (hc : ∀ i, c ≤ |(f - g) (x i)|) :
    c ≤ Metric.infDist f (rationalSet a b m n) := by
  sorry

/-- 2.2 The best rational approximation of an even function on `[-a, a]` is even. -/
theorem even_of_norm_sub_eq_infDist_rationalSet {a : ℝ} (m n : ℕ) (f : C(Icc (-a) a, ℝ))
    (hf : ∀ x y : Icc (-a) a, (y : ℝ) = -x → f y = f x) {g : C(Icc (-a) a, ℝ)}
    (hg : g ∈ rationalSet (-a) a m n)
    (hbest : ‖f - g‖ = Metric.infDist f (rationalSet (-a) a m n)) :
    ∀ x y : Icc (-a) a, (y : ℝ) = -x → g y = g x := by
  sorry

/-- 2.2 Substitution `x ↦ x²`: for `a ≥ 0` and continuous `g`, the error of best type-`(m, n)`
approximation of `g(x²)` on `[-a, a]` equals the error of best type-`(⌊m/2⌋, ⌊n/2⌋)` approximation
of `g` on `[0, a²]`. -/
theorem infDist_rationalSet_comp_sq {a : ℝ} (ha : 0 ≤ a) (m n : ℕ) (g : C(ℝ, ℝ)) :
    Metric.infDist ((g.comp (ContinuousMap.mk (fun x : ℝ => x ^ 2) (continuous_pow 2))).restrict
        (Icc (-a) a)) (rationalSet (-a) a m n) =
      Metric.infDist (g.restrict (Icc 0 (a ^ 2))) (rationalSet 0 (a ^ 2) (m / 2) (n / 2)) := by
  sorry

end Tools

/-! ## Layer 3: Newman's theorem for `|x|` -/

section Newman

/-- 3.1 Newman's polynomial `∏_{k<n} (x + ξᵏ)` with `ξ = e^{-1/√n}`. -/
def newmanPoly (n : ℕ) : ℝ[X] :=
  ∏ k ∈ Finset.range n, (X + C (Real.exp (-((k : ℝ) / √(n : ℝ)))))

/-- 3.1 Newman's rational function `x (p(x) - p(-x)) / (p(x) + p(-x))`, `p = newmanPoly n`. -/
def newmanFun (n : ℕ) (x : ℝ) : ℝ :=
  x * ((newmanPoly n).eval x - (newmanPoly n).eval (-x)) /
    ((newmanPoly n).eval x + (newmanPoly n).eval (-x))

/-- 3.1 Newman's theorem, upper half: `newmanFun n` is a pole-free rational function of type
`(n + 1, n)` on `[-1, 1]` and approximates `|x|` there within `3 e^{-√n}`. -/
theorem newmanFun_mem_rationalSet_and_abs_sub_le (n : ℕ) :
    (∃ g ∈ rationalSet (-1) 1 (n + 1) n, ∀ x : Icc (-1 : ℝ) 1, g x = newmanFun n x) ∧
    ∀ x ∈ Icc (-1 : ℝ) 1, |(|x|) - newmanFun n x| ≤ 3 * Real.exp (-√(n : ℝ)) := by
  sorry

/-- 3.2 Braess's lemma: for `n ≥ 1` and a nonzero real polynomial `p` of degree at most `n`, some
`x ∈ [e^{-π√n}, 1]` with `p(x) ≠ 0` has `|x p(-x)/p(x)| > e^{-π√n}`. -/
theorem exists_exp_neg_pi_sqrt_lt_abs {n : ℕ} (hn : 1 ≤ n) {p : ℝ[X]} (hp : p ≠ 0)
    (hdeg : p.natDegree ≤ n) :
    ∃ x ∈ Icc (Real.exp (-(π * √(n : ℝ)))) 1, p.eval x ≠ 0 ∧
      Real.exp (-(π * √(n : ℝ))) < |x * p.eval (-x) / p.eval x| := by
  sorry

/-- 3.3 The lower bound `E_{nn}(|x|) ≥ e^{-π√(n+1)}`. -/
theorem exp_neg_pi_sqrt_succ_le_infDist_abs (n : ℕ) :
    Real.exp (-(π * √((n : ℝ) + 1))) ≤
      Metric.infDist ((ContinuousMap.mk (fun y : ℝ => |y|) continuous_abs).restrict (Icc (-1) 1))
        (rationalSet (-1) 1 n n) := by
  sorry

/-- 3.4 The sharp-exponent upper bound `E_{n+1,n}(|x|) ≤ 6 n e^{-π√n + 7}` for `n ≥ 3`. -/
theorem infDist_abs_rationalSet_le {n : ℕ} (hn : 3 ≤ n) :
    Metric.infDist ((ContinuousMap.mk (fun y : ℝ => |y|) continuous_abs).restrict (Icc (-1) 1))
        (rationalSet (-1) 1 (n + 1) n) ≤
      6 * n * Real.exp (-(π * √(n : ℝ)) + 7) := by
  sorry

end Newman

/-! ## Layer 4: the exponential on `[-1, 1]` -/

section Exp

/-- Local copy (verbatim) of `padeNum` of MatrixFunctionsAndMatrixEquations 4.1: the numerator
`p_{km}` of the `[k/m]` Padé approximant of the exponential. -/
def padeNum (k m : ℕ) : ℂ[X] :=
  ∑ j ∈ Finset.range (k + 1), C (((k + m - j).factorial * k.factorial : ℂ) /
    ((k + m).factorial * (k - j).factorial * j.factorial)) * X ^ j

/-- Local copy (verbatim) of `padeDen` of MatrixFunctionsAndMatrixEquations 4.1: the denominator
`q_{km}` of the `[k/m]` Padé approximant of the exponential. -/
def padeDen (k m : ℕ) : ℂ[X] :=
  ∑ j ∈ Finset.range (m + 1), C (((k + m - j).factorial * m.factorial : ℂ) /
    ((k + m).factorial * (m - j).factorial * j.factorial) * (-1) ^ j) * X ^ j

/-- 4.1 Perron's integrals for `(m+n)! p_{mn}` and `(m+n)! q_{mn}`, and the exact remainder
`(m+n)! (e^z q_{mn}(z) - p_{mn}(z)) = (-1)ⁿ z^{m+n+1} ∫₀¹ uⁿ (1 - u)^m e^{uz} du`. -/
theorem pade_integral_and_remainder (m n : ℕ) (z : ℂ) :
    ((m + n).factorial : ℂ) * (padeNum m n).eval z =
      ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ n * ((t : ℂ) + z) ^ m * (Real.exp (-t) : ℂ) ∧
    ((m + n).factorial : ℂ) * (padeDen m n).eval z =
      ∫ t in Ioi (0 : ℝ), ((t : ℂ) - z) ^ n * (t : ℂ) ^ m * (Real.exp (-t) : ℂ) ∧
    ((m + n).factorial : ℂ) * (Complex.exp z * (padeDen m n).eval z - (padeNum m n).eval z) =
      (-1) ^ n * z ^ (m + n + 1) *
        ∫ u in (0 : ℝ)..1, (u : ℂ) ^ n * (1 - (u : ℂ)) ^ m * Complex.exp (u * z) := by
  sorry

/-- 4.2 Meinardus's asymptotics (Braess): `E_{mn}(e^x) ∼ m! n! / (2^{m+n} (m+n)! (m+n+1)!)` on
`[-1, 1]` as `m + n → ∞`. -/
theorem tendsto_infDist_exp_rationalSet_div :
    Tendsto (fun mn : ℕ × ℕ =>
        Metric.infDist ((ContinuousMap.mk Real.exp Real.continuous_exp).restrict (Icc (-1) 1))
            (rationalSet (-1) 1 mn.1 mn.2) /
          ((mn.1.factorial * mn.2.factorial : ℝ) /
            (2 ^ (mn.1 + mn.2) * (mn.1 + mn.2).factorial * (mn.1 + mn.2 + 1).factorial)))
      (Filter.comap (fun mn : ℕ × ℕ => mn.1 + mn.2) atTop) (𝓝 1) := by
  sorry

end Exp

/-! ## Layer 5: `e^{-x}` on `[0, ∞)` -/

section ExpDecay

/-- 5.1 The error `E_{mn}(e^{-x})` of best uniform approximation of `e^{-x}` on `[0, ∞)` by real
rational functions of type `(m, n)` without poles there: the infimum of the admissible bounds. -/
def expDecayError (m n : ℕ) : ℝ :=
  sInf {ε : ℝ | 0 ≤ ε ∧ ∃ r : RatFunc ℝ, r.num.natDegree ≤ m ∧ r.denom.natDegree ≤ n ∧
    (∀ x : ℝ, 0 ≤ x → r.denom.eval x ≠ 0) ∧
    ∀ x : ℝ, 0 ≤ x → |Real.exp (-x) - r.num.eval x / r.denom.eval x| ≤ ε}

/-- 5.2 Reciprocals of Taylor sections: `|e^{-x} - 1/Σ_{k≤n} xᵏ/k!| ≤ 2^{-n}` for `x ≥ 0`. -/
theorem abs_exp_neg_sub_inv_sum_le (n : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    |Real.exp (-x) - 1 / ∑ k ∈ Finset.range (n + 1), x ^ k / (k.factorial : ℝ)| ≤
      (1 / 2 : ℝ) ^ n := by
  sorry

/-- 5.2 Schönhage's theorem: `1/(12 √(n + 3/2)) ≤ 3ⁿ E_{0n}(e^{-x}) ≤ √2`. -/
theorem schoenhage_bounds (n : ℕ) :
    1 / (12 * √((n : ℝ) + 3 / 2)) ≤ 3 ^ n * expDecayError 0 n ∧
      3 ^ n * expDecayError 0 n ≤ √2 := by
  sorry

/-- 5.3 The `(m, 3m)` Padé approximant of `e^{-x}` has a real positive denominator on `[0, ∞)`
(in the order `ComplexOrder`) and error at most `3^{-3m}` there. -/
theorem norm_exp_neg_sub_pade_le (m : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    0 < (padeDen m (3 * m)).eval (-(x : ℂ)) ∧
      ‖(Real.exp (-x) : ℂ) -
          (padeNum m (3 * m)).eval (-(x : ℂ)) / (padeDen m (3 * m)).eval (-(x : ℂ))‖ ≤
        (1 / 3 : ℝ) ^ (3 * m) := by
  sorry

/-- 5.4 Lowering the numerator degree by one costs at most a factor two:
`E_{nn} ≤ E_{n-1,n} ≤ 2 E_{nn}` for `n ≥ 1`. -/
theorem expDecayError_le_pred_and_le_two_mul {n : ℕ} (hn : 1 ≤ n) :
    expDecayError n n ≤ expDecayError (n - 1) n ∧
      expDecayError (n - 1) n ≤ 2 * expDecayError n n := by
  sorry

/-- 5.4 Newman's geometric lower bound in the form of Blatt and Braess:
`E_{nn}(e^{-x}) ≥ 54^{-n}/2`. -/
theorem half_mul_inv_pow_le_expDecayError (n : ℕ) :
    1 / 2 * (1 / 54 : ℝ) ^ n ≤ expDecayError n n := by
  sorry

end ExpDecay

/-! ## Mathlib names used in the routes -/

#check @Polynomial.Chebyshev.T_real_cos
#check @RatFunc.num_div_denom
#check @Polynomial.roots
#check @Real.Gamma_nat_eq_factorial
#check @Real.Gamma_eq_integral

end TauCetiRoadmap.DegreeOfRationalApproximation
