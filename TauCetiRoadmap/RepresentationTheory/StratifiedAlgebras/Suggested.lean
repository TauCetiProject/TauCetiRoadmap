module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.Logic.Relation
public import Mathlib.CategoryTheory.Filtration.Basic
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.CategoryTheory.Simple
public import TauCeti.Algebra.Module.ProjectiveCover.Basic
public import Mathlib.CategoryTheory.Abelian.SerreClass.Localization
public import Mathlib.CategoryTheory.Abelian.SerreClass.Bousfield

/-!
# Stratified algebras: selected interface prototypes

**This file is not the roadmap and is not exhaustive.** `README.md` is definitive.
These are selected target signatures, not an implementation; `sorry` is allowed for proofs.
The trace and relation closure are definitions. The two kernel criteria and closure bound are admitted.
Finite flags and labeled prestandard/quasihereditary structures below have concrete
definitions on native filtrations, covers and trace quotients.

The two support relations in `essentialLE` are filled by composition-factor supports of
standards and proper costandards at S4.1. They are explicit mathematical inputs to the
order-theoretic lemma, not a replacement for the definition of a stratified algebra.
-/

public section

set_option autoImplicit false

namespace TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras

open CategoryTheory

universe u v

section SerreSupport

open CategoryTheory.Limits

variable {C D : Type u} [Category.{v} C] [Category.{v} D] [Abelian C] [Abelian D]

/-- S0.4 consumes the native localization theorem after constructing a concrete
adjoint and proving it fully faithful. The theorem does not supply that adjoint. -/
example (G : D ⥤ C) [PreservesFiniteLimits G] [PreservesFiniteColimits G]
    {F : C ⥤ D} (adj : G ⊣ F) [F.Full] [F.Faithful] :
    G.IsLocalization G.kernel.isoModSerre :=
  Abelian.isLocalization_isoModSerre_kernel_of_leftAdjoint adj

end SerreSupport

section FiniteFlags

open Limits

variable {C : Type u} [Category.{v} C] [Abelian C]

/-- One successive inclusion in a native finite filtration. -/
def flagStep {M : C} {n : ℕ} (F : Filtration M (Fin (n + 1))) (i : Fin n) :=
  F.diagram.map (homOfLE (show i.castSucc ≤ i.succ from Nat.le_succ i.val))

/-- S0.3: a finite flag with factors satisfying an explicitly supplied object property. -/
structure FiniteFlag (Q : ObjectProperty C) (M : C) where
  length : ℕ
  filtration : Filtration M (Fin (length + 1))
  bottom : IsZero (filtration.obj 0)
  top : IsIso (filtration.ι.app (Fin.last length))
  factor (i : Fin length) : Q (cokernel (flagStep filtration i))

def hasFiniteFlag (Q : ObjectProperty C) : ObjectProperty C :=
  fun M => Nonempty (FiniteFlag Q M)

end FiniteFlags

section Traces

variable {A : Type u} [Ring A]

/-- The trace of `U` in `M` over an arbitrary ring. -/
noncomputable def moduleTrace (U M : ModuleCat.{v} A) : Submodule A M :=
  ⨆ f : U →ₗ[A] M, LinearMap.range f

/-- A map kills the trace exactly when it kills every map from the source family. -/
theorem moduleTrace_le_ker_iff (U M N : ModuleCat.{v} A) (g : M →ₗ[A] N) :
    moduleTrace U M ≤ LinearMap.ker g ↔ ∀ f : U →ₗ[A] M, g.comp f = 0 := by
  sorry

variable {I : Type v} [Preorder I]

/-- The excluded-projective trace used in the definition of a standard module. -/
noncomputable def standardKernel (P : I → ModuleCat.{v} A) (i : I) : Submodule A (P i) :=
  ⨆ (j : I) (_ : ¬j ≤ i), moduleTrace (P j) (P i)

