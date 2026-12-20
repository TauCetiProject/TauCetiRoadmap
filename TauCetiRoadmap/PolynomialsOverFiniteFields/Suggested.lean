import Mathlib
import TauCeti.RingTheory.Polynomial.Monic.Irreducible

/-!
# Polynomials over finite fields: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the theorems of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the density bound
`pow_le_two_mul_mul_ncard_monicIrreduciblesOfDegree` with the uniform asymptotics
`tendsto_mul_ncard_monicIrreduciblesOfDegree_div`, the order of a power `order_pow`, the count by
order `natDegree_mul_ncard_order_eq`, the characterizations of primitive polynomials
`isPrimitivePolynomial_iff_order_eq` and `isPrimitivePolynomial_iff_orderOf_coeff_zero`, Hermite's
criterion `isPermutationPolynomial_iff_hermite`, the Dickson criterion
`isPermutationPolynomial_dickson_iff`, the common multiplicity of the roots of a `q`-polynomial
`IsLinearized.rootMultiplicity_eq_natTrailingDegree`, Warning's second theorem
`MvPolynomial.card_pow_le_card_solutions` and the order of the Galois group `natCard_gal_eq_lcm`.
The other statements with `sorry` are the API of `order`, the further criteria and families of
permutation polynomials, the subspace of roots and the permutation criterion of `q`-polynomials,
Lemma 6.10 of Lidl–Niederreiter and the norm form.

Five of the statements with `sorry` are derived from other targets of this file and are stated
because the README attaches a source result to each: `order_le_card_pow_sub_one` and
`order_dvd_card_pow_sub_one` (the order of a unit of `K[X]/(f)`, from `order_eq_orderOf_root`),
`not_isPermutationPolynomial_of_natDegree_dvd_card_sub_one` (Hermite's criterion at
`t = (q − 1)/d`), `isPermutationPolynomial_iff_natDegree_pow_modByMonic` (Hermite's criterion with
the exponent `q − 1`) and `MvPolynomial.exists_isHomogeneous_eval_eq_zero_iff` (the norm form of a
basis).

Eight statements are proved here and are not targets. They are sanity checks of the three
definitions `order`, `IsPermutationPolynomial` and `IsLinearized` and test nothing else about the
finished roadmap. Three are the unfolding lemmas `order_def`, `isPermutationPolynomial_iff` and
`isLinearized_iff`, which hold by `rfl`; the other five, each two or three lines from the
definition, are `IsPermutationPolynomial.comp`, `isPermutationPolynomial_X`, `IsLinearized.add`,
`IsLinearized.C_mul` and `isLinearized_monomial`.

