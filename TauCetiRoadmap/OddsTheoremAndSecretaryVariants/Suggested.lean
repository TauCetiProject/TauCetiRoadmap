import Mathlib

/-!
# The odds theorem and variants of the secretary problem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib, each with `sorry`, together with the few definitions their
statements need, each with a real body.

Layer 1 is Bruss's odds theorem for stopping on the last success of independent trials: the
winning probability of the rule that stops on the first success from a fixed index on, the
optimality of the odds threshold among all stopping times of any filtration whose future trials
are independent of it, the lower bound `(n / (n + 1)) ^ n > 1 / e` when the odds sum to at least
one, and its attainment. Layer 2
treats candidates with independent, identically distributed qualities without atoms, observed
through their relative ranks: the relative ranks are independent and uniform, and the optimal
values of the postdoc problem (select the second best) and the best-or-worst problem.
Layer 3 is the full-information problem for independent qualities without atoms and with
different laws: the sharp lower bound `(n / (n + 1)) ^ n` for `n + 1` observations.
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal

namespace TauCetiRoadmap.OddsTheoremAndSecretaryVariants

variable {Ω : Type*} {m0 : MeasurableSpace Ω}

/-! ## Layer 1: the odds theorem -/

/-- 1.1. The reward for stopping at trial `i` when the goal is to stop on the last success
among the trials `0, …, n - 1`: `1` if `i < n`, trial `i` is a success (`I i = 1`) and no later
trial before `n` is a success; else `0`. -/
noncomputable def lastSuccessReward (n : ℕ) (I : ℕ → Ω → ℝ) : ℕ → Ω → ℝ := fun i ω =>
  if i < n ∧ I i ω = 1 ∧ ∀ j ∈ Finset.Ioo i n, I j ω ≠ 1 then 1 else 0

/-- 1.1. The probability of exactly one success among independent trials `a, …, n - 1` with
success probabilities `p a, …, p (n - 1)`. -/
def oneSuccessProb (p : ℕ → ℝ) (a n : ℕ) : ℝ :=
  ∑ k ∈ Finset.Ico a n, p k * ∏ j ∈ (Finset.Ico a n).erase k, (1 - p j)

/-- 1.2. The odds threshold: the largest `k < n` such that the probability of no success among
the trials `k, …, n - 1` is at most the probability of exactly one success among them, and `0`
if there is none. When every `p j < 1` this is the largest `k < n` with
`p k / (1 - p k) + ⋯ + p (n - 1) / (1 - p (n - 1)) ≥ 1`. -/
noncomputable def oddsThreshold (p : ℕ → ℝ) (n : ℕ) : ℕ :=
  sSup {k : ℕ | k < n ∧ ∏ j ∈ Finset.Ico k n, (1 - p j) ≤ oneSuccessProb p k n}

/-- 1.1. Stopping on the first success from trial `k` on (at trial `n - 1` if there is none)
stops on the last success with probability `oneSuccessProb p k n`, for `k < n`. -/
theorem integral_lastSuccessReward_hittingBtwn {μ : Measure Ω} [IsProbabilityMeasure μ]
    {n k : ℕ} {I : ℕ → Ω → ℝ} {p : ℕ → ℝ} (hI : ∀ i, StronglyMeasurable (I i))
    (hind : iIndepFun (fun i : Fin n => I i) μ) (hp : ∀ i < n, μ.real {ω | I i ω = 1} = p i)
    (hk : k < n) :
    μ[stoppedValue (lastSuccessReward n I)
      (fun ω => ((hittingBtwn I {1} k (n - 1) ω : ℕ) : WithTop ℕ))] = oneSuccessProb p k n := by
  sorry

/-- 1.2. The odds theorem: for a filtration `𝓕` to which the trials are adapted and whose
`i`-th σ-algebra is independent of trial `i + 1` (for `i + 1 < n`), among all stopping times of
`𝓕` that stop before `n` the largest probability of stopping on the last success is
`oneSuccessProb p (oddsThreshold p n) n`, and the rule that stops on the first success from
trial `oddsThreshold p n` on attains it. -/
theorem odds_isGreatest {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ} {𝓕 : Filtration ℕ m0}
    {I : ℕ → Ω → ℝ} {p : ℕ → ℝ} (hI : StronglyAdapted 𝓕 I)
    (hfut : ∀ i, i + 1 < n → Indep (MeasurableSpace.comap (I (i + 1)) inferInstance) (𝓕 i) μ)
    (hp : ∀ i < n, μ.real {ω | I i ω = 1} = p i) (hn : 1 ≤ n) :
    IsGreatest {x | ∃ τ : Ω → WithTop ℕ, IsStoppingTime 𝓕 τ ∧
      (∀ ω, τ ω < n) ∧ μ[stoppedValue (lastSuccessReward n I) τ] = x}
      (oneSuccessProb p (oddsThreshold p n) n) ∧
      μ[stoppedValue (lastSuccessReward n I)
        (fun ω => ((hittingBtwn I {1} (oddsThreshold p n) (n - 1) ω : ℕ) : WithTop ℕ))] =
        oneSuccessProb p (oddsThreshold p n) n := by
  sorry

