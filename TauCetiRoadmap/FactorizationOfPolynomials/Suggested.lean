import Mathlib
import TauCeti.FieldTheory.Finite.Frobenius

/-!
# Factorization of polynomials: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the targets of the README that
carry a Lean name, each with every conclusion the README attaches to it and each with `sorry`,
together with the definitions their statements need, some API statements with proofs, and three
corollaries derived from targets. The definitions carry no `sorry`.

The headline theorems are: the `p`-th power part `Polynomial.gcd_derivative_div_gcd_pow_eq_prod`
over a perfect field; distinct-degree factorization `Polynomial.distinctDegreeFactor_eq_prod`;
Berlekamp's identity `Polynomial.prod_gcd_sub_C_eq` and the dimension
`Polynomial.finrank_frobeniusFixedSubalgebra_adjoinRoot` of the Frobenius-fixed subalgebra; the
proportion of proper splittings `Polynomial.ncard_proper_mul_two_pow`; the quadratic Hensel step
`Polynomial.exists_hensel_step` and Hensel's lemma `Polynomial.exists_hensel_lift_int`;
Zassenhaus's recombination theorem `Polynomial.exists_finset_associated_primPart_balancedMod`;
the irreducibility `Polynomial.irreducible_map_swinnertonDyer_rat` and the degree bound
`Polynomial.natDegree_le_two_of_mem_normalizedFactors_swinnertonDyer` for the Swinnerton-Dyer
polynomials; the decrease `lllPotential_comp_swap_lt` of the potential and the existence
`exists_isLLLReduced` of reduced bases; the first vector of a reduced basis of the factor lattice,
`Polynomial.dvd_of_isLLLReduced_factorLattice`; and Trager's factorization
`Polynomial.associated_prod_gcd_of_squarefree_adjoinRootNorm`. The other admitted statements are
the theory these rest on. One of them, the squarefree part
`Polynomial.div_gcd_derivative_eq_C_mul_prod` of 1.0, is the case of a perfect field of the gcd
with the derivative over every field, a target of PolynomialRemainderSequencesAndResultants 4.2;
it is consumed from there and stated here because the rest of 1.0 is built on it. The prose steps
and prose corollaries of the README are not stated here.

Seven statements are proved here from the pinned libraries and are API, not targets:
`Polynomial.map_frobeniusEquiv_symm_contract_pow`,
`Polynomial.derivative_eq_zero_iff_exists_pow_eq`, `Polynomial.prod_sub_C_eq_pow_card_sub`,
`Polynomial.coeff_balancedMod`, `Polynomial.balancedMod_eq_of_dvd_sub`,
`Polynomial.mem_factorLattice` and `Polynomial.eval_map_normLift`. Three statements are derived
here from admitted targets and are not targets either: `Polynomial.distinctDegreeRemainder_eq_one`
from `Polynomial.distinctDegreeRemainder_eq_prod`, and `Polynomial.swinnertonDyer_monic` and
`Polynomial.natDegree_swinnertonDyer` from `Polynomial.map_swinnertonDyer_real`.

The Berlekamp subalgebra of `K[X]/(f)` is Tau Ceti's
`TauCeti.FiniteField.frobeniusFixedSubalgebra K (AdjoinRoot f) 1`, with membership
`TauCeti.FiniteField.mem_frobeniusFixedSubalgebra`; no definition is made for it here. Six Tau
Ceti declarations that the routes of the README use are not needed to state anything here, and
their modules are not imported: `IsCoprime.eq_zero_of_mul_add_mul_eq_zero` (4.2, uniqueness) and
its companion `IsCoprime.exists_mem_degreeLT_mul_add_mul_eq` (named in 4.2),
`Polynomial.separable_map_zmod_iff_not_dvd_discr` (5.1, 5.2),
`TauCeti.Multiquadratic.card_aut_adjoin_sqrt_primes` (5.3),
`OrthonormalBasis.norm_det_le_prod_norm` (7.1) and `AdjoinRoot.norm_mk_eq_resultant` (8.1, 8.2);
`Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod` is an alternative supplier in 5.1. The file
ends with `#check` lines for the library declarations whose exact form the statements and routes
depend on and that no declaration above them spells out in full.

Conventions. `K` is a perfect field of characteristic `p` in 1.0, and a field in Layer 8. In the
rest of Layer 1 and in Layer 3 it is a field with `[Finite K]` and `q = Nat.card K` elements, as
in Mathlib's divisibility criterion for `X ^ q ^ n - X`. In Layer 2 it is a field with
`[Fintype K]` and `q = Fintype.card K`, because the product over the elements of `K` and Tau
Ceti's `frobeniusFixedSubalgebra` need the instance; Tau Ceti's membership lemma is stated with
`Nat.card K`. Divisibility of integer polynomials modulo `m` is written
`C m ∣ a - b`. The squared Euclidean norm of an integer polynomial `f` is
`∑ i ∈ f.support, f.coeff i ^ 2`. Gram–Schmidt vectors are Mathlib's unnormalized
`InnerProductSpace.gramSchmidt`.

The declarations live in the namespace `TauCetiRoadmap.FactorizationOfPolynomials`; in Tau Ceti
they belong to the namespace `TauCeti`.
-/

noncomputable section

open Polynomial UniqueFactorizationMonoid

namespace TauCetiRoadmap.FactorizationOfPolynomials

/-! ## Local copies of definitions owned elsewhere

The two definitions of this section are owned by the roadmap
GeometryOfNumbersAndQuadraticArithmetic (5.1.1 and 5.1.2) and are copied verbatim. -/

section LocalCopies

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-- Local copy (GeometryOfNumbersAndQuadraticArithmetic, 5.1.1): the Gram–Schmidt coefficient
`μ_{ij} = ⟨b_i, b*_j⟩ / ‖b*_j‖²`. -/
def lllCoefficient (b : Fin n → E) (i j : Fin n) : ℝ :=
  inner ℝ (b i) (InnerProductSpace.gramSchmidt ℝ b j) /
    ‖InnerProductSpace.gramSchmidt ℝ b j‖ ^ 2

/-- Local copy (GeometryOfNumbersAndQuadraticArithmetic, 5.1.2): a linearly independent family is
LLL-reduced if it is size-reduced and satisfies the Lovász condition with parameter `3/4`. -/
def IsLLLReduced (b : Fin n → E) : Prop :=
  LinearIndependent ℝ b ∧
  (∀ i j, j < i → |lllCoefficient b i j| ≤ 1/2) ∧
  (∀ i j, j.val + 1 = i.val →
    (3/4 - (lllCoefficient b i j) ^ 2) * ‖InnerProductSpace.gramSchmidt ℝ b j‖ ^ 2 ≤
      ‖InnerProductSpace.gramSchmidt ℝ b i‖ ^ 2)

