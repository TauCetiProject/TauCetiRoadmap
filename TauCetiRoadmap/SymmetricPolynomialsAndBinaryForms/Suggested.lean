import Mathlib
import TauCeti.Data.Fintype.Fiber
import TauCeti.LinearAlgebra.SymmetricAlgebra.Derivation.Jacobian
import TauCeti.LinearAlgebra.SymmetricAlgebra.Homogeneous
import TauCeti.RepresentationTheory.Pseudoreflection
import TauCeti.RepresentationTheory.SymmetricAlgebra.Basic
import TauCeti.RingTheory.MvPolynomial.LinearSubst
import TauCeti.RingTheory.MvPolynomial.Symmetric.Alternant
import TauCeti.RingTheory.MvPolynomial.Symmetric.Complete.Elementary
import TauCeti.RingTheory.MvPolynomial.Symmetric.NewtonIdentities

/-!
# Symmetric polynomials and binary forms: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the algebraic independence of the complete
homogeneous polynomials `hsymmAlgHom_injective` and of the power sums `psumAlgHom_injective`,
which with the proved generation statements below give the presentations of the symmetric
polynomials on these families; Waring's formula
`psum_eq_sum_esymmPart`, a sum over Mathlib's partitions, and its form in the complete homogeneous
polynomials `psum_eq_sum_hsymmPart`; the division of alternating polynomials by the Vandermonde
polynomial `IsAlternating.existsUnique_eq_alternant_mul` and the invariants of the alternating
group `existsUnique_add_mul_alternant`; the converse of the Chevalley–Shephard–Todd theorem
`pseudoreflectionSubgroup_eq_top_of_isBasicInvariants` with the product and the sum of the
degrees (`prod_degrees_eq_natCard`, `sum_degrees_eq_add_card_pseudoreflections`); Hilbert's
finiteness theorem `fg_formInvariants`; the description of the invariants of binary forms by the
raising and lowering derivations `mem_formInvariants_two_iff`; the Cayley–Sylvester formula
`finrank_binaryInvariantsOfDegree` and Hermite reciprocity
`finrank_binaryInvariantsOfDegree_comm`; and the invariant algebra of the binary quartic
`formInvariants_two_four`. The other statements with `sorry` support them: the integral
counterexample `esymm_two_notMem_adjoin_psum`, the integrality of the Waring coefficients
`prod_factorial_count_dvd`, the rank over a homogeneous system of
parameters `algebraicIndependent_and_finrank_adjoin_eq_prod`, the two Jacobian statements
`jacobian_ne_zero_of_surjective_aeval` and `isUnit_det_pderiv_of_aeval_eq`, and the invariant
algebras of the binary quadratic and cubic (`formInvariants_two_two`,
`formInvariants_two_three`).

Six statements are proved here; they are API and not targets: the generation of the symmetric
polynomials by the complete homogeneous polynomials `hsymmAlgHom_surjective` (the relations
between the `eᵢ` and the `hᵢ`, Tau Ceti's `TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm`,
then Mathlib's fundamental theorem) and by the power sums `psumAlgHom_surjective` (Tau Ceti's
`Multiset.esymm_mem_of_sum_map_pow_mem`, then the fundamental theorem), the determination of a
tuple by its power sums `exists_perm_of_sum_pow_eq` (Newton's identities for a multiset, Tau Ceti's
`Multiset.mul_esymm_eq_sum`, then the roots of `∏ (X - aᵢ)` and Tau Ceti's
`Function.exists_perm_of_map_univ_eq`), `isAlternating_alternant` (one rewrite by Tau Ceti's
`TauCeti.rename_alternant`) and the discriminants in two and three variables
`sq_alternant_fin_two` and `sq_alternant_fin_three` (an expansion closed by `ring`).

The README's other targets are stated there in prose:
* the isomorphism `R[Y₁, …, Yₙ] ≃ R[x]^{S_σ}` onto the complete homogeneous polynomials and the
  algebraic independence of `h₁, …, hₙ` and of `p₁, …, pₙ` (1.1, 1.2): one step from injectivity
  and the proved surjectivity;
* Newton's identity `k hₖ = ∑ p_{k-i} hᵢ` (1.1): SymmetricFunctions 1.4 under the specialization
  of SchurWeyl 7.5;
* the closure properties of alternating polynomials and the symmetry of `Δ²` (3.1): one step from
  the definition;
* the divisibility of an alternating polynomial by `xᵢ - xⱼ` (3.1) and the regularity of `Δ`
  (3.2): steps of the route of 3.2;
* the existence of the decomposition of 3.3 for `n ≤ 1`: the case `h = 0`;
* the Hilbert series of `Sym W` (4.1) and the comparison of the degrees of a group and a subgroup
  (4.2): steps of the routes of 4.1 and 4.4;
* the vanishing of derivations over the invariants away from the inertia, the chain rule for
  Jacobians and the Jacobian criterion along a ring map (4.3): steps of the routes of 4.3 and 4.5;
* the equivalence form of the Chevalley–Shephard–Todd theorem (4.4): the converse with Tau Ceti's
  forward direction;
* the Jacobian factorization `J = c ∏ ℓ_H^(e_H - 1)` (4.5): a step of the route of 4.5;
* the coaction of the coordinate ring of `SLₙ` on the coefficients of the generic form and the
  density of the rational points of `SLₙ` (5.1): steps of the route;
* the `sl₂` relations of the raising and lowering derivations (5.2): a step of the route of 5.3;
* the symmetry of the number of partitions in a box (5.3): PeckOrdersAndGaussianUnimodality 4.2
  with ArithmeticStatisticsPartIV 3.2;
* the invariant algebra of the binary linear form (5.4): a case of 5.3.

Conventions. The symmetric polynomials are Mathlib's `MvPolynomial.esymm`, `MvPolynomial.hsymm`
and `MvPolynomial.psum` in `MvPolynomial.symmetricSubalgebra`, with the fundamental theorem in
the form of `MvPolynomial.esymmAlgHom`. Partitions are Mathlib's `Nat.Partition`, a multiset
`parts` of positive integers of sum `k`; `MvPolynomial.esymmPart` and `MvPolynomial.hsymmPart` are
the products of the `eᵢ` and of the `hᵢ` over the parts, with multiplicity, and the number of
parts equal to `i` is `Multiset.count`. Permutations of the variables act by `MvPolynomial.rename`
and the Vandermonde polynomial `Δ = ∏_{i<j} (xⱼ - xᵢ)` is Tau Ceti's `TauCeti.alternant` for the
exponents `0, …, n - 1`. For a representation `ρ` of a finite group on a finite-dimensional space
`V`, the polynomial functions on `V` are `SymmetricAlgebra K (Module.Dual K V)`, graded by Tau
Ceti's `TauCeti.SymmetricAlgebra.homogeneousSubmodule`; the invariants are Tau Ceti's
`Representation.symmetricAlgebraInvariants` of `ρ.dual`, the subgroup generated by the
pseudoreflections is `Representation.pseudoreflectionSubgroup`, and Jacobians are
`SymmetricAlgebra.jacobian` in a basis of the dual and `MvPolynomial.pderiv` in a polynomial ring.
A form of degree `d` in `n` variables is an element of `MvPolynomial.homogeneousSubmodule`, the
group `Matrix.SpecialLinearGroup` acts on forms by Tau Ceti's `MvPolynomial.linearSubst`, and the
derivations of the coefficient ring are built with `MvPolynomial.mkDerivation`. The definitions
carry no `sorry`.

