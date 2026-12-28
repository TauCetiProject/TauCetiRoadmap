import Mathlib
import TauCeti.RingTheory.Polynomial.Cyclotomic.Computable

/-!
# Cyclotomic polynomials and the Mahler measure: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the rule `Φ₂ₙ(x) = Φₙ(-x)`
(`Polynomial.cyclotomic_two_mul_of_odd`); the discriminant of `Φₙ` as a field discriminant
(`Polynomial.discr_cyclotomic_eq_numberField_discr`) and the sign of resultants
(`Polynomial.resultant_cyclotomic_nonneg`); Migotti's theorem `Polynomial.coeff_cyclotomic_mul_mem`
and its extension `Polynomial.coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two`; the theorems
of Schur and Suzuki (`Polynomial.exists_primes_schur`,
`Polynomial.coeff_cyclotomic_prod_mul_one_sub_X`, `Polynomial.coeff_cyclotomic_prod_of_isGreatest`,
`Polynomial.exists_coeff_cyclotomic_eq`); the integer polynomials of Mahler measure one
(`Polynomial.mahlerMeasure_eq_one_iff`) and the characterization of `2 cos(rπ)`
(`Polynomial.exists_eq_two_mul_cos_of_forall_aroots`,
`Polynomial.forall_aroots_minpoly_two_mul_cos`); and, for the Mahler measure in several
variables, convergence (`MvPolynomial.volume_setOf_eval_torusPoint_eq_zero`,
`MvPolynomial.integrableOn_log_norm_eval_torusPoint`), the iterated formula
`MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure`, the leading-coefficient bound
`MvPolynomial.logMahlerMeasure_leadingCoeff_le`, additivity
`MvPolynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`, the comparison with one variable
`MvPolynomial.logMahlerMeasure_eq_polynomial`, the changes of variables
`MvPolynomial.logMahlerMeasure_rename` and `MvPolynomial.logMahlerMeasure_bind₁_X_pow`,
the bound `MvPolynomial.one_le_mahlerMeasure_map_int` and the coefficient bounds
`MvPolynomial.norm_coeff_le_prod_choose_mul_mahlerMeasure`,
`MvPolynomial.mahlerMeasure_le_sum_norm_coeff_le` and
`MvPolynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`.

Thirteen further statements are not targets. Eight are proved here, without `sorry`. Five of the
eight are short compositions of supplier lemmas: `Polynomial.cyclotomic_mul_mul_X_pow_sub_one`,
`Polynomial.coeff_cyclotomic_105` (a kernel computation),
`Polynomial.mahlerMeasure_map_prod_cyclotomic`,
`Polynomial.norm_eq_one_of_mem_aroots_of_norm_le_one` and `MvPolynomial.torusPoint_eq_torusMap`.
The other three unfold the definitions of 6.1 and are closed by `rfl` or one `simp`; they are
kept as sanity checks of the definitions and as rewriting API: `MvPolynomial.torusPoint_apply`,
`MvPolynomial.mahlerMeasure_of_ne_zero` and `MvPolynomial.mahlerMeasure_zero`. Five are derived
here from admitted headlines, on which their proofs depend: `Polynomial.discr_cyclotomic` and
`Polynomial.discr_cyclotomic_mul_prod_primeFactors` (from
`Polynomial.discr_cyclotomic_eq_numberField_discr`), `Polynomial.coeff_cyclotomic_mem_of_lt_105`
(from `Polynomial.coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two`),
`Polynomial.exists_lt_abs_coeff_cyclotomic` (from `Polynomial.exists_coeff_cyclotomic_eq`) and
`MvPolynomial.mahlerMeasure_mul` (from
`MvPolynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`).

Kronecker's theorem for polynomials, that a monic integer polynomial with all its complex roots on
the unit circle is a product of cyclotomic polynomials, is owned by CurvesOverFiniteFields 1.1 and
is consumed in 5.1; it has no statement here.

The README's other targets are stated there in prose, each because it is a short step from a
Lean-named statement or from a supplier: the signed resultant of two cyclotomic polynomials (2.2
with the absolute value owned by HabiroCyclotomicCompletions 4.1); the least `n` with a
coefficient of `Φₙ` outside `{-1, 0, 1}` (3.3 and 3.4 together); Kronecker's theorem for roots in
the closed unit disc (CurvesOverFiniteFields 1.1 with
`Polynomial.norm_eq_one_of_mem_aroots_of_norm_le_one`); the two-sided characterization of
`2 cos(rπ)` (5.3 and 5.4 together); and the bound of the Mahler measure by the height (6.5 with
the count of monomials).

Conventions. `Φₙ` is Mathlib's `Polynomial.cyclotomic n R`, with `Φ₀ = 1`. The discriminant is
Mathlib's `Polynomial.discr` and the resultant Mathlib's `Polynomial.resultant`. The Mahler
measure of `f ∈ ℤ[X]` is Mathlib's `Polynomial.mahlerMeasure` of its image in `ℂ[X]`, with
`M(0) = 0`; its logarithm `Polynomial.logMahlerMeasure` is the circle average
`Real.circleAverage` of `log ‖f‖`. In several variables the torus point of `t : σ → ℝ` has
coordinates `e^{2πi tᵢ}`, the logarithmic Mahler measure is the integral of `log ‖P‖` over the
cube `[0,1]^σ`, with the junk value `log 0 = 0` of Mathlib, and the Mahler measure is its
exponential for `P ≠ 0` and `0` for `P = 0`. The definitions carry no `sorry`.

