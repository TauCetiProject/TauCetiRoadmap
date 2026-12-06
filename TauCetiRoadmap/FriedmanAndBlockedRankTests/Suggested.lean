module

public import Mathlib
public import TauCeti.Probability.Exchangeability.Family
public import TauCeti.Probability.Distributions.ChiSquared.Basic

/-!
# Friedman's test and rank tests in blocks: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the targets of the README, together with the definitions
their statements need. The headlines are the exact null mean and variance of Friedman's statistic
(`integral_variance_friedmanStatistic`), its chi-squared limit as the number of blocks grows
(`tendstoInDistribution_friedmanStatistic`), Kendall's coefficient of concordance and its relation
to Spearman's correlations (`kendallW_mem_Icc_and_spearman`), the null moments and normal limit of
Page's trend statistic (`integral_variance_pageStatistic`, `tendstoInDistribution_pageStatistic`),
the reduction of two treatments to the sign test (`friedmanStatistic_two_and_signCount`), and the
mean of the tie-corrected statistic under within-block exchangeability with ties allowed
(`integral_tieCorrectedFriedman`).

Data are `x : Fin n → Fin k → ℝ`, `n` blocks of `k` treatments. A block law is a probability
measure on `Fin k → ℝ`; under the null hypothesis the blocks are independent, so the data have the
law `Measure.pi P`, and each block law is exchangeable in Tau Ceti's sense
(`TauCeti.Probability.ExchangeableFamily` of the coordinates). `rank` and `spearmanRho` are copied
verbatim from `MathematicalStatisticsNonparametric`; `rank` gives tied entries the largest rank,
and `midrank` is the average rank of a tie group.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal NNReal

namespace TauCetiRoadmap.FriedmanAndBlockedRankTests

attribute [local instance] Classical.propDecidable

/-! ## Layer 1: ranks and midranks within one block -/

section Layer1

/-- **1.1** The rank `#{j | x j ≤ x i}`, one-based for distinct entries. (Copied verbatim from
MathematicalStatisticsNonparametric 3.1.) -/
def rank {n : ℕ} (x : Fin n → ℝ) (i : Fin n) : ℕ :=
  (Finset.univ.filter fun j ↦ x j ≤ x i).card

/-- **1.1** The midrank: the rank `#{j | x j ≤ x i}` lowered by half the number of other entries
tied with `x i`, which is the average of the positions occupied by the tie group of `x i`. -/
def midrank {k : ℕ} (x : Fin k → ℝ) (i : Fin k) : ℝ :=
  (rank x i : ℝ) - (((Finset.univ.filter fun j ↦ x j = x i).card : ℝ) - 1) / 2

/-- **1.1** Basic properties of midranks: the midranks sum to `k (k + 1) / 2` for every vector,
the midrank is the average `(#{j | x j < x i} + 1 + rank x i) / 2` of the first and last position
of the tie group, and without ties the midrank is the rank. -/
theorem sum_midrank {k : ℕ} (x : Fin k → ℝ) :
    ∑ i, midrank x i = (k : ℝ) * (k + 1) / 2 ∧
      (∀ i, midrank x i =
        (((Finset.univ.filter fun j ↦ x j < x i).card : ℝ) + 1 + rank x i) / 2) ∧
      (Function.Injective x → ∀ i, midrank x i = rank x i) := by
  sorry

/-- **1.2** The centred sum of squares of midranks:
`∑ i, (midrank x i - (k + 1)/2)² = (k³ - k)/12 - (1/12) ∑ (t³ - t)`, the last sum over the
distinct values of `x`, with `t` the number of entries equal to that value. -/
theorem sum_sq_midrank_sub {k : ℕ} (x : Fin k → ℝ) :
    ∑ i, (midrank x i - ((k : ℝ) + 1) / 2) ^ 2 =
      ((k : ℝ) ^ 3 - k) / 12 -
        (∑ v ∈ Finset.univ.image x,
          (((Finset.univ.filter fun j ↦ x j = v).card : ℝ) ^ 3 -
            (Finset.univ.filter fun j ↦ x j = v).card)) / 12 := by
  sorry

end Layer1

/-! ## Layer 2: Friedman's statistic and Kendall's coefficient of concordance -/

section Layer2

/-- **2.1** The rank sum `R j = ∑ b, rank (x b) j` of treatment `j` over the blocks. -/
def rankSum {n k : ℕ} (x : Fin n → Fin k → ℝ) (j : Fin k) : ℝ :=
  ∑ b, (rank (x b) j : ℝ)

