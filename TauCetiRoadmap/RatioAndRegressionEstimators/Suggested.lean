import Mathlib

/-!
# Ratio and regression estimators under simple random sampling: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body.

A finite population is a finite type `U` of size `N = Fintype.card U`, with a study variable
`y : U → ℝ` and an auxiliary variable `x : U → ℝ`. The simple random sampling design of size `n`
is Mathlib's `uniformOn {s : Finset U | s.card = n}` (the set is `Set.powersetCard U n` by
definition), on a measurable space of finsets in which
singletons are measurable. Means, variances and covariances under the design are Mathlib's
integral, `variance` and `covariance`. The estimators are functions of the sample `s`; every
expectation is exact, and no statement is an approximation.

The headlines: the exact moments of the difference estimator and its excess variance over the
population slope (2.1); the exact bias and an exact mean-square error bound for a regression
estimator with any slope statistic (2.2); the mean-square error sandwich (3.1) and the bias with
its exact remainder (3.2) of the ratio estimator; and the exact unbiasedness of the Hartley–Ross
estimator (3.3).
-/

noncomputable section

open MeasureTheory ProbabilityTheory

namespace TauCetiRoadmap.RatioAndRegressionEstimators

variable {U : Type*} [Fintype U] [MeasurableSpace (Finset U)]
  [MeasurableSingletonClass (Finset U)]

/-! ## Population and sample quantities -/

/-- Conventions. The population mean `Ȳ = N⁻¹ ∑ᵢ yᵢ` (divisor `N`). -/
def popMean (y : U → ℝ) : ℝ :=
  (Fintype.card U : ℝ)⁻¹ * ∑ i, y i

/-- Conventions. The population covariance `S_YX = (N - 1)⁻¹ ∑ᵢ (yᵢ - Ȳ)(xᵢ - X̄)` (divisor
`N - 1`, read in `ℝ`); `popCov y y` is the population variance `S_Y²`. -/
def popCov (y x : U → ℝ) : ℝ :=
  ((Fintype.card U : ℝ) - 1)⁻¹ * ∑ i, (y i - popMean y) * (x i - popMean x)

/-- Conventions. The sample mean `ȳ(s) = |s|⁻¹ ∑_{i ∈ s} yᵢ`. -/
def sampleMean (y : U → ℝ) (s : Finset U) : ℝ :=
  (s.card : ℝ)⁻¹ * ∑ i ∈ s, y i

/-- Conventions. The sample covariance `s_YX(s) = (|s| - 1)⁻¹ ∑_{i ∈ s} (yᵢ - ȳ)(xᵢ - x̄)`
(divisor `|s| - 1`, read in `ℝ`). -/
def sampleCov (y x : U → ℝ) (s : Finset U) : ℝ :=
  ((s.card : ℝ) - 1)⁻¹ * ∑ i ∈ s, (y i - sampleMean y s) * (x i - sampleMean x s)

/-! ## Layer 1: moments under simple random sampling -/

/-- 1.1 The covariance of two sample means under simple random sampling of size `n ≤ N` is
`(1 - n/N)/n · S_YX`. -/
theorem covariance_sampleMean_uniformOn (y x : U → ℝ) {n : ℕ} (hn : n ≤ Fintype.card U) :
    covariance (sampleMean y) (sampleMean x) (uniformOn {s : Finset U | s.card = n}) =
      (1 - (n : ℝ) / Fintype.card U) / n * popCov y x := by
  sorry

/-- 1.2 For `2 ≤ n ≤ N` the sample covariance is unbiased for the population covariance. -/
theorem integral_sampleCov_uniformOn (y x : U → ℝ) {n : ℕ} (h2 : 2 ≤ n)
    (hn : n ≤ Fintype.card U) :
    ∫ s, sampleCov y x s ∂uniformOn {s : Finset U | s.card = n} = popCov y x := by
  sorry

/-! ## Layer 2: difference and regression estimators -/

/-- 2.1 The regression-type estimator `ȳ(s) + b(s) (X̄ - x̄(s))` with slope statistic
`b : Finset U → ℝ`; a constant `b = fun _ ↦ β` gives the difference estimator. -/
def regressionEstimator (b : Finset U → ℝ) (y x : U → ℝ) (s : Finset U) : ℝ :=
  sampleMean y s + b s * (popMean x - sampleMean x s)