Supplier lemmas of Mathlib that a route uses and that occur in no statement or proof here are
checked by `#check` next to the statements that use them. Supplier declarations of Tau Ceti that
occur in no statement or proof are named, with their files, in the docstrings of the statements
that use them.

The declarations live in the namespace `TauCetiRoadmap.CyclotomicPolynomialsAndMahlerMeasure`; in
Tau Ceti they belong to the namespace `TauCeti`. Seven names of this file differ from pinned names
only in the prefix. `Polynomial.mahlerMeasure_eq_one_iff` (integer polynomials) is distinct from
Tau Ceti's `TauCeti.mahlerMeasure_eq_one_iff` (algebraic numbers). `MvPolynomial.logMahlerMeasure`,
`MvPolynomial.mahlerMeasure`, `MvPolynomial.mahlerMeasure_zero`, `MvPolynomial.mahlerMeasure_mul`,
`MvPolynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure` and
`MvPolynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff` (several variables) are distinct from
Mathlib's `Polynomial.` declarations of the same names (one variable), and the second and third
also from Tau Ceti's `TauCeti.mahlerMeasure` and `TauCeti.mahlerMeasure_zero` (algebraic numbers):
`TauCeti.mahlerMeasure_zero` gives the value `1` at the algebraic number `0`, while
`MvPolynomial.mahlerMeasure_zero` gives the value `0` at the zero polynomial.
-/

noncomputable section

open Polynomial MeasureTheory

namespace TauCetiRoadmap.CyclotomicPolynomialsAndMahlerMeasure

/-! ## Layer 1: change of index -/

namespace Polynomial

-- Route tools of 1.1: the roots of `Φₙ` over a domain, its degree, and `p(-x)` twice.
#check @Polynomial.cyclotomic.roots_eq_primitiveRoots_val
#check @Polynomial.natDegree_cyclotomic
#check @Polynomial.comp_neg_X_comp_neg_X

/-- 1.1: **the rule `Φ₂ₙ(x) = Φₙ(-x)`** (Prasolov, Theorem 3.3.1, p. 90; Stewart,
Exercise 21.9, p. 264): for odd `n > 1`, over every commutative ring. -/
theorem cyclotomic_two_mul_of_odd {n : ℕ} (hn : Odd n) (h1 : 1 < n) (R : Type*) [CommRing R] :
    cyclotomic (2 * n) R = (cyclotomic n R).comp (-X) := by
  sorry

/-! ## Layer 2: discriminants and resultants -/

-- Route tools of 2.1: `ℤ[ζₙ]` is the ring of integers, its integral power basis, the minimal
-- polynomial of `ζₙ`, and the rank of the ring of integers.
#check @IsCyclotomicExtension.Rat.isIntegralClosure_adjoin_singleton
#check @IsPrimitiveRoot.integralPowerBasis
#check @IsPrimitiveRoot.minpoly_eq_cyclotomic_of_irreducible
#check @Polynomial.cyclotomic.irreducible_rat
#check @NumberField.RingOfIntegers.rank

/-- 2.1: **polynomial and field discriminant**: the discriminant of `Φₙ` over `ℤ` is the absolute
discriminant of the `n`-th cyclotomic field. The route uses Tau Ceti's
`Algebra.discr_powerBasis_eq_minpoly_discr`
(`TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`). -/
theorem discr_cyclotomic_eq_numberField_discr (n : ℕ) [NeZero n] (K : Type*) [Field K]
    [NumberField K] [IsCyclotomicExtension {n} ℚ K] :
    (cyclotomic n ℤ).discr = NumberField.discr K := by
  sorry

/-- 2.1: **discriminant of `Φₙ`** (Prasolov, §3.3.5, p. 94): for every `n`,
`Disc(Φₙ) = (-1)^{φ(n)/2} n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p-1)}`, an exact quotient of natural
numbers. Derived from `discr_cyclotomic_eq_numberField_discr` with Mathlib's
`IsCyclotomicExtension.Rat.discr`. -/
theorem discr_cyclotomic (n : ℕ) :
    (cyclotomic n ℤ).discr = (-1) ^ (n.totient / 2) *
      ((n ^ n.totient / ∏ p ∈ n.primeFactors, p ^ (n.totient / (p - 1)) : ℕ) : ℤ) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [cyclotomic_zero, ← C_1, discr_C]
    simp
  have : NeZero n := ⟨hn.ne'⟩
  have : NeZero ((n : ℕ) : ℚ) := ⟨by exact_mod_cast hn.ne'⟩
  have : @IsCyclotomicExtension {n} ℚ (CyclotomicField n ℚ) _ _ DivisionRing.toRatAlgebra := by
    convert CyclotomicField.isCyclotomicExtension n ℚ
    exact Subsingleton.elim _ _
  rw [discr_cyclotomic_eq_numberField_discr n (CyclotomicField n ℚ),
    IsCyclotomicExtension.Rat.discr n]
  push_cast
  rfl