/-- This quotient is meaningful for any family; the roadmap supplies its projective covers. -/
noncomputable def standardQuotient (P : I → ModuleCat.{v} A) (i : I) : ModuleCat.{v} A :=
  ModuleCat.of A ((P i) ⧸ standardKernel P i)

/-- The factorization criterion before applying the quotient's native universal property. -/
theorem standardKernel_le_ker_iff (P : I → ModuleCat.{v} A) (i : I)
    (N : ModuleCat.{v} A) (g : P i →ₗ[A] N) :
    standardKernel P i ≤ LinearMap.ker g ↔
      ∀ j, ¬j ≤ i → ∀ f : P j →ₗ[A] P i, g.comp f = 0 := by
  sorry

end Traces

section Stratifications

variable {A : Type u} [Ring A] {I : Type u} [Fintype I] [Preorder I]

/-- The chosen simple labels and their native projective covers. -/
structure LabelledCovers (I : Type u) [Fintype I] where
  L : I → ModuleCat.{u} A
  P : I → ModuleCat.{u} A
  simple (i : I) : Simple (L i)
  complete (M : ModuleCat.{u} A) [Simple M] : ∃ i, Nonempty (M ≅ L i)
  distinct (i j : I) : Nonempty (L i ≅ L j) → i = j
  projection (i : I) : P i ⟶ L i
  cover (i : I) : TauCeti.IsProjectiveCover (projection i).hom

/-- S1.2: the strict relation is the strict relation of the preorder. -/
def IsPrestandardlyStratified (D : LabelledCovers (A := A) (I := I)) : Prop :=
  ∀ i, hasFiniteFlag
    (fun M => ∃ j, i < j ∧ Nonempty (M ≅ standardQuotient D.P j))
    (ModuleCat.of A (standardKernel D.P i))

/-- S2.2's division-endomorphism condition, without assuming splitness. -/
def HasDivisionStandardEnds (D : LabelledCovers (A := A) (I := I)) : Prop :=
  ∀ i, (¬ Limits.IsZero (standardQuotient D.P i)) ∧
    ∀ f : standardQuotient D.P i ⟶ standardQuotient D.P i, f ≠ 0 → IsIso f

end Stratifications

section Quasiheredity

variable {A : Type u} [Ring A] {I : Type u} [Fintype I] [PartialOrder I]

def IsQuasihereditary
    (D : LabelledCovers (A := A) (I := I)) : Prop :=
  IsPrestandardlyStratified D ∧ HasDivisionStandardEnds D

end Quasiheredity

section EssentialOrder

variable {I : Type u}

/-- Reflexive transitive closure of standard and proper-costandard support relations. -/
def essentialLE (standardSupport properCostandardSupport : I → I → Prop) : I → I → Prop :=
  Relation.ReflTransGen (fun i j => standardSupport i j ∨ properCostandardSupport i j)

/-- S4.1: support relations bounded by a presenting order remain bounded after closure. -/
theorem essentialLE_le [PartialOrder I]
    (standardSupport properCostandardSupport : I → I → Prop)
    (hΔ : ∀ i j, standardSupport i j → i ≤ j)
    (hNabla : ∀ i j, properCostandardSupport i j → i ≤ j)
    {i j : I} (h : essentialLE standardSupport properCostandardSupport i j) : i ≤ j := by
  sorry

/-- S4.1: antisymmetry comes from the presenting order, not from an extra axiom. -/
theorem essentialLE_antisymm [PartialOrder I]
    (standardSupport properCostandardSupport : I → I → Prop)
    (hΔ : ∀ i j, standardSupport i j → i ≤ j)
    (hNabla : ∀ i j, properCostandardSupport i j → i ≤ j)
    {i j : I} (hij : essentialLE standardSupport properCostandardSupport i j)
    (hji : essentialLE standardSupport properCostandardSupport j i) : i = j := by
  exact le_antisymm (essentialLE_le _ _ hΔ hNabla hij) (essentialLE_le _ _ hΔ hNabla hji)

end EssentialOrder

end TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras
