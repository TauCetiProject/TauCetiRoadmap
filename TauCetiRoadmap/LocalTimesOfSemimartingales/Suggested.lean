import Mathlib.Analysis.Calculus.ContDiff.Defs
import Mathlib.MeasureTheory.Measure.Haar.OfBasis
import Mathlib.MeasureTheory.Measure.Stieltjes
import Mathlib.Probability.Martingale.Basic
import Mathlib.Probability.Process.LocalProperty
import Mathlib.Topology.EMetricSpace.BoundedVariation

/-!
# Local times of semimartingales: target signatures

The roadmap is `README.md`; this file is not the roadmap, nor an exhaustive checklist. It states
the roadmap's headline theorems against the pinned Mathlib, each with `sorry`, together with the
few definitions their statements need, each with a real body.

The stochastic integral against a semimartingale and its brackets are built by the roadmap
SemimartingaleIntegration and are not at the pins, and copying them would take several pages of
definitions (control processes, the Émery topology, the class `L(X)`). The statements are
therefore made against a hypothesis-bearing structure, `SemimartingaleCalculus`: for a real
process `X` on time `ℝ≥0` it carries a map `integral g` standing for the stochastic integral
`∫ g(X₋) dX` of the locally bounded Borel integrands `g`, and a random measure `qvc` standing for
the continuous part `d[X]ᶜ` of the quadratic variation, together with the properties of these
objects that SemimartingaleIntegration and StochasticCalculus state (README, §1.1), on a filtration
that is right-continuous and complete for `P`, the standing hypotheses of SemimartingaleIntegration.
A real càdlàg semimartingale with its integral and bracket provides such a structure; the targets
are stated for every such structure. No other roadmap's definitions are copied.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.LocalTimesOfSemimartingales

/-! ## Layer 1: Convex functions of a semimartingale -/