Supplier lemmas that a route uses and that lie in Mathlib or in an imported Tau Ceti module are
checked by `#check` at the end of the layer that uses them. Supplier lemmas of Tau Ceti that
occur in no statement are named, with their files, in the docstrings of the statements whose
routes use them; Tau Ceti's `TauCeti.sum_card_smul_psumPart_partition`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/Basic.lean`), the expansion of `n! hₙ` in
power sums that 1.4 of the README names and does not restate, is used by no statement.

`IsBasicInvariants` is a verbatim copy of the definition of ReflectionInvariantTheory §2.1, and
`BinaryQuartic`, `BinaryQuartic.invI` and `BinaryQuartic.invJ` are verbatim copies of the
definitions of ArithmeticStatisticsPartI §0.3, so that the theorems of those roadmaps apply here as
stated. The declarations live in the namespace `TauCetiRoadmap.SymmetricPolynomialsAndBinaryForms`;
in Tau Ceti they belong to the namespace `TauCeti` or to the namespaces of the objects they are
about.
-/

noncomputable section

namespace TauCetiRoadmap.SymmetricPolynomialsAndBinaryForms

open MvPolynomial

/-! ## Local copies of definitions owned by other roadmaps -/

section LocalCopies

open TauCeti.SymmetricAlgebra

/-- `f₁, …, fₙ` is a **system of basic invariants** of `ρ`, of degrees `d₁, …, dₙ`: each `fᵢ` is a
homogeneous invariant polynomial function on `V` of degree `dᵢ`, and `Xᵢ ↦ fᵢ` is an isomorphism
from the polynomial ring `K[X₁, …, Xₙ]` onto the invariant ring `Sym(V*)^G`.

Verbatim copy of the definition of ReflectionInvariantTheory §2.1. -/
def IsBasicInvariants {K G V : Type*} [Field K] [Group G] [AddCommGroup V] [Module K V]
    (ρ : Representation K G V) {n : ℕ} (f : Fin n → ρ.dual.symmetricAlgebraInvariants)
    (d : Fin n → ℕ) : Prop :=
  (∀ i, (f i : SymmetricAlgebra K (Module.Dual K V)) ∈
      homogeneousSubmodule K (Module.Dual K V) (d i)) ∧
    Function.Bijective (MvPolynomial.aeval (R := K) f)

/-- Ordinary binary quartic coefficients, in descending x-degree.

Verbatim copy of the definition of ArithmeticStatisticsPartI §0.3. -/
abbrev BinaryQuartic (R : Type*) := Fin 5 → R

namespace BinaryQuartic
variable {R : Type*} [CommRing R]

/-- The degree-two invariant in the ordinary coefficient convention.

Verbatim copy of the definition of ArithmeticStatisticsPartI §0.3. -/
def invI (f : BinaryQuartic R) : R := 12 * f 0 * f 4 - 3 * f 1 * f 3 + f 2 ^ 2

/-- The degree-three invariant in the ordinary coefficient convention.

Verbatim copy of the definition of ArithmeticStatisticsPartI §0.3. -/
def invJ (f : BinaryQuartic R) : R :=
  72 * f 0 * f 2 * f 4 + 9 * f 1 * f 2 * f 3 - 27 * f 0 * f 3 ^ 2
    - 27 * f 4 * f 1 ^ 2 - 2 * f 2 ^ 3

end BinaryQuartic

end LocalCopies

/-! ## Layer 1: generators of the symmetric polynomials -/

section Generators

variable (σ R : Type*) [Fintype σ] [DecidableEq σ] [CommRing R] (n : ℕ)

/-- The algebra homomorphism `R[Y₁, …, Yₙ] → R[x_σ]^{S_σ}` sending `Yᵢ` to the complete
homogeneous symmetric polynomial `hᵢ`. -/
def hsymmAlgHom : MvPolynomial (Fin n) R →ₐ[R] symmetricSubalgebra σ R :=
  aeval fun i ↦ ⟨hsymm σ R (i + 1), hsymm_isSymmetric σ R _⟩

/-- The algebra homomorphism `R[Y₁, …, Yₙ] → R[x_σ]^{S_σ}` sending `Yᵢ` to the power sum `pᵢ`. -/
def psumAlgHom : MvPolynomial (Fin n) R →ₐ[R] symmetricSubalgebra σ R :=
  aeval fun i ↦ ⟨psum σ R (i + 1), psum_isSymmetric σ R _⟩

variable {σ R n}

