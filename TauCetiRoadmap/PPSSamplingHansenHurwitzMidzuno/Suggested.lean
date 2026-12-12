import Mathlib
import TauCeti.Probability.Distributions.Categorical.Basic

/-!
# Unequal-probability sampling: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions
they need; every definition has a real body.

A finite population is a finite type `U` of size `N = Fintype.card U` with a study variable
`y : U → ℝ`. Selection probabilities are a point `p` of the standard simplex
`StdSimplex ℝ≥0 U`, read in `ℝ` as `pᵢ`. A sampling design is a probability measure on
`Finset U`; draws in order are words `Fin n → U`. Draws with replacement have the law of `n`
independent copies of Tau Ceti's `categoricalMeasure p`; draws without replacement in which each
draw is proportional to `p` among the units not yet drawn have the law `successiveLaw p n`; the
Midzuno–Sen design draws one unit with probabilities `p` and then `n - 1` further units uniformly.
Estimators estimate the population total `∑ᵢ yᵢ`.

The headlines: the Hansen–Hurwitz estimator is unbiased with its exact variance and an unbiased
variance estimator (2.1); Des Raj's ordered estimator is unbiased with uncorrelated terms and an
unbiased variance estimator (3.2); averaging any ordered estimator over the orderings of its
sample (Murthy) keeps its mean and lowers its variance by the mean squared difference (4.1); the
Midzuno–Sen design has explicit inclusion probabilities (5.1), makes the ratio estimator exactly
unbiased (5.2), has a nonnegative Sen–Yates–Grundy variance estimator (5.3), and attains given
inclusion probabilities exactly when none is below `(n - 1)/(N - 1)` (5.4).
-/

noncomputable section

open Convexity MeasureTheory ProbabilityTheory TauCeti.Probability
open scoped ENNReal NNReal

namespace TauCetiRoadmap.PPSSamplingHansenHurwitzMidzuno

/-! ## Definitions copied from RatioAndRegressionEstimators -/

section RatioAndRegressionEstimators

variable {U : Type*} [Fintype U] [MeasurableSpace (Finset U)]
  [MeasurableSingletonClass (Finset U)]

/-- 5.2 The population mean `Ȳ = N⁻¹ ∑ᵢ yᵢ` (divisor `N`). (Copied verbatim from
RatioAndRegressionEstimators, Conventions.) -/
def popMean (y : U → ℝ) : ℝ :=
  (Fintype.card U : ℝ)⁻¹ * ∑ i, y i

/-- 5.2 The sample mean `ȳ(s) = |s|⁻¹ ∑_{i ∈ s} yᵢ`. (Copied verbatim from
RatioAndRegressionEstimators, Conventions.) -/
def sampleMean (y : U → ℝ) (s : Finset U) : ℝ :=
  (s.card : ℝ)⁻¹ * ∑ i ∈ s, y i

/-- 5.2 The ratio estimator `Ŷ_R(s) = (ȳ(s) / x̄(s)) X̄` of the population mean. (Copied verbatim
from RatioAndRegressionEstimators 3.1.) -/
def ratioEstimator (y x : U → ℝ) (s : Finset U) : ℝ :=
  sampleMean y s / sampleMean x s * popMean x

end RatioAndRegressionEstimators

/-! ## Layer 1: designs and the Horvitz–Thompson estimator -/

section Designs

variable {U : Type*} [Fintype U] [DecidableEq U] [MeasurableSpace (Finset U)]
  [MeasurableSingletonClass (Finset U)]

/-- 1. The first-order inclusion probability `πᵢ = D{s | i ∈ s}` of unit `i` under the design
`D`. -/
def inclusionProb (D : Measure (Finset U)) (i : U) : ℝ :=
  D.real {s | i ∈ s}

/-- 1. The second-order inclusion probability `πᵢⱼ = D{s | i ∈ s ∧ j ∈ s}`; `πᵢᵢ = πᵢ`. -/
def pairInclusionProb (D : Measure (Finset U)) (i j : U) : ℝ :=
  D.real {s | i ∈ s ∧ j ∈ s}

/-- 1. The Horvitz–Thompson estimator `∑_{i ∈ s} yᵢ / πᵢ` of the population total. -/
def horvitzThompson (D : Measure (Finset U)) (y : U → ℝ) (s : Finset U) : ℝ :=
  ∑ i ∈ s, y i / inclusionProb D i

