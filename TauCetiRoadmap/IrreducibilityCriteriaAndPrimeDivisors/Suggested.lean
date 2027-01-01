import Mathlib
import TauCeti.Analysis.Convex.Sequence.Rationality
import TauCeti.Analysis.Polynomial.Irreducible.Complex
import TauCeti.NumberTheory.NewtonPolygon.Slopes

/-!
# Irreducibility criteria and prime divisors: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the targets of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are:
* Layer 1: Ostrowski's theorem `MvPolynomial.newtonPolytope_mul` with its Laurent form
  `AddMonoidAlgebra.newtonPolytope_mul`, the coefficients at extreme points
  `MvPolynomial.coeff_mul_of_mem_extremePoints`, the direction space
  `MvPolynomial.vectorSpan_newtonPolytope_mul` and the segment criterion
  `MvPolynomial.irreducible_of_newtonPolytope_eq_segment`;
* Layer 2: Osada's root location `one_lt_norm_of_osada` and criterion with equality
  `irreducible_of_osada_of_le`, and Brauer's root location `card_outer_roots_brauer`;
* Layer 3: Pólya's theorem `irreducible_of_abs_eval_lt`, Schur's products
  `irreducible_prod_X_sub_C_sub_one`, `irreducible_prod_X_sub_C_add_one_iff` and
  `irreducible_prod_X_sub_C_sq_add_one`, the Newton slopes
  `PowerSeries.exists_eq_of_mem_newtonSlopes_trunc_exp` and the irreducibility
  `PowerSeries.irreducible_trunc_exp` of the truncated exponential;
* Layer 4: Ljunggren's theorem `irreducible_X_pow_add_C_mul_X_pow_add_C` with the exceptional
  factorization `IsLjunggrenExceptional.exists_eq_mul`;
* Layer 5: the fixed divisor of a primitive polynomial
  `Polynomial.IsPrimitive.dvd_factorial_of_forall_dvd_eval` and the rational functions
  `exists_eq_algebraMap_of_infinite`;
* Layer 6: the common prime divisors `infinite_setOf_forall_mem_primeDivisors`, Jordan's lemma
  `exists_forall_smul_ne` and the primes without roots `infinite_setOf_forall_eval_notMem`;
* Layer 7: the integral irreducible specialization `Polynomial.exists_irreducible_map_eval`,
  the resolvent `Polynomial.exists_monic_resolvent` and Hilbert's irreducibility theorem on an
  arithmetic progression `MvPolynomial.exists_forall_irreducible_specialize`.
The other statements with `sorry` are steps of these and their companions:
`MvPolynomial.newtonPolytope_mul_subset`, `existsUnique_add_of_mem_extremePoints`,
`MvPolynomial.newtonPolytope_pow`, `AddMonoidAlgebra.newtonPolytope_mul_subset`,
`exists_factorial_div_two_pow_le_abs_eval`, `PowerSeries.pow_dvd_natDegree_of_dvd_trunc_exp`,
`pow_eq_one_of_aeval_eq_zero_of_aeval_mirror_eq_zero`, `irreducible_X_pow_add_X_add_one_iff`,
`mem_primeDivisors_map_iff`, `finite_setOf_not_mem_primeDivisors`,
`mem_primeDivisors_X_sq_sub_two_mul`, `infinite_setOf_not_mem_primeDivisors`,
`Polynomial.exists_prime_forall_not_isRoot_map_eval` and `infinite_setOf_irreducible_map_eval`.

Five statements are proved here, with no use of a target. They are not targets: they check the
definitions and supply a step. Three are API of the definitions,
`MvPolynomial.newtonPolytope_add_subset`, `MvPolynomial.specialize_X_inl` and
`MvPolynomial.specialize_X_inr`; `IsSchurExceptional.exists_prod_X_sub_C_add_one_eq_sq` exhibits
the two squares; and `Polynomial.den_dvd_count_newtonSlopes` is a composition of pinned Tau Ceti
lemmas. Three statements are derived, corollaries with complete proofs that depend on `sorry`
through targets: Osada's criterion
`irreducible_of_osada`, from `one_lt_norm_of_osada` and `irreducible_of_osada_of_le`; Brauer's
criterion `irreducible_of_brauer`, from `card_outer_roots_brauer`; and Schur's theorem
`infinite_primeDivisors`, from `infinite_setOf_forall_mem_primeDivisors`.

The README states further corollaries in prose, each one step from a Lean-named statement or
from a supplier: Ljunggren's classification as an equivalence (4.2), the denominators and the
fixed divisor of an integer-valued polynomial (5.1) and the integer-valued rational functions
(5.2). The route steps of 7.4 (the nonvanishing of `F₀` on a residue class and the reduction of
several variables to one) are stated there with their inputs. Perron's criterion, cited in 2.3,
is consumed from ClassicalArithmeticCompletion.

Conventions. Polynomials in several variables are Mathlib's `MvPolynomial`, Laurent polynomials
are `AddMonoidAlgebra R (σ →₀ ℤ)`. Newton polytopes live in `σ → ℝ`. A polynomial `f ∈ ℚ[X]`
is integer-valued when `∀ n : ℤ, ∃ m : ℤ, f.eval (n : ℚ) = m`; this explicit hypothesis is used
in place of a named ring of integer-valued polynomials. Irreducibility over `ℤ` of a monic
polynomial is stated in `ℤ[X]` and is equivalent to irreducibility over `ℚ` by Gauss's lemma.
The truncated exponential `1 + x + ⋯ + xⁿ/n!` in `ℚ[X]` is Mathlib's
`PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)`: `PowerSeries.trunc m` keeps the degrees below
`m`, so that the order `n` has the index `n + 1`.
The definitions carry no `sorry`. A lemma of Mathlib, or of an imported Tau Ceti module, that a
route of the README names is pinned by `#check` after the statements that use it; a Tau Ceti
lemma of a module that no statement or proof of this file uses is named, with its file, in the
docstring of the statement whose route uses it.

