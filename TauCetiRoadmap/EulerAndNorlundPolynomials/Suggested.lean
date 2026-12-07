import Mathlib
import TauCeti.RingTheory.PowerSeries.Log

/-!
# Euler and Nörlund polynomials: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the headlines of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The targets are stated with `sorry`. The headline theorems are, for the Euler polynomials, the
generating function `Polynomial.euler_generating_function`, the difference equation with
uniqueness (`Polynomial.euler_comp_X_add_one_add`, `Polynomial.eq_euler_of_comp_X_add_one_add`),
the multiplication theorems `Polynomial.euler_comp_mul_of_odd` and `euler_comp_mul_of_even`, the
product formula `Polynomial.sum_choose_mul_euler_mul_euler` and the non-orthogonality
`Polynomial.not_isOrthogonal_euler`; the `sech` identity `eulerPowerSeries_mul_exp_add_exp_neg`
and the midpoint value `eulerNumber_eq_two_pow_mul_euler_eval`; the relations with the Bernoulli
polynomials and numbers `euler_eq_bernoulli`, `euler_eval_zero`, `bernoulli_eval_inv_four` and
`eulerNumber_two_mul_eq_sum_bernoulli`; the Fourier series `hasSum_sin_div_odd_pow_eq_euler` and
`hasSum_cos_div_odd_pow_eq_euler`, the Dirichlet beta values
`hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber` and the growth
`isEquivalent_eulerNumber_two_mul`; for the order `a`, the addition formulas
`eval_add_higherOrderBernoulli_add` and `eval_add_higherOrderEuler_add`, the complementary
argument theorems `higherOrderBernoulli_comp_neg_X` and `higherOrderEuler_comp_neg_X`, the
recurrence in the order `mul_higherOrderBernoulli_add_one` and the closed form
`higherOrderBernoulli_natCast_succ_self`; for the Nörlund polynomials `aeval_norlundPolynomial`,
`choose_mul_higherOrderBernoulli_neg_natCast` and
`neg_one_pow_mul_stirlingFirst_eq_higherOrderBernoulli`; and the three Stirling expressions of the
Bernoulli numbers `bernoulli_eq_sum_stirlingSecond`, `bernoulli_eq_sum_stirlingSecond_div_choose`
and `sum_stirlingFirst_mul_bernoulli`. The other statements with `sorry` are the further API of
the owned definitions (monicity, derivative, translation, reflection, alternating power sums, the
Sheffer property, the facts on the powers of the two series, the special orders, the difference
equations in the order).

Nine statements are proved here, without `sorry`; they are API of the owned definitions and
sanity checks of them, not targets: the two lemmas `bernoulliFun_ratCast` and
`bernoulli_eval_inv_two` at the head of Layer 3, short compositions of Mathlib lemmas; and seven
statements that unfold the definitions of the polynomials of order `a`,
`higherOrderBernoulli_generating_function`, `higherOrderBernoulli_one`,
`higherOrderBernoulli_zero`, `derivative_higherOrderBernoulli`,
`higherOrderEuler_generating_function`, `higherOrderEuler_zero` and
`derivative_higherOrderEuler`.

One further statement is not a target and has no `sorry` of its own:
`tendsto_sum_neg_one_pow_div_odd_pow_eq_eulerNumber` (4.2, the partial sums of the Dirichlet beta
series for every `n ≥ 0`) is derived here in one step from the target
`hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber` and Mathlib's `Real.tendsto_sum_pi_div_four`.

The README's other targets are stated there in prose with their locators or proof routes and are
not stated here, one clause per item saying why: the
expansion of the Euler polynomials at `0` (1.2, `aeval_add_euler` at `x = 0`); the negative
argument and the value at `1` (1.3, the difference equation, combined with the reflection for the
negative argument); the
factorization of `E₅` (1.5, a polynomial identity); the recurrences of the Euler numbers (2.1,
coefficient forms of `eulerPowerSeries_mul_exp_add_exp_neg`); the second forms through Bernoulli
polynomials (3.1, `euler_eq_bernoulli` with Raabe's formula at `m = 2`, Mathlib's
`bernoulliFun_mul` transferred by `bernoulliFun_ratCast` and `Polynomial.eq_of_infinite_eval_eq`,
and `Polynomial.bernoulli_def`); the
vanishing of `E_{2n}(0)`, the Genocchi and tangent numbers and the odd-index value
`B_{2n+1}(1/4)` (3.2, one-step corollaries of `euler_eval_zero` and `bernoulli_eval_inv_four`);
`B_{2n}` through the Euler numbers (3.3, `euler_eq_sum_eulerNumber` at `0` with
`euler_eval_zero`); the sums `∑ (2k+1)^(-2n)` (4.2, `hasSum_cos_div_odd_pow_eq_euler` at `0`);
the Appell expansion of `B_n^{(a)}` at `0` (5.2, the definition read at `0`); and the Euler
numbers of order `2` (6.2, `higherOrderEuler_generating_function` at `x = 1`).

Conventions (README, Conventions). Bernoulli numbers and polynomials are Mathlib's, with
`B₁ = -1/2`. The Euler polynomials `Polynomial.euler n : ℚ[X]` are defined here by the recurrence
of DLMF 24.5.2; the signed Euler numbers are `eulerNumber n : ℤ`. Formal powers `F ^ a` of a series
with constant coefficient `1` are `PowerSeries.powOf F a = exp (a log F)`. Stirling numbers are
Mathlib's `Nat.stirlingFirst` (unsigned) and `Nat.stirlingSecond`. Identities of generating
functions are stated in product form, without division.

The definitions of other roadmaps that the statements need are local copies, each in a section
labelled with its owner and section: the zigzag and signed Euler numbers of
ClassicalArithmeticCompletion §2.4 (written from its prose definition), `IsOrthogonalityMeasure`,
`pairing`, `IsOrthogonal` and `IsSheffer` of SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1,
2.3 and 10.3 (verbatim), and the formal power `powOf` of FormalLagrangeInversion §1.1 (verbatim).
The definitions owned here have real bodies and do not depend on `sorry`. Section numbers in
docstrings are those of the README. Each layer ends with a `#check` of the supplier declarations
that the README names in that layer and that no statement of this file uses. In Tau Ceti the
definitions and theorems live in the namespace `TauCeti`; here they live in
`TauCetiRoadmap.EulerAndNorlundPolynomials`.
-/

noncomputable section

