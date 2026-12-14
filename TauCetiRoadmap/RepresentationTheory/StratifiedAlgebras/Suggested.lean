import Mathlib
import TauCeti.Algebra.Module.ProjectiveCover.Basic
import TauCeti.RingTheory.GlobalDimension

/-!
# Stratified algebras and finite highest weight categories

**This file is not the roadmap and is not exhaustive.** The README gives the specification.
The admitted targets are the quasihereditary global dimension bound (S2.3), the two little
finitistic dimension bounds for a standardly stratified algebra (S6.2), the hereditary
characterization by all total orders (S8.3), and existence of an order in global dimension
at most two (S8.4). The trace and relation lemmas are proved checks of the definitions.

BGG reciprocity (S2.3) also needs costandards and their composition and flag multiplicities.
The algebraic essential order (S4) uses actual standard and proper-costandard composition
supports on the fixed strata. Ringel duality (S5.1–S5.2) needs the characteristic tilting
module and the Hom equivalences on the specified filtered categories. The two-step
construction (S5.3) also needs the inverse filtered equivalence to transport the Ringel
dual's characteristic tilting module. The tensor comparison (S5.4) identifies labeled
standards and tiltings on a product. The formulas in S6.1 use proper-costandard
coresolutions, and S6.3–S6.4 relate the projective dimensions of standards to rejective
chains of projectives. The bounded recollement (S7.3) needs the six functors of a heredity
step. Strict fullness (S7.4) uses the functor on bounded derived categories
induced by the inclusion of the exact category of filtered objects. Recognition in S8.1
needs labeled projective covers with Verma flags in a central-character summand.
The dominance-labelled Schur quasiheredity theorem in S8.2 needs the partition-indexed
Weyl modules and transpose duality supplied through ModularSchurWeyl and ReductiveGroups,
and the comparison of S8.2's constructed projective Weyl flags with `LabelledCovers`.
These Weyl-module interfaces are not yet available at the pin; S8.2 constructs the flags
as part of its proof, rather than assuming them in the theorem.
-/

namespace TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras

open CategoryTheory

universe u v

/- S0.4 applies this localization theorem to the fully faithful adjoint of a Serre quotient. -/
#check Abelian.isLocalization_isoModSerre_kernel_of_leftAdjoint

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

/-- The object property of admitting a finite flag with factors satisfying `Q`. -/
def hasFiniteFlag (Q : ObjectProperty C) : ObjectProperty C :=
  fun M => Nonempty (FiniteFlag Q M)

end FiniteFlags

section Traces

variable {A : Type u} [Ring A]

/-- The trace of `U` in `M` over an arbitrary ring. -/
noncomputable def moduleTrace (U M : ModuleCat.{v} A) : Submodule A M :=
  ⨆ f : U →ₗ[A] M, LinearMap.range f

/-- Trace check: a map kills the trace exactly when it kills every map from the source family. -/
theorem moduleTrace_le_ker_iff (U M N : ModuleCat.{v} A) (g : M →ₗ[A] N) :
    moduleTrace U M ≤ LinearMap.ker g ↔ ∀ f : U →ₗ[A] M, g.comp f = 0 := by
  simp [moduleTrace, iSup_le_iff, LinearMap.range_le_ker_iff]

variable {I : Type v} [Preorder I]

/-- The excluded-projective trace used in the definition of a standard module. -/
noncomputable def standardKernel (P : I → ModuleCat.{v} A) (i : I) : Submodule A (P i) :=
  ⨆ (j : I) (_ : ¬j ≤ i), moduleTrace (P j) (P i)

/-- This quotient is meaningful for any family; the roadmap supplies its projective covers. -/
noncomputable def standardQuotient (P : I → ModuleCat.{v} A) (i : I) : ModuleCat.{v} A :=
  ModuleCat.of A ((P i) ⧸ standardKernel P i)

/-- Standard-kernel check: the factorization criterion before applying the quotient's native universal property. -/
theorem standardKernel_le_ker_iff (P : I → ModuleCat.{v} A) (i : I)
    (N : ModuleCat.{v} A) (g : P i →ₗ[A] N) :
    standardKernel P i ≤ LinearMap.ker g ↔
      ∀ j, ¬j ≤ i → ∀ f : P j →ₗ[A] P i, g.comp f = 0 := by
  simp [standardKernel, iSup_le_iff, moduleTrace_le_ker_iff]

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

