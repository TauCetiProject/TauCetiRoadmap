import Mathlib

/-!
# Balls into bins and two choices: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the definitions
they need; every definition has a real body.

`m` balls fall into `n` bins. With one choice, an outcome is `ω : Fin m → Fin n`, the bin of each
ball, and `load ω j` is the number of balls in bin `j`. With `d` choices, an outcome is
`c : Fin m → Fin d → Fin n`, the `d` bins offered to each ball (drawn with replacement), and an
allocation rule picks one of them online; `allocLoads A t c` is the load vector after `t` balls.
Outcomes are uniform: probabilities are `(uniformOn Set.univ).real` of events, which on an empty
sample space are `0`. The binomial law is Mathlib's `ProbabilityTheory.binomial` (`Bin(N, p)`,
`p : unitInterval`) and the Poisson law is `ProbabilityTheory.poissonMeasure`. Load vectors are
compared by `WeaklyMajorizes`; it and `maxSubsetSum` are verbatim copies of the definitions of the
roadmap MeansMajorizationAndDiscreteInequalities.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Finset Real
open scoped ENNReal NNReal unitInterval Topology

namespace TauCetiRoadmap.BallsIntoBinsAndTwoChoices

/-! ## Layer 1: binomial tails and adapted indicators -/

/-- 1.1 Chernoff bounds for the binomial law. For `t ≥ N p` the upper tail `P(B ≥ t)` of
`B ~ Bin(N, p)`, and for `0 ≤ t ≤ N p` the lower tail `P(B ≤ t)`, are at most
`(N p / t)^t e^(t - N p)` (real power, with value `1` at `t = 0`). -/
theorem binomial_chernoff (N : ℕ) (p : I) (t : ℝ) :
    (N * (p : ℝ) ≤ t →
      (binomial N p).real {j | t ≤ (j : ℝ)} ≤ (N * p / t) ^ t * exp (t - N * p)) ∧
    (0 ≤ t → t ≤ N * (p : ℝ) →
      (binomial N p).real {j | (j : ℝ) ≤ t} ≤ (N * p / t) ^ t * exp (t - N * p)) := by
  sorry