open Finset Filter Topology Asymptotics MeasureTheory
open scoped Nat Real

namespace TauCetiRoadmap.EulerAndNorlundPolynomials

/-! ## Local copies: ClassicalArithmeticCompletion §2.4 -/

/-- Local copy of ClassicalArithmeticCompletion §2.4, written from its prose definition: the Euler
zigzag numbers, `E₀ = E₁ = 1` and `E_{m+1} = ∑_{1 ≤ j ≤ m, j odd} (m choose j) E_j E_{m-j}` for
`m ≥ 1`. -/
def zigzag : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | n + 2 => ∑ j : Fin (n + 2),
      if Odd (j : ℕ) then (n + 1).choose j * zigzag j * zigzag (n + 1 - j) else 0
decreasing_by
  all_goals have := j.2
  all_goals omega

/-- Local copy of ClassicalArithmeticCompletion §2.4, written from its prose definition: the signed
Euler numbers of DLMF §24.2(ii), `(-1)^{n/2} E_n` for even `n` and `0` for odd `n`. -/
def eulerNumber (n : ℕ) : ℤ :=
  if Even n then (-1) ^ (n / 2) * (zigzag n : ℤ) else 0

/-! ## Local copies: SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1, 2.3, 10.3 -/

section SpecialFunctionsOrthogonalPolynomialsGeneral

open _root_.Polynomial

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral §2.1: an orthogonality measure
(DLMF 18.2.4_5): every moment is finite and the support is infinite. -/
structure IsOrthogonalityMeasure (μ : Measure ℝ) : Prop where
  integrable_pow : ∀ n : ℕ, Integrable (fun x : ℝ => x ^ n) μ
  support_infinite : μ.support.Infinite

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral §2.1: the moment pairing
`⟨p, q⟩ = ∫ p(x) q(x) dμ(x)`. -/
def pairing (μ : Measure ℝ) (p q : ℝ[X]) : ℝ :=
  ∫ x, p.eval x * q.eval x ∂μ

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral §2.3: a system of polynomials
orthogonal with respect to `μ` (DLMF 18.2.1–18.2.4_5). -/
structure IsOrthogonal (μ : Measure ℝ) (p : ℕ → ℝ[X]) : Prop where
  natDegree_eq : ∀ n, (p n).natDegree = n
  ne_zero : ∀ n, p n ≠ 0
  pairing_eq_zero : ∀ m n, m ≠ n → pairing μ (p m) (p n) = 0

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral §10.3: Sheffer polynomials with
`c_n = 1` (DLMF 18.2.45): `f(t) exp(x u(t)) = Σ p_n(x) tⁿ/n!`. -/
def IsSheffer {R : Type*} [CommRing R] [Algebra ℚ R] (p : ℕ → R[X]) (f u : PowerSeries R) :
    Prop :=
  PowerSeries.constantCoeff f = 1 ∧ PowerSeries.constantCoeff u = 0 ∧
    PowerSeries.coeff 1 u = 1 ∧ (∀ n, (p n).natDegree = n) ∧
    PowerSeries.mk (fun n => ((n.factorial : ℚ)⁻¹ • p n)) =
      PowerSeries.map Polynomial.C f *
        (PowerSeries.exp R[X]).subst (PowerSeries.C (X : R[X]) * PowerSeries.map Polynomial.C u)

end SpecialFunctionsOrthogonalPolynomialsGeneral

/-! ## Local copy: FormalLagrangeInversion §1.1 -/

namespace PowerSeries

open _root_.PowerSeries

section Powers

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- Verbatim copy of FormalLagrangeInversion §1.1: the formal power `f ^ a = exp (a log f)` of a
series `f` with constant coefficient `1`, for an exponent `a` in the coefficient ring. For
`constantCoeff f ≠ 1` it is the substitution of a series whose constant coefficient need not
vanish, a junk value that no theorem uses. -/
def powOf (f : A⟦X⟧) (a : A) : A⟦X⟧ :=
  (exp A).subst (a • logOf f)

end Powers

end PowerSeries

/-! ## Layer 1: Euler polynomials -/

namespace Polynomial

open _root_.Polynomial

/-! ### 1.1 Definition and generating function -/

/-- The Euler polynomials, by the recursion `Eₙ = Xⁿ - ½ ∑_{k<n} (n choose k) E_k`, which is
`∑_{k ≤ n} (n choose k) E_k + Eₙ = 2 Xⁿ` (DLMF 24.5.2). -/
def euler (n : ℕ) : ℚ[X] :=
  X ^ n - C (1 / 2) * ∑ k : Fin n, ((n.choose k : ℚ) • euler k)
decreasing_by exact k.2

/-- 1.1 `Eₙ` is monic of degree `n`. -/
theorem euler_monic (n : ℕ) : (euler n).Monic ∧ (euler n).natDegree = n := by
  sorry

/-- 1.1 The generating function `2 e^{tX}/(e^X + 1) = ∑ Eₙ(t) Xⁿ/n!` over a commutative
`ℚ`-algebra, in product form (DLMF 24.2.8). -/
theorem euler_generating_function {A : Type*} [CommRing A] [Algebra ℚ A] (t : A) :
    PowerSeries.mk (fun n => aeval t ((1 / n ! : ℚ) • euler n)) * (PowerSeries.exp A + 1) =
      2 * PowerSeries.rescale t (PowerSeries.exp A) := by
  sorry

/-! ### 1.2 The Appell property -/

/-- 1.2 `Eₙ' = n Eₙ₋₁` (DLMF 24.4.35); at `n = 0` both sides are `0`. -/
theorem derivative_euler (n : ℕ) : derivative (euler n) = (n : ℚ[X]) * euler (n - 1) := by
  sorry

/-- 1.2 The translation formula `Eₙ(x + h) = ∑ₖ (n choose k) Eₖ(x) h^{n-k}` (DLMF 24.4.13). -/
theorem aeval_add_euler {A : Type*} [CommRing A] [Algebra ℚ A] (x h : A) (n : ℕ) :
    aeval (x + h) (euler n) =
      ∑ k ∈ range (n + 1), (n.choose k : A) * aeval x (euler k) * h ^ (n - k) := by
  sorry

/-! ### 1.3 The difference equation and symmetry -/

/-- 1.3 `Eₙ(x + 1) + Eₙ(x) = 2xⁿ` (DLMF 24.4.2). -/
theorem euler_comp_X_add_one_add (n : ℕ) : (euler n).comp (X + 1) + euler n = 2 * X ^ n := by
  sorry

