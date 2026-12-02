module

public import Mathlib.Analysis.ODE.Gronwall
public import Mathlib.Analysis.Calculus.ParametricIntegral
public import Mathlib.MeasureTheory.Integral.Average
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import TauCeti.Analysis.ODE.GlobalSolution
public import TauCeti.Dynamics.Flow.OfLipschitz

/-!
# Periodic averaging: suggested interfaces

**This file is not the roadmap.** `README.md` is the definitive specification.
These definitions and admitted signatures illustrate selected interfaces; they are
not an exhaustive checklist. The `sorry` declarations are targets, not proved results.
The averaged trajectory uses the existing Tau Ceti `flowOfLipschitz` API.
-/

public section

open MeasureTheory Set
open scoped NNReal

namespace PeriodicAveraging

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Native normalized average on one period. -/
noncomputable def mean (P : ℝ) (h : ℝ → E) : E :=
  ⨍ t in Ioc 0 P, h t

omit [CompleteSpace E] in
/-- Sanity check: the normalized average agrees with the interval formula. -/
theorem mean_eq_intervalIntegral {P : ℝ} (hP : 0 < P) (h : ℝ → E) :
    mean P h = P⁻¹ • ∫ t in (0 : ℝ)..P, h t := by
  rw [mean, setAverage_eq, intervalIntegral.integral_of_le hP.le]
  simp [Real.volume_real_Ioc, hP.le]

/-- The zero-at-origin primitive of the oscillatory part. -/
noncomputable def primitive (P : ℝ) (h : ℝ → E) (t : ℝ) : E :=
  ∫ s in (0 : ℝ)..t, h s - mean P h

/-- The primitive with its period average subtracted. -/
noncomputable def centeredPrimitive (P : ℝ) (h : ℝ → E) (t : ℝ) : E :=
  primitive P h t - mean P (primitive P h)

/-- PA1.2: zero mean makes the primitive periodic. -/
theorem primitive_periodic {P : ℝ} (hP : 0 < P) {h : ℝ → E}
    (hc : Continuous h) (hp : Function.Periodic h P) :
    Function.Periodic (primitive P h) P := by
  sorry

/-- Sanity check: centering does not change the fundamental-theorem derivative. -/
theorem hasDerivAt_centeredPrimitive {P : ℝ} {h : ℝ → E}
    (hc : Continuous h) (t : ℝ) :
    HasDerivAt (centeredPrimitive P h) (h t - mean P h) t := by
  exact ((hc.sub continuous_const).integral_hasStrictDerivAt 0 t).hasDerivAt.sub_const _

/-- PA1.3: the centered primitive preserves half-period antisymmetry. -/
theorem centeredPrimitive_antiperiodic {P : ℝ} (hP : 0 < P) {h : ℝ → E}
    (hc : Continuous h) (ha : ∀ t, h (t + P / 2) = -h t) :
    ∀ t, centeredPrimitive P h (t + P / 2) = -centeredPrimitive P h t := by
  sorry

/-- Average the field while holding the state fixed. -/
noncomputable def averagedField (P : ℝ) (f : ℝ → E → E) (x : E) : E :=
  mean P (fun t => f t x)

/-- PA2.1: averaging preserves the uniform state Lipschitz constant. -/
theorem averagedField_lipschitz {P : ℝ} (hP : 0 < P) {f : ℝ → E → E}
    (hc : Continuous (Function.uncurry f)) {L : ℝ≥0}
    (hL : ∀ t, LipschitzWith L (f t)) :
    LipschitzWith L (averagedField P f) := by
  sorry

/-- The averaged trajectory is an orbit of the existing native flow. -/
noncomputable def averagedTrajectory (P : ℝ) (f : ℝ → E → E) {L : ℝ≥0}
    (hL : LipschitzWith L (averagedField P f)) (x₀ : E) : ℝ → E :=
  fun t => TauCeti.flowOfLipschitz (averagedField P f) hL t x₀

/-- PA3.1: the phase-dependent corrector, zero at time zero. -/
noncomputable def corrector (P : ℝ) (f : ℝ → E → E) (α t : ℝ) (x : E) : E :=
  ∫ s in (0 : ℝ)..t, f (α + s) x - averagedField P f x

/-- PA2.2: the bounded continuous-time specialization of
DiracScatteringAndNonlinearFourierTransform §1.7, with displacement and uniqueness. -/
theorem exists_global_timeDependent {f : ℝ → E → E}
    (hc : Continuous (Function.uncurry f)) {L : ℝ≥0}
    (hL : ∀ t, LipschitzWith L (f t)) {M : ℝ}
    (hb : ∀ t x, ‖f t x‖ ≤ M) (x₀ : E) :
    ∃ x : ℝ → E, x 0 = x₀ ∧ (∀ t, HasDerivAt x (f t (x t)) t) ∧
      (∀ s t, ‖x t - x s‖ ≤ M * |t-s|) ∧
      (∀ y : ℝ → E, y 0 = x₀ → (∀ t, HasDerivAt y (f t (y t)) t) → y = x) := by
  sorry

