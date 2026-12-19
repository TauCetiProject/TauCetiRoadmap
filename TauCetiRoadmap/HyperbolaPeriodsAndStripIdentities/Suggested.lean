module

public import Mathlib

/-!
# Hyperbola periods, strip reversal, and a ramp-integral balance: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
definitions and targets against Mathlib alone, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.HyperbolaPeriodsAndStripIdent

open Real Complex

/-! ## Layer 1: Hyperbolas `(sinh, cosh) / a`, their complexification, and strip reversal -/

/-- First coordinate `sinh(a τ) / a` of the hyperbola of parameter `a`. -/
noncomputable def hyperbolaSinh (a τ : ℝ) : ℝ := Real.sinh (a * τ) / a

/-- Second coordinate `cosh(a τ) / a` of the hyperbola of parameter `a`. -/
noncomputable def hyperbolaCosh (a τ : ℝ) : ℝ := Real.cosh (a * τ) / a

/-- `README.md`, Layer 1, `1.1`: `x(τ)² - t(τ)² = 1 / a²`. -/
theorem hyperbolaCosh_sq_sub_hyperbolaSinh_sq (a τ : ℝ) :
    hyperbolaCosh a τ ^ 2 - hyperbolaSinh a τ ^ 2 = 1 / a ^ 2 := by
  sorry

/-- `README.md`, Layer 1, `1.1`: `(dt/dτ)² - (dx/dτ)² = 1` for `a ≠ 0`. -/
theorem hyperbolaDeriv_norm {a : ℝ} (ha : a ≠ 0) (τ : ℝ) :
    deriv (hyperbolaSinh a) τ ^ 2 - deriv (hyperbolaCosh a) τ ^ 2 = 1 := by
  sorry

/-- `README.md`, Layer 1, `1.1`: `(d²x/dτ²)² - (d²t/dτ²)² = a²`. -/
theorem hyperbolaDeriv2_norm (a τ : ℝ) :
    deriv (deriv (hyperbolaCosh a)) τ ^ 2 - deriv (deriv (hyperbolaSinh a)) τ ^ 2 = a ^ 2 := by
  sorry

/-- Complexified first coordinate `sinh(a τ) / a` on `τ : ℂ`. -/
noncomputable def hyperbolaSinhC (a : ℝ) (τ : ℂ) : ℂ := Complex.sinh (a * τ) / a

/-- Complexified second coordinate `cosh(a τ) / a` on `τ : ℂ`. -/
noncomputable def hyperbolaCoshC (a : ℝ) (τ : ℂ) : ℂ := Complex.cosh (a * τ) / a

/-- `README.md`, Layer 1, `1.2`: antiperiodicity at `(π / a) * I` for `a ≠ 0`. -/
theorem hyperbolaC_antiperiodic_pi {a : ℝ} (ha : a ≠ 0) :
    Function.Antiperiodic (hyperbolaSinhC a) ((Real.pi / a : ℝ) * Complex.I) ∧
      Function.Antiperiodic (hyperbolaCoshC a) ((Real.pi / a : ℝ) * Complex.I) := by
  sorry

/-- `README.md`, Layer 1, `1.2`: periodicity at `(2π / a) * I` for `a ≠ 0`. -/
theorem hyperbolaC_periodic_two_pi {a : ℝ} (ha : a ≠ 0) :
    Function.Periodic (hyperbolaSinhC a) ((2 * Real.pi / a : ℝ) * Complex.I) ∧
      Function.Periodic (hyperbolaCoshC a) ((2 * Real.pi / a : ℝ) * Complex.I) := by
  sorry

/-- `README.md`, Layer 1, `1.2`: minimality of the positive imaginary period `2π / a`. -/
theorem hyperbolaCoshC_period_ge {a : ℝ} (ha : 0 < a) {β : ℝ} (hβ : 0 < β)
    (hper : Function.Periodic (hyperbolaCoshC a) (β * Complex.I)) :
    2 * Real.pi / a ≤ β := by
  sorry

/-- The inverse of the imaginary period: `a / (2π)`. -/
noncomputable def periodInverse (a : ℝ) : ℝ := a / (2 * Real.pi)

/-- `README.md`, Layer 1, `1.3`: `periodInverse a * (2π / a) = 1` for `a ≠ 0`. -/
theorem periodInverse_mul_period {a : ℝ} (ha : a ≠ 0) :
    periodInverse a * (2 * Real.pi / a) = 1 := by
  sorry

/-- `README.md`, Layer 1, `1.3`: `periodInverse a > 0` for `a > 0`. -/
theorem periodInverse_pos {a : ℝ} (ha : 0 < a) : 0 < periodInverse a := by
  sorry

/-- `README.md`, Layer 1, `1.4`: reversing `z ↦ -z` sends a function on the strip
`0 ≤ Im z ≤ β` to one on `-β ≤ Im z ≤ 0`, keeping continuity and holomorphy. -/
theorem stripReverse {β : ℝ} (hβ : 0 < β) (F : ℂ → ℂ) (g h : ℝ → ℂ)
    (hcont : ContinuousOn F {z : ℂ | 0 ≤ z.im ∧ z.im ≤ β})
    (hholo : DifferentiableOn ℂ F {z : ℂ | 0 < z.im ∧ z.im < β})
    (hbot : ∀ s : ℝ, F s = g s)
    (htop : ∀ s : ℝ, F (s + β * Complex.I) = h s) :
    ContinuousOn (fun z => F (-z)) {z : ℂ | -β ≤ z.im ∧ z.im ≤ 0} ∧
      DifferentiableOn ℂ (fun z => F (-z)) {z : ℂ | -β < z.im ∧ z.im < 0} ∧
      (∀ s : ℝ, F (-s) = g (-s)) ∧
      (∀ s : ℝ, F (-(s - β * Complex.I)) = h (-s)) := by
  sorry

/-! ## Layer 2: The ramp integral and its balance equation -/

/-- Ramp integral `∫_{l₀}^{0} (-c l) A dl`. -/
noncomputable def rampIntegral (c A l₀ : ℝ) : ℝ := ∫ l in l₀..0, (-c * l) * A

/-- `README.md`, Layer 2, `2.1`: `rampIntegral c A l₀ = c A l₀² / 2`. -/
theorem rampIntegral_eq (c A l₀ : ℝ) : rampIntegral c A l₀ = c * A * l₀ ^ 2 / 2 := by
  sorry

/-- Balance of two ramp integrals: `∫ (-(κ T) l) A = periodInverse κ * (η * ∫ (-R l) A)`. -/
def RampBalance (η κ R T A l₀ : ℝ) : Prop :=
  rampIntegral (κ * T) A l₀ = periodInverse κ * (η * rampIntegral R A l₀)

/-- `README.md`, Layer 2, `2.2`: for `κ, A, l₀, η ≠ 0`, the balance is `R = (2π / η) T`. -/
theorem rampBalance_iff {η κ R T A l₀ : ℝ} (hκ : κ ≠ 0) (hA : A ≠ 0) (hl : l₀ ≠ 0)
    (hη : η ≠ 0) : RampBalance η κ R T A l₀ ↔ R = 2 * Real.pi / η * T := by
  sorry

end TauCetiRoadmap.HyperbolaPeriodsAndStripIdent