/-- 1.3. If `0 ≤ p i ≤ 1` for `i < n` and the probability of no success among the trials
`0, …, n - 1` is at most that of exactly one (when every `p i < 1`: the odds `p i / (1 - p i)`
sum to at least `1`), the optimal probability of stopping on the last success is at least
`(n / (n + 1)) ^ n`, and it exceeds `1 / e`. -/
theorem pow_le_oddsValue {n : ℕ} {p : ℕ → ℝ} (hp : ∀ i < n, 0 ≤ p i ∧ p i ≤ 1)
    (hodds : ∏ i ∈ Finset.Ico 0 n, (1 - p i) ≤ oneSuccessProb p 0 n) :
    ((n : ℝ) / (n + 1)) ^ n ≤ oneSuccessProb p (oddsThreshold p n) n ∧
      Real.exp (-1) < oneSuccessProb p (oddsThreshold p n) n := by
  sorry

/-- 1.4. With `n ≥ 1` trials of success probability `1 / (n + 1)` the optimal probability is
exactly `(n / (n + 1)) ^ n`; consequently `1 / e` is the greatest lower bound of the optimal
probabilities over all `n` and all `p` allowed in 1.3. -/
theorem oddsValue_uniform_and_isGLB {n : ℕ} (hn : 1 ≤ n) :
    oneSuccessProb (fun _ => 1 / ((n : ℝ) + 1)) (oddsThreshold (fun _ => 1 / ((n : ℝ) + 1)) n) n =
        ((n : ℝ) / (n + 1)) ^ n ∧
      IsGLB {v | ∃ (m : ℕ) (q : ℕ → ℝ), (∀ i < m, 0 ≤ q i ∧ q i ≤ 1) ∧
        ∏ i ∈ Finset.Ico 0 m, (1 - q i) ≤ oneSuccessProb q 0 m ∧
          v = oneSuccessProb q (oddsThreshold q m) m}
        (Real.exp (-1)) := by
  sorry

/-! ## Layer 2: relative ranks, the postdoc and the best-or-worst problems -/

/-- 2.1. The number of indices `j ∈ s` whose value `X j ω` is larger than `X i ω`. For
`s = {0, …, i - 1}` this is the relative rank of candidate `i` (`0` means relatively best); for
`s = {0, …, n - 1}` it is the number of candidates better than `i`. -/
noncomputable def countAbove (X : ℕ → Ω → ℝ) (s : Finset ℕ) (i : ℕ) (ω : Ω) : ℕ :=
  ∑ j ∈ s, if X i ω < X j ω then 1 else 0

/-- 2.1. The filtration generated by the relative ranks `countAbove X (Finset.range i) i`. -/
noncomputable def relRankFiltration (X : ℕ → Ω → ℝ) (hX : ∀ i, Measurable (X i)) :
    Filtration ℕ m0 :=
  Filtration.natural (fun i => countAbove X (Finset.range i) i) fun i =>
    (Finset.measurable_sum _ fun j _ =>
      Measurable.ite (measurableSet_lt (hX i) (hX j)) measurable_const
        measurable_const).stronglyMeasurable

section CopiedFromOptimalStopping

/-- 2.1. The relative ranks `R 0, …, R (n - 1)` of `n` candidates in a uniformly random order:
they are independent and `R i` is uniform on `{0, …, i}` (rank `0` is relatively best).
(Copied verbatim from OptimalStopping 2.1.) -/
def IsRelativeRanks (μ : Measure Ω) (n : ℕ) (R : ℕ → Ω → ℕ) : Prop :=
  iIndepFun (fun i : Fin n => R i) μ ∧ ∀ i < n, ∀ k ≤ i, μ {ω | R i ω = k} = ((i : ℝ≥0∞) + 1)⁻¹

end CopiedFromOptimalStopping

/-- 2.1. The relative ranks of independent, identically distributed qualities whose law has
no atoms are independent, and the `i`-th is uniform on `{0, …, i}`. -/
theorem isRelativeRanks_countAbove {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ}
    {X : ℕ → Ω → ℝ} (hX : ∀ i, Measurable (X i)) (hind : iIndepFun (fun i : Fin n => X i) μ)
    (hid : ∀ i < n, IdentDistrib (X i) (X 0) μ μ) (hcont : ∀ x : ℝ, μ {ω | X 0 ω = x} = 0) :
    IsRelativeRanks μ n (fun i => countAbove X (Finset.range i) i) := by
  sorry