/-- 1. The Sen–Yates–Grundy variance estimator
`½ ∑_{i ∈ s} ∑_{j ∈ s} (yᵢ/πᵢ - yⱼ/πⱼ)² (πᵢπⱼ - πᵢⱼ)/πᵢⱼ` (the terms `i = j` vanish). -/
def sygEstimator (D : Measure (Finset U)) (y : U → ℝ) (s : Finset U) : ℝ :=
  2⁻¹ * ∑ i ∈ s, ∑ j ∈ s, (y i / inclusionProb D i - y j / inclusionProb D j) ^ 2 *
    (inclusionProb D i * inclusionProb D j - pairInclusionProb D i j) / pairInclusionProb D i j

/-- 1.1 For every design, the mean of the Horvitz–Thompson estimator is the total of `y` over the
units of nonzero inclusion probability; so it is unbiased when every `πᵢ > 0`. -/
theorem integral_horvitzThompson_eq_sum (D : Measure (Finset U)) [IsProbabilityMeasure D]
    (y : U → ℝ) :
    ∫ s, horvitzThompson D y s ∂D = ∑ i with inclusionProb D i ≠ 0, y i := by
  sorry

/-- 1.2 For every design, the variance of the Horvitz–Thompson estimator is
`∑ᵢ ∑ⱼ (πᵢⱼ - πᵢπⱼ) (yᵢ/πᵢ) (yⱼ/πⱼ)`. -/
theorem variance_horvitzThompson_eq_sum_sum (D : Measure (Finset U)) [IsProbabilityMeasure D]
    (y : U → ℝ) :
    variance (horvitzThompson D y) D =
      ∑ i, ∑ j, (pairInclusionProb D i j - inclusionProb D i * inclusionProb D j) *
        (y i / inclusionProb D i) * (y j / inclusionProb D j) := by
  sorry

/-- 1.3 For a design of fixed size `n`, the variance of the Horvitz–Thompson estimator has the
Sen–Yates–Grundy form `½ ∑ᵢ ∑ⱼ (πᵢπⱼ - πᵢⱼ) (yᵢ/πᵢ - yⱼ/πⱼ)²`, and if every pair of distinct units
has positive inclusion probability, the Sen–Yates–Grundy estimator is unbiased for it. -/
theorem variance_horvitzThompson_of_fixedSize (D : Measure (Finset U)) [IsProbabilityMeasure D]
    (y : U → ℝ) {n : ℕ} (hn : ∀ᵐ s ∂D, s.card = n) :
    variance (horvitzThompson D y) D =
        2⁻¹ * ∑ i, ∑ j, (inclusionProb D i * inclusionProb D j - pairInclusionProb D i j) *
          (y i / inclusionProb D i - y j / inclusionProb D j) ^ 2 ∧
      ((∀ i j, i ≠ j → 0 < pairInclusionProb D i j) →
        ∫ s, sygEstimator D y s ∂D = variance (horvitzThompson D y) D) := by
  sorry

end Designs

/-! ## Layer 2: sampling with replacement (Hansen–Hurwitz) -/

section WithReplacement

variable {U : Type*} [Fintype U] [MeasurableSpace U] [MeasurableSingletonClass U]

/-- 2. The law of `n` independent draws, each equal to unit `i` with probability `pᵢ`. -/
def ppsWithReplacement (p : StdSimplex ℝ≥0 U) (n : ℕ) : Measure (Fin n → U) :=
  Measure.pi fun _ : Fin n ↦ categoricalMeasure p

/-- 2. The Hansen–Hurwitz estimator `n⁻¹ ∑_r y_{w r} / p_{w r}` of the population total. -/
def hansenHurwitz (p : StdSimplex ℝ≥0 U) (y : U → ℝ) {n : ℕ} (w : Fin n → U) : ℝ :=
  (n : ℝ)⁻¹ * ∑ r, y (w r) / (p.weights (w r) : ℝ)