The declarations live in the namespace `TauCetiRoadmap.IrreducibilityCriteriaAndPrimeDivisors`;
in Tau Ceti they belong to the namespace `TauCeti`. The definitions `exponentVector` and
`MvPolynomial.newtonPolytope` are those of NonnegativePolynomialsAndSumsOfSquares 1.2, here with
`exponentVector` additive and with a commutative semiring of coefficients.
-/

noncomputable section

namespace TauCetiRoadmap.IrreducibilityCriteriaAndPrimeDivisors

universe u v

open Polynomial
open scoped Pointwise

/-! ## Layer 1: Newton polytopes

The definitions the statements use (NonnegativePolynomialsAndSumsOfSquares 1.2) come first. -/

/-- The point `(α_j)_j` of `σ → ℝ` given by an exponent `α : σ →₀ ℕ`. -/
def exponentVector {σ : Type*} : (σ →₀ ℕ) →+ (σ → ℝ) :=
  Finsupp.coeFnAddHom.comp (Finsupp.mapRange.addMonoidHom (Nat.castAddMonoidHom ℝ))

namespace MvPolynomial

open _root_.MvPolynomial

variable {σ R : Type*} [CommSemiring R]

/-- The Newton polytope of `f`: the convex hull in `σ → ℝ` of the exponents of the monomials of
`f` with nonzero coefficient. -/
def newtonPolytope (f : MvPolynomial σ R) : Set (σ → ℝ) :=
  convexHull ℝ (exponentVector '' (f.support : Set (σ →₀ ℕ)))

/-! ### Sums and products -/

/-- The Newton polytope of a sum lies in the convex hull of the two Newton polytopes. -/
theorem newtonPolytope_add_subset (f g : MvPolynomial σ R) :
    newtonPolytope (f + g) ⊆ convexHull ℝ (newtonPolytope f ∪ newtonPolytope g) := by
  classical
  refine convexHull_mono ?_
  rintro _ ⟨d, hd, rfl⟩
  rcases Finset.mem_union.1 (support_add hd) with h | h
  · exact Or.inl (subset_convexHull ℝ _ ⟨d, h, rfl⟩)
  · exact Or.inr (subset_convexHull ℝ _ ⟨d, h, rfl⟩)

/-- The Newton polytope of a product lies in the Minkowski sum of the Newton polytopes, over any
commutative semiring. -/
theorem newtonPolytope_mul_subset (f g : MvPolynomial σ R) :
    newtonPolytope (f * g) ⊆ newtonPolytope f + newtonPolytope g := by
  sorry

end MvPolynomial

/-- An extreme point of the Minkowski sum of the convex hulls of two sets is the sum of a point of
the first set and a point of the second, and these two points are unique. -/
theorem existsUnique_add_of_mem_extremePoints {E : Type*} [AddCommGroup E] [Module ℝ E]
    {A B : Set E} {v : E} (hv : v ∈ (convexHull ℝ A + convexHull ℝ B).extremePoints ℝ) :
    ∃! p : E × E, p.1 ∈ A ∧ p.2 ∈ B ∧ p.1 + p.2 = v := by
  sorry

namespace MvPolynomial

open _root_.MvPolynomial

variable {σ R : Type*} [CommSemiring R]

/-- **Coefficients at extreme points** (Schinzel, §1.10, Corollary 3): at an extreme point
`a + b` of `C(f) + C(g)`, with `a` and `b` exponents of `f` and `g`, the coefficient of `f g` is
the product of the coefficients of `f` at `a` and of `g` at `b`. -/
theorem coeff_mul_of_mem_extremePoints {f g : MvPolynomial σ R} {a b : σ →₀ ℕ}
    (ha : a ∈ f.support) (hb : b ∈ g.support)
    (h : exponentVector (a + b) ∈ (newtonPolytope f + newtonPolytope g).extremePoints ℝ) :
    (f * g).coeff (a + b) = f.coeff a * g.coeff b := by
  sorry

/-- **Ostrowski's theorem** (Schinzel, §1.10, Theorem 18): over a commutative semiring without
zero divisors, the Newton polytope of a product is the Minkowski sum of the Newton polytopes. -/
theorem newtonPolytope_mul [NoZeroDivisors R] (f g : MvPolynomial σ R) :
    newtonPolytope (f * g) = newtonPolytope f + newtonPolytope g := by
  sorry

/-- The Newton polytope of a power of a nonzero polynomial is the dilate of its Newton polytope. -/
theorem newtonPolytope_pow [NoZeroDivisors R] {f : MvPolynomial σ R} (hf : f ≠ 0) (n : ℕ) :
    newtonPolytope (f ^ n) = (n : ℝ) • newtonPolytope f := by
  sorry

/-- **The direction space of a product** (Schinzel, §1.10, Corollary 5): the direction space of
the Newton polytope of a product of nonzero polynomials is the sum of the direction spaces of
the Newton polytopes of the factors. -/
theorem vectorSpan_newtonPolytope_mul [NoZeroDivisors R] {f g : MvPolynomial σ R} (hf : f ≠ 0)
    (hg : g ≠ 0) :
    vectorSpan ℝ (newtonPolytope (f * g)) =
      vectorSpan ℝ (newtonPolytope f) ⊔ vectorSpan ℝ (newtonPolytope g) := by
  sorry

/-- **The segment criterion**: a polynomial over a field whose Newton polytope is a segment with
no lattice points other than its two distinct endpoints, and which is divisible by no variable,
is irreducible. -/
theorem irreducible_of_newtonPolytope_eq_segment {K : Type*} [Field K] {f : MvPolynomial σ K}
    {a b : σ →₀ ℕ} (hab : a ≠ b)
    (hf : newtonPolytope f = segment ℝ (exponentVector a) (exponentVector b))
    (hlat : ∀ d : σ →₀ ℕ,
      exponentVector d ∈ segment ℝ (exponentVector a) (exponentVector b) → d = a ∨ d = b)
    (hX : ∀ i, ¬ X i ∣ f) : Irreducible f := by
  sorry

