import Mathlib
import TauCeti.CategoryTheory.Enriched.TensorProduct

/-!
# Monoidal supercategories: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, with `sorry`:

* the carriers of the README's Conventions (README §§0.1, 1.1): superspaces `SuperModuleCat k`, a
  type synonym of Mathlib's `GradedObject (ZMod 2) (ModuleCat k)` with Mathlib's monoidal structure
  and the Koszul braiding, whose sign on the summand `V_i ⊗ W_j` is
  `SuperModuleCat.ιTensorObj_braiding_hom`; supercategories `Supercategory k C`, enriched in it,
  with the product `C × D` through Tau Ceti's `TauCeti.tensorEnrichedCategory`, which is BE's
  product up to the isomorphism `f ⊗ g ↦ (-1) ^ (|f| |g|) • f ⊗ₜ g` of the README's Conventions,
  and the opposite through Mathlib's `EnrichedCategory.opposite`; and odd supernatural
  transformations `OddSupernaturalTrans`, Mathlib's `GradedNatTrans` at the Drinfeld-center object
  of the odd line;
* the data of a monoidal supercategory (README Conventions, §2.1), `MonoidalSupercategoryStruct`;
* the Koszul sign of Mathlib's `GradedTensorProduct` (README §0.2, Check): over `ℤ`, in
  `Λ(ξ) ⊗ Λ(ξ)` with `ξ` odd, `(1 ⊗ ξ)(ξ ⊗ 1) = −(ξ ⊗ 1)(1 ⊗ ξ)`, and the two products differ.
  `Λ(ξ)` is the Clifford algebra of the zero form on `ℤ`, graded by `CliffordAlgebra.evenOdd`;
* symmetric Frobenius traces on a `ℤ × ℤ/2`-graded superalgebra (README §0.4), as the predicate
  `IsSymmetricFrobeniusTrace`, and the theorem that two even ones of the same degree differ by an
  even central unit of degree zero (`IsSymmetricFrobeniusTrace.exists_eq_comp_mulLeft`). Tau Ceti's
  `LinearMap.IsFrobeniusFunctional.exists_unit_apply_eq_apply_mul` is the ungraded statement over
  a field, without centrality.

Not prototyped here: the axioms of monoidal supercategories and 2-supercategories, `Π`-structures,
the envelopes, the associated `Π`-supercategories and the comparison theorems (README Layers 1–3),
and Layers 4–6. They need constructions that are themselves targets of the README, on the carriers
that its Conventions fix.
-/

noncomputable section

open scoped TensorProduct

open CategoryTheory MonoidalCategory

universe u v

namespace TauCetiRoadmap.MonoidalSupercategories

/-! ## §0.1: superspaces -/

section Superspaces

variable (k : Type u) [CommRing k]

/-- **Superspaces** over `k` (README Conventions and §0.1): `ZMod 2`-graded `k`-modules with even
linear maps, a type synonym of `GradedObject (ZMod 2) (ModuleCat k)`. The synonym carries Mathlib's
monoidal structure and the Koszul braiding, not Mathlib's unsigned `GradedObject.symmetricCategory`.
-/
def SuperModuleCat : Type (u + 1) := GradedObject (ZMod 2) (ModuleCat.{u} k)

instance : Category (SuperModuleCat k) :=
  inferInstanceAs (Category (GradedObject (ZMod 2) (ModuleCat.{u} k)))

instance : MonoidalCategory (SuperModuleCat k) :=
  inferInstanceAs (MonoidalCategory (GradedObject (ZMod 2) (ModuleCat.{u} k)))

/-- The **Koszul braiding** on superspaces (README §0.1), modelled on Tau Ceti's
`TauCeti.koszulSymmetricCategory` on cochain complexes. Its sign is
`SuperModuleCat.ιTensorObj_braiding_hom`. -/
instance SuperModuleCat.symmetricCategory : SymmetricCategory (SuperModuleCat k) :=
  sorry

