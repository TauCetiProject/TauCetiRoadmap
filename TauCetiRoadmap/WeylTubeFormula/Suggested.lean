module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Algebra.Polynomial.Coeff

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.WeylTubeFormula

open MeasureTheory

/-- The sign is part of the coefficient. -/
def sigma {m : ℕ} (A : Matrix (Fin m) (Fin m) ℝ) (i : ℕ) : ℝ :=
  (1 - (Polynomial.X : Polynomial ℝ) • A.map Polynomial.C :
    Matrix (Fin m) (Fin m) (Polynomial ℝ)).det.coeff i

theorem sigma_smul {m : ℕ} (A : Matrix (Fin m) (Fin m) ℝ) (i : ℕ) (t : ℝ) :
    sigma (t • A) i = t ^ i * sigma A i := by
  sorry

/-- The second moment of a normal ball, fixing the first curvature denominator. -/
theorem normalBall_secondMoment {c : ℕ} (i : Fin c) (r : ℝ) (hr : 0 < r) :
    (∫ v in Metric.ball (0 : EuclideanSpace ℝ (Fin c)) r, (v i) ^ 2) =
      volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin c)) r) * r ^ 2 / (c + 2 : ℝ) := by
  sorry

/-- Normal ball integral for any linear shape family, before the Gauss equation. -/
theorem normalBall_det {c m : ℕ} (hc : 0 < c)
    (S : EuclideanSpace ℝ (Fin c) →ₗ[ℝ] Matrix (Fin m) (Fin m) ℝ)
    (r : ℝ) (hr : 0 < r) :
    (∫ v in Metric.ball (0 : EuclideanSpace ℝ (Fin c)) r, (1 - S v).det) =
      ∑ q ∈ Finset.range (m / 2 + 1), r ^ (c + 2 * q) *
        ∫ v in Metric.ball (0 : EuclideanSpace ℝ (Fin c)) 1, sigma (S v) (2 * q) := by
  sorry

end TauCetiRoadmap.WeylTubeFormula
