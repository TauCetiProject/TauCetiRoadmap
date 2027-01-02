import Mathlib

/-!
# Monoidal supercategories: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

The carriers in §§0.1 and 1.1 use Mathlib's monoidal structure on graded modules and enrichment.
The Koszul braiding is a target of README §0.1 and is not constructed here. Its component formula,
the enriched product and opposite, the central odd line for odd supernatural transformations and the
monoidal supercategory data are therefore stated only in the README (§§0.1, 1.1, 2.1).

For §0.4 we state with `sorry` that two even symmetric Frobenius traces of the same degree
differ by an even central unit of degree zero. Tau Ceti's
`LinearMap.IsFrobeniusFunctional.exists_unit_apply_eq_apply_mul` is the ungraded statement over
a field, without centrality.

Not prototyped here: the axioms of monoidal supercategories and 2-supercategories, `Π`-structures,
the envelopes, the associated `Π`-supercategories and the comparison theorems (README Layers 1–3),
and Layers 4–6. They need constructions that are themselves targets of the README, on the carriers
that its Conventions fix.
-/

noncomputable section

open CategoryTheory MonoidalCategory

universe u v

namespace TauCetiRoadmap.MonoidalSupercategories

/-! ## §0.1: superspaces -/

section Superspaces

variable (k : Type u) [CommRing k]

/-- **Superspaces** over `k` (README Conventions and §0.1): `ZMod 2`-graded `k`-modules with even
linear maps, a type synonym of `GradedObject (ZMod 2) (ModuleCat k)`. We inherit Mathlib's
monoidal structure here. -/
def SuperModuleCat : Type (u + 1) := GradedObject (ZMod 2) (ModuleCat.{u} k)

instance : Category (SuperModuleCat k) :=
  inferInstanceAs (Category (GradedObject (ZMod 2) (ModuleCat.{u} k)))

instance : MonoidalCategory (SuperModuleCat k) :=
  inferInstanceAs (MonoidalCategory (GradedObject (ZMod 2) (ModuleCat.{u} k)))

end Superspaces

/-! ## §0.4: symmetric Frobenius superalgebras -/

section Frobenius

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]
  (𝒜 : ℤ × ZMod 2 → Submodule k A) [GradedAlgebra 𝒜]

/-- A **symmetric Frobenius trace of bidegree `δ`** on a superalgebra `A` with an integer grading
(README §0.4), the grading being by `ℤ × ℤ/2` and the parity of bidegree `(n, r)` being `r`: a
linear form `t` that vanishes off bidegree `δ`, is supersymmetric,
`t (a * b) = (-1) ^ (|a| |b|) t (b * a)` for homogeneous `a` and `b`, and whose pairing
`(a, b) ↦ t (a * b)` is perfect. The trace is even when `δ.2 = 0`. A superalgebra without integer
grading is graded in degree `0`. -/
structure IsSymmetricFrobeniusTrace (t : A →ₗ[k] k) (δ : ℤ × ZMod 2) : Prop where
  /-- `t` vanishes off bidegree `δ`. -/
  eq_zero_of_mem : ∀ i, i ≠ δ → ∀ a ∈ 𝒜 i, t a = 0
  /-- `t` is supersymmetric. -/
  apply_mul_eq : ∀ i j, ∀ a ∈ 𝒜 i, ∀ b ∈ 𝒜 j,
    t (a * b) = (-1 : ℤˣ) ^ (i.2 * j.2) • t (b * a)
  /-- The pairing `(a, b) ↦ t (a * b)` is perfect. -/
  isPerfPair : ((LinearMap.mul k A).compr₂ t).IsPerfPair

/-- **Two even traces of the same degree differ by an even central unit of degree zero**
(README §0.4): if `t` and `t'` are symmetric Frobenius traces of bidegree `(d, 0)`, then
`t' = t (z * ·)` for a central unit `z` of bidegree `(0, 0)`. -/
theorem IsSymmetricFrobeniusTrace.exists_eq_comp_mulLeft {t t' : A →ₗ[k] k} {d : ℤ}
    (ht : IsSymmetricFrobeniusTrace 𝒜 t (d, 0)) (ht' : IsSymmetricFrobeniusTrace 𝒜 t' (d, 0)) :
    ∃ z ∈ 𝒜 0, z ∈ Subalgebra.center k A ∧ IsUnit z ∧ ∀ a, t' a = t (z * a) :=
  sorry

end Frobenius

/-! ## §1.1: supercategories -/

section Supercategories

variable (k : Type u) [CommRing k]

/-- A **supercategory** (README §1.1; BE Definition 1.1): a category enriched in superspaces, as
Tau Ceti's `TauCeti.DGCategory` is a category enriched in cochain complexes. Superfunctors are
Mathlib's `EnrichedFunctor (SuperModuleCat k)`, and the underlying category of even morphisms is
Mathlib's `ForgetEnrichment (SuperModuleCat k) C`. -/
abbrev Supercategory (C : Type v) := EnrichedCategory (SuperModuleCat k) C

end Supercategories

end TauCetiRoadmap.MonoidalSupercategories
