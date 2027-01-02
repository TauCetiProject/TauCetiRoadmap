module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.ReducedGromovWitten

/-- The contraction and Kodaira–Spencer maps on the obstruction spaces. -/
theorem splitObstruction {V O W : Type*} [AddCommGroup V] [AddCommGroup O] [AddCommGroup W]
    [Module ℂ V] [Module ℂ O] [Module ℂ W]
    (ks : V →ₗ[ℂ] O) (sr : O →ₗ[ℂ] W) (e : V ≃ₗ[ℂ] W)
    (h : sr.comp ks = e.toLinearMap) :
    IsCompl (LinearMap.ker sr) (LinearMap.range ks) := by
  sorry

/-- Virtual dimensions use signed arithmetic, even at genus zero. -/
def reducedDimension (g n pg : ℕ) (canonicalDegree : ℤ) : ℤ :=
  (g : ℤ) - 1 + n - canonicalDegree + pg

theorem k3Dimension (g n : ℕ) : reducedDimension g n 1 0 = (g : ℤ) + n := by
  sorry

end TauCetiRoadmap.ReducedGromovWitten
