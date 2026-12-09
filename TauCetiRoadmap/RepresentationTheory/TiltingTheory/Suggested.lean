module

public import Mathlib
public import TauCeti.Algebra.Homology.DerivedCategory.Bounded.Basic
public import TauCeti.CategoryTheory.AlmostSplit.Basic
public import TauCeti.CategoryTheory.Exact.ExtOrthogonal
import TauCeti.Algebra.Module.LinearMap.Finite

/-!
# Tilting theory: target signatures

`README.md` is the roadmap. This file states its headline targets against the pinned libraries.

T1.3 tests Wakamatsu's lemma on a short exact complex. T1.4 tests both ends of
an almost split conflation, with short exactness in the ambient category and
factorizations in the full subcategory. T2.2–T2.3 test finite coresolutions and
the bounded tilting correspondence, identifying tilting modules by additive closure.
T4.1 tests the right rejective criterion on the native inclusion.

T3.3 tests the bounded triangle equivalence and the image of the regular module.
Specifying its functors *as* derived bimodule tensor and Hom requires the
left-module transport of the DGAInfinity §5.1 adjunction and its bounded restriction in T3.1.
The Artin signatures take the base ring, algebra and module carriers in one universe.
-/

public section

namespace TauCetiRoadmap.RepresentationTheory.TiltingTheory

open CategoryTheory

universe w v u

variable {C : Type u} [Category.{v} C]

/-- T1.1: a right approximation through objects satisfying `P`. -/
def IsRightApproximation (P : ObjectProperty C) {X M : C} (f : X ⟶ M) : Prop :=
  P X ∧ ∀ (Y : C), P Y → ∀ g : Y ⟶ M, ∃ h : Y ⟶ X, h ≫ f = g

/-- T1.1: a left approximation through objects satisfying `P`. -/
def IsLeftApproximation (P : ObjectProperty C) {M X : C} (f : M ⟶ X) : Prop :=
  P X ∧ ∀ (Y : C), P Y → ∀ g : M ⟶ Y, ∃ h : X ⟶ Y, f ≫ h = g

/-- Endomorphisms of the source fixing the map must be invertible. -/
def IsRightMinimal {X M : C} (f : X ⟶ M) : Prop :=
  ∀ g : X ⟶ X, g ≫ f = f → IsIso g

/-- Endomorphisms of the target fixing the map must be invertible. -/
def IsLeftMinimal {M X : C} (f : M ⟶ X) : Prop :=
  ∀ g : X ⟶ X, f ≫ g = f → IsIso g

/-- Every ambient object has a right approximation. -/
def IsContravariantlyFinite (P : ObjectProperty C) : Prop :=
  ∀ M : C, ∃ (X : C) (f : X ⟶ M), IsRightApproximation P f

/-- Every ambient object has a left approximation. -/
def IsCovariantlyFinite (P : ObjectProperty C) : Prop :=
  ∀ M : C, ∃ (X : C) (f : M ⟶ X), IsLeftApproximation P f

/-- Both approximation directions are available. -/
def IsFunctoriallyFinite (P : ObjectProperty C) : Prop :=
  IsContravariantlyFinite P ∧ IsCovariantlyFinite P

/-- T1.1 sanity check: an object of the subcategory approximates itself. -/
theorem isRightApproximation_id (P : ObjectProperty C) (X : C) (hX : P X) :
    IsRightApproximation P (𝟙 X) := by
  refine ⟨hX, ?_⟩
  intro Y _ g
  exact ⟨g, Category.comp_id g⟩

/-- The dual identity check for a left approximation. -/
theorem isLeftApproximation_id (P : ObjectProperty C) (X : C) (hX : P X) :
    IsLeftApproximation P (𝟙 X) := by
  refine ⟨hX, ?_⟩
  intro Y _ g
  exact ⟨g, Category.id_comp g⟩

section AdditiveClosure

open Limits

variable [Preadditive C] [HasFiniteBiproducts C]

/-- T0.1: summands of finite biproducts of a fixed object. -/
def finiteAdd (T : C) : ObjectProperty C := fun M =>
  ∃ n : ℕ, Nonempty (Retract M (⨁ fun _ : Fin n => T))

/-- T0.2: use the native finite-resolution predicate on the opposite category. -/
def hasFiniteAddCoresolution (T M : C) : Prop :=
  (finiteAdd T).op.hasFiniteResolution (Opposite.op M)