/-- 2.1 The difference estimator with a fixed slope `β`, for `1 ≤ n ≤ N`: it is unbiased; its
variance is `(1 - n/N)/n · (S_Y² - 2β S_YX + β² S_X²)`; its variance exceeds that at the
population slope `β₀ = S_YX / S_X²` by `(1 - n/N)/n · (β - β₀)² S_X²`; and for `n ≥ 2` the plug-in
variance estimate with sample covariances is unbiased. -/
theorem moments_regressionEstimator_const (β : ℝ) (y x : U → ℝ) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) :
    ∫ s, regressionEstimator (fun _ ↦ β) y x s ∂uniformOn {s : Finset U | s.card = n} =
        popMean y ∧
      variance (regressionEstimator (fun _ ↦ β) y x) (uniformOn {s : Finset U | s.card = n}) =
        (1 - (n : ℝ) / Fintype.card U) / n *
          (popCov y y - 2 * β * popCov y x + β ^ 2 * popCov x x) ∧
      variance (regressionEstimator (fun _ ↦ β) y x) (uniformOn {s : Finset U | s.card = n}) -
          variance (regressionEstimator (fun _ ↦ popCov y x / popCov x x) y x)
            (uniformOn {s : Finset U | s.card = n}) =
        (1 - (n : ℝ) / Fintype.card U) / n * (β - popCov y x / popCov x x) ^ 2 * popCov x x ∧
      (2 ≤ n →
        ∫ s, (1 - (n : ℝ) / Fintype.card U) / n *
            (sampleCov y y s - 2 * β * sampleCov y x s + β ^ 2 * sampleCov x x s)
          ∂uniformOn {s : Finset U | s.card = n} =
        variance (regressionEstimator (fun _ ↦ β) y x)
          (uniformOn {s : Finset U | s.card = n})) := by
  sorry

/-- 2.2 A regression estimator with any slope statistic `b`, for `1 ≤ n ≤ N`: its bias is exactly
`-Cov(b, x̄)`, and the square root of its mean-square error differs from
`√((1 - n/N)/n · (S_Y² - S_YX²/S_X²))` by at most `√E[(b - β₀)² (x̄ - X̄)²]`. -/
theorem bias_and_mse_regressionEstimator (b : Finset U → ℝ) (y x : U → ℝ) {n : ℕ}
    (h1 : 1 ≤ n) (hn : n ≤ Fintype.card U) :
    (∫ s, regressionEstimator b y x s ∂uniformOn {s : Finset U | s.card = n}) - popMean y =
        -covariance b (sampleMean x) (uniformOn {s : Finset U | s.card = n}) ∧
      |Real.sqrt (∫ s, (regressionEstimator b y x s - popMean y) ^ 2
            ∂uniformOn {s : Finset U | s.card = n}) -
          Real.sqrt ((1 - (n : ℝ) / Fintype.card U) / n *
            (popCov y y - popCov y x ^ 2 / popCov x x))| ≤
        Real.sqrt (∫ s, (b s - popCov y x / popCov x x) ^ 2 * (sampleMean x s - popMean x) ^ 2
          ∂uniformOn {s : Finset U | s.card = n}) := by
  sorry

/-! ## Layer 3: ratio estimators -/

/-- 3.1 The ratio estimator `Ŷ_R(s) = (ȳ(s) / x̄(s)) X̄` of the population mean. -/
def ratioEstimator (y x : U → ℝ) (s : Finset U) : ℝ :=
  sampleMean y s / sampleMean x s * popMean x