end LocalCopies

namespace Polynomial

/-! ## Layer 1: the squarefree part, gcds with a squarefree polynomial and distinct-degree
factorization -/

section SquarefreePart

section PerfectRing

variable {R : Type*} [CommRing R] [NoZeroDivisors R] (p : ℕ) [Fact p.Prime] [CharP R p]
  [PerfectRing R p]

/-- 1.0. Over a perfect ring of prime characteristic `p` without zero divisors, a polynomial with
vanishing derivative is the `p`-th power of the polynomial obtained from `contract p f` by taking
`p`-th roots of the coefficients. Proved from Mathlib's `expand_contract` and
`polynomial_expand_eq`. -/
theorem map_frobeniusEquiv_symm_contract_pow {f : R[X]} (hf : derivative f = 0) :
    ((contract p f).map ((frobeniusEquiv R p).symm : R →+* R)) ^ p = f := by
  rw [← polynomial_expand_eq, expand_contract p hf (Fact.out : p.Prime).ne_zero]

/-- 1.0. Over such a ring the derivative of `f` vanishes exactly when `f` is a `p`-th power.
Proved. -/
theorem derivative_eq_zero_iff_exists_pow_eq {f : R[X]} :
    derivative f = 0 ↔ ∃ h : R[X], h ^ p = f := by
  refine ⟨fun hf ↦ ⟨_, map_frobeniusEquiv_symm_contract_pow p hf⟩, ?_⟩
  rintro ⟨h, rfl⟩
  simp [derivative_pow]

end PerfectRing

variable {K : Type*} [Field K] [PerfectField K] [DecidableEq K] [DecidableEq K[X]] (p : ℕ)
  [CharP K p]

/-- 1.0. Over a perfect field of characteristic `p` (`p = 0` allowed), `f / gcd f f'` is the
leading coefficient of `f` times the product of the monic irreducible factors of `f` whose
multiplicity is not divisible by `p`. Both sides are `0` for `f = 0`. This is the case of a
perfect field of PolynomialRemainderSequencesAndResultants 4.2 (over every field, the product is
over the factors `g` of multiplicity `e` with `e * g' ≠ 0`), and is consumed from it. -/
theorem div_gcd_derivative_eq_C_mul_prod (f : K[X]) :
    f / gcd f (derivative f) = C f.leadingCoeff *
      ∏ g ∈ (normalizedFactors f).toFinset with ¬ p ∣ (normalizedFactors f).count g, g := by
  sorry

/-- 1.0. With `u = gcd f f'` and `v = f / u`, the quotient `u / gcd u (v ^ deg f)` is the product
of the powers `g ^ e` of the monic irreducible factors of `f` whose multiplicity `e` is divisible
by `p`. -/
theorem gcd_derivative_div_gcd_pow_eq_prod {f : K[X]} (hf : f ≠ 0) :
    gcd f (derivative f) /
        gcd (gcd f (derivative f)) ((f / gcd f (derivative f)) ^ f.natDegree) =
      ∏ g ∈ (normalizedFactors f).toFinset with p ∣ (normalizedFactors f).count g,
        g ^ (normalizedFactors f).count g := by
  sorry

end SquarefreePart

section Layer1

variable {K : Type*} [Field K] [DecidableEq K]

/-- 1.1. The gcd of a squarefree `f` with any `P` is the product of the monic irreducible factors
of `f` that divide `P`. -/
theorem gcd_eq_prod_filter_normalizedFactors {f : K[X]} (hsq : Squarefree f) (P : K[X])
    [DecidablePred (· ∣ P)] : gcd P f = ((normalizedFactors f).filter (· ∣ P)).prod := by
  sorry

variable [Finite K]

/-- 1.1. The gcd of a squarefree `f` with `X ^ (q ^ i) - X` is the product of the monic
irreducible factors of `f` of degree dividing `i`. -/
theorem gcd_X_pow_card_pow_sub_X_eq_prod {f : K[X]} (hsq : Squarefree f) (i : ℕ) :
    gcd (X ^ Nat.card K ^ i - X) f =
      ((normalizedFactors f).filter (·.natDegree ∣ i)).prod := by
  sorry

/-- 1.1. The number of distinct roots of a nonzero `f` in `K` is the degree of
`gcd (X ^ q - X) f`. -/
theorem card_roots_toFinset_eq_natDegree_gcd {f : K[X]} (hf : f ≠ 0) :
    f.roots.toFinset.card = (gcd (X ^ Nat.card K - X) f).natDegree := by
  sorry

/-- 1.2. The remainders `f₀ = f`, `f_{i+1} = fᵢ / gcd (X ^ (q ^ (i+1)) - X) fᵢ` of
distinct-degree factorization. The definition is meant for a finite `K` with `q = Nat.card K`; over
an infinite field `Nat.card K = 0`, and it has `1 - X` in place of `X ^ (q ^ (i+1)) - X`. -/
def distinctDegreeRemainder (f : K[X]) : ℕ → K[X]
  | 0 => f
  | i + 1 => distinctDegreeRemainder f i /
      gcd (X ^ Nat.card K ^ (i + 1) - X) (distinctDegreeRemainder f i)

/-- 1.2. The factors `gᵢ = gcd (X ^ (q ^ i) - X) f_{i-1}` of distinct-degree factorization, for
`i ≥ 1`. The value at `i = 0` is `gcd 0 f`, the normalization of `f`. The definition is meant for
a finite `K` with `q = Nat.card K`; over an infinite field `Nat.card K = 0`, and for `i ≥ 1` it has
`1 - X` in place of `X ^ (q ^ i) - X`. -/
def distinctDegreeFactor (f : K[X]) (i : ℕ) : K[X] :=
  gcd (X ^ Nat.card K ^ i - X) (distinctDegreeRemainder f (i - 1))

/-- 1.2. The `j`-th remainder is the product of the irreducible factors of degree `> j`. -/
theorem distinctDegreeRemainder_eq_prod {f : K[X]} (hm : f.Monic) (hsq : Squarefree f)
    (j : ℕ) :
    distinctDegreeRemainder f j = ((normalizedFactors f).filter (j < ·.natDegree)).prod := by
  sorry

/-- 1.2. The `i`-th factor is the product of the irreducible factors of degree `i`. -/
theorem distinctDegreeFactor_eq_prod {f : K[X]} (hm : f.Monic) (hsq : Squarefree f) {i : ℕ}
    (hi : 1 ≤ i) :
    distinctDegreeFactor f i = ((normalizedFactors f).filter (·.natDegree = i)).prod := by
  sorry