/-- A partial order presents a quasihereditary structure if the standard kernels have
strictly higher standard flags and every standard has division endomorphism ring. -/
def IsQuasihereditary
    (D : LabelledCovers (A := A) (I := I)) : Prop :=
  IsPrestandardlyStratified D ∧ HasDivisionStandardEnds D

end Quasiheredity

section FinitisticDimensions

/-- S6.2: a total order giving a left standard stratification bounds the finite projective
dimensions of finitely generated modules on both sides. -/
theorem projectiveDimension_bounds_of_standardlyStratified
    (𝕜 : Type u) [Field 𝕜] {A : Type u} [Ring A] [Algebra 𝕜 A]
    [FiniteDimensional 𝕜 A] [Nontrivial A]
    {I : Type u} [Fintype I] [LinearOrder I] (D : LabelledCovers (A := A) I)
    (h : IsPrestandardlyStratified D) :
    (∀ M : FGModuleCat.{u} A, projectiveDimension M.obj < ⊤ →
      projectiveDimension M.obj ≤ ((2 * Fintype.card I - 2 : ℕ) : WithBot ℕ∞)) ∧
    (∀ M : FGModuleCat.{u} Aᵐᵒᵖ, projectiveDimension M.obj < ⊤ →
      projectiveDimension M.obj ≤ ((2 * Fintype.card I - 2 : ℕ) : WithBot ℕ∞)) := by
  sorry

end FinitisticDimensions

section ArtinAlgebras

variable (K : Type u) [CommRing K] [art : IsArtinianRing K]
variable {A : Type u} [Ring A] [alg : Algebra K A] [fin : Module.Finite K A]

include art alg fin

/-- S2.3: the global dimension bound in terms of the number of simple classes. -/
theorem globalDimension_le_of_isQuasihereditary [Nontrivial A]
    {I : Type u} [Fintype I] [PartialOrder I] (D : LabelledCovers (A := A) I)
    (h : IsQuasihereditary D) :
    TauCeti.globalDimension.{u} A ≤ ((2 * Fintype.card I - 2 : ℕ) : WithBot ℕ∞) := by
  sorry

/-- S8.3: heredity is equivalent to quasiheredity for every total order on fixed simple labels. -/
theorem globalDimension_le_one_iff_forall_linearOrder
    {I : Type u} [Fintype I] (D : LabelledCovers (A := A) I) :
    TauCeti.globalDimension.{u} A ≤ 1 ↔ ∀ (_ : LinearOrder I), IsQuasihereditary D := by
  sorry

/-- S8.4: an Artin algebra of global dimension at most two admits a quasihereditary order. -/
theorem exists_isQuasihereditary_of_globalDimension_le_two
    (h : TauCeti.globalDimension.{u} A ≤ 2) :
    ∃ (I : Type u) (_ : Fintype I) (_ : LinearOrder I) (D : LabelledCovers (A := A) I),
      IsQuasihereditary D := by
  sorry

end ArtinAlgebras

section EssentialOrder

variable {I : Type u}

/-- Reflexive transitive closure of standard and proper-costandard support relations. -/
def essentialLE (standardSupport properCostandardSupport : I → I → Prop) : I → I → Prop :=
  Relation.ReflTransGen (fun i j => standardSupport i j ∨ properCostandardSupport i j)

/-- Closure check for S4.1: support relations bounded by a presenting order remain bounded after closure. -/
theorem essentialLE_le [PartialOrder I]
    (standardSupport properCostandardSupport : I → I → Prop)
    (hΔ : ∀ i j, standardSupport i j → i ≤ j)
    (hNabla : ∀ i j, properCostandardSupport i j → i ≤ j)
    {i j : I} (h : essentialLE standardSupport properCostandardSupport i j) : i ≤ j := by
  induction h with
  | refl => exact le_rfl
  | tail _ step ih => exact ih.trans (step.elim (hΔ _ _) (hNabla _ _))

/-- Closure check for S4.1: antisymmetry comes from the presenting order, not from an extra axiom. -/
theorem essentialLE_antisymm [PartialOrder I]
    (standardSupport properCostandardSupport : I → I → Prop)
    (hΔ : ∀ i j, standardSupport i j → i ≤ j)
    (hNabla : ∀ i j, properCostandardSupport i j → i ≤ j)
    {i j : I} (hij : essentialLE standardSupport properCostandardSupport i j)
    (hji : essentialLE standardSupport properCostandardSupport j i) : i = j := by
  exact le_antisymm (essentialLE_le _ _ hΔ hNabla hij) (essentialLE_le _ _ hΔ hNabla hji)

end EssentialOrder

end TauCetiRoadmap.RepresentationTheory.StratifiedAlgebras