/-- 3.1 If `0 < m ≤ x̄(s) ≤ M` on every sample of size `n` (with `1 ≤ n ≤ N`), the mean-square
error of the ratio estimator lies between `(X̄/M)² V` and `(X̄/m)² V`, where
`V = (1 - n/N)/n · (S_Y² - 2R S_YX + R² S_X²)` and `R = Ȳ/X̄`. -/
theorem mse_ratioEstimator_mem_Icc (y x : U → ℝ) {n : ℕ} {m M : ℝ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) (hm : 0 < m)
    (hx : ∀ s : Finset U, s.card = n → m ≤ sampleMean x s ∧ sampleMean x s ≤ M) :
    (popMean x / M) ^ 2 * ((1 - (n : ℝ) / Fintype.card U) / n *
        (popCov y y - 2 * (popMean y / popMean x) * popCov y x +
          (popMean y / popMean x) ^ 2 * popCov x x)) ≤
        ∫ s, (ratioEstimator y x s - popMean y) ^ 2 ∂uniformOn {s : Finset U | s.card = n} ∧
      ∫ s, (ratioEstimator y x s - popMean y) ^ 2 ∂uniformOn {s : Finset U | s.card = n} ≤
        (popMean x / m) ^ 2 * ((1 - (n : ℝ) / Fintype.card U) / n *
          (popCov y y - 2 * (popMean y / popMean x) * popCov y x +
            (popMean y / popMean x) ^ 2 * popCov x x)) := by
  sorry

/-- 3.2 If `0 < m ≤ x̄(s)` on every sample of size `n` (with `1 ≤ n ≤ N`), the bias of the ratio
estimator is `(1 - n/N)/n · (R S_X² - S_YX)/X̄` plus the remainder `E[ū ε² X̄/x̄]`, with
`ū = ȳ - R x̄` and `ε = (x̄ - X̄)/X̄`, and the remainder is at most `(X̄/m) E[|ū| ε²]` in absolute
value. -/
theorem bias_ratioEstimator_eq_add (y x : U → ℝ) {n : ℕ} {m : ℝ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) (hm : 0 < m)
    (hx : ∀ s : Finset U, s.card = n → m ≤ sampleMean x s) :
    (∫ s, ratioEstimator y x s ∂uniformOn {s : Finset U | s.card = n}) - popMean y =
        (1 - (n : ℝ) / Fintype.card U) / n *
            ((popMean y / popMean x) * popCov x x - popCov y x) / popMean x +
          ∫ s, (sampleMean y s - popMean y / popMean x * sampleMean x s) *
              ((sampleMean x s - popMean x) / popMean x) ^ 2 * (popMean x / sampleMean x s)
            ∂uniformOn {s : Finset U | s.card = n} ∧
      |∫ s, (sampleMean y s - popMean y / popMean x * sampleMean x s) *
            ((sampleMean x s - popMean x) / popMean x) ^ 2 * (popMean x / sampleMean x s)
          ∂uniformOn {s : Finset U | s.card = n}| ≤
        popMean x / m *
          ∫ s, |sampleMean y s - popMean y / popMean x * sampleMean x s| *
              ((sampleMean x s - popMean x) / popMean x) ^ 2
            ∂uniformOn {s : Finset U | s.card = n} := by
  sorry

/-- 3.3 The Hartley–Ross estimator `r̄ X̄ + n(N - 1)/(N(n - 1)) · (ȳ - r̄ x̄)`, where `r̄` is the
sample mean of the unit ratios `rᵢ = yᵢ / xᵢ`. -/
def hartleyRoss (y x : U → ℝ) (s : Finset U) : ℝ :=
  sampleMean (fun i ↦ y i / x i) s * popMean x +
    (s.card : ℝ) * ((Fintype.card U : ℝ) - 1) / ((Fintype.card U : ℝ) * ((s.card : ℝ) - 1)) *
      (sampleMean y s - sampleMean (fun i ↦ y i / x i) s * sampleMean x s)

/-- 3.3 If every `xᵢ ≠ 0` and `2 ≤ n ≤ N`: the mean-of-ratios estimator `r̄ X̄` has bias exactly
`-((N - 1)/N) S_RX`, and the Hartley–Ross estimator is unbiased for `Ȳ`. -/
theorem integral_hartleyRoss (y x : U → ℝ) {n : ℕ} (h2 : 2 ≤ n) (hn : n ≤ Fintype.card U)
    (hx : ∀ i, x i ≠ 0) :
    (∫ s, sampleMean (fun i ↦ y i / x i) s * popMean x
          ∂uniformOn {s : Finset U | s.card = n}) - popMean y =
        -(((Fintype.card U : ℝ) - 1) / Fintype.card U * popCov (fun i ↦ y i / x i) x) ∧
      ∫ s, hartleyRoss y x s ∂uniformOn {s : Finset U | s.card = n} = popMean y := by
  sorry

end TauCetiRoadmap.RatioAndRegressionEstimators