/-- 1.2. The remainder is `1` once every irreducible factor has degree at most `i`. Derived from
the target `distinctDegreeRemainder_eq_prod`. -/
theorem distinctDegreeRemainder_eq_one {f : K[X]} (hm : f.Monic) (hsq : Squarefree f) {i : ℕ}
    (hi : ∀ g ∈ normalizedFactors f, g.natDegree ≤ i) :
    distinctDegreeRemainder f i = 1 := by
  rw [distinctDegreeRemainder_eq_prod hm hsq,
    Multiset.filter_eq_nil.mpr (fun g hg => by have := hi g hg; omega)]
  rfl

/-- 1.2. The distinct-degree factors multiply to `f`. -/
theorem prod_distinctDegreeFactor {f : K[X]} (hm : f.Monic) (hsq : Squarefree f) :
    ∏ i ∈ Finset.Icc 1 f.natDegree, distinctDegreeFactor f i = f := by
  sorry

end Layer1

/-! ## Layer 2: Berlekamp's algorithm -/

section Layer2

variable {K : Type*} [Field K] [Fintype K]

/-- 2.1. `∏_{c ∈ K} (h - c) = h ^ q - h`: the factorization of `X ^ q - X` over `K`, with `h`
substituted for `X`. Proved. -/
theorem prod_sub_C_eq_pow_card_sub (h : K[X]) :
    ∏ c : K, (h - C c) = h ^ Fintype.card K - h := by
  have hq : 1 < Fintype.card K := Fintype.one_lt_card
  have hm : (X ^ Fintype.card K - X : K[X]).Monic := monic_X_pow_sub (by simpa using hq)
  have hc : (X ^ Fintype.card K - X : K[X]).roots.card =
      (X ^ Fintype.card K - X : K[X]).natDegree := by
    rw [FiniteField.roots_X_pow_card_sub_X, natDegree_X_pow_sub_X hq]
    rfl
  have key := prod_multiset_X_sub_C_of_monic_of_roots_card_eq hm hc
  rw [FiniteField.roots_X_pow_card_sub_X] at key
  have key' : ∏ c : K, (X - C c) = (X ^ Fintype.card K - X : K[X]) := key
  have := congrArg (fun P : K[X] => P.comp h) key'
  simpa [prod_comp] using this

/-- 2.3. The Petr–Berlekamp matrix of a monic `f`: the matrix of the Frobenius of `K[X]/(f)` in
the basis `1, x, …, x^(n-1)`. -/
def berlekampMatrix (f : K[X]) (hf : f.Monic) :
    Matrix (Fin f.natDegree) (Fin f.natDegree) K :=
  LinearMap.toMatrix (AdjoinRoot.powerBasis' hf).basis (AdjoinRoot.powerBasis' hf).basis
    (FiniteField.frobeniusAlgHom K (AdjoinRoot f)).toLinearMap

/-- 2.2. The class of `h` is fixed by the Frobenius of `K[X]/(f)` exactly when `h` is congruent
to a constant modulo every prime power dividing `f`. -/
theorem mk_mem_frobeniusFixedSubalgebra_iff (f h : K[X]) :
    AdjoinRoot.mk f h ∈ TauCeti.FiniteField.frobeniusFixedSubalgebra K (AdjoinRoot f) 1 ↔
      ∀ g : K[X], Irreducible g → ∀ e : ℕ, g ^ e ∣ f → ∃ c : K, g ^ e ∣ h - C c := by
  sorry

variable [DecidableEq K]

/-- 2.1. Berlekamp's identity: if `f` is monic and divides `h ^ q - h`, then
`f = ∏_{c ∈ K} gcd f (h - c)`. -/
theorem prod_gcd_sub_C_eq {f h : K[X]} (hf : f.Monic) (hh : f ∣ h ^ Fintype.card K - h) :
    ∏ c : K, gcd f (h - C c) = f := by
  sorry

/-- 2.2. The dimension of the Frobenius-fixed subalgebra of `K[X]/(f)`, for a nonzero `f`, is the
number of distinct monic irreducible factors of `f`. -/
theorem finrank_frobeniusFixedSubalgebra_adjoinRoot [DecidableEq K[X]] {f : K[X]} (hf : f ≠ 0) :
    Module.finrank K (TauCeti.FiniteField.frobeniusFixedSubalgebra K (AdjoinRoot f) 1) =
      (normalizedFactors f).toFinset.card := by
  sorry

/-- 2.3. The rank of `Q - 1` and the number of distinct monic irreducible factors of a monic `f`
add up to the degree of `f`. -/
theorem rank_berlekampMatrix_sub_one_add_card [DecidableEq K[X]] {f : K[X]} (hf : f.Monic) :
    (berlekampMatrix f hf - 1).rank + (normalizedFactors f).toFinset.card = f.natDegree := by
  sorry

/-- 2.4. Any basis of the Frobenius-fixed subalgebra of `K[X]/(f)` separates any two distinct
monic irreducible factors of `f`. -/
theorem exists_basis_separates {f : K[X]} {ι : Type*}
    (b : Module.Basis ι K (TauCeti.FiniteField.frobeniusFixedSubalgebra K (AdjoinRoot f) 1))
    {g₁ g₂ : K[X]} (hg₁ : g₁ ∈ normalizedFactors f) (hg₂ : g₂ ∈ normalizedFactors f)
    (hne : g₁ ≠ g₂) :
    ∃ j : ι, ∀ h : K[X], AdjoinRoot.mk f h = (b j : AdjoinRoot f) →
      ∃ c₁ c₂ : K, c₁ ≠ c₂ ∧ g₁ ∣ h - C c₁ ∧ g₂ ∣ h - C c₂ := by
  sorry

end Layer2

/-! ## Layer 3: equal-degree splitting -/

section Layer3

variable {K : Type*} [Field K] [Finite K] [DecidableEq K]

/-- 3.1. For odd `q` and `g` irreducible of degree `d` not dividing `a`, exactly one of
`a ^ ((q ^ d - 1) / 2) ∓ 1` is divisible by `g`. -/
theorem xor_dvd_pow_sub_one_dvd_pow_add_one (hq : Odd (Nat.card K)) {g a : K[X]}
    (hg : Irreducible g) (ha : ¬ g ∣ a) :
    Xor (g ∣ a ^ ((Nat.card K ^ g.natDegree - 1) / 2) - 1)
      (g ∣ a ^ ((Nat.card K ^ g.natDegree - 1) / 2) + 1) := by
  sorry

