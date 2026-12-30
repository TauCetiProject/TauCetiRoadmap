import Mathlib
import TauCeti.NumberTheory.ClassFieldTheory.WeilGroup.Topology

/-!
# Automorphic representations and Langlands parameters over function fields: target signatures

The roadmap is README.md; this file is not the roadmap. The signatures below are suggested forms for
§§1.1 and 1.2, and are not an exhaustive checklist. They follow Tau Ceti's local Weil group,
`TauCeti.ClassFieldTheory.WeilGroup`: a type synonym for a subgroup of the absolute Galois group, with
the topology induced by the inclusion and the degree together. The local degree there is normalized by
arithmetic Frobenius, and the degree here by geometric Frobenius.

Most of the roadmap cannot be stated here yet. Layers 2 to 4 mostly need adelic points of reductive groups
over a function field, reductive models, and spherical parameters, from the suppliers named in the
README. L-homomorphisms are ReductiveGroupsPartII RG2.5.4. No stand-ins for them are declared.
-/

open Topology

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
subgroup of the absolute Galois group. Its topology is finer than the subspace topology, and is put on
the type synonym `WeilGroup`. -/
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

/-! ### The Weil group as a topological group -/

/-- The Weil group as a type: a type synonym for `weilSubgroup k F`, which does not carry the subspace
topology of the absolute Galois group. -/
def WeilGroup : Type _ := weilSubgroup k F

noncomputable instance : Group (WeilGroup k F) := inferInstanceAs (Group (weilSubgroup k F))

/-- The inclusion of the Weil group into the absolute Galois group. -/
noncomputable def weilToAbsolute : WeilGroup k F →* Field.absoluteGaloisGroup F := (weilSubgroup k F).subtype

/-- README §1.1: the degree is unique. The proof uses that the algebraic closure of `k` is infinite. -/
theorem HasWeilDegree.unique {σ : Field.absoluteGaloisGroup F} {m n : ℤ}
    (hm : HasWeilDegree k F σ m) (hn : HasWeilDegree k F σ n) : m = n := sorry

/-- README §1.1: the degree of an element of the Weil group, normalized by geometric Frobenius. -/
noncomputable def weilDegree : WeilGroup k F →* Multiplicative ℤ where
  toFun w := .ofAdd w.2.choose
  map_one' := sorry
  map_mul' := sorry

/-- The characterization of the degree. -/
theorem hasWeilDegree_weilDegree (w : WeilGroup k F) :
    HasWeilDegree k F (weilToAbsolute k F w) (weilDegree k F w).toAdd := w.2.choose_spec

/-- README §1.1: every integer is a degree. The hypothesis is that `k` is algebraically closed in `F`. -/
theorem surjective_weilDegree (hk : ∀ a : F, IsAlgebraic k a → a ∈ (algebraMap k F).range) :
    Function.Surjective (weilDegree k F) := sorry

/-- README §1.1: the topology of the Weil group, induced by the inclusion into the absolute Galois group
together with the degree. It is characterized by `isOpenEmbedding_geometricToWeil` and
`weilTopology_unique`. -/
noncomputable instance instTopologicalSpaceWeilGroup : TopologicalSpace (WeilGroup k F) :=
  .induced ((weilToAbsolute k F).prod (weilDegree k F)) inferInstance

instance : IsTopologicalGroup (WeilGroup k F) :=
  isTopologicalGroup_induced ((weilToAbsolute k F).prod (weilDegree k F))

/-- The geometric Galois group is contained in the Weil group. -/
theorem geometricSubgroup_le_weilSubgroup : geometricSubgroup k F ≤ weilSubgroup k F :=
  fun σ hσ ↦ ⟨0, (mem_geometricSubgroup_iff k F σ).1 hσ⟩

/-- The inclusion of the geometric Galois group into the Weil group. -/
noncomputable def geometricToWeil : geometricSubgroup k F →* WeilGroup k F :=
  Subgroup.inclusion (geometricSubgroup_le_weilSubgroup k F)

/-- README §1.1: the geometric Galois group, with its Krull topology, is an open topological subgroup. -/
theorem isOpenEmbedding_geometricToWeil : IsOpenEmbedding (geometricToWeil k F) := sorry

/-- README §1.1: the topology of the Weil group is the only group topology with this property. -/
theorem weilTopology_unique (t : TopologicalSpace (WeilGroup k F))
    (ht : @IsTopologicalGroup (WeilGroup k F) t _)
    (hopen : @IsOpenEmbedding _ _ _ t (geometricToWeil k F)) :
    t = instTopologicalSpaceWeilGroup k F := sorry

/-- README §1.1: for a finite extension `M` of `F`, the subgroup `W_M` is open in `W_F`. -/
theorem isOpen_comap_fixingSubgroup (M : IntermediateField F (AlgebraicClosure F))
    [FiniteDimensional F M] :
    IsOpen ((M.fixingSubgroup.comap (weilToAbsolute k F) : Subgroup (WeilGroup k F)) :
      Set (WeilGroup k F)) := sorry

/-! ### Local Weil maps -/

section Local

open ValuativeRel TauCeti

variable (K : Type*) [Field K] [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K]
  [Algebra F K] [Algebra (AlgebraicClosure F) (AlgebraicClosure K)]
  [Algebra F (AlgebraicClosure K)] [IsScalarTower F K (AlgebraicClosure K)]
  [IsScalarTower F (AlgebraicClosure F) (AlgebraicClosure K)]

/-- README §1.2: an element of the local Weil group of local degree `n`, for arithmetic Frobenius, has
degree `-(d * n)` in the Weil group of `F`, where the residue field of `K` has `q ^ d` elements. The
embedding of algebraic closures is the given algebra structure. -/
theorem hasWeilDegree_mapOfAlgebra (d : ℕ) (hd : Nat.card 𝓀[K] = Fintype.card k ^ d)
    (w : ClassFieldTheory.WeilGroup K) :
    HasWeilDegree k F
      (Field.absoluteGaloisGroup.mapOfAlgebra F K (ClassFieldTheory.weilToAbsolute K w))
      (-(d * (ClassFieldTheory.weilDegree K w).toAdd)) := sorry

include F in
/-- The residue field of `K` is a finite extension of `k`, which embeds in it through `F`. -/
theorem exists_card_residueField_eq_pow : ∃ d : ℕ, Nat.card 𝓀[K] = Fintype.card k ^ d := sorry

/-- README §1.2: the local Weil map. For the completion `K` of `F` at a place `v` it is `ι_v`. -/
noncomputable def localWeilMap : ClassFieldTheory.WeilGroup K →* WeilGroup k F :=
  ((Field.absoluteGaloisGroup.mapOfAlgebra F K).toMonoidHom.comp
    (ClassFieldTheory.weilToAbsolute K)).codRestrict (weilSubgroup k F) fun w ↦
      let ⟨d, hd⟩ := exists_card_residueField_eq_pow k F K
      ⟨_, hasWeilDegree_mapOfAlgebra k F K d hd w⟩

/-- README §1.2: the local Weil map is continuous for the Weil topologies. -/
theorem continuous_localWeilMap : Continuous (localWeilMap k F K) := sorry

end Local

/-- README §4.3: the algebraic closure of `ℚ_[ℓ]` is isomorphic to `ℂ` as a field. No continuity is
claimed, and none holds. -/
theorem nonempty_padicAlgCl_ringEquiv_complex (ℓ : ℕ) [Fact ℓ.Prime] :
    Nonempty (PadicAlgCl ℓ ≃+* ℂ) := sorry

end TauCetiRoadmap.LanglandsOverFunctionFields
