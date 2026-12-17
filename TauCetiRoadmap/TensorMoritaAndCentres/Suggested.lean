import Mathlib

/-!
# Tensor Morita and centres

The roadmap and source/API contracts are in `README.md`.

The double-dual theorem of 1.2 and the module 2-equivalence of 2.2
require finite exact module categories,
module functors with their transformations, dual categories and an explicit
reversed-composition action. The finite-category/FP foundation is constructed
by FiniteTensorAndExactModuleCategories 0.1–0.5; the relative category product
is constructed in 2.1 here. Mathlib Bimod is a bicategory of algebra objects
and bimodule objects, not this 2-category of finite module categories.

The general finite braided-centre criterion of 3.3 additionally requires
exact algebra objects, maximal two-sided ideal quotients and the canonical
central-algebra reconstruction built in 3.1/3.3. An ordinary unmarked
category equivalence or a dummy Prop field does not encode that result.
The induction functors of §1.3 require the monoidal category of module
endofunctors; the exchange theorem of §§2.3–2.4 additionally requires its
restriction and dual tensor functor; §3.4 requires nonsemisimple finite-tensor
FP dimension. The pinned LeftLinear functors and their transformations do
not supply those carriers.
These complete carriers are absent at the pins, so the headlines cannot
be stated before those constructions.
-/

namespace TauCetiRoadmap.TensorMoritaAndCentres

open CategoryTheory

universe u v

attribute [local instance] CategoryTheory.endofunctorMonoidalCategory

/-- Source composition F∘G uses the native monoidal opposite, README 0.3.
This is a native wrapper, not a replacement endofunctor category. -/
abbrev SourceEndofunctors (C : Type u) [Category.{v} C] :=
  MonoidalOpposite (C ⥤ C)

/-- The actual left-tensoring functor into source-ordered endofunctors. -/
def tensoringLeftSource (C : Type u) [Category.{v} C] [MonoidalCategory C] :
    C ⥤ SourceEndofunctors C :=
  (MonoidalCategory.tensoringLeft C) ⋙ MonoidalOpposite.mopFunctor (C ⥤ C)

/-- Native component formula for the source tensor, not F⋙G. -/
theorem sourceEndTensor_obj (C : Type u) [Category.{v} C]
    (F G : C ⥤ C) (X : C) :
    (MonoidalOpposite.unmop (MonoidalOpposite.mop F ⊗ MonoidalOpposite.mop G)).obj X =
      F.obj (G.obj X) := by
  sorry

/-- Horizontal composition retains the natural-transformation arrows. -/
theorem sourceEndTensorHom_app (C : Type u) [Category.{v} C]
    {F F' G G' : C ⥤ C} (α : F ⟶ F') (β : G ⟶ G') (X : C) :
    (Quiver.Hom.unmop (α.mop ⊗ₘ β.mop)).app X =
      α.app (G.obj X) ≫ F'.map (β.app X) := by
  sorry

/-- README 0.3: actual tensorator/unit data and their coherence are targets.
These are suggested forms, never an exhaustive checklist; README is definitive.
The two component lemmas and this monoidal instance remain admitted. -/
noncomputable instance tensoringLeftSourceMonoidal (C : Type u)
    [Category.{v} C] [MonoidalCategory C] : (tensoringLeftSource C).Monoidal := by
  sorry

end TauCetiRoadmap.TensorMoritaAndCentres
