module

public import Mathlib

/-!
# Monoidal and enriched model categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests a form for
left Quillen bifunctors (README §1.1.1), in terms of Mathlib's `Functor.PushoutObjObj`.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.MonoidalModelCategories

open CategoryTheory Limits HomotopicalAlgebra

universe v₁ v₂ v₃ u₁ u₂ u₃

variable {C₁ : Type u₁} [Category.{v₁} C₁] [ModelCategory C₁] {C₂ : Type u₂} [Category.{v₂} C₂]
  [ModelCategory C₂] {C₃ : Type u₃} [Category.{v₃} C₃] [ModelCategory C₃]

/-- A bifunctor between model categories is a left Quillen bifunctor when the pushout-product of
two cofibrations is a cofibration, and a weak equivalence as soon as one of the two is. (README
§1.1.1; Hovey, Def. 4.2.1; HTT, Def. A.3.1.1.) -/
structure IsLeftQuillenBifunctor (F : C₁ ⥤ C₂ ⥤ C₃) : Prop where
  cofibration ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y) (sq : F.PushoutObjObj i j)
    [Cofibration i] [Cofibration j] : Cofibration sq.ι
  weakEquivalence_left ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y)
    (sq : F.PushoutObjObj i j) [Cofibration i] [Cofibration j] [WeakEquivalence i] :
    WeakEquivalence sq.ι
  weakEquivalence_right ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y)
    (sq : F.PushoutObjObj i j) [Cofibration i] [Cofibration j] [WeakEquivalence j] :
    WeakEquivalence sq.ι

/-- For a left Quillen bifunctor and a cofibrant object, the partial functor preserves
cofibrations. (README §1.1.1.) -/
theorem IsLeftQuillenBifunctor.cofibration_map {F : C₁ ⥤ C₂ ⥤ C₃} (hF : IsLeftQuillenBifunctor F)
    (A : C₁) [IsCofibrant A] ⦃X Y : C₂⦄ (j : X ⟶ Y) [Cofibration j] :
    Cofibration ((F.obj A).map j) := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.MonoidalModelCategories
