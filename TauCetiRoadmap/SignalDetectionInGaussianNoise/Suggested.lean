module

public import Mathlib
public import TauCeti.Analysis.SpecialFunctions.Bessel.I
public import TauCeti.Probability.Quantile
public import TauCeti.Probability.Distributions.Uniform.Basic

/-!
# Signal detection in Gaussian noise: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states the targets of Layers 1–4
against the pinned Mathlib and Tau Ceti, each theorem with `sorry`, together with the
definitions their statements need. Every headline theorem of the README is stated here; none is
left out as not statable.

Observations live in `EuclideanSpace ℝ ι` for a finite type `ι`; a covariance is a matrix
`S : Matrix ι ι ℝ` acting through `Matrix.toEuclideanLin`, and the Gaussian laws are Mathlib's
`multivariateGaussian`. `Φ` is `cdf (gaussianReal 0 1)` and `Φ⁻¹` is Tau Ceti's
`(gaussianReal 0 1).quantile`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Real Set
open scoped ENNReal NNReal RealInnerProductSpace

namespace TauCetiRoadmap.SignalDetectionInGaussianNoise

section Tests

variable {Θ X S : Type*} [MeasurableSpace X]

/-- **Conventions** A randomized test (copied verbatim from MathematicalStatisticsFoundations 1.3). -/
def IsStatisticalTest (φ : X → ℝ) : Prop :=
  Measurable φ ∧ ∀ x, φ x ∈ Icc 0 1

end Tests

/-! ## Layer 1: a known signal in coloured Gaussian noise -/

section Layer1

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Conventions** The matched-filter statistic `⟪S⁻¹ s, x⟫`. -/
def matchedFilter (S : Matrix ι ι ℝ) (s x : EuclideanSpace ℝ ι) : ℝ :=
  ⟪S⁻¹.toEuclideanLin s, x⟫

/-- **Conventions** The deflection `d = √⟪s, S⁻¹ s⟫` of the signal `s` in noise of covariance `S`. -/
def deflection (S : Matrix ι ι ℝ) (s : EuclideanSpace ℝ ι) : ℝ :=
  √⟪s, S⁻¹.toEuclideanLin s⟫

/-- **1.1** The likelihood ratio of `N(s, S)` against `N(0, S)` is
`exp (⟪S⁻¹ s, x⟫ - ⟪s, S⁻¹ s⟫ / 2)`. -/
theorem rnDeriv_multivariateGaussian_shift {S : Matrix ι ι ℝ} (hS : S.PosDef)
    (s : EuclideanSpace ℝ ι) :
    multivariateGaussian s S ≪ multivariateGaussian 0 S ∧
      (multivariateGaussian s S).rnDeriv (multivariateGaussian 0 S) =ᵐ[multivariateGaussian 0 S]
        fun x ↦ ENNReal.ofReal (exp (matchedFilter S s x - ⟪s, S⁻¹.toEuclideanLin s⟫ / 2)) :=
  sorry

/-- **1.2** The Neyman–Pearson ROC of the Gaussian shift problem with deflection `d`:
`α ↦ Φ (d - Φ⁻¹ (1 - α))`. -/
def gaussianROC (d α : ℝ) : ℝ :=
  cdf (gaussianReal 0 1) (d - (gaussianReal 0 1).quantile (1 - α))

/-- **1.2** The matched-filter threshold test has false-alarm probability `Φ (-τ/d)` and
detection probability `Φ (d - τ/d)`, and no test of no larger false-alarm probability detects
with larger probability. -/
theorem matchedFilter_mostPowerful {S : Matrix ι ι ℝ} (hS : S.PosDef) {s : EuclideanSpace ℝ ι}
    (hs : s ≠ 0) (τ : ℝ) :
    let φ : EuclideanSpace ℝ ι → ℝ := fun x ↦ if τ < matchedFilter S s x then 1 else 0
    (∫ x, φ x ∂multivariateGaussian 0 S) = cdf (gaussianReal 0 1) (-(τ / deflection S s)) ∧
      (∫ x, φ x ∂multivariateGaussian s S) =
        cdf (gaussianReal 0 1) (deflection S s - τ / deflection S s) ∧
      ∀ ψ : EuclideanSpace ℝ ι → ℝ, IsStatisticalTest ψ →
        (∫ x, ψ x ∂multivariateGaussian 0 S) ≤ ∫ x, φ x ∂multivariateGaussian 0 S →
          (∫ x, ψ x ∂multivariateGaussian s S) ≤ ∫ x, φ x ∂multivariateGaussian s S :=
  sorry