/-- 2.1: **discriminant of `Φₙ`, cleared form** (Prasolov, §3.3.5, p. 94): for every `n`,
`Disc(Φₙ) · ∏_{p ∣ n} p^{φ(n)/(p-1)} = (-1)^{φ(n)/2} n^{φ(n)}`. Derived from `discr_cyclotomic`. -/
theorem discr_cyclotomic_mul_prod_primeFactors (n : ℕ) :
    (cyclotomic n ℤ).discr * ∏ p ∈ n.primeFactors, (p : ℤ) ^ (n.totient / (p - 1)) =
      (-1) ^ (n.totient / 2) * (n : ℤ) ^ n.totient := by
  have hd : ∏ p ∈ n.primeFactors, p ^ (n.totient / (p - 1)) ∣ n ^ n.totient := by
    calc ∏ p ∈ n.primeFactors, p ^ (n.totient / (p - 1))
        ∣ ∏ p ∈ n.primeFactors, p ^ n.totient :=
          Finset.prod_dvd_prod_of_dvd _ _ fun p _ ↦ pow_dvd_pow p (Nat.div_le_self _ _)
      _ = (∏ p ∈ n.primeFactors, p) ^ n.totient := Finset.prod_pow _ _ _
      _ ∣ n ^ n.totient := pow_dvd_pow_of_dvd (Nat.prod_primeFactors_dvd n) _
  rw [discr_cyclotomic, mul_assoc]
  congr 1
  exact_mod_cast Nat.div_mul_cancel hd

-- Route tool of 2.2: the resultant as a product over the roots of the first polynomial.
#check @Polynomial.resultant_eq_prod_eval

/-- 2.2: **sign of resultants with `Φₙ`** (Prasolov, §3.3.6, p. 95, for `g = Φₘ`): for `n ≥ 3`
and every `g ∈ ℤ[X]`, `Res(Φₙ, g) ≥ 0`. -/
theorem resultant_cyclotomic_nonneg {n : ℕ} (hn : 2 < n) (g : ℤ[X]) :
    0 ≤ resultant (cyclotomic n ℤ) g := by
  sorry

/-! ## Layer 3: Migotti's theorem and the small cyclotomic polynomials -/

