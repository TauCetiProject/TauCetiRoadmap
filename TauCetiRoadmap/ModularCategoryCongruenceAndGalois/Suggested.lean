import Mathlib
import TauCeti.CategoryTheory.Monoidal.Pivotal.Trace
import TauCeti.CategoryTheory.Monoidal.Pivotal.Spherical
import TauCeti.CategoryTheory.Monoidal.Pivotal.GlobalDim
import TauCeti.CategoryTheory.Monoidal.Pivotal.Character
import TauCeti.CategoryTheory.Monoidal.Pivotal.Balanced
import TauCeti.CategoryTheory.Monoidal.Pivotal.FrobeniusSchur.Basic
import TauCeti.CategoryTheory.Simple.Classes

/-!
# Congruence and Galois laws: statable roadmap targets

These are suggested forms, not an exhaustive checklist. The README remains
the definitive specification of every mathematical target.

All four `sorry` statements are unproved targets. The first two concern
actual modular-group subgroups and ordinary matrix representations. The
third states the categorical level headline over an arbitrary algebraically
closed characteristic-zero field, using the actual spherical trace,
forward twist and uniform higher indicators of the same category. Its
scalar-lift hypotheses identify the actual categorical projective generators;
they do not replace the category by abstract numerical modular data.

The source-level proposal has not been elaborated or compiled. Generalized
indicators, the canonical-center action and their comparisons remain proof
inputs to construct, rather than premises asserting the level conclusion.

The fourth target supplies an actual primitive-root witness and entry
membership in `IntermediateField.adjoin ℚ {ζ}` for the same categorical
lift. These are standard field carriers at the pins, not absent APIs.
The complete Galois headline has not yet been prototyped here. Its precise
construction data are the restricted field-automorphism action on these
entry witnesses, the actual simple-label permutation and sign functions,
and the categorical character comparison establishing their laws. No
automorphism of the whole scalar field or unrelated conjugated matrix
basis is substituted for that construction. Those targets remain in the
README, rather than being removed by this illustrative interface.

-/

open CategoryTheory CategoryTheory.Limits MonoidalCategory TauCeti
open CongruenceSubgroup
open scoped MatrixGroups

universe w v u uₖ

namespace TauCetiRoadmap.ModularCategoryCongruenceAndGalois

/-- DLN Lemma A.1: the exact positive congruence level of a normal subgroup
is the order of the actual translation in the quotient group. -/
theorem level_eq_translation_order
    (H : Subgroup SL(2, ℤ)) [H.Normal] (m : ℕ) (hm : 0 < m)
    (hlevel : Gamma m ≤ H)
    (hminimal : ∀ L, 0 < L → Gamma L ≤ H → m ≤ L) :
    orderOf (QuotientGroup.mk (s := H) ModularGroup.T) = m := by
  sorry

/-- DLN Theorem 2.3: every ordinary lift of a positive-dimensional
projective congruence representation has an exact level dividing 12L. The
projective-kernel premise is the complete positive-level divisibility
criterion, not just finite image or one containment. -/
theorem ordinary_lift_congruence_level
    {k : Type uₖ} [Field k] [IsAlgClosed k] [CharZero k]
    {r : ℕ} [NeZero r] (ρ : SL(2, ℤ) →* GL (Fin r) k)
    (L : ℕ) (hL : 0 < L)
    (hprojective : ∀ M, 0 < M →
      ((∀ γ ∈ Gamma M, ∃ c : kˣ,
        (ρ γ : Matrix (Fin r) (Fin r) k) = (c : k) • 1) ↔ L ∣ M)) :
    ∃ m, L ∣ m ∧ m ∣ 12 * L ∧
      ∀ M, 0 < M → (Gamma M ≤ ρ.ker ↔ m ∣ M) := by
  sorry

section Categorical

variable (k : Type uₖ) [Field k] [IsAlgClosed k] [CharZero k]
variable (C : Type u) [Category.{v} C] [Abelian C] [MonoidalCategory C]
  [MonoidalPreadditive C] [RigidCategory C] [PivotalCategory C]
  [SphericalCategory C] [BraidedCategory C] [Linear k C] [MonoidalLinear k C]
  [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Fintype (SimpleClasses C)]
  [DecidableEq (SimpleClasses C)]

