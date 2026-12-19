import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Suggested scalar-kernel interface

The README is definitive; this file is not an exhaustive checklist.
This is the ordinary Hom-space scalar bound used in section 2.2, with
actual linear equivalences and determinants. The main theorem needs the
crossed fibre product, marked regular-word comparisons and the native
weakly group-theoretical witnesses of its suppliers; these carriers are
not replaced by an unconstrained `Prop` field.

The author has not run Lean on this head.
Prepared aided by Muse Spark and Codex.
-/

namespace TauCetiRoadmap.WeaklyGroupTheoreticalBraidImages

universe u v w
variable {k : Type u} [Field k]
variable {Γ : Type v} [Group Γ]
variable {V : Type w} [AddCommGroup V] [Module k V]

def scalarImage (ρ : Γ →* (V ≃ₗ[k] V)) : Set k :=
  {a | ∃ g : Γ, ∀ x : V, ρ g x = a • x}

theorem scalarImage_pow_eq_one [FiniteDimensional k V] [Nontrivial V]
    (ρ : Γ →* (V ≃ₗ[k] V)) (N : ℕ) (hN : N ≠ 0)
    (hdet : ∀ g : Γ, (LinearMap.det (ρ g).toLinearMap) ^ N = 1)
    {a : k} (ha : a ∈ scalarImage ρ) :
    a ^ (Module.finrank k V * N) = 1 := by
  sorry

theorem finite_scalarImage [FiniteDimensional k V] [Nontrivial V]
    (ρ : Γ →* (V ≃ₗ[k] V)) (N : ℕ) (hN : N ≠ 0)
    (hdet : ∀ g : Γ, (LinearMap.det (ρ g).toLinearMap) ^ N = 1) :
    (scalarImage ρ).Finite := by
  sorry

end TauCetiRoadmap.WeaklyGroupTheoreticalBraidImages