/-- 3.1: **the product formula for `Φ_{pq}`** (Stewart, Exercise 21.10, p. 264): for distinct
primes `p, q`, `Φ_{pq} (x^p - 1)(x^q - 1) = (x^{pq} - 1)(x - 1)` over every commutative ring.
Proved from Mathlib's `Polynomial.cyclotomic_expand_eq_cyclotomic_mul` and
`Polynomial.cyclotomic_prime_mul_X_sub_one`. -/
theorem cyclotomic_mul_mul_X_pow_sub_one {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (R : Type*) [CommRing R] :
    cyclotomic (p * q) R * ((X ^ p - 1) * (X ^ q - 1)) = (X ^ (p * q) - 1) * (X - 1) := by
  have : Fact p.Prime := ⟨hp⟩
  have hqp : ¬ q ∣ p := fun h ↦ hpq ((Nat.prime_dvd_prime_iff_eq hq hp).mp h).symm
  have h1 := cyclotomic_expand_eq_cyclotomic_mul hq hqp R
  have h2 := congrArg (expand R q) (cyclotomic_prime_mul_X_sub_one R p)
  simp only [map_mul, map_sub, map_one, map_pow, expand_X, h1] at h2
  have h3 := cyclotomic_prime_mul_X_sub_one R p
  rw [← pow_mul, mul_comm q p] at h2
  linear_combination (X - 1) * h2 - (cyclotomic (p * q) R * (X ^ q - 1)) * h3

/-- 3.1: **Migotti's theorem** (Stewart, Exercise 21.10, p. 264): for distinct primes `p, q`,
every coefficient of `Φ_{pq}` lies in `{-1, 0, 1}`. -/
theorem coeff_cyclotomic_mul_mem {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (i : ℕ) : (cyclotomic (p * q) ℤ).coeff i ∈ ({-1, 0, 1} : Set ℤ) := by
  sorry

-- Route tool of 3.2: `Φ_{mp}(x) = Φₘ(x^p)` for a prime `p ∣ m`, the step of the radical rule.
#check @Polynomial.cyclotomic_expand_eq_cyclotomic

/-- 3.2: **at most two odd prime factors** (Stewart, Exercises 21.9–21.11, p. 264): if `n` has
at most two odd prime factors, every coefficient of `Φₙ` lies in `{-1, 0, 1}`. -/
theorem coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two {n : ℕ}
    (hn : {p ∈ n.primeFactors | Odd p}.card ≤ 2) (i : ℕ) :
    (cyclotomic n ℤ).coeff i ∈ ({-1, 0, 1} : Set ℤ) := by
  sorry

/-- 3.3: **the cyclotomic polynomials below `105`** (Stewart, Exercise 21.12, p. 264): for
`n < 105` every coefficient of `Φₙ` lies in `{-1, 0, 1}`. Derived from
`coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two`: every `n < 105` has at most two odd prime
factors. -/
theorem coeff_cyclotomic_mem_of_lt_105 {n : ℕ} (hn : n < 105) (i : ℕ) :
    (cyclotomic n ℤ).coeff i ∈ ({-1, 0, 1} : Set ℤ) := by
  have h : ∀ m : ℕ, m < 105 → {p ∈ m.primeFactors | Odd p}.card ≤ 2 := by decide +kernel
  exact coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two (h n hn) i

/-- 3.4: **the coefficients of `Φ₁₀₅`** (Lang, p. 281): the coefficients of `x⁷` and `x⁴¹` are
`-2`, and every other coefficient lies in `{-1, 0, 1}`. Proved by evaluating in the kernel Tau
Ceti's coefficient list `TauCeti.cyclotomicCoeffs`, which is the list of coefficients of `Φₙ` by
`TauCeti.ofCoeffList_reverse_cyclotomicCoeffs`
(`TauCeti/RingTheory/Polynomial/Cyclotomic/Computable.lean`) and Mathlib's
`Polynomial.coeff_ofCoeffList`. -/
theorem coeff_cyclotomic_105 :
    (cyclotomic 105 ℤ).coeff 7 = -2 ∧ (cyclotomic 105 ℤ).coeff 41 = -2 ∧
      ∀ i, i ≠ 7 → i ≠ 41 → (cyclotomic 105 ℤ).coeff i ∈ ({-1, 0, 1} : Set ℤ) := by
  have hl : TauCeti.cyclotomicCoeffs 105 =
      [1, 1, 1, 0, 0, -1, -1, -2, -1, -1, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, -1, 0, -1, 0, -1, 0, -1,
        0, -1, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, -1, -1, -2, -1, -1, 0, 0, 1, 1, 1] := by
    decide +kernel
  have hc (i : ℕ) :
      (cyclotomic 105 ℤ).coeff i = (TauCeti.cyclotomicCoeffs 105).reverse.getD i 0 := by
    rw [← TauCeti.ofCoeffList_reverse_cyclotomicCoeffs, coeff_ofCoeffList]
  have key : ∀ i < 49, i ≠ 7 → i ≠ 41 → (TauCeti.cyclotomicCoeffs 105).reverse.getD i 0 = -1 ∨
      (TauCeti.cyclotomicCoeffs 105).reverse.getD i 0 = 0 ∨
      (TauCeti.cyclotomicCoeffs 105).reverse.getD i 0 = 1 := by
    rw [hl]
    decide +kernel
  simp only [hc, Set.mem_insert_iff, Set.mem_singleton_iff]
  refine ⟨by rw [hl]; decide, by rw [hl]; decide, fun i h7 h41 ↦ ?_⟩
  rcases lt_or_ge i 49 with hi | hi
  · exact key i hi h7 h41
  · exact Or.inr (Or.inl (List.getD_eq_default _ _ (by simpa [hl] using hi)))

/-! ## Layer 4: the theorems of Schur and Suzuki -/

-- Route tool of 4.1: Chebyshev's lower bound for the prime-counting function.
#check @Chebyshev.pi_ge

/-- 4.1: **primes for Schur's theorem** (Prasolov, §3.3.7, Lemma, p. 96): for every `t` there is
a set of `t` primes in which the sum of any two distinct elements exceeds every element. -/
theorem exists_primes_schur (t : ℕ) :
    ∃ s : Finset ℕ, s.card = t ∧ (∀ p ∈ s, p.Prime) ∧
      ∀ p ∈ s, ∀ q ∈ s, ∀ r ∈ s, p ≠ q → r < p + q := by
  sorry

-- Route tool of 4.2: the Möbius product formula for `Φₙ`.
#check @Polynomial.cyclotomic_eq_prod_X_pow_sub_one_pow_moebius

/-- 4.2: **truncation of `Φ_{p₁⋯p_t}`** (Bourbaki, Chapter V, §11, Exercise 19(b), p. A.V.165;
Prasolov, §3.3.7, p. 97): if `s` is a set of an odd number of primes and the sum of any two
distinct elements of `s` exceeds `M`, then `Φ_{∏ s} · (1 - x) ≡ 1 - ∑_{p ∈ s} x^p` modulo
`x^{M+1}`. -/
theorem coeff_cyclotomic_prod_mul_one_sub_X {s : Finset ℕ} {M : ℕ} (hs : ∀ p ∈ s, p.Prime)
    (hodd : Odd s.card) (hsum : ∀ p ∈ s, ∀ q ∈ s, p ≠ q → M < p + q) {k : ℕ} (hk : k ≤ M) :
    (cyclotomic (∏ p ∈ s, p) ℤ * (1 - X)).coeff k = (1 - ∑ p ∈ s, X ^ p : ℤ[X]).coeff k := by
  sorry

/-- 4.3: **Schur's theorem** (Bourbaki, Chapter V, §11, Exercise 19(b), p. A.V.165, for `x^M`;
Prasolov, §3.3.7, pp. 96–97): if `s` is a set of `t` primes, `t` odd, with largest element `M`
and the sum of any two distinct elements exceeding `M`, then the coefficients of `x^M` and
`x^{M-2}` in `Φ_{∏ s}` are `1 - t` and `2 - t`. -/
theorem coeff_cyclotomic_prod_of_isGreatest {s : Finset ℕ} {M : ℕ} (hs : ∀ p ∈ s, p.Prime)
    (hodd : Odd s.card) (hM : IsGreatest (s : Set ℕ) M)
    (hsum : ∀ p ∈ s, ∀ q ∈ s, p ≠ q → M < p + q) :
    (cyclotomic (∏ p ∈ s, p) ℤ).coeff M = 1 - s.card ∧
      (cyclotomic (∏ p ∈ s, p) ℤ).coeff (M - 2) = 2 - s.card := by
  sorry

/-- 4.4: **Suzuki's theorem** (Prasolov, §3.3.7, pp. 96–97): every integer is a coefficient of
some `Φₙ`, `n ≥ 1`, at an index not exceeding its degree. -/
theorem exists_coeff_cyclotomic_eq (z : ℤ) :
    ∃ n i : ℕ, 0 < n ∧ i ≤ (cyclotomic n ℤ).natDegree ∧ (cyclotomic n ℤ).coeff i = z := by
  sorry

/-- 4.4: **unbounded coefficients**: for every bound `B` some `Φₙ`, `n ≥ 1`, has a coefficient of
absolute value greater than `B`. Derived from `exists_coeff_cyclotomic_eq`. -/
theorem exists_lt_abs_coeff_cyclotomic (B : ℤ) :
    ∃ n i : ℕ, 0 < n ∧ B < |(cyclotomic n ℤ).coeff i| := by
  obtain ⟨n, i, hn, -, h⟩ := exists_coeff_cyclotomic_eq (|B| + 1)
  refine ⟨n, i, hn, ?_⟩
  rw [h, abs_of_nonneg (by positivity)]
  have := le_abs_self B
  omega

/-! ## Layer 5: consequences of Kronecker's theorem -/

/-- 5.1: the Mahler measure of a product of cyclotomic polynomials is `1`. Proved from Mathlib's
`Polynomial.prod_mahlerMeasure_eq_mahlerMeasure_prod` and
`Polynomial.cyclotomic_mahlerMeasure_eq_one`. -/
theorem mahlerMeasure_map_prod_cyclotomic (s : Multiset ℕ) :
    ((s.map fun n ↦ cyclotomic n ℤ).prod.map (Int.castRingHom ℂ)).mahlerMeasure = 1 := by
  rw [Polynomial.map_multiset_prod, prod_mahlerMeasure_eq_mahlerMeasure_prod,
    Multiset.map_map, Multiset.map_map]
  refine Multiset.prod_eq_one fun x hx ↦ ?_
  obtain ⟨n, -, rfl⟩ := Multiset.mem_map.mp hx
  simpa [algebraMap_int_eq] using cyclotomic_mahlerMeasure_eq_one (R := ℤ) n

/-- 5.1: a monic integer polynomial with nonzero constant term whose complex roots all lie in the
closed unit disc has them all on the unit circle: the product of the roots is `± f(0)`, by
Mathlib's `Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`. With this, Kronecker's theorem
for polynomials, owned by CurvesOverFiniteFields 1.1, applies to roots in the closed disc. -/
theorem norm_eq_one_of_mem_aroots_of_norm_le_one {f : ℤ[X]} (hf : f.Monic) (h0 : f.coeff 0 ≠ 0)
    (hroots : ∀ z ∈ f.aroots ℂ, ‖z‖ ≤ 1) : ∀ z ∈ f.aroots ℂ, ‖z‖ = 1 := by
  intro z hz
  by_contra hne
  have hlt : ‖z‖ < 1 := lt_of_le_of_ne (hroots z hz) hne
  have hc := (IsAlgClosed.splits (f.map (Int.castRingHom ℂ))).coeff_zero_eq_prod_roots_of_monic
    (hf.map _)
  obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem hz
  have ht' : (f.map (Int.castRingHom ℂ)).roots = z ::ₘ t := ht
  have h1 : (t.map (‖·‖)).prod ≤ 1 := by
    have := Multiset.prod_map_le_prod_map₀ (s := t) (fun w : ℂ ↦ ‖w‖) (fun _ ↦ (1 : ℝ))
      (fun w _ ↦ norm_nonneg w)
      (fun w hw ↦ hroots w (by rw [ht]; exact Multiset.mem_cons_of_mem hw))
    simpa using this
  have h2 : ‖(f.map (Int.castRingHom ℂ)).coeff 0‖ = ‖z‖ * (t.map (‖·‖)).prod := by
    rw [hc, ht', norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Multiset.prod_cons,
      norm_mul]
    congr 1
    exact map_multiset_prod (normHom (α := ℂ)) t
  have h3 : (1 : ℝ) ≤ ‖(f.map (Int.castRingHom ℂ)).coeff 0‖ := by
    rw [coeff_map, eq_intCast, Complex.norm_intCast]
    exact_mod_cast Int.one_le_abs h0
  have h4 : 0 ≤ (t.map (‖·‖)).prod :=
    Multiset.prod_nonneg fun x hx ↦ by
      obtain ⟨w, -, rfl⟩ := Multiset.mem_map.mp hx
      exact norm_nonneg w
  nlinarith [norm_nonneg z]

-- Route tools of 5.2: `|a_d| ≤ M(f)`, `M(f) = |a_d| ∏ max(1, |αᵢ|)`, and the multiplicativity of
-- `M` in one variable.
#check @Polynomial.leadingCoeff_le_mahlerMeasure
#check @Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots
#check @Polynomial.mahlerMeasure_mul

/-- 5.2: **integer polynomials of Mahler measure one** (Brunault–Zudilin, p. 8; Borwein, p. 43):
a polynomial `f ∈ ℤ[X]` has `M(f) = 1` if and only if `f = ± xᵏ ∏ Φₙ`. For the roots of such a
polynomial this is Mathlib's `Polynomial.pow_eq_one_of_mahlerMeasure_eq_one`; for the Mahler
measure `TauCeti.mahlerMeasure` of an algebraic number it is Tau Ceti's
`TauCeti.mahlerMeasure_eq_one_iff` (`TauCeti/NumberTheory/Height/MahlerMeasure.lean`). -/
theorem mahlerMeasure_eq_one_iff {f : ℤ[X]} :
    (f.map (Int.castRingHom ℂ)).mahlerMeasure = 1 ↔
      ∃ (ε : ℤ) (k : ℕ) (s : Multiset ℕ), (ε = 1 ∨ ε = -1) ∧ (∀ n ∈ s, 0 < n) ∧
        f = C ε * X ^ k * (s.map fun n ↦ cyclotomic n ℤ).prod := by
  sorry

/-- 5.3: **Kronecker's theorem for `2 cos(rπ)`** (Prasolov, Theorem 4.5.4(b), p. 175): an
algebraic integer `β ∈ ℂ` whose conjugates are all real and lie in `[-2, 2]` is `2 cos(rπ)` for
some `r ∈ ℚ`. -/
theorem exists_eq_two_mul_cos_of_forall_aroots {β : ℂ} (hβ : IsIntegral ℤ β)
    (h : ∀ z ∈ (minpoly ℤ β).aroots ℂ, z.im = 0 ∧ |z.re| ≤ 2) :
    ∃ r : ℚ, β = ((2 * Real.cos (r * Real.pi) : ℝ) : ℂ) := by
  sorry

-- Route tools of 5.4: integrality of `2 cos(rπ)`, the minimal polynomial over `ℤ` and over `ℚ`,
-- and the complex roots of a minimal polynomial as the images under the embeddings.
#check @Real.isIntegral_two_mul_cos_rat_mul_pi
#check @minpoly.isIntegrallyClosed_eq_field_fractions'
#check @NumberField.Embeddings.range_eval_eq_rootSet_minpoly

/-- 5.4: **the conjugates of `2 cos(rπ)`** (Prasolov, Example, p. 174): for `r ∈ ℚ` every complex
conjugate of `2 cos(rπ)` is real and lies in `[-2, 2]`. -/
theorem forall_aroots_minpoly_two_mul_cos (r : ℚ) :
    ∀ z ∈ (minpoly ℤ ((2 * Real.cos (r * Real.pi) : ℝ) : ℂ)).aroots ℂ,
      z.im = 0 ∧ |z.re| ≤ 2 := by
  sorry

end Polynomial

/-! ## Layer 6: the Mahler measure in several variables -/

namespace MvPolynomial

variable {σ : Type*}

/-- 6.1: the point `(e^{2πi tᵢ})ᵢ` of the unit torus. -/
def torusPoint (t : σ → ℝ) : σ → ℂ :=
  fun i ↦ Complex.exp (2 * Real.pi * Complex.I * t i)

/-- 6.1: unfolding `torusPoint`; a sanity check of the definition, closed by `rfl`. -/
theorem torusPoint_apply (t : σ → ℝ) (i : σ) :
    torusPoint t i = Complex.exp (2 * Real.pi * Complex.I * t i) := rfl

/-- 6.1: for `σ = Fin n`, `torusPoint t` is Mathlib's `torusMap` with centre `0` and radii `1`
at the angles `2π tᵢ`. -/
theorem torusPoint_eq_torusMap {n : ℕ} (t : Fin n → ℝ) :
    torusPoint t = torusMap 0 (fun _ ↦ 1) (fun i ↦ 2 * Real.pi * t i) := by
  ext i
  simp only [torusPoint, torusMap, Pi.zero_apply, zero_add, Complex.ofReal_one, one_mul]
  congr 1
  push_cast
  ring

/-- 6.1: the **logarithmic Mahler measure** `m(P) = ∫_{[0,1]^σ} log ‖P(e^{2πi t})‖ dt` of
`P ∈ ℂ[xᵢ : i ∈ σ]` (Brunault–Zudilin, (3.1), p. 30). -/
def logMahlerMeasure [Fintype σ] (P : MvPolynomial σ ℂ) : ℝ :=
  ∫ t in Set.univ.pi fun _ : σ ↦ Set.Icc (0 : ℝ) 1, Real.log ‖MvPolynomial.eval (torusPoint t) P‖

/-- 6.1: the **Mahler measure** `M(P) = e^{m(P)}` for `P ≠ 0`, and `M(0) = 0` (Brunault–Zudilin,
p. 30). -/
def mahlerMeasure [Fintype σ] (P : MvPolynomial σ ℂ) : ℝ :=
  open scoped Classical in if P ≠ 0 then Real.exp (logMahlerMeasure P) else 0

/-- 6.1: the Mahler measure of a nonzero polynomial is `e^{m(P)}`; a sanity check of the
definition, closed by `simp`. -/
theorem mahlerMeasure_of_ne_zero [Fintype σ] {P : MvPolynomial σ ℂ} (hP : P ≠ 0) :
    mahlerMeasure P = Real.exp (logMahlerMeasure P) := by
  simp [mahlerMeasure, hP]

/-- 6.1: the Mahler measure of the zero polynomial is `0`; a sanity check of the definition,
closed by `simp`. -/
theorem mahlerMeasure_zero [Fintype σ] : mahlerMeasure (0 : MvPolynomial σ ℂ) = 0 := by
  simp [mahlerMeasure]

/-- 6.1: **zeros on the torus**: for `P ≠ 0` the set of `t : σ → ℝ` with `P(e^{2πi t}) = 0` is a
Lebesgue null set. The route uses Tau Ceti's `MvPolynomial.measure_pi_setOfPred_eval_eq_zero`
(`TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.lean`). -/
theorem volume_setOf_eval_torusPoint_eq_zero [Fintype σ] {P : MvPolynomial σ ℂ} (hP : P ≠ 0) :
    volume {t : σ → ℝ | MvPolynomial.eval (torusPoint t) P = 0} = 0 := by
  sorry

-- Route tools of 6.1 and 6.2: continuity of evaluation, splitting off one coordinate of a product
-- measure (over `Fin (n + 1)` and over `Option τ`), integrability and Jensen's formula in one
-- variable, and the theorems of Tonelli and Fubini.
#check @MvPolynomial.continuous_eval
#check @MeasureTheory.measurePreserving_piFinSuccAbove
#check @MeasureTheory.Measure.pi_map_piOptionEquivProd
#check @Polynomial.intervalIntegrable_mahlerMeasure
#check @Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots
#check @MeasureTheory.integrable_prod_iff
#check @MeasureTheory.integral_prod

/-- 6.1: **convergence of the Mahler integral** (Brunault–Zudilin, Proposition 3.1, p. 31): for
every `P`, `t ↦ log ‖P(e^{2πi t})‖` is integrable on `[0,1]^σ`. -/
theorem integrableOn_log_norm_eval_torusPoint [Fintype σ] (P : MvPolynomial σ ℂ) :
    IntegrableOn (fun t : σ → ℝ ↦ Real.log ‖MvPolynomial.eval (torusPoint t) P‖)
      (Set.univ.pi fun _ : σ ↦ Set.Icc (0 : ℝ) 1) := by
  sorry

/-- 6.2: **Jensen's formula in one variable, integrated** (Brunault–Zudilin, p. 31, in the
quasi-monic case): viewing `P ∈ ℂ[x_none, xᵢ : i ∈ τ]` as a polynomial in `x_none` through
`MvPolynomial.optionEquivLeft`, `m(P)` is the integral over `[0,1]^τ` of the one-variable
logarithmic Mahler measure of the specialization at `e^{2πi t}`. -/
theorem logMahlerMeasure_eq_integral_logMahlerMeasure {τ : Type*} [Fintype τ]
    (P : MvPolynomial (Option τ) ℂ) :
    logMahlerMeasure P = ∫ t in Set.univ.pi fun _ : τ ↦ Set.Icc (0 : ℝ) 1,
      ((MvPolynomial.optionEquivLeft ℂ τ P).map
        (MvPolynomial.eval (torusPoint t))).logMahlerMeasure := by
  sorry