/-- Actual pivotal dimension, read in the endomorphism algebra of the
simple tensor unit. -/
noncomputable def objectDim (X : C) : k :=
  endAlgEquivOfSimple k (𝟙_ C) (End.of (leftDim X))

/-- The DLN Hopf-link matrix: dualize the first simple label before taking
the actual spherical trace of double braiding. -/
noncomputable def sMatrixDLN : Matrix (SimpleClasses C) (SimpleClasses C) k :=
  fun i j => endAlgEquivOfSimple k (𝟙_ C)
    (End.of (leftTrace
      ((β_ (i.repr)ᘁ j.repr).hom ≫ (β_ j.repr (i.repr)ᘁ).hom)))

/-- Forward categorical twist, in the same chosen simple-class basis. -/
noncomputable def thetaMatrix : Matrix (SimpleClasses C) (SimpleClasses C) k :=
  Matrix.diagonal fun i => endAlgEquivOfSimple k i.repr
    (End.of ((balancedOfBraidedPivotal C).twist.hom.app i.repr))

/-- The ordinary uniform FS exponent is the least positive integer at
which every object's actual higher indicator equals its pivotal dimension.
Finite-dimensional Hom spaces exclude the trace's nonfinite fallback. -/
def IsUniformFSExponent (N : ℕ+) : Prop :=
  (∀ X : C, frobeniusSchurIndicator k X N = objectDim k C X) ∧
    ∀ M : ℕ+, (∀ X : C,
      frobeniusSchurIndicator k X M = objectDim k C X) → N ≤ M

/-- DLN Theorem II(i), on an actual modular category, for every ordinary
scalar lift of its projective S and forward-twist generators. Exponent
existence and the matching scalar-lift construction are independent
categorical targets; no arbitrary matrix realization is inferred. -/
theorem categorical_lift_exact_level
    (hmodular : (sMatrixDLN k C).det ≠ 0)
    (N : ℕ+) (hN : IsUniformFSExponent k C N)
    (ρ : SL(2, ℤ) →* GL (SimpleClasses C) k)
    (hliftS : ∃ a : kˣ,
      (ρ ModularGroup.S : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (a : k) • sMatrixDLN k C)
    (hliftT : ∃ b : kˣ,
      (ρ ModularGroup.T : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (b : k) • thetaMatrix k C) :
    let n := orderOf (ρ ModularGroup.T)
    0 < n ∧ (N : ℕ) ∣ n ∧ n ∣ 12 * (N : ℕ) ∧
      ∀ M, 0 < M → (Gamma M ≤ ρ.ker ↔ n ∣ M) := by
  sorry

/-- DLN Theorem II(ii): every entry of every group element of the same
categorical lift lies in the field generated by a primitive root of its
own translation order. This uses an actual subfield of k, not a chosen
abstract field with unspecified entry transport. -/
theorem categorical_lift_cyclotomic_entries
    (hmodular : (sMatrixDLN k C).det ≠ 0)
    (N : ℕ+) (hN : IsUniformFSExponent k C N)
    (ρ : SL(2, ℤ) →* GL (SimpleClasses C) k)
    (hliftS : ∃ a : kˣ,
      (ρ ModularGroup.S : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (a : k) • sMatrixDLN k C)
    (hliftT : ∃ b : kˣ,
      (ρ ModularGroup.T : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (b : k) • thetaMatrix k C) :
    let n := orderOf (ρ ModularGroup.T)
    ∃ ζ : k, IsPrimitiveRoot ζ n ∧
      ∀ (γ : SL(2, ℤ)) (i j : SimpleClasses C),
        (ρ γ : Matrix (SimpleClasses C) (SimpleClasses C) k) i j ∈
          IntermediateField.adjoin ℚ ({ζ} : Set k) := by
  sorry

end Categorical

end TauCetiRoadmap.ModularCategoryCongruenceAndGalois
