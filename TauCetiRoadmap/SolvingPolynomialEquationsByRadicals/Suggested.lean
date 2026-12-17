import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.FieldTheory.AbelRuffini
import Mathlib.FieldTheory.Fixed
import Mathlib.FieldTheory.Galois.Abelian
import Mathlib.FieldTheory.Galois.IsGaloisGroup
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.KummerExtension
import Mathlib.GroupTheory.FiniteAbelian.Duality
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.Sylow
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.RingTheory.AlgebraicIndependent.Basic
import Mathlib.RingTheory.Ideal.Norm.AbsNorm
import Mathlib.RingTheory.MvPolynomial.Symmetric.FundamentalTheorem
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Polynomial.Eisenstein.Criterion
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import TauCeti.FieldTheory.GaloisGroups.Symmetric.Basic
import TauCeti.FieldTheory.Kummer.Degree
import TauCeti.GroupTheory.Perm.Partition
import TauCeti.NumberTheory.ArithmeticDirichletSeries.NaturalDensity
import TauCeti.RingTheory.Polynomial.FactorDegrees

/-!
# Solving polynomial equations by radicals: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The statements with `sorry` are the targets. They are the degree bound
`IsSplittingField.finrank_dvd_factorial_natDegree`; the inversion of the Lagrange resolvents
`sum_inv_pow_mul_lagrangeResolvent` and the generation of a cyclic extension by a resolvent
`adjoin_lagrangeResolvent_eq_top`; the generation of abelian extensions by `n`-th roots
`adjoin_pow_eq_algebraMap_eq_top` and the Kummer correspondence
`kummerField_le_kummerField_iff`, `exists_eq_kummerField_iff` with the Galois group
`exists_algEquiv_kummerField_mulEquiv`; the fixed field of the symmetric group
`MvPolynomial.fixedField_range_permAlgEquivHom`, the irreducibility of the general polynomial
`irreducible_genericPolynomial`, its Galois group `Sₙ`
`hasFullSymmetricGaloisGroup_genericPolynomial` and the quintics
`hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C`; the agreement of geometric and
algebraic constructibility `isRulerCompassConstructible_iff`, the quadratic towers
`mem_constructibleField_iff_exists_tower`, the degrees
`exists_natDegree_minpoly_eq_two_pow`, the Galois extensions of degree `2ᵏ`
`le_constructibleField_of_finrank_eq_two_pow` and the two halves of the theorem of Gauss and
Wantzel `exp_mem_constructibleField_iff_totient`, `Nat.totient_eq_two_pow_iff`; and the passage
to rational primes `tendsto_card_filter_div_of_hasNaturalDensity` with the density theorem for
factorization patterns `tendsto_card_primes_factorDegrees`.

The other statements are proved here from the pinned libraries; they are API of the owned
definitions or short compositions, and not targets. In Layer 1: the extension of homomorphisms
and of isomorphisms to splitting fields, `IsSplittingField.exists_ringHom_extend` and
`IsSplittingField.exists_ringEquiv_extend`, and the splitting fields of cofactors
`IsSplittingField.of_map_eq_mul`. In Layer 2: `lagrangeResolvent_apply`, the eigenvector identity
`lagrangeResolvent_apply_mul`, the values in the base field `lagrangeResolvent_mem_range` and the
non-vanishing `exists_lagrangeResolvent_ne_zero`. All of Layer 4: Cardano's formula `cardano`
with `exists_cardano` and `exists_cardano_of_roots`, Vieta's formulas `vieta_of_X_pow_four_add`,
Ferrari's cubic `ferrari_prod_X_sub_C_sq` with `ferrari_prod` and `ferrari_sum`, and Ferrari's
factorization `ferrari_factorization`. In Layer 5: the faithfulness of the action
`MvPolynomial.permAlgEquivHom_injective`. In Layer 7: the class-function sum
`sum_natCard_carrier_filter`. The facts that hold by unfolding a definition (the action of `Sₙ`
on a polynomial is the renaming of its variables; `constructibleField` contains the square roots
of its elements and lies in every subfield closed under square roots) are in prose in the README.

Three statements are derived here from targets, and are proved once those are:
`MvPolynomial.isGalois_symmetricSubfield`, from the fixed field of the symmetric group by the
theorem of Artin; the theorem of Abel and Ruffini
`notMem_solvableByRad_of_mem_rootSet_genericPolynomial`, from `irreducible_genericPolynomial` and
`hasFullSymmetricGaloisGroup_genericPolynomial`; and the theorem of Gauss and Wantzel in its
geometric form
`isRulerCompassConstructible_exp_iff`, from `isRulerCompassConstructible_iff`,
`exp_mem_constructibleField_iff_totient` and `Nat.totient_eq_two_pow_iff`.