/-- 6.2: **the leading coefficient bound** (compare Brunault–Zudilin, (8.5), p. 101, for
irreducible `P`): the logarithmic Mahler measure of the leading coefficient of `P` in `x_none` is
at most `m(P)`. -/
theorem logMahlerMeasure_leadingCoeff_le {τ : Type*} [Fintype τ]
    (P : MvPolynomial (Option τ) ℂ) :
    logMahlerMeasure (MvPolynomial.optionEquivLeft ℂ τ P).leadingCoeff ≤ logMahlerMeasure P := by
  sorry

/-- 6.3: **additivity of `m`** (Brunault–Zudilin, p. 30): `m(PQ) = m(P) + m(Q)` for
`PQ ≠ 0`, that is for `P, Q ≠ 0`. The name and the hypothesis are those of Mathlib's one-variable
`Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`. -/
theorem logMahlerMeasure_mul_eq_add_logMahlerMeasure [Fintype σ] {P Q : MvPolynomial σ ℂ}
    (hPQ : P * Q ≠ 0) :
    logMahlerMeasure (P * Q) = logMahlerMeasure P + logMahlerMeasure Q := by
  sorry

/-- 6.3: **multiplicativity of `M`** (Brunault–Zudilin, p. 30): `M(PQ) = M(P) M(Q)` for all
`P, Q`. Derived from `logMahlerMeasure_mul_eq_add_logMahlerMeasure`. -/
theorem mahlerMeasure_mul [Fintype σ] (P Q : MvPolynomial σ ℂ) :
    mahlerMeasure (P * Q) = mahlerMeasure P * mahlerMeasure Q := by
  rcases eq_or_ne P 0 with rfl | hP
  · simp [mahlerMeasure_zero]
  rcases eq_or_ne Q 0 with rfl | hQ
  · simp [mahlerMeasure_zero]
  rw [mahlerMeasure_of_ne_zero hP, mahlerMeasure_of_ne_zero hQ,
    mahlerMeasure_of_ne_zero (mul_ne_zero hP hQ),
    logMahlerMeasure_mul_eq_add_logMahlerMeasure (mul_ne_zero hP hQ), Real.exp_add]

