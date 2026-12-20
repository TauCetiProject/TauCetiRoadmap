import TauCeti.CategoryTheory.Semisimple.FrobeniusPerron
import Mathlib.CategoryTheory.Limits.Preserves.Finite
import TauCeti.CategoryTheory.Monoidal.SumOfUnits
import Mathlib.CategoryTheory.Functor.EpiMono
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Subobject.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.CategoryTheory.Noetherian

/-!
# Exact sequences of tensor categories

The definitive specification is README.md. `tensorKernelObjects` and the
ordered largest-trivial-subobject predicate carry the absolute kernel and
normality of [BN1] Definitions 2.4 and 2.7. Dominance has a supplier in
FiniteTensorAndExactModuleCategories 0.5; `IsDominant` records its equivalent
monomorphism form ([BN1] Lemma 2.1).

The unfolding, transport, unit and inclusion declarations are sanity checks,
not headline targets. `frobeniusPerronGlobalDim_exactness_criterion` below spells out [BN1]
Proposition 3.10 using the pinned global-dimension carrier and explicit exact
linear monoidal functors; its proof carries a `sorry`.
The generic relative-image definitions make the distinction from absolute
triviality explicit, and README 4.1 instantiates them at the `End(M)`
inclusion.

`braided_oddSquarefree_equiv_fdRep` states [BN1] Theorem 0.1, the end theorem
of the roadmap, and `isFiniteSemisimple_of_exactSequence_of_fusion_ends`
states [BN1] Corollary 4.16. Both are statable at the pins and both carry a
`sorry`; the carriers their *proofs* need (modularization, the reconstructed
fibre functor, a finite-category representation of the middle category) are
roadmap targets and are not needed to state them.

Headlines whose *statements* no pinned carrier supports, with the missing
carrier in each case:

* [BN1] Theorem 4.8 — no Hopf monad on a monoidal category, hence no monad
  module category and no induced Hopf algebra to compare a comodule kernel
  with. README 2.0 owns these interfaces.
* [BN2] Theorem 2.4 and Theorems 3.5–3.6 — no induced central algebra in the
  Drinfeld centre and no finite group-scheme action on a tensor category, so
  the equivariantization in the conclusion cannot be named. README 2.1–2.2
  own them.
* [BN2] Theorems 6.1–6.2 — no finite-group equivariantization of a fusion
  category and no Frobenius–Perron index of a dominant functor. README 1.1
  and the TensorGroupActionsAndEquivariantization supplier own them.
* [EG] Theorems 3.4, 3.6, 3.8 and 4.1 — no `End(M)` of a module category as
  the category of right-exact endofunctors, no `C ⊠ End(M)` action functor
  and no balanced product `B ⊠_A M`, so relative exactness has no statement
  carrier. The absolute `IsSumOfUnits` locus must not stand in for the
  relative `End(M)` image. README 4.1 owns them; the generic relative-image
  definitions below record the shape the instantiation must take.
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

/-- Sanity check: the chosen representative of a mapped subobject is trivial exactly when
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

/-- Sanity check: unfolding the largest-trivial-subobject condition. -/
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

/-- Sanity check: unfolding normality. -/
theorem isNormal_iff (F : C ⥤ D) [F.PreservesMonomorphisms] :
    IsNormal F ↔ ∀ X : C, ∃ X₀ : Subobject X,
      IsLargestTrivialSubobject (tensorImageSubobject F X₀) :=
  Iff.rfl

/-- The object locus underlying the tensor kernel of `F`: objects whose image
is a finite direct sum of copies of the tensor unit. -/
def tensorKernelObjects (F : C ⥤ D) : ObjectProperty C :=
  fun X ↦ TauCeti.IsSumOfUnits (F.obj X)

/-- Sanity check: unfolding the tensor-kernel object locus. -/
theorem tensorKernelObjects_iff (F : C ⥤ D) (X : C) :
    tensorKernelObjects F X ↔ TauCeti.IsSumOfUnits (F.obj X) :=
  Iff.rfl

/-- Sanity check: naturally isomorphic functors have the same tensor-kernel object locus. -/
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

/-- Sanity check: postcomposing with a monoidal equivalence preserves and reflects the
tensor-kernel object locus. -/
theorem tensorKernelObjects_comp_monoidalEquivalence_iff
    (F : C ⥤ D) (e : D ≌ E) [e.functor.Monoidal] (X : C) :
    tensorKernelObjects (F ⋙ e.functor) X ↔ tensorKernelObjects F X :=
  e.isSumOfUnits_obj_iff (F.obj X)