/-- §1.1 The left derivative `f′₋(x)`, the derivative of `f` at `x` within `(-∞, x)`. -/
def leftDeriv (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  derivWithin f (Iio x) x

/-- §1.1 Admissible integrands: Borel functions bounded on bounded sets. -/
def IsLocallyBoundedBorel (g : ℝ → ℝ) : Prop :=
  Measurable g ∧ ∀ R : ℝ, ∃ C : ℝ, ∀ x, |x| ≤ R → |g x| ≤ C

/-- §1.1 The jump sum `∑_{s ≤ t} (f(X_s) - f(X_{s-}) - f′₋(X_{s-}) ΔX_s)` of a convex function
along a path, with `X_{s-}` the left limit of the path (equal to `X_0` at `s = 0`). -/
def convexJumpSum {Ω : Type*} (f : ℝ → ℝ) (X : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  ∑' s : Iic t, (f (X s ω) - f (Function.leftLim (X · ω) (s : ℝ≥0))
    - leftDeriv f (Function.leftLim (X · ω) (s : ℝ≥0))
      * (X s ω - Function.leftLim (X · ω) (s : ℝ≥0)))

/-- §1.1 **The calculus of a real càdlàg semimartingale**, as a hypothesis-bearing structure.
`integral g` stands for the stochastic integral `t ↦ ∫_(0,t] g(X_{s-}) dX_s` of
SemimartingaleIntegration §5.3 and `qvc ω` for the random measure `d[X]ᶜ` of the continuous part
of the quadratic variation (SemimartingaleIntegration §§8.2–8.3). The fields are the standing
hypotheses of SemimartingaleIntegration (a right-continuous filtration, complete for `P`) and
properties those objects have: SemimartingaleIntegration §5.3 (linearity), §5.4 (jumps, stopping
and locality, dominated convergence), §§8.2–8.3 (`[X]ᶜ` without atoms, summable squared jumps),
§9.1 (Itô's formula, written with `[X]ᶜ`), §§5.6, 8.2, 8.5 (integrals against a continuous local
martingale), and StochasticCalculus §3.5 (stochastic Fubini). -/
structure SemimartingaleCalculus {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (𝓕 : Filtration ℝ≥0 mΩ) (P : Measure Ω) (X : ℝ≥0 → Ω → ℝ) where
  /-- The stochastic integral `∫ g(X₋) dX`. -/
  integral : (ℝ → ℝ) → ℝ≥0 → Ω → ℝ
  /-- The measure `d[X]ᶜ` of the continuous part of the quadratic variation. -/
  qvc : Ω → Measure ℝ≥0
  isRightContinuous : 𝓕.IsRightContinuous
  isComplete : 𝓕.IsComplete P
  stronglyAdapted : StronglyAdapted 𝓕 X
  isCadlag : ∀ ω, IsCadlag (X · ω)
  isCadlag_integral : ∀ g, IsLocallyBoundedBorel g → ∀ ω, IsCadlag (integral g · ω)
  integral_zero : ∀ g, IsLocallyBoundedBorel g → ∀ᵐ ω ∂P, integral g 0 ω = 0
  integral_jump : ∀ g, IsLocallyBoundedBorel g → ∀ᵐ ω ∂P, ∀ t : ℝ≥0,
    integral g t ω - Function.leftLim (integral g · ω) t
      = g (Function.leftLim (X · ω) t) * (X t ω - Function.leftLim (X · ω) t)
  integral_add_smul : ∀ g h (c : ℝ), IsLocallyBoundedBorel g → IsLocallyBoundedBorel h →
    ∀ᵐ ω ∂P, ∀ t, integral (fun x ↦ g x + c * h x) t ω = integral g t ω + c * integral h t ω
  integral_congr : ∀ g h, IsLocallyBoundedBorel g → IsLocallyBoundedBorel h →
    ∀ (u : ℝ≥0) (τ : Ω → WithTop ℝ≥0), IsStoppingTime 𝓕 τ →
    (∀ ω (s : ℝ≥0), u < s → (s : WithTop ℝ≥0) ≤ τ ω →
      g (Function.leftLim (X · ω) s) = h (Function.leftLim (X · ω) s)) →
    ∀ᵐ ω ∂P, ∀ t, u ≤ t → (t : WithTop ℝ≥0) ≤ τ ω →
      integral g t ω - integral g u ω = integral h t ω - integral h u ω
  tendstoInMeasure_integral : ∀ (g : ℕ → ℝ → ℝ) (g₀ : ℝ → ℝ),
    (∀ n, IsLocallyBoundedBorel (g n)) → IsLocallyBoundedBorel g₀ →
    (∀ R : ℝ, ∃ C : ℝ, ∀ n x, |x| ≤ R → |g n x| ≤ C) →
    (∀ x, Tendsto (fun n ↦ g n x) atTop (𝓝 (g₀ x))) →
    ∀ t, TendstoInMeasure P (fun n ↦ integral (g n) t) atTop (integral g₀ t)
  qvc_Iic_lt_top : ∀ ω t, qvc ω (Iic t) < ∞
  qvc_singleton : ∀ ω s, qvc ω {s} = 0
  summable_sq_jump : ∀ᵐ ω ∂P, ∀ t : ℝ≥0,
    Summable (fun s : Iic t ↦ (X s ω - Function.leftLim (X · ω) (s : ℝ≥0)) ^ 2)
  ito : ∀ f : ℝ → ℝ, ContDiff ℝ 2 f → ∀ᵐ ω ∂P, ∀ t : ℝ≥0,
    f (X t ω) = f (X 0 ω) + integral (deriv f) t ω
      + (∫ s in Ioc 0 t, deriv (deriv f) (X s ω) ∂qvc ω) / 2
      + ∑' s : Iic t, (f (X s ω) - f (Function.leftLim (X · ω) (s : ℝ≥0))
        - deriv f (Function.leftLim (X · ω) (s : ℝ≥0))
          * (X s ω - Function.leftLim (X · ω) (s : ℝ≥0)))
  isLocalMartingale_integral : (∀ ω, Continuous (X · ω)) →
    Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P →
    ∀ g, Measurable g → (∃ C : ℝ, ∀ x, |g x| ≤ C) →
      Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 (integral g) P ∧
      Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕
        (fun t ω ↦ integral g t ω ^ 2 - ∫ s in Ioc 0 t, g (X s ω) ^ 2 ∂qvc ω) P
  fubini : ∀ (μ : Measure ℝ) [IsFiniteMeasure μ] (h : ℝ → ℝ → ℝ),
    Measurable (Function.uncurry h) → (∃ C : ℝ, ∀ a x, |h a x| ≤ C) →
    ∃ J : ℝ → ℝ≥0 → Ω → ℝ, Measurable (fun p : ℝ × ℝ≥0 × Ω ↦ J p.1 p.2.1 p.2.2) ∧
      (∀ a, ∀ᵐ ω ∂P, ∀ t, J a t ω = integral (h a) t ω) ∧
      ∀ t, ∀ᵐ ω ∂P, integral (fun x ↦ ∫ a, h a x ∂μ) t ω = ∫ a, J a t ω ∂μ

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ℝ≥0 mΩ} {P : Measure Ω}
  {X : ℝ≥0 → Ω → ℝ}