/-- **The complete homogeneous polynomials are algebraically independent** (1.1): for
`n ≤ |σ|`, `Yᵢ ↦ hᵢ` is injective, over every commutative ring. Macdonald, I (2.8) and its
Remark, p. 22, over `ℤ` and for `n = |σ|`. The route inverts the relations between the `eᵢ` and
the `hᵢ` in the polynomial ring `R[Y]`, with Tau Ceti's
`TauCeti.mk_hsymm_mul_mk_neg_one_pow_mul_esymm_eq_one`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/Elementary.lean`). -/
theorem hsymmAlgHom_injective (hn : n ≤ Fintype.card σ) :
    Function.Injective (hsymmAlgHom σ R n) := by
  sorry

/-- **The complete homogeneous polynomials generate** (1.1): for `|σ| ≤ n`, every symmetric
polynomial is a polynomial in `h₁, …, hₙ`, over every commutative ring. Macdonald, I (2.8) and
its Remark, p. 22, over `ℤ` and for `n = |σ|`; proved API. By Tau Ceti's relations
`TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/Elementary.lean`) and induction, each `eₖ`
with `k ≤ n` is a polynomial in `h₁, …, hₙ`; then Mathlib's fundamental theorem. -/
theorem hsymmAlgHom_surjective (hn : Fintype.card σ ≤ n) :
    Function.Surjective (hsymmAlgHom σ R n) := by
  classical
  set T : Subalgebra R (MvPolynomial σ R) :=
    ((hsymmAlgHom σ R n).range).map (symmetricSubalgebra σ R).val
  have hh : ∀ m, m < n → hsymm σ R (m + 1) ∈ T := fun m hm =>
    ⟨⟨hsymm σ R (m + 1), hsymm_isSymmetric σ R _⟩, ⟨X ⟨m, hm⟩, by simp [hsymmAlgHom]⟩, rfl⟩
  have hneg : ∀ j : ℕ, (-1 : MvPolynomial σ R) ^ j ∈ T := fun j =>
    pow_mem (neg_mem (one_mem T)) j
  have he : ∀ k, k ≤ n → esymm σ R k ∈ T := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
    intro hk
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · rw [esymm_zero]; exact one_mem T
    have h0 : (if k = 0 then (1 : MvPolynomial σ R) else 0) = 0 := by simp [hk0.ne']
    have h := TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm (σ := σ) R k
    rw [h0, Finset.sum_range_succ', hsymm_zero, one_mul, Nat.sub_zero] at h
    have hS : (∑ r ∈ Finset.range k, hsymm σ R (r + 1) *
        ((-1) ^ (k - (r + 1)) * esymm σ R (k - (r + 1)))) ∈ T :=
      sum_mem fun r hr => by
        rw [Finset.mem_range] at hr
        exact mul_mem (hh r (by omega)) (mul_mem (hneg _) (ih _ (by omega) (by omega)))
    have h1 : (-1 : MvPolynomial σ R) ^ k * esymm σ R k ∈ T := by
      rw [eq_neg_of_add_eq_zero_right h]
      exact neg_mem hS
    have h2 : esymm σ R k = (-1 : MvPolynomial σ R) ^ k * ((-1) ^ k * esymm σ R k) := by
      rw [← mul_assoc, ← mul_pow, neg_mul_neg, one_mul, one_pow, one_mul]
    rw [h2]
    exact mul_mem (hneg k) h1
  rintro ⟨p, hpS⟩
  obtain ⟨f, hf⟩ := esymmAlgHom_surjective R hn ⟨p, hpS⟩
  have hf' : (esymmAlgHom σ R n f : MvPolynomial σ R) = p := by rw [hf]
  rw [esymmAlgHom_apply] at hf'
  have hpT : p ∈ T := by
    rw [← hf']
    have hgen : Set.range (fun i : Fin n => esymm σ R (i + 1)) ⊆ T := by
      rintro _ ⟨i, rfl⟩
      exact he _ (by omega)
    exact Algebra.adjoin_le hgen (by rw [Algebra.adjoin_range_eq_range_aeval]; exact ⟨f, rfl⟩)
  obtain ⟨q, ⟨r, hr⟩, rfl⟩ := hpT
  exact ⟨r, hr⟩

/-- **The power sums are algebraically independent** (1.2): for `n ≤ |σ|`, `Yᵢ ↦ pᵢ` is injective
whenever `n!` is a non-zero-divisor of `R`; in particular over `ℤ`. Macdonald, I (2.12), p. 24, over
`ℚ`. -/
theorem psumAlgHom_injective (hn : n ≤ Fintype.card σ) (hR : IsRegular ((n.factorial : ℕ) : R)) :
    Function.Injective (psumAlgHom σ R n) := by
  sorry

omit [DecidableEq σ] in
/-- **The power sums generate** (1.2): for `|σ| ≤ n`, every symmetric polynomial is a polynomial in
`p₁, …, pₙ` whenever `|σ|!` is a unit of `R`. Bourbaki, Algebra IV §6 no. 4, Proposition 3(a),
p. A.IV.71, for formal power series; proved API. Tau Ceti's
`Multiset.esymm_mem_of_sum_map_pow_mem`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/NewtonIdentities.lean`) puts each `eₖ` in the
subalgebra generated by the power sums; then Mathlib's fundamental theorem. The case of
`ℚ`-algebras is `TauCeti.adjoin_psum_Icc_eq_symmetricSubalgebra`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/Basis.lean`). -/
theorem psumAlgHom_surjective (hn : Fintype.card σ ≤ n)
    (hR : IsUnit ((Fintype.card σ).factorial : R)) : Function.Surjective (psumAlgHom σ R n) := by
  classical
  set T : Subalgebra R (MvPolynomial σ R) :=
    ((psumAlgHom σ R n).range).map (symmetricSubalgebra σ R).val
  have hp : ∀ j, 0 < j → j ≤ Fintype.card σ → psum σ R j ∈ T := by
    intro j hj hjn
    obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
    exact ⟨⟨psum σ R (m + 1), psum_isSymmetric σ R _⟩, ⟨X ⟨m, by omega⟩, by simp [psumAlgHom]⟩, rfl⟩
  have he : ∀ k, esymm σ R k ∈ T := by
    intro k
    have := Multiset.esymm_mem_of_sum_map_pow_mem (K := R) (T := T)
      ((Finset.univ : Finset σ).val.map (X : σ → MvPolynomial σ R)) (by simpa using hR)
      (fun j hj hjn => by
        have h := hp j hj (by simpa using hjn)
        simpa [psum, Multiset.map_map] using h) k
    rw [esymm_eq_multiset_esymm]
    exact this
  rintro ⟨p, hpS⟩
  obtain ⟨f, hf⟩ := esymmAlgHom_surjective R hn ⟨p, hpS⟩
  have hf' : (esymmAlgHom σ R n f : MvPolynomial σ R) = p := by rw [hf]
  rw [esymmAlgHom_apply] at hf'
  have hpT : p ∈ T := by
    rw [← hf']
    have hgen : Set.range (fun i : Fin n => esymm σ R (i + 1)) ⊆ T := by
      rintro _ ⟨i, rfl⟩
      exact he _
    exact Algebra.adjoin_le hgen (by rw [Algebra.adjoin_range_eq_range_aeval]; exact ⟨f, rfl⟩)
  obtain ⟨q, ⟨r, hr⟩, rfl⟩ := hpT
  exact ⟨r, hr⟩

/-- **Integral power sums do not generate** (1.2, negative control): `e₂ = (p₁² - p₂)/2` in two
variables is not an integral polynomial in `p₁, p₂`. Macdonald, I (2.12), p. 24, for `h₂`. -/
theorem esymm_two_notMem_adjoin_psum :
    esymm (Fin 2) ℤ 2 ∉ Algebra.adjoin ℤ {psum (Fin 2) ℤ 1, psum (Fin 2) ℤ 2} := by
  sorry

/-- **Power sums determine a tuple up to order** (1.3): in an integral domain with `n! ≠ 0`, if
`∑ aᵢ^k = ∑ bᵢ^k` for `1 ≤ k ≤ n` then `b` is a permutation of `a`; proved API. Bourbaki,
Algebra IV §6 no. 4, part (b) of the Corollary to Proposition 3, p. A.IV.72. The proof is
Newton's identities for a multiset, Tau Ceti's `Multiset.mul_esymm_eq_sum`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/NewtonIdentities.lean`), which give equal elementary
symmetric functions since `k ≠ 0` in `D` for `1 ≤ k ≤ n`; then `∏ (X - aᵢ) = ∏ (X - bᵢ)`, equal
multisets of roots, and Tau Ceti's `Function.exists_perm_of_map_univ_eq`
(`TauCeti/Data/Fintype/Fiber.lean`). -/
theorem exists_perm_of_sum_pow_eq {D : Type*} [CommRing D] [IsDomain D] {n : ℕ}
    (hn : (n.factorial : D) ≠ 0) {a b : Fin n → D}
    (h : ∀ k ∈ Finset.Icc 1 n, ∑ i, a i ^ k = ∑ i, b i ^ k) :
    ∃ τ : Equiv.Perm (Fin n), b = a ∘ τ := by
  classical
  set s : Multiset D := Finset.univ.val.map a
  set t : Multiset D := Finset.univ.val.map b
  have hs : Multiset.card s = n := by simp [s]
  have ht : Multiset.card t = n := by simp [t]
  have hp : ∀ k, 1 ≤ k → k ≤ n → (s.map (· ^ k)).sum = (t.map (· ^ k)).sum := by
    intro k h1 h2
    have := h k (Finset.mem_Icc.2 ⟨h1, h2⟩)
    simp only [s, t, Multiset.map_map]
    exact this
  have he : ∀ k, s.esymm k = t.esymm k := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · simp
    rcases lt_or_ge n k with hk | hk
    · rw [Multiset.esymm_of_card_lt (hs ▸ hk), Multiset.esymm_of_card_lt (ht ▸ hk)]
    have hkne : (k : D) ≠ 0 := fun h0 => hn (by
      obtain ⟨c, hc⟩ := Nat.dvd_factorial hk0 hk
      rw [hc, Nat.cast_mul, h0, zero_mul])
    apply mul_left_cancel₀ hkne
    rw [Multiset.mul_esymm_eq_sum, Multiset.mul_esymm_eq_sum]
    congr 1
    refine Finset.sum_congr rfl fun x hx => ?_
    obtain ⟨hx1, hx2⟩ := Finset.mem_filter.1 hx
    have hx1 : x.1 + x.2 = k := Finset.HasAntidiagonal.mem_antidiagonal.1 hx1
    rw [ih x.1 hx2, hp x.2 (by omega) (by omega)]
  have hprod : (s.map fun x => Polynomial.X - Polynomial.C x).prod =
      (t.map fun x => Polynomial.X - Polynomial.C x).prod := by
    rw [Multiset.prod_X_sub_X_eq_sum_esymm, Multiset.prod_X_sub_X_eq_sum_esymm, hs, ht]
    simp [he]
  have hst : s = t := by
    have := congrArg Polynomial.roots hprod
    rwa [Polynomial.roots_multiset_prod_X_sub_C, Polynomial.roots_multiset_prod_X_sub_C] at this
  obtain ⟨τ, hτ⟩ := Function.exists_perm_of_map_univ_eq hst.symm
  exact ⟨τ, hτ.symm⟩