end MvPolynomial

#check @convexHull_add
#check @extremePoints_convexHull_subset

namespace AddMonoidAlgebra

variable {R σ : Type*} [CommSemiring R]

/-- The Newton polytope of a Laurent polynomial in several variables, an element of
`R[σ →₀ ℤ]`: the convex hull of the exponent vectors of its terms. The origin is not adjoined. -/
def newtonPolytope (f : AddMonoidAlgebra R (σ →₀ ℤ)) : Set (σ → ℝ) :=
  convexHull ℝ ((fun d : σ →₀ ℤ ↦ fun i ↦ (d i : ℝ)) '' (f.coeff.support : Set (σ →₀ ℤ)))

/-- The Newton polytope of a product of Laurent polynomials lies in the Minkowski sum. -/
theorem newtonPolytope_mul_subset (f g : AddMonoidAlgebra R (σ →₀ ℤ)) :
    newtonPolytope (f * g) ⊆ newtonPolytope f + newtonPolytope g := by
  sorry

/-- **Ostrowski's theorem for Laurent polynomials** (Schinzel, §1.10, Theorem 18). -/
theorem newtonPolytope_mul [NoZeroDivisors R] (f g : AddMonoidAlgebra R (σ →₀ ℤ)) :
    newtonPolytope (f * g) = newtonPolytope f + newtonPolytope g := by
  sorry

end AddMonoidAlgebra

/-! ## Layer 2: a dominant coefficient -/

/-- **Osada's root location** (proof of Prasolov's Theorem 2.2.7, p. 58): if `|a₀| = p` exceeds
`1 + |a₁| + ⋯ + |a_{n-1}|` for a monic `f`, every complex root lies outside the closed unit
disc. -/
theorem one_lt_norm_of_osada {f : ℤ[X]} (hf : f.Monic) {p : ℕ}
    (h0 : f.coeff 0 = p ∨ f.coeff 0 = -p)
    (h : 1 + ∑ i ∈ Finset.Ioo 0 f.natDegree, |f.coeff i| < p) :
    ∀ z ∈ (f.map (Int.castRingHom ℂ)).roots, 1 < ‖z‖ := by
  sorry

/-- **Osada's criterion with equality** (Prasolov, Theorem 2.2.7(b), p. 58): the weak inequality
suffices when no complex root is a root of unity. -/
theorem irreducible_of_osada_of_le {f : ℤ[X]} (hf : f.Monic) {p : ℕ} (hp : p.Prime)
    (h0 : f.coeff 0 = p ∨ f.coeff 0 = -p)
    (h : 1 + ∑ i ∈ Finset.Ioo 0 f.natDegree, |f.coeff i| ≤ p)
    (hroot : ∀ z ∈ (f.map (Int.castRingHom ℂ)).roots, ∀ k : ℕ, 0 < k → z ^ k ≠ 1) :
    Irreducible f := by
  sorry

/-- **Osada's criterion** (Prasolov, Theorem 2.2.7(a), p. 58): derived from the root location
and of the equality case, a root of modulus greater than `1` not being a root of unity. -/
theorem irreducible_of_osada {f : ℤ[X]} (hf : f.Monic) {p : ℕ} (hp : p.Prime)
    (h0 : f.coeff 0 = p ∨ f.coeff 0 = -p)
    (h : 1 + ∑ i ∈ Finset.Ioo 0 f.natDegree, |f.coeff i| < p) : Irreducible f := by
  refine irreducible_of_osada_of_le hf hp h0 h.le fun z hz k hk hzk ↦ ?_
  have h1 := one_lt_norm_of_osada hf h0 h z hz
  have h2 : ‖z‖ ^ k = 1 := by rw [← norm_pow, hzk, norm_one]
  exact (one_lt_pow₀ h1 hk.ne').ne' h2

#check @Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic
#check @NumberField.Embeddings.pow_eq_one_of_norm_le_one

/-- **Brauer's root location** (proof of Prasolov's Theorem 2.2.6, p. 57): for
`c₁ ≥ ⋯ ≥ cₙ ≥ 1`, the polynomial `xⁿ - c₁xⁿ⁻¹ - ⋯ - cₙ` has exactly one complex root, counted
with multiplicity, in `|z| ≥ 1`. The route uses Rouché's theorem `TauCeti.rouche_add`
(`TauCeti/Analysis/Complex/Conformal/Rouche.lean`) and `Polynomial.analyticOrderAt_eval`
(`TauCeti/Analysis/Polynomial/Order.lean`). -/
theorem card_outer_roots_brauer {n : ℕ} (hn : 0 < n) {c : ℕ → ℤ}
    (hc : AntitoneOn c (Set.Icc 1 n)) (hcn : 1 ≤ c n) :
    (((X ^ n - ∑ i ∈ Finset.Icc 1 n, C (c i) * X ^ (n - i) : ℤ[X]).map
      (Int.castRingHom ℂ)).roots.filter fun z ↦ 1 ≤ ‖z‖).card = 1 := by
  sorry