/-- §1.5 The continuous part `A^f_t = f(X_t) - f(X_0) - ∫_(0,t] f′₋(X₋) dX - ∑_{s ≤ t} (jumps)`
of the increasing process of a convex function of `X`. -/
def convexContinuousPart (S : SemimartingaleCalculus 𝓕 P X) (f : ℝ → ℝ) (t : ℝ≥0) (ω : Ω) :
    ℝ :=
  f (X t ω) - f (X 0 ω) - S.integral (leftDeriv f) t ω - convexJumpSum f X t ω

/-- §1.2 **Meyer's decomposition of a convex function of a semimartingale**: for convex `f`,
`f(X_t) - ∫_(0,t] f′₋(X₋) dX` is almost surely increasing in `t`. -/
theorem monotone_sub_integral_leftDeriv (S : SemimartingaleCalculus 𝓕 P X) {f : ℝ → ℝ}
    (hf : ConvexOn ℝ univ f) :
    ∀ᵐ ω ∂P, Monotone (fun t ↦ f (X t ω) - S.integral (leftDeriv f) t ω) := by
  sorry

/-- §1.3 **The integral over a level set has finite variation**: `∫ 1{X₋ = a} dX` has almost
surely locally bounded variation. -/
theorem locallyBoundedVariationOn_integral_indicator (S : SemimartingaleCalculus 𝓕 P X) (a : ℝ) :
    ∀ᵐ ω ∂P, LocallyBoundedVariationOn
      (fun t ↦ S.integral (({a} : Set ℝ).indicator fun _ ↦ 1) t ω) univ := by
  sorry

/-- §1.4 **A continuous local martingale spends no integral at a level**: `∫ 1{X = a} dX = 0`. -/
theorem integral_indicator_singleton_eq_zero (S : SemimartingaleCalculus 𝓕 P X)
    [IsProbabilityMeasure P] (hc : ∀ ω, Continuous (X · ω)) (hX : Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P) (a : ℝ) :
    ∀ᵐ ω ∂P, ∀ t, S.integral (({a} : Set ℝ).indicator fun _ ↦ 1) t ω = 0 := by
  sorry

/-- §1.5 **The generalized Itô formula for convex functions**: for convex `f`, the process
`convexContinuousPart S f` is almost surely continuous, increasing and null at `0`. -/
theorem convexContinuousPart_continuous_monotone (S : SemimartingaleCalculus 𝓕 P X) {f : ℝ → ℝ}
    (hf : ConvexOn ℝ univ f) :
    ∀ᵐ ω ∂P, Continuous (convexContinuousPart S f · ω) ∧
      Monotone (convexContinuousPart S f · ω) ∧ convexContinuousPart S f 0 ω = 0 := by
  sorry

/-! ## Layer 2: The local time at a level -/

