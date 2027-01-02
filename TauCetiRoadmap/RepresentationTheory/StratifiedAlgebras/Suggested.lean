import Mathlib
import TauCeti.Algebra.Homology.Ext.Basic
import TauCeti.Algebra.Module.ProjectiveCover.Basic
import TauCeti.Algebra.Module.ProjectiveCover.Support
import TauCeti.CategoryTheory.Exact.Equivalence
import TauCeti.RepresentationTheory.StratifiedAlgebras.AdaptedOrder.Essential
import TauCeti.RepresentationTheory.StratifiedAlgebras.AdaptedOrder.Minimal
import TauCeti.RepresentationTheory.StratifiedAlgebras.Prestandard.Criterion
import TauCeti.RepresentationTheory.StratifiedAlgebras.ProperCostandard.Standard.Comparison
import TauCeti.RepresentationTheory.StratifiedAlgebras.Quasihereditary.Essential
import TauCeti.RepresentationTheory.StratifiedAlgebras.Standard.Comparison
import TauCeti.RingTheory.GlobalDimension
import TauCeti.RingTheory.Idempotents.Primitive.Basic

/-!
# Stratified algebras and finite highest weight categories

**This file is not the roadmap and is not exhaustive.** The README gives the specification.
The dimension targets are the quasihereditary global dimension bound (S2.3), the two little
finitistic dimension bounds for a standardly stratified algebra (S6.2), the hereditary
characterization by all total orders (S8.3), and existence of an order in global dimension
at most two (S8.4). The trace and relation lemmas are proved checks of the definitions.

BGG reciprocity (S2.3) also needs costandards and their composition and flag multiplicities.
The `EssentialOrders` namespace prototypes S4.5–S4.10 with Tau Ceti's labeled covers and
modules. The generation formulas use admitted lower-set and comparison results. S4.9
checks leastness against the existing adapted preorder and proposes the homological
description and its invariance under exact equivalences. S4.4 retains the given strata.
S4.10 tests when the least presentation of the projective covers is discrete and
distinguishes universal adaptedness from quasiheredity for every partial order.
Ringel duality (S5.1–S5.2) needs the characteristic tilting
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

namespace TauCetiRoadmap.RepresentationTheory.EssentialOrders

open CategoryTheory CategoryTheory.Abelian TauCeti TauCeti.StratifiedAlgebras

universe t u v w z u' v' w'

section Steps

variable {B : Type u} [Category.{v} B] [Abelian B] [HasExt.{t} B]

/-- A directed edge in degrees zero and one. -/
def homExtStep (X Y : B) : Prop :=
  Nontrivial (X ⟶ Y) ∨ Nontrivial (Ext.{t} X Y 1)

/-- The generators depend only on the two isomorphism classes. -/
theorem homExtStep_congr {X Y X' Y' : B} (e : X ≅ X') (f : Y ≅ Y') :
    homExtStep.{t} X Y ↔ homExtStep.{t} X' Y' :=
  or_congr (e.homCongr f).nontrivial_congr (extAddEquivOfIso e f 1).toEquiv.nontrivial_congr

end Steps

variable {A : Type u} [Ring A] {I : Type w} {Λ : Type z}
  {D : LabelledCovers.{u, v} A I} {E : I → ModuleCat.{v} A} {ι : ∀ i, D.L i ⟶ E i}

/-- S4.5 projects support edges before taking paths. The target needs no order. -/
def stratumEssentialLE [LE I] [LT I] (D : LabelledCovers.{u, v} A I)
    (ι : ∀ i, D.L i ⟶ E i) (ρ : I → Λ) : Λ → Λ → Prop :=
  Relation.ReflTransGen (Relation.Map (fun i j ↦
    Nontrivial (D.P i ⟶ standardQuotient D.P j) ∨
    Nontrivial (D.P i ⟶ properCostandard ι j)) ρ ρ)

/-- S4.5 tests an upper bound on the two families over principal lower sets. -/
theorem stratumEssentialLE_le_iff [LE I] [LT I] (ρ : I → Λ) (s : Preorder Λ) :
    stratumEssentialLE D ι ρ ≤ s.le ↔ ∀ j,
      D.supportedOn {i | s.le (ρ i) (ρ j)} (standardQuotient D.P j) ∧
      D.supportedOn {i | s.le (ρ i) (ρ j)} (properCostandard ι j) := by
  sorry