/-- **Brauer's criterion** (Prasolov, Theorem 2.2.6, p. 57, there for `n ≥ 2`): derived from
the root location by
`Polynomial.Monic.irreducible_of_card_filter_complex_roots_one_le_norm_eq_one`. -/
theorem irreducible_of_brauer {n : ℕ} (hn : 0 < n) {c : ℕ → ℤ}
    (hc : AntitoneOn c (Set.Icc 1 n)) (hcn : 1 ≤ c n) :
    Irreducible (X ^ n - ∑ i ∈ Finset.Icc 1 n, C (c i) * X ^ (n - i) : ℤ[X]) := by
  have hle : (∑ i ∈ Finset.Icc 1 n, C (c i) * X ^ (n - i) : ℤ[X]).natDegree ≤ n - 1 :=
    natDegree_sum_le_of_forall_le _ _ fun i hi ↦ (natDegree_C_mul_X_pow_le _ _).trans (by
      have := Finset.mem_Icc.1 hi
      omega)
  have hmonic : (X ^ n - ∑ i ∈ Finset.Icc 1 n, C (c i) * X ^ (n - i) : ℤ[X]).Monic :=
    monic_X_pow_sub ((degree_le_natDegree.trans (WithBot.coe_le_coe.mpr hle)).trans_lt
      (WithBot.coe_lt_coe.mpr (by simp only [Nat.cast_id]; omega)))
  have h0 : (X ^ n - ∑ i ∈ Finset.Icc 1 n, C (c i) * X ^ (n - i) : ℤ[X]).coeff 0 = -c n := by
    rw [coeff_sub, coeff_X_pow, finsetSum_coeff, Finset.sum_eq_single n]
    · simp [hn.ne]
    · intro i hi hne
      rw [Finset.mem_Icc] at hi
      rw [coeff_C_mul_X_pow]
      split_ifs with h
      · omega
      · rfl
    · intro h
      exact absurd (Finset.mem_Icc.mpr ⟨hn, le_rfl⟩) h
  exact hmonic.irreducible_of_card_filter_complex_roots_one_le_norm_eq_one (by rw [h0]; omega)
    (card_outer_roots_brauer hn hc hcn)

/-! ## Layer 3: small values -/

/-- **Pólya's lemma** (Prasolov, Lemma to Theorem 2.2.8, p. 58): a nonzero integer polynomial of
degree `k` takes, at some point of any set of `k + 1` integers, a value of absolute value at
least `k!/2ᵏ`. -/
theorem exists_factorial_div_two_pow_le_abs_eval {g : ℤ[X]} (hg : g ≠ 0) {s : Finset ℤ}
    (hs : s.card = g.natDegree + 1) :
    ∃ d ∈ s, (g.natDegree.factorial : ℚ) / 2 ^ g.natDegree ≤ |((g.eval d : ℤ) : ℚ)| := by
  sorry

/-- **Pólya's theorem** (Prasolov, Theorem 2.2.8, p. 58; Pólya–Szegő, Part VIII, Problem 118,
p. 132): an integer polynomial of degree `n`
whose values at `n` distinct integers are nonzero and smaller in absolute value than `m!/2ᵐ`,
`m = ⌈n/2⌉`, is irreducible over `ℚ`. -/
theorem irreducible_of_abs_eval_lt {f : ℤ[X]} (hn : 0 < f.natDegree) {s : Finset ℤ}
    (hs : s.card = f.natDegree) (hs0 : ∀ b ∈ s, f.eval b ≠ 0)
    (hsm : ∀ b ∈ s, |((f.eval b : ℤ) : ℚ)| <
      (((f.natDegree + 1) / 2).factorial : ℚ) / 2 ^ ((f.natDegree + 1) / 2)) :
    Irreducible (f.map (Int.castRingHom ℚ)) := by
  sorry

#check @Lagrange.leadingCoeff_eq_sum
#check @Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast

/-- **Schur's theorem, minus sign** (Pólya–Szegő, Part VIII, Problem 121, p. 133):
`(x - a₁) ⋯ (x - aₙ) - 1` is irreducible for distinct integers `aᵢ`. -/
theorem irreducible_prod_X_sub_C_sub_one {s : Finset ℤ} (hs : s.Nonempty) :
    Irreducible (∏ a ∈ s, (X - C a) - 1 : ℤ[X]) := by
  sorry

/-- The exceptional sets of Schur's theorem with the plus sign: two integers at distance two, or
four consecutive integers. -/
def IsSchurExceptional (s : Finset ℤ) : Prop :=
  (∃ c, s = {c, c + 2}) ∨ ∃ c, s = Finset.Icc c (c + 3)

/-- For an exceptional set, `(x - a₁) ⋯ (x - aₙ) + 1` is a square: `(x - c - 1)²` for
`{c, c + 2}` and `((x - c)² - 3(x - c) + 1)²` for `{c, …, c + 3}`. -/
theorem IsSchurExceptional.exists_prod_X_sub_C_add_one_eq_sq {s : Finset ℤ}
    (hs : IsSchurExceptional s) : ∃ g : ℤ[X], ∏ a ∈ s, (X - C a) + 1 = g ^ 2 := by
  rcases hs with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · refine ⟨X - C (c + 1), ?_⟩
    rw [Finset.prod_pair (by omega)]
    simp only [C_add, C_1, C_ofNat]; ring
  · refine ⟨(X - C c) ^ 2 - 3 * (X - C c) + 1, ?_⟩
    have h : Finset.Icc c (c + 3) = {c, c + 1, c + 2, c + 3} := by
      ext x; simp only [Finset.mem_Icc, Finset.mem_insert, Finset.mem_singleton]; omega
    rw [h, Finset.prod_insert (by simp), Finset.prod_insert (by simp),
      Finset.prod_pair (by omega)]
    simp only [C_add, C_1, C_ofNat]; ring

/-- **Schur's theorem, plus sign** (Pólya–Szegő, Part VIII, Problem 122, p. 133; Prasolov,
Problem 2.6(b), p. 74): `(x - a₁) ⋯ (x - aₙ) + 1` is irreducible exactly when the set of the
`aᵢ` is not exceptional. -/
theorem irreducible_prod_X_sub_C_add_one_iff (s : Finset ℤ) :
    Irreducible (∏ a ∈ s, (X - C a) + 1 : ℤ[X]) ↔ ¬ IsSchurExceptional s := by
  sorry