end TargetEquivalence

section MonoidalSource

variable [MonoidalCategory C]

/-- Sanity check: the tensor unit belongs to the tensor-kernel object locus. -/
theorem tensorKernelObjects_tensorUnit (F : C ⥤ D) [F.Monoidal] :
    tensorKernelObjects F (𝟙_ C) :=
  (TauCeti.isSumOfUnits_tensorUnit D).of_iso (Functor.Monoidal.εIso F)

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

/-- Sanity check: the tensor-kernel inclusion is fully faithful by construction. -/
abbrev tensorKernelInclusionFullyFaithful (F : C ⥤ D) :
    (tensorKernelInclusion F).FullyFaithful :=
  (tensorKernelObjects F).fullyFaithfulι

/-- Dominance in the monomorphism form of [BN1] Lemma 2.1,
compared in README 0.1 with the supplied subquotient form. -/
def IsDominant (F : C ⥤ D) : Prop :=
  ∀ Y : D, ∃ (X : C) (f : Y ⟶ F.obj X), Mono f

/-- Essential-image locus of a specified inclusion. In the relative
application this inclusion is End(M) → C ⊠ End(M), not the tensor unit. -/
def inclusionImageObjects {A : Type*} [Category A] (j : A ⥤ D) :
    ObjectProperty D :=
  fun Y ↦ ∃ V : A, Nonempty (j.obj V ≅ Y)

/-- Relative kernel locus determined by the actual target inclusion j. -/
def relativeKernelObjects {A : Type*} [Category A]
    (j : A ⥤ D) (F : C ⥤ D) : ObjectProperty C :=
  fun X ↦ inclusionImageObjects j (F.obj X)

/-- The ordered largest subobject whose underlying object belongs to the
specified inclusion image. This is not largest-trivial-subobject normality. -/
def IsLargestInclusionImageSubobject {A : Type*} [Category A]
    (j : A ⥤ D) {X : D} (S : Subobject X) : Prop :=
  IsGreatest { T : Subobject X | inclusionImageObjects j (T : D) } S

/-- Relative normality for a specified inclusion j. The End(M) application
requires the action hypotheses in README 4.1 and is not supplied by this
abstract definition alone. -/
def IsRelativeNormal {A : Type*} [Category A] (j : A ⥤ D)
    (F : C ⥤ D) [F.PreservesMonomorphisms] : Prop :=
  ∀ X : C, ∃ X₀ : Subobject X,
    IsLargestInclusionImageSubobject j (tensorImageSubobject F X₀)

section FPDimCriterion

universe wK uA vA wA uB vB wB uE vE wE

variable (k : Type wK) [Field k] [IsAlgClosed k]
variable {A : Type uA} [Category.{vA} A] [Abelian A]
  [MonoidalCategory A] [MonoidalPreadditive A] [RigidCategory A] [Linear k A]
  [TauCeti.IsFiniteSemisimpleCategory A]
  [∀ X Y : A, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ A)]
  [EssentiallySmall.{wA} A] [Fintype (TauCeti.SimpleClasses A)] [HasFiniteBiproducts A]
variable {B : Type uB} [Category.{vB} B] [Abelian B]
  [MonoidalCategory B] [MonoidalPreadditive B] [RigidCategory B] [Linear k B]
  [TauCeti.IsFiniteSemisimpleCategory B]
  [∀ X Y : B, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ B)]
  [EssentiallySmall.{wB} B] [Fintype (TauCeti.SimpleClasses B)] [HasFiniteBiproducts B]
variable {E : Type uE} [Category.{vE} E] [Abelian E]
  [MonoidalCategory E] [MonoidalPreadditive E] [RigidCategory E] [Linear k E]
  [TauCeti.IsFiniteSemisimpleCategory E]
  [∀ X Y : E, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ E)]
  [EssentiallySmall.{wE} E] [Fintype (TauCeti.SimpleClasses E)] [HasFiniteBiproducts E]

