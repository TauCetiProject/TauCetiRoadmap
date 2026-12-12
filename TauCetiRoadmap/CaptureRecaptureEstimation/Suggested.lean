import Mathlib
import TauCeti.Probability.Distributions.Hypergeometric.Basic

/-!
# Capture–recapture estimation of a closed population: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

Two samples: `n₁` animals are marked, a second sample of `n₂` animals is drawn without
replacement from the `N` animals, and the number `m` of marked animals in it has Tau Ceti's
hypergeometric law `hypergeometricMeasure N n₁ n₂`. Several samples: independent uniform samples
of fixed sizes `n i` from a finite population `α` (Darroch's model B), or independent Bernoulli
trapping (Darroch's model A, through Mathlib's `setBernoulli`).

The headlines, as in the README's Summary: the exact unbiasedness of Seber's variance estimator
for Chapman's estimator when `n₁ + n₂ ≥ N` (2.2), which rests on the inverse rising-factorial
moments of the hypergeometric law (1.1) and on Chapman's bias (2.1); the maximisers of the
two-sample likelihood in `N`, `⌊n₁n₂/m⌋` with its tie (2.3), and its lack of a maximiser when
there is no recapture (2.4); under model B the law of the capture histories (3.1), the expected
number of animals never seen (3.2), the root and the integer maximisers of Darroch's likelihood
equation (3.4), and the lack of a maximiser when no animal is seen twice (3.5); and the reduction
of model A to model B given the sample sizes (3.6).
-/

noncomputable section

open MeasureTheory ProbabilityTheory TauCeti.Probability Filter Topology
open scoped unitInterval

namespace TauCetiRoadmap.CaptureRecaptureEstimation

/-! ## Layer 1: inverse factorial moments of the hypergeometric law -/

/-- 1.1 Inverse rising-factorial moments of the hypergeometric law: for `n₁, n₂ ≤ N` and every
`j`, `E[(n₁+1)^(j) (n₂+1)^(j) / (m+1)^(j)]` equals `(N+1)^(j)` times one minus the `j` missing
Vandermonde terms over `C(N + j, n₂ + j)` (rising factorials `Nat.ascFactorial`); for `j ≥ 1`
it equals `(N+1)^(j)` exactly when `N ≤ n₁ + n₂`. -/
theorem integral_ascFactorial_div_hypergeometricMeasure {N n₁ n₂ : ℕ} (h₁ : n₁ ≤ N)
    (h₂ : n₂ ≤ N) (j : ℕ) :
    (∫ k, ((n₁ + 1).ascFactorial j * (n₂ + 1).ascFactorial j : ℝ) / (k + 1).ascFactorial j
        ∂hypergeometricMeasure N n₁ n₂) =
      (N + 1).ascFactorial j *
        (1 - (∑ i ∈ Finset.range j, (n₁ + j).choose i * (N - n₁).choose (n₂ + j - i) : ℝ) /
          (N + j).choose (n₂ + j)) ∧
    (1 ≤ j →
      ((∫ k, ((n₁ + 1).ascFactorial j * (n₂ + 1).ascFactorial j : ℝ) / (k + 1).ascFactorial j
          ∂hypergeometricMeasure N n₁ n₂) = (N + 1).ascFactorial j ↔ N ≤ n₁ + n₂)) := by
  sorry

/-! ## Layer 2: two samples -/

/-- 2.1 Chapman's estimator `(n₁ + 1)(n₂ + 1)/(m + 1) − 1` of the population size. -/
def chapmanEstimator (n₁ n₂ m : ℕ) : ℝ :=
  (((n₁ + 1) * (n₂ + 1) : ℕ) : ℝ) / ((m + 1 : ℕ) : ℝ) - 1

/-- 2.1 Chapman's estimator has bias `−(N + 1) C(N − n₁, n₂ + 1)/C(N + 1, n₂ + 1)`, and it is
unbiased exactly when `N ≤ n₁ + n₂`. -/
theorem integral_chapmanEstimator {N n₁ n₂ : ℕ} (h₁ : n₁ ≤ N) (h₂ : n₂ ≤ N) :
    (N : ℝ) - ∫ m, chapmanEstimator n₁ n₂ m ∂hypergeometricMeasure N n₁ n₂ =
        (N + 1) * ((N - n₁).choose (n₂ + 1) : ℝ) / (N + 1).choose (n₂ + 1) ∧
      ((∫ m, chapmanEstimator n₁ n₂ m ∂hypergeometricMeasure N n₁ n₂) = N ↔ N ≤ n₁ + n₂) := by
  sorry

/-- 2.2 Seber's variance estimator `(n₁ + 1)(n₂ + 1)(n₁ − m)(n₂ − m)/((m + 1)²(m + 2))`, with
real subtraction. -/
def seberVarianceEstimator (n₁ n₂ m : ℕ) : ℝ :=
  ((n₁ : ℝ) + 1) * ((n₂ : ℝ) + 1) * ((n₁ : ℝ) - m) * ((n₂ : ℝ) - m) /
    (((m : ℝ) + 1) ^ 2 * ((m : ℝ) + 2))

/-- 2.2 When `n₁ + n₂ ≥ N`, Seber's variance estimator is exactly unbiased for the variance of
Chapman's estimator. -/
theorem integral_seberVarianceEstimator {N n₁ n₂ : ℕ} (h₁ : n₁ ≤ N) (h₂ : n₂ ≤ N)
    (h : N ≤ n₁ + n₂) :
    ∫ m, seberVarianceEstimator n₁ n₂ m ∂hypergeometricMeasure N n₁ n₂ =
      variance (chapmanEstimator n₁ n₂) (hypergeometricMeasure N n₁ n₂) := by
  sorry

/-- 2.3 The two-sample likelihood of the population size `N` for observed `(n₁, n₂, m)`: the
hypergeometric probability of `m`. -/
def petersenLikelihood (n₁ n₂ m N : ℕ) : ℝ :=
  (hypergeometricMeasure N n₁ n₂).real {m}

/-- 2.3 Petersen's maximum-likelihood estimate: for `1 ≤ m ≤ min n₁ n₂` the natural-number
quotient `n₁ * n₂ / m` maximises the likelihood, and `N` is a maximiser exactly when
`n₁ + n₂ − m ≤ N` and `N m ≤ n₁ n₂ ≤ (N + 1) m`. -/
theorem petersenLikelihood_isMax_iff {n₁ n₂ m : ℕ} (hm : 1 ≤ m) (h₁ : m ≤ n₁) (h₂ : m ≤ n₂) :
    (∀ N', petersenLikelihood n₁ n₂ m N' ≤ petersenLikelihood n₁ n₂ m (n₁ * n₂ / m)) ∧
      ∀ N, (∀ N', petersenLikelihood n₁ n₂ m N' ≤ petersenLikelihood n₁ n₂ m N) ↔
        (n₁ + n₂ - m ≤ N ∧ N * m ≤ n₁ * n₂ ∧ n₁ * n₂ ≤ (N + 1) * m) := by
  sorry

/-- 2.4 No recapture (`m = 0`, `n₁, n₂ ≥ 1`): the likelihood vanishes below `n₁ + n₂`, increases
strictly from there on and tends to `1`; it has no maximiser. -/
theorem petersenLikelihood_zero {n₁ n₂ : ℕ} (h₁ : 1 ≤ n₁) (h₂ : 1 ≤ n₂) :
    (∀ N < n₁ + n₂, petersenLikelihood n₁ n₂ 0 N = 0) ∧
      StrictMonoOn (petersenLikelihood n₁ n₂ 0) (Set.Ici (n₁ + n₂)) ∧
      Tendsto (petersenLikelihood n₁ n₂ 0) atTop (𝓝 1) := by
  sorry

/-! ## Layer 3: several samples -/

section MultiSample

variable {α ι : Type*} [Fintype α] [Fintype ι]

variable (α) in
/-- 3.1 Darroch's model B: independent samples, sample `i` uniform among the subsets of `α` with
`n i` elements. -/
def multiSampleLaw (n : ι → ℕ) : Measure (ι → Set α) :=
  Measure.pi fun i ↦ uniformOn {t : Set α | t.ncard = n i}

open Classical in
/-- 3.1 The capture history of animal `a`: the set of samples that contain it. -/
def captureHistory (S : ι → Set α) (a : α) : Finset ι :=
  Finset.univ.filter fun i ↦ a ∈ S i

/-- 3.1 Darroch's likelihood of `N` given the sample sizes `n` and the number `r` of distinct
animals seen: `N(N − 1)⋯(N − r + 1) / ∏ᵢ C(N, nᵢ)` (Lean's `x / 0 = 0`). -/
def darrochLikelihood (n : ι → ℕ) (r N : ℕ) : ℝ :=
  (N.descFactorial r : ℝ) / ∏ i, (N.choose (n i) : ℝ)

/-- 3.1 Under model B, the probability that `u J` animals have capture history `J` for every
nonempty `J` is `darrochLikelihood n r N / ∏_J (u J)!`, with `r = ∑_J u J`; it depends on `N`
only through `r`. -/
theorem multiSampleLaw_real_captureHistory [DecidableEq ι] (n : ι → ℕ) (u : Finset ι → ℕ)
    (hu₀ : u ∅ = 0) (hu : ∀ i, ∑ J ∈ Finset.univ.filter (fun J ↦ i ∈ J), u J = n i) :
    (multiSampleLaw α n).real
        {S | ∀ J : Finset ι, J.Nonempty → {a | captureHistory S a = J}.ncard = u J} =
      darrochLikelihood n (∑ J, u J) (Fintype.card α) / ∏ J, ((u J).factorial : ℝ) := by
  sorry

/-- 3.2 Under model B the expected number of animals never caught is `N ∏ᵢ (1 − nᵢ/N)`. -/
theorem integral_ncard_compl_iUnion (n : ι → ℕ) (hn : ∀ i, n i ≤ Fintype.card α) :
    ∫ S, ((⋃ i, S i)ᶜ.ncard : ℝ) ∂multiSampleLaw α n =
      Fintype.card α * ∏ i, (1 - (n i : ℝ) / Fintype.card α) := by
  sorry

/-- 3.3 The second factorial moment of the number `U` of animals never caught:
`E[U(U − 1)] = N(N − 1) ∏ᵢ (N − nᵢ)(N − nᵢ − 1)/(N(N − 1))`. -/
theorem integral_ncard_compl_iUnion_mul_sub_one (n : ι → ℕ) (hn : ∀ i, n i ≤ Fintype.card α) :
    ∫ S, ((⋃ i, S i)ᶜ.ncard : ℝ) * (((⋃ i, S i)ᶜ.ncard : ℝ) - 1) ∂multiSampleLaw α n =
      Fintype.card α * ((Fintype.card α : ℝ) - 1) *
        ∏ i, (((Fintype.card α : ℝ) - n i) * ((Fintype.card α : ℝ) - n i - 1) /
          ((Fintype.card α : ℝ) * ((Fintype.card α : ℝ) - 1))) := by
  sorry

/-- 3.4 Darroch's maximum-likelihood estimate: if `nᵢ ≤ r < ∑ᵢ nᵢ` for all `i`, the equation
`1 − r/x = ∏ᵢ (1 − nᵢ/x)` has exactly one root `x ≥ r`, and `N` maximises `darrochLikelihood`
exactly when `r ≤ N ≤ x ≤ N + 1`. -/
theorem darrochLikelihood_isMax_iff {n : ι → ℕ} {r : ℕ} (hle : ∀ i, n i ≤ r)
    (hlt : r < ∑ i, n i) :
    ∃ x : ℝ, (r : ℝ) ≤ x ∧ 1 - r / x = ∏ i, (1 - (n i : ℝ) / x) ∧
      (∀ y : ℝ, (r : ℝ) ≤ y → 1 - r / y = ∏ i, (1 - (n i : ℝ) / y) → y = x) ∧
      ∀ N : ℕ, (∀ N' : ℕ, darrochLikelihood n r N' ≤ darrochLikelihood n r N) ↔
        (r ≤ N ∧ (N : ℝ) ≤ x ∧ x ≤ N + 1) := by
  sorry

/-- 3.5 No animal caught twice (`r = ∑ᵢ nᵢ`, two samples nonempty): Darroch's likelihood
vanishes below `r`, increases strictly from `r` on and tends to `∏ᵢ nᵢ!`; it has no maximiser. -/
theorem darrochLikelihood_sum {n : ι → ℕ} {i j : ι} (hij : i ≠ j) (hi : 1 ≤ n i)
    (hj : 1 ≤ n j) :
    (∀ N < ∑ k, n k, darrochLikelihood n (∑ k, n k) N = 0) ∧
      StrictMonoOn (darrochLikelihood n (∑ k, n k)) (Set.Ici (∑ k, n k)) ∧
      Tendsto (darrochLikelihood n (∑ k, n k)) atTop (𝓝 (∏ k, ((n k).factorial : ℝ))) := by
  sorry

/-- 3.6 Darroch's model A conditioned on the sample sizes is model B: under independent
Bernoulli trapping, sample `i` catching each animal with probability `p i`, conditioning on
the event that sample `i` has `n i` animals for every `i` (of positive probability) gives
`multiSampleLaw α n`. -/
theorem cond_pi_setBernoulli (n : ι → ℕ) (p : ι → I)
    (h : Measure.pi (fun i ↦ setBernoulli (Set.univ : Set α) (p i))
      {S | ∀ i, (S i).ncard = n i} ≠ 0) :
    (Measure.pi fun i ↦ setBernoulli (Set.univ : Set α) (p i))[|{S | ∀ i, (S i).ncard = n i}] =
      multiSampleLaw α n := by
  sorry

end MultiSample

end TauCetiRoadmap.CaptureRecaptureEstimation