/-- **Squares plus one** (Pólya–Szegő, Part VIII, Problem 123, p. 133):
`(x - a₁)² ⋯ (x - aₙ)² + 1` is irreducible for distinct integers `aᵢ`. -/
theorem irreducible_prod_X_sub_C_sq_add_one (s : Finset ℤ) :
    Irreducible (∏ a ∈ s, (X - C a) ^ 2 + 1 : ℤ[X]) := by
  sorry

namespace Polynomial

/-- For an additive valuation with integer values on the nonzero elements, the multiplicity of
a rational number `q` among the Newton slopes of a nonzero polynomial is a multiple of the
denominator of `q`: the face of slope `q` has width a multiple of that denominator
(`TauCeti.IsLowerConvexEnvelope.exists_rat_eq_and_den_dvd_of_isFiniteFace`), and its width is
the multiplicity (`Polynomial.count_newtonSlopes_of_isFiniteFace`). The pinned
`Polynomial.den_dvd_card_newtonSlopes` is the case in which every slope of `f` is `q`; with
`Polynomial.den_dvd_natDegree_of_dvd` (`TauCeti/NumberTheory/NewtonPolygon/Irreducible.lean`) it
gives the divisibility of the degree of a factor in that case. -/
theorem den_dvd_count_newtonSlopes {R : Type*} [Ring R] {v : AddValuation R (WithTop ℝ)}
    (hint : ∀ x, x ≠ 0 → ∃ n : ℤ, v x = ((n : ℝ) : WithTop ℝ)) {f : R[X]} (hf : f ≠ 0)
    (q : ℚ) : q.den ∣ (f.newtonSlopes v).count (q : ℝ) := by
  have hv : ∀ x, v x = ⊤ → x = 0 := fun x hx ↦ by
    by_contra h0
    obtain ⟨n, hn⟩ := hint x h0
    rw [hn] at hx
    exact WithTop.coe_ne_top hx
  obtain ⟨l, u, hface⟩ :=
    exists_isFiniteFace_newtonPolygon (newtonPolygon_ne_top_of_ne_zero hv hf) (q : ℝ)
  rw [count_newtonSlopes_of_isFiniteFace hface]
  rcases hface.left_le_right.eq_or_lt with rfl | hlu
  · simp
  · obtain ⟨q', hq', hden⟩ :=
      (isLowerConvexEnvelope_newtonPolygon f v).exists_rat_eq_and_den_dvd_of_isFiniteFace
        (fun n hn ↦ hint _ fun h0 ↦ hn (by rw [h0, v.map_zero])) hface hlu
    have hqq : q' = q := by exact_mod_cast hq'
    exact hqq ▸ hden

end Polynomial

#check @Polynomial.den_dvd_card_newtonSlopes

/-- **The Newton slopes of the truncated exponential**: let `v` be the `p`-adic valuation on `ℚ`
with real values. If `pᵏ` divides `n`, every Newton slope of the truncated exponential
`1 + x + ⋯ + xⁿ/n!`, which is
`PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)`, is `-(pᵗ - 1)/((p - 1)pᵗ)` for some `t ≥ k`.
Such a `v` is the restriction to `ℚ` of
`TauCeti.NormedRing.PseudoUniformizer.addValuation` at the uniformizer `p` of `ℚ_[p]`
(`TauCeti/Analysis/Normed/Ring/LogGauge.lean`), which is the `p`-adic valuation by
`TauCeti.NormedRing.PseudoUniformizer.addValuation_eq_map_padicAddValuation`
(`TauCeti/NumberTheory/Padics/LogGauge.lean`). -/
theorem PowerSeries.exists_eq_of_mem_newtonSlopes_trunc_exp {p : ℕ} (hp : p.Prime)
    {v : AddValuation ℚ (WithTop ℝ)}
    (hv : ∀ x : ℚ, x ≠ 0 → v x = (((padicValRat p x : ℤ) : ℝ) : WithTop ℝ)) {n k : ℕ}
    (hk : p ^ k ∣ n) {m : ℝ}
    (hm : m ∈ (PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)).newtonSlopes v) :
    ∃ t, k ≤ t ∧ m = -(((p : ℝ) ^ t - 1) / ((p - 1) * p ^ t)) := by
  sorry

#check @Nat.Prime.sub_one_mul_multiplicity_factorial
#check @Padic.valuation_ratCast
#check @PowerSeries.coeff_trunc
#check @PowerSeries.coeff_exp

/-- **Degrees of factors of the truncated exponential**: if `pᵏ` divides `n`, then `pᵏ` divides
the degree of every factor of the truncated exponential of order `n`. The route uses
`Polynomial.newtonSlopes_le_of_dvd`
(`TauCeti/NumberTheory/NewtonPolygon/Mul.lean`) and `Polynomial.card_newtonSlopes`. -/
theorem PowerSeries.pow_dvd_natDegree_of_dvd_trunc_exp {p k n : ℕ} (hp : p.Prime)
    (hk : p ^ k ∣ n) {g : ℚ[X]} (hg : g ∣ PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)) :
    p ^ k ∣ g.natDegree := by
  sorry

#check @Polynomial.card_newtonSlopes

/-- **Schur's theorem on the truncated exponential** (statement: Prasolov, Example 2.1.6,
p. 51): `1 + x + ⋯ + xⁿ/n!` is irreducible over `ℚ` for `n ≥ 1`. At `n = 0` the polynomial is
the unit `1`. -/
theorem PowerSeries.irreducible_trunc_exp {n : ℕ} (hn : 0 < n) :
    Irreducible (PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)) := by
  sorry

/-! ## Layer 4: trinomials -/