/-- A projected path exists exactly when every lower set containing its end contains its start. -/
theorem projectedPath_iff (ρ : I → Λ) (q : I → I → Prop) (a b : Λ) :
    Relation.ReflTransGen (Relation.Map q ρ ρ) a b ↔
      ∀ S : Set Λ, (∀ i ∉ ρ ⁻¹' S, ∀ j ∈ ρ ⁻¹' S, ¬q i j) → b ∈ S → a ∈ S := by
  constructor
  · intro path S lower
    induction path with
    | refl => exact id
    | tail _ step ih =>
      obtain ⟨i, j, hij, rfl, rfl⟩ := step
      intro hj
      apply ih
      by_contra hi
      exact lower i hi j hj hij
  · intro h
    refine h {c | Relation.ReflTransGen (Relation.Map q ρ ρ) c b} ?_ Relation.ReflTransGen.refl
    intro i hi j hj hij
    exact hi (Relation.ReflTransGen.head ⟨i, j, hij, rfl, rfl⟩ hj)

/-- S4.5 lifts a path on strata by allowing a change of label within each fibre. -/
theorem projectedPath_iff_withinFibres (ρ : I → Λ) (q : I → I → Prop) (i j : I) :
    Relation.ReflTransGen (Relation.Map q ρ ρ) (ρ i) (ρ j) ↔
      Relation.ReflTransGen (fun k l ↦ ρ k = ρ l ∨ q k l) i j := by
  constructor
  · intro h
    suffices ∀ b, Relation.ReflTransGen (Relation.Map q ρ ρ) (ρ i) b →
        ∀ l, ρ l = b → Relation.ReflTransGen (fun x y ↦ ρ x = ρ y ∨ q x y) i l from
      this _ h j rfl
    intro b path
    induction path with
    | refl => exact fun _ hl ↦ .single (.inl hl.symm)
    | tail _ step ih =>
      obtain ⟨x, y, hxy, rfl, rfl⟩ := step
      intro l hl
      exact ((ih x rfl).tail (.inr hxy)).tail (.inl hl.symm)
  · intro h
    induction h with
    | refl => exact .refl
    | tail _ step ih =>
      rcases step with e | hxy
      · rwa [← e]
      · exact ih.tail ⟨_, _, hxy, rfl, rfl⟩

