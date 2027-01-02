import Mathlib

/-!
# Suggested statements: quadratic functionals with singular endpoints

This file is not the roadmap: the roadmap is `README.md`, which is definitive. The file gives
suggested forms of the headlines that carry a Lean name there, each with every conclusion the README
attaches to it, and the definitions they need. It is not an exhaustive checklist. The other targets
are stated in the README in prose: the solutions with given data in §1.1, which are Tau Ceti's
linear theory for the system of `v` and `f v'`, and the consequence of the Riccati inequality in
§1.1, the uniqueness of the outer solution in §4.2 and the monotonicity in §4.4, which are
corollaries of headlines here.

The proofs use Tau Ceti's Hardy inequalities and its linear equations with integrable coefficients.
No statement needs a Tau Ceti name, so only Mathlib is imported; the README names the Tau Ceti
results by module. The `#check` lines after a theorem name Mathlib results that its route uses.
-/

noncomputable section

open Filter MeasureTheory Set Topology Asymptotics
open scoped ContDiff

namespace TauCetiRoadmap.QuadraticFunctionalsWithSingularEndpoints

variable {f g : ℝ → ℝ} {a b : ℝ}

/-- The density `f u'² + g u²`. -/
def density (f g u : ℝ → ℝ) (x : ℝ) : ℝ := f x * deriv u x ^ 2 + g x * u x ^ 2

/-- The quadratic functional on the interval from `a` to `b`. -/
def energy (f g u : ℝ → ℝ) (a b : ℝ) : ℝ := ∫ x in a..b, density f g u x