/-- 2.1 If `yᵢ = 0` for every unit with `pᵢ = 0`, and `n ≥ 1`: the Hansen–Hurwitz estimator is unbiased; its variance is
`n⁻¹ ∑ᵢ pᵢ (yᵢ/pᵢ - Y)² = n⁻¹ (∑ᵢ yᵢ²/pᵢ - Y²)` with `Y = ∑ᵢ yᵢ`; the variance is `0` exactly when
`yᵢ = Y pᵢ` for every unit; and for `n ≥ 2`, `(n(n - 1))⁻¹ ∑_r (y_{w r}/p_{w r} - Ŷ)²` is an
unbiased estimator of the variance. -/
theorem moments_hansenHurwitz (p : StdSimplex ℝ≥0 U) (y : U → ℝ)
    (hy : ∀ i, p.weights i = 0 → y i = 0) {n : ℕ} (hn : 1 ≤ n) :
    ∫ w, hansenHurwitz p y w ∂ppsWithReplacement p n = ∑ i, y i ∧
      variance (hansenHurwitz p y) (ppsWithReplacement p n) =
        (n : ℝ)⁻¹ * ∑ i, (p.weights i : ℝ) * (y i / (p.weights i : ℝ) - ∑ j, y j) ^ 2 ∧
      variance (hansenHurwitz p y) (ppsWithReplacement p n) =
        (n : ℝ)⁻¹ * ((∑ i, y i ^ 2 / (p.weights i : ℝ)) - (∑ i, y i) ^ 2) ∧
      (variance (hansenHurwitz p y) (ppsWithReplacement p n) = 0 ↔
        ∀ i, y i = (∑ j, y j) * (p.weights i : ℝ)) ∧
      (2 ≤ n →
        ∫ w, ((n : ℝ) * ((n : ℝ) - 1))⁻¹ *
            ∑ r, (y (w r) / (p.weights (w r) : ℝ) - hansenHurwitz p y w) ^ 2
          ∂ppsWithReplacement p n =
        variance (hansenHurwitz p y) (ppsWithReplacement p n)) := by
  sorry

end WithReplacement

/-! ## Layer 3: successive sampling without replacement (Des Raj) -/

section Successive

variable {U : Type*} [Fintype U] [DecidableEq U] [MeasurableSpace U] [MeasurableSingletonClass U]

/-- 3. The probability of the ordered sample `w` when each draw picks a unit not yet drawn with
probability proportional to `p`: `∏_r p_{w r} / (1 - ∑_{t < r} p_{w t})` if `w` is injective,
`0` otherwise. -/
def successiveProb (p : StdSimplex ℝ≥0 U) {n : ℕ} (w : Fin n → U) : ℝ :=
  if Function.Injective w then
    ∏ r, (p.weights (w r) : ℝ) / (1 - ∑ t with t < r, (p.weights (w t) : ℝ))
  else 0

/-- 3. The law of the ordered sample of `n` successive draws without replacement. -/
def successiveLaw (p : StdSimplex ℝ≥0 U) (n : ℕ) : Measure (Fin n → U) :=
  ∑ w, ENNReal.ofReal (successiveProb p w) • Measure.dirac w

/-- 3. Des Raj's term `z_r = ∑_{t < r} y_{w t} + y_{w r} (1 - ∑_{t < r} p_{w t}) / p_{w r}`. -/
def desRajTerm (p : StdSimplex ℝ≥0 U) (y : U → ℝ) {n : ℕ} (w : Fin n → U) (r : Fin n) : ℝ :=
  (∑ t with t < r, y (w t)) +
    y (w r) * (1 - ∑ t with t < r, (p.weights (w t) : ℝ)) / (p.weights (w r) : ℝ)

/-- 3. Des Raj's ordered estimator `z̄ = n⁻¹ ∑_r z_r` of the population total. -/
def desRaj (p : StdSimplex ℝ≥0 U) (y : U → ℝ) {n : ℕ} (w : Fin n → U) : ℝ :=
  (n : ℝ)⁻¹ * ∑ r, desRajTerm p y w r

/-- 3.1 If every `pᵢ > 0` and `n ≤ N`, the successive law is a probability measure, and keeping
the first `m ≤ n` draws maps it to the successive law of `m` draws. -/
theorem successiveLaw_isProbabilityMeasure_and_map (p : StdSimplex ℝ≥0 U)
    (hp : ∀ i, 0 < p.weights i) {n : ℕ} (hn : n ≤ Fintype.card U) :
    IsProbabilityMeasure (successiveLaw p n) ∧
      ∀ (m : ℕ) (hm : m ≤ n),
        (successiveLaw p n).map (fun w ↦ w ∘ Fin.castLE hm) = successiveLaw p m := by
  sorry