/-- S4.5 reduces equality after projection to testing arbitrary subsets before projection. -/
theorem eqOfLowerSets [LE I] [LT I] (ρ : I → Λ) {q : I → I → Prop}
    (h : ∀ S : Set I, (∀ j ∈ S, D.supportedOn S (standardQuotient D.P j) ∧
      D.supportedOn S (properCostandard ι j)) ↔ ∀ i ∉ S, ∀ j ∈ S, ¬q i j) :
    stratumEssentialLE D ι ρ = Relation.ReflTransGen (Relation.Map q ρ ρ) := by
  funext a b
  apply propext
  rw [stratumEssentialLE, projectedPath_iff, projectedPath_iff]
  refine forall_congr' fun S ↦ imp_congr ?_ Iff.rfl
  refine Iff.trans ?_ (h (ρ ⁻¹' S))
  have hz (i : I) (M : ModuleCat.{v} A) :
      ¬Nontrivial (D.P i ⟶ M) ↔ ∀ f : D.P i ⟶ M, f = 0 := by
    rw [nontrivial_iff_exists_ne (0 : D.P i ⟶ M)]
    simp
  simp only [D.supportedOn_iff, not_or, hz]
  constructor
  · intro lower j hj
    exact ⟨fun i hi ↦ (lower i hi j hj).1, fun i hi ↦ (lower i hi j hj).2⟩
  · intro supports i hi j hj
    exact ⟨(supports j hj).1 i hi, (supports j hj).2 i hi⟩

variable [∀ i, Injective (E i)]

section Generation

variable [Preorder I] [HasExt.{t} (ModuleCat.{v} A)]
  (h : IsPrestandardlyStratified D) (hι : ∀ i, IsEssentialMono (ι i))

include h hι

/-- S4.6 tests incoming arrows between standards with no length bound. -/
theorem standardLowerSet (S : Set I) :
    (∀ j ∈ S, D.supportedOn S (standardQuotient D.P j) ∧
      D.supportedOn S (properCostandard ι j)) ↔
    ∀ i ∉ S, ∀ j ∈ S, ¬homExtStep.{t} (standardQuotient D.P i) (standardQuotient D.P j) := by
  sorry

/-- S4.6 recovers the essential relation from the standards alone. -/
theorem generatedByStandards (ρ : I → Λ) :
    stratumEssentialLE D ι ρ = Relation.ReflTransGen (Relation.Map
      (fun i j ↦ homExtStep.{t} (standardQuotient D.P i) (standardQuotient D.P j)) ρ ρ) :=
  eqOfLowerSets ρ (standardLowerSet h hι)

/-- S4.6 recovers the preorder on labels by adjoining all steps within the fixed strata. -/
theorem essentialPreorder_iff (ρ : I → Λ) (i j : I) :
    stratumEssentialLE D ι ρ (ρ i) (ρ j) ↔ Relation.ReflTransGen
      (fun k l ↦ ρ k = ρ l ∨
        homExtStep.{t} (standardQuotient D.P k) (standardQuotient D.P l)) i j := by
  rw [generatedByStandards h hι, projectedPath_iff_withinFibres]

/-- S4.7 tests outgoing arrows between proper costandards. Only labels in S need finite length. -/
theorem properCostandardLowerSet (S : Set I)
    (hlen : ∀ j ∈ S, IsFiniteLength A (standardQuotient D.P j) ∧
      IsFiniteLength A (properCostandard ι j)) :
    (∀ j ∈ S, D.supportedOn S (standardQuotient D.P j) ∧
      D.supportedOn S (properCostandard ι j)) ↔
    ∀ i ∉ S, ∀ j ∈ S, ¬homExtStep.{t} (properCostandard ι j) (properCostandard ι i) := by
  sorry

/-- S4.7 recovers the same relation by reversing the proper-costandard arrows. -/
theorem generatedByProperCostandards (ρ : I → Λ)
    (hlen : ∀ j, IsFiniteLength A (standardQuotient D.P j) ∧
      IsFiniteLength A (properCostandard ι j)) :
    stratumEssentialLE D ι ρ = Relation.ReflTransGen (Relation.Map
      (fun i j ↦ homExtStep.{t} (properCostandard ι j) (properCostandard ι i)) ρ ρ) :=
  eqOfLowerSets ρ fun S ↦ properCostandardLowerSet h hι S fun j _ ↦ hlen j

end Generation

section Comparison

variable [s : Preorder I] [Preorder Λ] {ρ : I → Λ}

/-- S4.8 only requires stratification and monotonicity for the competing preorder s. -/
theorem leOfSameStandards (hs : IsPrestandardlyStratified D)
    (hι : ∀ i, IsEssentialMono (ι i)) (hρ : Monotone ρ) (r : Preorder I)
    (e : ∀ i, Nonempty ((letI := r.toLE; standardQuotient D.P i) ≅
      (letI := s.toLE; standardQuotient D.P i))) :
    (letI := r; stratumEssentialLE D ι ρ) ≤ (· ≤ ·) := by
  sorry

/-- S4.8 detects support on a quotient by a finite flag of quotients of standards. -/
theorem quotientSupport (hs : IsPrestandardlyStratified D) (hι : ∀ i, IsEssentialMono (ι i))
    {S U : Set I} (hΔ : ∀ k ∈ U, k ∈ S → D.supportedOn S (standardQuotient D.P k))
    {X M : ModuleCat.{v} A}
    (hX : (ExactStructure.abelian _).hasFiniteFlag (standardObjects D.P U) X)
    (π : X ⟶ M) [Epi π] (hh : ∀ i ∉ S, ∀ f : M ⟶ properCostandard ι i, f = 0) :
    D.supportedOn S M := by
  sorry

/-- S4.8 compares equal proper costandards without a module length bound. -/
theorem leOfSameProperCostandards (hs : IsPrestandardlyStratified D)
    (hι : ∀ i, IsEssentialMono (ι i)) (hρ : Monotone ρ) (r : Preorder I)
    (e : ∀ i, Nonempty ((letI := r.toLT; properCostandard ι i) ≅
      (letI := s.toLT; properCostandard ι i))) :
    (letI := r; stratumEssentialLE D ι ρ) ≤ (· ≤ ·) := by
  sorry

end Comparison

section Singletons

variable [PartialOrder I]

/-- S4.8 compares supports for a standardly stratified order without a division hypothesis. -/
theorem singletonRelation (h : IsStandardlyStratified D) (hι : ∀ i, IsEssentialMono (ι i)) :
    stratumEssentialLE D ι id = essentialLE D E := by
  sorry

variable [HasExt.{t} (ModuleCat.{v} A)]

/-- S4.8 specializes to the standards criterion used by Conde and Külshammer in the proof
of Lemma 4.4, including Mazorchuk's quasihereditary case. -/
theorem singletonStandards (h : IsStandardlyStratified D) (hι : ∀ i, IsEssentialMono (ι i)) :
    essentialLE D E = Relation.ReflTransGen
      (fun i j ↦ homExtStep.{t} (standardQuotient D.P i) (standardQuotient D.P j)) := by
  rw [← singletonRelation h hι, generatedByStandards h hι id, Relation.map_id_id]

/-- S4.8 transports the reversed test to ordinary costandards in the quasihereditary case. -/
theorem quasihereditaryCostandards (h : IsQuasihereditary D) (hι : ∀ i, IsEssentialMono (ι i))
    (hlen : ∀ j, IsFiniteLength A (standardQuotient D.P j) ∧ IsFiniteLength A (costandard E j)) :
    essentialLE D E = Relation.ReflTransGen
      (fun i j ↦ homExtStep.{t} (costandard E j) (costandard E i)) := by
  let e := h.2.properCostandardIsoCostandard hι
  have hc := generatedByProperCostandards.{t} h.1 hι id fun j ↦
    ⟨(hlen j).1, (e j).symm.toLinearEquiv.isFiniteLength (hlen j).2⟩
  rw [← singletonRelation h.1 hι, hc, Relation.map_id_id]
  exact congrArg Relation.ReflTransGen (funext fun i ↦ funext fun j ↦
    propext (homExtStep_congr (e j) (e i)))

end Singletons

section CanonicalStrata

/-- S4.9 permits a different partition of the same simple labels. -/
def presents (D : LabelledCovers.{u, v} A I) (r s : Preorder I) : Prop :=
  (letI := s; IsPrestandardlyStratified D) ∧ ∀ i, Nonempty
    ((letI := r; standardQuotient D.P i) ≅ (letI := s; standardQuotient D.P i))

/-- The full class of modules admitting a finite standard flag. -/
abbrev standardFiltered [Preorder I] (D : LabelledCovers.{u, v} A I) :=
  (ExactStructure.abelian _).hasFiniteFlag (standardObjects D.P Set.univ)

/-- On a fixed algebra, equality of the filtered classes determines the labeled standards. -/
theorem presents_iff_filtered (D : LabelledCovers.{u, v} A I) (r s : Preorder I) :
    presents D r s ↔ (letI := s; IsPrestandardlyStratified D) ∧
      (letI := r; standardFiltered D) = (letI := s; standardFiltered D) := by
  have : Std.Refl s.le := ⟨s.le_refl⟩
  let := r
  unfold standardFiltered
  rw [hasFiniteFlag_standardObjects_eq_iff (r := r.toLE) D (ExactStructure.abelian _) s.toLE]
  simp only [presents, Set.mem_univ, forall_const]

/-- A tie persists in every prestandard presentation of these standards. -/
def forcedTie (D : LabelledCovers.{u, v} A I) (r : Preorder I) (i j : I) : Prop :=
  ∀ s : Preorder I, presents D r s → s.le i j ∧ s.le j i

/-- Two paths of nonzero steps, with no condition on their composites. -/
def mutuallyReachable (q : I → I → Prop) (i j : I) : Prop :=
  Relation.ReflTransGen q i j ∧ Relation.ReflTransGen q j i

variable [r : Preorder I]

/-- The existing least adapted preorder is also the least prestandard presentation. -/
theorem leastPresentation (h : IsPrestandardlyStratified D) :
    presents D r (minimalPreorder D) ∧
      ∀ s : Preorder I, presents D r s → (letI := r; minimalPreorder D).le ≤ s.le := by
  have : ∀ i, Module.Finite A (standardKernel D.P i) := h.finite_standardKernel
  have ha := h.isAdapted
  have e : ∀ i, Nonempty (standardQuotient D.P i ≅
      (letI := minimalPreorder D; standardQuotient D.P i)) :=
    fun i ↦ ⟨(ha.standardQuotientMinimalPreorderIso i).symm⟩
  have p := h.of_isAdapted_of_nonempty_iso_standardQuotient (minimalPreorder D)
    ha.isAdapted_minimalPreorder e
  have hl := ha.isLeast_minimalPreorder
  exact ⟨⟨p, e⟩, fun s hs ↦
    hl.2 ⟨s, rfl, IsPrestandardlyStratified.isAdapted (r := s) hs.1, hs.2⟩⟩

/-- The least presentation realizes all forced ties simultaneously. -/
theorem forcedTie_iff_minimal (h : IsPrestandardlyStratified D) (i j : I) :
    forcedTie D r i j ↔ (minimalPreorder D).le i j ∧ (minimalPreorder D).le j i := by
  obtain ⟨hp, hl⟩ := leastPresentation h
  exact ⟨fun p ↦ p _ hp, fun p s hs ↦ ⟨hl s hs i j p.1, hl s hs j i p.2⟩⟩

/-- Hom alone detects the ties of the least preorder. -/
theorem forcedTie_iff_hom (h : IsPrestandardlyStratified D) (i j : I) :
    forcedTie D r i j ↔ mutuallyReachable
      (fun k l ↦ Nontrivial (standardQuotient D.P k ⟶ standardQuotient D.P l)) i j := by
  sorry

section Ext

variable [HasExt.{t} (ModuleCat.{v} A)]

/-- Maps impose weak inequalities and first extensions impose strict ones. -/
theorem presents_iff (h : IsPrestandardlyStratified D) (s : Preorder I) :
    presents D r s ↔ (letI := r
      (∀ i j, Nontrivial (standardQuotient D.P i ⟶ standardQuotient D.P j) → s.le i j) ∧
      ∀ i j, Nontrivial (Ext.{t} (standardQuotient D.P i) (standardQuotient D.P j) 1) →
        s.lt i j) := by
  sorry

/-- The Hom and first-extension presentation needs only projective covers and finite flags. -/
theorem minimalPreorder_eq (h : IsPrestandardlyStratified D) :
    (minimalPreorder D).le = Relation.ReflTransGen
      (fun i j ↦ homExtStep.{t} (standardQuotient D.P i) (standardQuotient D.P j)) := by
  sorry

omit [HasExt (ModuleCat.{v} A)] in
/-- The unprojected support construction computes the least presentation. -/
theorem minimalPreorder_eq_support (h : IsPrestandardlyStratified D)
    (hι : ∀ i, IsEssentialMono (ι i)) :
    (minimalPreorder D).le = stratumEssentialLE D ι id := by
  let := HasExt.standard (ModuleCat.{v} A)
  rw [minimalPreorder_eq h, generatedByStandards h hι id, Relation.map_id_id]

/-- In finite length, first extensions of proper costandards alone detect the same ties. -/
theorem forcedTie_iff_ext (h : IsPrestandardlyStratified D)
    (hι : ∀ i, IsEssentialMono (ι i))
    (hlen : ∀ j, IsFiniteLength A (standardQuotient D.P j) ∧
      IsFiniteLength A (properCostandard ι j)) (i j : I) :
    forcedTie D r i j ↔ mutuallyReachable
      (fun k l ↦ Nontrivial (Ext.{t} (properCostandard ι k) (properCostandard ι l) 1)) i j := by
  sorry

end Ext

/-- The inherited exact structure on the full subcategory of standard-filtered modules. -/
noncomputable abbrev filteredExact (D : LabelledCovers.{u, v} A I) :=
  (ExactStructure.abelian _).fullSubcategory (standardFiltered D)
    ((ExactStructure.abelian _).isExtensionClosed_hasFiniteFlag _)

/-- A standard viewed as an object of this exact category. -/
noncomputable def standardInFlags (D : LabelledCovers.{u, v} A I) (i : I) :
    (standardFiltered D).FullSubcategory :=
  ⟨standardQuotient D.P i, (ExactStructure.abelian _).le_hasFiniteFlag _ _
    (standardObjects_standardQuotient D.P (Set.mem_univ i))⟩

/-- An exact equivalence identifies the standards and transports the least preorder. -/
theorem exactEquiv_relabels {B : Type u'} [Ring B] {J : Type w'} [Preorder J]
    {D' : LabelledCovers.{u', v', w'} B J} (h : IsPrestandardlyStratified D)
    (h' : IsPrestandardlyStratified D') (e : ExactEquiv (filteredExact D) (filteredExact D')) :
    ∃ σ : I ≃ J, (∀ i, Nonempty
      (e.equiv.functor.obj (standardInFlags D i) ≅ standardInFlags D' (σ i))) ∧
      ∀ i j, (minimalPreorder D).le i j ↔ (minimalPreorder D').le (σ i) (σ j) := by
  sorry

end CanonicalStrata

section Discrete

variable (D : LabelledCovers.{u, v} A I)

/-- S4.10. Equality is the least reflexive relation on the labels. -/
theorem forall_isAdapted_iff_bot :
    (∀ s : Preorder I, letI := s; IsAdapted D) ↔
      (letI : PartialOrder I := ⊥; IsAdapted D) := by
  refine ⟨fun h ↦ h (⊥ : PartialOrder I).toPreorder, fun h s ↦ ?_⟩
  exact IsAdapted.mono (r := (⊥ : PartialOrder I).toPreorder) h s
    (fun i j (e : i = j) ↦ e ▸ s.le_refl i)

/-- Quantifying over partial orders already tests all preorders, including those with ties. -/
theorem forall_partialOrder_isAdapted_iff :
    (∀ s : PartialOrder I, letI := s; IsAdapted D) ↔
      ∀ s : Preorder I, letI := s; IsAdapted D :=
  ⟨fun h ↦ (forall_isAdapted_iff_bot D).mpr (h ⊥), fun h s ↦ h s.toPreorder⟩

/-- At the discrete order the support test applies to the whole projective cover. -/
theorem isAdapted_bot_iff_supportedOn :
    (letI : PartialOrder I := ⊥; IsAdapted D) ↔ ∀ i, D.supportedOn {i} (D.P i) := by
  let _ : PartialOrder I := ⊥
  constructor
  · intro h i
    have hs := h.supportedOn_of_maximal (i := i) (𝟙 (D.P i))
      (fun _ _ hik ↦ hik.ne (eq_of_le hik.le))
    exact (standardKernel_le_ker_iff_supportedOn D i (𝟙 (D.P i))).mp
      ((standardKernel_le_ker_iff_supportedOn_range D i (𝟙 (D.P i))).mpr hs)
  · intro h
    refine isAdapted_iff_supportedOn_of_maximal.mpr fun i M f _ ↦ ?_
    rw [← standardKernel_le_ker_iff_supportedOn_range, standardKernel_le_ker_iff]
    intro j hji g
    rw [(D.supportedOn_iff {i} (D.P i)).mp (h i) j hji g, Limits.zero_comp]

/-- For the presentation with all labels tied, test the entire least relation for equality. -/
theorem forall_isAdapted_iff_minimalPreorder_eq [r : Preorder I] (hr : ∀ i j : I, i ≤ j) :
    (∀ s : Preorder I, letI := s; IsAdapted D) ↔ (minimalPreorder D).le = Eq := by
  have ha : IsAdapted D := fun i j hij ↦ absurd (hr i j) hij
  have iso (i : I) : standardQuotient D.P i ≅ D.P i := by
    refine standardQuotientIsoOfKerEq D.P i (𝟙 _) (le_antisymm ?_ ?_)
    · simp
    · exact (standardKernel_le_ker_iff D.P i _).mpr fun j hj ↦ absurd (hr j i) hj
  rw [forall_isAdapted_iff_bot, isAdapted_bot_iff_supportedOn]
  have hle := minimalPreorder_le_iff_forall D (⊥ : PartialOrder I).toPreorder
  constructor
  · intro h
    refine le_antisymm (hle.mpr ⟨fun i ↦ (D.supportedOn {i}).prop_of_iso
      (iso i).symm (h i), ?_⟩) (fun i j (e : i = j) ↦ e ▸ (minimalPreorder D).le_refl i)
    exact fun i j f hf ↦ absurd (hr j i) (not_le_of_gt (ha.higherKernelHeads i j f hf))
  · intro h i
    exact (D.supportedOn {i}).prop_of_iso (iso i) ((hle.mp h.le).1 i)

/-- If equality is adapted, every partial order gives the same standards as equality. -/
theorem isQuasihereditary_iff_bot_of_isAdapted_bot
    (h : letI : PartialOrder I := ⊥; IsAdapted D) (s : PartialOrder I) :
    (letI := s; IsQuasihereditary D) ↔ (letI : PartialOrder I := ⊥; IsQuasihereditary D) := by
  let d : PartialOrder I := ⊥
  have hle : d.le ≤ s.le := fun i j (e : i = j) ↦ e ▸ s.le_refl i
  have hlt : d.lt ≤ s.lt := fun i j hij ↦ absurd (eq_of_le hij.le) hij.ne
  let e := IsAdapted.standardQuotientPreorderRefinementIso (r := d.toPreorder) h
    s.toPreorder hle hlt
  exact ⟨fun hs ↦ IsQuasihereditary.of_isAdapted_of_nonempty_iso_standardQuotient
      (r := s) hs d h (fun i ↦ ⟨e i⟩),
    fun hd ↦ IsQuasihereditary.of_isAdapted_of_nonempty_iso_standardQuotient
      (r := d) hd s ((forall_isAdapted_iff_bot D).mpr h s.toPreorder) (fun i ↦ ⟨(e i).symm⟩)⟩

end Discrete

section ArtinTests

variable (R : Type u) [CommRing R] [art : IsArtinianRing R] [alg : Algebra R A]
  [fin : Module.Finite R A] (D : LabelledCovers.{u, u} A I)

include art alg fin

/-- S4.10. Self-extensions are allowed in the simple extension test. -/
theorem forall_isAdapted_iff_ext [HasExt.{t} (ModuleCat.{u} A)] :
    (∀ s : Preorder I, letI := s; IsAdapted D) ↔
      ∀ i j, i ≠ j → Subsingleton (Ext.{t} (D.L i) (D.L j) 1) := by
  sorry

/-- A block idempotent acts as the identity on precisely one simple class. -/
theorem forall_isAdapted_iff_blocks :
    (∀ s : Preorder I, letI := s; IsAdapted D) ↔
      ∀ e : Subalgebra.center R A, IsPrimitiveIdempotent e →
        ∃! i, ∀ x : D.L i, (e : A) • x = x := by
  sorry

/-- The product may be empty. Each factor is a local Artin algebra over the same base. -/
theorem forall_isAdapted_iff_morita :
    (∀ s : Preorder I, letI := s; IsAdapted D) ↔
      ∃ (n : ℕ) (B : Fin n → Type u) (_ : ∀ i, Ring (B i)) (_ : ∀ i, Algebra R (B i)),
        (∀ i, IsLocalRing (B i)) ∧ (∀ i, Module.Finite R (B i)) ∧
        IsMoritaEquivalent R A (∀ i, B i) := by
  sorry

/-- S4.10. For quasiheredity it suffices to test the discrete partial order. -/
theorem isSemisimpleRing_iff_isQuasihereditary_bot :
    IsSemisimpleRing A ↔ (letI : PartialOrder I := ⊥; IsQuasihereditary D) := by
  sorry

/-- The universal quantifier ranges over all partial orders, including nonadapted ones. -/
theorem isSemisimpleRing_iff_forall_isQuasihereditary :
    IsSemisimpleRing A ↔ ∀ s : PartialOrder I, letI := s; IsQuasihereditary D := by
  rw [isSemisimpleRing_iff_isQuasihereditary_bot R D]
  exact ⟨fun hd s ↦ (isQuasihereditary_iff_bot_of_isAdapted_bot D
    (IsQuasihereditary.isAdapted (r := ⊥) hd) s).mpr hd, fun h ↦ h ⊥⟩

/-- On an algebra admitting one quasihereditary order, universal adaptedness suffices. -/
theorem isSemisimpleRing_iff_forall_isAdapted
    (h : ∃ s : PartialOrder I, letI := s; IsQuasihereditary D) :
    IsSemisimpleRing A ↔ ∀ s : Preorder I, letI := s; IsAdapted D := by
  obtain ⟨s, hs⟩ := h
  rw [isSemisimpleRing_iff_isQuasihereditary_bot R D, forall_isAdapted_iff_bot]
  exact ⟨IsQuasihereditary.isAdapted (r := ⊥),
    fun hd ↦ (isQuasihereditary_iff_bot_of_isAdapted_bot D hd s).mp hs⟩

end ArtinTests

end TauCetiRoadmap.RepresentationTheory.EssentialOrders