/-- The function `v` solves `(f v')' = g v` on the set `s`. -/
def IsJacobi (f g v : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ x ∈ s, DifferentiableAt ℝ v x ∧ HasDerivAt (fun y ↦ f y * deriv v y) (g x * v x) x

/-- Trial functions with compact support in the open interval. -/
def IsTrial (u : ℝ → ℝ) (a b : ℝ) : Prop :=
  ContDiff ℝ 1 u ∧ HasCompactSupport u ∧ tsupport u ⊆ Ioo a b

/-- The energy of all trial functions is nonnegative. -/
def IsNonneg (f g : ℝ → ℝ) (a b : ℝ) : Prop := ∀ u, IsTrial u a b → 0 ≤ energy f g u a b

/-! ## Layer 1: regular coefficients -/

/-- §1.1 -/
theorem energy_eq_integral_sq_add {w u : ℝ → ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hf0 : ∀ x ∈ Icc a b, 0 < f x) (hg : ContinuousOn g (Icc a b))
    (hw : ContDiffOn ℝ 1 w (Icc a b)) (hu : ContDiffOn ℝ 1 u (Icc a b)) :
    energy f g u a b = (∫ x in a..b, (f x * (deriv u x - w x / f x * u x) ^ 2 +
      (g x - deriv w x - w x ^ 2 / f x) * u x ^ 2)) + (w b * u b ^ 2 - w a * u a ^ 2) := by
  sorry

/-- §1.1 -/
theorem exists_wronskian_eq {I : Set ℝ} (hI : IsOpen I) (hI' : I.OrdConnected) {u v : ℝ → ℝ}
    (hu : IsJacobi f g u I) (hv : IsJacobi f g v I) :
    ∃ k, ∀ x ∈ I, f x * (u x * deriv v x - deriv u x * v x) = k := by
  sorry

/-- §1.1. The function `w` is absolutely continuous, with the derivative `w'`, and vanishes outside
`[c, d]`. -/
theorem exists_isTrial_approx {w w' : ℝ → ℝ} {c d c' d' : ℝ} (hcd : c ≤ d) (hc : c' < c)
    (hd : d < d') (hw' : MemLp w' 2) (hw : ∀ x, w x = ∫ t in c..x, w' t) (hwc : ∀ x ≤ c, w x = 0)
    (hwd : ∀ x ≥ d, w x = 0) {η : ℝ} (hη : 0 < η) :
    ∃ φ, IsTrial φ c' d' ∧ (∀ x, |φ x - w x| < η) ∧ ∫ x, (deriv φ x - w' x) ^ 2 < η := by
  sorry

#check @intervalIntegral.integral_eq_sub_of_hasDerivAt
#check @MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le

/-- §1.2 -/
theorem isNonneg_iff_ne_zero (hab : a < b) (hf : ContinuousOn f (Ico a b))
    (hf0 : ∀ x ∈ Ico a b, 0 < f x) (hg : ContinuousOn g (Ico a b)) {v : ℝ → ℝ}
    (hv : IsJacobi f g v (Ioo a b)) (hv0 : Tendsto v (𝓝[>] a) (𝓝 0))
    (hv1 : Tendsto (fun x ↦ f x * deriv v x) (𝓝[>] a) (𝓝 1)) :
    IsNonneg f g a b ↔ ∀ x ∈ Ioo a b, v x ≠ 0 := by
  sorry

/-- §1.3 -/
theorem isNonneg_iff_exists_jacobi_pos (hab : a < b) (hf : ContinuousOn f (Ioo a b))
    (hf0 : ∀ x ∈ Ioo a b, 0 < f x) (hg : ContinuousOn g (Ioo a b)) :
    IsNonneg f g a b ↔ ∃ v, IsJacobi f g v (Ioo a b) ∧ ∀ x ∈ Ioo a b, 0 < v x := by
  sorry

/-- §1.3 -/
theorem isNonneg_iff_exists_riccati (hab : a < b) (hf : ContinuousOn f (Ioo a b))
    (hf0 : ∀ x ∈ Ioo a b, 0 < f x) (hg : ContinuousOn g (Ioo a b)) :
    IsNonneg f g a b ↔ ∃ w, ContDiffOn ℝ 1 w (Ioo a b) ∧
      ∀ x ∈ Ioo a b, deriv w x + w x ^ 2 / f x ≤ g x := by
  sorry

/-! ## Layer 2: a singular point of power type -/

/-- §2.1 -/
theorem exists_neg_near {α A C : ℝ} (hA : 0 < A) (hAC : (α - 1) ^ 2 * A < 4 * C) (hb : 0 < b)
    (hf : ContinuousOn f (Ioo 0 b)) (hg : ContinuousOn g (Ioo 0 b))
    (hfA : Tendsto (fun x ↦ f x / x ^ α) (𝓝[>] 0) (𝓝 A))
    (hgC : Tendsto (fun x ↦ g x / x ^ (α - 2)) (𝓝[>] 0) (𝓝 (-C))) {δ : ℝ} (hδ : δ ∈ Ioc 0 b) :
    ¬ IsNonneg f g 0 δ := by
  sorry

/-- §2.1 -/
theorem exists_isNonneg_near {α A C : ℝ} (hA : 0 < A) (hAC : 4 * C < (α - 1) ^ 2 * A) (hb : 0 < b)
    (hf : ContinuousOn f (Ioo 0 b)) (hg : ContinuousOn g (Ioo 0 b))
    (hfA : Tendsto (fun x ↦ f x / x ^ α) (𝓝[>] 0) (𝓝 A))
    (hgC : Tendsto (fun x ↦ g x / x ^ (α - 2)) (𝓝[>] 0) (𝓝 (-C))) :
    ∃ δ ∈ Ioc 0 b, IsNonneg f g 0 δ := by
  sorry

/-- §2.2 -/
theorem exists_isNonneg_near_of_critical {α A M σ : ℝ} (hA : 0 < A) (hσ : 0 < σ) (hb : 0 < b)
    (hf : ContinuousOn f (Ioo 0 b)) (hg : ContinuousOn g (Ioo 0 b))
    (hfA : ∀ x ∈ Ioo 0 b, A * x ^ α - M * x ^ (α + σ) ≤ f x)
    (hgA : ∀ x ∈ Ioo 0 b,
      -((α - 1) ^ 2 * A / 4) * x ^ (α - 2) - M * x ^ (α - 2 + σ) ≤ g x) :
    ∃ δ ∈ Ioc 0 b, IsNonneg f g 0 δ := by
  sorry

/-- §2.3. The function `x ^ (α - 2) * v ^ 2` is integrable near `0`. -/
def IsSmall (α : ℝ) (v : ℝ → ℝ) : Prop :=
  IntegrableAtFilter (fun x ↦ x ^ (α - 2) * v x ^ 2) (𝓝[>] 0)

/-- §2.3. The exponents are the roots of `p ^ 2 + (α - 1) * p + C / A = 0`. -/
theorem isSmall_and_tendsto_or {α A C : ℝ} (hA : 0 < A) (hAC : 4 * C < (α - 1) ^ 2 * A)
    (hb : 0 < b) (hf : ContinuousOn f (Ioo 0 b)) (hf0 : ∀ x ∈ Ioo 0 b, 0 < f x)
    (hg : ContinuousOn g (Ioo 0 b)) (hfA : Tendsto (fun x ↦ f x / x ^ α) (𝓝[>] 0) (𝓝 A))
    (hgC : Tendsto (fun x ↦ g x / x ^ (α - 2)) (𝓝[>] 0) (𝓝 (-C))) {v : ℝ → ℝ}
    (hv : IsJacobi f g v (Ioo 0 b)) (hne : ∃ x ∈ Ioo 0 b, v x ≠ 0) :
    (IsSmall α v ∧ Tendsto (fun x ↦ x * deriv v x / v x) (𝓝[>] 0)
      (𝓝 ((1 - α + √((α - 1) ^ 2 - 4 * C / A)) / 2))) ∨
    (¬ IsSmall α v ∧ Tendsto (fun x ↦ x * deriv v x / v x) (𝓝[>] 0)
      (𝓝 ((1 - α - √((α - 1) ^ 2 - 4 * C / A)) / 2))) := by
  sorry

/-- §2.3 -/
theorem exists_small_solution {α A C : ℝ} (hA : 0 < A) (hAC : 4 * C < (α - 1) ^ 2 * A)
    (hb : 0 < b) (hf : ContinuousOn f (Ioo 0 b)) (hf0 : ∀ x ∈ Ioo 0 b, 0 < f x)
    (hg : ContinuousOn g (Ioo 0 b)) (hfA : Tendsto (fun x ↦ f x / x ^ α) (𝓝[>] 0) (𝓝 A))
    (hgC : Tendsto (fun x ↦ g x / x ^ (α - 2)) (𝓝[>] 0) (𝓝 (-C))) :
    ∃ v, IsJacobi f g v (Ioo 0 b) ∧ (∃ x ∈ Ioo 0 b, v x ≠ 0) ∧ IsSmall α v ∧
      ∀ w, IsJacobi f g w (Ioo 0 b) → IsSmall α w → ∃ k : ℝ, ∀ x ∈ Ioo 0 b, w x = k * v x := by
  sorry

/-- §2.3 -/
theorem exists_small_and_large_solution {α A C σ : ℝ} (hA : 0 < A)
    (hAC : 4 * C < (α - 1) ^ 2 * A) (hσ : 0 < σ) (hb : 0 < b) (hf : ContinuousOn f (Ioo 0 b))
    (hf0 : ∀ x ∈ Ioo 0 b, 0 < f x) (hg : ContinuousOn g (Ioo 0 b))
    (hfA : (fun x ↦ f x - A * x ^ α) =O[𝓝[>] 0] fun x ↦ x ^ (α + σ))
    (hgC : (fun x ↦ g x + C * x ^ (α - 2)) =O[𝓝[>] 0] fun x ↦ x ^ (α - 2 + σ)) :
    ∃ v₁ v₂ : ℝ → ℝ, IsJacobi f g v₁ (Ioo 0 b) ∧ IsJacobi f g v₂ (Ioo 0 b) ∧
      Tendsto (fun x ↦ v₁ x / x ^ ((1 - α + √((α - 1) ^ 2 - 4 * C / A)) / 2)) (𝓝[>] 0) (𝓝 1) ∧
      Tendsto (fun x ↦ v₂ x / x ^ ((1 - α - √((α - 1) ^ 2 - 4 * C / A)) / 2)) (𝓝[>] 0) (𝓝 1) := by
  sorry

/-! ## Layer 3: singular points and the whole interval -/

/-- §3.1. The function `u` is absolutely continuous on compact subsets of `(0, b]`, with the
derivative `u'` and `u b = 0`. -/
theorem exists_isTrial_weighted_lt {α M : ℝ} (hb : 0 < b) (hf : ContinuousOn f (Ioc 0 b))
    (hf0 : ∀ x ∈ Ioc 0 b, 0 < f x) (hfM : ∀ x ∈ Ioc 0 b, f x ≤ M * x ^ α) {u u' : ℝ → ℝ}
    (hu' : ∀ x ∈ Ioc 0 b, IntervalIntegrable u' volume x b)
    (hu : ∀ x ∈ Ioc 0 b, u x = -∫ t in x..b, u' t)
    (h₁ : IntegrableOn (fun x ↦ f x * u' x ^ 2) (Ioo 0 b))
    (h₂ : IntegrableOn (fun x ↦ x ^ (α - 2) * u x ^ 2) (Ioo 0 b)) {η : ℝ} (hη : 0 < η) :
    ∃ φ, IsTrial φ 0 b ∧
      IntegrableOn (fun x ↦ f x * (u' x - deriv φ x) ^ 2 + x ^ (α - 2) * (u x - φ x) ^ 2)
        (Ioo 0 b) ∧
      ∫ x in Ioo 0 b, (f x * (u' x - deriv φ x) ^ 2 + x ^ (α - 2) * (u x - φ x) ^ 2) < η := by
  sorry

/-- §3.1 -/
theorem energy_nonneg_of_isNonneg {α M : ℝ} (hb : 0 < b) (hf : ContinuousOn f (Ioc 0 b))
    (hf0 : ∀ x ∈ Ioc 0 b, 0 < f x) (hfM : ∀ x ∈ Ioc 0 b, f x ≤ M * x ^ α)
    (hg : ContinuousOn g (Ioc 0 b)) (hgM : ∀ x ∈ Ioc 0 b, |g x| ≤ M * x ^ (α - 2))
    (h : IsNonneg f g 0 b) {u u' : ℝ → ℝ}
    (hu' : ∀ x ∈ Ioc 0 b, IntervalIntegrable u' volume x b)
    (hu : ∀ x ∈ Ioc 0 b, u x = -∫ t in x..b, u' t)
    (h₁ : IntegrableOn (fun x ↦ f x * u' x ^ 2) (Ioo 0 b))
    (h₂ : IntegrableOn (fun x ↦ x ^ (α - 2) * u x ^ 2) (Ioo 0 b)) :
    0 ≤ energy f g u 0 b := by
  sorry

/-- §3.2. The solution `v` is principal at `a`. As `v d ≠ 0`, the integral diverges at `a`. -/
def IsPrincipal (f v : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ d ∈ Ioo a b, (∀ x ∈ Ioc a d, v x ≠ 0) ∧
    ¬ IntegrableOn (fun x ↦ (f x * v x ^ 2)⁻¹) (Ioo a d)

/-- §3.2 -/
theorem exists_isPrincipal {d : ℝ} (hd : d ∈ Ioc a b) (hf : ContinuousOn f (Ioo a b))
    (hf0 : ∀ x ∈ Ioo a b, 0 < f x) (hg : ContinuousOn g (Ioo a b)) (h : IsNonneg f g a d) :
    ∃ v, IsJacobi f g v (Ioo a b) ∧ IsPrincipal f v a b ∧
      ∀ w, IsJacobi f g w (Ioo a b) → IsPrincipal f w a b →
        ∃ k : ℝ, ∀ x ∈ Ioo a b, w x = k * v x := by
  sorry

/-- §3.2 -/
theorem isNonneg_iff_principal_ne_zero (hf : ContinuousOn f (Ioo a b))
    (hf0 : ∀ x ∈ Ioo a b, 0 < f x) (hg : ContinuousOn g (Ioo a b)) {v : ℝ → ℝ}
    (hv : IsJacobi f g v (Ioo a b)) (hp : IsPrincipal f v a b) :
    IsNonneg f g a b ↔ ∀ x ∈ Ioo a b, v x ≠ 0 := by
  sorry

/-- §3.2 -/
theorem isNonneg_iff_small_solution_ne_zero {α M : ℝ} (hf : ContinuousOn f (Ioo 0 b))
    (hf0 : ∀ x ∈ Ioo 0 b, 0 < f x) (hg : ContinuousOn g (Ioo 0 b))
    (hfM : ∀ᶠ x in 𝓝[>] 0, f x ≤ M * x ^ α) {v : ℝ → ℝ} (hv : IsJacobi f g v (Ioo 0 b))
    (hne : ∃ x ∈ Ioo 0 b, v x ≠ 0) (hv2 : IsSmall α v) :
    IsNonneg f g 0 b ↔ ∀ x ∈ Ioo 0 b, v x ≠ 0 := by
  sorry

/-- §3.3 -/
theorem isNonneg_iff_left_and_right {c M : ℝ} (hc : c ∈ Ioo a b) (hf : ContinuousOn f (Ioo a b))
    (hfM : ∀ᶠ x in 𝓝 c, |f x| ≤ M * |x - c|)
    (hg : ContinuousOn g (Ioo a b)) :
    IsNonneg f g a b ↔ IsNonneg f g a c ∧ IsNonneg f g c b := by
  sorry

#check @Real.smoothTransition

/-! ## Layer 4: a simple pole of the potential -/

/-- The function `y` solves `y'' = q y` on the set `s`. -/
def IsSolution (q y : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ x ∈ s, DifferentiableAt ℝ y x ∧ HasDerivAt (deriv y) (q x * y x) x

/-- `y'' = q y` is the equation `(f y')' = q y` for `f = 1`. -/
theorem isSolution_iff_isJacobi {q y : ℝ → ℝ} {s : Set ℝ} :
    IsSolution q y s ↔ IsJacobi 1 q y s := by
  simp [IsSolution, IsJacobi]

/-- §4.1 -/
theorem exists_tendsto_sub_log {q r y : ℝ → ℝ} {c : ℝ} (hb : 0 < b)
    (hq : ∀ x ∈ Ioo 0 b, q x = c / x + r x) (hr : IntegrableOn r (Ioo 0 b))
    (hy : IsSolution q y (Ioo 0 b)) :
    ∃ y₀ y₁, Tendsto y (𝓝[>] 0) (𝓝 y₀) ∧
      Tendsto (fun x ↦ deriv y x - c * y₀ * Real.log x) (𝓝[>] 0) (𝓝 y₁) := by
  sorry

/-- §4.1 -/
theorem exists_solution_of_data {q r : ℝ → ℝ} {c : ℝ} (hb : 0 < b)
    (hq : ∀ x ∈ Ioo 0 b, q x = c / x + r x) (hr : IntegrableOn r (Ioo 0 b))
    (hrc : ContinuousOn r (Ioo 0 b)) (y₀ y₁ : ℝ) :
    ∃ y, (IsSolution q y (Ioo 0 b) ∧ Tendsto y (𝓝[>] 0) (𝓝 y₀) ∧
      Tendsto (fun x ↦ deriv y x - c * y₀ * Real.log x) (𝓝[>] 0) (𝓝 y₁)) ∧
      ∀ z, IsSolution q z (Ioo 0 b) → Tendsto z (𝓝[>] 0) (𝓝 y₀) →
        Tendsto (fun x ↦ deriv z x - c * y₀ * Real.log x) (𝓝[>] 0) (𝓝 y₁) → EqOn z y (Ioo 0 b) := by
  sorry

/-- An outer solution, the normalized two-sided Dirichlet solution on `[-L₁, L₂]`: it solves the
equation away from `0`, vanishes at both ends, is continuous with the value one at `0`, and `D` is
the limit of `y'(x) - y'(-x)`. -/
structure IsOuterSolution (q y : ℝ → ℝ) (L₁ L₂ D : ℝ) : Prop where
  solution : IsSolution q y (Ioo (-L₁) 0 ∪ Ioo 0 L₂)
  continuousOn : ContinuousOn y (Icc (-L₁) L₂)
  left : y (-L₁) = 0
  right : y L₂ = 0
  zero : y 0 = 1
  jump : Tendsto (fun x ↦ deriv y x - deriv y (-x)) (𝓝[>] 0) (𝓝 D)

/-- The energy `∫ (u'² + q u²)` outside the interval `(-δ, δ)`. -/
def outerEnergy (q u : ℝ → ℝ) (L₁ L₂ δ : ℝ) : ℝ :=
  energy 1 q u (-L₁) (-δ) + energy 1 q u δ L₂

section Pole

variable {q r : ℝ → ℝ} {c L₁ L₂ : ℝ}

/-- §4.2 -/
theorem exists_isOuterSolution (hL₁ : 0 < L₁) (hL₂ : 0 < L₂)
    (hq : ∀ x ∈ Icc (-L₁) L₂, x ≠ 0 → q x = c / x + r x) (hr : ContinuousOn r (Icc (-L₁) L₂))
    (hpos : ∀ y, IsSolution q y (Ioo 0 L₂) → Tendsto y (𝓝[>] 0) (𝓝 0) →
      Tendsto y (𝓝[<] L₂) (𝓝 0) → EqOn y 0 (Ioo 0 L₂))
    (hneg : ∀ y, IsSolution q y (Ioo (-L₁) 0) → Tendsto y (𝓝[<] 0) (𝓝 0) →
      Tendsto y (𝓝[>] (-L₁)) (𝓝 0) → EqOn y 0 (Ioo (-L₁) 0)) :
    ∃ y D, IsOuterSolution q y L₁ L₂ D := by
  sorry

/-- §4.3 -/
theorem tendsto_outerEnergy {y : ℝ → ℝ} {D : ℝ} (hL₁ : 0 < L₁) (hL₂ : 0 < L₂)
    (hq : ∀ x ∈ Icc (-L₁) L₂, x ≠ 0 → q x = c / x + r x) (hr : ContinuousOn r (Icc (-L₁) L₂))
    (hy : IsOuterSolution q y L₁ L₂ D) :
    Tendsto (outerEnergy q y L₁ L₂) (𝓝[>] 0) (𝓝 (-D)) := by
  sorry

/-- §4.3 -/
theorem exists_neg_jump_le_outerEnergy {y u u' : ℝ → ℝ} {D : ℝ} (hL₁ : 0 < L₁) (hL₂ : 0 < L₂)
    (hq : ∀ x ∈ Icc (-L₁) L₂, x ≠ 0 → q x = c / x + r x) (hr : ContinuousOn r (Icc (-L₁) L₂))
    (hy : IsOuterSolution q y L₁ L₂ D) (h₁ : IsNonneg 1 q (-L₁) 0) (h₂ : IsNonneg 1 q 0 L₂)
    (hu' : MemLp u' 2 (volume.restrict (Icc (-L₁) L₂)))
    (hu : ∀ x ∈ Icc (-L₁) L₂, u x = 1 + ∫ t in (0 : ℝ)..x, u' t) (hul : u (-L₁) = 0)
    (hur : u L₂ = 0) :
    ∃ e, Tendsto (outerEnergy q u L₁ L₂) (𝓝[>] 0) (𝓝 e) ∧ -D ≤ e := by
  sorry

/-- §4.4 -/
theorem eventually_exists_isOuterSolution {y : ℝ → ℝ} {D : ℝ} (hL₁ : 0 < L₁) (hL₂ : 0 < L₂)
    (hq : ∀ x ∈ Icc (-L₁) L₂, x ≠ 0 → q x = c / x + r x) (hr : ContinuousOn r (Icc (-L₁) L₂))
    (hy : IsOuterSolution q y L₁ L₂ D) :
    ∀ᶠ l in 𝓝 (0 : ℝ), ∃ z E, IsOuterSolution (fun x ↦ q x + l) z L₁ L₂ E := by
  sorry

/-- §4.4 -/
theorem hasDerivAt_jump (hL₁ : 0 < L₁) (hL₂ : 0 < L₂)
    (hq : ∀ x ∈ Icc (-L₁) L₂, x ≠ 0 → q x = c / x + r x) (hr : ContinuousOn r (Icc (-L₁) L₂))
    {y : ℝ → ℝ → ℝ} {D : ℝ → ℝ} {κ : ℝ}
    (hy : ∀ᶠ l in 𝓝 κ, IsOuterSolution (fun x ↦ q x + l) (y l) L₁ L₂ (D l)) :
    HasDerivAt D (-∫ x in (-L₁)..L₂, y κ x ^ 2) κ := by
  sorry

end Pole

end TauCetiRoadmap.QuadraticFunctionalsWithSingularEndpoints
