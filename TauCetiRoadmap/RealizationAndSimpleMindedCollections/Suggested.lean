import Mathlib.CategoryTheory.Triangulated.TStructure.Heart
import Mathlib.CategoryTheory.Triangulated.TStructure.TExact
import Mathlib.CategoryTheory.Triangulated.TStructure.Induced
import Mathlib.CategoryTheory.Triangulated.Generators
import Mathlib.CategoryTheory.Triangulated.Subcategory
import Mathlib.CategoryTheory.Simple
import Mathlib.CategoryTheory.Subobject.ArtinianObject
import Mathlib.CategoryTheory.Subobject.NoetherianObject
import Mathlib.Algebra.Homology.DerivedCategory.TStructure
import Mathlib.Algebra.Category.FGModuleCat.Abelian

/-!
# Realization functors and simple-minded collections: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes some of the roadmap's central notions against the pinned
Mathlib and states some of its headline theorems with `sorry`, as suggested forms and as part of
the acceptance test of the finished roadmap. It is not an exhaustive checklist, and the names are
suggestions: the README fixes the mathematics, and an implementation may choose other names and
packaging when it states the same things.

Conventions (README, "Conventions"): `C` and `D` are pretriangulated categories in Mathlib's sense
with the octahedral axiom; t-structures are Mathlib's `TStructure`, cohomologically indexed, with
heart `t.heart = t.le 0 ⊓ t.ge 0`; a t-structure is bounded when every object satisfies
`t.bounded`; the extension closure of an object property is the least isomorphism-closed property
containing it and the zero objects that is closed under extensions in distinguished triangles;
filtered triangulated categories follow Beilinson: decreasing filtrations, `s` raises the
filtration index, `DF(≥ 1) = s(DF(≥ 0))`, and `α : 𝟭 ⟶ s`.

Stated here:

* simple-minded collections, and the theorem that a simple-minded collection is the set of simple
  objects of the finite-length heart of a unique bounded t-structure (Layer 1), with its converse;
* the count of a simple-minded collection in the bounded derived category of finitely generated
  modules over a finite-dimensional algebra (Layer 2);
* filtered triangulated categories in Beilinson's sense, the realization functor of a bounded
  t-structure with a filtered enhancement, and the effaceability criterion for it to be an
  equivalence (Layer 4).

The ∞-categorical layers (5 and 6) and the dg layer (3) are not prototyped here: their vocabulary
is that of the InfinityCategoryTheory family and of DGAInfinity, which are roadmap targets and not
yet Lean declarations at this repository's pin.
-/

namespace TauCetiRoadmap.RealizationAndSimpleMindedCollections

open CategoryTheory Limits Pretriangulated Triangulated

universe w v u v' u'

section Triangulated

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [IsTriangulated C]

/-- Layer 0: the extension closure of `P`, the least isomorphism-closed object property
containing `P` and the zero objects and closed under extensions in distinguished triangles. -/
def extensionClosure (P : ObjectProperty C) : ObjectProperty C :=
  sInf {Q | P ≤ Q ∧ Q.ContainsZero ∧ Q.IsClosedUnderIsomorphisms ∧ Q.IsTriangulatedClosed₂}

/-- Layer 0: the objects isomorphic to `(S i)⟦n⟧` for some index `i` and some `n ∈ I`. -/
def shifts {ι : Type w} (S : ι → C) (I : Set ℤ) : ObjectProperty C :=
  fun X ↦ ∃ (i : ι) (n : ℤ), n ∈ I ∧ Nonempty (X ≅ (S i)⟦n⟧)

/-- Layer 0: the heart of `t` is a length category: every object is Artinian and Noetherian. -/
def HasLengthHeart (t : TStructure C) : Prop :=
  ∀ X : t.heart.FullSubcategory, IsArtinianObject X ∧ IsNoetherianObject X

/-- Layer 1 (Koenig–Yang, Definition of a simple-minded collection, for an arbitrary index type):
no maps to negative shifts, Schur orthogonality in degree zero, and generation of `C` as a thick
subcategory. -/
structure IsSimpleMinded {ι : Type w} (S : ι → C) : Prop where
  not_isZero : ∀ i, ¬ IsZero (S i)
  hom_shift_neg_eq_zero : ∀ (i j : ι) (m : ℤ), m < 0 → ∀ f : S i ⟶ (S j)⟦m⟧, f = 0
  hom_eq_zero_of_ne : ∀ i j : ι, i ≠ j → ∀ f : S i ⟶ S j, f = 0
  isIso_of_ne_zero : ∀ (i : ι) (f : S i ⟶ S i), f ≠ 0 → IsIso f
  isClassicalTriangulatedGenerator : (ObjectProperty.ofObj S).IsClassicalTriangulatedGenerator

