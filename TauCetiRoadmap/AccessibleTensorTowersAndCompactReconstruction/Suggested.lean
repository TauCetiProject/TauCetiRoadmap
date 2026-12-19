import Mathlib

/-!
# Accessible tensor towers: suggested matrix interfaces

These are suggested forms, not an exhaustive checklist. `README.md` is the specification.
The accessible algebras, corners, exact realization, finite core and compact
reconstruction are required there; these matrix signatures do not replace them.
Both statements are admitted targets, not completed proofs or verified elaborations.
-/

namespace TauCetiRoadmap.AccessibleTensorTowersAndCompactReconstruction

/-- README §1.2: the ordinary partial trace recovers the first tensor factor.
The denominator is the ordinary trace of the auxiliary matrix, not a categorical trace. -/
theorem partial_trace_recovers_factor
    {I J : Type*} [Fintype I] [Fintype J]
    (U : Matrix I I ℂ) (P : Matrix J J ℂ)
    (hP : Matrix.trace P ≠ 0) (i k : I) :
    (∑ j : J, Matrix.kronecker U P (i, j) (k, j)) / Matrix.trace P = U i k := by
  sorry

/-- README §1.2: a nonzero auxiliary idempotent has positive ordinary integer trace.
Self-adjointness is not required. -/
theorem nonzero_idempotent_trace
    {J : Type*} [Fintype J] [DecidableEq J]
    (P : Matrix J J ℂ) (hidem : P * P = P) (hne : P ≠ 0) :
    ∃ r : ℕ, 0 < r ∧ Matrix.trace P = (r : ℂ) := by
  sorry

end TauCetiRoadmap.AccessibleTensorTowersAndCompactReconstruction