/-- 6.3: **one variable** (Brunault–Zudilin, p. 30): in one variable, through
`MvPolynomial.uniqueAlgEquiv`, `m` and `M` are Mathlib's one-variable Mahler measures. -/
theorem logMahlerMeasure_eq_polynomial [Fintype σ] [Unique σ] (P : MvPolynomial σ ℂ) :
    logMahlerMeasure P = (MvPolynomial.uniqueAlgEquiv ℂ σ P).logMahlerMeasure ∧
      mahlerMeasure P = (MvPolynomial.uniqueAlgEquiv ℂ σ P).mahlerMeasure := by
  sorry

-- The one-variable statements of Mathlib whose names and forms 6.1 and 6.3 follow.
#check @Polynomial.mahlerMeasure_zero
#check @Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure

-- Route tool of 6.4: a product measure is preserved by a reindexing of the coordinates.
#check @MeasureTheory.volume_measurePreserving_piCongrLeft

/-- 6.4: **renaming variables**: an injective renaming `MvPolynomial.rename` of the variables
does not change `m`. -/
theorem logMahlerMeasure_rename {τ : Type*} [Fintype σ] [Fintype τ] {f : σ → τ}
    (hf : Function.Injective f) (P : MvPolynomial σ ℂ) :
    logMahlerMeasure (MvPolynomial.rename f P) = logMahlerMeasure P := by
  sorry