/-- PA3.0: comparison from bounded actual corrector derivatives, without periodicity. -/
theorem bounded_corrector_bound
    {f U : ℝ → E → E} {F : E → E} {DU : ℝ → E → E →L[ℝ] E}
    (hf : Continuous (Function.uncurry f))
    (hU : Continuous (Function.uncurry U))
    (hDU : Continuous (Function.uncurry DU))
    (hUt : ∀ t x, HasDerivAt (fun s => U s x) (f t x - F x) t)
    (hUx : ∀ t x, HasFDerivAt (U t) (DU t x) x)
    (hU₀ : ∀ x, U 0 x = 0)
    {L M K J : ℝ≥0} (hfL : ∀ t, LipschitzWith L (f t))
    (hFL : LipschitzWith L F) (hFM : ∀ x, ‖F x‖ ≤ (M : ℝ))
    (hUK : ∀ t x, ‖U t x‖ ≤ (K : ℝ))
    (hUJ : ∀ t x, ‖DU t x‖ ≤ (J : ℝ))
    {ε H : ℝ} (hε : 0 < ε) (hH : 0 ≤ H)
    {x z : ℝ → E} (hx₀ : x 0 = z 0)
    (hx : ∀ t, HasDerivAt x (f (t / ε) (x t)) t)
    (hz : ∀ t, HasDerivAt z (F (z t)) t) :
    ∀ t ∈ Icc 0 H,
      ‖x t - z t‖ ≤ ε * ((K : ℝ) +
        ((L : ℝ) * K + (J : ℝ) * M) * H * Real.exp ((L : ℝ) * H)) := by
  sorry

/-- PA3.3, with a Lipschitz witness for the average produced by PA2.1.
The given derivative D is actual state-derivative data, not a proxy assumption. -/
theorem averaging_bound [FiniteDimensional ℝ E] {P : ℝ} (hP : 0 < P)
    {f : ℝ → E → E} {D : ℝ → E → E →L[ℝ] E}
    (hc : Continuous (Function.uncurry f)) (hDc : Continuous (Function.uncurry D))
    (hD : ∀ t x, HasFDerivAt (f t) (D t x) x)
    (hp : ∀ x, Function.Periodic (fun t => f t x) P)
    {M : ℝ} {L : ℝ≥0}
    (hb : ∀ t x, ‖f t x‖ ≤ M) (hDb : ∀ t x, ‖D t x‖ ≤ (L : ℝ))
    (havg : LipschitzWith L (averagedField P f))
    {ε H : ℝ} (hε : 0 < ε) (hH : 0 ≤ H) (α : ℝ) (x₀ : E)
    {x : ℝ → E} (hx₀ : x 0 = x₀)
    (hx : ∀ t, HasDerivAt x (f (α + t / ε) (x t)) t) :
    ∀ t ∈ Icc 0 H,
      ‖x t - averagedTrajectory P f havg x₀ t‖ ≤
        ε * (2 * P * M + 4 * P * (L : ℝ) * M * H * Real.exp ((L : ℝ) * H)) := by
  sorry

omit [CompleteSpace E] in
/-- Sanity check: chain-rule removal of additive fast forcing, for every real frequency. -/
theorem remove_fast_forcing {F : ℝ → E → E} {g G theta : ℝ → E}
    {ω α : ℝ} (hG : ∀ t, HasDerivAt G (g t) t)
    (htheta : ∀ t, HasDerivAt theta
      (F (α + ω * t) (theta t) + ω • g (α + ω * t)) t) :
    ∀ t, HasDerivAt (fun s => theta s - G (α + ω * s))
      (F (α + ω * t) (theta t)) t := by
  intro t
  exact ((htheta t).sub ((hG _).scomp t
    (((hasDerivAt_id t).const_mul ω).const_add α))).congr_deriv (by simp)

/-- PA4.3: the field after subtracting the fast periodic displacement. -/
noncomputable def transformedField (F : ℝ → E → E) (G : ℝ → E) (t : ℝ) (x : E) : E :=
  F t (x + G t)

/-- PA4.3: quantitative reconstruction, with the averaged transformed field and
the shifted initial value explicitly specified. -/
theorem reconstruction_bound [FiniteDimensional ℝ E] {P : ℝ} (hP : 0 < P)
    {F : ℝ → E → E} {D : ℝ → E → E →L[ℝ] E} {g G theta : ℝ → E}
    (hc : Continuous (Function.uncurry F)) (hDc : Continuous (Function.uncurry D))
    (hD : ∀ t x, HasFDerivAt (F t) (D t x) x)
    (hp : ∀ x, Function.Periodic (fun t => F t x) P)
    (hGp : Function.Periodic G P) (hG : ∀ t, HasDerivAt G (g t) t)
    {M : ℝ} {L : ℝ≥0} (hb : ∀ t x, ‖F t x‖ ≤ M)
    (hDb : ∀ t x, ‖D t x‖ ≤ (L : ℝ))
    (havg : LipschitzWith L (averagedField P (transformedField F G)))
    {ω H : ℝ} (hω : 0 < ω) (hH : 0 ≤ H) (α : ℝ)
    (htheta : ∀ t, HasDerivAt theta
      (F (α + ω * t) (theta t) + ω • g (α + ω * t)) t) :
    ∀ t ∈ Icc 0 H,
      ‖theta t - (averagedTrajectory P (transformedField F G) havg
        (theta 0 - G α) t + G (α + ω * t))‖ ≤
      ω⁻¹ * (2 * P * M + 4 * P * (L : ℝ) * M * H * Real.exp ((L : ℝ) * H)) := by
  sorry

end PeriodicAveraging
