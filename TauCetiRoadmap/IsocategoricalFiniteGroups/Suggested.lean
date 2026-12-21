import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.RepresentationTheory.FDRep
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.Subgroup.Simple
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.Group.Equiv.TypeTags
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Data.ZMod.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic

/-!
# Isocategorical finite groups: native acceptance carriers

These are suggested forms, never an exhaustive checklist of the roadmap.
The definitive specification is `README.md`. This file records the part of
the headline interface on pinned Mathlib and Tau Ceti: finite group
representation categories and monoidal equivalences between them.

The Etingof–Gelaki classification additionally needs normalized Drinfeld
twists of group algebras, their minimal triangular support, the transgression
`H²(A^∨, kˣ)^K → H²(K, A)`, and the resulting extension group `G_b`. Those
assembled carriers are absent at the pins and remain roadmap targets; this
file does not replace them by an arbitrary relation on groups.
Sections 4.2–4.3 also need the assembled twisted-Hopf and categorical-isomorphism
carriers, the quantified Hopf-isomorphism factorization and the strong-rigidity
comparison of triangular structures; those headlines remain roadmap targets.

The consequence contracts below are statable without those assembled
carriers. Their `sorry` bodies are explicit roadmap obligations.
The natural symplectic matrix action and its finite semidirect-product carrier
are constructed below. Elaboration of the admitted consequence contracts does
not establish the classification or nonrigidity proofs.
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



open scoped Matrix

/-- The additive symplectic space in standard matrix coordinates, with multiplicative notation
for its translation group. -/
abbrev SymplecticTranslations (n : ℕ) := Multiplicative (Fin (n + n) → ZMod 2)

/-- The natural action of the symplectic matrix group on translations, using the given matrix
rather than an arbitrary action on an abstract group. -/
def symplecticTranslationAction (n : ℕ) :
    TauCeti.GLSymplecticFin n (ZMod 2) →* MulAut (SymplecticTranslations n) where
  toFun g :=
    (Matrix.GeneralLinearGroup.toLin
      (g : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2))).toLinearEquiv.toAddEquiv.toMultiplicative
  map_one' := by
    ext v : 1
    change Multiplicative.ofAdd
      ((Matrix.GeneralLinearGroup.toLin
        (1 : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2))).toLinearEquiv
        (Multiplicative.toAdd v)) = v
    rw [map_one]
    rfl
  map_mul' g h := by
    ext v : 1
    change Multiplicative.ofAdd
      ((Matrix.GeneralLinearGroup.toLin
        ((g : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2)) *
          (h : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2)))).toLinearEquiv
        (Multiplicative.toAdd v)) =
      Multiplicative.ofAdd
        ((Matrix.GeneralLinearGroup.toLin
          (g : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2))).toLinearEquiv
          ((Matrix.GeneralLinearGroup.toLin
            (h : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2))).toLinearEquiv
            (Multiplicative.toAdd v)))
    rw [map_mul]
    rfl

/-- The natural action is matrix multiplication on the underlying vector. -/
@[simp]
theorem symplecticTranslationAction_apply (n : ℕ)
    (g : TauCeti.GLSymplecticFin n (ZMod 2)) (v : SymplecticTranslations n) :
    Multiplicative.toAdd (symplecticTranslationAction n g v) =
      (g : Matrix.GeneralLinearGroup (Fin (n + n)) (ZMod 2)) *ᵥ Multiplicative.toAdd v := by
  exact Matrix.GeneralLinearGroup.toLin_apply _ _

/-- The specific split affine symplectic group, with its natural translation action.
The nonsplit affine pseudosymplectic modification is a separate roadmap target. -/
abbrev AffineSymplectic (n : ℕ) :=
  SemidirectProduct (SymplecticTranslations n)
    (TauCeti.GLSymplecticFin n (ZMod 2)) (symplecticTranslationAction n)

/-- Finiteness follows from the finite translation and matrix groups via the product bijection. -/
noncomputable instance affineSymplecticFintype (n : ℕ) : Fintype (AffineSymplectic n) := by
  letI : Fintype (TauCeti.GLSymplecticFin n (ZMod 2)) := Fintype.ofFinite _
  exact Fintype.ofEquiv
    (SymplecticTranslations n × TauCeti.GLSymplecticFin n (ZMod 2))
    SemidirectProduct.equivProd.symm


/-- Headline contract for the explicit family: the natural affine symplectic group is not
categorically rigid over ℂ for n ≥ 3. Etingof–Gelaki, arXiv:math/0007196v1,
Theorem 1.2; its affine pseudosymplectic modification remains a classification target. -/
theorem affineSymplectic_nonrigid (n : ℕ) (hn : 3 ≤ n) :
    ¬ CategoricallyRigid ℂ (AffineSymplectic n) := by
  sorry

/-- Consequence/sanity check: the explicit family gives a finite nonrigid group over ℂ.
Etingof–Gelaki, arXiv v1, Theorem 1.2; the specific family is
`affineSymplectic_nonrigid` and README §3. -/
theorem exists_nonrigid : ∃ (G : Type) (_ : Group G) (_ : Fintype G),
    ¬ CategoricallyRigid ℂ G := by
  exact ⟨AffineSymplectic 3, inferInstance, inferInstance,
    affineSymplectic_nonrigid 3 (by decide)⟩

/-- Headline contract: prime-to-order isocategoricality agrees with the
characteristic-zero case. Etingof–Gelaki, arXiv v1, Theorem 3.10. -/
theorem prime_to_char (k : Type) [Field k] [IsAlgClosed k]
    (p : ℕ) [Fact p.Prime] [CharP k p]
    (G H : Type v) [Group G] [Fintype G] [Group H] [Fintype H]
    (hG : ¬ p ∣ Fintype.card G) (hH : ¬ p ∣ Fintype.card H) :
    Isocategorical k G H ↔ Isocategorical ℂ G H := by
  sorry

end TauCetiRoadmap.IsocategoricalFiniteGroups