/-- The line `k` placed in parity `r`: the unit for `r = 0` up to isomorphism, the odd line `Πk`
for `r = 1`. -/
def SuperModuleCat.parityLine (r : ZMod 2) : SuperModuleCat k :=
  (GradedObject.single r).obj (ModuleCat.of k k)

/-- **The Koszul sign** (README §0.1): on the summand `X i ⊗ Y j` of `X ⊗ Y`, the braiding is
`(-1) ^ (i * j)` times the braiding of `ModuleCat k`. -/
theorem SuperModuleCat.ιTensorObj_braiding_hom (X Y : SuperModuleCat k) (i j : ZMod 2) :
    GradedObject.Monoidal.ιTensorObj (C := ModuleCat.{u} k) X Y i j (i + j) rfl ≫
        (β_ X Y).hom (i + j) =
      ((-1 : ℤ) ^ (i * j).val) • ((β_ (X i) (Y j)).hom ≫
        GradedObject.Monoidal.ιTensorObj (C := ModuleCat.{u} k) Y X j i (i + j) (add_comm j i)) :=
  sorry

end Superspaces

/-! ## §0.2: the Koszul sign of the graded tensor product -/

section KoszulSign

/-- The exterior algebra `Λ(ξ)` on one odd generator over `ℤ`: the Clifford algebra of the zero
quadratic form on `ℤ`, `ℤ/2`-graded by `CliffordAlgebra.evenOdd`. -/
abbrev ExtOne : Type := CliffordAlgebra (0 : QuadraticForm ℤ ℤ)

/-- The odd generator `ξ` of `Λ(ξ)`. -/
def ξ : ExtOne := CliffordAlgebra.ι (0 : QuadraticForm ℤ ℤ) 1

/-- **The Koszul sign** (README §0.2, Check): in `Λ(ξ) ⊗ Λ(ξ)`, moving the odd `ξ` of the second
factor past the odd `ξ` of the first costs a sign. -/
theorem one_tmul_ξ_mul_ξ_tmul_one :
    ((1 : ExtOne) ᵍ⊗ₜ[ℤ] ξ * ξ ᵍ⊗ₜ[ℤ] (1 : ExtOne) :
        CliffordAlgebra.evenOdd (0 : QuadraticForm ℤ ℤ) ᵍ⊗[ℤ]
          CliffordAlgebra.evenOdd (0 : QuadraticForm ℤ ℤ)) =
      -(ξ ᵍ⊗ₜ[ℤ] (1 : ExtOne) * (1 : ExtOne) ᵍ⊗ₜ[ℤ] ξ) :=
  sorry

/-- Over `ℤ` the sign is visible (README §0.2, Check): the two products differ. Over a ring with
`2 = 0` they agree. -/
theorem one_tmul_ξ_mul_ξ_tmul_one_ne :
    ((1 : ExtOne) ᵍ⊗ₜ[ℤ] ξ * ξ ᵍ⊗ₜ[ℤ] (1 : ExtOne) :
        CliffordAlgebra.evenOdd (0 : QuadraticForm ℤ ℤ) ᵍ⊗[ℤ]
          CliffordAlgebra.evenOdd (0 : QuadraticForm ℤ ℤ)) ≠
      ξ ᵍ⊗ₜ[ℤ] (1 : ExtOne) * (1 : ExtOne) ᵍ⊗ₜ[ℤ] ξ :=
  sorry

end KoszulSign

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

/-! ## §§1.1, 2.1: supercategories and the data of monoidal supercategories -/

section Supercategories

variable (k : Type u) [CommRing k]

/-- A **supercategory** (README §1.1; BE Definition 1.1): a category enriched in superspaces, as
Tau Ceti's `TauCeti.DGCategory` is a category enriched in cochain complexes. Superfunctors are
Mathlib's `EnrichedFunctor (SuperModuleCat k)`, and the underlying category of even morphisms is
Mathlib's `ForgetEnrichment (SuperModuleCat k) C`. -/
abbrev Supercategory (C : Type v) := EnrichedCategory (SuperModuleCat k) C

