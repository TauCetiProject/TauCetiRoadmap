import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Monoidal.NaturalTransformation
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.Shapes.BinaryBiproducts
import Mathlib.FieldTheory.IsAlgClosed.Basic
import TauCeti.CategoryTheory.Monoidal.Envelope.Quotient.Basic
import TauCeti.CategoryTheory.Monoidal.Pivotal.Trace
import TauCeti.Algebra.HopfAlgebra.Subalgebra

/-!
# Functoriality of tensor-category semisimplification

The definitive specification is `README.md`. The suggested interfaces below
record the concrete quotient, splitting and trace hypotheses; they do not
replace the mathematical targets in the roadmap.

The statements below are additive monoidal quotient descent (0.1), a
representative-preserving additive monoidal splitting when all
indecomposables have nonzero left dimension (2.1), the closure criterion
(2.2), and the Nichols–Zoeller freeness theorem used in 4.3. The splitting
statements carry the field `k`, Hom-finiteness, `End(𝟙) = k` and the
hypotheses of the semisimplification supplier in their own signatures.

Headlines needing additional acceptance carriers:
* 1.1: affine proalgebraic representation categories and symmetric sections.
* 1.2: reconstructed group schemes, embeddings and centralizer conjugacy.
* 2.3: pivotal finite-dimensional comodules and the universal Hopf map.
* 3.2: coherent actions, projective stabilizer cocycles and the comparison.
* 3.3: the finite-normal-extension equivalence and its quotient comparison.
* 4.1–4.2: finite spherical tensor-category data, tensor-surjectivity,
  a chosen right adjunction and scalar dimension/trace comparison for both
  unit endomorphism rings; a nonzero numerical index alone is insufficient.
* 4.3: the representation category of a finite-dimensional Hopf algebra and
  coinduction with its dimension-scaling witness (4.4).
* 4.4–4.5: finite tensor categories of Hopf modules with their pivotal
  structure, and abelian rigid pivotal categories with exact tensor product.
These carriers remain explicit implementation targets, not arbitrary
predicates standing for their conclusions.
-/

namespace TauCetiRoadmap.TensorCategorySemisimplificationFunctoriality

open CategoryTheory CategoryTheory.Limits MonoidalCategory
open TauCeti

universe u₁ v₁ u₂ v₂

variable {C : Type u₁} [Category.{v₁} C] [Preadditive C]
  [MonoidalCategory C] [MonoidalPreadditive C]
variable {D : Type u₂} [Category.{v₂} D] [Preadditive D]
  [MonoidalCategory D] [MonoidalPreadditive D]

/-- The actual morphism-level obligation for descent through chosen ideals. -/
def PreservesMonoidalIdeal (F : C ⥤ D) (I : MonoidalIdeal C)
    (J : MonoidalIdeal D) : Prop :=
  ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y → F.map f ∈ J.hom (F.obj X) (F.obj Y)

omit [MonoidalPreadditive C] in
/-- Sanity check of the predicate, not a headline acceptance theorem. -/
theorem preservesMonoidalIdeal_id (I : MonoidalIdeal C) :
    PreservesMonoidalIdeal (𝟭 C) I I := by
  intro X Y f hf
  simpa using hf

omit [MonoidalPreadditive C] [MonoidalPreadditive D] in
/-- Sanity check of the predicate's composition convention. -/
theorem PreservesMonoidalIdeal.comp {E : Type*} [Category E] [Preadditive E]
    [MonoidalCategory E] [MonoidalPreadditive E]
    {F : C ⥤ D} {G : D ⥤ E} {I : MonoidalIdeal C} {J : MonoidalIdeal D}
    {K : MonoidalIdeal E} (hF : PreservesMonoidalIdeal F I J)
    (hG : PreservesMonoidalIdeal G J K) :
    PreservesMonoidalIdeal (F ⋙ G) I K := by
  intro X Y f hf
  exact hG _ _ _ (hF _ _ _ hf)

/-- Monoidal descent, with the structure and monoidality witness retained. -/
structure MonoidalQuotientDescent (F : C ⥤ D) [F.Monoidal]
    (I : MonoidalIdeal C) (J : MonoidalIdeal D) where
  descended : MonoidalQuotient I ⥤ MonoidalQuotient J
  descendedMonoidal : descended.Monoidal
  commutes : toMonoidalQuotient I ⋙ descended ≅ F ⋙ toMonoidalQuotient J
  commutesMonoidal : letI := descendedMonoidal; NatTrans.IsMonoidal commutes.hom