-- Route tools of Layers 1 and 2 (Mathlib): the fundamental theorem for the `eᵢ` and Newton's
-- identities between the `eᵢ` and the `pᵢ`.
#check @MvPolynomial.esymmAlgHom_injective
#check @MvPolynomial.esymmAlgHom_surjective
#check @MvPolynomial.esymmAlgEquiv
#check @MvPolynomial.mul_esymm_eq_sum
#check @MvPolynomial.psum_eq_mul_esymm_sub_sum

end Generators

/-! ## Layer 2: Waring's formula -/

section Waring

/-- The Waring coefficient `k (ℓ - 1)! / ∏ᵢ mᵢ!` of a partition `μ` of `k` with `ℓ` parts, `mᵢ` of
them equal to `i`, as a natural-number quotient; it is exact by `prod_factorial_count_dvd`. -/
def waringCoeff {k : ℕ} (μ : Nat.Partition k) : ℕ :=
  k * (μ.parts.card - 1).factorial / ∏ i ∈ μ.parts.toFinset, (μ.parts.count i).factorial

/-- **Integrality of the Waring coefficients** (2.1): `∏ᵢ mᵢ!` divides `k (ℓ - 1)!` for every
partition of `k`, with `ℓ` parts, `mᵢ` of them equal to `i`. -/
theorem prod_factorial_count_dvd {k : ℕ} (μ : Nat.Partition k) :
    ∏ i ∈ μ.parts.toFinset, (μ.parts.count i).factorial ∣ k * (μ.parts.card - 1).factorial := by
  sorry

variable (σ R : Type*) [Fintype σ] [DecidableEq σ] [CommRing R]

/-- **Waring's formula** (2.2): for `k ≥ 1`, in any number of variables and over every commutative
ring, `pₖ = ∑_μ (-1)^(k + ℓ(μ)) (k (ℓ(μ) - 1)! / ∏ᵢ mᵢ(μ)!) e_μ`, the sum over the partitions `μ`
of `k`, with `e_μ` Mathlib's `MvPolynomial.esymmPart`. Derived from Macdonald, I (2.10′), p. 23. -/
theorem psum_eq_sum_esymmPart {k : ℕ} (hk : 1 ≤ k) :
    psum σ R k = ∑ μ : Nat.Partition k,
      ((-1) ^ (k + μ.parts.card) * (waringCoeff μ : ℤ)) • esymmPart σ R μ := by
  sorry

/-- **Waring's formula in the complete homogeneous polynomials** (2.2): for `k ≥ 1`,
`pₖ = ∑_μ (-1)^(ℓ(μ) + 1) (k (ℓ(μ) - 1)! / ∏ᵢ mᵢ(μ)!) h_μ`, with `h_μ` Mathlib's
`MvPolynomial.hsymmPart`. Derived from Macdonald, I (2.10), p. 23. -/
theorem psum_eq_sum_hsymmPart {k : ℕ} (hk : 1 ≤ k) :
    psum σ R k = ∑ μ : Nat.Partition k,
      ((-1) ^ (μ.parts.card + 1) * (waringCoeff μ : ℤ)) • hsymmPart σ R μ := by
  sorry

-- Route tool of Layer 2: the multinomial coefficient as an exact quotient of factorials (Mathlib).
#check @Nat.multinomial_spec

