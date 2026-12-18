module

public import Mathlib.Data.Matrix.Block

/-!
# Shalika models and standard p-adic L-functions for GL₂ₙ

This file only suggests forms for some statements. The README is the roadmap.

The block multiplication in §0.1 uses Mathlib's matrices. The zeta integrals
and interpolation statements use the automorphic and cohomological interfaces
identified in the README.
-/

public section

namespace TauCetiRoadmap.ShalikaModelsAndPadicLFunctions

/-- Multiplication in the repeated-diagonal block form of the Shalika subgroup. -/
theorem shalikaBlock_mul {R ι : Type*} [CommRing R] [Fintype ι]
    (g h b c : Matrix ι ι R) :
    Matrix.fromBlocks g b 0 g * Matrix.fromBlocks h c 0 h =
      Matrix.fromBlocks (g * h) (g * c + b * h) 0 (g * h) := by
  simp [Matrix.fromBlocks_multiply]

end TauCetiRoadmap.ShalikaModelsAndPadicLFunctions