-- Route tools of 6.4: the substitution `u = a t` in an integral over an interval, and the integral
-- of a periodic function over a period.
#check @intervalIntegral.integral_comp_mul_left
#check @Function.Periodic.intervalIntegral_add_eq

/-- 6.4: **powers of the variables** (Brunault–Zudilin, p. 35): the substitution `xᵢ ↦ xᵢ^{aᵢ}`,
written with `MvPolynomial.bind₁`, with every `aᵢ ≥ 1` does not change `m`. -/
theorem logMahlerMeasure_bind₁_X_pow [Fintype σ] {a : σ → ℕ} (ha : ∀ i, 0 < a i)
    (P : MvPolynomial σ ℂ) :
    logMahlerMeasure (MvPolynomial.bind₁ (fun i ↦ MvPolynomial.X i ^ a i) P) =
      logMahlerMeasure P := by
  sorry

/-- 6.6: **integer polynomials** (Brunault–Zudilin, Exercise 3.3, p. 35): a nonzero polynomial
with integer coefficients has `M(P) ≥ 1`. -/
theorem one_le_mahlerMeasure_map_int [Fintype σ] {P : MvPolynomial σ ℤ} (hP : P ≠ 0) :
    1 ≤ mahlerMeasure (MvPolynomial.map (Int.castRingHom ℂ) P) := by
  sorry