/-- Layer 1, §1.3: a simple-minded collection is the set of simple objects of the length heart of
a bounded t-structure, whose aisle, coaisle and heart are extension closures of shifts. -/
theorem exists_tStructure_of_isSimpleMinded {ι : Type w} (S : ι → C) (hS : IsSimpleMinded S) :
    ∃ t : TStructure C, (∀ X, t.bounded X) ∧ HasLengthHeart t ∧
      t.le 0 = extensionClosure (shifts S (Set.Ici 0)) ∧
      t.ge 0 = extensionClosure (shifts S (Set.Iic 0)) ∧
      t.heart = extensionClosure (shifts S {0}) ∧
      ∃ hS0 : ∀ i, t.heart (S i),
        (∀ i, Simple (⟨S i, hS0 i⟩ : t.heart.FullSubcategory)) ∧
        ∀ X : t.heart.FullSubcategory, Simple X → ∃ i, Nonempty (X.obj ≅ S i) := by
  sorry

/-- Layer 1, §1.3: the bounded t-structure of a simple-minded collection is unique. -/
theorem tStructure_eq_of_isSimpleMinded {ι : Type w} (S : ι → C) (t₁ t₂ : TStructure C)
    (h₁ : ∀ X, t₁.bounded X) (h₂ : ∀ X, t₂.bounded X)
    (hS₁ : ∀ i, t₁.heart (S i)) (hS₂ : ∀ i, t₂.heart (S i)) (hS : IsSimpleMinded S) :
    t₁ = t₂ := by
  sorry

/-- Layer 1, §1.4: the simple objects of a bounded length heart, one in each isomorphism class,
form a simple-minded collection. -/
theorem isSimpleMinded_of_hasLengthHeart (t : TStructure C) (ht : ∀ X, t.bounded X)
    (hlen : HasLengthHeart t) {ι : Type w} (S : ι → t.heart.FullSubcategory)
    (hsimple : ∀ i, Simple (S i))
    (hall : ∀ X : t.heart.FullSubcategory, Simple X → ∃ i, Nonempty (X ≅ S i))
    (hinj : ∀ i j, Nonempty (S i ≅ S j) → i = j) :
    IsSimpleMinded (fun i ↦ (S i).obj) := by
  sorry

/-- Layer 0, §0.3: in a bounded length heart, membership in the aisle is detected by maps into
negative shifts of simple objects. -/
theorem le_zero_iff_of_hasLengthHeart (t : TStructure C) (ht : ∀ X, t.bounded X)
    (hlen : HasLengthHeart t) (X : C) :
    t.le 0 X ↔ ∀ (L : t.heart.FullSubcategory), Simple L → ∀ (m : ℤ), m < 0 →
      ∀ f : X ⟶ L.obj⟦m⟧, f = 0 := by
  sorry

end Triangulated

section FiniteDimensionalAlgebra

/-- Layer 2, §2.1: a simple-minded collection in the bounded derived category of finitely
generated modules over a finite-dimensional algebra has exactly as many members as the algebra has
isomorphism classes of simple modules. -/
theorem card_eq_of_isSimpleMinded (k : Type u) [Field k] (A : Type u) [Ring A] [Algebra k A]
    [FiniteDimensional k A] [IsNoetherianRing A] [HasDerivedCategory.{w} (FGModuleCat.{u} A)]
    {n : ℕ} (L : Fin n → FGModuleCat.{u} A) (hL : ∀ i, Simple (L i))
    (hLall : ∀ M : FGModuleCat.{u} A, Simple M → ∃ i, Nonempty (M ≅ L i))
    (hLinj : ∀ i j, Nonempty (L i ≅ L j) → i = j)
    {ι : Type w} (S : ι → DerivedCategory.Bounded (FGModuleCat.{u} A)) (hS : IsSimpleMinded S) :
    Nat.card ι = n ∧ Finite ι := by
  sorry

end FiniteDimensionalAlgebra

section Filtered

variable {DF : Type u} [Category.{v} DF] [Preadditive DF] [HasZeroObject DF] [HasShift DF ℤ]
  [∀ n : ℤ, (shiftFunctor DF n).Additive] [Pretriangulated DF] [IsTriangulated DF]