/-- 3.2 If every `pᵢ > 0` and `n ≤ N`: every Des Raj term is unbiased for the population total;
distinct terms are uncorrelated; for `n ≥ 1` Des Raj's estimator is unbiased; and for `n ≥ 2`,
`(n(n - 1))⁻¹ ∑_r (z_r - z̄)²` is an unbiased estimator of its variance. -/
theorem moments_desRaj (p : StdSimplex ℝ≥0 U) (hp : ∀ i, 0 < p.weights i) (y : U → ℝ)
    {n : ℕ} (hn : n ≤ Fintype.card U) :
    (∀ r, ∫ w, desRajTerm p y w r ∂successiveLaw p n = ∑ i, y i) ∧
      (∀ r r', r ≠ r' →
        covariance (fun w ↦ desRajTerm p y w r) (fun w ↦ desRajTerm p y w r')
          (successiveLaw p n) = 0) ∧
      (1 ≤ n → ∫ w, desRaj p y w ∂successiveLaw p n = ∑ i, y i) ∧
      (2 ≤ n →
        ∫ w, ((n : ℝ) * ((n : ℝ) - 1))⁻¹ * ∑ r, (desRajTerm p y w r - desRaj p y w) ^ 2
          ∂successiveLaw p n =
        variance (desRaj p y) (successiveLaw p n)) := by
  sorry

/-- 3.3 If every `pᵢ > 0` and `N ≥ 2`, the variance of Des Raj's estimator from two draws is
`(1 - ½ ∑ᵢ pᵢ²) · ½ ∑ᵢ pᵢ (yᵢ/pᵢ - Y)² - ¼ ∑ᵢ pᵢ² (yᵢ/pᵢ - Y)²`, with `Y = ∑ᵢ yᵢ`. -/
theorem variance_desRaj_two (p : StdSimplex ℝ≥0 U) (hp : ∀ i, 0 < p.weights i) (y : U → ℝ)
    (hN : 2 ≤ Fintype.card U) :
    variance (desRaj p y) (successiveLaw p 2) =
      (1 - (∑ i, (p.weights i : ℝ) ^ 2) / 2) / 2 *
          ∑ i, (p.weights i : ℝ) * (y i / (p.weights i : ℝ) - ∑ j, y j) ^ 2 -
        4⁻¹ * ∑ i, (p.weights i : ℝ) ^ 2 * (y i / (p.weights i : ℝ) - ∑ j, y j) ^ 2 := by
  sorry

/-! ## Layer 4: ordered and unordered estimators (Murthy) -/

/-- 4. The unordered estimator of an ordered estimator `t`: the `μ`-weighted average of `t` over
the ordered samples with the same set of units as `w`. -/
def unorderedEstimator {n : ℕ} (μ : Measure (Fin n → U)) (t : (Fin n → U) → ℝ)
    (w : Fin n → U) : ℝ :=
  (∑ v with Finset.univ.image v = Finset.univ.image w, μ.real {v} * t v) /
    μ.real {v | Finset.univ.image v = Finset.univ.image w}

/-- 4.1 For every law `μ` of ordered samples and every ordered estimator `t`, the unordered
estimator has the same mean, and `Var t = Var t_u + E[(t - t_u)²]`. -/
theorem integral_and_variance_unorderedEstimator {n : ℕ}
    (μ : Measure (Fin n → U)) [IsProbabilityMeasure μ] (t : (Fin n → U) → ℝ) :
    ∫ w, unorderedEstimator μ t w ∂μ = ∫ w, t w ∂μ ∧
      variance t μ =
        variance (unorderedEstimator μ t) μ + ∫ w, (t w - unorderedEstimator μ t w) ^ 2 ∂μ := by
  sorry

/-- 4.2 If every `pᵢ > 0` and `N ≥ 2`, Murthy's estimator from two successive draws is
`((1 - pⱼ) yᵢ/pᵢ + (1 - pᵢ) yⱼ/pⱼ) / (2 - pᵢ - pⱼ)` on the sample `(i, j)`; its variance is
`½ ∑ᵢ ∑ⱼ pᵢpⱼ (1 - pᵢ - pⱼ)/(2 - pᵢ - pⱼ) · (yᵢ/pᵢ - yⱼ/pⱼ)²`; and
`(1 - pᵢ - pⱼ)(1 - pᵢ)(1 - pⱼ)/(2 - pᵢ - pⱼ)² · (yᵢ/pᵢ - yⱼ/pⱼ)²` is an unbiased estimator of
that variance. -/
theorem murthy_two (p : StdSimplex ℝ≥0 U) (hp : ∀ i, 0 < p.weights i) (y : U → ℝ)
    (hN : 2 ≤ Fintype.card U) :
    (∀ w : Fin 2 → U, w 0 ≠ w 1 →
      unorderedEstimator (successiveLaw p 2) (desRaj p y) w =
        ((1 - (p.weights (w 1) : ℝ)) * (y (w 0) / (p.weights (w 0) : ℝ)) +
            (1 - (p.weights (w 0) : ℝ)) * (y (w 1) / (p.weights (w 1) : ℝ))) /
          (2 - (p.weights (w 0) : ℝ) - (p.weights (w 1) : ℝ))) ∧
      variance (unorderedEstimator (successiveLaw p 2) (desRaj p y)) (successiveLaw p 2) =
        2⁻¹ * ∑ i, ∑ j, (p.weights i : ℝ) * (p.weights j : ℝ) *
            (1 - (p.weights i : ℝ) - (p.weights j : ℝ)) /
              (2 - (p.weights i : ℝ) - (p.weights j : ℝ)) *
          (y i / (p.weights i : ℝ) - y j / (p.weights j : ℝ)) ^ 2 ∧
      ∫ w, (1 - (p.weights (w 0) : ℝ) - (p.weights (w 1) : ℝ)) *
            (1 - (p.weights (w 0) : ℝ)) * (1 - (p.weights (w 1) : ℝ)) /
              (2 - (p.weights (w 0) : ℝ) - (p.weights (w 1) : ℝ)) ^ 2 *
            (y (w 0) / (p.weights (w 0) : ℝ) - y (w 1) / (p.weights (w 1) : ℝ)) ^ 2
          ∂successiveLaw p 2 =
        variance (unorderedEstimator (successiveLaw p 2) (desRaj p y)) (successiveLaw p 2) := by
  sorry

end Successive

/-! ## Layer 5: the Midzuno–Sen design -/

section Midzuno

variable {U : Type*} [Fintype U] [DecidableEq U] [MeasurableSpace (Finset U)]
  [MeasurableSingletonClass (Finset U)]

/-- 5. The Midzuno–Sen design of size `n`: a first unit `i` drawn with probability `pᵢ`, then a
uniform set of `n - 1` of the other units. -/
def midzunoDesign (p : StdSimplex ℝ≥0 U) (n : ℕ) : Measure (Finset U) :=
  ∑ i, (p.weights i : ℝ≥0∞) • (uniformOn {t : Finset U | t.card = n - 1 ∧ i ∉ t}).map (insert i)

/-- 5.1 For `1 ≤ n ≤ N`, the Midzuno–Sen design is a probability measure; a set `s` of `n` units
has probability `(∑_{i ∈ s} pᵢ) / C(N - 1, n - 1)`; `πᵢ = pᵢ + (1 - pᵢ)(n - 1)/(N - 1)`; for
`i ≠ j`, `πᵢⱼ = (n - 1)/(N - 1) · (pᵢ + pⱼ) + (1 - pᵢ - pⱼ)(n - 1)(n - 2)/((N - 1)(N - 2))` and
`πᵢπⱼ - πᵢⱼ = (N - n)/(N - 1)² · ((N - n) pᵢpⱼ + (n - 1)/(N - 2) · (1 - pᵢ - pⱼ))`. -/
theorem midzunoDesign_inclusionProb (p : StdSimplex ℝ≥0 U) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) :
    IsProbabilityMeasure (midzunoDesign p n) ∧
      (∀ s : Finset U, s.card = n →
        (midzunoDesign p n).real {s} =
          (∑ i ∈ s, (p.weights i : ℝ)) / ((Fintype.card U - 1).choose (n - 1) : ℝ)) ∧
      (∀ i, inclusionProb (midzunoDesign p n) i =
        (p.weights i : ℝ) + (1 - (p.weights i : ℝ)) * ((n : ℝ) - 1) /
          ((Fintype.card U : ℝ) - 1)) ∧
      (∀ i j, i ≠ j → pairInclusionProb (midzunoDesign p n) i j =
        ((n : ℝ) - 1) / ((Fintype.card U : ℝ) - 1) * ((p.weights i : ℝ) + (p.weights j : ℝ)) +
          (1 - (p.weights i : ℝ) - (p.weights j : ℝ)) * (((n : ℝ) - 1) * ((n : ℝ) - 2)) /
            (((Fintype.card U : ℝ) - 1) * ((Fintype.card U : ℝ) - 2))) ∧
      (∀ i j, i ≠ j →
        inclusionProb (midzunoDesign p n) i * inclusionProb (midzunoDesign p n) j -
            pairInclusionProb (midzunoDesign p n) i j =
          ((Fintype.card U : ℝ) - n) / ((Fintype.card U : ℝ) - 1) ^ 2 *
            (((Fintype.card U : ℝ) - n) * (p.weights i : ℝ) * (p.weights j : ℝ) +
              ((n : ℝ) - 1) / ((Fintype.card U : ℝ) - 2) *
                (1 - (p.weights i : ℝ) - (p.weights j : ℝ)))) := by
  sorry