/-- 1.2 Domination of adapted indicators by the binomial law. On the uniform product
`Fin N → α`, let `Y t` depend only on the coordinates up to `t`. If, for every `t ∈ S` and every
outcome, the proportion of values of coordinate `t` with `Y t = true` (the others fixed) is at
most `p`, then the number of `t ∈ S` with `Y t = true` has upper tails dominated by
`Bin(#S, p)`; if the proportion is at least `p`, its lower tails are dominated. Counts are
compared after multiplying by the number of outcomes. -/
theorem card_adapted_le_binomial {α : Type*} [Fintype α] [DecidableEq α] {N : ℕ}
    (S : Finset (Fin N)) (Y : Fin N → (Fin N → α) → Bool)
    (hY : ∀ t ω ω', (∀ s, s ≤ t → ω s = ω' s) → Y t ω = Y t ω') (p : I) (k : ℕ) :
    ((∀ t ∈ S, ∀ ω, (#{a | Y t (Function.update ω t a) = true} : ℝ) ≤ p * Fintype.card α) →
      (#{ω | k ≤ #{t ∈ S | Y t ω = true}} : ℝ) ≤
        (binomial #S p).real {j | k ≤ j} * Fintype.card (Fin N → α)) ∧
    ((∀ t ∈ S, ∀ ω, (p : ℝ) * Fintype.card α ≤ #{a | Y t (Function.update ω t a) = true}) →
      (#{ω | #{t ∈ S | Y t ω = true} ≤ k} : ℝ) ≤
        (binomial #S p).real {j | j ≤ k} * Fintype.card (Fin N → α)) := by
  sorry

/-! ## Layer 2: one choice -/

/-- 2.1 The load of bin `j`: the number of balls placed in it. -/
def load {m n : ℕ} (ω : Fin m → Fin n) (j : Fin n) : ℕ := #{i | ω i = j}

/-- 2.1 The maximum entry of a load vector (`0` when there are no bins). -/
def maxLoad {n : ℕ} (L : Fin n → ℕ) : ℕ := univ.sup L

/-- 2.1 Poissonization. For `m ≥ 1` balls in `n` bins and every function `f ≥ 0` of the load
vector, the mean of `f` under the exact model is at most `e √m` times its mean under `n`
independent Poisson loads of mean `m / n`. -/
theorem lintegral_load_le_poisson {m n : ℕ} (hm : 1 ≤ m) (f : (Fin n → ℕ) → ℝ≥0∞) :
    ∫⁻ ω, f (load ω) ∂(uniformOn (Set.univ : Set (Fin m → Fin n))) ≤
      ENNReal.ofReal (exp 1 * √(m : ℝ)) *
        ∫⁻ x, f x ∂(Measure.pi fun _ : Fin n ↦ poissonMeasure ((m : ℝ≥0) / n)) := by
  sorry

/-- 2.2 Finite tails of the maximum load with one choice. For `n ≥ 1`,
`P(max load ≥ k) ≤ n (m/n)^k / k!`; for `m ≥ 1`,
`P(max load < k) ≤ e √m exp(-n (m/n)^k e^(-m/n) / k!)`. -/
theorem maxLoad_tails (m n k : ℕ) :
    (1 ≤ n → (uniformOn (Set.univ : Set (Fin m → Fin n))).real {ω | k ≤ maxLoad (load ω)} ≤
      n * ((m : ℝ) / n) ^ k / k.factorial) ∧
    (1 ≤ m → (uniformOn (Set.univ : Set (Fin m → Fin n))).real {ω | maxLoad (load ω) < k} ≤
      exp 1 * √(m : ℝ) * exp (-(n * ((m : ℝ) / n) ^ k * exp (-((m : ℝ) / n)) / k.factorial))) := by
  sorry

/-- 2.3 The maximum load of `n` balls in `n` bins is `(1 + o(1)) log n / log log n` with
probability tending to one: for every `ε > 0` the probability that it lies strictly between
`(1 - ε) log n / log log n` and `(1 + ε) log n / log log n` tends to `1`. -/
theorem tendsto_maxLoad_log_div_log_log {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (uniformOn (Set.univ : Set (Fin n → Fin n))).real
      {ω | (1 - ε) * (log n / log (log n)) < maxLoad (load ω) ∧
        (maxLoad (load ω) : ℝ) < (1 + ε) * (log n / log (log n))}) atTop (𝓝 1) := by
  sorry

/-! ## Layer 3: covering every bin `r` times -/

/-- 3.1 The Erdős–Rényi limit. Let `r ≥ 1`, `x` real, and let the number of balls `N n` satisfy
`N n = n log n + (r - 1) n log log n + x n + o(n)`. Then the probability that every one of the
`n` bins receives at least `r` of the `N n` balls tends to `exp(-e^(-x) / (r - 1)!)`. For `r = 1`
this is the coupon collector's limit `P(T_n ≤ n log n + x n) → exp(-e^(-x))`. -/
theorem tendsto_forall_le_load {r : ℕ} (hr : 1 ≤ r) (x : ℝ) (N : ℕ → ℕ)
    (hN : Tendsto (fun n : ℕ ↦
      ((N n : ℝ) - n * log n - (r - 1 : ℝ) * n * log (log n) - x * n) / n) atTop (𝓝 0)) :
    Tendsto (fun n : ℕ ↦ (uniformOn (Set.univ : Set (Fin (N n) → Fin n))).real
      {ω | ∀ j, r ≤ load ω j}) atTop
      (𝓝 (exp (-(exp (-x) / ((r - 1).factorial : ℝ))))) := by
  sorry

/-! ## Layer 4: `d` choices -/

section Majorization

variable {ι : Type*} [Fintype ι]

variable {M : Type*} [AddCommMonoid M] [LinearOrder M]

/-- 4.1 Copy of `maxSubsetSum` of MeansMajorizationAndDiscreteInequalities, Layer 4.1: the largest
sum of `i` coordinates of `a`. -/
def maxSubsetSum (i : Fin (Fintype.card ι)) (a : ι → M) : M :=
  (Finset.univ.powersetCard i).sup'
    (Finset.powersetCard_nonempty.mpr (by rw [Finset.card_univ]; exact i.isLt.le))
    (fun s ↦ ∑ j ∈ s, a j)

/-- Weak submajorization `a ≺_w b`: the total sum of `a` is at most that of `b`, and every
largest `i`-coordinate sum of `a` is at most that of `b`. -/
structure WeaklyMajorizes (a b : ι → M) : Prop where
  sum_le : ∑ j, a j ≤ ∑ j, b j
  sums : ∀ i : Fin (Fintype.card ι), maxSubsetSum i a ≤ maxSubsetSum i b

end Majorization

/-- 4.1 Adding one ball at the same position preserves weak majorization of sorted load
vectors (Azar–Broder–Karlin–Upfal): if `u` and `v` are non-increasing and `u` is weakly
majorized by `v`, then `u + eᵢ` is weakly majorized by `v + eᵢ`. -/
theorem weaklyMajorizes_add_single {n : ℕ} {u v : Fin n → ℕ} (hu : Antitone u) (hv : Antitone v)
    (h : WeaklyMajorizes u v) (i : Fin n) :
    WeaklyMajorizes (u + Pi.single i 1) (v + Pi.single i 1) := by
  sorry

/-- 4.2 An online allocation rule for `d` choices among `n` bins: given the time `t`, the
choices offered to the first `t` balls, the current loads and the `d` bins offered to the next
ball, it returns the index of the offered bin that receives the ball. -/
def AllocationRule (n d : ℕ) : Type :=
  (t : ℕ) → (Fin t → Fin d → Fin n) → (Fin n → ℕ) → (Fin d → Fin n) → Fin d

/-- 4.2 The load vector after the first `t` balls, each placed by the rule `A`. -/
def allocLoads {n d : ℕ} (A : AllocationRule n d) : (t : ℕ) → (Fin t → Fin d → Fin n) → Fin n → ℕ
  | 0, _ => 0
  | t + 1, c =>
    allocLoads A t (Fin.init c) +
      Pi.single (c (Fin.last t) (A t (Fin.init c) (allocLoads A t (Fin.init c)) (c (Fin.last t))))
        1

/-- 4.2 A rule is greedy if it always places the ball into an offered bin of least current load
(ties broken in any way). -/
def IsGreedy {n d : ℕ} (A : AllocationRule n d) : Prop :=
  ∀ (t : ℕ) (h : Fin t → Fin d → Fin n) (L : Fin n → ℕ) (ch : Fin d → Fin n) (k : Fin d),
    L (ch (A t h L ch)) ≤ L (ch k)

/-- 4.2 Greedy is stochastically optimal (Azar–Broder–Karlin–Upfal). For every greedy rule `G`,
every rule `A` and every `k`, after `m` balls the probability that the maximum load exceeds `k`
is no larger under `G` than under `A`. -/
theorem greedy_maxLoad_tail_le {n d m : ℕ} {G : AllocationRule n d} (hG : IsGreedy G)
    (A : AllocationRule n d) (k : ℕ) :
    (uniformOn (Set.univ : Set (Fin m → Fin d → Fin n))).real
        {c | k < maxLoad (allocLoads G m c)} ≤
      (uniformOn (Set.univ : Set (Fin m → Fin d → Fin n))).real
        {c | k < maxLoad (allocLoads A m c)} := by
  sorry

/-- 4.3 The two-choice upper bound (Azar–Broder–Karlin–Upfal). For `d ≥ 2` there is a constant
`C` such that, for all large `n` and every greedy rule, `n` balls in `n` bins leave a maximum
load of at least `log log n / log d + C` with probability at most `C (log n)^d / n`. -/
theorem greedy_maxLoad_upper {d : ℕ} (hd : 2 ≤ d) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, ∀ G : AllocationRule n d, IsGreedy G →
      (uniformOn (Set.univ : Set (Fin n → Fin d → Fin n))).real
          {c | log (log n) / log d + C ≤ maxLoad (allocLoads G n c)} ≤
        C * log n ^ d / n := by
  sorry

/-- 4.4 The two-choice lower bound (Azar–Broder–Karlin–Upfal). There is a constant `C` such that,
for all large `n` and every greedy rule, `n` balls in `n` bins leave a maximum load below
`log log n / log d - C` with probability at most `1 / n`. -/
theorem greedy_maxLoad_lower (d : ℕ) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, ∀ G : AllocationRule n d, IsGreedy G →
      (uniformOn (Set.univ : Set (Fin n → Fin d → Fin n))).real
          {c | (maxLoad (allocLoads G n c) : ℝ) < log (log n) / log d - C} ≤ 1 / n := by
  sorry

end TauCetiRoadmap.BallsIntoBinsAndTwoChoices