/-- The exceptional trinomials `xⁿ + ε xᵐ + ε'` of Ljunggren: with `d = gcd(n, m)`,
`n₁ = n / d`, `m₁ = m / d`, the sum `n₁ + m₁` is divisible by `3` and either `n₁, m₁` are odd and
`ε = 1`, or `n₁` is even and `ε' = 1`, or `m₁` is even and `ε = ε'`. -/
def IsLjunggrenExceptional (n m : ℕ) (ε ε' : ℤˣ) : Prop :=
  3 ∣ n / n.gcd m + m / n.gcd m ∧
    ((Odd (n / n.gcd m) ∧ Odd (m / n.gcd m) ∧ ε = 1) ∨ (Even (n / n.gcd m) ∧ ε' = 1) ∨
      (Even (m / n.gcd m) ∧ ε = ε'))

/-- **Common roots with the mirror** (Prasolov, Lemma 2.3.2, p. 62, and the proof of
Theorem 2.3.5, p. 64): a common complex root of `xⁿ + ε xᵐ + ε'` and of its mirror
`ε'xⁿ + ε x^{n-m} + 1` is a root of unity of order dividing `6 gcd(n, m)`. -/
theorem pow_eq_one_of_aeval_eq_zero_of_aeval_mirror_eq_zero {n m : ℕ} (hm : 0 < m) (hmn : m < n)
    {ε ε' : ℤˣ} {z : ℂ} (hz : aeval z (X ^ n + C (ε : ℤ) * X ^ m + C (ε' : ℤ) : ℤ[X]) = 0)
    (hz' : aeval z (X ^ n + C (ε : ℤ) * X ^ m + C (ε' : ℤ) : ℤ[X]).mirror = 0) :
    z ^ (6 * n.gcd m) = 1 := by
  sorry