/-- [BN1] Proposition 3.10, in the stated fusion-category setting.
The inequality and equivalence are headline proof targets; the body is unfinished. -/
theorem frobeniusPerronGlobalDim_exactness_criterion
    (i : A ⥤ B) [i.Monoidal] [i.Linear k] [i.Full] [i.Faithful]
    [PreservesFiniteLimits i] [PreservesFiniteColimits i]
    (F : B ⥤ E) [F.Monoidal] [F.Linear k] [F.PreservesMonomorphisms]
    [PreservesFiniteLimits F] [PreservesFiniteColimits F]
    (hF : IsDominant F) (hi : ∀ X : A, tensorKernelObjects F (i.obj X)) :
  TauCeti.frobeniusPerronGlobalDim k A * TauCeti.frobeniusPerronGlobalDim k E ≤
      TauCeti.frobeniusPerronGlobalDim k B ∧
  (TauCeti.frobeniusPerronGlobalDim k B =
      TauCeti.frobeniusPerronGlobalDim k A * TauCeti.frobeniusPerronGlobalDim k E ↔
    IsNormal F ∧ ∀ X : B, tensorKernelObjects F X →
      ∃ Y : A, Nonempty (i.obj Y ≅ X)) := by
  sorry

/-- [BN1] Theorem 0.1: a braided fusion category over an algebraically closed field of
characteristic zero whose Frobenius–Perron dimension is odd and square-free is tensor
equivalent to the representation category of a finite group. The body is an unfinished
headline target. -/
theorem braided_oddSquarefree_equiv_fdRep [CharZero k] [BraidedCategory B]
    (N : ℕ) (hodd : Odd N) (hsq : Squarefree N)
    (hN : TauCeti.frobeniusPerronGlobalDim k B = N) :
    ∃ (Γ : Type) (_ : Group Γ) (_ : Finite Γ) (e : B ≌ FDRep k Γ),
      Nonempty e.functor.Monoidal := by
  sorry

end FPDimCriterion

section MiddleCategoryFusion

universe wK uA vA wA uM vM wM uE vE wE

variable (k : Type wK) [Field k] [IsAlgClosed k]
variable {A : Type uA} [Category.{vA} A] [Abelian A]
  [MonoidalCategory A] [MonoidalPreadditive A] [RigidCategory A] [Linear k A]
  [TauCeti.IsFiniteSemisimpleCategory A]
  [∀ X Y : A, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ A)]
  [EssentiallySmall.{wA} A] [Fintype (TauCeti.SimpleClasses A)] [HasFiniteBiproducts A]
-- The middle category is a finite tensor category. Semisimplicity is the conclusion of
-- [BN1] Corollary 4.16, not a hypothesis, so `M` carries no semisimplicity instance.
variable {M : Type uM} [Category.{vM} M] [Abelian M]
  [MonoidalCategory M] [MonoidalPreadditive M] [RigidCategory M] [Linear k M]
  [∀ X Y : M, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ M)]
  [EssentiallySmall.{wM} M] [HasFiniteBiproducts M]
variable {E : Type uE} [Category.{vE} E] [Abelian E]
  [MonoidalCategory E] [MonoidalPreadditive E] [RigidCategory E] [Linear k E]
  [TauCeti.IsFiniteSemisimpleCategory E]
  [∀ X Y : E, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ E)]
  [EssentiallySmall.{wE} E] [Fintype (TauCeti.SimpleClasses E)] [HasFiniteBiproducts E]

/-- [BN1] Corollary 4.16: an exact sequence whose two end categories are fusion over an
algebraically closed field has fusion middle category. The conclusion here is the
semisimplicity half only: `TauCeti.IsFiniteSemisimpleCategory M` says that every object of
`M` is a finite biproduct of simple objects and says nothing about the number of simple
classes, so the finiteness half of "fusion" is stated in README 1.1 and not here. The
proof carries a `sorry`. -/
theorem isFiniteSemisimple_of_exactSequence_of_fusion_ends
    [Artinian M] [Noetherian M]
    (i : A ⥤ M) [i.Monoidal] [i.Linear k] [i.Full] [i.Faithful]
    [PreservesFiniteLimits i] [PreservesFiniteColimits i]
    (F : M ⥤ E) [F.Monoidal] [F.Linear k] [F.PreservesMonomorphisms]
    [PreservesFiniteLimits F] [PreservesFiniteColimits F]
    (hF : IsDominant F) (hN : IsNormal F)
    (hK : ∀ X : M, tensorKernelObjects F X ↔ ∃ Y : A, Nonempty (i.obj Y ≅ X)) :
    TauCeti.IsFiniteSemisimpleCategory M := by
  sorry

end MiddleCategoryFusion

end

end TauCetiRoadmap.ExactSequencesOfTensorCategories
