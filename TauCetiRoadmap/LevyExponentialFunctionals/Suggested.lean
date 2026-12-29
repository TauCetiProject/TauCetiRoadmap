module

public import Mathlib
public import TauCeti.Probability.LevyProcesses.Basic
public import TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested

/-!
# Exponential functionals of Lévy processes

**This file is not the roadmap.** The README is definitive. These are suggested
statements of the main goals, not an exhaustive checklist.
The path measurable space, independent killing law,
nonnegative integral and real exponent come from the positive self-similar
processes prototype. The principal branch of a complex logarithm is never needed.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.LevyExponentialFunctionals

open TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses

attribute [local instance] coordSpace

/-- §1.1. The regime in which the pushforward to the real line is used. -/
def FiniteRegime (Q : Measure D) (k : ℝ≥0) : Prop :=
  0 < k ∨ ∀ᵐ w ∂Q, Tendsto (fun t ↦ w t) atTop atBot

/-- §1.1. The exponential functional has the positive sign in the exponent. -/
def law (Q : Measure D) (k : ℝ≥0) : Measure ℝ :=
  (Q.prod (killLaw k)).map (fun p ↦ (exponential 1 p.1 p.2).toReal)

/-- §1.1. The accumulated integral up to death or the split time. -/
def past (t : ℝ≥0) (p : D × ℝ≥0∞) : ℝ :=
  (exponential 1 p.1 (min (t : ℝ≥0∞) p.2)).toReal

/-- §1.1. The multiplier is zero even at the exact killing time. -/
def multiplier (t : ℝ≥0) (p : D × ℝ≥0∞) : ℝ :=
  if (t : ℝ≥0∞) < p.2 then Real.exp (p.1 t) else 0

/-- §1.1. Multiply the driver, without a change of time. -/
def multiplyPath (a : ℝ) (w : D) : D := Cadlag.ofFun (fun t ↦ a * w t)

def HasMoment (μ : Measure ℝ) (r : ℝ) : Prop :=
  Integrable (fun x ↦ x ^ r) μ

def moment (μ : Measure ℝ) (r : ℝ) : ℝ := ∫ x, x ^ r ∂μ

def HasExp (Q : Measure D) (r : ℝ) : Prop :=
  Integrable (fun w ↦ Real.exp (r * w 1)) Q

variable {Q : Measure D} {k : ℝ≥0}
variable (hQ : IsLevyProcess (fun t (w : D) ↦ w t) Q) (h : FiniteRegime Q k)

include hQ h in
/-- §1.1. Both endpoints are excluded before the real pushforward is used. -/
theorem finite_positive :
    (∀ᵐ p ∂Q.prod (killLaw k), 0 < exponential 1 p.1 p.2 ∧ exponential 1 p.1 p.2 < ⊤) ∧
    IsProbabilityMeasure (law Q k) ∧ (∀ᵐ x ∂law Q k, 0 < x) := by sorry

include hQ h in
/-- §1.1. Joint splitting. The independent copy lives on the second factor. -/
theorem split_law (t : ℝ≥0) :
    (Q.prod (killLaw k)).map
      (fun p ↦ (past t p, multiplier t p, (exponential 1 p.1 p.2).toReal - past t p)) =
    ((Q.prod (killLaw k)).prod (law Q k)).map
      (fun p ↦ (past t p.1, multiplier t p.1, multiplier t p.1 * p.2)) := by sorry

include hQ in
/-- §1.1. Reduce any positive power to the positive-sign functional of order one. -/
theorem scaled_driver {a : ℝ} (ha : 0 < a) (k : ℝ≥0) :
    IsLevyProcess (fun t (w : D) ↦ w t) (Q.map (multiplyPath a)) ∧
    (FiniteRegime (Q.map (multiplyPath a)) k ↔ FiniteRegime Q k) ∧
    ∀ w e, exponential a w e = exponential 1 (multiplyPath a w) e := by sorry

include hQ h in
/-- §1.1. The pushed-forward lifetime law for arbitrary positive power. -/
theorem lifetime_law {a : ℝ} (ha : 0 < a) {x : ℝ≥0} (hx : 0 < x) :
    (∀ᵐ w ∂lamperti a Q k x, 0 < life w ∧ life w < ⊤) ∧
    (lamperti a Q k x).map (fun w ↦ (life w).toReal) =
      (law (Q.map (multiplyPath a)) k).map (fun y ↦ (x : ℝ) ^ a * y) := by sorry

