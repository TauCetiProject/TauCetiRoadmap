import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Weakly group-theoretical braid images: target signatures

The README is definitive; this file is not an exhaustive checklist.
The declarations below are the auxiliary linear-algebra step of §2.2, not headline targets:
a scalar in the image of a representation whose determinants are `N`-th roots of unity has
order dividing `finrank · N`, so there are finitely many such scalars. The main theorem needs
the crossed fibre product, marked regular-word comparisons and the weakly group-theoretical
witnesses of its suppliers, and is not stated here.
-/

namespace TauCetiRoadmap.WeaklyGroupTheoreticalBraidImages

universe u v w
variable {k : Type u} [Field k]
variable {Γ : Type v} [Group Γ]
variable {V : Type w} [AddCommGroup V] [Module k V]

/-- The scalars `a` such that some element of `Γ` acts on `V` as multiplication by `a`. -/
def scalarImage (ρ : Γ →* (V ≃ₗ[k] V)) : Set k :=
  {a | ∃ g : Γ, ∀ x : V, ρ g x = a • x}

/-- If every determinant of `ρ` is an `N`-th root of unity, every scalar in the image of `ρ` is
a `finrank k V * N`-th root of unity. -/
theorem scalarImage_pow_eq_one [FiniteDimensional k V]
    (ρ : Γ →* (V ≃ₗ[k] V)) (N : ℕ)
    (hdet : ∀ g : Γ, (LinearMap.det (ρ g).toLinearMap) ^ N = 1)
    {a : k} (ha : a ∈ scalarImage ρ) :
    a ^ (Module.finrank k V * N) = 1 := by
  sorry

/-- On a nonzero finite-dimensional space, a representation whose determinants are `N`-th roots
of unity for some `N ≠ 0` contains only finitely many scalars. -/
theorem finite_scalarImage [FiniteDimensional k V] [Nontrivial V]
    (ρ : Γ →* (V ≃ₗ[k] V)) (N : ℕ) (hN : N ≠ 0)
    (hdet : ∀ g : Γ, (LinearMap.det (ρ g).toLinearMap) ^ N = 1) :
    (scalarImage ρ).Finite := by
  sorry

end TauCetiRoadmap.WeaklyGroupTheoreticalBraidImages
