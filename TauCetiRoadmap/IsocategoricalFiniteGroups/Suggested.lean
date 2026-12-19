import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.RepresentationTheory.FDRep
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.Subgroup.Simple
import Mathlib.Basic.Complex.Basic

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

The consequence contracts below are statable without those assembled
carriers. Their `sorry` bodies are explicit roadmap obligations.
Elaboration of these statements does not establish the classification proofs.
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

/-- Sanity check: the identity monoidal equivalence proves reflexivity. -/
theorem isocategorical_refl (k : Type u) [Field k]
    (G : Type v) [Group G] [Fintype G] : Isocategorical k G G := by
  exact ⟨CategoryTheory.Equivalence.refl, ⟨inferInstance⟩⟩

/-- Sanity check: the inverse monoidal equivalence proves symmetry. -/
theorem Isocategorical.symm {k : Type u} [Field k]
    {G H : Type v} [Group G] [Fintype G] [Group H] [Fintype H]
    (h : Isocategorical k G H) : Isocategorical k H G := by
  rcases h with ⟨e, ⟨hF⟩⟩
  let : e.functor.Monoidal := hF
  exact ⟨e.symm, ⟨e.inverseMonoidal⟩⟩

/-- Sanity check: composition of monoidal equivalences proves transitivity. -/
theorem Isocategorical.trans {k : Type u} [Field k]
    {G H L : Type v} [Group G] [Fintype G] [Group H] [Fintype H]
    [Group L] [Fintype L]
    (hGH : Isocategorical k G H) (hHL : Isocategorical k H L) :
    Isocategorical k G L := by
  rcases hGH with ⟨e, ⟨hE⟩⟩
  rcases hHL with ⟨f, ⟨hF⟩⟩
  let : e.functor.Monoidal := hE
  let : f.functor.Monoidal := hF
  exact ⟨e.trans f, ⟨inferInstance⟩⟩

/-- A finite group is categorically rigid over `k` if every finite group with
a tensor-equivalent representation category is isomorphic to it. -/
def CategoricallyRigid (k : Type u) [Field k]
    (G : Type v) [Group G] [Fintype G] : Prop :=
  ∀ (H : Type v) [Group H] [Fintype H],
    Isocategorical k G H → Nonempty (G ≃* H)

/-- Headline contract: odd-order groups are categorically rigid.
Etingof–Gelaki, arXiv:math/0007196v1, Corollary 1.4. -/
theorem odd_rigid (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    (G : Type v) [Group G] [Fintype G] (h : Odd (Fintype.card G)) :
    CategoricallyRigid k G := by
  sorry

/-- Headline contract: groups of twice odd order are categorically rigid.
Etingof–Gelaki, arXiv:math/0007196v1, Corollary 1.4. -/
theorem twice_odd_rigid (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    (G : Type v) [Group G] [Fintype G]
    (h : ∃ m : ℕ, Fintype.card G = 2 * (2 * m + 1)) :
    CategoricallyRigid k G := by
  sorry

/-- Headline contract: finite simple groups, including cyclic prime-order
groups, are categorically rigid. Etingof–Gelaki, arXiv v1, Corollary 1.4. -/
theorem simple_rigid (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    (G : Type v) [Group G] [Fintype G] [IsSimpleGroup G] :
    CategoricallyRigid k G := by
  sorry

/-- Headline contract: the dihedral and quaternion groups of order eight
are not isocategorical. Etingof–Gelaki, arXiv v1, Remark 1.5. -/
theorem d8_q8 (k : Type u) [Field k] [IsAlgClosed k] [CharZero k] :
    ¬ Isocategorical k (DihedralGroup 4) (QuaternionGroup 2) := by
  sorry

/-- Headline existence contract: a finite nonrigid group exists over ℂ.
Etingof–Gelaki, arXiv v1, Theorem 1.2; the explicit family remains in README §3. -/
theorem exists_nonrigid : ∃ (G : Type) (_ : Group G) (_ : Fintype G),
    ¬ CategoricallyRigid ℂ G := by
  sorry

/-- Headline contract: prime-to-order isocategoricality agrees with the
characteristic-zero case. Etingof–Gelaki, arXiv v1, Theorem 3.10. -/
theorem prime_to_char (k : Type) [Field k] [IsAlgClosed k]
    (p : ℕ) [Fact p.Prime] [CharP k p]
    (G H : Type v) [Group G] [Fintype G] [Group H] [Fintype H]
    (hG : ¬ p ∣ Fintype.card G) (hH : ¬ p ∣ Fintype.card H) :
    Isocategorical k G H ↔ Isocategorical ℂ G H := by
  sorry

end TauCetiRoadmap.IsocategoricalFiniteGroups
