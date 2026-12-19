module

import Mathlib

/-!
# CS5 computation: suggested native signatures

The roadmap is README.md; this file is not the roadmap. These suggested
signatures are aids, not an exhaustive checklist, and README.md is definitive.
The three native algebraic/finite controls below have admitted proofs. They
do not implement the modular functor, compiler or fault-tolerance theorem.
-/

namespace TauCetiRoadmap.TopologicalQuantumComputationAndBraidUniversality

/-- README 0.2: count admissible level-3 fusion paths with endpoint a. -/
def fusionPathCount : ℕ → ℕ → ℕ
  | 0, a => if a = 0 then 1 else 0
  | n + 1, a => if a < 4 then
      (if a = 0 then 0 else fusionPathCount n (a - 1)) +
      (if a + 1 < 4 then fusionPathCount n (a + 1) else 0)
    else 0

/-- The dimensions are those of the actual admissible quotient. -/
theorem computational_sector_dimensions :
    fusionPathCount 3 1 = 2 ∧ fusionPathCount 3 3 = 1 ∧
    fusionPathCount 6 0 = 5 ∧ fusionPathCount 6 2 = 8 := by
  sorry

section Channels

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- README 2.2: unitary conjugation before any numerical norm adapter. -/
def conjugation (U X : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  U * X * U.conjTranspose

/-- A unit scalar on the entire operator does not change its channel.
Separate sector phases require the environment factorization in README. -/
theorem conjugation_unit_scalar (z : ℂ) (hz : z * star z = 1)
    (U X : Matrix ι ι ℂ) :
    conjugation (z • U) X = conjugation U X := by
  sorry

end Channels

end TauCetiRoadmap.TopologicalQuantumComputationAndBraidUniversality