include hQ h in
/-- §1.2. No exponential moment assumption on the driver. -/
theorem small_ball :
    ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, 0 < x → (law Q k).real (Iic x) ≤ C * x := by sorry

include hQ h in
theorem negative_fractional {r : ℝ} (hr : -1 < r) (hr' : r ≤ 0) :
    HasMoment (law Q k) r := by sorry

include hQ in
/-- §2.1. A strictly subcritical exponential moment suffices for finiteness. -/
theorem finite_of_exp {p : ℝ} (hp : 0 < p) (he : HasExp Q p) (hn : psi Q k p < 0) :
    FiniteRegime Q k := by sorry

include hQ h in
/-- §2.1. The strict condition excludes a positive critical order. -/
theorem moment_iff {p : ℝ} (hp : 0 < p) :
    HasMoment (law Q k) p ↔ HasExp Q p ∧ psi Q k p < 0 := by sorry

/-- §2.2. Standard Mellin indexing. -/
def mellin (μ : Measure ℝ) (s : ℂ) : ℂ :=
  complexMGF Real.log μ (s - 1)

/-- The time-t transform on survival. -/
def transform (Q : Measure D) (k t : ℝ≥0) (z : ℂ) : ℂ :=
  Complex.exp (-((k : ℝ) * (t : ℝ) : ℝ)) * complexMGF (fun w ↦ w t) Q z

/-- Transform of the potential up to an arbitrary finite horizon. -/
def potential (Q : Measure D) (k t : ℝ≥0) (z : ℂ) : ℂ :=
  ∫ r in Ico (0 : ℝ≥0) t, transform Q k r z ∂nnvolume

include hQ in
/-- §2.2. The two numerator and denominator inputs are analytic on the open strip. -/
theorem transform_analytic (k t : ℝ≥0) :
    AnalyticOnNhd ℂ (transform Q k t) {z | z.re ∈ interior {r | HasExp Q r}} ∧
    AnalyticOnNhd ℂ (potential Q k t) {z | z.re ∈ interior {r | HasExp Q r}} := by sorry

include hQ in
theorem mellin_analytic {p : ℝ} (hp : 0 < p) (he : HasExp Q p) (hn : psi Q k p < 0) :
    AnalyticOnNhd ℂ (mellin (law Q k)) {s | 0 < s.re ∧ s.re < 1 + p} := by sorry

include hQ in
/-- §2.2. Includes an integrable right endpoint of the driver transform. -/
theorem mellin_step {z : ℂ} (hz : 0 < z.re) (he : HasExp Q z.re) (hn : psi Q k z.re < 0)
    {t : ℝ≥0} (ht : 0 < t) :
    ‖transform Q k t z‖ < 1 ∧
    mellin (law Q k) (z + 1) =
      z * potential Q k t z * mellin (law Q k) z / (1 - transform Q k t z) := by sorry

include hQ in
theorem real_step {p : ℝ} (hp : 0 < p) (he : HasExp Q p) (hn : psi Q k p < 0) :
    HasMoment (law Q k) p ∧ HasMoment (law Q k) (p - 1) ∧
    moment (law Q k) p = p * moment (law Q k) (p - 1) / (-psi Q k p) := by sorry

/-- §3.1. A factorial bound suffices for determinacy on the nonnegative ray. -/
theorem unique_of_factorial_bound {μ ν : Measure ℝ}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hm : ∀ᵐ x ∂μ, 0 ≤ x) (hn : ∀ᵐ x ∂ν, 0 ≤ x) {C : ℝ} (hC : 0 < C)
    (hmatch : ∀ n : ℕ, HasMoment μ n ∧ HasMoment ν n ∧ moment μ n = moment ν n ∧
      moment μ n ≤ (n.factorial : ℝ) * C ^ n) : μ = ν := by sorry

/-- §3.1. Positive integer orders are indexed starting at one. -/
def factorMoments (Q : Measure D) (k : ℝ≥0) (n : ℕ) : ℝ :=
  ∏ j ∈ Finset.range n, -psi Q k (j + 1 : ℝ)

include hQ h in
theorem subordinator_moments (hd : ∀ᵐ w ∂Q, Antitone (fun t ↦ w t)) (n : ℕ) :
    HasMoment (law Q k) n ∧
    moment (law Q k) n = (n.factorial : ℝ) / factorMoments Q k n := by sorry