The README states further results in prose. Its prose corollaries are each one step from a
Lean-named theorem or from a consumed result: the general order formula of 2.1 (`order_lcm` with
`order_pow`); the fixed-field limit of 1.2 (a constant sequence of fields); the existence of
primitive polynomials of every degree in 2.4 (the minimal-polynomial form at a generator of the
multiplicative group); Hermite's criterion over all exponents in 3.2 (`p`-th powers); the trailing
degree as a power of `q` and the number of distinct roots in 4.2 (the support condition); the
`q^k`-th powers of subspace polynomials in 4.3 (a composition with `X^(q^k)`); Chevalley's theorem
in 5.1 (Mathlib's Warning theorem); and the failure of Warning's theorems at `d = n` in 5.2 (the
norm form). Its remarks are library facts: the equivalence of injectivity and bijectivity in 3.1,
and the Frobenius generator of the Galois group with its cycle type in 6.1.

Not stated here, because they belong to AdditivePolynomialsAndWoundUnipotentGroups (1.2 and 2.3):
the additivity and the `𝔽_q`-linearity of a `q`-polynomial, the closure of `q`-polynomials under
composition, and that the polynomial `∏_{β ∈ U} (X − β)` of a finite `𝔽_q`-subspace `U` of a
field is a `q`-polynomial; that polynomial is `AddSubgroup.additivePolynomial` of the pinned
`TauCeti/Algebra/Polynomial/AdditivePolynomial.lean`. The routes of 4.2 and 4.3 consume them.
The factorization of an irreducible polynomial over an extension of finite fields, the product
formula for `X^(qⁿ) − X`, the classical bounds for the number of monic irreducible polynomials
and the strict integer form of the lower bound are not targets either (*Scope and ownership* of
the README).

Conventions. `K` is a finite field with `q = Nat.card K` elements; `F` and `E` are fields. The
number of monic irreducible polynomials of degree `n` is the `ncard` of Tau Ceti's
`Polynomial.monicIrreduciblesOfDegree K n`. The order of a polynomial is `0` when no `X^e − 1`
with `e ≥ 1` is divisible by it. The definitions carry no `sorry`. Mathlib and Tau Ceti
declarations on whose exact form a route depends are pinned by `#check` after the statements that
use them; Tau Ceti declarations of modules that no statement uses are named in docstrings.

The declarations live in the namespace `TauCetiRoadmap.PolynomialsOverFiniteFields`; in Tau Ceti
they belong to the namespace `TauCeti`.
-/

noncomputable section

open Polynomial Filter Topology

namespace TauCetiRoadmap.PolynomialsOverFiniteFields

namespace Polynomial

/-! ## Layer 1: the number of irreducible polynomials -/

section Layer1

variable (K : Type*) [Field K] [Finite K]

/-- 1.1 **Density of irreducible polynomials.** For `n ≥ 1`, `qⁿ ≤ 2 n N_q(n)`: at least one monic
polynomial of degree `n` in `2n` is irreducible. -/
theorem pow_le_two_mul_mul_ncard_monicIrreduciblesOfDegree {n : ℕ} (hn : 0 < n) :
    Nat.card K ^ n ≤ 2 * n * (monicIrreduciblesOfDegree K n).ncard := by
  sorry

-- Supplier declarations of Layer 1: the sets counted by `ncard` are finite, and `N_q(1) = q`.
#check @Polynomial.finite_monicIrreduciblesOfDegree
#check @Polynomial.ncard_monicIrreduciblesOfDegree_one

/-- 1.2 **Uniform asymptotics.** `n N_q(n) / qⁿ → 1` along every sequence of finite fields and
degrees with `qⁿ → ∞`. -/
theorem tendsto_mul_ncard_monicIrreduciblesOfDegree_div (F : ℕ → Type*) [∀ i, Field (F i)]
    [∀ i, Finite (F i)] (n : ℕ → ℕ)
    (h : Tendsto (fun i ↦ Nat.card (F i) ^ n i) atTop atTop) :
    Tendsto (fun i ↦ (n i * (monicIrreduciblesOfDegree (F i) (n i)).ncard : ℝ) /
      (Nat.card (F i) : ℝ) ^ n i) atTop (𝓝 1) := by
  sorry

end Layer1

/-! ## Layer 2: the order of a polynomial and primitive polynomials -/

section Order

variable {K : Type*} [Field K]

/-- 2.1 The **order** of a polynomial `f` over a field: the least `e ≥ 1` such that `f` divides
`X^e − 1`, and `0` if there is no such `e` (Lidl–Niederreiter, Definition 3.2). -/
def order (f : K[X]) : ℕ :=
  sInf {e : ℕ | 0 < e ∧ f ∣ X ^ e - 1}

/-- Unfolding `order` (sanity check of the definition; holds by `rfl`). -/
theorem order_def (f : K[X]) : order f = sInf {e : ℕ | 0 < e ∧ f ∣ X ^ e - 1} := rfl

/-- 2.1 `f` divides `X^c − 1` exactly when the order of `f` divides `c`, over every field and for
every `f` and `c`. -/
theorem dvd_X_pow_sub_one_iff_order_dvd (f : K[X]) (c : ℕ) :
    f ∣ X ^ c - 1 ↔ order f ∣ c := by
  sorry

/-- 2.1 The order of `f` is the multiplicative order of the class of `X` in `K[X]/(f)`. -/
theorem order_eq_orderOf_root (f : K[X]) : order f = orderOf (AdjoinRoot.root f) := by
  sorry

-- Supplier declaration of 2.1.
#check @orderOf_dvd_iff_pow_eq_one

/-- 2.1 The order of the least common multiple is the least common multiple of the orders. -/
theorem order_lcm [DecidableEq K] (f g : K[X]) : order (lcm f g) = Nat.lcm (order f) (order g) := by
  sorry

/-- 2.1 For `f(0) ≠ 0`, the reciprocal polynomial has the same order. -/
theorem order_reverse {f : K[X]} (h0 : f.coeff 0 ≠ 0) : order f.reverse = order f := by
  sorry

/-- 2.2 The order of an irreducible polynomial is the multiplicative order of any of its roots in
a nontrivial commutative algebra over the field. -/
theorem order_eq_orderOf_of_aeval_eq_zero {f : K[X]} (hf : Irreducible f)
    {L : Type*} [CommRing L] [Nontrivial L] [Algebra K L] {α : L} (hα : aeval α f = 0) :
    order f = orderOf α := by
  sorry

variable [Finite K]

/-- 2.1 Over a finite field, the order of `f` is `0` exactly when `f(0) = 0`. -/
theorem order_eq_zero_iff {f : K[X]} : order f = 0 ↔ f.coeff 0 = 0 := by
  sorry

/-- 2.1 **Existence of the order** (Lidl–Niederreiter, Lemma 3.1): for `deg f = m ≥ 1` and
`f(0) ≠ 0`, the order of `f` is at most `q^m − 1`. -/
theorem order_le_card_pow_sub_one {f : K[X]} (hm : 1 ≤ f.natDegree) (h0 : f.coeff 0 ≠ 0) :
    order f ≤ Nat.card K ^ f.natDegree - 1 := by
  sorry

/-- 2.2 The order of an irreducible `f` of degree `m` with `f(0) ≠ 0` divides `q^m − 1`. -/
theorem order_dvd_card_pow_sub_one {f : K[X]} (hf : Irreducible f) (h0 : f.coeff 0 ≠ 0) :
    order f ∣ Nat.card K ^ f.natDegree - 1 := by
  sorry

/-- 2.2 The degree of an irreducible `f` with `f(0) ≠ 0` is the multiplicative order of `q`
modulo the order of `f`. -/
theorem natDegree_eq_orderOf_card {f : K[X]} (hf : Irreducible f) (h0 : f.coeff 0 ≠ 0) :
    f.natDegree = orderOf (Nat.card K : ZMod (order f)) := by
  sorry

/-- 2.2 **Order of a power** (Lidl–Niederreiter, Theorem 3.8): for irreducible `g` with
`g(0) ≠ 0` and `b ≥ 1`, `order (g ^ b) = order g * p ^ t` with `t` the least integer such that
`b ≤ p ^ t`, `p` the characteristic. -/
theorem order_pow {g : K[X]} (hg : Irreducible g) (h0 : g.coeff 0 ≠ 0) {b : ℕ} (hb : 0 < b) :
    order (g ^ b) = order g * ringChar K ^ Nat.clog (ringChar K) b := by
  sorry

/-- 2.3 An irreducible polynomial has order `e` coprime to `q` exactly when it divides the
cyclotomic polynomial `Φ_e`. -/
theorem order_eq_iff_dvd_cyclotomic {f : K[X]} (hf : Irreducible f) {e : ℕ}
    (he : Nat.Coprime e (Nat.card K)) :
    order f = e ↔ f ∣ cyclotomic e K := by
  sorry

/-- 2.3 **Irreducible polynomials of given order** (Lidl–Niederreiter, Theorem 3.5): for `m ≥ 1`,
`m` times the number of monic irreducible `f` of degree `m` with `f(0) ≠ 0` and order `e` is
`φ(e)` if `m` is the multiplicative order of `q` modulo `e`, and `0` otherwise. -/
theorem natDegree_mul_ncard_order_eq {e m : ℕ} (hm : 0 < m) :
    m * {f ∈ monicIrreduciblesOfDegree K m | f.coeff 0 ≠ 0 ∧ order f = e}.ncard =
      if m = orderOf (Nat.card K : ZMod e) then e.totient else 0 := by
  sorry

-- Supplier declarations of 2.2 and 2.3.
#check @Polynomial.X_pow_sub_one_separable_iff
#check @Polynomial.natDegree_of_dvd_cyclotomic_of_irreducible
#check @Polynomial.normalizedFactors_cyclotomic_card

end Order

section Primitive

variable {K : Type*} [Field K]

/-- 2.4 The definition of a **primitive polynomial** that the statements of 2.4 use: a monic
irreducible polynomial `p` of degree `m` over a field with `q` elements whose root in `K[X]/(p)`
has multiplicative order `q^m − 1`. It is meant for finite `K`. -/
def IsPrimitivePolynomial (p : K[X]) : Prop :=
  p.Monic ∧ Irreducible p ∧ orderOf (AdjoinRoot.root p) = Nat.card K ^ p.natDegree - 1

variable [Finite K]

/-- 2.4 **The definition of Lidl–Niederreiter** (Definition 3.15): for a finite field `L` of
degree `m` over `K`, the primitive polynomials of degree `m` are the minimal polynomials of the
generators of `Lˣ`. -/
theorem isPrimitivePolynomial_iff_exists_minpoly_eq {f : K[X]} (L : Type*) [Field L] [Finite L]
    [Algebra K L] (hL : Module.finrank K L = f.natDegree) :
    IsPrimitivePolynomial f ↔ ∃ α : L, orderOf α = Nat.card L - 1 ∧ minpoly K α = f := by
  sorry

/-- 2.4 **Characterization by the order** (Lidl–Niederreiter, Theorem 3.16): `f` is primitive
exactly when it is monic, `f(0) ≠ 0` and its order is `q^m − 1`, with no irreducibility
hypothesis. With `order` as defined here the condition `f(0) ≠ 0` follows from the other two; it
is kept for agreement with the source. -/
theorem isPrimitivePolynomial_iff_order_eq {f : K[X]} :
    IsPrimitivePolynomial f ↔
      f.Monic ∧ f.coeff 0 ≠ 0 ∧ order f = Nat.card K ^ f.natDegree - 1 := by
  sorry

/-- 2.4 **Characterization by the constant term** (Lidl–Niederreiter, Theorem 3.18): a monic `f`
of degree `m ≥ 1` is primitive exactly when `(−1)^m f(0)` generates `Kˣ` and the least `r ≥ 1`
with `X^r` congruent to a constant modulo `f` is `(q^m − 1)/(q − 1)`; then
`X^r ≡ (−1)^m f(0)` modulo `f`. -/
theorem isPrimitivePolynomial_iff_orderOf_coeff_zero {f : K[X]} (hf : f.Monic)
    (hm : 1 ≤ f.natDegree) :
    (IsPrimitivePolynomial f ↔
      orderOf ((-1) ^ f.natDegree * f.coeff 0) = Nat.card K - 1 ∧
        sInf {r : ℕ | 0 < r ∧ ∃ c : K, f ∣ X ^ r - C c} =
          (Nat.card K ^ f.natDegree - 1) / (Nat.card K - 1)) ∧
    (IsPrimitivePolynomial f →
      f ∣ X ^ ((Nat.card K ^ f.natDegree - 1) / (Nat.card K - 1)) -
        C ((-1) ^ f.natDegree * f.coeff 0)) := by
  sorry

-- Supplier declaration of 2.4: the norm of an extension of finite fields as a power.
#check @FiniteField.algebraMap_norm_eq_pow

end Primitive

/-! ## Layer 3: permutation polynomials -/

section Permutation

variable {R : Type*} [CommRing R]

/-- 3.1 A **permutation polynomial** of a commutative ring `R`: `c ↦ f(c)` is a bijection of `R`. -/
def IsPermutationPolynomial (f : R[X]) : Prop :=
  Function.Bijective fun c : R ↦ f.eval c

/-- Unfolding `IsPermutationPolynomial` (sanity check of the definition; holds by `rfl`). -/
theorem isPermutationPolynomial_iff {f : R[X]} :
    IsPermutationPolynomial f ↔ Function.Bijective fun c : R ↦ f.eval c :=
  Iff.rfl

/-- 3.1 Compositions of permutation polynomials are permutation polynomials (proved API). -/
theorem IsPermutationPolynomial.comp {f g : R[X]} (hf : IsPermutationPolynomial f)
    (hg : IsPermutationPolynomial g) : IsPermutationPolynomial (f.comp g) := by
  have h : (fun c : R ↦ (f.comp g).eval c) = (fun c ↦ f.eval c) ∘ fun c ↦ g.eval c := by
    funext c
    simp [eval_comp]
  rw [IsPermutationPolynomial, h]
  exact Function.Bijective.comp hf hg

/-- 3.1 `X` is a permutation polynomial (proved API). -/
theorem isPermutationPolynomial_X : IsPermutationPolynomial (X : R[X]) := by
  simp only [isPermutationPolynomial_iff, eval_X]
  exact Function.bijective_id

/-- 3.1 **Polynomials of degree at most one** with unit linear coefficient are permutation
polynomials of every commutative ring (Lidl–Niederreiter, Theorem 7.8(i)). -/
theorem isPermutationPolynomial_of_natDegree_le_one {f : R[X]} (hf : f.natDegree ≤ 1)
    (hu : IsUnit (f.coeff 1)) : IsPermutationPolynomial f := by
  sorry

variable {K : Type*} [Field K] [Finite K]

/-- 3.1 Being a permutation polynomial of `𝔽_q` depends only on the remainder modulo
`X^q − X` (Lidl–Niederreiter, Lemma 7.2). -/
theorem isPermutationPolynomial_modByMonic_iff {f : K[X]} :
    IsPermutationPolynomial (f %ₘ (X ^ Nat.card K - X)) ↔ IsPermutationPolynomial f := by
  sorry

-- Supplier declaration of 3.1.
#check @FiniteField.roots_X_pow_card_sub_X

/-- 3.2 **Hermite's criterion** (Lidl–Niederreiter, Theorem 7.4). -/
theorem isPermutationPolynomial_iff_hermite {f : K[X]} :
    IsPermutationPolynomial f ↔
      (∃! c : K, f.eval c = 0) ∧
        ∀ t : ℕ, 1 ≤ t → t ≤ Nat.card K - 2 → ¬ ringChar K ∣ t →
          ((f ^ t) %ₘ (X ^ Nat.card K - X)).degree ≤ (Nat.card K - 2 : ℕ) := by
  sorry

/-- 3.2 **Hermite's criterion, second form** (Lidl–Niederreiter, Theorem 7.6). -/
theorem isPermutationPolynomial_iff_natDegree_pow_modByMonic {f : K[X]} :
    IsPermutationPolynomial f ↔
      ((f ^ (Nat.card K - 1)) %ₘ (X ^ Nat.card K - X)).natDegree = Nat.card K - 1 ∧
        ∀ t : ℕ, 1 ≤ t → t ≤ Nat.card K - 2 → ¬ ringChar K ∣ t →
          ((f ^ t) %ₘ (X ^ Nat.card K - X)).degree ≤ (Nat.card K - 2 : ℕ) := by
  sorry

/-- 3.2 **No permutation polynomial of degree `d > 1` dividing `q − 1`** (Lidl–Niederreiter,
Corollary 7.5). -/
theorem not_isPermutationPolynomial_of_natDegree_dvd_card_sub_one {f : K[X]}
    (hd : 1 < f.natDegree) (hdvd : f.natDegree ∣ Nat.card K - 1) :
    ¬ IsPermutationPolynomial f := by
  sorry

/-- 3.3 **Monomials** (Lidl–Niederreiter, Theorem 7.8(ii)): for `k ≥ 1`, `X^k` is a permutation
polynomial of `𝔽_q` exactly when `gcd(k, q − 1) = 1`. -/
theorem isPermutationPolynomial_X_pow_iff {k : ℕ} (hk : 1 ≤ k) :
    IsPermutationPolynomial (X ^ k : K[X]) ↔ Nat.Coprime k (Nat.card K - 1) := by
  sorry

/-- 3.3 (Lidl–Niederreiter, Theorem 7.10) If `r ≥ 1` is coprime to `q − 1`, `s` divides `q − 1`
and `g(X^s)` has no nonzero root in `𝔽_q`, then `X^r g(X^s)^((q−1)/s)` is a permutation
polynomial. -/
theorem isPermutationPolynomial_X_pow_mul_comp_pow {r s : ℕ} (hr : 0 < r)
    (hrq : Nat.Coprime r (Nat.card K - 1)) (hs : s ∣ Nat.card K - 1) {g : K[X]}
    (hg : ∀ c : K, c ≠ 0 → (g.comp (X ^ s)).eval c ≠ 0) :
    IsPermutationPolynomial (X ^ r * (g.comp (X ^ s)) ^ ((Nat.card K - 1) / s)) := by
  sorry

/-- 3.3 **Dickson permutation polynomials** (Lidl–Niederreiter, Theorem 7.16): for `a ≠ 0`, the
Dickson polynomial `D_k(X, a)` is a permutation polynomial of `𝔽_q` exactly when
`gcd(k, q² − 1) = 1`. The route uses Tau Ceti's `Polynomial.dickson_one_eval_add`. -/
theorem isPermutationPolynomial_dickson_iff (k : ℕ) {a : K} (ha : a ≠ 0) :
    IsPermutationPolynomial (dickson 1 a k) ↔ Nat.Coprime k (Nat.card K ^ 2 - 1) := by
  sorry

-- Supplier declaration of 3.3: the Dickson polynomial under a ring homomorphism.
#check @Polynomial.map_dickson

end Permutation

section PermutationFintype

variable {K : Type*} [Field K] [Finite K]

/-- 3.2 **Distinctness by power sums** (Lidl–Niederreiter, Lemma 7.3): a map `a : 𝔽_q → 𝔽_q` is
injective exactly when `∑ a(c)^t = 0` for `0 ≤ t ≤ q − 2` and `∑ a(c)^(q−1) ≠ 0`. The route
uses Tau Ceti's `TauCeti.FiniteField.sum_pow_of_lt`. -/
theorem injective_iff_sum_pow (a : K → K) :
    Function.Injective a ↔
      (∀ t < Nat.card K - 1, ∑ᶠ c, a c ^ t = 0) ∧ ∑ᶠ c, a c ^ (Nat.card K - 1) ≠ 0 := by
  sorry

-- Supplier declaration of 3.2.
#check @FiniteField.sum_pow_lt_card_sub_one

/-- 3.2 **Criterion by additive characters** (Lidl–Niederreiter, Theorem 7.7). -/
theorem isPermutationPolynomial_iff_sum_addChar {f : K[X]} :
    IsPermutationPolynomial f ↔ ∀ ψ : AddChar K ℂ, ψ ≠ 1 → ∑ᶠ c, ψ (f.eval c) = 0 := by
  sorry

/-- 3.3 (Lidl–Niederreiter, Theorem 7.11) For odd `q`, `X^((q+1)/2) + aX` is a permutation
polynomial exactly when `a² − 1` is a nonzero square. -/
theorem isPermutationPolynomial_X_pow_add_C_mul_X_iff
    (hK : ringChar K ≠ 2) (a : K) :
    IsPermutationPolynomial (X ^ ((Nat.card K + 1) / 2) + C a * X) ↔
      IsSquare (a ^ 2 - 1) ∧ a ^ 2 - 1 ≠ 0 := by
  sorry

end PermutationFintype

/-! ## Layer 4: linearized polynomials -/

section Linearized

variable {F : Type*} [CommRing F]

/-- 4.1 A **`q`-polynomial** (linearized polynomial): every exponent occurring in `L` is a power
of `q`. This is the one-variable form, on Mathlib's `Polynomial`, of the `p`-polynomials of
AdditivePolynomialsAndWoundUnipotentGroups (Conventions and 1.1), with `q` in place of `p`. -/
def IsLinearized (q : ℕ) (L : F[X]) : Prop :=
  ∀ n ∈ L.support, ∃ i : ℕ, n = q ^ i

/-- Unfolding `IsLinearized` (sanity check of the definition; holds by `rfl`). -/
theorem isLinearized_iff {q : ℕ} {L : F[X]} :
    IsLinearized q L ↔ ∀ n ∈ L.support, ∃ i : ℕ, n = q ^ i :=
  Iff.rfl

/-- 4.1 Sums of `q`-polynomials are `q`-polynomials (proved API). -/
theorem IsLinearized.add {q : ℕ} {L M : F[X]} (hL : IsLinearized q L) (hM : IsLinearized q M) :
    IsLinearized q (L + M) := fun n hn ↦ by
  rcases Finset.mem_union.mp (support_add hn) with h | h
  exacts [hL n h, hM n h]

/-- 4.1 Scalar multiples of `q`-polynomials are `q`-polynomials (proved API). -/
theorem IsLinearized.C_mul {q : ℕ} {L : F[X]} (hL : IsLinearized q L) (a : F) :
    IsLinearized q (C a * L) := fun n hn ↦ by
  rw [← smul_eq_C_mul] at hn
  exact hL n (support_smul a L hn)

/-- 4.1 The monomials `a X^(q^i)` are `q`-polynomials (proved API). -/
theorem isLinearized_monomial (q i : ℕ) (a : F) : IsLinearized q (monomial (q ^ i) a) :=
  fun _ hn ↦ ⟨i, Finset.mem_singleton.mp (support_monomial_subset _ _ hn)⟩

end Linearized

section LinearizedField

variable {K : Type*} [Field K] [Finite K] {F : Type*} [Field F] [Algebra K F]

/-- 4.2 **The roots form a subspace** (Lidl–Niederreiter, Theorem 3.50): the roots in any
extension field `E` of a nonzero `q`-polynomial form an `𝔽_q`-subspace. -/
theorem IsLinearized.exists_submodule_eq_rootSet {L : F[X]} (hL : IsLinearized (Nat.card K) L)
    (hL0 : L ≠ 0) (E : Type*) [Field E] [Algebra F E] [Algebra K E] [IsScalarTower K F E] :
    ∃ U : Submodule K E, (U : Set E) = L.rootSet E := by
  sorry

/-- 4.2 **Equal multiplicities** (Lidl–Niederreiter, Theorem 3.50): every root of a nonzero
`q`-polynomial in any extension field has multiplicity `natTrailingDegree L`. -/
theorem IsLinearized.rootMultiplicity_eq_natTrailingDegree {L : F[X]}
    (hL : IsLinearized (Nat.card K) L) (hL0 : L ≠ 0) {E : Type*} [Field E] [Algebra F E]
    {β : E} (hβ : aeval β L = 0) :
    (L.map (algebraMap F E)).rootMultiplicity β = L.natTrailingDegree := by
  sorry

/-- 4.3 **Permutation criterion** (Lidl–Niederreiter, Theorem 7.9, for `p`-polynomials): a
`q`-polynomial over a finite field `F ⊇ 𝔽_q` is a permutation polynomial of `F` exactly when `0`
is its only root in `F`. -/
theorem IsLinearized.isPermutationPolynomial_iff [Finite F] {L : F[X]}
    (hL : IsLinearized (Nat.card K) L) :
    IsPermutationPolynomial L ↔ ∀ β : F, L.eval β = 0 → β = 0 := by
  sorry

end LinearizedField

end Polynomial

/-! ## Layer 5: Warning's theorems -/

namespace MvPolynomial

section Warning

variable {K σ ι : Type*} [Field K] [Finite K] [Finite σ]

/-- 5.1 **Parallel affine subspaces** (Lidl–Niederreiter, Lemma 6.10): if `W₁ ∥ W₂` are affine
subspaces of `𝔽_qⁿ` of dimension `d = ∑ deg fᵢ`, they meet the common zero set `S` of the `fᵢ` in
numbers of points that are congruent modulo the characteristic. -/
theorem card_inter_modEq_of_parallel {s : Finset ι} {f : ι → MvPolynomial σ K}
    {W₁ W₂ : AffineSubspace K (σ → K)} (hW : W₁.Parallel W₂)
    (hd : Module.finrank K W₁.direction = ∑ i ∈ s, (f i).totalDegree) :
    Nat.card ↥((W₁ : Set (σ → K)) ∩ {x | ∀ i ∈ s, MvPolynomial.eval x (f i) = 0}) ≡
      Nat.card ↥((W₂ : Set (σ → K)) ∩ {x | ∀ i ∈ s, MvPolynomial.eval x (f i) = 0})
        [MOD ringChar K] := by
  sorry

/-- 5.1 **Warning's second theorem** (Lidl–Niederreiter, Theorem 6.11): if the polynomials `fᵢ`
in `n` variables over `𝔽_q` have a common zero, they have at least `q^(n − d)` common zeros,
`d = ∑ deg fᵢ`. No `fᵢ` need be nonzero, and for `d ≥ n` the bound is `1`. -/
theorem card_pow_le_card_solutions {s : Finset ι} {f : ι → MvPolynomial σ K}
    (hN : ∃ x : σ → K, ∀ i ∈ s, MvPolynomial.eval x (f i) = 0) :
    Nat.card K ^ (Nat.card σ - ∑ i ∈ s, (f i).totalDegree) ≤
      Nat.card {x : σ → K // ∀ i ∈ s, MvPolynomial.eval x (f i) = 0} := by
  sorry

-- Supplier declarations of 5.1.
#check @char_dvd_card_solutions_of_sum_lt
#check @MvPolynomial.sum_eval_eq_zero

end Warning

section NormForm

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

/-- 5.2 The **norm form** of a basis `b` of `L/K`: the determinant of the matrix of
multiplication by the generic element `∑ Xᵢ bᵢ`, a polynomial in `n` variables over `K`. -/
def normForm {n : ℕ} (b : Module.Basis (Fin n) K L) : MvPolynomial (Fin n) K :=
  (Matrix.of fun j k ↦
    ∑ i, MvPolynomial.C (Algebra.leftMulMatrix b (b i) j k) * MvPolynomial.X i).det

/-- 5.2 The norm form evaluates to the norm of `∑ xᵢ bᵢ`. -/
theorem eval_normForm {n : ℕ} (b : Module.Basis (Fin n) K L) (x : Fin n → K) :
    MvPolynomial.eval x (normForm b) = Algebra.norm K (∑ i, x i • b i) := by
  sorry

/-- 5.2 The norm form is homogeneous of degree `n`. -/
theorem isHomogeneous_normForm {n : ℕ} (b : Module.Basis (Fin n) K L) :
    (normForm b).IsHomogeneous n := by
  sorry

/-- 5.2 **Sharpness of `d < n`** (Lidl–Niederreiter, Example 6.7): for every `n` there is a
form of degree `n` in `n` variables over `𝔽_q` whose only zero is `0`. For `n = 0` it is the zero
polynomial on the one-point space. -/
theorem exists_isHomogeneous_eval_eq_zero_iff [Finite K] (n : ℕ) :
    ∃ f : MvPolynomial (Fin n) K,
      f.IsHomogeneous n ∧ ∀ x : Fin n → K, MvPolynomial.eval x f = 0 ↔ x = 0 := by
  sorry

-- Supplier declarations of 5.2.
#check @Algebra.norm_eq_zero_iff
#check @FiniteField.finrank_extension

end NormForm

end MvPolynomial

/-! ## Layer 6: Galois groups over finite fields -/

namespace Polynomial

/-- 6.1 **Order of the Galois group over a finite field**: for every polynomial `f` over `𝔽_q`
whose distinct monic irreducible factors have degrees `d₁, …, d_r`, the splitting field has degree
`lcm(d₁, …, d_r)` and `Gal(f/𝔽_q)` has that order. No separability hypothesis. -/
theorem natCard_gal_eq_lcm {K : Type*} [Field K] [Finite K] [DecidableEq K] (f : K[X]) :
    Nat.card f.Gal = ((UniqueFactorizationMonoid.normalizedFactors f).map natDegree).lcm ∧
      Module.finrank K f.SplittingField =
        ((UniqueFactorizationMonoid.normalizedFactors f).map natDegree).lcm := by
  sorry

-- Supplier declarations of 6.1.
#check @Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X
#check @IsGalois.card_aut_eq_finrank

end Polynomial

end TauCetiRoadmap.PolynomialsOverFiniteFields
