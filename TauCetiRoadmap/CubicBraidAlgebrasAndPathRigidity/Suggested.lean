/-
These signatures are suggested interface aids, not an exhaustive specification.
The README is definitive. Admitted proofs remain explicit.
Author: Jin-Cheng Guu; aided by Muse Spark and Codex.
-/
import Mathlib.Data.Matrix.Basic
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

namespace TauCeti.CubicBraidPrototype

variable {F : Type*} [Field F]

/-- Actual invertible-matrix data for the two-step affine braid action. -/
structure AB2Data (d : ℕ) where
  A : (Matrix (Fin d) (Fin d) F)ˣ
  T : (Matrix (Fin d) (Fin d) F)ˣ
  delta : Fˣ
  braid : A * T * A * T = T * A * T * A
  central :
    ((A * T * A * T : (Matrix (Fin d) (Fin d) F)ˣ) :
      Matrix (Fin d) (Fin d) F) = (delta : F) • (1 : Matrix (Fin d) (Fin d) F)

/-- Ordered cubic annihilator in the native matrix ring. -/
def cubicValue {d : ℕ} (M : Matrix (Fin d) (Fin d) F)
    (l0 l1 l2 : F) : Matrix (Fin d) (Fin d) F :=
  (M - l0 • 1) * (M - l1 • 1) * (M - l2 • 1)

/-- The l0 projector; the differences are hypotheses of its theorem. -/
def projectorZero {d : ℕ} (M : Matrix (Fin d) (Fin d) F)
    (l0 l1 l2 : F) : Matrix (Fin d) (Fin d) F :=
  ((l0 - l1) * (l0 - l2))⁻¹ • ((M - l1 • 1) * (M - l2 • 1))

theorem projectorZero_idempotent {d : ℕ}
    (M : Matrix (Fin d) (Fin d) F) (l0 l1 l2 : F)
    (h01 : l0 ≠ l1) (h02 : l0 ≠ l2) (h12 : l1 ≠ l2)
    (hcubic : cubicValue M l0 l1 l2 = 0) :
    projectorZero M l0 l1 l2 * projectorZero M l0 l1 l2 =
      projectorZero M l0 l1 l2 := by
  sorry

end TauCeti.CubicBraidPrototype
