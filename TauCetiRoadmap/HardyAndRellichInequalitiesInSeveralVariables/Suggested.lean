module

public import Mathlib

/-!
# Hardy and Rellich inequalities in several variables: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, every numbered target of the README. The conventions of the README are
used throughout. The space is a finite-dimensional real inner product space `E` with its
Lebesgue measure `volume`, and `n = Module.finrank ℝ E` is its dimension, used as a real number
in exponents and constants. Integrals of nonnegative quantities are lower Lebesgue integrals in
`ℝ≥0∞`; the gradient of `u` at `x` is the Fréchet derivative `fderiv ℝ u x` with its operator
norm, which for a real-valued `u` is the Euclidean length of the gradient. The implementation
namespace of the README is `TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory Set Module
open scoped ENNReal

namespace TauCetiRoadmap.HardyAndRellichInequalitiesInSeveralVariables

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: Hardy's inequality with power weights -/

section Hardy

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- 1.1: Hardy's inequality with power weights in `E`: for `p ≥ 1`, a real `s` and a `C¹`
function `u`, either compactly supported with `p < n + s`, or vanishing near the origin with
`p > n + s`, `∫ |u|^p |x|^(s - p) ≤ (p / |n + s - p|)^p ∫ |∇u|^p |x|^s`. -/
theorem hardy_le {p s : ℝ} (hp : 1 ≤ p) {u : E → F} (hu : ContDiff ℝ 1 u)
    (h : (p < finrank ℝ E + s ∧ HasCompactSupport u) ∨
      (finrank ℝ E + s < p ∧ (0 : E) ∉ tsupport u)) :
    ∫⁻ x, ‖u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ (s - p)) ≤
      ENNReal.ofReal ((p / |finrank ℝ E + s - p|) ^ p) *
        ∫⁻ x, ‖fderiv ℝ u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ s) := by
  sorry

/-- 1.2: for `p > 1` the inequality of 1.1 is strict for every nonzero compactly supported `u`
in its range of validity. -/
theorem hardy_lt [Nontrivial E] {p s : ℝ} (hp : 1 < p) {u : E → F} (hu : ContDiff ℝ 1 u)
    (hc : HasCompactSupport u) (hu0 : u ≠ 0)
    (h : p < finrank ℝ E + s ∨ (finrank ℝ E + s < p ∧ (0 : E) ∉ tsupport u)) :
    ∫⁻ x, ‖u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ (s - p)) <
      ENNReal.ofReal ((p / |finrank ℝ E + s - p|) ^ p) *
        ∫⁻ x, ‖fderiv ℝ u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ s) := by
  sorry

/-- 1.3: the constant `(p / |n + s - p|)^p` is best possible, already for smooth real-valued
functions supported in a compact subset of `E ∖ {0}`, for every `p ≥ 1` with `p ≠ n + s`. -/
theorem hardy_sharp [Nontrivial E] {p s : ℝ} (hp : 1 ≤ p) (hps : p ≠ finrank ℝ E + s)
    {c : ℝ≥0∞} (hc : c < ENNReal.ofReal ((p / |finrank ℝ E + s - p|) ^ p)) :
    ∃ u : E → ℝ, ContDiff ℝ (⊤ : ℕ∞) u ∧ HasCompactSupport u ∧ (0 : E) ∉ tsupport u ∧
      c * ∫⁻ x, ‖fderiv ℝ u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ s) <
        ∫⁻ x, ‖u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ (s - p)) := by
  sorry

/-- 1.4: in the critical case `p = n + s` no inequality of the form of 1.1 holds, even for
smooth functions supported in a compact subset of `E ∖ {0}`. -/
theorem hardy_critical_unbounded [Nontrivial E] {p s : ℝ} (hp : 0 < p)
    (hps : p = finrank ℝ E + s) {C : ℝ≥0∞} (hC : C ≠ ⊤) :
    ∃ u : E → ℝ, ContDiff ℝ (⊤ : ℕ∞) u ∧ HasCompactSupport u ∧ (0 : E) ∉ tsupport u ∧
      C * ∫⁻ x, ‖fderiv ℝ u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ s) <
        ∫⁻ x, ‖u x‖ₑ ^ p * ENNReal.ofReal (‖x‖ ^ (s - p)) := by
  sorry

end Hardy

/-! ## Layer 2: the ground state substitution -/

section GroundState

/-- 2.1: the ground state identity: for a real `C¹` function `u` supported in a compact subset
of `E ∖ {0}`, `∫ |∇u|² - ((n - 2)/2)² ∫ u²/|x|² = ∫ |x|^(2 - n) |∇(|x|^((n - 2)/2) u)|²`. -/
theorem groundState_identity {u : E → ℝ} (hu : ContDiff ℝ 1 u) (hc : HasCompactSupport u)
    (h0 : (0 : E) ∉ tsupport u) :
    (∫ x, ‖fderiv ℝ u x‖ ^ 2) - (((finrank ℝ E : ℝ) - 2) / 2) ^ 2 * ∫ x, u x ^ 2 / ‖x‖ ^ 2 =
      ∫ x, ‖x‖ ^ (2 - (finrank ℝ E : ℝ)) *
        ‖fderiv ℝ (fun y ↦ ‖y‖ ^ (((finrank ℝ E : ℝ) - 2) / 2) * u y) x‖ ^ 2 := by
  sorry

/-- 2.2: Hardy's inequality with a logarithmic remainder in the ball of radius `R`: for a real
`C¹` function `u` supported in a compact subset of `B_R ∖ {0}`,
`((n - 2)/2)² ∫ u²/|x|² + (1/4) ∫ u²/(|x|² log²(R/|x|)) ≤ ∫ |∇u|²`. -/
theorem hardy_log_remainder {R : ℝ} {u : E → ℝ} (hu : ContDiff ℝ 1 u)
    (hc : HasCompactSupport u) (h0 : (0 : E) ∉ tsupport u)
    (hR : tsupport u ⊆ Metric.ball 0 R) :
    (((finrank ℝ E : ℝ) - 2) / 2) ^ 2 * (∫ x, u x ^ 2 / ‖x‖ ^ 2) +
        1 / 4 * ∫ x, u x ^ 2 / (‖x‖ ^ 2 * Real.log (R / ‖x‖) ^ 2) ≤
      ∫ x, ‖fderiv ℝ u x‖ ^ 2 := by
  sorry

end GroundState

/-! ## Layer 3: Rellich's inequality -/

section Rellich

/-- 3.1: Rellich's inequality: for `n ≥ 5` and a real compactly supported `C²` function `u`,
`(n (n - 4)/4)² ∫ u²/|x|⁴ ≤ ∫ (Δu)²`. -/
theorem rellich_le (hn : 5 ≤ finrank ℝ E) {u : E → ℝ} (hu : ContDiff ℝ 2 u)
    (hc : HasCompactSupport u) :
    ENNReal.ofReal (((finrank ℝ E : ℝ) * (finrank ℝ E - 4) / 4) ^ 2) *
        ∫⁻ x, ‖u x‖ₑ ^ 2 / ‖x‖ₑ ^ 4 ≤
      ∫⁻ x, ‖Laplacian.laplacian u x‖ₑ ^ 2 := by
  sorry

/-- 3.2: the constant `(n (n - 4)/4)²` in Rellich's inequality is best possible, already for
smooth functions supported in a compact subset of `E ∖ {0}`. -/
theorem rellich_sharp (hn : 5 ≤ finrank ℝ E) {c : ℝ≥0∞}
    (hc : ENNReal.ofReal (((finrank ℝ E : ℝ) * (finrank ℝ E - 4) / 4) ^ 2) < c) :
    ∃ u : E → ℝ, ContDiff ℝ (⊤ : ℕ∞) u ∧ HasCompactSupport u ∧ (0 : E) ∉ tsupport u ∧
      ∫⁻ x, ‖Laplacian.laplacian u x‖ₑ ^ 2 < c * ∫⁻ x, ‖u x‖ₑ ^ 2 / ‖x‖ₑ ^ 4 := by
  sorry

end Rellich

/-! ## Layer 4: the distance to the boundary of a convex domain -/

section Convex

/-- 4.1: Hardy's inequality for the distance to the boundary of an open convex set `Ω`: for
`p > 1` and a real `C¹` function `u` with `tsupport u ⊆ Ω`,
`∫_Ω (|u| / d_Ω)^p ≤ (p/(p - 1))^p ∫_Ω |∇u|^p`, where `d_Ω(x)` is the distance from `x` to the
complement of `Ω`. -/
theorem hardy_convex_le {Ω : Set E} (hΩ : IsOpen Ω) (hΩc : Convex ℝ Ω) {p : ℝ} (hp : 1 < p)
    {u : E → ℝ} (hu : ContDiff ℝ 1 u) (hs : tsupport u ⊆ Ω) :
    ∫⁻ x in Ω, (‖u x‖ₑ / Metric.infEDist x Ωᶜ) ^ p ≤
      ENNReal.ofReal ((p / (p - 1)) ^ p) * ∫⁻ x in Ω, ‖fderiv ℝ u x‖ₑ ^ p := by
  sorry

end Convex

end TauCetiRoadmap.HardyAndRellichInequalitiesInSeveralVariables
