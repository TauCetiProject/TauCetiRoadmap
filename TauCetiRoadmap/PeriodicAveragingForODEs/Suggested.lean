module

public import Mathlib.Analysis.ODE.Gronwall
public import Mathlib.Analysis.Calculus.ParametricIntegral
public import Mathlib.MeasureTheory.Integral.Average
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import TauCeti.Analysis.ODE.GlobalSolution

/-!
# Periodic averaging: suggested interfaces

**This file is not the roadmap.** `README.md` is the definitive specification.
These definitions and admitted signatures illustrate selected interfaces; they are
not an exhaustive checklist. The `sorry` declarations are targets, not proved results.
The averaged trajectory uses the existing Tau Ceti global solution API.
-/

public section

open MeasureTheory Set
open scoped NNReal

namespace PeriodicAveraging

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

noncomputable def mean (P : ℝ) (h : ℝ → E) : E :=
  ⨍ t in Ioc 0 P, h t

omit [CompleteSpace E] in
theorem mean_eq_intervalIntegral {P : ℝ} (hP : 0 < P) (h : ℝ → E) :
    mean P h = P⁻¹ • ∫ t in (0 : ℝ)..P, h t := by
  rw [mean, setAverage_eq, intervalIntegral.integral_of_le hP.le]
  simp [Real.volume_real_Ioc, hP.le]

noncomputable def primitive (P : ℝ) (h : ℝ → E) (t : ℝ) : E :=
  ∫ s in (0 : ℝ)..t, h s - mean P h

noncomputable def centeredPrimitive (P : ℝ) (h : ℝ → E) (t : ℝ) : E :=
  primitive P h t - mean P (primitive P h)

theorem primitive_periodic {P : ℝ} (hP : 0 < P) {h : ℝ → E}
    (hc : Continuous h) (hp : Function.Periodic h P) :
    Function.Periodic (primitive P h) P := by
  sorry

theorem hasDerivAt_centeredPrimitive {P : ℝ} (hP : 0 < P) {h : ℝ → E}
    (hc : Continuous h) (t : ℝ) :
    HasDerivAt (centeredPrimitive P h) (h t - mean P h) t := by
  sorry

theorem centeredPrimitive_antiperiodic {P : ℝ} (hP : 0 < P) {h : ℝ → E}
    (hc : Continuous h) (ha : ∀ t, h (t + P / 2) = -h t) :
    ∀ t, centeredPrimitive P h (t + P / 2) = -centeredPrimitive P h t := by
  sorry

noncomputable def averagedField (P : ℝ) (f : ℝ → E → E) (x : E) : E :=
  mean P (fun t => f t x)

theorem averagedField_lipschitz {P : ℝ} (hP : 0 < P) {f : ℝ → E → E}
    (hc : Continuous (Function.uncurry f)) {L : ℝ≥0}
    (hL : ∀ t, LipschitzWith L (f t)) :
    LipschitzWith L (averagedField P f) := by
  sorry

noncomputable def averagedTrajectory (P : ℝ) (f : ℝ → E → E) {L : ℝ≥0}
    (hL : LipschitzWith L (averagedField P f)) (x₀ : E) : ℝ → E :=
  ODE.globalSolution (averagedField P f) hL x₀

noncomputable def corrector (P : ℝ) (f : ℝ → E → E) (α t : ℝ) (x : E) : E :=
  ∫ s in (0 : ℝ)..t, f (α + s) x - averagedField P f x

theorem exists_global_timeDependent [FiniteDimensional ℝ E] {f : ℝ → E → E}
    (hc : Continuous (Function.uncurry f)) {L : ℝ≥0}
    (hL : ∀ t, LipschitzWith L (f t)) {M : ℝ} (hM : 0 ≤ M)
    (hb : ∀ t x, ‖f t x‖ ≤ M) (x₀ : E) :
    ∃ x : ℝ → E, x 0 = x₀ ∧ ∀ t, HasDerivAt x (f t (x t)) t := by
  sorry

/-- PA3.3, with a Lipschitz witness for the average produced by PA2.1.
The given derivative D is actual state-derivative data, not a proxy assumption. -/
theorem averaging_bound [FiniteDimensional ℝ E] {P : ℝ} (hP : 0 < P)
    {f : ℝ → E → E} {D : ℝ → E → E →L[ℝ] E}
    (hc : Continuous (Function.uncurry f)) (hDc : Continuous (Function.uncurry D))
    (hD : ∀ t x, HasFDerivAt (f t) (D t x) x)
    (hp : ∀ x, Function.Periodic (fun t => f t x) P)
    {M : ℝ} (hM : 0 ≤ M) {L : ℝ≥0}
    (hb : ∀ t x, ‖f t x‖ ≤ M) (hDb : ∀ t x, ‖D t x‖ ≤ (L : ℝ))
    (havg : LipschitzWith L (averagedField P f))
    {ε H : ℝ} (hε : 0 < ε) (hH : 0 ≤ H) (α : ℝ) (x₀ : E)
    {x : ℝ → E} (hx₀ : x 0 = x₀)
    (hx : ∀ t, HasDerivAt x (f (α + t / ε) (x t)) t) :
    ∀ t ∈ Icc 0 H,
      ‖x t - averagedTrajectory P f havg x₀ t‖ ≤
        ε * (2 * P * M + 4 * P * (L : ℝ) * M * H * Real.exp ((L : ℝ) * H)) := by
  sorry

/-- Exact removal of additive fast forcing, before any asymptotic claim. -/
theorem remove_fast_forcing {F : ℝ → E → E} {g G theta : ℝ → E}
    {ω α : ℝ} (hG : ∀ t, HasDerivAt G (g t) t)
    (htheta : ∀ t, HasDerivAt theta
      (F (α + ω * t) (theta t) + ω • g (α + ω * t)) t) :
    ∀ t, HasDerivAt (fun s => theta s - G (α + ω * s))
      (F (α + ω * t) (theta t)) t := by
  sorry

end PeriodicAveraging
