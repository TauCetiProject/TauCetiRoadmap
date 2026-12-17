import Mathlib.CategoryTheory.EpiMono
import Mathlib.GroupTheory.Sylow
import TauCeti.RepresentationTheory.Induction.FiniteDimensional.Basic

/-!
# Modular representation semisimplification: native acceptance carriers

The definitive specification is `README.md`.  The pinned libraries already
provide finite-dimensional induction and restriction.  This file records the
literal retract-of-an-induced-module definition of relative projectivity, its
minimal-subgroup vertex predicate, and restriction to a Sylow normalizer.

Green correspondence and the induced equivalence of semisimplifications are
roadmap targets.  They are not replaced by opaque predicates here.
-/

namespace TauCetiRoadmap.ModularRepresentationSemisimplification

open CategoryTheory

universe u v

variable {k : Type u} {G : Type v} [Field k] [Group G]

/-- A finite-dimensional `G`-representation is relatively `S`-projective
when it is a retract of a representation induced from `S`.  This is the
native categorical form of Etingof--Ostrik Definition 4.4. -/
def IsRelativelyProjective (S : Subgroup G) [S.FiniteIndex]
    (M : FDRep k G) : Prop :=
  ∃ V : FDRep k S, ∃ i : M ⟶ TauCeti.indFDRep V, Nonempty (SplitMono i)

theorem IsRelativelyProjective.of_iso {S : Subgroup G} [S.FiniteIndex]
    {M M' : FDRep k G} (hM : IsRelativelyProjective S M) (e : M' ≅ M) :
    IsRelativelyProjective S M' := by
  obtain ⟨V, i, ⟨s⟩⟩ := hM
  refine ⟨V, e.hom ≫ i, ⟨{ retraction := s.retraction ≫ e.inv, id := ?_ }⟩⟩
  simp

/-- A vertex is an inclusion-minimal subgroup relative to which the module
is projective.  Conjugacy and the theorem that vertices are p-groups are
mathematical targets, not fields of this definition. -/
def IsVertex [Finite G] (M : FDRep k G) (P : Subgroup G) : Prop :=
  IsRelativelyProjective P M ∧
    ∀ Q : Subgroup G, IsRelativelyProjective Q M → Q ≤ P → P ≤ Q

/-- The native restriction functor from `G` to the normalizer of a chosen
Sylow subgroup.  The assertion that it descends to, and is an equivalence on,
semisimplifications is Etingof--Ostrik Proposition 4.1 and Theorem 4.2. -/
noncomputable def sylowNormalizerRestriction {p : ℕ} (P : Sylow p G) :
    FDRep k G ⥤ FDRep k (Subgroup.normalizer (P : Set G)) :=
  Action.res (FGModuleCat k) (Subgroup.normalizer (P : Set G)).subtype

end TauCetiRoadmap.ModularRepresentationSemisimplification
