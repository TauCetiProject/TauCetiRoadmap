module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.LinearAlgebra.Matrix.Notation
public import TauCeti.Analysis.ODE.GlobalSolution
public import Mathlib.MeasureTheory.Integral.Average
import Mathlib.Tactic

/-!
# Planar orientation: selected target interfaces

**This file is not the roadmap.** `README.md` is the definitive specification;
these signatures illustrate selected interfaces and are not an exhaustive checklist.
The `sorry` declarations are unproved roadmap targets. In particular the physical
spheroid torque calculation is a separate ExteriorStokesResistance supplier.
-/

public section

open Set Matrix MeasureTheory
open scoped NNReal Matrix

namespace PlanarOrientationDynamics

@[expose] noncomputable def angularField (c a b θ : ℝ) : ℝ :=
  c - a * Real.cos (2 * θ) - b * Real.sin (2 * θ)

noncomputable def amplitude (a b : ℝ) : ℝ := Real.sqrt (a ^ 2 + b ^ 2)

noncomputable def phase (a b : ℝ) : ℝ := Complex.arg ⟨a, -b⟩

theorem shift_angularField (c a b θ q : ℝ) :
    angularField c a b (θ + q) =
      angularField c (a * Real.cos (2*q) + b * Real.sin (2*q))
        (b * Real.cos (2*q) - a * Real.sin (2*q)) θ := by
  simp only [angularField, mul_add, Real.cos_add, Real.sin_add]
  ring

theorem angularField_normal_form (c a b θ : ℝ) :
    angularField c a b θ = c - amplitude a b * Real.cos (2 * θ + phase a b) := by
  sorry

theorem angularField_lipschitz (c a b : ℝ) :
    LipschitzWith ⟨2 * (|a| + |b|), by positivity⟩ (angularField c a b) := by
  sorry

noncomputable def flow (c a b θ₀ : ℝ) : ℝ → ℝ :=
  ODE.globalSolution (angularField c a b) (angularField_lipschitz c a b) θ₀

theorem hasDerivAt_flow (c a b θ₀ t : ℝ) :
    HasDerivAt (flow c a b θ₀) (angularField c a b (flow c a b θ₀ t)) t :=
  ODE.hasDerivAt_globalSolution _ _ _ _

abbrev Director := AddCircle Real.pi

theorem flow_add_pi (c a b θ₀ t : ℝ) :
    flow c a b (θ₀ + Real.pi) t = flow c a b θ₀ t + Real.pi := by
  sorry

def generator (c R : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![0, -(c+R); c-R, 0]

theorem generator_square (c R : ℝ) :
    generator c R * generator c R = (R^2-c^2) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [generator, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

noncomputable def directorPeriod (c a b : ℝ) : ℝ :=
  Real.pi / Real.sqrt (c^2 - (amplitude a b)^2)

/-- The real lift advances by a signed π, rather than returning to itself. -/
theorem flow_after_directorPeriod (c a b θ₀ : ℝ) (hrot : amplitude a b < |c|) :
    flow c a b θ₀ (directorPeriod c a b) = θ₀ + (if 0 < c then 1 else -1) * Real.pi := by
  sorry

noncomputable def bretherton (r : ℝ) : ℝ := (r^2-1)/(r^2+1)

theorem bretherton_one : bretherton 1 = 0 := by norm_num [bretherton]

theorem bretherton_range {r : ℝ} (hr : 0 < r) :
    -1 < bretherton r ∧ bretherton r < 1 := by
  have hden : 0 < r^2+1 := by positivity
  have hs : 0 < r^2 := sq_pos_of_pos hr
  constructor
  · rw [bretherton, lt_div_iff₀ hden]
    nlinarith
  · rw [bretherton, div_lt_iff₀ hden]
    nlinarith

/-- Periodic coefficient rotation is independent of the hydrodynamic producer. -/
noncomputable def averagedCoefficients (P γ d : ℝ) (ξ η χ G : ℝ → ℝ) : ℝ × ℝ × ℝ :=
  (d + γ * (⨍ t in Ioc 0 P, ξ t),
   γ * (⨍ t in Ioc 0 P, η t * Real.cos (2*G t) + χ t * Real.sin (2*G t)),
   γ * (⨍ t in Ioc 0 P, χ t * Real.cos (2*G t) - η t * Real.sin (2*G t)))

end PlanarOrientationDynamics