end Waring

/-! ## Layer 3: alternating polynomials -/

section Alternating

variable {σ R : Type*} [Fintype σ] [DecidableEq σ] [CommRing R]

/-- A polynomial is **alternating** if permuting the variables by `π` multiplies it by the sign
of `π`. -/
def IsAlternating (f : MvPolynomial σ R) : Prop :=
  ∀ π : Equiv.Perm σ, rename π f = ((Equiv.Perm.sign π : ℤˣ) : ℤ) • f

variable (R) in
/-- Alternants are alternating (3.1): proved API of `IsAlternating`. -/
theorem isAlternating_alternant (α : σ → ℕ) : IsAlternating (TauCeti.alternant σ R α) :=
  fun π ↦ by rw [TauCeti.rename_alternant, Units.smul_def]

/-- **Alternating polynomials are divisible by the Vandermonde polynomial** (3.2): if `2` is a
non-zero-divisor of `R`, every alternating `f` is `Δ g` for exactly one `g`, and `g` is symmetric,
where `Δ = ∏_{i<j} (xⱼ - xᵢ)`. Prasolov, Theorem 3.1.2, p. 81, for the existence of a symmetric
`g`; the uniqueness is the regularity of `Δ`. -/
theorem IsAlternating.existsUnique_eq_alternant_mul {n : ℕ} (h2 : IsRegular (2 : R))
    {f : MvPolynomial (Fin n) R} (hf : IsAlternating f) :
    ∃! g : MvPolynomial (Fin n) R,
      g.IsSymmetric ∧ f = (TauCeti.alternant (Fin n) R fun j ↦ (j : ℕ)) * g := by
  sorry

/-- **Invariants of the alternating group** (3.3): if `2` is invertible and `n ≥ 2`, every
polynomial invariant under `Aₙ` is `g + h Δ` for exactly one pair of symmetric `g, h`. Sturmfels,
Proposition 1.1.3, p. 5. -/
theorem existsUnique_add_mul_alternant [Invertible (2 : R)] {n : ℕ} (hn : 2 ≤ n)
    {f : MvPolynomial (Fin n) R} (hf : ∀ π ∈ alternatingGroup (Fin n), rename π f = f) :
    ∃! p : MvPolynomial (Fin n) R × MvPolynomial (Fin n) R,
      p.1.IsSymmetric ∧ p.2.IsSymmetric ∧
        f = p.1 + p.2 * TauCeti.alternant (Fin n) R fun j ↦ (j : ℕ) := by
  sorry

variable (R) in
/-- The discriminant in two variables (3.4): `Δ² = e₁² - 4 e₂`; proved API. Lang,
Exercise IV.12, p. 215. -/
theorem sq_alternant_fin_two :
    (TauCeti.alternant (Fin 2) R fun j ↦ (j : ℕ)) ^ 2 =
      esymm (Fin 2) R 1 ^ 2 - 4 * esymm (Fin 2) R 2 := by
  simp [TauCeti.alternant_fin_val_eq_vandermonde, esymm, Finset.powersetCard_one,
    Fin.sum_univ_two, Fin.prod_univ_two,
    show (Finset.univ : Finset (Fin 2)).powersetCard 2 = {Finset.univ} from by decide,
    show Finset.Ioi (0 : Fin 2) = {1} from by decide,
    show Finset.Ioi (1 : Fin 2) = ∅ from by decide]
  ring

variable (R) in
/-- The discriminant in three variables (3.4):
`Δ² = e₁² e₂² - 4 e₂³ - 4 e₁³ e₃ + 18 e₁ e₂ e₃ - 27 e₃²`; proved API. Lang, p. 194, and
Exercise IV.12(b), p. 215. -/
theorem sq_alternant_fin_three :
    (TauCeti.alternant (Fin 3) R fun j ↦ (j : ℕ)) ^ 2 =
      esymm (Fin 3) R 1 ^ 2 * esymm (Fin 3) R 2 ^ 2 - 4 * esymm (Fin 3) R 2 ^ 3 -
        4 * esymm (Fin 3) R 1 ^ 3 * esymm (Fin 3) R 3 +
        18 * esymm (Fin 3) R 1 * esymm (Fin 3) R 2 * esymm (Fin 3) R 3 -
        27 * esymm (Fin 3) R 3 ^ 2 := by
  have h1 : esymm (Fin 3) R 1 = X 0 + X 1 + X 2 := by
    simp [esymm, Finset.powersetCard_one, Fin.sum_univ_three]
  have h2 : esymm (Fin 3) R 2 = X 0 * X 1 + X 0 * X 2 + X 1 * X 2 := by
    rw [esymm,
      show (Finset.univ : Finset (Fin 3)).powersetCard 2 = {{0, 1}, {0, 2}, {1, 2}} from by decide,
      Finset.sum_insert (by decide), Finset.sum_pair (by decide), Finset.prod_pair (by decide),
      Finset.prod_pair (by decide), Finset.prod_pair (by decide), add_assoc]
  have h3 : esymm (Fin 3) R 3 = X 0 * X 1 * X 2 := by
    rw [esymm, show (Finset.univ : Finset (Fin 3)).powersetCard 3 = {Finset.univ} from by decide,
      Finset.sum_singleton, Fin.prod_univ_three]
  rw [h1, h2, h3, TauCeti.alternant_fin_val_eq_vandermonde, Fin.prod_univ_three,
    show Finset.Ioi (0 : Fin 3) = {1, 2} from by decide,
    show Finset.Ioi (1 : Fin 3) = {2} from by decide,
    show Finset.Ioi (2 : Fin 3) = ∅ from by decide,
    Finset.prod_pair (by decide), Finset.prod_singleton, Finset.prod_empty]
  ring

-- Route tool of Layer 3 (Tau Ceti, `TauCeti/RingTheory/MvPolynomial/Symmetric/Alternant.lean`):
-- an alternant with distinct exponents is nonzero. The identification of the alternant of the
-- exponents `0, …, n - 1` with `∏_{i<j} (xⱼ - xᵢ)`, `TauCeti.alternant_fin_val_eq_vandermonde`,
-- is used in the two proofs above.
#check @TauCeti.alternant_ne_zero_of_injective

end Alternating

/-! ## Layer 4: the nonmodular Chevalley–Shephard–Todd theorem -/

section Reflection

open TauCeti.SymmetricAlgebra