/-- **2.1** The null law of the rank matrix and the moments of within-block ranks. Let the block
laws `P b` be exchangeable with almost surely distinct entries, and the blocks independent. Then
the rank matrix is uniform on the `(k!)ⁿ` arrays of permutations, and each within-block rank has
mean `(k + 1)/2`, variance `(k² - 1)/12`, and covariance `-(k + 1)/12` with every other rank of
its block. -/
theorem measure_rank_eq_perm_and_moments {n k : ℕ} (P : Fin n → Measure (Fin k → ℝ))
    [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hties : ∀ b, ∀ᵐ x ∂(P b), Function.Injective x) :
    (∀ σ : Fin n → Equiv.Perm (Fin k),
      Measure.pi P {x | ∀ b j, rank (x b) j = (σ b j : ℕ) + 1} =
        (((k.factorial : ℝ≥0∞)) ^ n)⁻¹) ∧
    (∀ b j, ∫ x, (rank (x b) j : ℝ) ∂Measure.pi P = ((k : ℝ) + 1) / 2 ∧
      Var[fun x ↦ (rank (x b) j : ℝ); Measure.pi P] = ((k : ℝ) ^ 2 - 1) / 12) ∧
    (∀ b j l, j ≠ l →
      cov[fun x ↦ (rank (x b) j : ℝ), fun x ↦ (rank (x b) l : ℝ); Measure.pi P] =
        -((k : ℝ) + 1) / 12) := by
  sorry

/-- **2.2** Friedman's statistic `12/(n k (k + 1)) ∑ j, R j² - 3 n (k + 1)`. -/
def friedmanStatistic {n k : ℕ} (x : Fin n → Fin k → ℝ) : ℝ :=
  12 / ((n : ℝ) * k * (k + 1)) * (∑ j, rankSum x j ^ 2) - 3 * n * (k + 1)