/-- 1.3 A rational polynomial `p` with `p(x + 1) + p(x) = 2xⁿ` is `Eₙ`. -/
theorem eq_euler_of_comp_X_add_one_add {p : ℚ[X]} {n : ℕ}
    (hp : p.comp (X + 1) + p = 2 * X ^ n) : p = euler n := by
  sorry

/-- 1.3 `Eₙ(1 - x) = (-1)ⁿ Eₙ(x)` (DLMF 24.4.4). -/
theorem euler_comp_one_sub_X (n : ℕ) : (euler n).comp (1 - X) = (-1) ^ n * euler n := by
  sorry

/-! ### 1.4 Alternating power sums, multiplication and products -/

/-- 1.4 Alternating power sums: `2 ∑_{k=0}^m (-1)^{m-k} kⁿ = Eₙ(m + 1) + (-1)^m Eₙ(0)`, with
`0⁰ = 1` (DLMF 24.4.8 for `n ≥ 1`). -/
theorem two_mul_sum_range_neg_one_pow_mul_pow_eq_euler (n m : ℕ) :
    2 * ∑ k ∈ range (m + 1), (-1 : ℚ) ^ (m - k) * (k : ℚ) ^ n =
      (euler n).eval ((m : ℚ) + 1) + (-1) ^ m * (euler n).eval 0 := by
  sorry

/-- 1.4 The multiplication theorem for odd `m`:
`Eₙ(mx) = mⁿ ∑_{k<m} (-1)^k Eₙ(x + k/m)` (DLMF 24.4.20). -/
theorem euler_comp_mul_of_odd (n : ℕ) {m : ℕ} (hm : Odd m) :
    (euler n).comp (C (m : ℚ) * X) =
      C ((m : ℚ) ^ n) * ∑ k ∈ range m, (-1) ^ k * (euler n).comp (X + C ((k : ℚ) / m)) := by
  sorry

/-- 1.4 The product formula
`∑ₖ (n choose k) Eₖ(h) E_{n-k}(x) = 2 (E_{n+1}(x + h) - (x + h - 1) Eₙ(x + h))`
(DLMF 24.14.3). -/
theorem sum_choose_mul_euler_mul_euler {A : Type*} [CommRing A] [Algebra ℚ A] (x h : A)
    (n : ℕ) :
    ∑ k ∈ range (n + 1), (n.choose k : A) * aeval h (euler k) * aeval x (euler (n - k)) =
      2 * (aeval (x + h) (euler (n + 1)) - (x + h - 1) * aeval (x + h) (euler n)) := by
  sorry

/-! ### 1.5 A Sheffer system that is not orthogonal -/

/-- 1.5 The Euler polynomials are Sheffer (Appell) polynomials with `u(t) = t` and
`f(t) = 2/(eᵗ + 1) = ∑ Eₙ(0) tⁿ/n!`. -/
theorem isSheffer_euler :
    IsSheffer (fun n => euler n)
      (PowerSeries.mk fun n => (euler n).eval 0 / n.factorial) PowerSeries.X := by
  sorry

/-- 1.5 The Euler polynomials are not orthogonal for any orthogonality measure. -/
theorem not_isOrthogonal_euler :
    ¬ ∃ μ : Measure ℝ, IsOrthogonalityMeasure μ ∧
      IsOrthogonal μ (fun n => (euler n).map (algebraMap ℚ ℝ)) := by
  sorry

#check @PowerSeries.derivative

end Polynomial

/-! ## Layer 2: Euler numbers -/

open _root_.Polynomial (aeval eval)
open TauCetiRoadmap.EulerAndNorlundPolynomials.Polynomial

/-! ### 2.1 The generating function `sech` -/

/-- The exponential generating series `∑ Eₙ Xⁿ/n!` of the signed Euler numbers over a
`ℚ`-algebra, in the form of Mathlib's `bernoulliPowerSeries`. -/
def eulerPowerSeries (A : Type*) [CommRing A] [Algebra ℚ A] : PowerSeries A :=
  PowerSeries.mk fun n => algebraMap ℚ A (eulerNumber n / n !)

/-- 2.1 `(∑ Eₙ Xⁿ/n!)(e^X + e^{-X}) = 2`, that is `∑ Eₙ Xⁿ/n! = sech X` (DLMF 24.2.6). -/
theorem eulerPowerSeries_mul_exp_add_exp_neg (A : Type*) [CommRing A] [Algebra ℚ A] :
    eulerPowerSeries A * (PowerSeries.exp A + PowerSeries.rescale (-1) (PowerSeries.exp A)) =
      2 := by
  sorry

/-- 2.1 `(-1)ⁿ E_{2n} > 0` (DLMF 24.2.7). -/
theorem neg_one_pow_mul_eulerNumber_two_mul_pos (n : ℕ) :
    0 < (-1) ^ n * eulerNumber (2 * n) := by
  sorry

/-! ### 2.2 Euler numbers and Euler polynomials -/

/-- 2.2 `Eₙ = 2ⁿ Eₙ(1/2)` (DLMF 24.2.9). -/
theorem eulerNumber_eq_two_pow_mul_euler_eval (n : ℕ) :
    (eulerNumber n : ℚ) = 2 ^ n * (euler n).eval 2⁻¹ := by
  sorry

/-- 2.2 `Eₙ(x) = ∑ₖ (n choose k) (E_k / 2^k) (x - 1/2)^{n-k}` (DLMF 24.2.10). -/
theorem euler_eq_sum_eulerNumber (n : ℕ) :
    euler n = ∑ k ∈ range (n + 1),
      _root_.Polynomial.C ((n.choose k : ℚ) * eulerNumber k / 2 ^ k) *
        (_root_.Polynomial.X - _root_.Polynomial.C 2⁻¹) ^ (n - k) := by
  sorry

/-- 2.2 `∑ₖ (n choose k) E_k E_{n-k} = -2^{n+1} E_{n+1}(0)` (DLMF 24.14.4, first equality). -/
theorem sum_choose_mul_eulerNumber_mul_eulerNumber (n : ℕ) :
    ∑ k ∈ range (n + 1), (n.choose k : ℚ) * eulerNumber k * eulerNumber (n - k) =
      -2 ^ (n + 1) * (euler (n + 1)).eval 0 := by
  sorry

#check @PowerSeries.cos
#check @PowerSeries.sin

