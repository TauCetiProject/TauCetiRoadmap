module

public import Mathlib.CategoryTheory.ObjectProperty.Basic
public import Mathlib.CategoryTheory.ObjectProperty.Retract
public import Mathlib.CategoryTheory.ObjectProperty.Extensions
public import Mathlib.CategoryTheory.ObjectProperty.HasFiniteResolution.Basic
public import Mathlib.Algebra.Category.ModuleCat.ProjectiveDimension
public import Mathlib.Algebra.Category.ModuleCat.Ext.HasExt
public import Mathlib.CategoryTheory.Preadditive.Biproducts
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.RingTheory.Artinian.Defs
public import Mathlib.Algebra.Category.ModuleCat.Biproducts
public import TauCeti.CategoryTheory.Exact.ExtOrthogonal

/-!
# Tilting theory: approximation interface prototypes

`README.md` is definitive. These are the elementary factorization interfaces of T1.1.
They use native object properties, objects, morphisms and isomorphisms.
The resolving and tilting interfaces below use native Ext, projective dimension,
retracts, biproducts and finite resolutions. They contain no opaque predicate fields.

Minimality uses the same endomorphism equations as
`TauCeti.CategoryTheory.AlmostSplit.Minimal`.
-/

public section

set_option autoImplicit false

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

theorem isRightApproximation_id (P : ObjectProperty C) (X : C) (hX : P X) :
    IsRightApproximation P (𝟙 X) := by
  refine ⟨hX, ?_⟩
  intro Y _ g
  exact ⟨g, Category.comp_id g⟩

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

end Perpendiculars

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

def leftPerpFG (P : ObjectProperty (ModuleCat.{u} A)) :
    ObjectProperty (ModuleCat.{u} A) := fun M =>
  Module.Finite A M ∧ ∀ n : ℕ, P.extLeftOrthogonal (n + 1) M

/-- T2.2, stated as a target in the Artin setting using the full finiteness hypotheses. -/
theorem finiteAddCoresolution_iff_leftPerp_rightPerp
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    (T M : ModuleCat.{u} A) (hT : IsClassicalTilting T) (hM : Module.Finite A M) :
    hasFiniteAddCoresolution T M ↔
      leftPerpFG (rightPerpFG (finiteAdd T)) M := by
  sorry

end ClassicalTilting

end TauCetiRoadmap.RepresentationTheory.TiltingTheory
