import TauCeti.CategoryTheory.Monoidal.SumOfUnits
import Mathlib.CategoryTheory.Functor.EpiMono
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Subobject.Basic

/-!
# Exact sequences of tensor categories

The roadmap and remaining classification-theorem source gates are in
`README.md`.

At the pinned TauCeti revision, `TauCeti.IsSumOfUnits` is the native
non-placeholder carrier for the objects sent to trivial objects.  This file
therefore records the object locus underlying the tensor kernel of
Bruguières--Natale Definition 2.7.  Their Definition 2.4 characterizes
normality by a largest trivial subobject.  This file does not replace that
condition with a weaker placeholder: it records the corresponding ordered
subobject interface and leaves the tensor-closure and classification theorems
to the roadmap targets.

Dominance is supplied by `TensorMoritaAndCentres`; it is not redefined here.

At the pinned revisions there is no landed general dominance predicate,
monoidal structure on the tensor-kernel full subcategory, exact tensor-sequence
package, normal-Hopf-monad or induced-central-algebra classification package,
or module-category-relative exactness carrier.  They remain named roadmap
targets.  The declarations below stop at the source-fixed normality predicate,
the kernel object locus and its presently justified invariance/unit witnesses.
-/

namespace TauCetiRoadmap.ExactSequencesOfTensorCategories

noncomputable section

open CategoryTheory Limits MonoidalCategory

universe v u v' u' v'' u''

variable {C : Type u} [Category.{v} C]
variable {D : Type u'} [Category.{v'} D] [MonoidalCategory D]
  [HasZeroMorphisms D] [HasFiniteBiproducts D]

/-- The image of a subobject under a functor preserving monomorphisms. -/
abbrev tensorImageSubobject (F : C ⥤ D) [F.PreservesMonomorphisms]
    {X : C} (S : Subobject X) : Subobject (F.obj X) :=
  Subobject.mk (F.map S.arrow)

/-- A subobject is trivial when its underlying object is a finite sum of tensor
units. -/
def IsTrivialSubobject {X : D} (S : Subobject X) : Prop :=
  TauCeti.IsSumOfUnits (S : D)

/-- The chosen representative of a mapped subobject is trivial exactly when
the image of the source representative is a sum of tensor units. -/
theorem isTrivialSubobject_tensorImageSubobject_iff
    (F : C ⥤ D) [F.PreservesMonomorphisms] {X : C} (S : Subobject X) :
    IsTrivialSubobject (tensorImageSubobject F S) ↔
      TauCeti.IsSumOfUnits (F.obj (S : C)) := by
  constructor
  · intro h
    exact h.of_iso (Subobject.underlyingIso (F.map S.arrow))
  · intro h
    exact h.of_iso (Subobject.underlyingIso (F.map S.arrow)).symm

/-- `S` is the largest trivial subobject of `X`. -/
def IsLargestTrivialSubobject {X : D} (S : Subobject X) : Prop :=
  IsGreatest { T : Subobject X | IsTrivialSubobject T } S

/-- Unfolding the largest-trivial-subobject condition. -/
theorem isLargestTrivialSubobject_iff {X : D} (S : Subobject X) :
    IsLargestTrivialSubobject S ↔
      IsTrivialSubobject S ∧
        ∀ T : Subobject X, IsTrivialSubobject T → T ≤ S :=
  Iff.rfl

/-- Normality from Bruguières--Natale Definition 2.4: every object has a
subobject whose image is the largest trivial subobject of the image object. -/
def IsNormal (F : C ⥤ D) [F.PreservesMonomorphisms] : Prop :=
  ∀ X : C, ∃ X₀ : Subobject X,
    IsLargestTrivialSubobject (tensorImageSubobject F X₀)

/-- Unfolding normality. -/
theorem isNormal_iff (F : C ⥤ D) [F.PreservesMonomorphisms] :
    IsNormal F ↔ ∀ X : C, ∃ X₀ : Subobject X,
      IsLargestTrivialSubobject (tensorImageSubobject F X₀) :=
  Iff.rfl

/-- The object locus underlying the tensor kernel of `F`: objects whose image
is a finite direct sum of copies of the tensor unit. -/
def tensorKernelObjects (F : C ⥤ D) : ObjectProperty C :=
  fun X ↦ TauCeti.IsSumOfUnits (F.obj X)

/-- Unfolding the tensor-kernel object locus. -/
theorem tensorKernelObjects_iff (F : C ⥤ D) (X : C) :
    tensorKernelObjects F X ↔ TauCeti.IsSumOfUnits (F.obj X) :=
  Iff.rfl

/-- Naturally isomorphic functors have the same tensor-kernel object locus. -/
theorem tensorKernelObjects_naturallyIso_iff
    {F G : C ⥤ D} (e : F ≅ G) (X : C) :
    tensorKernelObjects F X ↔ tensorKernelObjects G X := by
  constructor
  · intro h
    exact h.of_iso (e.app X)
  · intro h
    exact h.of_iso (e.app X).symm

section TargetEquivalence

variable {E : Type u''} [Category.{v''} E] [MonoidalCategory E]
  [HasZeroMorphisms E] [HasFiniteBiproducts E]

/-- Postcomposing with a monoidal equivalence preserves and reflects the
tensor-kernel object locus. -/
theorem tensorKernelObjects_comp_monoidalEquivalence_iff
    (F : C ⥤ D) (e : D ≌ E) [e.functor.Monoidal] (X : C) :
    tensorKernelObjects (F ⋙ e.functor) X ↔ tensorKernelObjects F X :=
  e.isSumOfUnits_obj_iff (F.obj X)

end TargetEquivalence

section MonoidalSource

variable [MonoidalCategory C] [HasZeroMorphisms C] [HasFiniteBiproducts C]

/-- The tensor unit belongs to the tensor-kernel object locus. -/
theorem tensorKernelObjects_tensorUnit (F : C ⥤ D) [F.Monoidal]
    [PreservesFiniteProducts F] :
    tensorKernelObjects F (𝟙_ C) :=
  F.map_isSumOfUnits (TauCeti.isSumOfUnits_tensorUnit C)

end MonoidalSource

/-- The tensor-kernel object locus is invariant under isomorphism. -/
instance (F : C ⥤ D) : (tensorKernelObjects F).IsClosedUnderIsomorphisms where
  of_iso e hX := hX.of_iso (F.mapIso e)

/-- The full subcategory on the tensor-kernel object locus.  This is an
ordinary full subcategory; no monoidal structure is asserted here. -/
abbrev TensorKernel (F : C ⥤ D) :=
  (tensorKernelObjects F).FullSubcategory

/-- The fully faithful inclusion of the tensor-kernel object locus. -/
abbrev tensorKernelInclusion (F : C ⥤ D) : TensorKernel F ⥤ C :=
  (tensorKernelObjects F).ι

/-- The tensor-kernel inclusion is fully faithful by construction. -/
abbrev tensorKernelInclusionFullyFaithful (F : C ⥤ D) :
    (tensorKernelInclusion F).FullyFaithful :=
  (tensorKernelObjects F).fullyFaithfulι

end

end TauCetiRoadmap.ExactSequencesOfTensorCategories
