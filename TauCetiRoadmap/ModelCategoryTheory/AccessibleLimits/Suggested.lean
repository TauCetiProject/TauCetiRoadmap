module

public import Mathlib

/-!
# Limits of accessible categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms for
definitions the roadmap introduces and states some of its theorems in their cardinal-free form (README
Layers 6 and 7), each admitted with `sorry`.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.AccessibleLimits

open CategoryTheory Limits

universe w v v' v'' u u' u''

/-! ## Layer 1: equifiers -/

section Equifier

variable {K : Type u} [Category.{v} K] {L : Type u'} [Category.{v'} L] {F G : K ⥤ L}

/-- The equifier of two natural transformations: the objects on which they agree. (README §1.2.1.) -/
def equifier (φ ψ : F ⟶ G) : ObjectProperty K := fun X ↦ φ.app X = ψ.app X

/-- The equifier of two natural transformations between accessible functors of accessible categories
is accessible. (README §1.2.4, §6.1.1; Positselski, Thm 3.1.) -/
theorem isAccessibleCategory_equifier [IsAccessibleCategory.{w} K] [IsAccessibleCategory.{w} L]
    [F.IsAccessible.{w}] [G.IsAccessible.{w}] (φ ψ : F ⟶ G) :
    IsAccessibleCategory.{w} (equifier φ ψ).FullSubcategory := by
  sorry

end Equifier

/-! ## Layers 2 and 3: inserters, pseudopullbacks, isofibrations -/

section Inserter

variable {K : Type u} [Category.{v} K] {L : Type u'} [Category.{v'} L]

/-- The inserter of two accessible functors between accessible categories is accessible. (README
§2.1.4, §6.1.1; Positselski, Thm 4.1.) -/
theorem isAccessibleCategory_inserter [IsAccessibleCategory.{w} K] [IsAccessibleCategory.{w} L]
    (F G : K ⥤ L) [F.IsAccessible.{w}] [G.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (Inserter F G) := by
  sorry

end Inserter

section Pullback

variable {A : Type u} [Category.{v} A] {B : Type u'} [Category.{v'} B] {C : Type u''}
  [Category.{v''} C]

/-- The pseudopullback of accessible functors between accessible categories is accessible. (README
§3.1.1, §6.1.1; Positselski, Cor. 5.1.) -/
theorem isAccessibleCategory_categoricalPullback [IsAccessibleCategory.{w} A]
    [IsAccessibleCategory.{w} B] [IsAccessibleCategory.{w} C] (F : A ⥤ B) (G : C ⥤ B)
    [F.IsAccessible.{w}] [G.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (CategoricalPullback F G) := by
  sorry

/-- A functor is an isofibration when every isomorphism out of the image of an object lifts to an
isomorphism out of that object. (README §3.2.1.) -/
def IsIsofibration (P : A ⥤ B) : Prop :=
  ∀ (a : A) (b : B) (i : P.obj a ≅ b), ∃ (a' : A) (j : a ≅ a') (h : P.obj a' = b),
    i = P.mapIso j ≪≫ eqToIso h

end Pullback

/-! ## Layer 5: algebras for a pointed endofunctor -/

/-- An algebra for a pointed endofunctor `(R, η)`: an object `X` with a retraction `R X ⟶ X` of
`η_X`. (README §5.1.2.) -/
structure PointedEndofunctorAlgebra {C : Type u} [Category.{v} C] (R : C ⥤ C) (η : 𝟭 C ⟶ R) where
  /-- The underlying object. -/
  obj : C
  /-- The structure map. -/
  str : R.obj obj ⟶ obj
  unit : η.app obj ≫ str = 𝟙 obj

/-! ## Layer 7: locally presentable categories -/

section LocallyPresentable

variable (C : Type u) [Category.{v} C] {D : Type u'} [Category.{v'} D]

/-- A locally presentable category is complete. (README §7.1.1; Adámek–Rosický, Cor. 1.28.) -/
theorem hasLimitsOfSize_of_isLocallyPresentable [IsLocallyPresentable.{w} C] :
    HasLimitsOfSize.{w, w} C := by
  sorry

variable {C}

/-- A colimit-preserving functor between locally presentable categories is a left adjoint. (README
§7.1.2; Adámek–Rosický, Thm 1.66.) -/
theorem isLeftAdjoint_of_preservesColimitsOfSize [IsLocallyPresentable.{w} C]
    [IsLocallyPresentable.{w} D] (F : C ⥤ D) [PreservesColimitsOfSize.{w, w} F] :
    F.IsLeftAdjoint := by
  sorry

end LocallyPresentable

end TauCetiRoadmap.ModelCategoryTheory.AccessibleLimits