/-! ## Layer 3: Euler and Bernoulli polynomials -/

/-- Layer 3 API (proved, not a target): Mathlib's real Bernoulli function at a rational point is the
rational value of the Bernoulli polynomial. -/
theorem bernoulliFun_ratCast (k : ℕ) (x : ℚ) :
    bernoulliFun k (x : ℝ) = (((_root_.Polynomial.bernoulli k).eval x : ℚ) : ℝ) := by
  rw [bernoulliFun, _root_.Polynomial.eval_map]
  exact _root_.Polynomial.eval₂_at_apply (algebraMap ℚ ℝ) x

/-- Layer 3 API (proved, not a target): `Bₙ(1/2) = (2/2ⁿ - 1) Bₙ` over `ℚ`, Mathlib's
`bernoulliFun_eval_half` transferred by `bernoulliFun_ratCast`. -/
theorem bernoulli_eval_inv_two (k : ℕ) :
    (_root_.Polynomial.bernoulli k).eval 2⁻¹ = (2 / (2 : ℚ) ^ k - 1) * bernoulli k := by
  have h := bernoulliFun_eval_half k
  rw [show (2⁻¹ : ℝ) = ((2⁻¹ : ℚ) : ℝ) by push_cast; rfl, bernoulliFun_ratCast] at h
  apply Rat.cast_injective (α := ℝ)
  rw [h]
  push_cast
  ring

/-! ### 3.1 Euler polynomials as differences of Bernoulli polynomials -/

/-- 3.1 `Eₙ(x) = 2^{n+1}/(n+1) (B_{n+1}((x+1)/2) - B_{n+1}(x/2))` (DLMF 24.4.23 with `n + 1` in
place of `n`). -/
theorem euler_eq_bernoulli (n : ℕ) :
    euler n = _root_.Polynomial.C ((2 : ℚ) ^ (n + 1) / (n + 1)) *
      ((_root_.Polynomial.bernoulli (n + 1)).comp
          (_root_.Polynomial.C 2⁻¹ * (_root_.Polynomial.X + 1)) -
        (_root_.Polynomial.bernoulli (n + 1)).comp
          (_root_.Polynomial.C 2⁻¹ * _root_.Polynomial.X)) := by
  sorry

/-- 3.1 The multiplication theorem for even `m`:
`Eₙ(mx) = -2mⁿ/(n+1) ∑_{k<m} (-1)^k B_{n+1}(x + k/m)` (DLMF 24.4.19). -/
theorem euler_comp_mul_of_even (n : ℕ) {m : ℕ} (hm : Even m) (hm0 : m ≠ 0) :
    (euler n).comp (_root_.Polynomial.C (m : ℚ) * _root_.Polynomial.X) =
      -_root_.Polynomial.C (2 * (m : ℚ) ^ n / (n + 1)) *
        ∑ k ∈ range m, (-1) ^ k * (_root_.Polynomial.bernoulli (n + 1)).comp
          (_root_.Polynomial.X + _root_.Polynomial.C ((k : ℚ) / m)) := by
  sorry

/-! ### 3.2 Values at `0` and at `1/4` -/

/-- 3.2 `Eₙ(0) = -2 (2^{n+1} - 1) B_{n+1}/(n+1)`, with `B₁ = -1/2` (DLMF 24.4.26). -/
theorem euler_eval_zero (n : ℕ) :
    (euler n).eval 0 = -2 * (2 ^ (n + 1) - 1) / (n + 1) * bernoulli (n + 1) := by
  sorry

/-- 3.2 `B_n(1/4) = -((2ⁿ - 2) B_n + n E_{n-1})/4ⁿ` (DLMF 24.4.31 for `n ≥ 1`; at `n = 0` both
sides are `1`). -/
theorem bernoulli_eval_inv_four (n : ℕ) :
    (_root_.Polynomial.bernoulli n).eval 4⁻¹ =
      -((2 ^ n - 2) * bernoulli n + n * eulerNumber (n - 1)) / 4 ^ n := by
  sorry

/-! ### 3.3 Euler numbers through Bernoulli numbers -/

/-- 3.3 `E_{2n} = 1 - ∑_{k=1}^n (2n choose 2k-1) 2^{2k} (2^{2k} - 1) B_{2k}/(2k)` (DLMF 24.4.17). -/
theorem eulerNumber_two_mul_eq_sum_bernoulli (n : ℕ) :
    (eulerNumber (2 * n) : ℚ) = 1 - ∑ k ∈ Icc 1 n,
      ((2 * n).choose (2 * k - 1) : ℚ) * 2 ^ (2 * k) * (2 ^ (2 * k) - 1) *
        bernoulli (2 * k) / (2 * k) := by
  sorry

#check @Polynomial.bernoulli_generating_function
#check @Polynomial.bernoulli_comp_one_add_X
#check @Polynomial.bernoulli_def
#check @Polynomial.bernoulli_eval_zero
#check @Polynomial.eq_of_infinite_eval_eq
#check @bernoulliFun_mul
#check @bernoulli_eq_zero_of_odd
#check @Polynomial.bernoulli_three_eval_one_quarter

/-! ## Layer 4: Fourier series and Dirichlet beta values -/

/-! ### 4.1 Fourier series of the Euler polynomials -/