/-- 2.2. The postdoc problem: for `n ≥ 2` candidates with independent, identically distributed
qualities without atoms, observed through their relative ranks, the largest probability of
selecting the second best candidate is `⌊n/2⌋ (n - ⌊n/2⌋) / (n (n - 1))`, attained by passing
over the first `⌊n/2⌋` candidates and taking the first relatively second best one after them. -/
theorem postdoc_isGreatest {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ} {X : ℕ → Ω → ℝ}
    (hX : ∀ i, Measurable (X i)) (hind : iIndepFun (fun i : Fin n => X i) μ)
    (hid : ∀ i < n, IdentDistrib (X i) (X 0) μ μ) (hcont : ∀ x : ℝ, μ {ω | X 0 ω = x} = 0)
    (hn : 2 ≤ n) :
    IsGreatest {x | ∃ τ : Ω → WithTop ℕ, IsStoppingTime (relRankFiltration X hX) τ ∧
      (∀ ω, τ ω < n) ∧ μ[stoppedValue (fun i ω =>
        if i < n ∧ countAbove X (Finset.range n) i ω = 1 then (1 : ℝ) else 0) τ] = x}
      (((n / 2 : ℕ) : ℝ) * ((n - n / 2 : ℕ) : ℝ) / ((n : ℝ) * ((n : ℝ) - 1))) ∧
      μ[stoppedValue (fun i ω =>
        if i < n ∧ countAbove X (Finset.range n) i ω = 1 then (1 : ℝ) else 0)
        (fun ω => ((hittingBtwn (fun i => countAbove X (Finset.range i) i) {1} (n / 2) (n - 1) ω :
          ℕ) : WithTop ℕ))] =
        ((n / 2 : ℕ) : ℝ) * ((n - n / 2 : ℕ) : ℝ) / ((n : ℝ) * ((n : ℝ) - 1)) := by
  sorry

/-- 2.3. The best-or-worst problem: under the hypotheses of 2.2, the largest probability of
selecting the best or the worst candidate is `2 ⌊n/2⌋ (n - ⌊n/2⌋) / (n (n - 1))`, twice the
value of the postdoc problem. -/
theorem bestOrWorst_isGreatest {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ}
    {X : ℕ → Ω → ℝ} (hX : ∀ i, Measurable (X i)) (hind : iIndepFun (fun i : Fin n => X i) μ)
    (hid : ∀ i < n, IdentDistrib (X i) (X 0) μ μ) (hcont : ∀ x : ℝ, μ {ω | X 0 ω = x} = 0)
    (hn : 2 ≤ n) :
    IsGreatest {x | ∃ τ : Ω → WithTop ℕ, IsStoppingTime (relRankFiltration X hX) τ ∧
      (∀ ω, τ ω < n) ∧ μ[stoppedValue (fun i ω =>
        if i < n ∧ ((∀ j < n, X j ω ≤ X i ω) ∨ ∀ j < n, X i ω ≤ X j ω) then (1 : ℝ) else 0) τ] = x}
      (2 * ((n / 2 : ℕ) : ℝ) * ((n - n / 2 : ℕ) : ℝ) / ((n : ℝ) * ((n : ℝ) - 1))) := by
  sorry

/-! ## Layer 3: full information with different laws -/

/-- 3.1. For `n + 1` independent real observations whose laws have no atoms, some stopping time
of their natural filtration stops at the largest of them with probability at least
`(n / (n + 1)) ^ n`. -/
theorem exists_stoppingTime_pow_le_bestChoice {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ}
    {X : ℕ → Ω → ℝ} (hX : ∀ i, StronglyMeasurable (X i))
    (hind : iIndepFun (fun i : Fin (n + 1) => X i) μ)
    (hcont : ∀ i ≤ n, ∀ x : ℝ, μ {ω | X i ω = x} = 0) :
    ∃ τ : Ω → WithTop ℕ, IsStoppingTime (Filtration.natural X hX) τ ∧ (∀ ω, τ ω ≤ n) ∧
      ((n : ℝ) / (n + 1)) ^ n ≤ μ.real {ω | stoppedValue X τ ω =
        (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one (fun j => X j ω)} := by
  sorry

/-- 3.2. The bound of 3.1 is attained: if `X 0` is uniform on `(0, 1)` and, for `1 ≤ i ≤ n`,
`X i` is uniform on `(i + 1, i + 2)` with probability `1 / (n + 1)` and uniform on
`(-i - 1, -i)` otherwise, all independent, then no stopping time of their natural filtration
stops at the largest with probability above `(n / (n + 1)) ^ n`. -/
theorem bestChoice_le_pow_of_extremal {μ : Measure Ω} [IsProbabilityMeasure μ] {n : ℕ}
    {X : ℕ → Ω → ℝ} (hX : ∀ i, StronglyMeasurable (X i))
    (hind : iIndepFun (fun i : Fin (n + 1) => X i) μ)
    (hlaw0 : μ.map (X 0) = volume.restrict (Set.Ioo (0 : ℝ) 1))
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → μ.map (X i) =
      ((n : ℝ≥0∞) + 1)⁻¹ • volume.restrict (Set.Ioo ((i : ℝ) + 1) (i + 2)) +
        ((n : ℝ≥0∞) * ((n : ℝ≥0∞) + 1)⁻¹) • volume.restrict (Set.Ioo (-(i : ℝ) - 1) (-i)))
    (τ : Ω → WithTop ℕ) (hτ : IsStoppingTime (Filtration.natural X hX) τ) (hτn : ∀ ω, τ ω ≤ n) :
    μ.real {ω | stoppedValue X τ ω =
      (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one (fun j => X j ω)} ≤
      ((n : ℝ) / (n + 1)) ^ n := by
  sorry

end TauCetiRoadmap.OddsTheoremAndSecretaryVariants