/-- **Rank over a homogeneous system of parameters** (4.1): if `n = dim W` homogeneous elements
`θᵢ ∈ Sym W` of degrees `dᵢ` generate a subalgebra `K[θ]` over which `Sym W` is finite, then they
are algebraically independent, and the rank of `Sym W` over `K[θ]` is `∏ dᵢ`. The freeness of
`Sym W` over `K[θ]` is ReflectionInvariantTheory §1.2 for the trivial group. The route computes
the Hilbert series of `Sym W/(θ)` with Tau Ceti's
`TauCeti.GradedAlgebra.mk_finrank_quotientPiece_span_singleton`
(`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularElement.lean`), applied in turn to the
quotients by `θ₁, …, θᵢ`, graded by `TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece`
(`TauCeti/RingTheory/GradedAlgebra/Homogeneous/Quotient.lean`). -/
theorem algebraicIndependent_and_finrank_adjoin_eq_prod {K W : Type*} [Field K]
    [AddCommGroup W] [Module K W] [FiniteDimensional K W] {n : ℕ}
    (θ : Fin n → SymmetricAlgebra K W) (d : Fin n → ℕ) (hn : n = Module.finrank K W)
    (hθ : ∀ i, θ i ∈ homogeneousSubmodule K W (d i))
    [Module.Finite (Algebra.adjoin K (Set.range θ)) (SymmetricAlgebra K W)] :
    AlgebraicIndependent K θ ∧
      Module.finrank (Algebra.adjoin K (Set.range θ)) (SymmetricAlgebra K W) = ∏ i, d i := by
  sorry

variable {K G V : Type*} [Field K] [Group G] [AddCommGroup V] [Module K V]
  [FiniteDimensional K V]

/-- **The product of the degrees** (4.2): for a faithful representation of a finite group over
any field, the degrees of a system of basic invariants satisfy `d₁ ⋯ dₙ = |G|`. Benson, proof of
Theorem 7.2.1, p. 85, when `|G|` is invertible; Derksen–Kemper, Theorem 3.9.4, p. 115, over every
field. The route compares the rank `∏ dᵢ` of 4.1 with the rank `|G|` of Tau Ceti's
`Representation.finrank_symmetricAlgebraInvariants`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`), the module being finite by
`Representation.moduleFinite_symmetricAlgebraInvariants`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/FiniteType.lean`). -/
theorem prod_degrees_eq_natCard [Finite G] (ρ : Representation K G V)
    (hρ : Function.Injective ρ) {n : ℕ} (f : Fin n → ρ.dual.symmetricAlgebraInvariants)
    (d : Fin n → ℕ) (hf : IsBasicInvariants ρ f d) :
    ∏ i, d i = Nat.card G := by
  sorry

/-- **The Jacobian of generating invariants is nonzero** (4.3), over every field: if `n = dim V`
invariants generate `Sym(V*)^G`, their Jacobian is nonzero, since `Sym(V*)` is separable over
`Sym(V*)^G`. This applies to a system of basic invariants. Benson, Proposition 5.4.2, p. 65, and
the proof of Theorem 7.3.1, p. 86; Derksen–Kemper, Theorem 3.9.4, p. 115. The route shows that a
derivation of `Sym(V*)` into its fraction field that kills the invariants vanishes, by the orbit
polynomial of an element. Tau Ceti's `Representation.jacobian_ne_zero_of_surjective_aeval`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Jacobian.lean`) is the case of characteristic
`0`. -/
theorem jacobian_ne_zero_of_surjective_aeval [Finite G] (ρ : Representation K G V) {n : ℕ}
    (b : Module.Basis (Fin n) K (Module.Dual K V))
    (f : Fin n → ρ.dual.symmetricAlgebraInvariants)
    (hf : Function.Surjective (MvPolynomial.aeval (R := K) f)) :
    SymmetricAlgebra.jacobian b (fun i ↦ (f i : SymmetricAlgebra K (Module.Dual K V))) ≠ 0 := by
  sorry

/-- **The residual quotient by the pseudoreflection subgroup has unit Jacobian** (4.3): let `ρ` be
faithful, over any field, `H` its pseudoreflection subgroup, `g` basic invariants of `H` and `f`
basic invariants of `G`, and `fᵢ = Pᵢ(g)`. Then `det (∂Pᵢ/∂Yₖ)` is a unit of `K[Y]`. Benson,
second proof of Theorem 7.2.1, (ii) ⇒ (i), p. 86: the different of `Sym(V*)^H` over `Sym(V*)^G`
is trivial, in every characteristic. The route uses Tau Ceti's
`Representation.inertia_quotient_pseudoreflectionSubgroup_eq_bot`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Inertia.lean`) and the vanishing of derivations
over the invariants at a prime with trivial inertia, which the README states without a hypothesis
on the base; over an infinite field that step is the content of Tau Ceti's
`Ideal.isUnramifiedAt_of_inertia_eq_bot` (`TauCeti/RingTheory/Invariant/Unramified.lean`). -/
theorem isUnit_det_pderiv_of_aeval_eq [Finite G]
    (ρ : Representation K G V) (hρ : Function.Injective ρ) {n : ℕ}
    (g : Fin n → (Representation.dual
      (ρ.comp ρ.pseudoreflectionSubgroup.subtype)).symmetricAlgebraInvariants)
    (e : Fin n → ℕ) (hg : IsBasicInvariants (ρ.comp ρ.pseudoreflectionSubgroup.subtype) g e)
    (f : Fin n → ρ.dual.symmetricAlgebraInvariants) (d : Fin n → ℕ)
    (hf : IsBasicInvariants ρ f d) (P : Fin n → MvPolynomial (Fin n) K)
    (hP : ∀ i, aeval (fun k ↦ (g k : SymmetricAlgebra K (Module.Dual K V))) (P i) = f i) :
    IsUnit (Matrix.of fun i k ↦ pderiv k (P i)).det := by
  sorry

/-- **The nonmodular converse of the Chevalley–Shephard–Todd theorem** (4.4): if `|G|` is invertible
in `K`, `ρ` is faithful and `Sym(V*)^G` has basic invariants, then `G` is generated by
pseudoreflections. Benson, Theorem 7.2.1, (ii) ⇒ (i), p. 83. The route applies to the
pseudoreflection subgroup Tau Ceti's forward theorem, in the namespace `Representation`,
`exists_bijective_aeval_symmetricAlgebraInvariants_dual_of_pseudoreflectionSubgroup_eq_top`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/ShephardTodd.lean`). -/
theorem pseudoreflectionSubgroup_eq_top_of_isBasicInvariants [Fintype G]
    [Invertible (Fintype.card G : K)] (ρ : Representation K G V) (hρ : Function.Injective ρ)
    {n : ℕ} (f : Fin n → ρ.dual.symmetricAlgebraInvariants) (d : Fin n → ℕ)
    (hf : IsBasicInvariants ρ f d) :
    ρ.pseudoreflectionSubgroup = ⊤ := by
  sorry