/-- 3.2. The number of residues modulo a monic squarefree `f` that are coprime to `f`. -/
theorem ncard_degree_lt_isCoprime {f : K[X]} (hf : f.Monic) (hsq : Squarefree f) :
    {a : K[X] | a.degree < f.natDegree ∧ IsCoprime a f}.ncard =
      ((normalizedFactors f).map fun g ↦ Nat.card K ^ g.natDegree - 1).prod := by
  sorry

/-- 3.2. Equidistribution of the sign patterns: for odd `q`, `f` monic squarefree with all
irreducible factors of degree `d`, and any set `S` of polynomials, the coprime residues `a` for
which the factors of `f` dividing `a ^ ((q ^ d - 1) / 2) - 1` are exactly those in `S` are a
fraction `2 ^ (-r)` of all coprime residues. -/
theorem ncard_signs_mul_two_pow (hq : Odd (Nat.card K)) {f : K[X]} {d : ℕ}
    (hf : f.Monic) (hsq : Squarefree f) (hdeg : ∀ g ∈ normalizedFactors f, g.natDegree = d)
    (S : Set K[X]) :
    {a : K[X] | a.degree < f.natDegree ∧ IsCoprime a f ∧ ∀ g ∈ normalizedFactors f,
        (g ∣ a ^ ((Nat.card K ^ d - 1) / 2) - 1 ↔ g ∈ S)}.ncard *
      2 ^ (normalizedFactors f).card =
      (Nat.card K ^ d - 1) ^ (normalizedFactors f).card := by
  sorry

/-- 3.2. The proportion of proper splittings is `1 - 2 ^ (1 - r)`. -/
theorem ncard_proper_mul_two_pow (hq : Odd (Nat.card K)) {f : K[X]} {d : ℕ}
    (hf : f.Monic) (hsq : Squarefree f) (hdeg : ∀ g ∈ normalizedFactors f, g.natDegree = d) :
    {a : K[X] | a.degree < f.natDegree ∧ IsCoprime a f ∧
        gcd (a ^ ((Nat.card K ^ d - 1) / 2) - 1) f ≠ 1 ∧
        gcd (a ^ ((Nat.card K ^ d - 1) / 2) - 1) f ≠ f}.ncard *
      2 ^ ((normalizedFactors f).card - 1) =
      (2 ^ ((normalizedFactors f).card - 1) - 1) *
        (Nat.card K ^ d - 1) ^ (normalizedFactors f).card := by
  sorry

/-- 3.3. In characteristic `2`, for `g` irreducible with `q ^ deg g = 2 ^ m` and any `a`, exactly
one of `T`, `T + 1` is divisible by `g`, where `T = ∑_{i < m} a ^ (2 ^ i)`. -/
theorem xor_dvd_sum_pow_two_pow [CharP K 2] {g : K[X]} (hg : Irreducible g) {m : ℕ}
    (hm : Nat.card K ^ g.natDegree = 2 ^ m) (a : K[X]) :
    Xor (g ∣ ∑ i ∈ Finset.range m, a ^ 2 ^ i) (g ∣ (∑ i ∈ Finset.range m, a ^ 2 ^ i) + 1) := by
  sorry

/-- 3.3. Equidistribution in characteristic `2`: for any set `S` of polynomials, the residues `a`
for which the factors of `f` dividing the trace polynomial are exactly those in `S` are a fraction
`2 ^ (-r)` of all residues. -/
theorem ncard_trace_pattern_mul_two_pow [CharP K 2] {f : K[X]} {d m : ℕ}
    (hf : f.Monic) (hsq : Squarefree f) (hdeg : ∀ g ∈ normalizedFactors f, g.natDegree = d)
    (hm : Nat.card K ^ d = 2 ^ m) (S : Set K[X]) :
    {a : K[X] | a.degree < f.natDegree ∧ ∀ g ∈ normalizedFactors f,
        (g ∣ ∑ i ∈ Finset.range m, a ^ 2 ^ i ↔ g ∈ S)}.ncard * 2 ^ (normalizedFactors f).card =
      Nat.card K ^ f.natDegree := by
  sorry

end Layer3

/-! ## Layer 4: Hensel lifting of factorizations -/

section Layer4

/-- 4.1. The quadratic Hensel step with cofactors, over any commutative ring. No bound on the
degrees of the cofactors `s`, `t` and no condition on the leading coefficient of `f` is
assumed. -/
theorem exists_hensel_step {R : Type*} [CommRing R] (m : R) {f g h s t : R[X]}
    (hfgh : C m ∣ f - g * h) (hst : C m ∣ s * g + t * h - 1) (hh : h.Monic)
    (hdeg : f.natDegree = g.natDegree + h.natDegree) :
    ∃ g' h' s' t' : R[X], C (m ^ 2) ∣ f - g' * h' ∧ C (m ^ 2) ∣ s' * g' + t' * h' - 1 ∧
      C m ∣ g' - g ∧ C m ∣ h' - h ∧ C m ∣ s' - s ∧ C m ∣ t' - t ∧ h'.Monic ∧
      g'.natDegree = g.natDegree ∧ h'.natDegree = h.natDegree := by
  sorry

/-- 4.2. Hensel's lemma over `ℤ`: a factorization of `f` modulo `p` into `g` and a monic `h`
that are coprime modulo `p` lifts modulo every power of `p`. Neither `f` nor `g` need be monic,
and `p` is any natural number: no primality is assumed. -/
theorem exists_hensel_lift_int {p : ℕ} {f g h : ℤ[X]}
    (hfgh : C (p : ℤ) ∣ f - g * h) (hh : h.Monic)
    (hcop : IsCoprime (g.map (Int.castRingHom (ZMod p))) (h.map (Int.castRingHom (ZMod p))))
    (k : ℕ) :
    ∃ gₖ hₖ : ℤ[X], C ((p : ℤ) ^ k) ∣ f - gₖ * hₖ ∧ C (p : ℤ) ∣ gₖ - g ∧
      C (p : ℤ) ∣ hₖ - h ∧ hₖ.Monic ∧ hₖ.natDegree = h.natDegree := by
  sorry

