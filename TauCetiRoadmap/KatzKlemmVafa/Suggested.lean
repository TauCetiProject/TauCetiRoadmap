module

public import Mathlib.Algebra.Polynomial.Coeff
public import Mathlib.Data.Int.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Rat.Cast.Defs

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.KatzKlemmVafa

/-- h for a multiple of a primitive class whose square is 2h - 2. -/
def coverIndex (h : ℤ) (m : ℕ) : ℤ := 1 + (m : ℤ) ^ 2 * (h - 1)

theorem coverIndex_mul (h : ℤ) (m k : ℕ) :
    coverIndex h (m * k) = coverIndex (coverIndex h m) k := by
  sorry

/-- The genus-zero transform, with m the divisibility and h the primitive index. -/
def genusZeroCover (r : ℤ → ℚ) (h : ℤ) (m : ℕ) : ℚ :=
  ∑ k ∈ (Finset.range (m + 1)).filter (fun k => 0 < k ∧ k ∣ m),
    r (coverIndex h (m / k)) / (k : ℚ) ^ 3

theorem doubleRoot (r : ℤ → ℚ) (hneg : ∀ h < 0, r h = 0) (hroot : r 0 = 1) :
    genusZeroCover r 0 2 = 1 / 8 := by
  sorry

open Polynomial

/-- The coefficient of Q^h in the KKV product, as a polynomial in w = 2 - y - y⁻¹.
The outer indeterminate is Q. Every geometric series can stop after h + 1 terms. -/
def productCoefficient (h : ℕ) : Polynomial ℤ :=
  let geom (a : Polynomial (Polynomial ℤ)) := ∑ k ∈ Finset.range (h + 1), a ^ k
  let factor (l : ℕ) :=
    let t : Polynomial (Polynomial ℤ) := X ^ (l + 1)
    geom t ^ 20 * geom (C (2 - X) * t - t ^ 2) ^ 2
  (∏ l ∈ Finset.range h, factor l).coeff h

theorem productCoefficient_vanish {g h : ℕ} (hg : h < g) :
    (productCoefficient h).coeff g = 0 := by
  sorry

theorem productCoefficient_one : productCoefficient 1 = 24 - 2 * X := by
  sorry

end TauCetiRoadmap.KatzKlemmVafa
