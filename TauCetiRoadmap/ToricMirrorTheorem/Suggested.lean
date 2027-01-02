module

public import Mathlib.Data.Rat.Floor
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Int.Basic

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.ToricMirrorTheorem

variable {R : Type*} [CommRing R]

/-- Store numerator and denominator before localization. The negative branch starts at u. -/
def rayFactor (u z : R) (a : ℤ) : R × R :=
  (∏ k ∈ Finset.range (-a).toNat, (u - k * z),
   ∏ k ∈ Finset.range a.toNat, (u + ((k : R) + 1) * z))

theorem rayFactor_step (u z : R) (a : ℤ) :
    (u + ((a : R) + 1) * z) * (rayFactor u z (a + 1)).1 * (rayFactor u z a).2 =
      (rayFactor u z a).1 * (rayFactor u z (a + 1)).2 := by
  sorry

/-- In the coefficient ring expanded at infinity, positive-degree denominators are units. -/
def rayCoefficient (u z : R) (a : ℤ) (h : IsUnit (rayFactor u z a).2) : R :=
  (rayFactor u z a).1 * ↑h.unit⁻¹

theorem rayCoefficient_neg_two (u z : R) (h : IsUnit (rayFactor u z (-2)).2) :
    rayCoefficient u z (-2) h = u * (u - z) := by
  sorry

/-- Finite tails of the stacky ray quotient in the congruence class of b. -/
def stackRayFactor (ι : ℚ →+* R) (u z : R) (b : ℚ) : R × R :=
  (∏ k ∈ Finset.range ⌊-b⌋₊, (u + ι (b + k + 1) * z),
   ∏ k ∈ Finset.range ⌈b⌉₊, (u + ι (b - k) * z))

theorem stackRayFactor_int (ι : ℚ →+* R) (u z : R) (a : ℤ) :
    stackRayFactor ι u z a = rayFactor u z a := by
  sorry

theorem stackRayFactor_neg_three_halves (ι : ℚ →+* R) (u z : R) :
    stackRayFactor ι u z (-3/2) = (u - ι (1/2) * z, 1) := by
  sorry

end TauCetiRoadmap.ToricMirrorTheorem