variable {k} {C D : Type v} [Supercategory k C] [Supercategory k D]

/-- The product `C ⊠ D` (README Conventions and §1.1) is Tau Ceti's
`TauCeti.tensorEnrichedCategory`. Its composition (`TauCeti.eComp_tensor_eq`) braids the second
factor of the first morphism past the first factor of the second, so that
`(f ⊗ₜ g) ∘ (h ⊗ₜ k) = (-1) ^ (|f| |k|) • (f ∘ h) ⊗ₜ (g ∘ k)`. BE's product has the
sign `(-1) ^ (|g| |h|)` instead; `f ⊗ g ↦ (-1) ^ (|f| |g|) • f ⊗ₜ g` is an isomorphism from BE's
product to this one. -/
example : Supercategory k (C × D) := inferInstance

/-- The opposite supercategory (README §1.1) is Mathlib's `EnrichedCategory.opposite`. -/
example : Supercategory k Cᵒᵖ := inferInstance

/-- **Odd supernatural transformations** (README Conventions and §1.1): Mathlib's `GradedNatTrans`
at the Drinfeld-center object `Center.ofBraided` of the odd line `Πk`, whose half-braiding is the
Koszul braiding. Its naturality square is `x_Y ∘ F f = (-1) ^ |f| • G f ∘ x_X`. Even supernatural
transformations are `GradedNatTrans (𝟙_ (Center (SuperModuleCat k)))`, EnrichedCategories'
`CenterUnitGradedNatTrans`. -/
abbrev OddSupernaturalTrans (F G : EnrichedFunctor (SuperModuleCat k) C D) :=
  GradedNatTrans ((Center.ofBraided (SuperModuleCat k)).obj (SuperModuleCat.parityLine k 1)) F G

/-- The data of a **monoidal supercategory** (README Conventions and §2.1; BE Definition 1.4(i)):
the tensor superfunctor `C ⊠ C → C`, a unit object, and the associator and unitors as isomorphisms
of the underlying category of even morphisms. The axioms, naturality of the coherence isomorphisms
for morphisms of both parities with the pentagon and triangle, are those of the README. BE's tensor
product of morphisms `f ⊗ g` is `(-1) ^ (|f| |g|)` times the image of `f ⊗ₜ g` under `tensor`; with
it the super interchange law `(f ⊗ g) ∘ (h ⊗ k) = (-1) ^ (|g| |h|) • (f ∘ h) ⊗ (g ∘ k)` holds. -/
structure MonoidalSupercategoryStruct (C : Type v) [Supercategory k C] where
  /-- The tensor superfunctor `C ⊠ C → C`, on the carrier `TauCeti.tensorEnrichedCategory`. BE's
  `f ⊗ g` is `(-1) ^ (|f| |g|)` times its image of `f ⊗ₜ g` (README Conventions). -/
  tensor : EnrichedFunctor (SuperModuleCat k) (C × C) C
  /-- The unit object. -/
  tensorUnit : C
  /-- The associator, an even isomorphism. -/
  associator (X Y Z : C) :
    ForgetEnrichment.of (SuperModuleCat k) (tensor.obj (tensor.obj (X, Y), Z)) ≅
      ForgetEnrichment.of (SuperModuleCat k) (tensor.obj (X, tensor.obj (Y, Z)))
  /-- The left unitor, an even isomorphism. -/
  leftUnitor (X : C) :
    ForgetEnrichment.of (SuperModuleCat k) (tensor.obj (tensorUnit, X)) ≅
      ForgetEnrichment.of (SuperModuleCat k) X
  /-- The right unitor, an even isomorphism. -/
  rightUnitor (X : C) :
    ForgetEnrichment.of (SuperModuleCat k) (tensor.obj (X, tensorUnit)) ≅
      ForgetEnrichment.of (SuperModuleCat k) X

end Supercategories

end TauCetiRoadmap.MonoidalSupercategories
