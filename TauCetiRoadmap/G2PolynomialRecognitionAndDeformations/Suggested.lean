import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.Ring

/-!
# Suggested polynomial G₂ signatures

These signatures are aids, not the specification: `README.md` is definitive,
and this file is not an exhaustive checklist of its targets.
The graph carriers, bases, pivotal functors and deformation groupoids are
explicit construction targets in the README. Scalar identities do not
replace those targets.

What this file holds is the *coefficient* layer only: the polynomial values of
the circle, bigon and triangle of §0.1, the normalized parameter of §1.2, and
the two sanity checks on them that the README states as Checks of §§1.1 and
1.2. They are identities in a free commutative ring element and ask an
implementer for nothing beyond `ring`; they are here so that the coefficient
system cannot drift between the README and a later implementation.

The headline statements of the README are not statable at the pins, for want
of a carrier:

* §§0.1–0.2, the category `G₂(R, x)` itself, its box spaces and their
  specified bases: there is no monoidal structure on Mathlib's free `R`-linear
  category, hence no linear pivotal presentation `Pres_R(Σ, ρ)`
  (SpidersAndWebs §0.3 is the supplier, and is itself a target).
* §1.2, the recognition functor: it is a strong pivotal functor out of that
  presentation, so it has no source object yet.
* §§2.1–2.3, the deformation classification: the groupoid of marked finite-free
  pivotal deformations and the `h`-adically complete inverse limit of a tower
  of them have no carrier either.
* §3.1, the generic comparison with `Repᵥ(G₂)`: the native type-1 category is
  QuantumGroupsAtRootsOfUnity §§1.1 and 3.2, also a target.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

namespace TauCetiRoadmap.G2PolynomialRecognitionAndDeformations

variable {R : Type*} [CommRing R]

/-- Section 0.1: the polynomial circle coefficient `d(x)`. At `x = Q + Q⁻¹` this
is Kuperberg's `Q⁵ + Q⁴ + Q + 1 + Q⁻¹ + Q⁻⁴ + Q⁻⁵`, and at `x = 2` it is `7`. -/
def circle (x : R) : R := x ^ 5 + x ^ 4 - 5 * x ^ 3 - 4 * x ^ 2 + 6 * x + 3

/-- Section 0.1: the polynomial bigon coefficient. It is negative: at
`x = Q + Q⁻¹` it is `−(Q³ + Q² + Q + Q⁻¹ + Q⁻² + Q⁻³)`, and at `x = 2` it is `−6`. -/
def bigon (x : R) : R := -(x + 1) * (x ^ 2 - 2)

/-- Section 0.1: the polynomial triangle coefficient. At `x = Q + Q⁻¹` it is
`Q² + 1 + Q⁻²`, and at `x = 2` it is `3`. -/
def triangle (x : R) : R := x ^ 2 - 1

/-- Section 1.2: the parameter of the recognized category. The coefficient `e₁`
is supplied as a unit of `R`, not inverted in a field. -/
def recognitionParameter (e₁ : Rˣ) (a : R) : R := (↑(e₁⁻¹) : R) * a

/-- Section 1.1, Check: the circle is recovered from the bigon and the triangle
without division, in particular without inverting the square coefficient. This
is a sanity check on the coefficients of `README.md` §0.1, not a target: the
content of §1.1 is the derivation of the overlap equations from the graphs. -/
theorem circle_division_free (x : R) :
    circle x = 2 * bigon x - 2 + triangle x - bigon x * triangle x := by
  simp only [circle, bigon, triangle]
  ring

/-- Section 1.2, Check: normalizing by the unit `e₁` loses nothing, since `e₁`
times the normalized parameter is the original square coefficient. A sanity
check on the statement of §1.2, not a target. -/
theorem recognitionParameter_mul (e₁ : Rˣ) (a : R) :
    (e₁ : R) * recognitionParameter e₁ a = a := by
  rw [recognitionParameter, ← mul_assoc, Units.mul_inv, one_mul]

end TauCetiRoadmap.G2PolynomialRecognitionAndDeformations
