import Mathlib

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.
The prototype tests actual central blocks and normalized Fourier coefficients.
Coherent bi-Galois objects and their Hopf reconstruction are construction targets.
-/

namespace TauCetiRoadmap.HopfBiGaloisFoldings

/-- A central block in the function algebra; multiplication is pointwise. -/
def blockIdempotent {K k : Type*} [DecidableEq K] [Zero k] [One k]
    (t : K) : K → k := fun u ↦ if u = t then 1 else 0

/-- Distinct algebra blocks multiply to zero, rather than to their group product. -/
theorem blockIdempotent_mul_of_ne {K k : Type*} [DecidableEq K] [Semiring k]
    (t u : K) (h : t ≠ u) :
    blockIdempotent (k := k) t * blockIdempotent u = 0 := by
  sorry

/-- Complex specialization of the algebraic Fourier idempotent in §0.3. -/
noncomputable def fourierIdempotent {SigmaGroup : Type*} [CommGroup SigmaGroup] [Fintype SigmaGroup]
    (t : SigmaGroup →* ℂˣ) : MonoidAlgebra ℂ SigmaGroup := by
  classical
  exact (Fintype.card SigmaGroup : ℂ)⁻¹ •
    ∑ p : SigmaGroup, MonoidAlgebra.single p ((t p : ℂ)⁻¹)

/-- The inverse character and cardinality normalization give an idempotent. -/
theorem fourierIdempotent_mul_self {SigmaGroup : Type*} [CommGroup SigmaGroup] [Fintype SigmaGroup]
    (t : SigmaGroup →* ℂˣ) :
    fourierIdempotent t * fourierIdempotent t = fourierIdempotent t := by
  sorry

end TauCetiRoadmap.HopfBiGaloisFoldings
