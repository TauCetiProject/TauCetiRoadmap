import Mathlib

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.
The higher-category classification is specified there on existing supplier carriers.
These signatures pin the normalized scalar convention without placeholder categories.
-/

namespace TauCetiRoadmap.EquivariantizationFiberFunctors

variable {G k : Type*} [Group G] [Field k]

/-- Multiplicative scalar factor sets use `e_g e_h = α(g,h)e_(gh)`. -/
def IsNormalizedScalarCocycle (α : G → G → kˣ) : Prop :=
  (∀ g, α 1 g = 1) ∧ (∀ g, α g 1 = 1) ∧
    ∀ g h t, α g h * α (g * h) t = α g (h * t) * α h t

/-- Changing the chosen stabilizer maps by `b_g` changes α by this coboundary. -/
def changeScalarCocycle (α : G → G → kˣ) (b : G → kˣ) : G → G → kˣ :=
  fun g h ↦ b g * b h * (b (g * h))⁻¹ * α g h

/-- The normalization at the identity is retained by a normalized change of choices. -/
theorem changeScalarCocycle_normalized (α : G → G → kˣ) (b : G → kˣ)
    (hα : IsNormalizedScalarCocycle α) (hb : b 1 = 1) :
    IsNormalizedScalarCocycle (changeScalarCocycle α b) := by
  sorry

/-- Left inverse-multiplier and right multiplier modules have the same nondegeneracy test. -/
theorem inverseScalarCocycle_normalized (α : G → G → kˣ)
    (hα : IsNormalizedScalarCocycle α) :
    IsNormalizedScalarCocycle (fun g h ↦ (α g h)⁻¹) := by
  sorry

/-- Successive changes of stabilizer choices multiply their normalized scalar cochains. -/
theorem changeScalarCocycle_change (α : G → G → kˣ) (b c : G → kˣ) :
    changeScalarCocycle (changeScalarCocycle α b) c =
      changeScalarCocycle α (fun g ↦ c g * b g) := by
  sorry

end TauCetiRoadmap.EquivariantizationFiberFunctors
