import Mathlib

/-!
# Automorphic representations and Langlands parameters over function fields: target signatures

The roadmap is README.md; this file is not the roadmap. The signatures below are suggested forms for
the start of Layer 1, and are not an exhaustive checklist.

Most of the roadmap cannot be stated here yet. Layers 2 to 4 mostly need adelic points of reductive groups
over a function field, reductive models, and spherical parameters, from the suppliers named in the
README. L-homomorphisms are ReductiveGroupsPartII RG2.5.4. No stand-ins for them are declared.
-/

namespace TauCetiRoadmap.LanglandsOverFunctionFields

variable (k F : Type*) [Field k] [Fintype k] [Field F] [Algebra k F]

/-- `σ` acts on the algebraic closure of `k` in `AlgebraicClosure F` as the `n`-th power of geometric
Frobenius, the inverse of the `q`-power map, where `q` is the cardinality of `k`. The condition is
written without inverses, so that it reads `σ x ^ q ^ n = x` for `n ≥ 0`. -/
def HasWeilDegree (σ : Field.absoluteGaloisGroup F) (n : ℤ) : Prop :=
  let τ : AlgebraicClosure F ≃ₐ[F] AlgebraicClosure F := σ
  ∀ x : AlgebraicClosure F, IsAlgebraic k x →
    τ x ^ Fintype.card k ^ n.toNat = x ^ Fintype.card k ^ (-n).toNat

/-- The Weil group of a function field `F` with exact constant field `k` (README §1.1), as a
subgroup of the absolute Galois group. Its topology is finer than the subspace topology, so it is to
be put on a type synonym. -/
def weilSubgroup : Subgroup (Field.absoluteGaloisGroup F) where
  carrier := {σ | ∃ n : ℤ, HasWeilDegree k F σ n}
  one_mem' := ⟨0, fun x _ ↦ by simp; rfl⟩
  mul_mem' := sorry
  inv_mem' := sorry

/-- The geometric Galois group: the automorphisms fixing every constant (README Conventions). -/
def geometricSubgroup : Subgroup (Field.absoluteGaloisGroup F) where
  carrier := {σ | let τ : AlgebraicClosure F ≃ₐ[F] AlgebraicClosure F := σ
    ∀ x : AlgebraicClosure F, IsAlgebraic k x → τ x = x}
  one_mem' := fun _ _ ↦ rfl
  mul_mem' := sorry
  inv_mem' := sorry

/-- README §1.1: the Weil group is normal in the absolute Galois group. -/
theorem weilSubgroup_normal : (weilSubgroup k F).Normal := sorry

/-- README §1.1: the Weil group is dense in the absolute Galois group. The hypothesis says that `k` is
algebraically closed in `F`. It cannot be dropped: if `F` is an infinite algebraic extension of `k`,
the Weil group as defined here can be trivial when the Galois group is not. -/
theorem dense_weilSubgroup (hk : ∀ a : F, IsAlgebraic k a → a ∈ (algebraMap k F).range) :
    Dense (weilSubgroup k F : Set (Field.absoluteGaloisGroup F)) := sorry

/-- README §1.1: the geometric Galois group consists of the elements of degree zero. -/
theorem mem_geometricSubgroup_iff (σ : Field.absoluteGaloisGroup F) :
    σ ∈ geometricSubgroup k F ↔ HasWeilDegree k F σ 0 := sorry

/-- README §4.3: the algebraic closure of `ℚ_[ℓ]` is isomorphic to `ℂ` as a field. No continuity is
claimed, and none holds. -/
theorem nonempty_padicAlgCl_ringEquiv_complex (ℓ : ℕ) [Fact ℓ.Prime] :
    Nonempty (PadicAlgCl ℓ ≃+* ℂ) := sorry

end TauCetiRoadmap.LanglandsOverFunctionFields
