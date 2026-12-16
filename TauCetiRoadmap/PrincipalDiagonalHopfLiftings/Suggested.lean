import Mathlib

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.
This prototype records normalized scalar parameters in the finite-group case.
Principal realizations, adapted strata and cleft objects are construction targets.
-/

namespace TauCetiRoadmap.PrincipalDiagonalHopfLiftings

variable {ι G k : Type*} [Group G] [Field k]

/-- The extra `g r = 1` condition removes redundant Hopf lifting parameters. -/
def AdmissibleParameters (g : ι → G) (χ : ι → G →* kˣ) (param : ι → k) : Prop :=
  ∀ r, (χ r ≠ 1 ∨ g r = 1) → param r = 0

/-- A trivial relation degree normalizes its Hopf lifting scalar to zero. -/
theorem parameter_eq_zero_of_degree_one (g : ι → G) (χ : ι → G →* kˣ)
    (param : ι → k) (hparam : AdmissibleParameters g χ param) (r : ι) (hr : g r = 1) :
    param r = 0 := by
  sorry

/-- Nontrivial relation weight also forces its scalar parameter to vanish. -/
theorem parameter_eq_zero_of_nontrivial_weight (g : ι → G) (χ : ι → G →* kˣ)
    (param : ι → k) (hparam : AdmissibleParameters g χ param) (r : ι) (hr : χ r ≠ 1) :
    param r = 0 := by
  sorry

/-- The zero parameters encode the undeformed bosonization. -/
theorem zero_parameters_admissible (g : ι → G) (χ : ι → G →* kˣ) :
    AdmissibleParameters g χ (fun _ ↦ 0) := by
  sorry

end TauCetiRoadmap.PrincipalDiagonalHopfLiftings