/-- 5.2 (Lahiri–Midzuno–Sen) If every `xᵢ > 0`, `pᵢ = xᵢ / ∑ⱼ xⱼ` for every unit and
`1 ≤ n ≤ N`, the ratio estimator is exactly unbiased for the population mean under the
Midzuno–Sen design. -/
theorem integral_ratioEstimator_midzunoDesign (p : StdSimplex ℝ≥0 U) (x y : U → ℝ)
    (hx : ∀ i, 0 < x i) (hpx : ∀ i, (p.weights i : ℝ) = x i / ∑ j, x j) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) :
    ∫ s, ratioEstimator y x s ∂midzunoDesign p n = popMean y := by
  sorry

/-- 5.3 For `1 ≤ n ≤ N`, the Sen–Yates–Grundy estimator under the Midzuno–Sen design is
nonnegative on every sample; if moreover every `pᵢ > 0` and `n ≥ 2`, it is unbiased for the
variance of the Horvitz–Thompson estimator. -/
theorem sygEstimator_midzunoDesign (p : StdSimplex ℝ≥0 U) (y : U → ℝ) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) :
    (∀ s, 0 ≤ sygEstimator (midzunoDesign p n) y s) ∧
      ((∀ i, 0 < p.weights i) → 2 ≤ n →
        ∫ s, sygEstimator (midzunoDesign p n) y s ∂midzunoDesign p n =
          variance (horvitzThompson (midzunoDesign p n) y) (midzunoDesign p n)) := by
  sorry