/-- **1.2** At every level `α ∈ (0, 1)` the largest detection probability of a test of
false-alarm probability at most `α` is `gaussianROC d α`. -/
theorem isGreatest_power_gaussianROC {S : Matrix ι ι ℝ} (hS : S.PosDef) (s : EuclideanSpace ℝ ι)
    {α : ℝ} (hα : α ∈ Ioo 0 1) :
    IsGreatest {β : ℝ | ∃ ψ : EuclideanSpace ℝ ι → ℝ, IsStatisticalTest ψ ∧
        (∫ x, ψ x ∂multivariateGaussian 0 S) ≤ α ∧ β = ∫ x, ψ x ∂multivariateGaussian s S}
      (gaussianROC (deflection S s) α) :=
  sorry

/-- **1.3** The matched filter maximizes the deflection among linear statistics:
`⟪q, s⟫² ≤ ⟪s, S⁻¹ s⟫ ⟪q, S q⟫`, with equality for `s ≠ 0` exactly at the multiples of
`S⁻¹ s`. -/
theorem sq_inner_le_deflection_sq_mul {S : Matrix ι ι ℝ} (hS : S.PosDef)
    (s q : EuclideanSpace ℝ ι) :
    ⟪q, s⟫ ^ 2 ≤ ⟪s, S⁻¹.toEuclideanLin s⟫ * ⟪q, S.toEuclideanLin q⟫ ∧
      (s ≠ 0 → (⟪q, s⟫ ^ 2 = ⟪s, S⁻¹.toEuclideanLin s⟫ * ⟪q, S.toEuclideanLin q⟫ ↔
        ∃ c : ℝ, q = c • S⁻¹.toEuclideanLin s)) :=
  sorry

end Layer1

/-! ## Layer 2: the ROC curve of a score and its area -/

section Layer2

/-- **2.1** The threshold of the size-`α` test on a score with null law `μ₀`: the quantile of
`μ₀` at `1 - α`. -/
def rocThreshold (μ₀ : Measure ℝ) (α : ℝ) : ℝ :=
  μ₀.quantile (1 - α)

/-- **2.1** The randomization at the threshold: `(α - μ₀ (t, ∞)) / μ₀ {t}` when `t` is an atom
of `μ₀`, and `0` otherwise. -/
def rocRandomization (μ₀ : Measure ℝ) (α : ℝ) : ℝ :=
  if μ₀.real {rocThreshold μ₀ α} = 0 then 0
  else (α - μ₀.real (Ioi (rocThreshold μ₀ α))) / μ₀.real {rocThreshold μ₀ α}

/-- **2.1** The ROC curve: the detection probability under `μ₁` of the randomized threshold
test of size `α`. -/
def rocCurve (μ₀ μ₁ : Measure ℝ) (α : ℝ) : ℝ :=
  μ₁.real (Ioi (rocThreshold μ₀ α)) + rocRandomization μ₀ α * μ₁.real {rocThreshold μ₀ α}

/-- **2.1** The area under the ROC curve is the Mann–Whitney probability
`P(X₀ < X₁) + P(X₀ = X₁)/2` for independent `X₀ ∼ μ₀` and `X₁ ∼ μ₁`. -/
theorem integral_rocCurve (μ₀ μ₁ : Measure ℝ) [IsProbabilityMeasure μ₀]
    [IsProbabilityMeasure μ₁] :
    (∫ α in (0 : ℝ)..1, rocCurve μ₀ μ₁ α) =
      (μ₀.prod μ₁).real {p | p.1 < p.2} + (μ₀.prod μ₁).real {p | p.1 = p.2} / 2 :=
  sorry

end Layer2

/-! ## Layer 3: the shape and the area of the Gaussian ROC -/

section Layer3

/-- **3.1** The slope of the Gaussian ROC at `α` is the likelihood ratio
`exp (d z - d² / 2)` at the threshold `z = Φ⁻¹ (1 - α)`. -/
theorem hasDerivAt_gaussianROC (d : ℝ) {α : ℝ} (hα : α ∈ Ioo 0 1) :
    HasDerivAt (gaussianROC d)
      (exp (d * (gaussianReal 0 1).quantile (1 - α) - d ^ 2 / 2)) α :=
  sorry

/-- **3.1** For `d > 0` the Gaussian ROC is strictly concave on `(0, 1)` and lies strictly
above the diagonal there. -/
theorem strictConcaveOn_gaussianROC {d : ℝ} (hd : 0 < d) :
    StrictConcaveOn ℝ (Ioo 0 1) (gaussianROC d) ∧ ∀ α ∈ Ioo (0 : ℝ) 1, α < gaussianROC d α :=
  sorry

