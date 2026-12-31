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

All four `sorry` statements are unproved targets. The ordinary-lift target
uses actual modular-group subgroups and matrix representations. The other
three concern an actual modular category over an algebraically closed
characteristic-zero field, its spherical trace, forward twist and uniform
higher indicators, with scalar lifts of those same categorical generators.
Generalized indicators, the canonical-center action and their comparisons
remain proof inputs to construct.

The cyclotomic target supplies a primitive-root witness and entry membership
in the actual embedded field `IntermediateField.adjoin ℚ {ζ}`. The Galois
target uses automorphisms of that field and entry lifts of every group
element, preserving the categorical simple-label basis. Its signed matrix
has row i and column π(i), and its square action composes the automorphism.
It does not replace these data by an automorphism of the whole scalar field.

The README also specifies DLN Theorem II(iv): for σₐ(ζₙ) = ζₙᵃ and
ab ≡ 1 mod n, prove G_(σₐ) = tᵃ s tᵇ s tᵃ s⁻¹, including independence
of the representative b and the comparison in the finite quotient.
The generic normal-congruence level comparison is supplied by the pinned
Wohlfahrt and StrictLevel theorems; it is not a new target here.

The README's Layer 6 (conjugate modular data, the dimension signature and
the central charge of a Galois conjugate) is not stated here: its statements
are about the conjugate category of PivotalSpherical §12.1, which neither the
pinned Mathlib nor the pinned Tau Ceti provides, and this file does not import
another roadmap's module.

-/

open CategoryTheory CategoryTheory.Limits MonoidalCategory TauCeti
open CongruenceSubgroup
open scoped MatrixGroups

universe v u uₖ

namespace TauCetiRoadmap.ModularCategoryCongruenceAndGalois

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
  [Simple (𝟙_ C)] [Fintype (SimpleClasses C)]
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
own translation order. N and hN are retained for uniformity with the
exact-level interface; the conclusion uses the lift's own translation order.
This uses an actual subfield of k, not a chosen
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

/-- DLN Theorem II(iii): the embedded cyclotomic Galois action of every
actual categorical lift is a signed permutation, and its square acts by
conjugation on every group element in the same simple-class basis.
N and hN are retained for uniformity with the exact-level interface;
they do not add an N-dependent clause to this conclusion. -/
theorem categorical_lift_galois
    (hmodular : (sMatrixDLN k C).det ≠ 0)
    (N : ℕ+) (hN : IsUniformFSExponent k C N)
    (ρ : SL(2, ℤ) →* GL (SimpleClasses C) k)
    (hliftS : ∃ a : kˣ,
      (ρ ModularGroup.S : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (a : k) • sMatrixDLN k C)
    (hliftT : ∃ b : kˣ,
      (ρ ModularGroup.T : Matrix (SimpleClasses C) (SimpleClasses C) k) =
        (b : k) • thetaMatrix k C)
    (ζ : k) (hζ : IsPrimitiveRoot ζ (orderOf (ρ ModularGroup.T)))
    (R : SL(2, ℤ) → Matrix (SimpleClasses C) (SimpleClasses C)
      (IntermediateField.adjoin ℚ ({ζ} : Set k)))
    (hR : ∀ γ, (R γ).map (algebraMap _ k) =
      (ρ γ : Matrix (SimpleClasses C) (SimpleClasses C) k))
    (σ : IntermediateField.adjoin ℚ ({ζ} : Set k) ≃ₐ[ℚ]
      IntermediateField.adjoin ℚ ({ζ} : Set k)) :
    ∃ (π : Equiv.Perm (SimpleClasses C)) (ε : SimpleClasses C → ℤˣ),
      let G : Matrix (SimpleClasses C) (SimpleClasses C)
          (IntermediateField.adjoin ℚ ({ζ} : Set k)) := fun i j =>
        if π i = j then ((ε i : ℤ) : IntermediateField.adjoin ℚ ({ζ} : Set k)) else 0
      (R ModularGroup.S).map σ = G * R ModularGroup.S ∧
        ∀ γ, (R γ).map (fun x => σ (σ x)) = G * R γ * G⁻¹ := by
  sorry

end Categorical

end TauCetiRoadmap.ModularCategoryCongruenceAndGalois
