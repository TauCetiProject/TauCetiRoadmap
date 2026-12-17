import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.RepresentationTheory.FDRep

/-!
# Isocategorical finite groups: native acceptance carriers

The definitive specification is `README.md`. This file records the part of
the headline interface that is already honest on pinned Mathlib: finite group
representation categories and monoidal equivalences between them.

The Etingof–Gelaki classification additionally needs normalized Drinfeld
twists of group algebras, their minimal triangular support, the transgression
`H²(A^∨, kˣ)^K → H²(K, A)`, and the resulting extension group `G_b`. Those
assembled carriers are absent at the pins and remain roadmap targets; this
file does not replace them by an arbitrary relation on groups.
-/

namespace TauCetiRoadmap.IsocategoricalFiniteGroups

open CategoryTheory

universe u v

/-- Finite groups are isocategorical over `k` when their finite-dimensional
representation categories admit a strong-monoidal equivalence. The inverse
monoidal structure is canonically supplied by
`CategoryTheory.Equivalence.inverseMonoidal`. -/
def Isocategorical (k : Type u) [Field k]
    (G H : Type v) [Group G] [Fintype G] [Group H] [Fintype H] : Prop :=
  ∃ e : FDRep k G ≌ FDRep k H, Nonempty e.functor.Monoidal

theorem isocategorical_refl (k : Type u) [Field k]
    (G : Type v) [Group G] [Fintype G] : Isocategorical k G G := by
  exact ⟨CategoryTheory.Equivalence.refl, ⟨inferInstance⟩⟩

theorem Isocategorical.symm {k : Type u} [Field k]
    {G H : Type v} [Group G] [Fintype G] [Group H] [Fintype H]
    (h : Isocategorical k G H) : Isocategorical k H G := by
  rcases h with ⟨e, ⟨hF⟩⟩
  letI : e.functor.Monoidal := hF
  exact ⟨e.symm, ⟨e.inverseMonoidal⟩⟩

theorem Isocategorical.trans {k : Type u} [Field k]
    {G H L : Type v} [Group G] [Fintype G] [Group H] [Fintype H]
    [Group L] [Fintype L]
    (hGH : Isocategorical k G H) (hHL : Isocategorical k H L) :
    Isocategorical k G L := by
  rcases hGH with ⟨e, ⟨hE⟩⟩
  rcases hHL with ⟨f, ⟨hF⟩⟩
  letI : e.functor.Monoidal := hE
  letI : f.functor.Monoidal := hF
  exact ⟨e.trans f, ⟨inferInstance⟩⟩

/-- A finite group is categorically rigid over `k` if every finite group with
a tensor-equivalent representation category is isomorphic to it. -/
def CategoricallyRigid (k : Type u) [Field k]
    (G : Type v) [Group G] [Fintype G] : Prop :=
  ∀ (H : Type v) [Group H] [Fintype H],
    Isocategorical k G H → Nonempty (G ≃* H)

end TauCetiRoadmap.IsocategoricalFiniteGroups
