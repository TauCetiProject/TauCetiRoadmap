import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Accessible tensor towers: suggested matrix interfaces

`README.md` is the specification.
The accessible algebras, corners, exact realization, finite core and compact
reconstruction are required there; these matrix signatures do not replace them.

None of the headline theorems can be stated at the pins, and the two statements below
are sanity checks of README §1.2, not prototypes of a headline:

* §7.1 (a localization of the braid representations of `X` makes `⟨X⟩` weakly integral, and
  for simple `X` localization is equivalent to `FPdim X ^ 2 ∈ ℤ`) has no carrier: Tau Ceti has
  `TauCeti.tensorPow` and `BraidGroup`, but no representation of `BraidGroup n` on a tensor
  power inside a braided category, so neither the image algebra `A n` nor a localization of it
  can be written.
* §6.4 (unitarizability of `⟨X⟩` is equivalent to relative compactness of the braid images)
  needs the same braid representation and, in addition, a unitary fusion category, which the
  pins do not define.
* §7.2 (existence of a unitary localization for simple `X`) needs both of the above.
-/

namespace TauCetiRoadmap.AccessibleTensorTowersAndCompactReconstruction

/-- Sanity check of README §1.2: the ordinary partial trace recovers the first tensor
factor. The denominator is the ordinary trace of the auxiliary matrix, not a categorical
trace. -/
theorem partial_trace_recovers_factor
    {I J : Type*} [Fintype I] [Fintype J]
    (U : Matrix I I ℂ) (P : Matrix J J ℂ)
    (hP : Matrix.trace P ≠ 0) (i k : I) :
    (∑ j : J, Matrix.kronecker U P (i, j) (k, j)) / Matrix.trace P = U i k := by
  sorry

/-- Sanity check of README §1.2: a nonzero auxiliary idempotent has positive ordinary
integer trace. Self-adjointness is not required. This is Mathlib's `LinearMap.IsProj.trace`
with `LinearMap.IsIdempotentElem.trace_eq_zero_iff` transported along `Matrix.toLin'`. -/
theorem nonzero_idempotent_trace
    {J : Type*} [Fintype J] [DecidableEq J]
    (P : Matrix J J ℂ) (hidem : P * P = P) (hne : P ≠ 0) :
    ∃ r : ℕ, 0 < r ∧ Matrix.trace P = (r : ℂ) := by
  sorry

end TauCetiRoadmap.AccessibleTensorTowersAndCompactReconstruction