include hQ h in
/-- §3.1. A unique positive factor law, with an independent product. -/
theorem bertoin_yor_factor (hd : ∀ᵐ w ∂Q, Antitone (fun t ↦ w t)) :
    ∃! ρ : Measure ℝ, IsProbabilityMeasure ρ ∧ (∀ᵐ x ∂ρ, 0 < x) ∧
      (∀ n : ℕ, HasMoment ρ n ∧ moment ρ n = factorMoments Q k n) ∧
      ((law Q k).prod ρ).map (fun p ↦ p.1 * p.2) = expMeasure 1 := by sorry

include hQ in
/-- §3.2. Negative moments in the absence of killing. -/
theorem inverse_moments (hi : Integrable (fun w ↦ w 1) Q) (hm : (∫ w, w 1 ∂Q) < 0)
    (he : ∀ r : ℝ, 0 < r → HasExp Q (-r)) :
    FiniteRegime Q 0 ∧ moment (law Q 0) (-1) = -(∫ w, w 1 ∂Q) ∧
    ∀ r : ℝ, 0 < r → HasMoment (law Q 0) (-r) ∧
      moment (law Q 0) (-r - 1) = psi Q 0 (-r) * moment (law Q 0) (-r) / r := by sorry

include hQ in
/-- §3.3. The Gaussian parameter is variance and the gamma parameter is rate. -/
theorem dufresne {a : ℝ} (ha : 0 < a) (hg : Q.map (fun w ↦ w 1) = gaussianReal (-2 * a) 4) :
    (law Q 0).map (fun x ↦ (2 * x)⁻¹) = gammaMeasure a 1 := by sorry

/-- §4.1. Only a continuous extension of the corrected transform is required. -/
def Boundary (μ : Measure ℝ) (b c : ℝ) : Prop :=
  ∃ g : ℂ → ℂ, ContinuousOn g {z | 0 < z.re ∧ z.re ≤ b} ∧
    ∀ z : ℂ, 0 < z.re → z.re < b →
      g z = mellin μ (z + 1) - (b : ℂ) * c / (b - z)

theorem tail_of_boundary {μ : Measure ℝ} [IsProbabilityMeasure μ] {b c : ℝ}
    (hμ : ∀ᵐ x ∂μ, 0 < x) (hb : 0 < b) (hc : 0 < c)
    (hm : ∀ p : ℝ, 0 < p → p < b → HasMoment μ p) (hg : Boundary μ b c) :
    Tendsto (fun x : ℝ ↦ x ^ b * μ.real (Ioi x)) atTop (𝓝 c) := by sorry

/-- §4.2. Each nonzero frequency admits its own horizon of nonresonance. -/
def Cramer (Q : Measure D) (k : ℝ≥0) (b : ℝ) : Prop :=
  0 < b ∧ (∃ p : ℝ, b < p ∧ HasExp Q p) ∧ psi Q k b = 0 ∧
    ∀ u : ℝ, u ≠ 0 → ∃ t : ℝ≥0, 0 < t ∧ transform Q k t (b + u * Complex.I) ≠ 1

def slope (Q : Measure D) (k : ℝ≥0) (b : ℝ) : ℝ :=
  ∫ w, w 1 * Real.exp (b * w 1 - k) ∂Q

include hQ in
theorem cramer_tail {b : ℝ} (hb : Cramer Q k b) :
    FiniteRegime Q k ∧ Integrable (fun w ↦ w 1 * Real.exp (b * w 1 - k)) Q ∧
    0 < slope Q k b ∧ HasMoment (law Q k) (b - 1) ∧ 0 < moment (law Q k) (b - 1) ∧
    Boundary (law Q k) b (moment (law Q k) (b - 1) / slope Q k b) ∧
    Tendsto (fun x : ℝ ↦ x ^ b * (law Q k).real (Ioi x)) atTop
      (𝓝 (moment (law Q k) (b - 1) / slope Q k b)) := by sorry

include hQ in
/-- §4.2. For power one the constant acquires the factor x^b. -/
theorem lifetime_tail {b : ℝ} (hb : Cramer Q k b) {x : ℝ≥0} (hx : 0 < x) :
    Tendsto (fun y : ℝ ↦ y ^ b *
      (lamperti 1 Q k x).real {w | ENNReal.ofReal y < life w}) atTop
      (𝓝 ((x : ℝ) ^ b * (moment (law Q k) (b - 1) / slope Q k b))) := by sorry

end TauCetiRoadmap.LevyExponentialFunctionals