/-- README 0.1: additive strong monoidal functors descend when they preserve
all morphisms of the source ideal. -/
theorem nonempty_monoidalQuotientDescent (F : C ⥤ D) [F.Monoidal] [F.Additive]
    (I : MonoidalIdeal C) (J : MonoidalIdeal D)
    (h : PreservesMonoidalIdeal F I J) :
    Nonempty (MonoidalQuotientDescent F I J) := by
  let H := F ⋙ toMonoidalQuotient J
  have hH : I.toMorphismIdeal ≤ H.kerIdeal := by
    intro X Y f hf
    change (toMonoidalQuotient J).map (F.map f) = 0
    exact J.toMorphismIdeal.quotientFunctor_map_eq_zero_iff.mpr (h X Y f hf)
  let L := I.toMorphismIdeal.lift H hH
  exact ⟨{
    descended := L
    descendedMonoidal := inferInstance
    commutes := CategoryTheory.Quotient.lift.isLift I.toMorphismIdeal.rel H _
    commutesMonoidal := inferInstance
  }⟩

/-- An additive monoidal section: apply `section_` first and then `S`. Additivity is used by
the reverse implication of README 2.2. -/
structure MonoidalSplitting (S : C ⥤ D) [S.Monoidal] where
  section_ : D ⥤ C
  sectionAdditive : section_.Additive
  sectionMonoidal : section_.Monoidal
  rightInverse : section_ ⋙ S ≅ 𝟭 D
  rightInverseMonoidal : letI := sectionMonoidal; NatTrans.IsMonoidal rightInverse.hom

section Pivotal

variable [RigidCategory C] [PivotalCategory C] [HasFiniteBiproducts C]

-- Finite biproducts provide the binary carrier required by Indecomposable.
local instance : HasBinaryBiproducts C := hasBinaryBiproducts_of_finite_biproducts C

/-- The stronger splitting required by README 2.2. A plain section does not
imply the object-level witness in the final field. -/
structure IndecomposablePreservingSplitting (I : MonoidalIdeal C)
    extends MonoidalSplitting (toMonoidalQuotient I) where
  preservesIndecomposable : ∀ (X : C), Indecomposable X → leftDim X ≠ 0 →
    Nonempty (section_.obj ((toMonoidalQuotient I).obj X) ≅ X)

/-- README 2.1, in the concrete Hom-finite algebraically closed-field case.
The radical equality follows from the explicit nonzero-dimension assumption
and the semisimplification hypotheses, rather than being an opaque predicate. -/
theorem nonempty_indecomposablePreservingSplitting_of_nonzero
    (k : Type*) [Field k] [IsAlgClosed k] [Linear k C] [MonoidalLinear k C]
    [IsIdempotentComplete C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
    (hunit : Module.finrank k (𝟙_ C ⟶ 𝟙_ C) = 1)
    (I : MonoidalIdeal C)
    (hI : ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y ↔
      ∀ g : Y ⟶ X, leftTrace (f ≫ g) = 0)
    (hnil : ∀ (X : C) (f : X ⟶ X), IsNilpotent (End.of f) → leftTrace f = 0)
    (hdim : ∀ X : C, Indecomposable X → (leftDim X = 0 ↔ rightDim X = 0))
    (hzero : ∀ X : C, Indecomposable X → leftDim X ≠ 0) :
    Nonempty (IndecomposablePreservingSplitting I) := by
  sorry

/-- README 2.2: closure is equivalent to a representative-preserving
monoidal section, with the supplier hypotheses retained explicitly. -/
theorem tensorClosure_iff_nonempty_indecomposablePreservingSplitting
    (k : Type*) [Field k] [IsAlgClosed k] [Linear k C] [MonoidalLinear k C]
    [IsIdempotentComplete C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
    (hunit : Module.finrank k (𝟙_ C ⟶ 𝟙_ C) = 1)
    (I : MonoidalIdeal C)
    (hI : ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y ↔
      ∀ g : Y ⟶ X, leftTrace (f ≫ g) = 0)
    (hnil : ∀ (X : C) (f : X ⟶ X), IsNilpotent (End.of f) → leftTrace f = 0)
    (hdim : ∀ X : C, Indecomposable X → (leftDim X = 0 ↔ rightDim X = 0)) :
    (∀ X Y Z T : C, Indecomposable X → Indecomposable Y → Indecomposable Z →
      leftDim X ≠ 0 → leftDim Y ≠ 0 → Nonempty (X ⊗ Y ≅ Z ⊞ T) → leftDim Z ≠ 0) ↔
      Nonempty (IndecomposablePreservingSplitting I) := by
  sorry

end Pivotal

/-- README 4.3: the Nichols–Zoeller theorem; a finite-dimensional Hopf algebra is a free module
over each Hopf subalgebra. -/
theorem free_of_isHopfSubalgebra {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] (K : Subalgebra k H) (hK : K.IsHopfSubalgebra) :
    Module.Free K H := by
  sorry

end TauCetiRoadmap.TensorCategorySemisimplificationFunctoriality