/-- 4.1 For `n ≥ 1` and `0 ≤ x ≤ 1`,
`∑_k sin((2k+1)πx)/(2k+1)^{2n+1} = (-1)ⁿ π^{2n+1}/(4 (2n)!) E_{2n}(x)` (DLMF 24.8.4). -/
theorem hasSum_sin_div_odd_pow_eq_euler {n : ℕ} (hn : n ≠ 0) {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    HasSum (fun k : ℕ => Real.sin ((2 * k + 1) * π * x) / (2 * k + 1) ^ (2 * n + 1))
      ((-1) ^ n * π ^ (2 * n + 1) / (4 * (2 * n)!) * aeval x (euler (2 * n))) := by
  sorry

/-- 4.1 For `n ≥ 1` and `0 ≤ x ≤ 1`,
`∑_k cos((2k+1)πx)/(2k+1)^{2n} = (-1)ⁿ π^{2n}/(4 (2n-1)!) E_{2n-1}(x)` (DLMF 24.8.5). -/
theorem hasSum_cos_div_odd_pow_eq_euler {n : ℕ} (hn : n ≠ 0) {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    HasSum (fun k : ℕ => Real.cos ((2 * k + 1) * π * x) / (2 * k + 1) ^ (2 * n))
      ((-1) ^ n * π ^ (2 * n) / (4 * (2 * n - 1)!) * aeval x (euler (2 * n - 1))) := by
  sorry

/-! ### 4.2 Dirichlet beta values -/

/-- 4.2 For `n ≥ 1`, `∑_k (-1)^k/(2k+1)^{2n+1} = (-1)ⁿ E_{2n} π^{2n+1}/(4^{n+1} (2n)!)`, absolutely
convergent (Comtet, Chapter 1, Exercise 37; DLMF 24.8.4 at `x = 1/2`). -/
theorem hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber {n : ℕ} (hn : n ≠ 0) :
    HasSum (fun k : ℕ => (-1 : ℝ) ^ k / (2 * k + 1) ^ (2 * n + 1))
      ((-1) ^ n * eulerNumber (2 * n) * π ^ (2 * n + 1) / (4 ^ (n + 1) * (2 * n)!)) := by
  sorry

/-- 4.2 (derived here from the target `hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber`, not a
target) For every `n ≥ 0` the partial sums of `∑_k (-1)^k/(2k+1)^{2n+1}` converge to
`(-1)ⁿ E_{2n} π^{2n+1}/(4^{n+1} (2n)!)`; at `n = 0` this is Leibniz's series `π/4`, which converges
only conditionally. -/
theorem tendsto_sum_neg_one_pow_div_odd_pow_eq_eulerNumber (n : ℕ) :
    Tendsto (fun N : ℕ => ∑ k ∈ range N, (-1 : ℝ) ^ k / (2 * k + 1) ^ (2 * n + 1)) atTop
      (𝓝 ((-1) ^ n * eulerNumber (2 * n) * π ^ (2 * n + 1) / (4 ^ (n + 1) * (2 * n)!))) := by
  rcases eq_or_ne n 0 with rfl | hn
  · simpa [eulerNumber, zigzag] using Real.tendsto_sum_pi_div_four
  · exact (hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber hn).tendsto_sum_nat

/-! ### 4.3 Growth of the Euler numbers -/

/-- 4.3 `(-1)ⁿ E_{2n} ∼ 2^{2n+2} (2n)!/π^{2n+1}` (DLMF 24.11.3). -/
theorem isEquivalent_eulerNumber_two_mul :
    (fun n : ℕ => (-1 : ℝ) ^ n * eulerNumber (2 * n)) ~[atTop]
      fun n => 2 ^ (2 * n + 2) * ((2 * n)! : ℝ) / π ^ (2 * n + 1) := by
  sorry

#check @hasSum_one_div_nat_pow_mul_sin
#check @hasSum_one_div_nat_pow_mul_cos
#check @HasSum.tendsto_sum_nat
#check @Real.tendsto_sum_pi_div_four
#check @hasSum_zeta_nat
#check @hasSum_L_function_mod_four_eval_three
#check @Antitone.alternating_series_le_tendsto
#check @Antitone.tendsto_le_alternating_series
#check @Asymptotics.isEquivalent_of_tendsto_one

/-! ## Layer 5: Nörlund polynomials -/

/-! ### 5.1 Powers of `t/(eᵗ - 1)` -/

section HigherOrder

variable (K : Type*) [CommRing K] [Algebra ℚ K]

/-- 5.1 `X F^{-1} = eᵗ - 1`, that is `F^{-1} = (eᵗ - 1)/t`. -/
theorem X_mul_powOf_bernoulliPowerSeries_neg_one :
    PowerSeries.X * PowerSeries.powOf (bernoulliPowerSeries K) (-1) =
      PowerSeries.exp K - 1 := by
  sorry

/-- 5.1 `F(-t)^a = e^{at} F(t)^a`. -/
theorem rescale_neg_one_powOf_bernoulliPowerSeries (a : K) :
    PowerSeries.rescale (-1) (PowerSeries.powOf (bernoulliPowerSeries K) a) =
      PowerSeries.rescale a (PowerSeries.exp K) *
        PowerSeries.powOf (bernoulliPowerSeries K) a := by
  sorry

/-! ### 5.2 The Bernoulli polynomials of order `a` -/

/-- The Bernoulli polynomials of order `a`,
`B_n^{(a)}(x) = ∑_k (n choose k) B_k^{(a)} x^{n-k}` with `B_k^{(a)} = k! [t^k] F^a`. -/
def higherOrderBernoulli (a : K) (n : ℕ) : Polynomial K :=
  ∑ k ∈ range (n + 1), _root_.Polynomial.C (((n.choose k * k ! : ℕ) : K) *
    PowerSeries.coeff k (PowerSeries.powOf (bernoulliPowerSeries K) a)) *
      _root_.Polynomial.X ^ (n - k)

variable {K}

/-- 5.2 (proved, not a target: the definition multiplied out)
`(t/(eᵗ - 1))^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!` (Roman, §4.2.2, p. 94; DLMF 24.16.1 for integer
order). -/
theorem higherOrderBernoulli_generating_function (a x : K) :
    PowerSeries.mk (fun n => algebraMap ℚ K (1 / n !) * (higherOrderBernoulli K a n).eval x) =
      PowerSeries.powOf (bernoulliPowerSeries K) a *
        PowerSeries.rescale x (PowerSeries.exp K) := by
  ext n
  rw [PowerSeries.coeff_mk, PowerSeries.coeff_mul, higherOrderBernoulli,
    _root_.Polynomial.eval_finsetSum, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have h : algebraMap ℚ K (1 / n !) * ((n.choose k * k ! : ℕ) : K) =
      algebraMap ℚ K (1 / (n - k)!) := by
    rw [← map_natCast (algebraMap ℚ K), ← map_mul]
    congr 1
    rw [← Nat.choose_mul_factorial_mul_factorial hk']
    have hc : (n.choose k : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk').ne'
    push_cast
    field_simp
  simp only [_root_.Polynomial.eval_mul, _root_.Polynomial.eval_C, _root_.Polynomial.eval_pow,
    _root_.Polynomial.eval_X, PowerSeries.coeff_rescale, PowerSeries.coeff_exp]
  rw [← h]
  ring

/-- 5.2 (proved, not a target) `B_n^{(1)}(x) = B_n(x)`, from `F¹ = F`, which is Tau Ceti's
`PowerSeries.subst_exp_logOf`. -/
theorem higherOrderBernoulli_one (n : ℕ) :
    higherOrderBernoulli K 1 n = (_root_.Polynomial.bernoulli n).map (algebraMap ℚ K) := by
  have h : PowerSeries.powOf (bernoulliPowerSeries K) 1 = bernoulliPowerSeries K := by
    simpa [PowerSeries.powOf] using
      PowerSeries.subst_exp_logOf (f := bernoulliPowerSeries K) (by simp [bernoulliPowerSeries])
  rw [higherOrderBernoulli, h, _root_.Polynomial.bernoulli, _root_.Polynomial.map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [_root_.Polynomial.map_monomial, ← _root_.Polynomial.C_mul_X_pow_eq_monomial]
  congr 2
  rw [bernoulliPowerSeries, PowerSeries.coeff_mk, ← map_natCast (algebraMap ℚ K), ← map_mul]
  congr 1
  push_cast
  field_simp

/-- 5.2 (proved, not a target) `B_n^{(0)}(x) = xⁿ`. -/
theorem higherOrderBernoulli_zero (n : ℕ) :
    higherOrderBernoulli K 0 n = _root_.Polynomial.X ^ n := by
  rw [higherOrderBernoulli, Finset.sum_eq_single 0] <;>
    simp +contextual [PowerSeries.powOf, PowerSeries.subst_zero_eq_C_constantCoeff,
      PowerSeries.coeff_one]

/-- 5.2 (proved, not a target: termwise from the definition) `(B_n^{(a)})' = n B_{n-1}^{(a)}`
(Roman, §4.2.2, (4.2.4), p. 94). -/
theorem derivative_higherOrderBernoulli (a : K) (n : ℕ) :
    _root_.Polynomial.derivative (higherOrderBernoulli K a n) =
      (n : Polynomial K) * higherOrderBernoulli K a (n - 1) := by
  cases n with
  | zero => simp [higherOrderBernoulli]
  | succ m =>
    rw [higherOrderBernoulli, higherOrderBernoulli, _root_.Polynomial.derivative_sum,
      Finset.sum_range_succ, Finset.mul_sum, Nat.add_sub_cancel]
    simp only [Nat.sub_self, pow_zero, mul_one, _root_.Polynomial.derivative_C, add_zero]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : k ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    have h : (((m + 1).choose k * k ! : ℕ) : K) * (((m - k).succ : ℕ) : K) =
        ((m + 1 : ℕ) : K) * ((m.choose k * k ! : ℕ) : K) := by
      rw [← Nat.cast_mul, ← Nat.cast_mul, ← Nat.succ_sub hk']
      congr 1
      rw [mul_right_comm, ← Nat.choose_mul_succ_eq]
      ring
    rw [_root_.Polynomial.derivative_C_mul, _root_.Polynomial.derivative_X_pow,
      Nat.succ_sub hk', Nat.succ_sub_one, ← _root_.Polynomial.C_eq_natCast,
      ← mul_assoc, ← mul_assoc, ← _root_.Polynomial.C_mul,
      ← _root_.Polynomial.C_mul]
    congr 2
    rw [mul_right_comm, h]
    ring

/-- 5.2 The addition formula
`B_n^{(a+b)}(x + y) = ∑_k (n choose k) B_k^{(a)}(x) B_{n-k}^{(b)}(y)` (Roman, §4.2.2, p. 94). -/
theorem eval_add_higherOrderBernoulli_add (a b x y : K) (n : ℕ) :
    (higherOrderBernoulli K (a + b) n).eval (x + y) =
      ∑ k ∈ range (n + 1),
        (n.choose k : K) * (higherOrderBernoulli K a k).eval x *
          (higherOrderBernoulli K b (n - k)).eval y := by
  sorry

/-- 5.2 `B_n^{(a)}(x + 1) - B_n^{(a)}(x) = n B_{n-1}^{(a-1)}(x)` (Roman, §4.2.2, (4.2.6), p. 95). -/
theorem higherOrderBernoulli_comp_X_add_one_sub (a : K) (n : ℕ) :
    (higherOrderBernoulli K a n).comp (_root_.Polynomial.X + 1) - higherOrderBernoulli K a n =
      (n : Polynomial K) * higherOrderBernoulli K (a - 1) (n - 1) := by
  sorry

/-- 5.2 The complementary argument theorem `B_n^{(a)}(-x) = (-1)ⁿ B_n^{(a)}(x + a)` (Roman, §4.2.2,
p. 98). -/
theorem higherOrderBernoulli_comp_neg_X (a : K) (n : ℕ) :
    (higherOrderBernoulli K a n).comp (-_root_.Polynomial.X) =
      (-1) ^ n * (higherOrderBernoulli K a n).comp
        (_root_.Polynomial.X + _root_.Polynomial.C a) := by
  sorry

/-- 5.2 The recurrence in the order,
`a B_n^{(a+1)}(x) = (a - n) B_n^{(a)}(x) + n (x - a) B_{n-1}^{(a)}(x)` (Roman, §4.2.2, (4.2.7),
p. 96, multiplied by `a`). -/
theorem mul_higherOrderBernoulli_add_one (a : K) (n : ℕ) :
    _root_.Polynomial.C a * higherOrderBernoulli K (a + 1) n =
      _root_.Polynomial.C (a - n) * higherOrderBernoulli K a n +
        (n : Polynomial K) * (_root_.Polynomial.X - _root_.Polynomial.C a) *
          higherOrderBernoulli K a (n - 1) := by
  sorry

/-- 5.2 `B_n^{(n+1)}(x) = (x - 1)(x - 2) ⋯ (x - n)` (Roman, §4.2.2, p. 96, with `n + 1` in place of
`n`). Route: induction on `n` with `mul_higherOrderBernoulli_add_one` at `a = n`, where the
coefficient `a - n` vanishes. -/
theorem higherOrderBernoulli_natCast_succ_self (n : ℕ) :
    higherOrderBernoulli K ((n + 1 : ℕ) : K) n =
      (descPochhammer K n).comp (_root_.Polynomial.X - 1) := by
  sorry

/-! ### 5.3 Nörlund polynomials and special orders -/

/-- The Nörlund polynomial `B_n^{(x)}`, the number `B_n^{(a)}(0)` as a polynomial in the order
(DLMF 24.16.9). -/
def norlundPolynomial (n : ℕ) : Polynomial ℚ :=
  (n ! : Polynomial ℚ) *
    PowerSeries.coeff n
      (PowerSeries.powOf (bernoulliPowerSeries (Polynomial ℚ)) _root_.Polynomial.X)

/-- 5.3 `B_n^{(a)}(0)` is the Nörlund polynomial evaluated at the order `a`. -/
theorem aeval_norlundPolynomial (a : K) (n : ℕ) :
    aeval a (norlundPolynomial n) = (higherOrderBernoulli K a n).eval 0 := by
  sorry

/-- 5.3 The Nörlund polynomial `B_n^{(x)}` has degree `n` and leading coefficient `(-1/2)ⁿ`. -/
theorem natDegree_norlundPolynomial (n : ℕ) :
    (norlundPolynomial n).natDegree = n ∧ (norlundPolynomial n).leadingCoeff = (-1 / 2) ^ n := by
  sorry

/-- 5.3 Negative integer order: `(n + k choose k) B_n^{(-k)}(0) = S(n + k, k)` (Roman, §4.2.2,
p. 99). -/
theorem choose_mul_higherOrderBernoulli_neg_natCast (n k : ℕ) :
    ((n + k).choose k : ℚ) * (higherOrderBernoulli ℚ (-(k : ℚ)) n).eval 0 =
      Nat.stirlingSecond (n + k) k := by
  sorry

/-- 5.3 Order `n`: `(-1)^{n-m} [n, m] = (n - 1 choose m - 1) B_{n-m}^{(n)}(0)` for
`1 ≤ m ≤ n`, with the unsigned Stirling numbers of the first kind (Roman, §4.2.2, p. 99). -/
theorem neg_one_pow_mul_stirlingFirst_eq_higherOrderBernoulli {n m : ℕ} (hm : 1 ≤ m) (hmn : m ≤ n) :
    (-1 : ℚ) ^ (n - m) * Nat.stirlingFirst n m =
      ((n - 1).choose (m - 1) : ℚ) * (higherOrderBernoulli ℚ (n : ℚ) (n - m)).eval 0 := by
  sorry

/-- 5.3 Harmonic numbers: `Hₙ = (-1)^{n-1}/(n-1)! · B_{n-1}^{(n+1)}(0)` for `n ≥ 1` (Roman, §4.2.2,
pp. 99–100). -/
theorem harmonic_eq_higherOrderBernoulli {n : ℕ} (hn : n ≠ 0) :
    harmonic n = (-1) ^ (n - 1) / (n - 1)! *
      (higherOrderBernoulli ℚ ((n + 1 : ℕ) : ℚ) (n - 1)).eval 0 := by
  sorry

#check @bernoulliPowerSeries_mul_exp_sub_one
#check @PowerSeries.rescale_eq_subst
#check @PowerSeries.logOf_exp
#check @PowerSeries.exp_mul_exp_eq_exp_add
#check @descPochhammer_succ_right
#check @descPochhammer_succ_left
#check @PowerSeries.map_exp
#check @PowerSeries.map_log
#check @PowerSeries.map_subst

/-! ## Layer 6: Euler polynomials of order `a` -/

/-! ### 6.1 Powers of `2/(eᵗ + 1)` -/

variable (K) in
/-- The series `2/(eᵗ + 1) = ∑ Eₙ(0) tⁿ/n!`. -/
def eulerZeroPowerSeries : PowerSeries K :=
  PowerSeries.mk fun n => algebraMap ℚ K ((euler n).eval 0 / n !)

/-- 6.1 `(∑ Eₙ(0) tⁿ/n!)(eᵗ + 1) = 2`. -/
theorem eulerZeroPowerSeries_mul_exp_add_one :
    eulerZeroPowerSeries K * (PowerSeries.exp K + 1) = 2 := by
  sorry

/-- 6.1 `G^{-1} = (eᵗ + 1)/2`, in the form `2 G^{-1} = eᵗ + 1`. -/
theorem two_mul_powOf_eulerZeroPowerSeries_neg_one :
    2 * PowerSeries.powOf (eulerZeroPowerSeries K) (-1) = PowerSeries.exp K + 1 := by
  sorry

/-- 6.1 `G(-t)^a = e^{at} G(t)^a`. -/
theorem rescale_neg_one_powOf_eulerZeroPowerSeries (a : K) :
    PowerSeries.rescale (-1) (PowerSeries.powOf (eulerZeroPowerSeries K) a) =
      PowerSeries.rescale a (PowerSeries.exp K) *
        PowerSeries.powOf (eulerZeroPowerSeries K) a := by
  sorry

/-! ### 6.2 The Euler polynomials of order `a` -/

variable (K) in
/-- The Euler polynomials of order `a`,
`E_n^{(a)}(x) = ∑_k (n choose k) E_k^{(a)}(0) x^{n-k}` with `E_k^{(a)}(0) = k! [t^k] G^a`. -/
def higherOrderEuler (a : K) (n : ℕ) : Polynomial K :=
  ∑ k ∈ range (n + 1), _root_.Polynomial.C (((n.choose k * k ! : ℕ) : K) *
    PowerSeries.coeff k (PowerSeries.powOf (eulerZeroPowerSeries K) a)) *
      _root_.Polynomial.X ^ (n - k)

/-- 6.2 (proved, not a target: the definition multiplied out)
`(2/(eᵗ + 1))^a e^{xt} = ∑ E_n^{(a)}(x) tⁿ/n!` (Roman, §4.2.3, p. 102; DLMF 24.16.2 for integer
order). -/
theorem higherOrderEuler_generating_function (a x : K) :
    PowerSeries.mk (fun n => algebraMap ℚ K (1 / n !) * (higherOrderEuler K a n).eval x) =
      PowerSeries.powOf (eulerZeroPowerSeries K) a *
        PowerSeries.rescale x (PowerSeries.exp K) := by
  ext n
  rw [PowerSeries.coeff_mk, PowerSeries.coeff_mul, higherOrderEuler,
    _root_.Polynomial.eval_finsetSum, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have h : algebraMap ℚ K (1 / n !) * ((n.choose k * k ! : ℕ) : K) =
      algebraMap ℚ K (1 / (n - k)!) := by
    rw [← map_natCast (algebraMap ℚ K), ← map_mul]
    congr 1
    rw [← Nat.choose_mul_factorial_mul_factorial hk']
    have hc : (n.choose k : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk').ne'
    push_cast
    field_simp
  simp only [_root_.Polynomial.eval_mul, _root_.Polynomial.eval_C, _root_.Polynomial.eval_pow,
    _root_.Polynomial.eval_X, PowerSeries.coeff_rescale, PowerSeries.coeff_exp]
  rw [← h]
  ring

/-- 6.2 `E_n^{(1)}(x) = E_n(x)` (Roman, §4.2.3, p. 101). -/
theorem higherOrderEuler_one (n : ℕ) :
    higherOrderEuler K 1 n = (euler n).map (algebraMap ℚ K) := by
  sorry

/-- 6.2 (proved, not a target) `E_n^{(0)}(x) = xⁿ`. -/
theorem higherOrderEuler_zero (n : ℕ) :
    higherOrderEuler K 0 n = _root_.Polynomial.X ^ n := by
  rw [higherOrderEuler, Finset.sum_eq_single 0] <;>
    simp +contextual [PowerSeries.powOf, PowerSeries.subst_zero_eq_C_constantCoeff,
      PowerSeries.coeff_one]

/-- 6.2 `E_n^{(-1)}(x) = (xⁿ + (x + 1)ⁿ)/2`, in the form `2 E_n^{(-1)} = xⁿ + (x + 1)ⁿ`. -/
theorem two_mul_higherOrderEuler_neg_one (n : ℕ) :
    2 * higherOrderEuler K (-1) n =
      _root_.Polynomial.X ^ n + (_root_.Polynomial.X + 1) ^ n := by
  sorry

/-- 6.2 (proved, not a target: termwise from the definition) `(E_n^{(a)})' = n E_{n-1}^{(a)}`
(Roman, §4.2.3, p. 103). -/
theorem derivative_higherOrderEuler (a : K) (n : ℕ) :
    _root_.Polynomial.derivative (higherOrderEuler K a n) =
      (n : Polynomial K) * higherOrderEuler K a (n - 1) := by
  cases n with
  | zero => simp [higherOrderEuler]
  | succ m =>
    rw [higherOrderEuler, higherOrderEuler, _root_.Polynomial.derivative_sum,
      Finset.sum_range_succ, Finset.mul_sum, Nat.add_sub_cancel]
    simp only [Nat.sub_self, pow_zero, mul_one, _root_.Polynomial.derivative_C, add_zero]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : k ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    have h : (((m + 1).choose k * k ! : ℕ) : K) * (((m - k).succ : ℕ) : K) =
        ((m + 1 : ℕ) : K) * ((m.choose k * k ! : ℕ) : K) := by
      rw [← Nat.cast_mul, ← Nat.cast_mul, ← Nat.succ_sub hk']
      congr 1
      rw [mul_right_comm, ← Nat.choose_mul_succ_eq]
      ring
    rw [_root_.Polynomial.derivative_C_mul, _root_.Polynomial.derivative_X_pow,
      Nat.succ_sub hk', Nat.succ_sub_one, ← _root_.Polynomial.C_eq_natCast,
      ← mul_assoc, ← mul_assoc, ← _root_.Polynomial.C_mul,
      ← _root_.Polynomial.C_mul]
    congr 2
    rw [mul_right_comm, h]
    ring

/-- 6.2 The addition formula
`E_n^{(a+b)}(x + y) = ∑_k (n choose k) E_k^{(a)}(x) E_{n-k}^{(b)}(y)` (Roman, §4.2.3, p. 102). -/
theorem eval_add_higherOrderEuler_add (a b x y : K) (n : ℕ) :
    (higherOrderEuler K (a + b) n).eval (x + y) =
      ∑ k ∈ range (n + 1),
        (n.choose k : K) * (higherOrderEuler K a k).eval x *
          (higherOrderEuler K b (n - k)).eval y := by
  sorry

/-- 6.2 `E_n^{(a)}(x + 1) + E_n^{(a)}(x) = 2 E_n^{(a-1)}(x)` (Roman, §4.2.3, (4.2.11), p. 103). -/
theorem higherOrderEuler_comp_X_add_one_add (a : K) (n : ℕ) :
    (higherOrderEuler K a n).comp (_root_.Polynomial.X + 1) + higherOrderEuler K a n =
      2 * higherOrderEuler K (a - 1) n := by
  sorry

/-- 6.2 The complementary argument theorem `E_n^{(a)}(-x) = (-1)ⁿ E_n^{(a)}(x + a)` (Roman, §4.2.3,
p. 106). -/
theorem higherOrderEuler_comp_neg_X (a : K) (n : ℕ) :
    (higherOrderEuler K a n).comp (-_root_.Polynomial.X) =
      (-1) ^ n * (higherOrderEuler K a n).comp
        (_root_.Polynomial.X + _root_.Polynomial.C a) := by
  sorry

end HigherOrder

/-! ## Layer 7: Bernoulli numbers and Stirling numbers -/

/-- 7.1 `Bₙ = ∑_k (-1)^k k!/(k+1) S(n, k)`, with `B₁ = -1/2` (DLMF 24.15.6; Comtet, Chapter 5,
Exercise 4). -/
theorem bernoulli_eq_sum_stirlingSecond (n : ℕ) :
    bernoulli n = ∑ k ∈ range (n + 1),
      (-1) ^ k * (k ! : ℚ) / (k + 1) * Nat.stirlingSecond n k := by
  sorry

/-- 7.2 `Bₙ = ∑_k (-1)^k (n + 1 choose k + 1) S(n + k, k)/(n + k choose k)` (DLMF 24.15.7). -/
theorem bernoulli_eq_sum_stirlingSecond_div_choose (n : ℕ) :
    bernoulli n = ∑ k ∈ range (n + 1),
      (-1) ^ k * ((n + 1).choose (k + 1) : ℚ) * Nat.stirlingSecond (n + k) k /
        (n + k).choose k := by
  sorry

/-- 7.3 `∑_k [n + 1, k + 1] B_k = n!/(n + 1)`, with the unsigned Stirling numbers of the first
kind (DLMF 24.15.8). -/
theorem sum_stirlingFirst_mul_bernoulli (n : ℕ) :
    ∑ k ∈ range (n + 1), (Nat.stirlingFirst (n + 1) (k + 1) : ℚ) * bernoulli k =
      n ! / (n + 1) := by
  sorry

#check @sum_bernoulli
#check @Nat.pow_eq_sum_stirlingSecond_mul_descFactorial
#check @ascPochhammer_succ_left
#check @Polynomial.fwdDiff_iter_eq_zero_of_degree_lt
#check @fwdDiff_iter_eq_sum_shift

end TauCetiRoadmap.EulerAndNorlundPolynomials