end AdditiveClosure

section Resolving

variable [Abelian C]

/-- T1.2: the Auslander--Reiten condition, with no global finite-resolution axiom. -/
class IsARResolving (P : ObjectProperty C) extends
    P.IsStableUnderRetracts, P.IsClosedUnderExtensions where
  contains_projectives (X : C) [Projective X] : P X
  kernels {S : ShortComplex C} (hS : S.ShortExact)
    (h₂ : P S.X₂) (h₃ : P S.X₃) : P S.X₁

/-- The dual condition is obtained in the opposite category. -/
abbrev IsARCoresolving (P : ObjectProperty C) := IsARResolving P.op

end Resolving

section Perpendiculars

open CategoryTheory.Abelian

variable [Abelian C] [HasExt.{w} C]

/-- T0.2: the right-handed companion to native `ObjectProperty.extLeftOrthogonal`.
The roadmap owns its eventual common API; this prototype stays in the roadmap namespace. -/
def extRightOrthogonal (P : ObjectProperty C) (n : ℕ) : ObjectProperty C :=
  fun Y => ∀ ⦃X : C⦄, P X → ∀ x : Ext.{w} X Y n, x = 0

/-- T1.3: the kernel of an epic minimal right approximation is Ext¹-orthogonal to `P`. -/
theorem wakamatsu (P : ObjectProperty C) [P.IsClosedUnderExtensions]
    (S : ShortComplex C) (hS : S.ShortExact)
    (ha : IsRightApproximation P S.g) (hm : IsRightMinimal S.g) :
    extRightOrthogonal.{w} P 1 S.X₁ := by
  sorry

end Perpendiculars

section RelativeAlmostSplit

variable {A R : Type u} [Ring A] [CommRing R] [IsArtinianRing R]
  [Algebra R A] [Module.Finite R A]

/-- The conflations of the induced exact structure are ambient short exact sequences.
Both almost split properties quantify over morphisms in the full subcategory. -/
def IsRelativeAlmostSplit {P : ObjectProperty (FGModuleCat.{u} A)}
    (S : ShortComplex P.FullSubcategory) : Prop :=
  (S.map P.ι).ShortExact ∧ TauCeti.IsLeftAlmostSplit S.f ∧ TauCeti.IsRightAlmostSplit S.g

include R in
/-- T1.4: non-Ext-projective indecomposables end relative almost split sequences,
and non-Ext-injective indecomposables start them. Ext is computed in ambient modules. -/
theorem exists_relativeAlmostSplit (P : ObjectProperty (FGModuleCat.{u} A))
    [P.IsStableUnderRetracts] [P.IsClosedUnderExtensions] (hP : IsFunctoriallyFinite P)
    (X : P.FullSubcategory) (hX : Indecomposable X.obj.obj) :
    ((∃ Y : P.FullSubcategory, ¬ Subsingleton (Abelian.Ext X.obj.obj Y.obj.obj 1)) →
      ∃ S : ShortComplex P.FullSubcategory, Nonempty (S.X₃ ≅ X) ∧ IsRelativeAlmostSplit S) ∧
    ((∃ Y : P.FullSubcategory, ¬ Subsingleton (Abelian.Ext Y.obj.obj X.obj.obj 1)) →
      ∃ S : ShortComplex P.FullSubcategory, Nonempty (S.X₁ ≅ X) ∧ IsRelativeAlmostSplit S) := by
  sorry

end RelativeAlmostSplit

section ClassicalTilting

open CategoryTheory.Abelian

variable {A : Type u} [Ring A]

/-- T2.1: finite generation, finite projective dimension, positive self-Ext vanishing,
and the generating coresolution are all explicit. -/
def IsClassicalTilting (T : ModuleCat.{u} A) : Prop :=
  Module.Finite A T ∧
  projectiveDimension T < ⊤ ∧
  (∀ n : ℕ, Subsingleton (Ext T T (n + 1))) ∧
  hasFiniteAddCoresolution T (ModuleCat.of A A)

/-- Perpendiculars here are inside finitely generated modules, with ambient module Ext. -/
def rightPerpFG (P : ObjectProperty (ModuleCat.{u} A)) :
    ObjectProperty (ModuleCat.{u} A) := fun N =>
  Module.Finite A N ∧ ∀ n : ℕ, extRightOrthogonal P (n + 1) N

