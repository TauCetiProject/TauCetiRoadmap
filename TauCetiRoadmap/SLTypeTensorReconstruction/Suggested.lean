import Mathlib

/-!
# SL_N reconstruction: suggested algebraic interfaces

These are suggested forms, not an exhaustive checklist. `README.md` is the specification.
The full Hecke, determinant, mixed-Hom and tensor-equivalence constructions are
required there. These admitted signatures isolate the source convention comparison;
they do not assert a completed or elaborated reconstruction theorem.
-/

namespace TauCetiRoadmap.SLTypeTensorReconstruction

/-- README §§1.2, 4.1: the source inverse generator has the opposite quadratic sign. -/
theorem inverse_generator_quadratic
    {A : Type*} [Ring A] [Algebra ℂ A]
    (q : ℂˣ) (T : Aˣ)
    (hT : (T : A) ^ 2 =
      ((q : ℂ) - ((q⁻¹ : ℂˣ) : ℂ)) • (T : A) + 1) :
    ((q : ℂ) • ((T⁻¹ : Aˣ) : A)) ^ 2 =
      (1 - (q : ℂ) ^ 2) • ((q : ℂ) • ((T⁻¹ : Aˣ) : A)) +
      (q : ℂ) ^ 2 • (1 : A) := by
  sorry

/-- README §2.2: the determinant phase relation retains the deformation factor. -/
theorem normalized_determinant_phase
    (N : ℕ) (q δ : ℂ) (hq : q ≠ 0)
    (hδ : δ ^ N = q ^ (N * (N - 1))) :
    (δ / q ^ (N - 1)) ^ N = 1 := by
  sorry

end TauCetiRoadmap.SLTypeTensorReconstruction