/-- Layer 4, §4.1 (Beilinson, Appendix, the definition of an f-category, in the form of the
README's Convention 7): `(DF, DF(≥ 0), DF(≤ 0), s, α)` is a filtered triangulated category. -/
structure IsFilteredTriangulated (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ]
    [s.IsTriangulated] [s.IsEquivalence] (α : 𝟭 DF ⟶ s) : Prop where
  ge0_isTriangulated : ge0.IsTriangulated
  le0_isTriangulated : le0.IsTriangulated
  /-- `DF(≥ 1) ⊆ DF(≥ 0)`, where `DF(≥ 1)` is the essential image of `DF(≥ 0)` under `s`. -/
  map_ge0_le : ge0.map s ≤ ge0
  /-- `DF(≤ 0) ⊆ DF(≤ 1)`. -/
  le0_le_map : le0 ≤ le0.map s
  /-- Every object lies in some `DF(≤ n)` and in some `DF(≥ -n)`. -/
  exhaustive : ∀ X : DF, ∃ (n : ℕ) (Y Z : DF), le0 Y ∧ ge0 Z ∧
    Nonempty (X ≅ Nat.iterate s.obj n Y) ∧ Nonempty (Nat.iterate s.obj n X ≅ Z)
  /-- `Hom(DF(≥ 1), DF(≤ 0)) = 0`. -/
  hom_eq_zero : ∀ ⦃X Y : DF⦄, ge0.map s X → le0 Y → ∀ f : X ⟶ Y, f = 0
  /-- Every object is an extension of an object of `DF(≤ 0)` by one of `DF(≥ 1)`. -/
  exists_triangle : ∀ X : DF, ∃ (A B : DF) (f : A ⟶ X) (g : X ⟶ B) (h : B ⟶ A⟦(1 : ℤ)⟧),
    Triangle.mk f g h ∈ distTriang DF ∧ ge0.map s A ∧ le0 B
  α_app_obj : ∀ X : DF, α.app (s.obj X) = s.map (α.app X)
  /-- For `X ∈ DF(≤ 0)` and `Y ∈ DF(≥ 1)`, composition with `α_Y` is bijective. -/
  bijective_comp_α : ∀ ⦃X Y : DF⦄, le0 X → ge0.map s Y →
    Function.Bijective (fun f : X ⟶ Y ↦ f ≫ α.app Y)

variable {D : Type u'} [Category.{v'} D] [Preadditive D] [HasZeroObject D] [HasShift D ℤ]
  [∀ n : ℤ, (shiftFunctor D n).Additive] [Pretriangulated D] [IsTriangulated D]

/-- Layer 4, §4.1: a filtered enhancement of `D`: a filtered triangulated category with a fully
faithful triangulated functor from `D` onto `DF(≥ 0) ∩ DF(≤ 0)`. -/
structure IsFilteredEnhancement (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ]
    [s.IsTriangulated] [s.IsEquivalence] (α : 𝟭 DF ⟶ s) (i : D ⥤ DF) [i.CommShift ℤ]
    [i.IsTriangulated] : Prop where
  isFilteredTriangulated : IsFilteredTriangulated ge0 le0 s α
  full : i.Full
  faithful : i.Faithful
  essImage_eq : i.essImage = ge0 ⊓ le0

/-- Layer 4, §4.4 (BBD, §3.1; Beilinson, Appendix): a bounded t-structure on `D` with a filtered
enhancement has a t-exact triangulated realization functor from the bounded derived category of
its heart, extending the inclusion of the heart. -/
theorem exists_realization (A : Type u) [Category.{v} A] [Abelian A]
    [HasDerivedCategory.{w} A] (t : TStructure D) (ht : ∀ X, t.bounded X)
    (e : A ≌ t.heart.FullSubcategory)
    (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ] [s.IsTriangulated]
    [s.IsEquivalence] (α : 𝟭 DF ⟶ s) (i : D ⥤ DF) [i.CommShift ℤ] [i.IsTriangulated]
    (hDF : IsFilteredEnhancement ge0 le0 s α i) :
    ∃ (F : DerivedCategory.Bounded A ⥤ D) (_ : F.CommShift ℤ) (_ : F.IsTriangulated)
      (G : A ⥤ DerivedCategory.Bounded A),
      Nonempty (G ⋙ DerivedCategory.Bounded.ι ≅ DerivedCategory.singleFunctor A 0) ∧
      Nonempty (G ⋙ F ≅ e.functor ⋙ t.heart.ι) ∧
      F.TExact (DerivedCategory.TStructure.t : TStructure (DerivedCategory A)).onBounded t := by
  sorry

/-- Layer 4, §4.5 (BBD, Proposition 3.1.16): a triangulated functor out of the bounded derived
category of the heart, extending the inclusion of the heart, is an equivalence exactly when the
positive-degree maps between heart objects are effaceable. -/
theorem isEquivalence_iff_effaceable (A : Type u) [Category.{v} A] [Abelian A]
    [HasDerivedCategory.{w} A] (t : TStructure D) (ht : ∀ X, t.bounded X)
    (e : A ≌ t.heart.FullSubcategory) (F : DerivedCategory.Bounded A ⥤ D) [F.CommShift ℤ]
    [F.IsTriangulated] (G : A ⥤ DerivedCategory.Bounded A)
    (hG : Nonempty (G ⋙ DerivedCategory.Bounded.ι ≅ DerivedCategory.singleFunctor A 0))
    (hF : Nonempty (G ⋙ F ≅ e.functor ⋙ t.heart.ι)) :
    F.IsEquivalence ↔ ∀ (X Y : t.heart.FullSubcategory) (n : ℤ), 0 < n →
      ∀ f : X.obj ⟶ Y.obj⟦n⟧, ∃ (Y' : t.heart.FullSubcategory) (j : Y ⟶ Y'),
        Mono j ∧ f ≫ (shiftFunctor D n).map j.hom = 0 := by
  sorry

end Filtered

end TauCetiRoadmap.RealizationAndSimpleMindedCollections
