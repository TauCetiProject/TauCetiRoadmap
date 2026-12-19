import Mathlib.Algebra.Polynomial.Basic

/-!
# Suggested polynomial G₂ signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.
The graph carriers, bases, pivotal functors and deformation groupoids are
explicit construction targets in the README. Scalar identities do not
replace those targets.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

namespace G2PolynomialRecognitionAndDeformations

variable {R : Type*} [CommRing R]

/-- Section 0.1: polynomial circle coefficient. -/
def circle (x : R) : R := x ^ 5 + x ^ 4 - 5 * x ^ 3 - 4 * x ^ 2 + 6 * x + 3

def bigon (x : R) : R := -(x + 1) * (x ^ 2 - 2)

def triangle (x : R) : R := x ^ 2 - 1

/-- Section 1.2: the coefficient e₁ is supplied as a unit, not divided in a field. -/
def recognitionParameter (e₁ : Rˣ) (a : R) : R := (↑(e₁⁻¹) : R) * a

/-- Section 1.1: circle recovery without inverting the square coefficient. -/
theorem circle_division_free (x : R) :
    circle x = 2 * bigon x - 2 + triangle x - bigon x * triangle x := by
  sorry

/-- Section 1.2: normalization retains the original square coefficient. -/
theorem recognitionParameter_mul (e₁ : Rˣ) (a : R) :
    (e₁ : R) * recognitionParameter e₁ a = a := by
  sorry

end G2PolynomialRecognitionAndDeformations