/-- 5.4 Let `1 ≤ n ≤ N` and `π : U → ℝ` with `∑ᵢ πᵢ = n`. Some Midzuno–Sen design of size `n` has
inclusion probabilities `π` if and only if `πᵢ ≥ (n - 1)/(N - 1)` for every unit; and for
`n < N` its selection probabilities are then `pᵢ = ((N - 1) πᵢ - (n - 1)) / (N - n)`. -/
theorem exists_midzunoDesign_inclusionProb_eq_iff (π : U → ℝ) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ Fintype.card U) (hπ : ∑ i, π i = n) :
    ((∃ p : StdSimplex ℝ≥0 U, ∀ i, inclusionProb (midzunoDesign p n) i = π i) ↔
        ∀ i, ((n : ℝ) - 1) / ((Fintype.card U : ℝ) - 1) ≤ π i) ∧
      (n < Fintype.card U → ∀ p : StdSimplex ℝ≥0 U,
        (∀ i, inclusionProb (midzunoDesign p n) i = π i) →
          ∀ i, (p.weights i : ℝ) =
            (((Fintype.card U : ℝ) - 1) * π i - ((n : ℝ) - 1)) /
              ((Fintype.card U : ℝ) - n)) := by
  sorry

end Midzuno

end TauCetiRoadmap.PPSSamplingHansenHurwitzMidzuno