/-- **3.2** The area under the Gaussian ROC is `Φ (d / √2)`. -/
theorem integral_gaussianROC (d : ℝ) :
    (∫ α in (0 : ℝ)..1, gaussianROC d α) = cdf (gaussianReal 0 1) (d / √2) :=
  sorry

end Layer3

/-! ## Layer 4: a signal of unknown phase -/

section Layer4

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **4.1** The signal `a (cos θ u + sin θ v)` of amplitude `a` and phase `θ` on the quadrature
pair `u`, `v`. -/
def quadratureSignal (u v : EuclideanSpace ℝ ι) (a θ : ℝ) : EuclideanSpace ℝ ι :=
  a • (cos θ • u + sin θ • v)

/-- **4.1** The envelope `√(⟪u, x⟫² + ⟪v, x⟫²)` of the two quadrature matched filters. -/
def envelope (u v x : EuclideanSpace ℝ ι) : ℝ :=
  √(⟪u, x⟫ ^ 2 + ⟪v, x⟫ ^ 2)

/-- **4.1** The law of the observation when the phase is uniform on `(-π, π]` and the noise is
white: the mixture of `N(a (cos θ u + sin θ v), I)` over `θ`. -/
def randomPhaseLaw (u v : EuclideanSpace ℝ ι) (a : ℝ) : Measure (EuclideanSpace ℝ ι) :=
  (TauCeti.Probability.uniformMeasure (-π) π).bind
    fun θ ↦ multivariateGaussian (quadratureSignal u v a θ) 1

/-- **4.1** Marcum's function `Q₁(a, b) = ∫_b^∞ x exp (-(x² + a²)/2) I₀(a x) dx`. -/
def marcumQ (a b : ℝ) : ℝ :=
  ∫ x in Ioi b, x * exp (-(x ^ 2 + a ^ 2) / 2) * besselI 0 (a * x)

/-- **4.1** Averaged over the phase, the likelihood ratio of the signal against white noise is
`exp (-a²/2) I₀(a r)`, a function of the envelope `r`. -/
theorem rnDeriv_randomPhaseLaw {u v : EuclideanSpace ℝ ι} (huv : Orthonormal ℝ ![u, v])
    (a : ℝ) :
    randomPhaseLaw u v a ≪ multivariateGaussian 0 1 ∧
      (randomPhaseLaw u v a).rnDeriv (multivariateGaussian 0 1) =ᵐ[multivariateGaussian 0 1]
        fun x ↦ ENNReal.ofReal (exp (-a ^ 2 / 2) * besselI 0 (a * envelope u v x)) :=
  sorry

/-- **4.2** Maximized over the phase, the likelihood ratio of the signal against white noise is
`exp (|a| r - a²/2)`, attained at some phase. -/
theorem isGreatest_phase_likelihoodRatio {u v : EuclideanSpace ℝ ι}
    (huv : Orthonormal ℝ ![u, v]) (a : ℝ) (x : EuclideanSpace ℝ ι) :
    IsGreatest
      (range fun θ ↦ exp (⟪quadratureSignal u v a θ, x⟫ - ‖quadratureSignal u v a θ‖ ^ 2 / 2))
      (exp (|a| * envelope u v x - a ^ 2 / 2)) :=
  sorry

/-- **4.3** For `τ ≥ 0` the envelope test has false-alarm probability `exp (-τ²/2)` and
detection probability `Q₁(a, τ)`, and no test of no larger false-alarm probability detects the
random-phase signal with larger probability. -/
theorem envelopeTest_mostPowerful {u v : EuclideanSpace ℝ ι} (huv : Orthonormal ℝ ![u, v])
    (a : ℝ) {τ : ℝ} (hτ : 0 ≤ τ) :
    let φ : EuclideanSpace ℝ ι → ℝ := fun x ↦ if τ < envelope u v x then 1 else 0
    (∫ x, φ x ∂multivariateGaussian 0 1) = exp (-τ ^ 2 / 2) ∧
      (∫ x, φ x ∂randomPhaseLaw u v a) = marcumQ a τ ∧
      ∀ ψ : EuclideanSpace ℝ ι → ℝ, IsStatisticalTest ψ →
        (∫ x, ψ x ∂multivariateGaussian 0 1) ≤ ∫ x, φ x ∂multivariateGaussian 0 1 →
          (∫ x, ψ x ∂randomPhaseLaw u v a) ≤ ∫ x, φ x ∂randomPhaseLaw u v a :=
  sorry

end Layer4

end TauCetiRoadmap.SignalDetectionInGaussianNoise