/-- 4.2. Uniqueness of the Hensel lift modulo `p ^ k`, for every natural number `p`, prime or
not. -/
theorem hensel_lift_int_unique {p : ℕ} {f g h : ℤ[X]}
    (hcop : IsCoprime (g.map (Int.castRingHom (ZMod p))) (h.map (Int.castRingHom (ZMod p))))
    {k : ℕ} {g₁ h₁ g₂ h₂ : ℤ[X]}
    (h₁f : C ((p : ℤ) ^ k) ∣ f - g₁ * h₁) (h₁g : C (p : ℤ) ∣ g₁ - g) (h₁h : C (p : ℤ) ∣ h₁ - h)
    (h₁m : h₁.Monic) (h₁d : h₁.natDegree = h.natDegree)
    (h₂f : C ((p : ℤ) ^ k) ∣ f - g₂ * h₂) (h₂g : C (p : ℤ) ∣ g₂ - g) (h₂h : C (p : ℤ) ∣ h₂ - h)
    (h₂m : h₂.Monic) (h₂d : h₂.natDegree = h.natDegree) :
    C ((p : ℤ) ^ k) ∣ g₁ - g₂ ∧ C ((p : ℤ) ^ k) ∣ h₁ - h₂ := by
  sorry

/-- 4.3. Multifactor Hensel lifting: a factorization of `f` modulo `p` into the leading
coefficient and pairwise coprime monic factors lifts modulo `p ^ k`. -/
theorem exists_hensel_lift_int_prod {p : ℕ} (hp : p.Prime) {f : ℤ[X]}
    (hlc : ¬ (p : ℤ) ∣ f.leadingCoeff) {ι : Type*} [Fintype ι] {u : ι → ℤ[X]}
    (hmon : ∀ i, (u i).Monic)
    (hcop : Pairwise fun i j ↦ IsCoprime ((u i).map (Int.castRingHom (ZMod p)))
      ((u j).map (Int.castRingHom (ZMod p))))
    (hfac : C (p : ℤ) ∣ f - C f.leadingCoeff * ∏ i, u i) (k : ℕ) :
    ∃ v : ι → ℤ[X], (∀ i, (v i).Monic) ∧ (∀ i, C (p : ℤ) ∣ v i - u i) ∧
      (∀ i, (v i).natDegree = (u i).natDegree) ∧
      C ((p : ℤ) ^ k) ∣ f - C f.leadingCoeff * ∏ i, v i := by
  sorry

/-- 4.4. Divisibility transfers from `p` to `p ^ l`: if `f` is squarefree modulo `p`, `g ∣ f`,
and `u` divides `f` modulo `p ^ l` and divides `g` modulo `p`, then `u` divides `g` modulo
`p ^ l`. The polynomial `u` need not be monic. -/
theorem exists_C_pow_dvd_sub_mul_of_dvd {p : ℕ} (hp : p.Prime) {f g u : ℤ[X]}
    (hsq : Squarefree (f.map (Int.castRingHom (ZMod p)))) (hgf : g ∣ f) {l : ℕ}
    (huf : ∃ w : ℤ[X], C ((p : ℤ) ^ l) ∣ f - u * w)
    (hug : ∃ w : ℤ[X], C (p : ℤ) ∣ g - u * w) :
    ∃ w : ℤ[X], C ((p : ℤ) ^ l) ∣ g - u * w := by
  sorry

end Layer4

/-! ## Layer 5: recombination of lifted factors and the Swinnerton-Dyer polynomials -/

section Layer5

/-- 5.1. The balanced residue of an integer polynomial modulo `M`: every coefficient is replaced
by its representative in `[-M/2, M/2)`. -/
def balancedMod (M : ℕ) (f : ℤ[X]) : ℤ[X] :=
  ∑ i ∈ f.support, C (Int.bmod (f.coeff i) M) * X ^ i

/-- 5.1. The coefficients of the balanced residue. Proved. -/
theorem coeff_balancedMod (M : ℕ) (f : ℤ[X]) (i : ℕ) :
    (balancedMod M f).coeff i = Int.bmod (f.coeff i) M := by
  by_cases hi : i ∈ f.support
  · simp [balancedMod, finsetSum_coeff, coeff_X_pow, Finset.sum_ite_eq, hi]
  · have h0 : f.coeff i = 0 := by simpa using hi
    simp [balancedMod, finsetSum_coeff, coeff_X_pow, Finset.sum_ite_eq, hi, h0]

/-- 5.1. A polynomial with small coefficients is recovered from any polynomial congruent to it.
Proved. -/
theorem balancedMod_eq_of_dvd_sub {M : ℕ} {a b : ℤ[X]} (hab : C (M : ℤ) ∣ a - b)
    (hb : ∀ i, 2 * |b.coeff i| < M) : balancedMod M a = b := by
  obtain ⟨c, hc⟩ := hab
  ext i
  have hi : a.coeff i = b.coeff i + M * c.coeff i := by
    rw [← coeff_C_mul, ← hc, coeff_sub]
    ring
  rw [coeff_balancedMod, hi, Int.add_mul_bmod_self_left]
  have := hb i
  exact Int.bmod_eq_of_le_mul_two (by linarith [neg_abs_le (b.coeff i)])
    (by linarith [le_abs_self (b.coeff i)])

/-- 5.2. Zassenhaus recombination: every divisor of a primitive `f` is, up to sign, the primitive
part of the balanced residue of `lc f` times a product of lifted modular factors. -/
theorem exists_finset_associated_primPart_balancedMod {f : ℤ[X]} (hprim : f.IsPrimitive)
    {p : ℕ} (hp : p.Prime) (hpf : ¬ (p : ℤ) ∣ f.leadingCoeff * f.discr) {l : ℕ}
    (hl : 2 * |(f.leadingCoeff : ℝ)| * (2 ^ f.natDegree * √(∑ i ∈ f.support, ‖f.coeff i‖ ^ 2)) <
      (p : ℝ) ^ l)
    {ι : Type*} [Fintype ι] {u : ι → ℤ[X]} (hmon : ∀ i, (u i).Monic)
    (hirr : ∀ i, Irreducible ((u i).map (Int.castRingHom (ZMod p))))
    (hfac : C ((p : ℤ) ^ l) ∣ f - C f.leadingCoeff * ∏ i, u i)
    {g : ℤ[X]} (hgf : g ∣ f) :
    ∃ S : Finset ι,
      Associated (balancedMod (p ^ l) (C f.leadingCoeff * ∏ i ∈ S, u i)).primPart g := by
  sorry

/-- 5.3. The Swinnerton-Dyer polynomials: `S₀ = X` and
`S_{k+1}(x) = Res_y(y² - p_k, S_k(x + y))`, with `p_k` the `k`-th prime (`p₀ = 2`). -/
def swinnertonDyer : ℕ → ℤ[X]
  | 0 => X
  | k + 1 => resultant (X ^ 2 - C (C (Nat.nth Nat.Prime k : ℤ)))
      (((swinnertonDyer k).map (C : ℤ →+* ℤ[X])).comp (X + C X))