/-- **2.2** The exact null mean and variance of Friedman's statistic: for `n ≥ 1` blocks and
`k ≥ 1` treatments, under independent exchangeable blocks without ties,
`E Q = k - 1` and `Var Q = 2 (k - 1)(n - 1)/n`. -/
theorem integral_variance_friedmanStatistic {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (P : Fin n → Measure (Fin k → ℝ)) [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hties : ∀ b, ∀ᵐ x ∂(P b), Function.Injective x) :
    ∫ x, friedmanStatistic x ∂Measure.pi P = (k : ℝ) - 1 ∧
      Var[friedmanStatistic; Measure.pi P] = 2 * ((k : ℝ) - 1) * ((n : ℝ) - 1) / n := by
  sorry

/-- **2.3** Kendall's coefficient of concordance `W = Q / (n (k - 1))`. -/
def kendallW {n k : ℕ} (x : Fin n → Fin k → ℝ) : ℝ :=
  friedmanStatistic x / ((n : ℝ) * ((k : ℝ) - 1))

/-- **2.3** Spearman's rank correlation `1 - 6 ∑ (R i - S i)² / (n (n² - 1))`, with `R`, `S`
the ranks of the two coordinates. (Copied verbatim from MathematicalStatisticsNonparametric
3.3.) -/
def spearmanRho {n : ℕ} (z : Fin n → ℝ × ℝ) : ℝ :=
  1 - 6 * (∑ i, ((rank (fun j ↦ (z j).1) i : ℝ) - rank (fun j ↦ (z j).2) i) ^ 2) /
    (n * ((n : ℝ) ^ 2 - 1))

/-- **2.3** Kendall's `W` for `n ≥ 1` blocks without ties and `k ≥ 2` treatments: it lies in
`[0, 1]`, it equals `1` exactly when all blocks have the same ranking, and
`n² W = n + 2 ∑_{b < b'} ρ(b, b')` with `ρ(b, b')` Spearman's correlation of blocks `b`, `b'`. -/
theorem kendallW_mem_Icc_and_spearman {n k : ℕ} (hn : 0 < n) (hk : 2 ≤ k)
    (x : Fin n → Fin k → ℝ) (hx : ∀ b, Function.Injective (x b)) :
    kendallW x ∈ Icc (0 : ℝ) 1 ∧
      (kendallW x = 1 ↔ ∀ b b', rank (x b) = rank (x b')) ∧
      (n : ℝ) ^ 2 * kendallW x =
        n + 2 * ∑ p ∈ (Finset.univ : Finset (Fin n × Fin n)).filter (fun p ↦ p.1 < p.2),
          spearmanRho (fun j ↦ (x p.1 j, x p.2 j)) := by
  sorry

/-- **2.4** Friedman's chi-squared limit: for fixed `k ≥ 1` and block laws `P b` exchangeable
without ties (not necessarily identical), Friedman's statistic of the first `n` blocks converges in
law to `χ²_{k-1}` as `n → ∞`. The probability-measure instance of the limit law is a hypothesis,
discharged by Tau Ceti's `isProbabilityMeasure_chiSquaredMeasure`. -/
theorem tendstoInDistribution_friedmanStatistic {k : ℕ} (hk : 0 < k)
    [IsProbabilityMeasure (TauCeti.Probability.chiSquaredMeasure ((k - 1 : ℕ) : ℝ))]
    (P : ℕ → Measure (Fin k → ℝ)) [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hties : ∀ b, ∀ᵐ x ∂(P b), Function.Injective x) :
    TendstoInDistribution (fun (n : ℕ) (x : Fin n → Fin k → ℝ) ↦ friedmanStatistic x) atTop id
      (fun n ↦ Measure.pi fun b : Fin n ↦ P b)
      (TauCeti.Probability.chiSquaredMeasure ((k - 1 : ℕ) : ℝ)) := by
  sorry

end Layer2

/-! ## Layer 3: Page's trend statistic and two treatments -/

section Layer3

/-- **3.1** Page's statistic `L = ∑ j, (j + 1) R j`, the treatments in their hypothesized order. -/
def pageStatistic {n k : ℕ} (x : Fin n → Fin k → ℝ) : ℝ :=
  ∑ j : Fin k, (((j : ℕ) : ℝ) + 1) * rankSum x j

/-- **3.1** The exact null mean and variance of Page's statistic:
`E L = n k (k + 1)²/4` and `Var L = n k² (k + 1)(k² - 1)/144`. -/
theorem integral_variance_pageStatistic {n k : ℕ} (P : Fin n → Measure (Fin k → ℝ))
    [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hties : ∀ b, ∀ᵐ x ∂(P b), Function.Injective x) :
    ∫ x, pageStatistic x ∂Measure.pi P = (n : ℝ) * k * ((k : ℝ) + 1) ^ 2 / 4 ∧
      Var[pageStatistic; Measure.pi P] =
        (n : ℝ) * (k : ℝ) ^ 2 * ((k : ℝ) + 1) * ((k : ℝ) ^ 2 - 1) / 144 := by
  sorry

/-- **3.2** Page's normal limit: for fixed `k ≥ 2`, the standardized statistic
`(L - E L)/√(Var L)` converges in law to `N(0, 1)` as the number of blocks grows. -/
theorem tendstoInDistribution_pageStatistic {k : ℕ} (hk : 2 ≤ k)
    (P : ℕ → Measure (Fin k → ℝ)) [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hties : ∀ b, ∀ᵐ x ∂(P b), Function.Injective x) :
    TendstoInDistribution (fun (n : ℕ) (x : Fin n → Fin k → ℝ) ↦
        (pageStatistic x - n * k * ((k : ℝ) + 1) ^ 2 / 4) /
          √((n : ℝ) * (k : ℝ) ^ 2 * ((k : ℝ) + 1) * ((k : ℝ) ^ 2 - 1) / 144))
      atTop id (fun n ↦ Measure.pi fun b : Fin n ↦ P b) (gaussianReal 0 1) := by
  sorry

/-- **3.3** Two treatments: with `S` the number of blocks in which the second treatment is the
larger, `Q = (2 S - n)²/n` for data without ties in any block, and under the null hypothesis
`S` is binomial with parameters `n` and `1/2`, the null law of the sign test. -/
theorem friedmanStatistic_two_and_signCount {n : ℕ} :
    (∀ x : Fin n → Fin 2 → ℝ, (∀ b, x b 0 ≠ x b 1) →
      friedmanStatistic x =
        (2 * ((Finset.univ.filter fun b ↦ x b 0 < x b 1).card : ℝ) - n) ^ 2 / n) ∧
    ∀ (P : Fin n → Measure (Fin 2 → ℝ)) [∀ b, IsProbabilityMeasure (P b)],
      (∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j) →
      (∀ b, ∀ᵐ x ∂(P b), Function.Injective x) → ∀ m : ℕ,
      Measure.pi P {x | m ≤ (Finset.univ.filter fun b ↦ x b 0 < x b 1).card} =
        ∑ j ∈ Finset.Icc m n, (n.choose j : ℝ≥0∞) / 2 ^ n := by
  sorry

end Layer3

/-! ## Layer 4: ties -/

section Layer4

/-- **4.1** The midrank sum `M j = ∑ b, midrank (x b) j` of treatment `j`. -/
def midrankSum {n k : ℕ} (x : Fin n → Fin k → ℝ) (j : Fin k) : ℝ :=
  ∑ b, midrank (x b) j

/-- **4.1** The tie-corrected Friedman statistic
`(k - 1) ∑ j, (M j - n (k + 1)/2)² / ∑ b, ∑ j, (midrank (x b) j - (k + 1)/2)²`; it is `0` when
every block is constant. -/
def tieCorrectedFriedman {n k : ℕ} (x : Fin n → Fin k → ℝ) : ℝ :=
  ((k : ℝ) - 1) * (∑ j, (midrankSum x j - n * ((k : ℝ) + 1) / 2) ^ 2) /
    ∑ b, ∑ j, (midrank (x b) j - ((k : ℝ) + 1) / 2) ^ 2

/-- **4.1** Without ties in any block, the tie-corrected statistic is Friedman's statistic. -/
theorem tieCorrectedFriedman_eq_friedmanStatistic {n k : ℕ} (hk : 0 < k)
    (x : Fin n → Fin k → ℝ) (hx : ∀ b, Function.Injective (x b)) :
    tieCorrectedFriedman x = friedmanStatistic x := by
  sorry

/-- **4.2** Moments given the values in each block. Fix `x` and rearrange each block by an
independent uniform permutation. The midrank sum `M j` then has mean `n (k + 1)/2` and variance
`(n k (k² - 1) - ∑_b ∑_v (t³ - t))/(12 k)`, the inner sum over the distinct values `v` of block
`b` with `t` the number of its entries equal to `v`; and if some block is not constant, the
tie-corrected statistic has mean `k - 1`. Averages over the `(k!)ⁿ` arrangements are written as
finite sums. -/
theorem sum_perm_midrankSum_tieCorrectedFriedman {n k : ℕ} (x : Fin n → Fin k → ℝ) :
    (∀ j, ((k.factorial : ℝ) ^ n)⁻¹ * ∑ σ : Fin n → Equiv.Perm (Fin k),
        midrankSum (fun b ↦ x b ∘ σ b) j = n * ((k : ℝ) + 1) / 2) ∧
    (∀ j, ((k.factorial : ℝ) ^ n)⁻¹ * ∑ σ : Fin n → Equiv.Perm (Fin k),
        (midrankSum (fun b ↦ x b ∘ σ b) j - n * ((k : ℝ) + 1) / 2) ^ 2 =
      ((n : ℝ) * k * ((k : ℝ) ^ 2 - 1) -
          ∑ b, ∑ v ∈ Finset.univ.image (x b),
            (((Finset.univ.filter fun j ↦ x b j = v).card : ℝ) ^ 3 -
              (Finset.univ.filter fun j ↦ x b j = v).card)) / (12 * k)) ∧
    ((∃ b j l, x b j ≠ x b l) →
      ((k.factorial : ℝ) ^ n)⁻¹ * ∑ σ : Fin n → Equiv.Perm (Fin k),
        tieCorrectedFriedman (fun b ↦ x b ∘ σ b) = (k : ℝ) - 1) := by
  sorry

/-- **4.3** The mean of the tie-corrected statistic with ties allowed: if the blocks are
independent, each block law is exchangeable, and almost surely some block is not constant, then
`E Q_t = k - 1`. -/
theorem integral_tieCorrectedFriedman {n k : ℕ} (P : Fin n → Measure (Fin k → ℝ))
    [∀ b, IsProbabilityMeasure (P b)]
    (hexch : ∀ b, TauCeti.Probability.ExchangeableFamily (P b) fun j x ↦ x j)
    (hnc : ∀ᵐ x ∂Measure.pi P, ∃ b j l, x b j ≠ x b l) :
    ∫ x, tieCorrectedFriedman x ∂Measure.pi P = (k : ℝ) - 1 := by
  sorry

end Layer4

end TauCetiRoadmap.FriedmanAndBlockedRankTests