/-- **The sum of the degrees counts the pseudoreflections** (4.5): if `|G|` is invertible in `K`,
`ρ` is faithful and `Sym(V*)^G` has basic invariants of degrees `d₁, …, dₙ`, then
`d₁ + ⋯ + dₙ = n + N`, where `N` is the number of elements whose fixed space is a hyperplane.
Benson, Theorem 7.2.1, p. 83. The route factors the Jacobian of the basic invariants. It
describes the inertia groups of the height-one primes by Tau Ceti's
`Representation.isCyclic_inertia_of_height_eq_one`,
`Representation.exists_eq_span_singleton_ι_and_ker_eq_of_mem_inertia` and
`Representation.dual_symmetricAlgebra_mem_inertia_span_singleton_ι_iff`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Inertia.lean`), the primes spanned by linear
forms by `SymmetricAlgebra.prime_ι` and `SymmetricAlgebra.height_span_singleton_ι`
(`TauCeti/LinearAlgebra/SymmetricAlgebra/Prime.lean`), and uses the relative invariance of the
Jacobian, `Representation.dual_symmetricAlgebra_apply_jacobian`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Jacobian.lean`). -/
theorem sum_degrees_eq_add_card_pseudoreflections [Fintype G] [Invertible (Fintype.card G : K)]
    (ρ : Representation K G V) (hρ : Function.Injective ρ) {n : ℕ}
    (f : Fin n → ρ.dual.symmetricAlgebraInvariants) (d : Fin n → ℕ)
    (hf : IsBasicInvariants ρ f d) :
    ∑ i, d i = n + Nat.card {g : G // Module.finrank K (V ⧸ (ρ g).fixedSubmodule) = 1} := by
  sorry

-- Route tools of Layer 4. Mathlib: the monomial basis of `Sym W`, the quotient of a quotient,
-- the orbit polynomial of an element under a finite group, and Krull's principal ideal theorem.
-- Tau Ceti: the normality of the pseudoreflection subgroup
-- (`TauCeti/RepresentationTheory/Pseudoreflection.lean`) and the degree of a Jacobian
-- (`TauCeti/LinearAlgebra/SymmetricAlgebra/Derivation/Jacobian.lean`).
#check @SymmetricAlgebra.equivMvPolynomial
#check @DoubleQuot.quotQuotEquivQuotSup
#check @prodXSubSMul
#check @Ideal.height_le_one_of_isPrincipal_of_mem_minimalPrimes
#check @Representation.normal_pseudoreflectionSubgroup
#check @SymmetricAlgebra.jacobian_mem_homogeneousSubmodule

end Reflection

/-! ## Layer 5: invariants of forms -/

section Forms

/-- The exponents of the monomials of degree `d` in `n` variables, which index the coefficients
of a form of degree `d`. -/
abbrev FormIndex (n d : ℕ) : Type := {e : Fin n →₀ ℕ // e.degree = d}

variable (K : Type*) [Field K] (n d : ℕ)

/-- The coefficient vector of a polynomial at the monomials of degree `d`. -/
def formCoeffs (φ : MvPolynomial (Fin n) K) : FormIndex n d → K :=
  fun e ↦ φ.coeff e.1

/-- The algebra of invariants of forms of degree `d` in `n` variables: the polynomials `P` in the
coefficients with `P(coefficients of φ(g x)) = P(coefficients of φ)` for every form `φ` of degree
`d` and every `g ∈ SLₙ(K)`, where `φ(g x)` is Tau Ceti's `MvPolynomial.linearSubst g φ`. -/
def formInvariants : Subalgebra K (MvPolynomial (FormIndex n d) K) where
  carrier := {P | ∀ φ ∈ homogeneousSubmodule (Fin n) K d,
    ∀ g : Matrix.SpecialLinearGroup (Fin n) K,
      eval (formCoeffs K n d (MvPolynomial.linearSubst (g : Matrix (Fin n) (Fin n) K) φ)) P =
        eval (formCoeffs K n d φ) P}
  mul_mem' hP hQ φ hφ g := by simp only [eval_mul, hP φ hφ g, hQ φ hφ g]
  add_mem' hP hQ φ hφ g := by simp only [eval_add, hP φ hφ g, hQ φ hφ g]
  algebraMap_mem' r φ _ g := by simp only [algebraMap_eq, eval_C]

/-- The coefficient index of `x ^ (d - i) * y ^ i` among the binary forms of degree `d`. -/
def binaryIndex (i : Fin (d + 1)) : FormIndex 2 d :=
  ⟨Finsupp.single (0 : Fin 2) (d - i) + Finsupp.single (1 : Fin 2) (i : ℕ), by
    rw [map_add, Finsupp.degree_single, Finsupp.degree_single]
    omega⟩

/-- The coefficient `aᵢ` of `x ^ (d - i) * y ^ i` in the generic binary form of degree `d`. -/
def binaryCoeff (i : Fin (d + 1)) : MvPolynomial (FormIndex 2 d) K :=
  X (binaryIndex d i)

/-- The coefficient variable `aₘ` for an integer `m`, and `0` when `m ∉ [0, d]`. -/
def binaryCoeffInt (m : ℤ) : MvPolynomial (FormIndex 2 d) K :=
  if h : 0 ≤ m ∧ m ≤ d then binaryCoeff K d ⟨m.toNat, by omega⟩ else 0

/-- The raising derivation `Ω aᵢ = (d - i + 1) aᵢ₋₁`, the infinitesimal generator of the
substitution `x ↦ x + t y`. -/
def binaryRaise : Derivation K (MvPolynomial (FormIndex 2 d) K) (MvPolynomial (FormIndex 2 d) K) :=
  mkDerivation K fun e ↦ (((d : ℤ) - (e.1 1 : ℤ) + 1 : ℤ) : K) • binaryCoeffInt K d (e.1 1 - 1)

/-- The lowering derivation `Δ aᵢ = (i + 1) aᵢ₊₁`, the infinitesimal generator of the
substitution `y ↦ y + t x`. -/
def binaryLower : Derivation K (MvPolynomial (FormIndex 2 d) K) (MvPolynomial (FormIndex 2 d) K) :=
  mkDerivation K fun e ↦ (((e.1 1 : ℤ) + 1 : ℤ) : K) • binaryCoeffInt K d (e.1 1 + 1)

/-- The invariants of degree `k` of the binary form of degree `d`. -/
abbrev binaryInvariantsOfDegree (k : ℕ) : Submodule K (MvPolynomial (FormIndex 2 d) K) :=
  Subalgebra.toSubmodule (formInvariants K 2 d) ⊓ homogeneousSubmodule (FormIndex 2 d) K k

/-- The number of partitions of `N` into at most `k` parts, each at most `d`; it is `0` for
negative `N`. For `N ≥ 0` it is the number of elements of rank `N` of the poset `L(k, d)` of
PeckOrdersAndGaussianUnimodality §4.1, and the number of partitions with at most `k` parts in
Mathlib's `Nat.Partition.restricted`, for the condition that a part is at most `d`. -/
def boxPartitionCount (k d : ℕ) (N : ℤ) : ℕ :=
  if N < 0 then 0 else
    (Finset.univ.filter fun μ : Nat.Partition N.toNat ↦
      μ.parts.card ≤ k ∧ ∀ i ∈ μ.parts, i ≤ d).card

/-- **Hilbert's finiteness theorem for forms** (5.1): over a field of characteristic `0`, the
invariants of forms of degree `d` in `n` variables are a finitely generated algebra. Sturmfels,
Corollary 4.4.1, p. 162; Olver, Theorem 2.42, p. 40. The route is Tau Ceti's Hilbert–Nagata
theorem `TauCeti.ComoduleAlgebra.finiteType_coinvariants`
(`TauCeti/Algebra/Bialgebra/ComoduleAlgebra/LinearlyReductive.lean`) with the linear reductivity
of `SLₙ`, `TauCeti.SpecialLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`
(`TauCeti/Algebra/AlgebraicGroup/SpecialLinear/LinearlyReductive/Basic.lean`), unfolded by
`TauCeti.linearlyReductiveCommHopfAlgProperty_iff`
(`TauCeti/Algebra/AlgebraicGroup/LinearlyReductive.lean`). -/
theorem fg_formInvariants [CharZero K] : (formInvariants K n d).FG := by
  sorry

/-- **Invariants of binary forms as the kernel of `Ω` and `Δ`** (5.2): over a field of
characteristic `0`, a polynomial in the coefficients is an invariant of the binary form of degree
`d` exactly when the raising and lowering derivations kill it. The route exponentiates the
derivations by Tau Ceti's `Derivation.taylorExpPolynomial`
(`TauCeti/RingTheory/Derivation/TaylorExp.lean`). -/
theorem mem_formInvariants_two_iff [CharZero K] {P : MvPolynomial (FormIndex 2 d) K} :
    P ∈ formInvariants K 2 d ↔ binaryRaise K d P = 0 ∧ binaryLower K d P = 0 := by
  sorry

/-- **The Cayley–Sylvester formula** (5.3): over a field of characteristic `0`, the invariants of
degree `k` of the binary form of degree `d` have dimension `p(k, d; dk/2) - p(k, d; dk/2 - 1)` when
`dk` is even and `0` otherwise, where `p(k, d; N)` counts partitions of `N` into at most `k` parts
each at most `d`. Sturmfels, Corollary 4.2.8, p. 153. The route counts weights by Tau Ceti's
`IsSl2Triple.finrank_ker_toEnd_e_inf_eigenspace_add_finrank_eigenspace_add_two`
(`TauCeti/Algebra/Lie/Sl2/Centralizer.lean`). -/
theorem finrank_binaryInvariantsOfDegree [CharZero K] (k : ℕ) :
    (Module.finrank K (binaryInvariantsOfDegree K d k) : ℤ) =
      if Even (d * k) then
        (boxPartitionCount k d ((d * k / 2 : ℕ) : ℤ) : ℤ) -
          boxPartitionCount k d (((d * k / 2 : ℕ) : ℤ) - 1)
      else 0 := by
  sorry

/-- **Hermite reciprocity** (5.3): over a field of characteristic `0`, the binary form of degree
`d` has as many linearly independent invariants of degree `k` as the binary form of degree `k` has
of degree `d`. Sturmfels, Corollary 4.2.9, p. 153. -/
theorem finrank_binaryInvariantsOfDegree_comm [CharZero K] (k : ℕ) :
    Module.finrank K (binaryInvariantsOfDegree K d k) =
      Module.finrank K (binaryInvariantsOfDegree K k d) := by
  sorry

/-- **Invariants of the binary quadratic** (5.4): over a field of characteristic `0` they are the
polynomials in the discriminant `a₁² - 4 a₀ a₂`. Olver, p. 39. -/
theorem formInvariants_two_two [CharZero K] :
    formInvariants K 2 2 = Algebra.adjoin K
      {discrim (binaryCoeff K 2 0) (binaryCoeff K 2 1) (binaryCoeff K 2 2)} := by
  sorry

/-- **Invariants of the binary cubic** (5.4): over a field of characteristic `0` they are the
polynomials in the discriminant `a₁² a₂² - 4 a₀ a₂³ - 4 a₁³ a₃ - 27 a₀² a₃² + 18 a₀ a₁ a₂ a₃`.
Olver, p. 39. -/
theorem formInvariants_two_three [CharZero K] :
    formInvariants K 2 3 = Algebra.adjoin K
      {Cubic.discr
        ⟨binaryCoeff K 3 0, binaryCoeff K 3 1, binaryCoeff K 3 2, binaryCoeff K 3 3⟩} := by
  sorry

/-- **Invariants of the binary quartic** (5.4): over a field of characteristic `0` they are the
polynomials in `I = 12 a₀ a₄ - 3 a₁ a₃ + a₂²` and
`J = 72 a₀ a₂ a₄ + 9 a₁ a₂ a₃ - 27 a₀ a₃² - 27 a₄ a₁² - 2 a₂³`, and `I`, `J` are algebraically
independent. Olver, p. 39. -/
theorem formInvariants_two_four [CharZero K] :
    formInvariants K 2 4 = Algebra.adjoin K
        {BinaryQuartic.invI (binaryCoeff K 4), BinaryQuartic.invJ (binaryCoeff K 4)} ∧
      AlgebraicIndependent K
        ![BinaryQuartic.invI (binaryCoeff K 4), BinaryQuartic.invJ (binaryCoeff K 4)] := by
  sorry

-- Route tools of Layer 5: the algebra of linear substitutions (Tau Ceti,
-- `TauCeti/RingTheory/MvPolynomial/LinearSubst.lean`), and the vanishing of the lowering operator
-- on a vector of weight `0` killed by the raising operator (Mathlib).
#check @MvPolynomial.linearSubst_one
#check @MvPolynomial.linearSubst_X
#check @MvPolynomial.linearSubst_mul
#check @MvPolynomial.IsHomogeneous.linearSubst
#check @IsSl2Triple.HasPrimitiveVectorWith.pow_toEnd_f_eq_zero_of_eq_nat

end Forms

end TauCetiRoadmap.SymmetricPolynomialsAndBinaryForms