The README's other statements are in prose there, each because it is one step from a Lean-named
statement or from a supplier: the uniqueness of splitting fields over `K` (the case `σ = id` of
1.1, which is Mathlib's `Polynomial.IsSplittingField.algEquiv`), and the algebraic independence of
the elementary symmetric polynomials in 5.1 (Tau Ceti's `MvPolynomial.algebraicIndependent_esymm`,
in `TauCeti/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, proved there from
Mathlib's `MvPolynomial.esymmAlgHom_injective` through
`algebraicIndependent_iff_injective_aeval`). Two statements of 2.1
are remarks there and not statements here, because ClassicalArithmeticCompletion 7.71 states
them for the resolvents of a finite Galois group: the eigenvector identity in the Galois case,
and `(1, y) ∈ F`, the trace.

Conventions. Polynomials are Mathlib's `Polynomial`, with `Polynomial.Splits` and
`Polynomial.discr`; Galois groups of polynomials are `Polynomial.Gal`, acting on roots through
`Polynomial.Gal.galActionHom`. "Galois group `Sₙ`" is Tau Ceti's
`Polynomial.HasFullSymmetricGaloisGroup`. A root is expressible by radicals when it lies in
Mathlib's `solvableByRad F (AlgebraicClosure F)`. `F(t₁, …, tₙ)` is
`FractionRing (MvPolynomial (Fin n) F)`, and `sⱼ` is `MvPolynomial.esymm (Fin n) F j`; the
general polynomial is Mathlib's `Polynomial.freeMonic` over that field. Kummer
fields are Tau Ceti's `TauCeti.kummerField`; generated subfields are `IntermediateField.adjoin`;
the roots of unity in a field are `Polynomial.nthRootsFinset`. Fermat numbers are
`Nat.fermatNumber`. Natural density of sets of primes is Tau Ceti's
`NumberField.Set.HasNaturalDensity`; factorization patterns are Tau Ceti's
`Polynomial.factorDegrees`, and cycle types with fixed points are Tau Ceti's
`Equiv.Perm.fullCycleType`. The definitions carry no `sorry`.

Supplier lemmas of Mathlib, and of the Tau Ceti modules imported here, that a route uses and no
proof in this file uses are checked by `#check` at the end of the layer that uses them.
Supplier lemmas of Tau Ceti that occur in no statement and lie in other modules are named, with
their files, in the docstrings of the statements whose routes or remarks use them.

The declarations live in the namespace `TauCetiRoadmap.SolvingPolynomialEquationsByRadicals`; in
Tau Ceti they belong to the namespace `TauCeti` or to the namespaces of the objects they are
about.
-/

noncomputable section

open Polynomial IntermediateField Module

namespace TauCetiRoadmap.SolvingPolynomialEquationsByRadicals

/-! ## Layer 1: splitting fields -/

section SplittingField

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

/-- **Extension of a field homomorphism to a splitting field** (Stewart, Lemma 9.5, p. 131): if
`L` is a splitting field of `f` over `K`, `σ : K →+* K'` and `σ(f)` splits over the `K'`-algebra
`M`, then `σ` extends to a field homomorphism `L →+* M`. Proved from Mathlib's
`Polynomial.IsSplittingField.lift`, with `M` a `K`-algebra through `σ`. -/
theorem IsSplittingField.exists_ringHom_extend {K' M : Type*} [Field K'] [Field M] [Algebra K' M]
    (σ : K →+* K') (f : K[X]) [Polynomial.IsSplittingField K L f]
    (hf : ((f.map σ).map (algebraMap K' M)).Splits) :
    ∃ τ : L →+* M, ∀ x : K, τ (algebraMap K L x) = algebraMap K' M (σ x) := by
  let : Algebra K M := ((algebraMap K' M).comp σ).toAlgebra
  have h : (f.map (algebraMap K M)).Splits := by
    rw [show algebraMap K M = (algebraMap K' M).comp σ from rfl, ← Polynomial.map_map]
    exact hf
  exact ⟨(Polynomial.IsSplittingField.lift L f h).toRingHom,
    fun x ↦ (Polynomial.IsSplittingField.lift L f h).commutes x⟩

/-- **Extension of an isomorphism to splitting fields** (Stewart, Theorem 9.6, p. 131): if
`σ : K ≃+* K'`, `L` is a splitting field of `f` over `K` and `L'` one of `σ(f)` over `K'`, then
`σ` extends to an isomorphism `L ≃+* L'`. Proved from Mathlib's uniqueness of splitting fields
over a fixed base, `Polynomial.IsSplittingField.algEquiv`: through `σ`, `L'` is a splitting field
of `f` over `K`. -/
theorem IsSplittingField.exists_ringEquiv_extend {K' L' : Type*} [Field K'] [Field L']
    [Algebra K' L'] (σ : K ≃+* K') (f : K[X]) [Polynomial.IsSplittingField K L f]
    [Polynomial.IsSplittingField K' L' (f.map (σ : K →+* K'))] :
    ∃ τ : L ≃+* L', ∀ x : K, τ (algebraMap K L x) = algebraMap K' L' (σ x) := by
  let : Algebra K L' := ((algebraMap K' L').comp (σ : K →+* K')).toAlgebra
  have hmap : f.map (algebraMap K L') = (f.map (σ : K →+* K')).map (algebraMap K' L') := by
    rw [Polynomial.map_map]; rfl
  have hrange : Set.range (algebraMap K L') = Set.range (algebraMap K' L') := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨σ x, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨σ.symm x, by simp [RingHom.algebraMap_toAlgebra]⟩
  have : Polynomial.IsSplittingField K L' f := by
    refine ⟨hmap ▸ Polynomial.IsSplittingField.splits L' _, ?_⟩
    have hroot : f.rootSet L' = (f.map (σ : K →+* K')).rootSet L' := by
      rw [rootSet, rootSet, aroots, aroots, hmap]
    apply Subalgebra.toSubring_injective
    rw [Algebra.adjoin_eq_ring_closure, hroot, hrange, ← Algebra.adjoin_eq_ring_closure,
      Polynomial.IsSplittingField.adjoin_rootSet, Algebra.top_toSubring, Algebra.top_toSubring]
  refine ⟨((Polynomial.IsSplittingField.algEquiv L f).trans
    (Polynomial.IsSplittingField.algEquiv L' f).symm).toRingEquiv, fun x ↦ ?_⟩
  simp only [AlgEquiv.coe_toRingEquiv, AlgEquiv.commutes]
  rfl

/-- **Splitting fields of cofactors.** If `L` is a splitting field of `f ≠ 0` over `K`, `E` is an
intermediate field and `f = r q` over `E` with all roots of `r` in `L` lying in `E`, then `L` is
a splitting field of `q` over `E`. Proved here: `q` splits because it divides `f`, and every root
of `f` is a root of `r`, hence in `E`, or a root of `q`. -/
theorem IsSplittingField.of_map_eq_mul {f : K[X]} (hf : f ≠ 0) [Polynomial.IsSplittingField K L f]
    {E : IntermediateField K L} {r q : E[X]} (hfac : f.map (algebraMap K E) = r * q)
    (hr : ∀ x ∈ r.rootSet L, x ∈ E) : Polynomial.IsSplittingField E L q := by
  have hmap : f.map (algebraMap K L) = (r * q).map (algebraMap E L) := by
    rw [← hfac, Polynomial.map_map, ← IsScalarTower.algebraMap_eq]
  have hr0 : r ≠ 0 := by rintro rfl; simp_all
  have hq0 : q ≠ 0 := by rintro rfl; simp_all
  refine ⟨(Polynomial.IsSplittingField.splits L f).of_dvd (map_ne_zero hf) ?_, ?_⟩
  · rw [hmap, Polynomial.map_mul]
    exact dvd_mul_left _ _
  · apply Subalgebra.restrictScalars_injective K
    rw [Subalgebra.restrictScalars_top, eq_top_iff,
      ← Polynomial.IsSplittingField.adjoin_rootSet L f, Algebra.adjoin_le_iff]
    intro x hx
    rw [mem_rootSet] at hx
    have hx' : aeval x r * aeval x q = 0 := by
      rw [← map_mul, ← hfac, aeval_map_algebraMap]
      exact hx.2
    rcases mul_eq_zero.1 hx' with h | h
    · have hxE := hr x (mem_rootSet'.2 ⟨Polynomial.map_ne_zero hr0, h⟩)
      exact Subalgebra.algebraMap_mem (Algebra.adjoin E _) (⟨x, hxE⟩ : E)
    · exact Algebra.subset_adjoin (mem_rootSet'.2 ⟨Polynomial.map_ne_zero hq0, h⟩)

/-- **The degree of a splitting field divides `n!`** (Lang, Chapter V, Exercise 8, p. 253), for
every polynomial, separable or not. For separable `f` the degree is the order of the Galois group
and the statement is Tau Ceti's `Polynomial.natCard_gal_dvd_factorial_natDegree`
(`TauCeti/FieldTheory/GaloisGroups/Degree.lean`). -/
theorem IsSplittingField.finrank_dvd_factorial_natDegree (f : K[X])
    [Polynomial.IsSplittingField K L f] :
    Module.finrank K L ∣ f.natDegree.factorial := by
  sorry

-- Route tool of Layer 1: the subfield generated by the roots of a polynomial that splits is a
-- splitting field (1.2).
#check @IntermediateField.adjoin_rootSet_isSplittingField

end SplittingField

/-! ## Layer 2: Lagrange resolvents and cyclic extensions -/

section Resolvent

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

/-- The **Lagrange resolvent** `(η, y) = ∑_{k<n} ηᵏ σᵏ(y)` of `y ∈ E` with respect to an
automorphism `σ` of `E/F` and `η ∈ F`, as an `F`-linear map in `y` (Escofier, §10.6.1, p. 183). -/
def lagrangeResolvent (σ : E ≃ₐ[F] E) (n : ℕ) (η : F) : E →ₗ[F] E :=
  ∑ k ∈ Finset.range n, η ^ k • (σ ^ k).toLinearMap

/-- The defining sum of the Lagrange resolvent. -/
theorem lagrangeResolvent_apply (σ : E ≃ₐ[F] E) (n : ℕ) (η : F) (y : E) :
    lagrangeResolvent σ n η y = ∑ k ∈ Finset.range n, algebraMap F E (η ^ k) * (σ ^ k) y := by
  rw [lagrangeResolvent, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  rw [LinearMap.smul_apply, AlgEquiv.toLinearMap_apply, Algebra.smul_def]

/-- **`σ` multiplies the resolvent by `η⁻¹`** (Escofier, §10.6.2, property 1, p. 183): if
`σⁿ = 1` and `ηⁿ = 1`, then `η σ((η, y)) = (η, y)`, for every automorphism `σ` of an extension
`E/F`, Galois or not. Proved here by shifting the sum. When `σ` generates the Galois group of a
finite Galois extension this is the equivariance of ClassicalArithmeticCompletion 7.71. -/
theorem lagrangeResolvent_apply_mul {σ : E ≃ₐ[F] E} {n : ℕ} (hσ : σ ^ n = 1) {η : F}
    (hη : η ^ n = 1) (y : E) :
    algebraMap F E η * σ (lagrangeResolvent σ n η y) = lagrangeResolvent σ n η y := by
  have h : ∀ k : ℕ, algebraMap F E η * σ (algebraMap F E (η ^ k) * (σ ^ k) y) =
      algebraMap F E (η ^ (k + 1)) * (σ ^ (k + 1)) y := fun k ↦ by
    rw [map_mul, AlgEquiv.commutes, pow_succ' σ k, AlgEquiv.mul_apply, pow_succ' η k, map_mul,
      mul_assoc]
  rw [lagrangeResolvent_apply, map_sum, Finset.mul_sum, Finset.sum_congr rfl fun k _ ↦ h k]
  cases n with
  | zero => simp
  | succ m =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ' _ m, hσ, hη]
    simp

/-- **Resolvents with values in the base field** (Escofier, §10.6.2, properties 3 and 4,
p. 183): if `σ` generates `Gal(E/F)`, cyclic of order `n`, and `ηⁿ = 1`, then `(η, y)ⁿ` and
`(η, y) (η⁻¹, y)` lie in `F`. Property 2, `(1, y) ∈ F`, is not stated here: `(1, y)` is the trace
of `y`, by ClassicalArithmeticCompletion 7.71 at the trivial character. Proved here: both elements
are fixed by `σ`, by `lagrangeResolvent_apply_mul`, hence by the Galois group. -/
theorem lagrangeResolvent_mem_range [FiniteDimensional F E] [IsGalois F E] {σ : E ≃ₐ[F] E}
    (hgen : ∀ τ : E ≃ₐ[F] E, τ ∈ Subgroup.zpowers σ) {n : ℕ} (hn : orderOf σ = n) {η : F}
    (hη : η ^ n = 1) (y : E) :
    lagrangeResolvent σ n η y ^ n ∈ (algebraMap F E).range ∧
      lagrangeResolvent σ n η y * lagrangeResolvent σ n η⁻¹ y ∈ (algebraMap F E).range := by
  have hσ : σ ^ n = 1 := hn ▸ pow_orderOf_eq_one σ
  have hη' : η⁻¹ ^ n = 1 := by rw [inv_pow, hη, inv_one]
  have hη0 : algebraMap F E η ≠ 0 := by
    intro h
    have := congrArg (algebraMap F E) hη
    rw [map_pow, h, map_one] at this
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · exact (orderOf_pos σ).ne' hn
    · rw [zero_pow hpos.ne'] at this; exact zero_ne_one this
  have key : ∀ x : E, σ x = x → x ∈ (algebraMap F E).range := fun x hx ↦
    (IsGalois.mem_range_algebraMap_iff_fixed x).2 fun τ ↦ by
      obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.1 (hgen τ)
      exact (MulAction.mem_stabilizer_iff (G := E ≃ₐ[F] E)).1
        (Subgroup.zpow_mem _ (show σ ∈ MulAction.stabilizer (E ≃ₐ[F] E) x from hx) m)
  have h1 := lagrangeResolvent_apply_mul hσ hη y
  have h2 := lagrangeResolvent_apply_mul hσ hη' y
  refine ⟨key _ ?_, key _ ?_⟩
  · have h := congrArg (· ^ n) h1
    simp only [mul_pow, ← map_pow, hη, map_one, one_mul] at h
    exact h
  · rw [map_mul]
    rw [map_inv₀] at h2
    calc σ (lagrangeResolvent σ n η y) * σ (lagrangeResolvent σ n η⁻¹ y)
        = (algebraMap F E η * σ (lagrangeResolvent σ n η y)) *
          ((algebraMap F E η)⁻¹ * σ (lagrangeResolvent σ n η⁻¹ y)) := by field_simp
      _ = _ := by rw [h1, h2]

/-- **Inversion of the resolvents** (Escofier, §10.6.2, property 5, p. 183): if `F` contains a
primitive `n`-th root of unity, then `∑_{η ∈ μₙ} η⁻ʳ (η, y) = n σʳ(y)` for `r < n`; the case
`r = 0` is `y = (1/n) ∑_{η ∈ μₙ} (η, y)`. -/
theorem sum_inv_pow_mul_lagrangeResolvent {n : ℕ} {ζ : F} (hζ : IsPrimitiveRoot ζ n)
    (σ : E ≃ₐ[F] E) (y : E) {r : ℕ} (hr : r < n) :
    ∑ η ∈ nthRootsFinset n (1 : F), algebraMap F E (η⁻¹ ^ r) * lagrangeResolvent σ n η y =
      (n : E) * (σ ^ r) y := by
  sorry

/-- **Some resolvent is nonzero**: if `σ` has finite order `n > 0`, then for every `η ∈ F` the
`F`-linear map `y ↦ (η, y)` is not zero. Proved here from Dedekind's independence of the
automorphisms `σᵏ`, `k < n` (Mathlib's `linearIndependent_toLinearMap`): the coefficient of
`σ⁰` is `1`. -/
theorem exists_lagrangeResolvent_ne_zero {σ : E ≃ₐ[F] E} (hσ : 0 < orderOf σ) (η : F) :
    ∃ y : E, lagrangeResolvent σ (orderOf σ) η y ≠ 0 := by
  by_contra! h
  have hinj : Function.Injective
      fun k : Fin (orderOf σ) ↦ ((σ ^ (k : ℕ) : E ≃ₐ[F] E) : E →ₐ[F] E) :=
    fun a b hab ↦ Fin.ext (pow_injOn_Iio_orderOf a.2 b.2 (AlgEquiv.coe_toAlgHom_injective hab))
  have hli := (linearIndependent_toLinearMap F E E).comp _ hinj
  rw [Fintype.linearIndependent_iff] at hli
  have h0 := hli (fun k ↦ algebraMap F E (η ^ (k : ℕ))) (LinearMap.ext fun y ↦ by
    have := h y
    rw [lagrangeResolvent_apply, ← Fin.sum_univ_eq_sum_range
      (fun k ↦ algebraMap F E (η ^ k) * (σ ^ k) y)] at this
    simpa [LinearMap.sum_apply] using this) ⟨0, hσ⟩
  simp at h0

/-- **A nonzero resolvent generates the cyclic extension** (Escofier, §10.5, p. 182; Lang,
Chapter VI, Theorem 6.2 (i), p. 289; the route is that of Milne, Proposition 5.27, p. 74): if
`σ` generates `Gal(E/F)`, of order `n`, `ζ ∈ F` is a primitive `n`-th root of unity and
`r = (ζ, y) ≠ 0`, then `E = F(r)` and `rⁿ ∈ F`. In the other direction, that `F(α)` with
`αⁿ ∈ F` is cyclic of degree dividing `n`, is Tau Ceti's
`TauCeti.isCyclic_of_pow_eq_of_adjoin_eq_top` and
`TauCeti.finrank_eq_of_pow_eq_of_adjoin_eq_top`, and that an automorphism multiplying a nonzero
element by a primitive `[L : K]`-th root of unity generates `Gal(L/K)` is
`TauCeti.forall_mem_zpowers_of_apply_eq_mul` with `TauCeti.isGalois_of_apply_eq_mul` (all in
`TauCeti/FieldTheory/Kummer/Cyclic.lean`). -/
theorem adjoin_lagrangeResolvent_eq_top [FiniteDimensional F E] [IsGalois F E]
    {σ : E ≃ₐ[F] E} (hgen : ∀ τ : E ≃ₐ[F] E, τ ∈ Subgroup.zpowers σ) {ζ : F}
    (hζ : IsPrimitiveRoot ζ (orderOf σ)) {y : E}
    (hy : lagrangeResolvent σ (orderOf σ) ζ y ≠ 0) :
    F⟮lagrangeResolvent σ (orderOf σ) ζ y⟯ = ⊤ ∧
      lagrangeResolvent σ (orderOf σ) ζ y ^ orderOf σ ∈ (algebraMap F E).range := by
  sorry

-- Route tools of Layer 2: the count of the `n`-th roots of unity and Mathlib's characterization
-- of cyclic extensions.
#check @IsPrimitiveRoot.card_nthRootsFinset
#check @isCyclic_tfae

end Resolvent

/-! ## Layer 3: the Kummer correspondence -/

section Kummer

/-- **Finite abelian extensions of exponent dividing `n` are generated by `n`-th roots** (Lang,
Chapter VI, proof of Theorem 8.2, p. 295; Milne, proof of Theorem 5.30, p. 76): if `F` contains
a primitive `n`-th root of unity and `M/F` is a finite abelian extension whose Galois group has
exponent dividing `n`, then `M` is generated over `F` by elements whose `n`-th powers lie in
`F`. -/
theorem adjoin_pow_eq_algebraMap_eq_top {F M : Type*} [Field F] [Field M] [Algebra F M]
    [FiniteDimensional F M] [IsAbelianGalois F M] {n : ℕ} [NeZero n] [HasEnoughRootsOfUnity F n]
    (hexp : Monoid.exponent (M ≃ₐ[F] M) ∣ n) :
    adjoin F {x : M | ∃ a : F, x ^ n = algebraMap F M a} = ⊤ := by
  sorry

variable {F : Type*} [Field F] (Ω : Type*) [Field Ω] [Algebra F Ω] [IsAlgClosure F Ω]
  {n : ℕ} [NeZero n] [HasEnoughRootsOfUnity F n]

/-- **The Kummer correspondence preserves and reflects inclusions** (Lang, Chapter VI,
Theorem 8.2, p. 295, for `B` and `B'` both containing `F^{×n}`): for subgroups `B, B'` of `F^×`
with `F^{×n} ⊆ B'`, `F(B^{1/n}) ⊆ F(B'^{1/n})` exactly when `B ⊆ B'`. Inside a finite Kummer
field this follows from Tau Ceti's `TauCeti.finrank_eq_relIndex_inf_comap`
(`TauCeti/FieldTheory/Kummer/IntermediateField.lean`); here `B` and `B'` are arbitrary. -/
theorem kummerField_le_kummerField_iff {B B' : Subgroup Fˣ}
    (hB' : (powMonoidHom n : Fˣ →* Fˣ).range ≤ B') :
    TauCeti.kummerField Ω n B ≤ TauCeti.kummerField Ω n B' ↔ B ≤ B' := by
  sorry

/-- **The image of the Kummer correspondence** (Lang, Chapter VI, Theorem 8.2, p. 295): an
intermediate field `L` of `Ω/F` is `F(B^{1/n})` for a subgroup `F^{×n} ⊆ B ⊆ F^×` exactly when
`L/F` is abelian and its Galois group has exponent dividing `n`. For `L` inside a finite Kummer
field this is Tau Ceti's `TauCeti.kummerField_inf_comap_eq`
(`TauCeti/FieldTheory/Kummer/IntermediateField.lean`); here `L` is any intermediate field of
`Ω/F`, finite or not. -/
theorem exists_eq_kummerField_iff (L : IntermediateField F Ω) :
    (∃ B : Subgroup Fˣ, (powMonoidHom n : Fˣ →* Fˣ).range ≤ B ∧
        L = TauCeti.kummerField Ω n B) ↔
      IsAbelianGalois F L ∧ Monoid.exponent (L ≃ₐ[F] L) ∣ n := by
  sorry

/-- **The Galois group of a Kummer extension and the Kummer pairing** (Lang, Chapter VI,
Theorem 8.1, pp. 294–295, which states the dual form `B/F^{×n} ≃ Hom(Gal, μₙ)`): if
`F^{×n} ⊆ B` and `F^{×n}` has finite index in `B`, there is an isomorphism
`Gal(F(B^{1/n})/F) ≃* Hom(B/F^{×n}, μₙ)` sending `τ` to the character `b ↦ τ(β)/β`, for any
`β` with `βⁿ = b`. The finiteness is Mathlib's `Subgroup.IsFiniteRelIndex`, the class under
which Tau Ceti's `TauCeti.finrank_kummerField` gives the degree. -/
theorem exists_algEquiv_kummerField_mulEquiv {B : Subgroup Fˣ}
    (hB : (powMonoidHom n : Fˣ →* Fˣ).range ≤ B)
    [(powMonoidHom n : Fˣ →* Fˣ).range.IsFiniteRelIndex B] :
    ∃ e : (TauCeti.kummerField Ω n B ≃ₐ[F] TauCeti.kummerField Ω n B) ≃*
        (B ⧸ (powMonoidHom n : Fˣ →* Fˣ).range.subgroupOf B →* rootsOfUnity n F),
      ∀ (τ : TauCeti.kummerField Ω n B ≃ₐ[F] TauCeti.kummerField Ω n B) (b : B)
        (β : TauCeti.kummerField Ω n B),
        β ^ n = algebraMap F (TauCeti.kummerField Ω n B) ((b : Fˣ) : F) →
          τ β = algebraMap F (TauCeti.kummerField Ω n B)
            (((e τ (QuotientGroup.mk b) : rootsOfUnity n F) : Fˣ) : F) * β := by
  sorry

-- Route tools of Layer 3: the structure of finite abelian groups (3.1), `n`-th roots in an
-- algebraically closed field, the count of the characters of a finite abelian group, and Tau
-- Ceti's Kummer fields (monotonicity, inclusion criterion, degree, abelian Galois group of
-- exponent dividing `n`, the Kummer pairing).
#check @CommGroup.equiv_prod_multiplicative_zmod_of_finite
#check @IsAlgClosed.exists_pow_nat_eq
#check @CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity
#check @TauCeti.kummerField_mono
#check @TauCeti.kummerField_le_iff
#check @TauCeti.finrank_kummerField
#check @TauCeti.isAbelianGalois_kummerField
#check @TauCeti.exponent_algEquiv_kummerField_dvd
#check @AlgEquiv.apply_div_self_eq_of_pow_eq

end Kummer

/-! ## Layer 4: cubic and quartic equations -/

section CubicQuartic

variable {K : Type*} [Field K]

/-- **Cardano's formula** (Stewart, §1.4, (1.3)–(1.8), pp. 25–26, and the three roots, p. 27,
where Stewart's `u`, `v` are the cubes of the `u`, `v` here): if `ω` is a primitive cube root of
unity, `u³ + v³ = -q` and `uv = -p/3`, then
`X³ + pX + q = (X - (u + v))(X - (ωu + ω²v))(X - (ω²u + ωv))`. The reduction of a general cubic to
this form keeps the splitting field, by Tau Ceti's `Polynomial.isSplittingField_comp_X_add_C_iff`
(`TauCeti/FieldTheory/GaloisGroups/Depression.lean`). Proved here by expanding the product modulo
`ω² + ω + 1 = 0`. The Mathlib Archive, which cannot be imported, has the formula as an equivalence
for the roots (`Theorems100.cubic_eq_zero_iff`, in
`Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`). -/
theorem cardano {ω p q u v : K} (hω : IsPrimitiveRoot ω 3) (huv₃ : u ^ 3 + v ^ 3 = -q)
    (huv : u * v = -p / 3) :
    X ^ 3 + C p * X + C q =
      (X - C (u + v)) * (X - C (ω * u + ω ^ 2 * v)) * (X - C (ω ^ 2 * u + ω * v)) := by
  have hω3 : ω ^ 2 + ω + 1 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero] at this
    linear_combination this
  have h3 : (3 : K) ≠ 0 := by
    have := hω.neZero'
    exact_mod_cast this.out
  have hp : p = -3 * (u * v) := by rw [huv]; field_simp
  have hq : q = -(u ^ 3 + v ^ 3) := by linear_combination huv₃
  subst hp hq
  have hs : (C ω) ^ 2 + C ω + 1 = 0 := by simpa using congrArg C hω3
  simp only [map_neg, map_mul, map_add, map_pow, map_ofNat]
  linear_combination (-(-(-X + C u + C v) * (-X * C u - X * C v + C u ^ 2 * C ω - C u ^ 2 +
    C u * C v * C ω ^ 2 - C u * C v * C ω + C u * C v + C v ^ 2 * C ω - C v ^ 2))) * hs

/-- **Cardano's quantities exist** (Stewart, §1.4, (1.6)–(1.7), pp. 25–26, where `u`, `v` are
the cubes of the `u`, `v` here): over an algebraically closed field in which `3 ≠ 0`, every
`p, q` admit `u, v` with `u³ + v³ = -q` and `uv = -p/3`. Proved here: `u³` is a root `t` of
`T² + qT - p³/27`, and `v = -p/(3u)`, or `v³ = -q` when `u = 0`. The hypothesis `3 ≠ 0` makes
`-p/3` the quotient of the source; if `3 = 0` then `-p/3` is `0` in Lean and `u = 0`, `v³ = -q`
would satisfy the two equations without giving roots of the cubic. -/
theorem exists_cardano [IsAlgClosed K] (h3 : (3 : K) ≠ 0) (p q : K) :
    ∃ u v : K, u ^ 3 + v ^ 3 = -q ∧ u * v = -p / 3 := by
  obtain ⟨t, ht⟩ := IsAlgClosed.exists_root (C 1 * X ^ 2 + C q * X + C (-(p ^ 3 / 27)) : K[X])
    (by rw [degree_quadratic one_ne_zero]; norm_num)
  have ht' : t ^ 2 + q * t - p ^ 3 / 27 = 0 := by
    simp only [IsRoot.def, eval_add, eval_mul, eval_C, eval_pow, eval_X] at ht
    linear_combination ht
  have h27 : (27 : K) ≠ 0 := by rw [show (27 : K) = 3 ^ 3 by norm_num]; exact pow_ne_zero 3 h3
  obtain ⟨u, hu⟩ := IsAlgClosed.exists_pow_nat_eq t (show 0 < 3 by norm_num)
  by_cases hu0 : u = 0
  · obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq (-q) (show 0 < 3 by norm_num)
    have ht0 : t = 0 := by rw [← hu, hu0]; norm_num
    have hp : p = 0 := by
      rw [ht0] at ht'
      have : p ^ 3 = 0 := by field_simp at ht'; simpa using ht'
      exact pow_eq_zero_iff (by norm_num) |>.1 this
    exact ⟨0, v, by rw [hv]; ring, by rw [hp]; ring⟩
  · refine ⟨u, -p / (3 * u), ?_, by field_simp⟩
    have hu3 : u ^ 3 ≠ 0 := pow_ne_zero 3 hu0
    rw [← hu] at ht'
    field_simp
    field_simp at ht'
    linear_combination ht'

/-- **Cardano's formula from the Lagrange resolvents** (Escofier, §10.7, pp. 184–186): if
`X³ + pX + q = (X - α₀)(X - α₁)(X - α₂)` and `ω` is a primitive cube root of unity, then
`u = (α₀ + ωα₁ + ω²α₂)/3` and `v = (α₀ + ω²α₁ + ωα₂)/3` satisfy `u³ + v³ = -q` and
`uv = -p/3`, and `α₀ = u + v`, `α₁ = ω²u + ωv`, `α₂ = ωu + ω²v`. Proved here from Vieta's formulas
for the cubic, modulo `ω² + ω + 1 = 0`. -/
theorem exists_cardano_of_roots {ω p q : K} (hω : IsPrimitiveRoot ω 3) {α : Fin 3 → K}
    (hf : X ^ 3 + C p * X + C q = ∏ i, (X - C (α i))) {u v : K}
    (hu : 3 * u = α 0 + ω * α 1 + ω ^ 2 * α 2) (hv : 3 * v = α 0 + ω ^ 2 * α 1 + ω * α 2) :
    u ^ 3 + v ^ 3 = -q ∧ u * v = -p / 3 ∧
      α 0 = u + v ∧ α 1 = ω ^ 2 * u + ω * v ∧ α 2 = ω * u + ω ^ 2 * v := by
  have hω3 : ω ^ 2 + ω + 1 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero] at this
    linear_combination this
  have h3 : (3 : K) ≠ 0 := by
    have := hω.neZero'
    exact_mod_cast this.out
  have h : (∏ i, (X - C (α i)) : K[X]) = X ^ 3 - C (α 0 + α 1 + α 2) * X ^ 2 +
      C (α 0 * α 1 + α 0 * α 2 + α 1 * α 2) * X - C (α 0 * α 1 * α 2) := by
    simp only [Fin.prod_univ_three, map_add, map_mul]
    ring
  rw [h] at hf
  have h2 := congrArg (fun g : K[X] ↦ g.coeff 2) hf
  have h1 := congrArg (fun g : K[X] ↦ g.coeff 1) hf
  have h0 := congrArg (fun g : K[X] ↦ g.coeff 0) hf
  simp only [coeff_add, coeff_sub, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_X_pow, coeff_C]
    at h2 h1 h0
  norm_num at h2 h1 h0
  have e0 : α 0 = u + v := mul_left_cancel₀ h3 (by
    linear_combination (-1) * hu + (-1) * hv + (-(α 1) - (α 2)) * hω3 + h2)
  have e1 : α 1 = ω ^ 2 * u + ω * v := mul_left_cancel₀ h3 (by
    linear_combination (-ω ^ 2) * hu + (-ω) * hv +
      (-(α 0) - 2 * (α 1) * ω + 2 * (α 1) - (α 2) * ω ^ 2 + (α 2) * ω - (α 2)) * hω3 + h2)
  have e2 : α 2 = ω * u + ω ^ 2 * v := mul_left_cancel₀ h3 (by
    linear_combination (-ω) * hu + (-ω ^ 2) * hv +
      (-(α 0) - (α 1) * ω ^ 2 + (α 1) * ω - (α 1) - 2 * (α 2) * ω + 2 * (α 2)) * hω3 + h2)
  rw [e0, e1, e2] at h1 h0
  refine ⟨?_, ?_, e0, e1, e2⟩
  · linear_combination h0 +
      (-u ^ 3 * ω + u ^ 3 - u ^ 2 * v * ω ^ 2 - u * v ^ 2 * ω ^ 2 - v ^ 3 * ω + v ^ 3) * hω3
  · rw [eq_div_iff h3]
    linear_combination h1 +
      (u ^ 2 * ω + u * v * ω ^ 2 - u * v * ω + 3 * u * v + v ^ 2 * ω) * hω3

variable {R : Type*} [CommRing R] {b c d : R} {α : Fin 4 → R}

/-- **Vieta's formulas for the depressed quartic**, by comparing coefficients. -/
theorem vieta_of_X_pow_four_add (hf : X ^ 4 + C b * X ^ 2 + C c * X + C d = ∏ j, (X - C (α j))) :
    α 0 + α 1 + α 2 + α 3 = 0 ∧
      b = α 0 * α 1 + α 0 * α 2 + α 0 * α 3 + α 1 * α 2 + α 1 * α 3 + α 2 * α 3 ∧
      c = -(α 0 * α 1 * α 2 + α 0 * α 1 * α 3 + α 0 * α 2 * α 3 + α 1 * α 2 * α 3) ∧
      d = α 0 * α 1 * α 2 * α 3 := by
  have h : (∏ j, (X - C (α j)) : R[X]) =
      X ^ 4 - C (α 0 + α 1 + α 2 + α 3) * X ^ 3 +
        C (α 0 * α 1 + α 0 * α 2 + α 0 * α 3 + α 1 * α 2 + α 1 * α 3 + α 2 * α 3) * X ^ 2 -
        C (α 0 * α 1 * α 2 + α 0 * α 1 * α 3 + α 0 * α 2 * α 3 + α 1 * α 2 * α 3) * X +
        C (α 0 * α 1 * α 2 * α 3) := by
    simp only [Fin.prod_univ_four, map_add, map_mul]
    ring
  rw [h] at hf
  have h3 := congrArg (fun g : R[X] ↦ g.coeff 3) hf
  have h2 := congrArg (fun g : R[X] ↦ g.coeff 2) hf
  have h1 := congrArg (fun g : R[X] ↦ g.coeff 1) hf
  have h0 := congrArg (fun g : R[X] ↦ g.coeff 0) hf
  simp only [coeff_add, coeff_sub, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_X_pow, coeff_C]
    at h3 h2 h1 h0
  norm_num at h3 h2 h1 h0
  refine ⟨?_, h2, ?_, h0⟩
  · linear_combination h3
  · linear_combination h1

/-- **Ferrari's cubic** (Escofier, §10.8, pp. 186–188): for the roots `αⱼ` of
`X⁴ + bX² + cX + d`, the squares `(αᵢ + αⱼ)²`, `j ≠ i`, are the roots of
`X³ + 2bX² + (b² - 4d)X - c²`. The cubic term of a quartic is removed by Tau Ceti's
`TauCeti.quartic_comp_X_sub_C` (`TauCeti/FieldTheory/GaloisGroups/Depression.lean`), and Ferrari's
cubic is Tau Ceti's `TauCeti.resolventCubic` shifted by `X ↦ X + b`, whose roots
`TauCeti.quarticD4Spec_specialize_depressed` gives
(`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quartic/Basic.lean`). Proved here from Vieta's
formulas. -/
theorem ferrari_prod_X_sub_C_sq
    (hf : X ^ 4 + C b * X ^ 2 + C c * X + C d = ∏ j, (X - C (α j))) (i : Fin 4) :
    ∏ j ∈ Finset.univ.erase i, (X - C ((α i + α j) ^ 2)) =
      X ^ 3 + C (2 * b) * X ^ 2 + C (b ^ 2 - 4 * d) * X - C (c ^ 2) := by
  obtain ⟨h1, rfl, rfl, rfl⟩ := vieta_of_X_pow_four_add hf
  have e0 : (Finset.univ : Finset (Fin 4)).erase 0 = {1, 2, 3} := by decide
  have e1 : (Finset.univ : Finset (Fin 4)).erase 1 = {0, 2, 3} := by decide
  have e2 : (Finset.univ : Finset (Fin 4)).erase 2 = {0, 1, 3} := by decide
  have e3 : (Finset.univ : Finset (Fin 4)).erase 3 = {0, 1, 2} := by decide
  have h0 : α 0 = -(α 1 + α 2 + α 3) := by linear_combination h1
  fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, e0, e1, e2, e3,
      Finset.mem_insert, Finset.mem_singleton, Fin.reduceEq, or_self, not_false_eq_true,
      Finset.prod_insert, Finset.prod_singleton, h0] <;>
    simp only [map_add, map_mul, map_neg, map_sub, map_pow, map_ofNat] <;>
    ring

/-- **Ferrari: the product of the square roots.** `∏_{j ≠ i} (αᵢ + αⱼ) = -c`, from Vieta's
formulas. -/
theorem ferrari_prod (hf : X ^ 4 + C b * X ^ 2 + C c * X + C d = ∏ j, (X - C (α j)))
    (i : Fin 4) :
    ∏ j ∈ Finset.univ.erase i, (α i + α j) = -c := by
  obtain ⟨h0, -, h3, -⟩ := vieta_of_X_pow_four_add hf
  have e0 : (Finset.univ : Finset (Fin 4)).erase 0 = {1, 2, 3} := by decide
  have e1 : (Finset.univ : Finset (Fin 4)).erase 1 = {0, 2, 3} := by decide
  have e2 : (Finset.univ : Finset (Fin 4)).erase 2 = {0, 1, 3} := by decide
  have e3 : (Finset.univ : Finset (Fin 4)).erase 3 = {0, 1, 2} := by decide
  fin_cases i
  · simp only [Fin.zero_eta, e0]
    rw [Finset.prod_insert (by decide), Finset.prod_pair (by decide)]
    linear_combination (α 0) ^ 2 * h0 + h3
  · simp only [Fin.mk_one, e1]
    rw [Finset.prod_insert (by decide), Finset.prod_pair (by decide)]
    linear_combination (α 1) ^ 2 * h0 + h3
  · simp only [Fin.reduceFinMk, e2]
    rw [Finset.prod_insert (by decide), Finset.prod_pair (by decide)]
    linear_combination (α 2) ^ 2 * h0 + h3
  · simp only [Fin.reduceFinMk, e3]
    rw [Finset.prod_insert (by decide), Finset.prod_pair (by decide)]
    linear_combination (α 3) ^ 2 * h0 + h3

/-- **Ferrari: the root from the square roots.** `∑_{j ≠ i} (αᵢ + αⱼ) = 2αᵢ`, from Vieta's
formulas. -/
theorem ferrari_sum (hf : X ^ 4 + C b * X ^ 2 + C c * X + C d = ∏ j, (X - C (α j)))
    (i : Fin 4) :
    ∑ j ∈ Finset.univ.erase i, (α i + α j) = 2 * α i := by
  obtain ⟨h0, -⟩ := vieta_of_X_pow_four_add hf
  rw [Finset.sum_erase_eq_sub (Finset.mem_univ i), Fin.sum_univ_four]
  linear_combination h0

/-- **Ferrari's factorization** (Stewart, §1.4, (1.11)–(1.12), pp. 28–29): if `w² = 2u`,
`w ≠ 0` and `8u³ + 8pu² + (2p² - 8r)u - q² = 0`, then `X⁴ + pX² + qX + r` is the product of
`X² - wX + (p/2 + u + q/(2w))` and `X² + wX + (p/2 + u - q/(2w))`. The hypotheses `w² = 2u` and
`w ≠ 0` force `2 ≠ 0`. The coefficient `2p² - 8r` is the one Stewart's derivation gives; the
printed (1.12) has `2p - 8r`. Proved here by completing the square. The Mathlib Archive, which
cannot be imported, has Ferrari's method as an equivalence for the roots
(`Theorems100.quartic_eq_zero_iff`, in
`Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`). -/
theorem ferrari_factorization {p q r u w : K} (hw : w ^ 2 = 2 * u)
    (hw0 : w ≠ 0) (hu : 8 * u ^ 3 + 8 * p * u ^ 2 + (2 * p ^ 2 - 8 * r) * u - q ^ 2 = 0) :
    X ^ 4 + C p * X ^ 2 + C q * X + C r =
      (X ^ 2 - C w * X + C (p / 2 + u + q / (2 * w))) *
        (X ^ 2 + C w * X + C (p / 2 + u - q / (2 * w))) := by
  have h2 : (2 : K) ≠ 0 := fun h ↦ hw0 (by simpa [h] using hw)
  have hu0 : u ≠ 0 := by rintro rfl; exact hw0 (by simpa using hw)
  obtain ⟨P, rfl⟩ : ∃ P, p = 2 * P := ⟨p / 2, by field_simp⟩
  obtain ⟨t, rfl⟩ : ∃ t, q = 2 * w * t := ⟨q / (2 * w), by field_simp⟩
  have hr : r = (P + u) ^ 2 - t ^ 2 := by
    have h8 : (8 : K) * u ≠ 0 :=
      mul_ne_zero (by rw [show (8 : K) = 2 ^ 3 by norm_num]; exact pow_ne_zero 3 h2) hu0
    apply mul_left_cancel₀ h8
    linear_combination -hu + (-4 * t ^ 2) * hw
  subst hr
  have e1 : 2 * P / 2 = P := by field_simp
  have e2 : 2 * w * t / (2 * w) = t := by field_simp
  rw [e1, e2]
  have hw' : (C w) ^ 2 = 2 * C u := by rw [← map_pow, hw, map_mul, map_ofNat]
  simp only [map_add, map_sub, map_mul, map_pow, map_ofNat]
  linear_combination X ^ 2 * hw'

end CubicQuartic

/-! ## Layer 5: the general polynomial and the theorem of Abel and Ruffini -/

section RationalFunctions

variable (F : Type*) [Field F] (n : ℕ)

/-- The action of `Sₙ` on `F(t₁, …, tₙ)` by permuting the variables. On polynomials, the
stabilizer of a polynomial under this renaming is Tau Ceti's `MvPolynomial.renameStabilizer`
(`TauCeti/FieldTheory/GaloisGroups/Resolvent/Symmetric.lean`). -/
def MvPolynomial.permAlgEquivHom : Equiv.Perm (Fin n) →*
    (FractionRing (MvPolynomial (Fin n) F) ≃ₐ[F]
      FractionRing (MvPolynomial (Fin n) F)) :=
  (IsFractionRing.fieldEquivOfAlgEquivHom F (FractionRing (MvPolynomial (Fin n) F))).comp
    { toFun := fun σ ↦ MvPolynomial.renameEquiv F σ
      map_one' := MvPolynomial.renameEquiv_refl F
      map_mul' := fun σ τ ↦ by
        rw [Equiv.Perm.mul_def, ← MvPolynomial.renameEquiv_trans]
        rfl }

/-- The subfield `F(s₁, …, sₙ)` of `F(t₁, …, tₙ)` generated by the elementary symmetric
polynomials. -/
def MvPolynomial.symmetricSubfield :
    IntermediateField F (FractionRing (MvPolynomial (Fin n) F)) :=
  adjoin F (Set.range fun i : Fin n ↦
    algebraMap (MvPolynomial (Fin n) F) _
      (MvPolynomial.esymm (Fin n) F ((i : ℕ) + 1)))

/-- The action of `Sₙ` on `F(t₁, …, tₙ)` is faithful: a permutation is determined by its effect
on the variables. -/
theorem MvPolynomial.permAlgEquivHom_injective : Function.Injective (permAlgEquivHom F n) := by
  refine (IsFractionRing.fieldEquivOfAlgEquivHom_injective F _ F
    (FractionRing (_root_.MvPolynomial (Fin n) F))).comp fun σ τ h ↦ ?_
  ext i
  have := congrArg
    (fun e : _root_.MvPolynomial (Fin n) F ≃ₐ[F] _ ↦ e (_root_.MvPolynomial.X i)) h
  simp only [MonoidHom.coe_mk, OneHom.coe_mk, _root_.MvPolynomial.renameEquiv_apply,
    _root_.MvPolynomial.rename_X, _root_.MvPolynomial.X_inj] at this
  rw [this]

/-- **The fixed field of `Sₙ` is `F(s₁, …, sₙ)`** (Lang, Chapter VI, §2, Example 4, p. 272;
Escofier, §12.5.4, p. 211). The content is in Tau Ceti in the vocabulary of symmetric algebras:
for a faithful representation `ρ` of a finite group `G`, `Frac(Sym M)` is Galois over
`Frac(Sym(M)^G)` with group `G`
(`Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
`TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`), and for the permutation
representation of `Sₙ` the invariants are the symmetric polynomials, a polynomial algebra on
`e₁, …, eₙ` (`Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
`Representation.esymmSymmetricAlgebraInvariantsEquiv`,
`TauCeti/RepresentationTheory/SymmetricAlgebra/Permutation.lean`). The target is that theorem on
`FractionRing (MvPolynomial (Fin n) F)`, for `permAlgEquivHom` and the intermediate field
`symmetricSubfield`. -/
theorem MvPolynomial.fixedField_range_permAlgEquivHom :
    fixedField (permAlgEquivHom F n).range = symmetricSubfield F n := by
  sorry

/-- **`F(t₁, …, tₙ)/F(s₁, …, sₙ)` is Galois of degree `n!`** (Stewart, Theorem 18.15, p. 210).
Derived here from the fixed field of `Sₙ`, `fixedField_range_permAlgEquivHom`, by Artin's theorem
(Mathlib's `FixedPoints.finrank_eq_card` and `IsGalois.of_fixed_field`) and the faithfulness of
the action. In the vocabulary of symmetric algebras it is Tau Ceti's
`Representation.isGalois_fractionRing_symmetricAlgebraInvariants` and
`Representation.finrank_fractionRing_symmetricAlgebraInvariants`
(`TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`) for the permutation representation
of `Sₙ`. -/
theorem MvPolynomial.isGalois_symmetricSubfield :
    IsGalois (symmetricSubfield F n) (FractionRing (MvPolynomial (Fin n) F)) ∧
      Module.finrank (symmetricSubfield F n) (FractionRing (MvPolynomial (Fin n) F)) =
        n.factorial := by
  classical
  have : Finite (permAlgEquivHom F n).range :=
    Finite.of_surjective _ (permAlgEquivHom F n).rangeRestrict_surjective
  have h := FixedPoints.finrank_eq_card (permAlgEquivHom F n).range
    (FractionRing (_root_.MvPolynomial (Fin n) F))
  rw [Fintype.card_eq_nat_card,
    ← Nat.card_congr (MonoidHom.ofInjective (permAlgEquivHom_injective F n)).toEquiv,
    Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin] at h
  rw [← fixedField_range_permAlgEquivHom F n]
  exact ⟨IsGalois.of_fixed_field _ (permAlgEquivHom F n).range, h⟩

end RationalFunctions

variable (F : Type*) [Field F] (n : ℕ)

/-- The **general polynomial** `Xⁿ + a₁Xⁿ⁻¹ + ⋯ + aₙ` over `F(a₁, …, aₙ)`: Mathlib's free monic
polynomial `Polynomial.freeMonic F n`, read over the field of fractions. The coefficient of `Xᵏ`
is the variable `k : Fin n`, so that `aⱼ` is the variable `n - j`. -/
def genericPolynomial : (FractionRing (MvPolynomial (Fin n) F))[X] :=
  (Polynomial.freeMonic F n).map
    (algebraMap (MvPolynomial (Fin n) F) (FractionRing (MvPolynomial (Fin n) F)))

/-- **The general polynomial is irreducible** for `n ≥ 1`, over every field. The sources do not
state it; it follows from the Galois group `Sₙ` of Lang's Example 4 (Chapter VI, §2, p. 272),
which is transitive on the roots. The route here is direct and does not use the Galois group:
setting the variables `k ≥ 1` to `0` gives `Xⁿ + t₀`, which is Eisenstein at `t₀`. -/
theorem irreducible_genericPolynomial (hn : 1 ≤ n) : Irreducible (genericPolynomial F n) := by
  sorry

/-- **The general polynomial has Galois group `Sₙ`**, for every `n` and over every field (Lang,
Chapter VI, §2, Example 4, p. 272; Stewart, Theorem 18.15, p. 210). The isomorphism
`aⱼ ↦ (-1)ʲ sⱼ` of `F(a₁, …, aₙ)` with `F(s₁, …, sₙ)` carries the general polynomial to
`∏ᵢ (X - tᵢ)`, which is separable with splitting field `F(t₁, …, tₙ)` of degree `n!`
(`MvPolynomial.isGalois_symmetricSubfield`); by `IsSplittingField.exists_ringEquiv_extend` the
splitting field of the general polynomial has the same degree, which is the order of its Galois
group (`Polynomial.Gal.card_of_separable`), and
`Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree` concludes. No
case is excepted: for `n = 0, 1` the polynomial is `1` or `X + a₁` and the group is trivial, and
`X² + a₁X + a₂` is separable in characteristic `2`. -/
theorem hasFullSymmetricGaloisGroup_genericPolynomial :
    (genericPolynomial F n).HasFullSymmetricGaloisGroup := by
  sorry

/-- **The theorem of Abel and Ruffini** (Stewart, Theorem 18.16, p. 211; Escofier, §12.5.4,
p. 211): for `n ≥ 5` no root of the general polynomial in an algebraic closure of
`F(a₁, …, aₙ)` is expressible by radicals, over every field. It is derived from
`irreducible_genericPolynomial` and `hasFullSymmetricGaloisGroup_genericPolynomial`: a root
expressible by radicals would make the Galois group solvable, and the group is isomorphic to the
group of permutations of `n ≥ 5` points. For `n ≤ 4` the Galois group is solvable, by Tau Ceti's
`Polynomial.isSolvable_gal_of_natDegree_le_four` (`TauCeti/FieldTheory/GaloisGroups/Degree.lean`),
and in characteristic `0` the roots are then expressible by radicals, by Tau Ceti's radical
criterion `TauCeti.isSolvable_iff_forall_mem_solvableByRad` in its polynomial form
`TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`
(`TauCeti/FieldTheory/AbelRuffini.lean`, PolynomialGaloisGroupsPartIII 3.1–3.2). -/
theorem notMem_solvableByRad_of_mem_rootSet_genericPolynomial (hn : 5 ≤ n)
    {x : AlgebraicClosure (FractionRing (MvPolynomial (Fin n) F))}
    (hx : x ∈ (genericPolynomial F n).rootSet
      (AlgebraicClosure (FractionRing (MvPolynomial (Fin n) F)))) :
    x ∉ solvableByRad (FractionRing (MvPolynomial (Fin n) F))
      (AlgebraicClosure (FractionRing (MvPolynomial (Fin n) F))) := by
  intro hs
  have hdeg : (genericPolynomial F n).natDegree = n := by
    rw [genericPolynomial, (Polynomial.monic_freeMonic F n).natDegree_map,
      Polynomial.natDegree_freeMonic]
  have hsol := isSolvable_gal_of_irreducible hs (irreducible_genericPolynomial F n (by omega))
    (Polynomial.mem_rootSet.mp hx).2
  obtain ⟨e⟩ := (hasFullSymmetricGaloisGroup_genericPolynomial F n).nonempty_mulEquiv
  rw [hdeg] at e
  have : Group.IsSolvable (Equiv.Perm (Fin n)) :=
    Group.isSolvable_of_isSolvable_injective (f := e.symm.toMonoidHom) e.symm.injective
  exact Equiv.Perm.not_isSolvable (Fin n) (by simpa using hn) this

/-- **A family of quintics with Galois group `S₅`**: if a prime `p` divides the natural numbers
`a` and `b`, `p²` does not divide `b`, and `b < a`, then `X⁵ - aX + b` over `ℚ` has Galois group
`S₅`. The sources state the criterion (an irreducible polynomial of prime degree `p` over `ℚ`
with exactly two nonreal roots has group `S_p`: Stewart, Lemma 15.9, p. 176; Lang, Chapter VI,
§2, Example 6, p. 273) and one quintic each (`X⁵ - 6X + 3` in Stewart, Theorem 15.10, p. 177;
`X⁵ - 4X + 2` in Lang's example). The family with these hypotheses is that of the Mathlib
Archive (`AbelRuffini.irreducible_Phi` and `AbelRuffini.gal_Phi`, with
`AbelRuffini.not_solvable_by_rad` for the roots, in
`Archive/Wiedijk100Theorems/AbelRuffini.lean`); the Archive is not part of Mathlib and cannot be
imported, so the statement is a target, and that proof is the route. That the roots are not
expressible by radicals is Tau Ceti's `Irreducible.notMem_solvableByRad_of_prime_degree`
(`TauCeti/FieldTheory/AbelRuffini/PrimeDegree.lean`). -/
theorem hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C {a b p : ℕ} (hp : p.Prime)
    (hpa : p ∣ a) (hpb : p ∣ b) (hp2b : ¬p ^ 2 ∣ b) (hab : b < a) :
    (X ^ 5 - C (a : ℚ) * X + C (b : ℚ)).HasFullSymmetricGaloisGroup := by
  sorry

-- Route tools of Layer 5: the fundamental theorem of symmetric polynomials and the criterion for
-- algebraic independence (from which Tau Ceti proves the statement 5.1 consumes), the passage of
-- a Galois group to fraction fields with the generation of the symmetric polynomials by the
-- elementary ones (5.2), the three steps of the
-- irreducibility of the general polynomial (Gauss's lemma, reduction along a ring homomorphism,
-- Eisenstein), the order of the Galois group of a separable polynomial, Tau Ceti's criterion for
-- Galois group `Sₙ` by that order, and the criterion for prime degree.
#check @MvPolynomial.esymmAlgHom_injective
#check @algebraicIndependent_iff_injective_aeval
#check @IsGaloisGroup.to_isFractionRing
#check @MvPolynomial.esymmAlgHom_surjective
#check @Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map
#check @Polynomial.Monic.irreducible_of_irreducible_map
#check @Polynomial.irreducible_of_eisenstein_criterion
#check @Polynomial.Gal.card_of_separable
#check @Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree
#check @Polynomial.Gal.galActionHom_bijective_of_prime_degree'

/-! ## Layer 6: constructible numbers and the theorem of Gauss and Wantzel -/

/-- **Points constructible with ruler and compass** from `0` and `1` (Stewart, Definitions 7.2
and 7.4, pp. 91–92; Escofier, §5.1, p. 79): a new point is an intersection of two distinct lines
through constructed points, of such a line with a circle centred at a constructed point whose
radius is the distance of two distinct constructed points, or of two distinct such circles. -/
inductive IsRulerCompassConstructible : ℂ → Prop
  | zero : IsRulerCompassConstructible 0
  | one : IsRulerCompassConstructible 1
  | lineLine {a b c d z : ℂ} :
      IsRulerCompassConstructible a → IsRulerCompassConstructible b →
      IsRulerCompassConstructible c → IsRulerCompassConstructible d → a ≠ b → c ≠ d →
      line[ℝ, a, b] ≠ line[ℝ, c, d] → z ∈ line[ℝ, a, b] → z ∈ line[ℝ, c, d] →
      IsRulerCompassConstructible z
  | lineCircle {a b c d e z : ℂ} :
      IsRulerCompassConstructible a → IsRulerCompassConstructible b →
      IsRulerCompassConstructible c → IsRulerCompassConstructible d →
      IsRulerCompassConstructible e → a ≠ b → d ≠ e → z ∈ line[ℝ, a, b] →
      z ∈ Metric.sphere c (dist d e) → IsRulerCompassConstructible z
  | circleCircle {c d e c' d' e' z : ℂ} :
      IsRulerCompassConstructible c → IsRulerCompassConstructible d →
      IsRulerCompassConstructible e → IsRulerCompassConstructible c' →
      IsRulerCompassConstructible d' → IsRulerCompassConstructible e' → d ≠ e → d' ≠ e' →
      (c, dist d e) ≠ (c', dist d' e') → z ∈ Metric.sphere c (dist d e) →
      z ∈ Metric.sphere c' (dist d' e') → IsRulerCompassConstructible z

/-- The field of **constructible numbers**, the smallest subfield of `ℂ` that contains a square
root of each of its elements (Stewart's Pythagorean closure of `ℚ`, Definition 7.6, p. 92). -/
def constructibleField : Subfield ℂ :=
  sInf {K : Subfield ℂ | ∀ z : ℂ, z ^ 2 ∈ K → z ∈ K}

/-- **Ruler-and-compass constructibility is membership in `constructibleField`** (Stewart,
Theorem 7.7, p. 93; Escofier, §5.5, p. 83, and §5.7, p. 85). -/
theorem isRulerCompassConstructible_iff {z : ℂ} :
    IsRulerCompassConstructible z ↔ z ∈ constructibleField := by
  sorry

/-- **Constructible numbers are the elements of towers of quadratic extensions** (Stewart,
Theorem 7.11, p. 97): `z ∈ constructibleField` exactly when there are `β₀, …, β_{r-1}` with
`βᵢ² ∈ ℚ(β₀, …, β_{i-1})` and `z ∈ ℚ(β₀, …, β_{r-1})`. The towers are iterated; Tau Ceti's
`TauCeti.Multiquadratic.sqrtTower` (`TauCeti/NumberTheory/Multiquadratic/SquareClass/Basic.lean`)
is the field generated by square roots of elements of the base field. -/
theorem mem_constructibleField_iff_exists_tower {z : ℂ} :
    z ∈ constructibleField ↔ ∃ (r : ℕ) (β : Fin r → ℂ),
      (∀ i, β i ^ 2 ∈ adjoin ℚ (β '' {j | j < i})) ∧ z ∈ adjoin ℚ (Set.range β) := by
  sorry

/-- **Constructible numbers have degree a power of `2`** (Stewart, Theorem 7.12, p. 98;
Escofier, §5.5, p. 83). -/
theorem exists_natDegree_minpoly_eq_two_pow {z : ℂ} (hz : z ∈ constructibleField) :
    IsIntegral ℚ z ∧ ∃ k : ℕ, (minpoly ℚ z).natDegree = 2 ^ k := by
  sorry

/-- **A Galois extension of degree `2ᵏ` consists of constructible numbers** (Stewart,
Proposition 20.4, p. 231, stated for normal extensions, which are the Galois extensions in
characteristic `0`). Each quadratic step of the tower is generated by a square root, by Tau Ceti's
`TauCeti.IntermediateField.exists_sq_mem_range_adjoin_simple_eq_of_finrank_eq_two`
(`TauCeti/FieldTheory/IntermediateField/Quadratic.lean`). -/
theorem le_constructibleField_of_finrank_eq_two_pow (L : IntermediateField ℚ ℂ)
    [FiniteDimensional ℚ L] [IsGalois ℚ L] {k : ℕ} (hk : Module.finrank ℚ L = 2 ^ k) :
    L.toSubfield ≤ constructibleField := by
  sorry

/-- **Gauss–Wantzel, algebraic form**: for `n ≠ 0`, `e^{2πi/n}` is constructible exactly when
`φ(n)` is a power of `2`. Stewart, Theorem 20.13, p. 234, states the Fermat-prime form; the route
differs from Stewart's proof by passing through the totient. -/
theorem exp_mem_constructibleField_iff_totient {n : ℕ} (hn : n ≠ 0) :
    Complex.exp (2 * Real.pi * Complex.I / n) ∈ constructibleField ↔
      ∃ k : ℕ, n.totient = 2 ^ k := by
  sorry

/-- **Integers with totient a power of `2`**: `φ(n)` is a power of `2` exactly when
`n = 2ᵏ p₁ ⋯ p_r` for distinct Fermat primes `pᵢ = 2^{2^m} + 1`, `m ≥ 0`. This is the number
theory behind Stewart, Theorem 20.13, p. 234, in totient form; Stewart's proof argues prime by
prime without the totient. -/
theorem Nat.totient_eq_two_pow_iff (n : ℕ) :
    (∃ k : ℕ, n.totient = 2 ^ k) ↔
      ∃ (k : ℕ) (s : Finset ℕ), (∀ p ∈ s, p.Prime ∧ ∃ m : ℕ, p = Nat.fermatNumber m) ∧
        n = 2 ^ k * ∏ p ∈ s, p := by
  sorry

/-- **The theorem of Gauss and Wantzel** (Stewart, Theorem 20.13, p. 234, with the exponent
`m = 0` allowed): for `n ≠ 0`, the vertex `e^{2πi/n}` of the regular `n`-gon is constructible with
ruler and compass exactly when `n = 2ᵏ p₁ ⋯ p_r` for distinct Fermat primes `pᵢ`. Derived here
from the three admitted statements it composes. -/
theorem isRulerCompassConstructible_exp_iff {n : ℕ} (hn : n ≠ 0) :
    IsRulerCompassConstructible (Complex.exp (2 * Real.pi * Complex.I / n)) ↔
      ∃ (k : ℕ) (s : Finset ℕ), (∀ p ∈ s, p.Prime ∧ ∃ m : ℕ, p = Nat.fermatNumber m) ∧
        n = 2 ^ k * ∏ p ∈ s, p := by
  rw [isRulerCompassConstructible_iff, exp_mem_constructibleField_iff_totient hn,
    Nat.totient_eq_two_pow_iff]

-- Route tools of Layer 6: subgroups of every order in a `2`-group, the degree and the
-- irreducibility of cyclotomic fields over `ℚ`, and primes of the form `2ʲ + 1`.
#check @Sylow.exists_subgroup_card_pow_succ
#check @IsCyclotomicExtension.finrank
#check @Polynomial.cyclotomic.irreducible_rat
#check @Nat.pow_of_pow_add_prime

/-! ## Layer 7: densities of factorization patterns -/

open Filter Topology IsDedekindDomain
open scoped NumberField

/-- **Natural density over `ℚ` as a proportion of rational primes.** If the primes of `𝓞 ℚ` whose
norm satisfies `P` have natural density `δ`, the proportion of the primes `p ≤ N` with `P p`
tends to `δ`; `P` is satisfied only by primes. The density is defined through Tau Ceti's count
`TauCeti.primeCount` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Counting.lean`); the route
counts the primes of `𝓞 ℚ` of norm at most `N` by `TauCeti.image_absNorm_primesLE_rat` and
`TauCeti.primeCount_rat_univ` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Prime/Rat.lean`). -/
theorem tendsto_card_filter_div_of_hasNaturalDensity (P : ℕ → Prop) [DecidablePred P]
    (hP : ∀ p, P p → p.Prime) {δ : ℝ}
    (h : NumberField.Set.HasNaturalDensity
      {𝔭 : HeightOneSpectrum (𝓞 ℚ) | P (Ideal.absNorm 𝔭.asIdeal)} δ) :
    Tendsto (fun N : ℕ ↦ (((Finset.range (N + 1)).filter P).card : ℝ) /
      ((Finset.range (N + 1)).filter Nat.Prime).card) atTop (𝓝 δ) := by
  sorry

/-- **Class functions summed over conjugacy classes.** Summing the sizes of the classes on which a
class function takes the value `b` counts the elements where it takes the value `b`. Proved here:
the conjugacy classes partition the level set. -/
theorem sum_natCard_carrier_filter {G β : Type*} [Group G] [Finite G] [Fintype (ConjClasses G)]
    (φ : G → β) (hφ : ∀ g h, IsConj g h → φ g = φ h) (b : β)
    [DecidablePred fun C : ConjClasses G ↦ φ C.out = b] :
    ∑ C ∈ Finset.univ.filter (fun C : ConjClasses G ↦ φ C.out = b), Nat.card C.carrier =
      Nat.card {g : G // φ g = b} := by
  classical
  have := Fintype.ofFinite G
  have hmem : ∀ (C : ConjClasses G) (g : G), g ∈ C.carrier ↔ ConjClasses.mk g = C := fun C g ↦
    ConjClasses.mem_carrier_iff_mk_eq
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  have hU : Finset.univ.filter (fun g ↦ φ g = b) =
      (Finset.univ.filter (fun C : ConjClasses G ↦ φ C.out = b)).biUnion
        (fun C ↦ Finset.univ.filter (fun g ↦ ConjClasses.mk g = C)) := by
    ext g
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion,
      exists_eq_right']
    rw [hφ g _ (ConjClasses.mk_eq_mk_iff_isConj.1 (Quotient.out_eq _).symm)]
  rw [hU, Finset.card_biUnion]
  · refine Finset.sum_congr rfl fun C _ ↦ ?_
    rw [Nat.card_eq_card_toFinset]
    congr 1
    ext g
    rw [Set.mem_toFinset, hmem, Finset.mem_filter]
    exact (and_iff_right (Finset.mem_univ g)).symm
  · intro C _ D _ hCD
    refine Finset.disjoint_left.2 fun g hg hg' ↦ hCD ?_
    simp only [Finset.mem_filter] at hg hg'
    exact hg.2.symm.trans hg'.2

attribute [local instance] Polynomial.Gal.splits_ℚ_ℂ

open scoped Classical in
/-- **The Frobenius density theorem for factorization patterns** (Pohst–Zassenhaus, p. 130;
Prasolov, p. 218, for irreducible `f` and without the density value): if `f ∈ ℤ[X]` is monic and
separable over `ℚ`, then for every multiset `λ` the proportion of the primes `p ≤ N` for which
`f mod p` is separable with factor degrees `λ` tends to the proportion of elements of `Gal(f/ℚ)`
of full cycle type `λ` on the complex roots of `f`. The route takes Chebotarev's theorem from
`TauCeti/NumberTheory/Chebotarev/` (`NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`
for the sets `NumberField.Chebotarev.frobeniusPrimeSet`, with
`NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`,
`NumberField.Chebotarev.mem_frobeniusPrimeSet_iff_artinSymbol_eq` and
`NumberField.Chebotarev.ramifiedPrimes`) and Dedekind's theorem from
`TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean`
(`TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`, the form for an
arithmetic Frobenius of `TauCeti.NumberField.exists_gal_fullCycleType_eq_factorizationType`).

Tau Ceti has the same density statement in the vocabulary of residue degrees: for an intermediate
field `E` of a finite Galois extension `L/K` of number fields, the primes of `K` whose multiset
of residue degrees in `E` is `μ` have natural density the sum of `#C/#Gal(L/K)` over the classes
`C` acting on the cosets of `Gal(L/E)` with full cycle type `μ`
(`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`,
`TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplittingType.lean`). For irreducible `f` and
`E = ℚ(α)` it gives the statement here after the theorem of Dedekind and Kummer. The target is
the polynomial form: factor degrees modulo `p`, reducible `f`, a count of group elements, and
the proportion among the rational primes `p ≤ N`. -/
theorem tendsto_card_primes_factorDegrees {f : ℤ[X]} (hf : f.Monic)
    (hsep : (f.map (Int.castRingHom ℚ)).Separable) (lam : Multiset ℕ) :
    Tendsto (fun N : ℕ ↦
        (((Finset.range (N + 1)).filter fun p ↦ ∃ _ : Fact p.Prime,
            (f.map (Int.castRingHom (ZMod p))).Separable ∧ f.factorDegrees p = lam).card : ℝ) /
          ((Finset.range (N + 1)).filter Nat.Prime).card)
      atTop
      (𝓝 ((Nat.card {g : (f.map (Int.castRingHom ℚ)).Gal //
          (Gal.galActionHom _ ℂ g).fullCycleType =
            lam} : ℝ) /
        Nat.card (f.map (Int.castRingHom ℚ)).Gal)) := by
  sorry

-- Route tools of Layer 7: the primes of `𝓞 ℚ`, finite unions and finite changes of sets with a
-- natural density, and the conjugation invariance of the full cycle type.
#check @Rat.HeightOneSpectrum.primesEquiv
#check @NumberField.Set.hasNaturalDensity_biUnion_finset
#check @NumberField.Set.HasNaturalDensity.of_finite_symmDiff
#check @Equiv.Perm.fullCycleType_eq_of_isConj

end TauCetiRoadmap.SolvingPolynomialEquationsByRadicals
