import Mathlib

/-!
# Commuting matrices and Schur's bound: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's targets against
the pinned Mathlib, with the two definitions they need: every theorem with `sorry` and every
definition with a real body.

Matrices are endomorphisms `f : Module.End K V` of a finite-dimensional vector space `V` over a
field `K`; an `n × n` matrix is the case `V = Fin n → K`. The `K[X]`-module given by `f` is
Mathlib's `Module.AEval' f`, the space `V` on which `X` acts as `f`. The centralizer of a set of
endomorphisms is Mathlib's `Subalgebra.centralizer`, the subalgebra they generate is
`Algebra.adjoin`, and commutativity of a subalgebra is `IsMulCommutative` on its coercion to a
type.
-/

open Polynomial Module

noncomputable section

namespace TauCetiRoadmap.CommutingMatricesAndSchursBound

variable {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-! ## Layer 1: cyclic vectors and the Frobenius formula -/

/-- 1.0 An endomorphism `f` has a cyclic vector when some `v` has `v, f v, f² v, …` spanning
the whole space (for matrices: the matrix is nonderogatory). -/
def HasCyclicVector (f : Module.End K V) : Prop :=
  ∃ v : V, Submodule.span K (Set.range fun k : ℕ => (f ^ k) v) = ⊤

/-- 1.0 The intertwiners of `f` and `g`: the linear maps `T : W → V` with `f ∘ T = T ∘ g`, the
solutions of the matrix equation `A X = X B`. For `g = f` this is the centralizer of `f` as a
subspace. -/
def intertwiners (f : Module.End K V) (g : Module.End K W) : Submodule K (W →ₗ[K] V) where
  carrier := {T | f ∘ₗ T = T ∘ₗ g}
  add_mem' {S T} hS hT := by
    simp only [Set.mem_ofPred_eq] at *
    rw [LinearMap.comp_add, LinearMap.add_comp, hS, hT]
  zero_mem' := by simp
  smul_mem' c T hT := by
    simp only [Set.mem_ofPred_eq] at *
    rw [LinearMap.comp_smul, LinearMap.smul_comp, hT]

variable [FiniteDimensional K V] [FiniteDimensional K W]

/-- 1.1 An endomorphism has a cyclic vector if and only if the degree of its minimal polynomial
is the dimension of the space. -/
theorem hasCyclicVector_iff_natDegree_minpoly (f : Module.End K V) :
    HasCyclicVector f ↔ (minpoly K f).natDegree = finrank K V := by
  sorry

/-- 1.2 The Frobenius formula. If the `K[X]`-module of `f` is the product of the cyclic modules
`K[X]/(pᵢ)` and that of `g` the product of the `K[X]/(qⱼ)`, the intertwiners of `f` and `g` form
a space of dimension `∑ᵢ ∑ⱼ deg gcd(pᵢ, qⱼ)`. -/
theorem finrank_intertwiners [DecidableEq K] {r s : ℕ} (f : Module.End K V)
    (g : Module.End K W) (p : Fin r → K[X]) (q : Fin s → K[X])
    (eV : Module.AEval' f ≃ₗ[K[X]] Π i, K[X] ⧸ Ideal.span {p i})
    (eW : Module.AEval' g ≃ₗ[K[X]] Π j, K[X] ⧸ Ideal.span {q j}) :
    finrank K (intertwiners f g) = ∑ i, ∑ j, (gcd (p i) (q j)).natDegree := by
  sorry

/-! ## Layer 2: the centralizer of one endomorphism -/

/-- 2.1 The centralizer of `f` has dimension at least `dim V`, with equality exactly when `f`
has a cyclic vector. -/
theorem finrank_le_finrank_centralizer (f : Module.End K V) :
    finrank K V ≤ finrank K (Subalgebra.centralizer K {f}) ∧
      (finrank K (Subalgebra.centralizer K {f}) = finrank K V ↔ HasCyclicVector f) := by
  sorry

/-- 2.2 Every endomorphism commuting with `f` is a polynomial in `f` exactly when `f` has a
cyclic vector. -/
theorem centralizer_eq_adjoin_iff (f : Module.End K V) :
    Subalgebra.centralizer K {f} = Algebra.adjoin K {f} ↔ HasCyclicVector f := by
  sorry

/-- 2.3 The double commutant theorem for one endomorphism: whatever commutes with everything
that commutes with `f` is a polynomial in `f`. -/
theorem centralizer_centralizer_eq_adjoin (f : Module.End K V) :
    Subalgebra.centralizer K (Subalgebra.centralizer K {f} : Set (Module.End K V)) =
      Algebra.adjoin K {f} := by
  sorry

/-! ## Layer 3: Schur's bound -/

/-- 3.1 Schur's theorem, in Jacobson's form over any field: a commutative subalgebra of the
endomorphisms of an `n`-dimensional space has dimension at most `⌊n²/4⌋ + 1`. -/
theorem finrank_le_of_isMulCommutative (S : Subalgebra K (Module.End K V))
    [IsMulCommutative S] : finrank K S ≤ finrank K V ^ 2 / 4 + 1 := by
  sorry

/-- 3.2 Schur's bound is attained in every positive dimension. -/
theorem exists_isMulCommutative_finrank_eq (hV : 0 < finrank K V) :
    ∃ S : Subalgebra K (Module.End K V), IsMulCommutative S ∧
      finrank K S = finrank K V ^ 2 / 4 + 1 := by
  sorry

/-! ## Layer 4: pairs of endomorphisms -/

/-- 4.1 Gerstenhaber's theorem: two commuting endomorphisms of an `n`-dimensional space generate
a unital algebra of dimension at most `n`. -/
theorem finrank_adjoin_le_of_commute {f g : Module.End K V} (hfg : Commute f g) :
    finrank K (Algebra.adjoin K {f, g}) ≤ finrank K V := by
  sorry

/-- 4.2 McCoy's theorem: over an algebraically closed field, `f` and `g` are upper triangular in
one basis if and only if `p (f g - g f)` is nilpotent for every `p` in the unital algebra they
generate. -/
theorem exists_basis_upperTriangular_iff [IsAlgClosed K] (f g : Module.End K V) :
    (∃ b : Basis (Fin (finrank K V)) K V,
        (LinearMap.toMatrix b b f).BlockTriangular id ∧
          (LinearMap.toMatrix b b g).BlockTriangular id) ↔
      ∀ p ∈ Algebra.adjoin K {f, g}, IsNilpotent (p * (f * g - g * f)) := by
  sorry

end TauCetiRoadmap.CommutingMatricesAndSchursBound