/-- 5.3. Over `ℝ` the `k`-th Swinnerton-Dyer polynomial is the product of the `x + ∑ εᵢ √pᵢ`
over all sign patterns. -/
theorem map_swinnertonDyer_real (k : ℕ) :
    (swinnertonDyer k).map (Int.castRingHom ℝ) =
      ∏ ε : Fin k → ℤˣ, (X + C (∑ i, ((ε i : ℤ) : ℝ) * √(Nat.nth Nat.Prime i))) := by
  sorry

/-- 5.3. The Swinnerton-Dyer polynomials are monic. Derived from the target
`map_swinnertonDyer_real`. -/
theorem swinnertonDyer_monic (k : ℕ) : (swinnertonDyer k).Monic := by
  refine monic_of_injective (Int.castRingHom ℝ).injective_int ?_
  rw [map_swinnertonDyer_real]
  exact monic_prod_of_monic _ _ fun _ _ ↦ monic_X_add_C _

/-- 5.3. The `k`-th Swinnerton-Dyer polynomial has degree `2 ^ k`. Derived from the target
`map_swinnertonDyer_real`. -/
theorem natDegree_swinnertonDyer (k : ℕ) : (swinnertonDyer k).natDegree = 2 ^ k := by
  rw [← natDegree_map_eq_of_injective (Int.castRingHom ℝ).injective_int, map_swinnertonDyer_real,
    natDegree_prod_of_monic _ _ fun _ _ ↦ monic_X_add_C _]
  simp only [natDegree_X_add_C, Finset.sum_const, Finset.card_univ, Fintype.card_fun,
    Fintype.card_units_int, Fintype.card_fin, smul_eq_mul, mul_one]

/-- 5.3. The Swinnerton-Dyer polynomials are irreducible over `ℚ`. -/
theorem irreducible_map_swinnertonDyer_rat (k : ℕ) :
    Irreducible ((swinnertonDyer k).map (Int.castRingHom ℚ)) := by
  sorry

/-- 5.3. Modulo every prime the irreducible factors of a Swinnerton-Dyer polynomial have degree
at most `2`. -/
theorem natDegree_le_two_of_mem_normalizedFactors_swinnertonDyer {p : ℕ} [Fact p.Prime]
    (k : ℕ) {g : (ZMod p)[X]}
    (hg : g ∈ normalizedFactors ((swinnertonDyer k).map (Int.castRingHom (ZMod p)))) :
    g.natDegree ≤ 2 := by
  sorry

end Layer5

end Polynomial

/-! ## Layer 6: the reduction algorithm of Lenstra, Lenstra and Lovász -/

section Layer6

open InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-- 6.1. Size reduction: a linearly independent family can be replaced by a size-reduced family
with the same lattice and the same Gram–Schmidt vectors. -/
theorem exists_sizeReduced {b : Fin n → E} (hb : LinearIndependent ℝ b) :
    ∃ b' : Fin n → E, LinearIndependent ℝ b' ∧
      Submodule.span ℤ (Set.range b') = Submodule.span ℤ (Set.range b) ∧
      gramSchmidt ℝ b' = gramSchmidt ℝ b ∧
      ∀ i j : Fin n, j < i → |lllCoefficient b' i j| ≤ 1 / 2 := by
  sorry

/-- 6.2. Exchanging two adjacent vectors changes no other Gram–Schmidt vector. -/
theorem gramSchmidt_comp_swap_of_ne (c : Fin n → E) {j k : Fin n} (hjk : j.val + 1 = k.val)
    {i : Fin n} (hij : i ≠ j) (hik : i ≠ k) :
    gramSchmidt ℝ (c ∘ Equiv.swap j k) i = gramSchmidt ℝ c i := by
  sorry

/-- 6.2. After the exchange of `c j` and `c k`, `k = j + 1`, the Gram–Schmidt vector at `j` is
`c*_k + μ_{kj} c*_j`. -/
theorem gramSchmidt_comp_swap_left (c : Fin n → E) {j k : Fin n} (hjk : j.val + 1 = k.val) :
    gramSchmidt ℝ (c ∘ Equiv.swap j k) j =
      gramSchmidt ℝ c k + lllCoefficient c k j • gramSchmidt ℝ c j := by
  sorry

/-- 6.2. The exchange preserves the product of the two Gram–Schmidt norms, for every family. -/
theorem norm_gramSchmidt_comp_swap_mul (c : Fin n → E) {j k : Fin n}
    (hjk : j.val + 1 = k.val) :
    ‖gramSchmidt ℝ (c ∘ Equiv.swap j k) j‖ * ‖gramSchmidt ℝ (c ∘ Equiv.swap j k) k‖ =
      ‖gramSchmidt ℝ c j‖ * ‖gramSchmidt ℝ c k‖ := by
  sorry

/-- 6.2. The potential `D = ∏ᵢ ‖b*ᵢ‖ ^ (2 (n - 1 - i))` of a family: the product of the Gram
determinants of its proper initial segments. -/
def lllPotential (b : Fin n → E) : ℝ :=
  ∏ i : Fin n, ‖gramSchmidt ℝ b i‖ ^ (2 * (n - 1 - (i : ℕ)))

/-- 6.2. An exchange at a violated Lovász condition multiplies the potential by a factor below
`3/4`. -/
theorem lllPotential_comp_swap_lt {c : Fin n → E} (hc : LinearIndependent ℝ c) {j k : Fin n}
    (hjk : j.val + 1 = k.val)
    (hviol : ‖gramSchmidt ℝ c k‖ ^ 2 <
      (3 / 4 - lllCoefficient c k j ^ 2) * ‖gramSchmidt ℝ c j‖ ^ 2) :
    lllPotential (c ∘ Equiv.swap j k) < 3 / 4 * lllPotential c := by
  sorry

/-- 6.2. The potential of a linearly independent family with integral Gram matrix is at least
`1`. -/
theorem one_le_lllPotential {b : Fin n → E} (hb : LinearIndependent ℝ b)
    (hint : ∀ i j, ∃ z : ℤ, inner ℝ (b i) (b j) = z) : 1 ≤ lllPotential b := by
  sorry

/-- 6.3. Every lattice with a linearly independent generating family has an LLL-reduced basis. -/
theorem exists_isLLLReduced {b : Fin n → E} (hb : LinearIndependent ℝ b) :
    ∃ b' : Fin n → E,
      Submodule.span ℤ (Set.range b') = Submodule.span ℤ (Set.range b) ∧ IsLLLReduced b' := by
  sorry

end Layer6

namespace Polynomial

/-! ## Layer 7: factorization by short lattice vectors -/

section Layer7

/-- 7.1. Hadamard's bound for the resultant of integer polynomials, in squared form. -/
theorem resultant_sq_le (f g : ℤ[X]) :
    resultant f g ^ 2 ≤ (∑ i ∈ f.support, f.coeff i ^ 2) ^ g.natDegree *
      (∑ i ∈ g.support, g.coeff i ^ 2) ^ f.natDegree := by
  sorry

/-- 7.1. Two integer polynomials, not both constant, with a common monic nonconstant factor
modulo `m` and with `‖f‖ ^ deg g * ‖g‖ ^ deg f < m` have a nonconstant common factor over `ℚ`. -/
theorem not_isCoprime_map_of_dvd_mod {f g u : ℤ[X]} {m : ℤ} (hu : u.Monic)
    (hu0 : 0 < u.natDegree) (hdeg : 0 < f.natDegree ∨ 0 < g.natDegree)
    (huf : ∃ w : ℤ[X], C m ∣ f - u * w) (hug : ∃ w : ℤ[X], C m ∣ g - u * w)
    (hm : (∑ i ∈ f.support, f.coeff i ^ 2) ^ g.natDegree *
      (∑ i ∈ g.support, g.coeff i ^ 2) ^ f.natDegree < m ^ 2) :
    ¬ IsCoprime (f.map (Int.castRingHom ℚ)) (g.map (Int.castRingHom ℚ)) := by
  sorry

/-- 7.1. A short multiple of `u` modulo `m` is a multiple of the irreducible `g` that `u` divides
modulo `m`. -/
theorem dvd_of_dvd_mod_of_lt {g b u : ℤ[X]} {m : ℤ} (hu : u.Monic) (hu0 : 0 < u.natDegree)
    (hg : Irreducible g) (hug : ∃ w : ℤ[X], C m ∣ g - u * w)
    (hub : ∃ w : ℤ[X], C m ∣ b - u * w)
    (hm : (∑ i ∈ g.support, g.coeff i ^ 2) ^ b.natDegree *
      (∑ i ∈ b.support, b.coeff i ^ 2) ^ g.natDegree < m ^ 2) :
    g ∣ b := by
  sorry

/-- 7.2. The factor lattice: the integer polynomials of degree `< j` that are divisible by `u`
modulo `m`. -/
def factorLattice (u : ℤ[X]) (m : ℤ) (j : ℕ) : Submodule ℤ ℤ[X] :=
  Polynomial.degreeLT ℤ j ⊓ (Ideal.span {u, C m}).restrictScalars ℤ

/-- 7.2. Membership in the factor lattice. Proved. -/
theorem mem_factorLattice {u : ℤ[X]} {m : ℤ} {j : ℕ} {b : ℤ[X]} :
    b ∈ factorLattice u m j ↔ b.degree < j ∧ ∃ w : ℤ[X], C m ∣ b - u * w := by
  simp only [factorLattice, Submodule.mem_inf, Polynomial.mem_degreeLT,
    Submodule.restrictScalars_mem, Ideal.mem_span_pair]
  refine and_congr Iff.rfl ⟨?_, ?_⟩
  · rintro ⟨a, c, rfl⟩
    exact ⟨a, ⟨c, by ring⟩⟩
  · rintro ⟨w, c, hc⟩
    exact ⟨w, c, by linear_combination -hc⟩

/-- 7.2. The factor lattice of a monic `u` of degree `d ≤ j` is spanned by the `u * X ^ i` with
`i < j - d` and the `m * X ^ i` with `i < d`. -/
theorem factorLattice_eq_span {u : ℤ[X]} (hu : u.Monic) (m : ℤ) {j : ℕ}
    (hj : u.natDegree ≤ j) :
    factorLattice u m j = Submodule.span ℤ
      (Set.range (fun i : Fin (j - u.natDegree) ↦ u * X ^ (i : ℕ)) ∪
        Set.range (fun i : Fin u.natDegree ↦ C m * X ^ (i : ℕ))) := by
  sorry

/-- 7.3. The coefficient vector of an integer polynomial in Euclidean `j`-space. -/
def coeffVector (j : ℕ) (f : ℤ[X]) : EuclideanSpace ℝ (Fin j) :=
  WithLp.toLp 2 fun i ↦ (f.coeff i : ℝ)

/-- 7.3. The first vector of an LLL-reduced basis of the factor lattice is a multiple of the
irreducible `g` that `u` divides modulo `m`, once `m` is large. -/
theorem dvd_of_isLLLReduced_factorLattice {u g : ℤ[X]} {m : ℤ} {j : ℕ} (hj : 0 < j)
    (hu : u.Monic) (hu0 : 0 < u.natDegree) (hg : Irreducible g) (hgj : g.natDegree < j)
    (hug : ∃ w : ℤ[X], C m ∣ g - u * w) {b : Fin j → ℤ[X]}
    (hspan : Submodule.span ℤ (Set.range b) = factorLattice u m j)
    (hred : IsLLLReduced fun i ↦ coeffVector j (b i))
    (hm : 2 ^ ((j - 1) * g.natDegree) *
      (∑ i ∈ g.support, g.coeff i ^ 2) ^ (j - 1 + g.natDegree) < m ^ 2) :
    g ∣ b ⟨0, hj⟩ := by
  sorry

/-- 7.3. With `j = deg g + 1` the first vector of an LLL-reduced basis of the factor lattice is
`± g`. -/
theorem associated_of_isLLLReduced_factorLattice {u g : ℤ[X]} {m : ℤ} (hu : u.Monic)
    (hu0 : 0 < u.natDegree) (hg : Irreducible g) (hug : ∃ w : ℤ[X], C m ∣ g - u * w)
    {b : Fin (g.natDegree + 1) → ℤ[X]}
    (hspan : Submodule.span ℤ (Set.range b) = factorLattice u m (g.natDegree + 1))
    (hred : IsLLLReduced fun i ↦ coeffVector (g.natDegree + 1) (b i))
    (hm : 2 ^ (g.natDegree * g.natDegree) *
      (∑ i ∈ g.support, g.coeff i ^ 2) ^ (2 * g.natDegree) < m ^ 2) :
    Associated (b 0) g := by
  sorry

end Layer7

/-! ## Layer 8: the norm method over a simple algebraic extension -/

section Layer8

variable {K : Type*} [Field K] {P : K[X]}

/-- 8.1. The lift of a polynomial over `K[y]/(P)` to a bivariate polynomial over `K`: every
coefficient is replaced by its representative of degree `< deg P`. In `K[X][X]` the outer variable
is `y` and the inner variable is `x`. -/
def normLift (hP : P.Monic) (f : (AdjoinRoot P)[X]) : K[X][X] :=
  ∑ j ∈ f.support, (AdjoinRoot.modByMonicHom hP (f.coeff j)).map C * C (X ^ j)

/-- 8.1. Evaluating the outer variable `y` of the lift at the root of `P` returns `f`.
Proved. -/
theorem eval_map_normLift (hP : P.Monic) (f : (AdjoinRoot P)[X]) :
    ((normLift hP f).map (mapRingHom (AdjoinRoot.of P))).eval (C (AdjoinRoot.root P)) = f := by
  have key : ∀ r : K[X], ((r.map C).map (mapRingHom (AdjoinRoot.of P))).eval
      (C (AdjoinRoot.root P)) = C (AdjoinRoot.mk P r) := fun r ↦ by
    have hc : (mapRingHom (AdjoinRoot.of P)).comp C = C.comp (AdjoinRoot.of P) :=
      RingHom.ext fun a ↦ by rw [RingHom.comp_apply, coe_mapRingHom, map_C, RingHom.comp_apply]
    rw [Polynomial.map_map, eval_map, hc, ← AdjoinRoot.aeval_eq, aeval_def,
      AdjoinRoot.algebraMap_eq, hom_eval₂]
  rw [normLift, Polynomial.map_sum, eval_finsetSum]
  conv_rhs => rw [f.as_sum_support_C_mul_X_pow]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [Polynomial.map_mul, eval_mul, key, AdjoinRoot.mk_leftInverse hP, Polynomial.map_C, eval_C,
    coe_mapRingHom, Polynomial.map_pow, map_X]

/-- 8.1. The norm of a polynomial over `K[y]/(P)`: the resultant with respect to `y` of `P` and
the lift. -/
def adjoinRootNorm (hP : P.Monic) (f : (AdjoinRoot P)[X]) : K[X] :=
  resultant (P.map C) (normLift hP f)

/-- 8.1. The norm is the product of the conjugates over the roots of `P` in a splitting field. -/
theorem map_adjoinRootNorm_eq_prod (hP : P.Monic) (f : (AdjoinRoot P)[X]) {Ω : Type*}
    [Field Ω] [Algebra K Ω] (hsplit : (P.aroots Ω).card = P.natDegree) :
    (adjoinRootNorm hP f).map (algebraMap K Ω) =
      ((P.aroots Ω).map fun β ↦
        ((normLift hP f).map (mapRingHom (algebraMap K Ω))).eval (C β)).prod := by
  sorry

/-- 8.1. The norm is multiplicative. -/
theorem adjoinRootNorm_mul (hP : P.Monic) (f g : (AdjoinRoot P)[X]) :
    adjoinRootNorm hP (f * g) = adjoinRootNorm hP f * adjoinRootNorm hP g := by
  sorry

/-- 8.1. The norm of a polynomial with coefficients in `K` is its `deg P`-th power. -/
theorem adjoinRootNorm_map (hP : P.Monic) (g : K[X]) :
    adjoinRootNorm hP (g.map (algebraMap K (AdjoinRoot P))) = g ^ P.natDegree := by
  sorry

/-- 8.2. Every polynomial divides its norm, for every monic `P`. -/
theorem dvd_map_adjoinRootNorm (hP : P.Monic) (f : (AdjoinRoot P)[X]) :
    f ∣ (adjoinRootNorm hP f).map (algebraMap K (AdjoinRoot P)) := by
  sorry

/-- 8.2. The norm of an irreducible polynomial is, up to a unit, a power of an irreducible
polynomial over `K`, which `f` divides. -/
theorem exists_irreducible_associated_adjoinRootNorm_pow (hP : P.Monic)
    [Fact (Irreducible P)] {f : (AdjoinRoot P)[X]} (hf : Irreducible f) :
    ∃ (G : K[X]) (k : ℕ), Irreducible G ∧ f ∣ G.map (algebraMap K (AdjoinRoot P)) ∧ 0 < k ∧
      Associated (adjoinRootNorm hP f) (G ^ k) := by
  sorry

/-- 8.3. For separable `P` and separable `f`, the norm of `f (x - s α)` is squarefree for all but
finitely many `s ∈ K`. -/
theorem finite_setOf_not_squarefree_adjoinRootNorm_comp (hP : P.Monic)
    [Fact (Irreducible P)] (hPsep : P.Separable) {f : (AdjoinRoot P)[X]} (hf : f.Separable) :
    {s : K | ¬ Squarefree (adjoinRootNorm hP
      (f.comp (X - C (algebraMap K (AdjoinRoot P) s * AdjoinRoot.root P))))}.Finite := by
  sorry

variable [DecidableEq K] [DecidableEq (AdjoinRoot P)]

/-- 8.4. If the norm of `f` is squarefree, then `f` is, up to a unit, the product of its gcds
with the irreducible factors of the norm. -/
theorem associated_prod_gcd_of_squarefree_adjoinRootNorm (hP : P.Monic)
    [Fact (Irreducible P)] {f : (AdjoinRoot P)[X]}
    (hN : Squarefree (adjoinRootNorm hP f)) :
    Associated f ((normalizedFactors (adjoinRootNorm hP f)).map
      fun G ↦ gcd f (G.map (algebraMap K (AdjoinRoot P)))).prod := by
  sorry

/-- 8.4. If the norm of `f` is squarefree, these gcds are irreducible. -/
theorem irreducible_gcd_of_squarefree_adjoinRootNorm (hP : P.Monic)
    [Fact (Irreducible P)] {f : (AdjoinRoot P)[X]}
    (hN : Squarefree (adjoinRootNorm hP f)) {G : K[X]}
    (hG : G ∈ normalizedFactors (adjoinRootNorm hP f)) :
    Irreducible (gcd f (G.map (algebraMap K (AdjoinRoot P)))) := by
  sorry

end Layer8

end Polynomial

-- Library declarations whose exact form the statements and routes of the README depend on.
#check @UniqueFactorizationMonoid.normalizedFactors
#check @Polynomial.expand_contract
#check @polynomial_expand_eq
#check @PerfectField.separable_of_irreducible
#check @PerfectField.separable_iff_squarefree
#check @Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X
#check @TauCeti.FiniteField.mem_frobeniusFixedSubalgebra
#check @Polynomial.discr
#check @Polynomial.primPart
#check @Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff
#check @Polynomial.norm_coeff_le_choose_mul_mahlerMeasure_of_one_le_mahlerMeasure
#check @Polynomial.resultant
#check @InnerProductSpace.gramSchmidt_orthogonal
#check @Matrix.gram

end TauCetiRoadmap.FactorizationOfPolynomials
