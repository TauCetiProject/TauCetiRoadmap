module

public import Mathlib.Data.Matrix.Block

/-!
# Shalika models and standard p-adic L-functions for GL₂ₙ

This file only suggests forms for some statements. The README is the roadmap.

The block multiplication is a sanity check for §0.1 using Mathlib's matrices.
The algebraicity target §0.3 needs the cuspidal automorphic representation,
its finite Shalika model, and its rational cohomology and periods. The
ordinary measure §1.3 needs arithmetic quotient cohomology and the
translated cycle evaluations. The finite-slope theorem §2.4 needs that
cohomology with parahoric distribution coefficients. The family theorem
§2.6 further needs its eigenvariety and signed eigenclass over the weight
affinoid. The README specifies these interfaces and their suppliers.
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