/-- The left perpendicular in finitely generated modules, in every positive Ext degree. -/
def leftPerpFG (P : ObjectProperty (ModuleCat.{u} A)) :
    ObjectProperty (ModuleCat.{u} A) := fun M =>
  Module.Finite A M ∧ ∀ n : ℕ, P.extLeftOrthogonal (n + 1) M

/-- T2.2, stated as a target in the Artin setting using the full finiteness hypotheses. -/
theorem finiteAddCoresolution_iff_leftPerp_rightPerp
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    (T M : ModuleCat.{u} A) (hT : IsClassicalTilting T) :
    hasFiniteAddCoresolution T M ↔
      leftPerpFG (rightPerpFG (finiteAdd T)) M := by
  sorry

/-- T2.3: the double perpendicular gives a bijection from additive tilting classes
to contravariantly finite resolving subcategories of finitely generated modules.
The same bound applies to the tilting module and every object of its image.
The abelian instance on finitely generated modules uses `IsNoetherianRing A`,
which the Artin hypotheses supply by `IsNoetherianRing.of_finite R A`. -/
theorem boundedTiltingCorrespondence
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    [IsNoetherianRing A] (n : ℕ) :
    Set.BijOn (fun Q => (leftPerpFG (rightPerpFG Q)).inverseImage (ModuleCat.isFG A).ι)
      {Q | ∃ T : ModuleCat.{u} A, IsClassicalTilting T ∧ HasProjectiveDimensionLE T n ∧
        Q = finiteAdd T}
      {P : ObjectProperty (FGModuleCat.{u} A) | IsARResolving P ∧ IsContravariantlyFinite P ∧
        ∀ X, P X → HasProjectiveDimensionLE X.obj n} := by
  sorry

open scoped ModuleCat.Algebra in
/-- T3.2: the opposite endomorphism ring of any finite module over an Artin algebra
is Noetherian. This supplies the instance used by the bounded derived category. -/
theorem isNoetherianRing_opEnd (R : Type u) [CommRing R] [IsArtinianRing R]
    [Algebra R A] [Module.Finite R A] (T : FGModuleCat.{u} A) :
    IsNoetherianRing (Module.End A T)ᵐᵒᵖ := by
  change IsNoetherianRing (Module.End A T.obj)ᵐᵒᵖ
  let : Module.Finite A T.obj := T.property
  let : Module.Finite R T.obj := Module.Finite.trans A T.obj
  let : Module.Finite R (Module.End A T.obj) := .linearMap_of_isNoetherian
  exact IsNoetherianRing.of_finite R _

/-- T3.3: the bounded triangle equivalence in the tensor direction carries the regular
left module over the opposite endomorphism ring to the given tilting module.
Use the caller’s derived-category instances. The two Noetherian instances are supplied
by `IsNoetherianRing.of_finite` and `isNoetherianRing_opEnd`. -/
theorem boundedTiltingEquivalence
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    (T : FGModuleCat.{u} A) [IsNoetherianRing A] [IsNoetherianRing (Module.End A T)ᵐᵒᵖ]
    [HasDerivedCategory.{v} (FGModuleCat.{u} A)]
    [HasDerivedCategory.{w} (FGModuleCat.{u} (Module.End A T)ᵐᵒᵖ)]
    (hT : IsClassicalTilting T.obj) :
    let B := (Module.End A T)ᵐᵒᵖ
    ∃ e : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌ DerivedCategory.Bounded (FGModuleCat.{u} A),
      ∃ _ : e.functor.CommShift ℤ, e.functor.IsTriangulated ∧
        Nonempty (e.functor.obj ((TauCeti.DerivedCategory.Bounded.singleFunctor _ 0).obj
          (FGModuleCat.of B B)) ≅ (TauCeti.DerivedCategory.Bounded.singleFunctor _ 0).obj T) := by
  sorry

end ClassicalTilting

/-- T4.1: a monic approximation gives unique factorization and hence a right adjoint. -/
theorem rightRejective_iff_monicRightApproximations (P : ObjectProperty C) :
    (∃ (r : C ⥤ P.FullSubcategory) (adj : P.ι ⊣ r), ∀ M, Mono (adj.counit.app M)) ↔
      ∀ M : C, ∃ (X : C) (f : X ⟶ M), IsRightApproximation P f ∧ Mono f := by
  sorry

end TauCetiRoadmap.RepresentationTheory.TiltingTheory