/-- §2.1 The **local time** `L^a` of `X` at the level `a`, defined by Tanaka's formula
`|X_t - a| = |X_0 - a| + ∫_(0,t] sgn(X₋ - a) dX + L^a_t + J^a_t`, with `sgn(x) = 1` for `x > 0`
and `sgn(x) = -1` for `x ≤ 0` and `J^a` the jump sum of `x ↦ |x - a|`. -/
def localTime (S : SemimartingaleCalculus 𝓕 P X) (a : ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  convexContinuousPart S (fun x ↦ |x - a|) t ω

/-- §2.1 **Tanaka's formulas for the positive and negative parts**:
`(X_t - a)⁺ = (X_0 - a)⁺ + ∫ 1{X₋ > a} dX + L^a_t / 2 + J^a_t / 2` and
`(X_t - a)⁻ = (X_0 - a)⁻ - ∫ 1{X₋ ≤ a} dX + L^a_t / 2 + J^a_t / 2`. -/
theorem posPart_negPart_eq_localTime (S : SemimartingaleCalculus 𝓕 P X) (a : ℝ) :
    ∀ᵐ ω ∂P, ∀ t : ℝ≥0,
      max (X t ω - a) 0 = max (X 0 ω - a) 0 + S.integral ((Ioi a).indicator fun _ ↦ 1) t ω
        + localTime S a t ω / 2 + convexJumpSum (fun x ↦ |x - a|) X t ω / 2 ∧
      max (a - X t ω) 0 = max (a - X 0 ω) 0 - S.integral ((Iic a).indicator fun _ ↦ 1) t ω
        + localTime S a t ω / 2 + convexJumpSum (fun x ↦ |x - a|) X t ω / 2 := by
  sorry

/-- §2.2 **The local time grows only at the level**: the measure `dL^a` on `ℝ≥0` does not charge
the times `s` with `X_s ≠ a` or `X_{s-} ≠ a`. -/
theorem localTime_measure_eq_zero (S : SemimartingaleCalculus 𝓕 P X) (a : ℝ) :
    ∀ᵐ ω ∂P, ∃ h : Monotone (localTime S a · ω),
      h.stieltjesFunction.measure {s | X s ω ≠ a ∨ Function.leftLim (X · ω) s ≠ a} = 0 := by
  sorry

/-- §2.3 **Skorokhod's description of the local time** of a continuous semimartingale:
`L^a_t = max 0 (sup_{s ≤ t} Y_s)` with `Y = -|X_0 - a| - ∫ sgn(X - a) dX`. -/
theorem localTime_eq_max_iSup (S : SemimartingaleCalculus 𝓕 P X)
    (hc : ∀ ω, Continuous (X · ω)) (a : ℝ) :
    ∀ᵐ ω ∂P, ∀ t : ℝ≥0, localTime S a t ω = max 0 (⨆ s : Iic t,
      (-|X 0 ω - a| - S.integral (leftDeriv fun x ↦ |x - a|) s ω)) := by
  sorry

/-- §2.4 **The local time at the starting level is positive as soon as the process has left
it**: for a continuous local martingale with `X_0 = a`, almost surely `L^a_t > 0` at every time
`t` with `X_t ≠ a`. -/
theorem localTime_pos (S : SemimartingaleCalculus 𝓕 P X) [IsProbabilityMeasure P]
    (hc : ∀ ω, Continuous (X · ω)) (hX : Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P) {a : ℝ}
    (h0 : ∀ᵐ ω ∂P, X 0 ω = a) :
    ∀ᵐ ω ∂P, ∀ t, X t ω ≠ a → 0 < localTime S a t ω := by
  sorry

/-! ## Layer 3: Local times in the level variable -/

/-- §3.1 A **jointly measurable version** of the local times: `L` is measurable in
`(t, a, ω)`, continuous, increasing and null at `0` in `t` for every `a` and `ω`, and for each
`a` it agrees with `localTime S a` at all times almost surely. -/
def IsJointVersion (S : SemimartingaleCalculus 𝓕 P X) (L : ℝ≥0 → ℝ → Ω → ℝ) : Prop :=
  Measurable (fun p : ℝ≥0 × ℝ × Ω ↦ L p.1 p.2.1 p.2.2) ∧
    (∀ a ω, Continuous (L · a ω) ∧ Monotone (L · a ω) ∧ L 0 a ω = 0) ∧
    ∀ a, ∀ᵐ ω ∂P, ∀ t, L t a ω = localTime S a t ω

/-- §3.1 **Existence of a jointly measurable version of the local times.** -/
theorem exists_isJointVersion (S : SemimartingaleCalculus 𝓕 P X) :
    ∃ L : ℝ≥0 → ℝ → Ω → ℝ, IsJointVersion S L := by
  sorry

open Classical in
/-- §3.2 The second-derivative measure `f″(da)` of a function with increasing left derivative:
the Stieltjes measure of `f′₋`, giving `(a, b]` the mass `f′₊(b) - f′₊(a)`; zero otherwise. -/
def secondDerivMeasure (f : ℝ → ℝ) : Measure ℝ :=
  if h : Monotone (leftDeriv f) then h.stieltjesFunction.measure else 0

/-- §3.2 **The Meyer–Itô–Tanaka formula**: for convex `f` and a jointly measurable version `L`
of the local times, for every `t` almost surely
`f(X_t) = f(X_0) + ∫_(0,t] f′₋(X₋) dX + ½ ∫ L^a_t f″(da) + ∑_{s ≤ t} (jumps)`. -/
theorem convex_eq_meyerItoTanaka (S : SemimartingaleCalculus 𝓕 P X) {f : ℝ → ℝ}
    (hf : ConvexOn ℝ univ f) {L : ℝ≥0 → ℝ → Ω → ℝ} (hL : IsJointVersion S L) (t : ℝ≥0) :
    ∀ᵐ ω ∂P, f (X t ω) = f (X 0 ω) + S.integral (leftDeriv f) t ω
      + (∫ a, L t a ω ∂secondDerivMeasure f) / 2 + convexJumpSum f X t ω := by
  sorry

/-- §3.3 **The occupation-time formula**: outside one null set, for every time `t` and every
Borel `g ≥ 0`, `∫_(0,t] g(X_s) d[X]ᶜ_s = ∫ g(a) L^a_t da`. -/
theorem lintegral_qvc_eq_lintegral_localTime (S : SemimartingaleCalculus 𝓕 P X)
    {L : ℝ≥0 → ℝ → Ω → ℝ} (hL : IsJointVersion S L) :
    ∀ᵐ ω ∂P, ∀ (t : ℝ≥0) (g : ℝ → ℝ≥0∞), Measurable g →
      ∫⁻ s in Ioc 0 t, g (X s ω) ∂S.qvc ω = ∫⁻ a, g a * ENNReal.ofReal (L t a ω) := by
  sorry

/-- §3.4 **The local times of a continuous local martingale have a version continuous in the
time and the level together.** -/
theorem exists_isJointVersion_continuous (S : SemimartingaleCalculus 𝓕 P X)
    [IsProbabilityMeasure P] (hc : ∀ ω, Continuous (X · ω))
    (hX : Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P) :
    ∃ L : ℝ≥0 → ℝ → Ω → ℝ, IsJointVersion S L ∧
      ∀ ω, Continuous (fun p : ℝ≥0 × ℝ ↦ L p.1 p.2 ω) := by
  sorry

/-- §3.5 **The local time as a density of occupation**: for a jointly measurable version `L`
continuous in time and level, almost surely for all `t` and `a`,
`L^a_t = lim_{ε → 0+} (2ε)⁻¹ ∫_(0,t] 1{|X_s - a| < ε} d[X]ᶜ_s`. -/
theorem tendsto_qvc_div_localTime (S : SemimartingaleCalculus 𝓕 P X)
    {L : ℝ≥0 → ℝ → Ω → ℝ} (hL : IsJointVersion S L)
    (hLc : ∀ ω, Continuous (fun p : ℝ≥0 × ℝ ↦ L p.1 p.2 ω)) :
    ∀ᵐ ω ∂P, ∀ (t : ℝ≥0) (a : ℝ),
      Tendsto (fun ε : ℝ ↦ (S.qvc ω (Ioc 0 t ∩ {s | |X s ω - a| < ε})).toReal / (2 * ε))
        (𝓝[>] 0) (𝓝 (L t a ω)) := by
  sorry

end TauCetiRoadmap.LocalTimesOfSemimartingales