-- Route tools of 6.5: the coefficient bound, the bound by the length and Landau's inequality in
-- one variable, and Jensen's inequality for a concave function.
#check @Polynomial.norm_coeff_le_choose_mul_mahlerMeasure
#check @Polynomial.mahlerMeasure_le_sum_norm_coeff
#check @Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff
#check @ConcaveOn.le_map_integral

/-- 6.5: **coefficient bound** (Brunault–Zudilin, proof of Proposition 3.2, p. 32): the
coefficient of `x^ν` is at most `∏ᵢ (dᵢ choose νᵢ) · M(P)` in absolute value, `dᵢ` the degree
`MvPolynomial.degreeOf` in `xᵢ`. -/
theorem norm_coeff_le_prod_choose_mul_mahlerMeasure [Fintype σ] (P : MvPolynomial σ ℂ)
    (ν : σ →₀ ℕ) :
    ‖P.coeff ν‖ ≤
      (∏ i, ((MvPolynomial.degreeOf i P).choose (ν i) : ℝ)) * mahlerMeasure P := by
  sorry

/-- 6.5: **Mahler's comparison with the length** (Brunault–Zudilin, Proposition 3.2, p. 32):
`M(P) ≤ L(P) ≤ 2^{d₁ + ⋯ + d_k} M(P)`, `L(P)` the sum of the absolute values of the coefficients
and `dᵢ` the degree in `xᵢ`. -/
theorem mahlerMeasure_le_sum_norm_coeff_le [Fintype σ] (P : MvPolynomial σ ℂ) :
    mahlerMeasure P ≤ ∑ ν ∈ P.support, ‖P.coeff ν‖ ∧
      ∑ ν ∈ P.support, ‖P.coeff ν‖ ≤
        2 ^ (∑ i, MvPolynomial.degreeOf i P) * mahlerMeasure P := by
  sorry

/-- 6.5: **Landau's inequality in several variables** (Brunault–Zudilin, Exercise 3.2(c) and its
hint, pp. 32–33): `M(P) ≤ (∑_ν |a_ν|²)^{1/2}`. -/
theorem mahlerMeasure_le_sqrt_sum_sq_norm_coeff [Fintype σ] (P : MvPolynomial σ ℂ) :
    mahlerMeasure P ≤ Real.sqrt (∑ ν ∈ P.support, ‖P.coeff ν‖ ^ 2) := by
  sorry

end MvPolynomial

end TauCetiRoadmap.CyclotomicPolynomialsAndMahlerMeasure
