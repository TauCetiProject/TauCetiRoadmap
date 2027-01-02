import Mathlib.CategoryTheory.Monoidal.Action.End
import Mathlib.Algebra.Category.FGModuleCat.Basic

/-!
# Tensor Morita and centres

The roadmap and source/API contracts are in `README.md`.

Section 0.3 and Layer 4 are represented here by proved source-composition
component checks and native regular-action/restriction aliases. These are
convention checks, not the monoidal Eilenberg–Watts equivalence or the
opposite-dual, block and projective-category comparisons. Their assembled
finite-module carriers are supplied or constructed in the roadmap.
Aided by Muse Spark and Codex.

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

open CategoryTheory MonoidalCategory

universe u v

attribute [local instance] CategoryTheory.endofunctorMonoidalCategory

/-- Source composition F∘G uses the native monoidal opposite, README 0.3.
This is a native wrapper, not a replacement endofunctor category. -/
abbrev SourceEndofunctors (C : Type u) [Category.{v} C] :=
  MonoidalOpposite (C ⥤ C)

/-- The actual left-tensoring functor into source-ordered endofunctors. -/
abbrev tensoringLeftSource (C : Type u) [Category.{v} C] [MonoidalCategory C] :
    C ⥤ SourceEndofunctors C :=
  MonoidalCategory.MonoidalLeftAction.curriedActionMop C C

/-- Native component formula for the source tensor, not F⋙G. -/
theorem sourceEndTensor_obj (C : Type u) [Category.{v} C]
    (F G : C ⥤ C) (X : C) :
    (MonoidalOpposite.unmop (MonoidalOpposite.mop F ⊗ MonoidalOpposite.mop G)).obj X =
      F.obj (G.obj X) := by
  rfl

/-- Horizontal composition retains the natural-transformation arrows. -/
theorem sourceEndTensorHom_app (C : Type u) [Category.{v} C]
    {F F' G G' : C ⥤ C} (α : F ⟶ F') (β : G ⟶ G') (X : C) :
    (Quiver.Hom.unmop (α.mop ⊗ₘ β.mop)).app X =
      α.app (G.obj X) ≫ F'.map (β.app X) := by
  rfl

/-- Left tensoring is monoidal for source composition, by the native
source-ordered regular-action instance. -/
instance tensoringLeftSourceMonoidal (C : Type u)
    [Category.{v} C] [MonoidalCategory C] : (tensoringLeftSource C).Monoidal := by
  infer_instance

/-- Native restriction of the regular action, README 0.3 and EGNO 7.4.7.
Its associator uses the inverse tensorator; all action data/coherence come
from the existing Mathlib inverse action construction. -/
abbrev actionThroughTensorFunctor {C D : Type u} [Category.{v} C]
    [Category.{v} D] [MonoidalCategory C] [MonoidalCategory D]
    (F : C ⥤ D) [F.Monoidal] : MonoidalCategory.MonoidalLeftAction C D :=
  MonoidalCategory.MonoidalLeftAction.actionOfMonoidalFunctorToEndofunctorMop
    (F ⋙ tensoringLeftSource D)

/-- EGNO 7.4.13: finite-dimensional vectors act on all vector spaces.
The target has no finite-dimensionality condition; the native inclusion
is monoidal, and the action/coherence use the preceding native alias. -/
noncomputable abbrev finiteVectorAction (k : Type u) [Field k] :
    MonoidalCategory.MonoidalLeftAction (FGModuleCat.{u} k) (ModuleCat.{u} k) :=
  actionThroughTensorFunctor (ModuleCat.isFG.{u} k).ι

end TauCetiRoadmap.TensorMoritaAndCentres