/-- **Ljunggren's theorem** (Prasolov, Theorem 2.3.5, p. 63, there for `n ≥ 2m`): for
`0 < m < n` and units `ε, ε'`, the trinomial `xⁿ + ε xᵐ + ε'` is irreducible when it is not
exceptional. There is no condition on `n` and `2m`: Mathlib's
`Polynomial.IsUnitTrinomial.irreducible_of_coprime'` has none. -/
theorem irreducible_X_pow_add_C_mul_X_pow_add_C {n m : ℕ} (hm : 0 < m) (hmn : m < n)
    {ε ε' : ℤˣ} (h : ¬ IsLjunggrenExceptional n m ε ε') :
    Irreducible (X ^ n + C (ε : ℤ) * X ^ m + C (ε' : ℤ) : ℤ[X]) := by
  sorry

/-- **Ljunggren's exceptional factorization** (Prasolov, Theorem 2.3.5, p. 63, with the
exponents `m₁`, `n₁` in place of the printed `m`, `n`): for `n > 2m ≥ 2` an exceptional trinomial
is the product of `x^{2d} + ε^{m₁} ε'^{n₁} x^d + 1`, `d = gcd(n, m)`, and an irreducible
polynomial. -/
theorem IsLjunggrenExceptional.exists_eq_mul {n m : ℕ} (hm : 1 ≤ m) (hmn : 2 * m < n)
    {ε ε' : ℤˣ} (h : IsLjunggrenExceptional n m ε ε') :
    ∃ g : ℤ[X], Irreducible g ∧
      (X ^ n + C (ε : ℤ) * X ^ m + C (ε' : ℤ) : ℤ[X]) =
        (X ^ (2 * n.gcd m) +
          C (((ε ^ (m / n.gcd m) * ε' ^ (n / n.gcd m) : ℤˣ) : ℤ)) * X ^ n.gcd m + 1) * g := by
  sorry

#check @Polynomial.IsUnitTrinomial.irreducible_of_coprime'

/-- **The trinomial `xⁿ + x + 1`** (Prasolov, Theorem 2.3.5, p. 63, with `m = 1`):
irreducible exactly when `n = 2` or `n ≢ 2 (mod 3)`. -/
theorem irreducible_X_pow_add_X_add_one_iff (n : ℕ) :
    Irreducible (X ^ n + X + 1 : ℤ[X]) ↔ n = 2 ∨ n % 3 ≠ 2 := by
  sorry

#check @Polynomial.X_pow_sub_X_sub_one_irreducible_rat

/-! ## Layer 5: integer-valued polynomials and rational functions -/

namespace Polynomial

/-- **The fixed divisor of a primitive polynomial divides `(deg f)!`** (from Pólya–Szegő,
Part VIII, Problem 86, p. 129). The route uses
`TauCeti.factorial_smul_ringChoose_X_eq_descPochhammer`
(`TauCeti/RingTheory/Polynomial/BinomialBasis.lean`). -/
theorem IsPrimitive.dvd_factorial_of_forall_dvd_eval {f : ℤ[X]} (hf : f.IsPrimitive) {d : ℤ}
    (hd : ∀ n : ℤ, d ∣ f.eval n) : d ∣ (f.natDegree.factorial : ℤ) := by
  sorry

end Polynomial

#check @fwdDiff_iter_eq_sum_shift

/-- **Rational functions with infinitely many integer values** (Pólya–Szegő, Part VIII,
Problem 93, p. 130): a rational function over `ℚ` taking integer values at infinitely many
integers is a polynomial. `RatFunc.eval` is `0` at a pole; the poles are finitely many. -/
theorem exists_eq_algebraMap_of_infinite {φ : RatFunc ℚ}
    (hφ : {n : ℤ | ∃ m : ℤ, φ.eval (RingHom.id ℚ) (n : ℚ) = m}.Infinite) :
    ∃ f : ℚ[X], φ = algebraMap ℚ[X] (RatFunc ℚ) f := by
  sorry

/-! ## Layer 6: prime divisors of polynomial values -/

/-- The prime divisors of `f ∈ ℚ[X]`: the primes dividing some nonzero integer value of `f` at an
integer. -/
def primeDivisors (f : ℚ[X]) : Set ℕ :=
  {p | p.Prime ∧ ∃ n z : ℤ, f.eval (n : ℚ) = z ∧ z ≠ 0 ∧ (p : ℤ) ∣ z}

/-- The prime divisors of a nonzero integer polynomial are the primes modulo which it has a
root. -/
theorem mem_primeDivisors_map_iff {f : ℤ[X]} (hf : f ≠ 0) {p : ℕ} :
    p ∈ primeDivisors (f.map (Int.castRingHom ℚ)) ↔
      p.Prime ∧ ∃ a : ZMod p, (f.map (Int.castRingHom (ZMod p))).IsRoot a := by
  sorry

/-- **Common prime divisors** (Prasolov, Theorem 5.1.6, p. 190, in the form its proof gives):
finitely many nonconstant integer-valued polynomials have infinitely many common prime
divisors. -/
theorem infinite_setOf_forall_mem_primeDivisors {ι : Type*} (s : Finset ι) (f : ι → ℚ[X])
    (hf : ∀ i ∈ s, ∀ n : ℤ, ∃ m : ℤ, (f i).eval (n : ℚ) = m)
    (hdeg : ∀ i ∈ s, 0 < (f i).natDegree) :
    {p : ℕ | p.Prime ∧ ∀ i ∈ s, p ∈ primeDivisors (f i)}.Infinite := by
  sorry

#check @Field.exists_primitive_element

/-- **Schur's theorem** (Pólya–Szegő, Part VIII, Problem 108, p. 131; Prasolov, Theorem 5.1.6,
p. 190): a nonconstant integer-valued polynomial has infinitely many prime divisors. Derived: it
is the case of one polynomial of `infinite_setOf_forall_mem_primeDivisors`. -/
theorem infinite_primeDivisors {f : ℚ[X]} (hf : ∀ n : ℤ, ∃ m : ℤ, f.eval (n : ℚ) = m)
    (hdeg : 0 < f.natDegree) : (primeDivisors f).Infinite := by
  refine (infinite_setOf_forall_mem_primeDivisors {()} (fun _ ↦ f) (fun _ _ ↦ hf)
    (fun _ _ ↦ hdeg)).mono ?_
  intro p hp
  exact hp.2 () (Finset.mem_singleton_self ())

/-- **A rational root** (Pólya–Szegő, Part VIII, Problem 101, p. 131): a nonzero integer-valued
polynomial with a rational root has all but finitely many primes as prime divisors. -/
theorem finite_setOf_not_mem_primeDivisors {f : ℚ[X]} (hf : ∀ n : ℤ, ∃ m : ℤ, f.eval (n : ℚ) = m)
    (hf0 : f ≠ 0) {r : ℚ} (hr : f.IsRoot r) :
    {p : ℕ | p.Prime ∧ p ∉ primeDivisors f}.Finite := by
  sorry

/-- **Schur's example** (Pólya–Szegő, Part VIII, Problem 102, p. 131): every prime is a prime
divisor of `(x² - 2)(x² - 3)(x² - 6)`. -/
theorem mem_primeDivisors_X_sq_sub_two_mul {p : ℕ} (hp : p.Prime) :
    p ∈ primeDivisors ((X ^ 2 - 2) * (X ^ 2 - 3) * (X ^ 2 - 6) : ℚ[X]) := by
  sorry

/-- **Jordan's lemma**: a group acting transitively on a finite set with more than one element
has an element without fixed points. -/
theorem exists_forall_smul_ne {G α : Type*} [Group G] [MulAction G α] [Finite α]
    [MulAction.IsPretransitive G α] (hα : 1 < Nat.card α) : ∃ g : G, ∀ a : α, g • a ≠ a := by
  sorry

#check @MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group

/-- **Primes without a root, over a number field** (Pólya–Szegő, Part VIII, Problem 100, p. 131,
for degree two over `ℚ`): a monic integral polynomial of degree at least two, irreducible over
`K`, has no root modulo infinitely many primes of `𝓞 K`. The route uses Chebotarev's theorem
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`
(`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`). -/
theorem infinite_setOf_forall_eval_notMem {K : Type*} [Field K] [NumberField K]
    {f : (NumberField.RingOfIntegers K)[X]} (hf : f.Monic)
    (hirr : Irreducible (f.map (algebraMap (NumberField.RingOfIntegers K) K)))
    (hdeg : 1 < f.natDegree) :
    {𝔭 : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K) |
      ∀ w, f.eval w ∉ 𝔭.asIdeal}.Infinite := by
  sorry

/-- **Primes that are not prime divisors** (Pólya–Szegő, Part VIII, Problem 100, p. 131): an
integer polynomial of degree at least two, irreducible over `ℚ`, has infinitely many primes
that are not prime divisors. -/
theorem infinite_setOf_not_mem_primeDivisors {f : ℤ[X]}
    (hirr : Irreducible (f.map (Int.castRingHom ℚ))) (hdeg : 2 ≤ f.natDegree) :
    {p : ℕ | p.Prime ∧ p ∉ primeDivisors (f.map (Int.castRingHom ℚ))}.Infinite := by
  sorry

/-! ## Layer 7: Hilbert's irreducibility theorem on an arithmetic progression -/

namespace MvPolynomial

open _root_.MvPolynomial

variable {R ι κ : Type*} [CommSemiring R]

/-- Specialization of the parameters: the variables `inl i` are sent to `t i`, the variables
`inr k` are kept. -/
def specialize (t : ι → R) : MvPolynomial (ι ⊕ κ) R →ₐ[R] MvPolynomial κ R :=
  aeval (Sum.elim (fun i ↦ C (t i)) X)

/-- Specialization sends a parameter to its value. -/
@[simp]
theorem specialize_X_inl (t : ι → R) (i : ι) :
    specialize (κ := κ) t (X (Sum.inl i)) = _root_.MvPolynomial.C (t i) := by
  simp [specialize]

/-- Specialization keeps the variables. -/
@[simp]
theorem specialize_X_inr (t : ι → R) (k : κ) :
    specialize t (X (Sum.inr k) : MvPolynomial (ι ⊕ κ) R) = X k := by
  simp [specialize]

end MvPolynomial

namespace Polynomial

/-- **The resolvent reduction** (Schinzel, §1.9, Lemma 2, p. 77, with §1.8, Theorem 15, p. 71):
for a monic `F ∈ A[x]` irreducible over the fraction field of a domain `A` of characteristic
zero, there is a monic `R ∈ A[y]` without a root in the fraction field such that every
specialization of `F` to a field is irreducible when the specialization of `R` has no root
there. -/
theorem exists_monic_resolvent {A : Type u} [CommRing A] [IsDomain A] [CharZero A] {F : A[X]}
    (hF : F.Monic) (hirr : Irreducible (F.map (algebraMap A (FractionRing A)))) :
    ∃ R : A[X], R.Monic ∧
      (∀ z : FractionRing A, ¬ (R.map (algebraMap A (FractionRing A))).IsRoot z) ∧
      ∀ (L : Type v) [Field L] (φ : A →+* L), (∀ z : L, ¬ (R.map φ).IsRoot z) →
        Irreducible (F.map φ) := by
  sorry

/-- **Integral irreducible specialization**: over a number field `K`, an irreducible
`H ∈ K[t₁, …, t_r][y]`, monic in `y`, has an irreducible specialization `H(t₀, y)` at some
`t₀ ∈ ℤ^r`. -/
theorem exists_irreducible_map_eval {K : Type*} [Field K] [NumberField K] {r : ℕ}
    {H : Polynomial (MvPolynomial (Fin r) K)} (hH : H.Monic) (hirr : Irreducible H) :
    ∃ t₀ : Fin r → ℤ, Irreducible (H.map (MvPolynomial.eval fun i ↦ (t₀ i : K))) := by
  sorry

/-- **Schinzel's Lemma 2** (Schinzel, §4.4, Lemma 2, p. 299; route differs): an irreducible
`H ∈ K[t₁, …, t_r][y]`, monic of degree greater than one in `y`, has no root in `K` after
specialization at every integer point of some residue class modulo a prime not dividing `N`. -/
theorem exists_prime_forall_not_isRoot_map_eval {K : Type*} [Field K] [NumberField K] {r : ℕ}
    {H : Polynomial (MvPolynomial (Fin r) K)} (hH : H.Monic) (hirr : Irreducible H)
    (hdeg : 1 < H.natDegree) {N : ℕ} (hN : N ≠ 0) :
    ∃ p : ℕ, p.Prime ∧ ¬ p ∣ N ∧ ∃ b : Fin r → ℤ, ∀ t : Fin r → ℤ,
      (∀ i, t i ≡ b i [ZMOD p]) →
        ∀ z : K, ¬ (H.map (MvPolynomial.eval fun i ↦ (t i : K))).IsRoot z := by
  sorry

end Polynomial

#check @MvPolynomial.esymmAlgEquiv
#check @MvPolynomial.schwartz_zippel_totalDegree
#check @Field.finite_intermediateField_of_exists_primitive_element

namespace MvPolynomial

open _root_.MvPolynomial

variable {R ι κ : Type*} [CommSemiring R]

/-- **Hilbert's irreducibility theorem on an arithmetic progression** (Schinzel, §4.4,
Theorem 46, p. 298): over a number field `K`, for irreducible `F₁, …, F_h` in the parameters
`t₁, …, t_r` and the variables `x₁, …, x_s`, each involving some `xₖ`, and a nonzero `F₀` in the
parameters, there is a progression `t ≡ b (mod a)` in `ℤ^r` on which `F₀` does not vanish and
every specialization is irreducible. The reduction of several variables to one uses
`Finsupp.exists_injOn_weight` and `MvPolynomial.coeff_aeval_X_pow_weight`
(`TauCeti/RingTheory/MvPolynomial/Kronecker.lean`). -/
theorem exists_forall_irreducible_specialize {K : Type*} [Field K] [NumberField K]
    {r s h : ℕ} (F : Fin h → MvPolynomial (Fin r ⊕ Fin s) K) (hF : ∀ j, Irreducible (F j))
    (hFx : ∀ j, F j ∉ Set.range (rename (Sum.inl : Fin r → Fin r ⊕ Fin s)))
    (F₀ : MvPolynomial (Fin r) K) (hF₀ : F₀ ≠ 0) :
    ∃ a : ℕ, 1 ≤ a ∧ ∃ b : Fin r → ℤ, ∀ t : Fin r → ℤ, (∀ i, t i ≡ b i [ZMOD a]) →
      eval (fun i ↦ (t i : K)) F₀ ≠ 0 ∧
        ∀ j, Irreducible (specialize (fun i ↦ (t i : K)) (F j)) := by
  sorry

end MvPolynomial

/-- **Hilbert's irreducibility theorem, one parameter** (Prasolov, Theorem 2.4.1, p. 65, there
over `ℚ` with rational `t₀`): over a number field, an irreducible `F ∈ K[t][x]` of positive
degree in `x` has an irreducible specialization `F(t₀, x)` at infinitely many integers `t₀`. -/
theorem infinite_setOf_irreducible_map_eval {K : Type*} [Field K] [NumberField K]
    {F : K[X][X]} (hF : Irreducible F) (hdeg : 0 < F.natDegree) :
    {t₀ : ℤ | Irreducible (F.map (evalRingHom (t₀ : K)))}.Infinite := by
  sorry

end TauCetiRoadmap.IrreducibilityCriteriaAndPrimeDivisors
