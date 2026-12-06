import Mathlib
import TauCeti.Probability.Kernel.PMF

/-!
# Zero-sum stochastic games: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body, and the helper bound
`inv_sq_intCast_mem_Icc`, which the Big Match strategy needs to be a probability, is proved.

A roadmap's Lean file never imports another roadmap, so the definitions it needs from other
roadmaps are copied verbatim, each in a section with its owner's `variable` line and with a
docstring naming the owner: `simplex` and `Matrix.payoff` (RegretMinimizationAndEquilibria,
Conventions and 2.1; the copy of `Matrix.payoff` is declared in this roadmap's namespace);
`MDP`, `BoundedFn`, `HistoryPolicy`, `MDP.transKernel`, `MDP.trajLaw`,
`MDP.expectedReturn`, `MDP.finiteReturn`, `MDP.expect`, `MDP.abs_reward_add_expect_le`,
`MDP.bellman` and `MDP.optimalValue` (MarkovDecisionProcesses, Conventions, 1.1 and 1.2).

Suppliers used by the README and not restated here: RegretMinimizationAndEquilibria 2.1
(`Matrix.exists_mixedNash`, `Matrix.iSup_iInf_payoff_eq`); MarkovDecisionProcesses 1.2
(`contractingWith_bellman`, `bellman_optimalValue`) and 6.2 (`IsAsyncSA`, `weightedMaxNorm`,
`ae_tendsto_asyncSA`); Mathlib `ContractingWith`, `ContractingWith.fixedPoint_unique'`,
`ContractingWith.tendsto_iterate_fixedPoint`, `Kernel.prod`, `Kernel.trajMeasure`,
`Kernel.integral_traj_partialTraj`, `PMF.ofFintype`; Tau Ceti `Kernel.ofPMF`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset Matrix
open scoped NNReal ENNReal

namespace TauCetiRoadmap.ZeroSumStochasticGames

/-! ## Copied from RegretMinimizationAndEquilibria -/

/-- The probability simplex on a finite type, as a set of weight vectors: the weights of
Mathlib's `Convexity.StdSimplex`. (Copied verbatim from RegretMinimizationAndEquilibria,
Conventions.) -/
def simplex (ι : Type*) : Set (ι → ℝ) :=
  Set.range fun p : Convexity.StdSimplex ℝ ι ↦ ⇑p.weights

section MatrixGame

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]

/-- The expected payoff `x ⬝ᵥ (M *ᵥ y)`, with the name and orientation that
RegretMinimizationAndEquilibria 2.1 gives it, and general index types. (Copied from RegretMinimizationAndEquilibria 2.1, where it is declared in
the root namespace; here it is declared in this roadmap's namespace.) -/
def Matrix.payoff (M : Matrix ι κ ℝ) (x : ι → ℝ) (y : κ → ℝ) : ℝ := x ⬝ᵥ (M *ᵥ y)

end MatrixGame

/-! ## Copied from MarkovDecisionProcesses -/

/-- A Markov decision process with transition law `trans s a` and mean reward `reward s a`
bounded in absolute value by `rewardBound`. (Copied verbatim from MarkovDecisionProcesses,
Conventions and 1.1.) -/
structure MDP (S A : Type*) where
  trans : S → A → PMF S
  reward : S → A → ℝ
  rewardBound : ℝ
  abs_reward_le : ∀ s a, |reward s a| ≤ rewardBound

/-- The Banach space of bounded real functions on `ι` with the sup norm. (Copied verbatim from
MarkovDecisionProcesses, Conventions.) -/
abbrev BoundedFn (ι : Type*) : Type _ := lp (fun _ : ι ↦ ℝ) ∞

/-- A history-dependent randomized policy: a Markov kernel `first` for the action at time `0`
and, for each `n`, a Markov kernel `next n` choosing the action at time `n + 1` from the history
up to time `n` and the state at time `n + 1`. (Copied verbatim from MarkovDecisionProcesses
1.1.) -/
structure HistoryPolicy (S A : Type*) [MeasurableSpace S] [MeasurableSpace A] where
  first : Kernel S A
  next : (n : ℕ) → Kernel ((Π _ : Iic n, S × A) × S) A
  isMarkovKernel_first : IsMarkovKernel first
  isMarkovKernel_next : ∀ n, IsMarkovKernel (next n)

section CopiedMDP

variable {S A : Type*} [Countable S] [Nonempty S] [MeasurableSpace S] [MeasurableSingletonClass S]
  [Fintype A] [Nonempty A]

namespace MDP

variable (M : MDP S A)

/-- 1.1: the transition kernel `(s, a) ↦ trans s a`. (Copied verbatim from
MarkovDecisionProcesses 1.1.) -/
abbrev transKernel [MeasurableSpace A] [MeasurableSingletonClass A] : Kernel (S × A) S :=
  Kernel.ofPMF fun sa ↦ M.trans sa.1 sa.2

section Trajectories

variable [MeasurableSpace A] [MeasurableSingletonClass A]

/-- 1.1: the trajectory law of a history-dependent policy from the state `s`, by the
Ionescu-Tulcea construction `Kernel.trajMeasure`. (Copied verbatim from
MarkovDecisionProcesses 1.1.) -/
def trajLaw (π : HistoryPolicy S A) (s : S) : Measure (ℕ → S × A) :=
  haveI := π.isMarkovKernel_first
  haveI := π.isMarkovKernel_next
  Kernel.trajMeasure (X := fun _ ↦ S × A) (Measure.dirac s ⊗ₘ π.first)
    (fun n ↦ (M.transKernel.comap (fun h ↦ h ⟨n, mem_Iic.2 le_rfl⟩)
      (measurable_pi_apply _)) ⊗ₖ π.next n)

/-- 1.1: the expected discounted return. (Copied verbatim from MarkovDecisionProcesses 1.1.) -/
def expectedReturn (γ : ℝ≥0) (π : HistoryPolicy S A) (s : S) : ℝ :=
  ∫ ω, ∑' n, (γ : ℝ) ^ n * M.reward (ω n).1 (ω n).2 ∂(M.trajLaw π s)

/-- 1.1: the `N`-step return with terminal value `g`. (Copied verbatim from
MarkovDecisionProcesses 1.1.) -/
def finiteReturn (γ : ℝ≥0) (N : ℕ) (g : S → ℝ) (π : HistoryPolicy S A) (s : S) : ℝ :=
  ∫ ω, (∑ n ∈ range N, (γ : ℝ) ^ n * M.reward (ω n).1 (ω n).2 + (γ : ℝ) ^ N * g (ω N).1)
    ∂(M.trajLaw π s)

end Trajectories

/-- 1.2: the expected next value `∫ v ∂(trans s a)`. (Copied verbatim from
MarkovDecisionProcesses 1.2.) -/
def expect (v : S → ℝ) (s : S) (a : A) : ℝ := ∫ s', v s' ∂(M.trans s a).toMeasure

omit [Countable S] [Nonempty S] [MeasurableSingletonClass S] [Fintype A] [Nonempty A] in
/-- 1.2: the one-step bound that keeps the Bellman operators inside the bounded functions.
(Copied verbatim from MarkovDecisionProcesses 1.2.) -/
theorem abs_reward_add_expect_le (γ : ℝ≥0) (v : BoundedFn S) (s : S) (a : A) :
    |M.reward s a + γ * M.expect v s a| ≤ M.rewardBound + γ * ‖v‖ := by
  have h : ‖∫ s', v s' ∂(M.trans s a).toMeasure‖ ≤ ‖v‖ := by
    simpa using norm_integral_le_of_norm_le_const (μ := (M.trans s a).toMeasure)
      (ae_of_all _ fun s' ↦ lp.norm_apply_le_norm ENNReal.top_ne_zero v s')
  calc |M.reward s a + γ * M.expect v s a|
      ≤ |M.reward s a| + |(γ : ℝ) * M.expect v s a| := abs_add_le _ _
    _ ≤ M.rewardBound + γ * ‖v‖ := by
        rw [abs_mul, abs_of_nonneg γ.coe_nonneg]
        exact add_le_add (M.abs_reward_le s a) (mul_le_mul_of_nonneg_left h γ.coe_nonneg)

/-- 1.2: the Bellman optimality operator. (Copied verbatim from MarkovDecisionProcesses
1.2.) -/
def bellman (γ : ℝ≥0) (v : BoundedFn S) : BoundedFn S :=
  ⟨fun s ↦ univ.sup' univ_nonempty fun a ↦ M.reward s a + γ * M.expect v s a,
    memℓp_infty ⟨M.rewardBound + γ * ‖v‖, by
      rintro _ ⟨s, rfl⟩
      obtain ⟨a₀⟩ := ‹Nonempty A›
      exact abs_le.2 ⟨(abs_le.1 (M.abs_reward_add_expect_le γ v s a₀)).1.trans
        (le_sup' (fun a ↦ M.reward s a + γ * M.expect v s a) (mem_univ a₀)),
        sup'_le _ _ fun a _ ↦ (abs_le.1 (M.abs_reward_add_expect_le γ v s a)).2⟩⟩⟩

/-- 1.2: the optimal value, the limit of the iterates of the Bellman optimality operator
from `0`. (Copied verbatim from MarkovDecisionProcesses 1.2.) -/
def optimalValue (γ : ℝ≥0) : BoundedFn S :=
  limUnder atTop fun k ↦ (M.bellman γ)^[k] 0

end MDP

end CopiedMDP

/-! ## Layer 1: games, strategies, payoffs and the Shapley operator -/

section MatrixValue

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]

/-- 1.2: the value of the matrix game `M` (the row player maximizes `Matrix.payoff M`): the
common number of RegretMinimizationAndEquilibria 2.1. -/
def matrixValue (M : Matrix ι κ ℝ) : ℝ :=
  ⨆ x : simplex ι, ⨅ y : simplex κ, Matrix.payoff M x y

/-- 1.2: `p` is an optimal strategy of the row player of `M`: a mixed strategy that guarantees
the value against every mixed strategy of the column player. -/
def IsRowOptimal (M : Matrix ι κ ℝ) (p : ι → ℝ) : Prop :=
  p ∈ simplex ι ∧ ∀ q ∈ simplex κ, matrixValue M ≤ Matrix.payoff M p q

/-- 1.2: `q` is an optimal strategy of the column player of `M`. -/
def IsColOptimal (M : Matrix ι κ ℝ) (q : κ → ℝ) : Prop :=
  q ∈ simplex κ ∧ ∀ p ∈ simplex ι, Matrix.payoff M p q ≤ matrixValue M

end MatrixValue

/-- 1.1: a two-player zero-sum stochastic game with state space `S`, action set `A` of the
maximizing player 1 and action set `B` of the minimizing player 2: a Markov decision process
whose actions are the pairs of simultaneous actions, with `reward s (a, b)` the stage payoff to
player 1. -/
abbrev StochasticGame (S A B : Type*) : Type _ := MDP S (A × B)

/-- 1.1: a behavioural strategy of a player with action set `C` in a game whose stage outcomes
lie in `H`: a Markov kernel `first` for the action at time `0` from the initial state and, for
each `n`, a Markov kernel `next n` choosing the action at time `n + 1` from the history of
states and joint actions up to time `n` and the state at time `n + 1`. -/
structure Strategy (S H C : Type*) [MeasurableSpace S] [MeasurableSpace H]
    [MeasurableSpace C] where
  first : Kernel S C
  next : (n : ℕ) → Kernel ((Π _ : Iic n, S × H) × S) C
  isMarkovKernel_first : IsMarkovKernel first
  isMarkovKernel_next : ∀ n, IsMarkovKernel (next n)

namespace Strategy

variable {S H C : Type*} [Countable S] [MeasurableSpace S] [MeasurableSingletonClass S]
  [Countable H] [MeasurableSpace H] [MeasurableSingletonClass H] [MeasurableSpace C]

/-- 1.1: the strategy of a Markov strategy `x`, which plays `x n s` at time `n` in state `s`. -/
def ofMarkov (x : ℕ → S → PMF C) : Strategy S H C where
  first := Kernel.ofPMF (x 0)
  next n := Kernel.ofPMF fun hs ↦ x (n + 1) hs.2
  isMarkovKernel_first := inferInstance
  isMarkovKernel_next _ := inferInstance

/-- 1.1: the strategy of a stationary strategy `x`, which plays `x s` in state `s`. -/
def ofStationary (x : S → PMF C) : Strategy S H C := ofMarkov fun _ ↦ x

end Strategy

namespace StochasticGame

section JointPolicy

variable {S A B : Type*} [MeasurableSpace S] [MeasurableSpace A] [MeasurableSpace B]

/-- 1.1: the joint policy of a strategy pair: at each time the two players draw their actions
independently given the history, by the product of their kernels. -/
def jointPolicy (σ : Strategy S (A × B) A) (τ : Strategy S (A × B) B) :
    HistoryPolicy S (A × B) where
  first := haveI := σ.isMarkovKernel_first; haveI := τ.isMarkovKernel_first; σ.first ×ₖ τ.first
  next n := haveI := σ.isMarkovKernel_next n; haveI := τ.isMarkovKernel_next n
    σ.next n ×ₖ τ.next n
  isMarkovKernel_first := by
    have := σ.isMarkovKernel_first; have := τ.isMarkovKernel_first; infer_instance
  isMarkovKernel_next n := by
    have := σ.isMarkovKernel_next n; have := τ.isMarkovKernel_next n; infer_instance

end JointPolicy

section Operators

variable {S A B : Type*} [MeasurableSpace S] [Fintype S] [Nonempty S] [MeasurableSingletonClass S]
  [Fintype A] [Nonempty A] [Fintype B] [Nonempty B]

variable (G : StochasticGame S A B)

/-- 1.2: the auxiliary matrix game at the state `s` with continuation values `v`:
`reward s (a, b) + γ ∫ v d(trans s (a, b))`. -/
def auxMatrix (γ : ℝ≥0) (v : S → ℝ) (s : S) : Matrix A B ℝ :=
  Matrix.of fun a b ↦ G.reward s (a, b) + γ * G.expect v s (a, b)

/-- 1.2: the Shapley operator with discount factor `γ`: the value of the auxiliary matrix game
at every state. -/
def shapleyOperator (γ : ℝ≥0) (v : S → ℝ) : S → ℝ :=
  fun s ↦ matrixValue (G.auxMatrix γ v s)

/-- 1.2: the discounted value, the limit of the iterates of the Shapley operator from `0`. -/
def discountedValue (γ : ℝ≥0) : S → ℝ :=
  limUnder atTop fun k ↦ (G.shapleyOperator γ)^[k] 0

/-! ## Layer 2: the Shapley operator -/

/-- 2.1: the Shapley operator is monotone, commutes with adding constants up to the factor
`γ`, and is `γ`-Lipschitz for the sup norm, for every `γ ≥ 0`. -/
theorem shapleyOperator_monotone_add_const_lipschitz (γ : ℝ≥0) :
    Monotone (G.shapleyOperator γ) ∧
      (∀ (v : S → ℝ) (c : ℝ),
        G.shapleyOperator γ (v + fun _ ↦ c) = G.shapleyOperator γ v + fun _ ↦ (γ : ℝ) * c) ∧
      LipschitzWith γ (G.shapleyOperator γ) :=
  sorry

/-- 2.2: for `γ < 1` the Shapley operator is a `γ`-contraction, the discounted value is its
unique fixed point, and the discounted value is bounded by `R / (1 - γ)`. -/
theorem contractingWith_shapleyOperator {γ : ℝ≥0} (hγ : γ < 1) :
    ContractingWith γ (G.shapleyOperator γ) ∧
      G.shapleyOperator γ (G.discountedValue γ) = G.discountedValue γ ∧
      (∀ v, G.shapleyOperator γ v = v → v = G.discountedValue γ) ∧
      ∀ s, |G.discountedValue γ s| ≤ G.rewardBound / (1 - γ) :=
  sorry

/-- 4.1: a game is turn-based when in each state the stage payoff and the transition law depend
on the action of at most one player. -/
def IsTurnBased : Prop :=
  ∀ s, (∀ a b b', G.trans s (a, b) = G.trans s (a, b') ∧ G.reward s (a, b) = G.reward s (a, b'))
    ∨ ∀ a a' b, G.trans s (a, b) = G.trans s (a', b) ∧ G.reward s (a, b) = G.reward s (a', b)

end Operators

/-! ## Layer 3: values of the game -/

section Plays

variable {S A B : Type*} [MeasurableSpace S] [Fintype S] [Nonempty S] [MeasurableSingletonClass S]
  [Fintype A] [Nonempty A] [Fintype B] [Nonempty B]
  [MeasurableSpace A] [MeasurableSingletonClass A] [MeasurableSpace B] [MeasurableSingletonClass B]

variable (G : StochasticGame S A B)

/-- 3.1: the `N`-stage game with terminal value `g` has the value `T^N g`, and Markov strategies
that at each time `n < N` play optimally in the auxiliary games of `T^(N - n - 1) g` guarantee
it against every behavioural strategy of the opponent, for every `γ ≥ 0`. -/
theorem finiteReturn_guarantee (γ : ℝ≥0) (N : ℕ) (g : S → ℝ) (x : ℕ → S → PMF A)
    (y : ℕ → S → PMF B)
    (hx : ∀ n < N, ∀ s, IsRowOptimal
      (G.auxMatrix γ ((G.shapleyOperator γ)^[N - n - 1] g) s) fun a ↦ (x n s a).toReal)
    (hy : ∀ n < N, ∀ s, IsColOptimal
      (G.auxMatrix γ ((G.shapleyOperator γ)^[N - n - 1] g) s) fun b ↦ (y n s b).toReal)
    (s : S) :
    (∀ τ : Strategy S (A × B) B, (G.shapleyOperator γ)^[N] g s ≤
      G.finiteReturn γ N g (jointPolicy (Strategy.ofMarkov x) τ) s) ∧
    ∀ σ : Strategy S (A × B) A,
      G.finiteReturn γ N g (jointPolicy σ (Strategy.ofMarkov y)) s ≤
        (G.shapleyOperator γ)^[N] g s :=
  sorry

/-- 3.2: for `γ < 1`, a stationary strategy pair that plays optimally in the auxiliary games
of the discounted value guarantees the discounted value against every behavioural strategy of
the opponent; such pairs exist, so the discounted game has the value `discountedValue γ` and
both players have stationary optimal strategies. -/
theorem stationary_guarantee {γ : ℝ≥0} (hγ : γ < 1) :
    (∀ (x : S → PMF A) (y : S → PMF B),
      (∀ s, IsRowOptimal (G.auxMatrix γ (G.discountedValue γ) s) fun a ↦ (x s a).toReal) →
      (∀ s, IsColOptimal (G.auxMatrix γ (G.discountedValue γ) s) fun b ↦ (y s b).toReal) →
      ∀ s, (∀ τ : Strategy S (A × B) B, G.discountedValue γ s ≤
          G.expectedReturn γ (jointPolicy (Strategy.ofStationary x) τ) s) ∧
        ∀ σ : Strategy S (A × B) A,
          G.expectedReturn γ (jointPolicy σ (Strategy.ofStationary y)) s ≤
            G.discountedValue γ s) ∧
    ∃ (x : S → PMF A) (y : S → PMF B),
      (∀ s, IsRowOptimal (G.auxMatrix γ (G.discountedValue γ) s) fun a ↦ (x s a).toReal) ∧
      ∀ s, IsColOptimal (G.auxMatrix γ (G.discountedValue γ) s) fun b ↦ (y s b).toReal :=
  sorry

/-! ## Layer 4: turn-based games and one-player games -/

/-- 4.1: in a turn-based game with `γ < 1` both players have pure stationary optimal
strategies. -/
theorem exists_pure_stationary_optimal (hG : G.IsTurnBased) {γ : ℝ≥0} (hγ : γ < 1) :
    ∃ (f : S → A) (h : S → B), ∀ s,
      (∀ τ : Strategy S (A × B) B, G.discountedValue γ s ≤
        G.expectedReturn γ (jointPolicy (Strategy.ofStationary fun s ↦ PMF.pure (f s)) τ) s) ∧
      ∀ σ : Strategy S (A × B) A,
        G.expectedReturn γ (jointPolicy σ (Strategy.ofStationary fun s ↦ PMF.pure (h s))) s ≤
          G.discountedValue γ s :=
  sorry

end Plays

section OnePlayer

variable {S A B : Type*} [MeasurableSpace S] [Fintype S] [Nonempty S] [MeasurableSingletonClass S]
  [Fintype A] [Nonempty A] [Fintype B] [Nonempty B]

variable (G : StochasticGame S A B)

/-- 4.2: the Markov decision process of player 1 in a game in which player 2 has one action. -/
def toMDP [Unique B] : MDP S A where
  trans s a := G.trans s (a, default)
  reward s a := G.reward s (a, default)
  rewardBound := G.rewardBound
  abs_reward_le s a := G.abs_reward_le s (a, default)

/-- 4.2: when player 2 has one action, the Shapley operator is the Bellman optimality operator
of player 1's Markov decision process. -/
theorem shapleyOperator_eq_bellman [Unique B] (γ : ℝ≥0) (v : BoundedFn S) :
    G.shapleyOperator γ ⇑v = ⇑(G.toMDP.bellman γ v) :=
  sorry

/-- 4.2: when player 2 has one action and `γ < 1`, the discounted value is the optimal value
of player 1's Markov decision process. -/
theorem discountedValue_eq_optimalValue [Unique B] {γ : ℝ≥0} (hγ : γ < 1) :
    G.discountedValue γ = ⇑(G.toMDP.optimalValue γ) :=
  sorry

/-! ## Layer 5: minimax Q-learning -/

/-- 5.1: the optimal Q-function of the discounted game,
`(s, (a, b)) ↦ reward s (a, b) + γ ∫ discountedValue γ d(trans s (a, b))`. -/
def shapleyQ (γ : ℝ≥0) : S × (A × B) → ℝ :=
  fun sab ↦ G.reward sab.1 sab.2 + γ * G.expect (G.discountedValue γ) sab.1 sab.2

section MinimaxQ

variable {Ω : Type*} {m₀ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]

/-- 5.1: minimax Q-learning converges almost surely to the optimal Q-function of the
discounted game. -/
theorem minimaxQ_ae_tendsto {γ : ℝ≥0} (hγ : γ < 1) {ℱ : Filtration ℕ m₀}
    {α rew q : ℕ → Ω → S × (A × B) → ℝ} {snext : ℕ → Ω → S × (A × B) → S}
    {q₀ : S × (A × B) → ℝ} {C : ℝ}
    (hα : StronglyAdapted ℱ α) (hα01 : ∀ t ω sab, α t ω sab ∈ Set.Icc (0 : ℝ) 1)
    (hdiv : ∀ sab, ∀ᵐ ω ∂P, ¬ Summable fun t ↦ α t ω sab)
    (hsq : ∀ sab, ∀ᵐ ω ∂P, Summable fun t ↦ α t ω sab ^ 2)
    (hsn : ∀ t sab, Measurable[ℱ (t + 1)] fun ω ↦ snext t ω sab)
    (htrans : ∀ t sab s', ∀ᵐ ω ∂P, α t ω sab ≠ 0 →
      (P[((fun ω ↦ snext t ω sab) ⁻¹' {s'}).indicator 1 | ℱ t]) ω =
        (G.trans sab.1 sab.2 s').toReal)
    (hrew : ∀ t, StronglyMeasurable[ℱ (t + 1)] (rew t))
    (hrew2 : ∀ t sab, MemLp (fun ω ↦ rew t ω sab) 2 P)
    (hrmean : ∀ t sab, ∀ᵐ ω ∂P, α t ω sab ≠ 0 →
      (P[fun ω ↦ rew t ω sab | ℱ t]) ω = G.reward sab.1 sab.2)
    (hrvar : ∀ t sab, ∀ᵐ ω ∂P, α t ω sab ≠ 0 → (P[fun ω ↦ rew t ω sab ^ 2 | ℱ t]) ω ≤ C)
    (hq0 : q 0 = fun _ ↦ q₀)
    (hq : ∀ t ω sab, q (t + 1) ω sab = q t ω sab + α t ω sab *
      (rew t ω sab + γ * matrixValue (Matrix.of fun a b ↦ q t ω (snext t ω sab, (a, b))) -
        q t ω sab)) :
    ∀ᵐ ω ∂P, Tendsto (fun t ↦ q t ω) atTop (𝓝 (G.shapleyQ γ)) :=
  sorry

end MinimaxQ

end OnePlayer

end StochasticGame

/-! ## Layer 6: the Big Match -/

/-- 6.1: the law on `Bool` giving `true` the probability `p`, for `0 ≤ p ≤ 1`. -/
def coin (p : ℝ) (h0 : 0 ≤ p) (h1 : p ≤ 1) : PMF Bool :=
  PMF.ofFintype (fun b ↦ ENNReal.ofReal (if b then p else 1 - p)) (by
    rw [Fintype.sum_bool]
    simp only [Bool.false_eq_true, ↓reduceIte]
    rw [← ENNReal.ofReal_add h0 (sub_nonneg.2 h1)]
    simp)

/-- 6.1: `0 ≤ ((k : ℝ) ^ 2)⁻¹ ≤ 1` for every integer `k`, so that `((k : ℝ) ^ 2)⁻¹` is a
probability. -/
theorem inv_sq_intCast_mem_Icc (k : ℤ) : ((k : ℝ) ^ 2)⁻¹ ∈ Set.Icc (0 : ℝ) 1 := by
  refine ⟨by positivity, ?_⟩
  rcases eq_or_ne k 0 with rfl | hk
  · simp
  · apply inv_le_one_of_one_le₀
    have h1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hk
    nlinarith [abs_nonneg (k : ℝ), sq_abs (k : ℝ)]

/-- 6.1: the Big Match. State `0` is non-absorbing, state `1` is absorbing with payoff `1` and
state `2` is absorbing with payoff `0`. Player 1 plays `true` (the absorbing row) or `false`;
player 2 plays `true` (left) or `false` (right). In state `0`, `(true, true)` pays `1` and moves
to `1`, `(true, false)` pays `0` and moves to `2`, `(false, true)` pays `0` and `(false, false)`
pays `1`, both staying in `0`. -/
def bigMatch : StochasticGame (Fin 3) Bool Bool where
  trans s ab := if s = 0 then (if ab.1 then PMF.pure (if ab.2 then 1 else 2) else PMF.pure 0)
    else PMF.pure s
  reward s ab := if s = 0 then (if ab.1 = ab.2 then 1 else 0) else (if s = 1 then 1 else 0)
  rewardBound := 1
  abs_reward_le s ab := by
    rcases ab with ⟨_ | _, _ | _⟩ <;> split_ifs <;> norm_num

/-- 6.1: the excess `m` of right over left among the actions of player 2 in a history. -/
def rightMinusLeft {n : ℕ} (h : Π _ : Iic n, Fin 3 × (Bool × Bool)) : ℤ :=
  ∑ i, if (h i).2.2 then -1 else 1

/-- 6.1: Blackwell and Ferguson's strategy `σ_M` of player 1 in the Big Match: at each time it
plays the absorbing row with probability `1 / (m + M + 1) ^ 2`, where `m` is the excess of
right over left in player 2's past actions. -/
def bigMatchStrategy (M : ℕ) : Strategy (Fin 3) (Bool × Bool) Bool where
  first := Kernel.ofPMF fun _ ↦
    coin _ (inv_sq_intCast_mem_Icc ((M : ℤ) + 1)).1 (inv_sq_intCast_mem_Icc ((M : ℤ) + 1)).2
  next _ := Kernel.ofPMF fun hs ↦
    coin _ (inv_sq_intCast_mem_Icc (rightMinusLeft hs.1 + M + 1)).1
      (inv_sq_intCast_mem_Icc (rightMinusLeft hs.1 + M + 1)).2
  isMarkovKernel_first := inferInstance
  isMarkovKernel_next _ := inferInstance

/-- 6.1: in the Big Match from the non-absorbing state, `σ_M` guarantees the average payoff
`M / (2 (M + 1)) - M / (2 T)` in every `T`-stage game, against every strategy of player 2;
the stationary strategy of player 2 that plays left and right with probability `1 / 2` makes
the `T`-stage total payoff equal to `T / 2` against every strategy of player 1. -/
theorem bigMatch_guarantees (M : ℕ) :
    (∀ T : ℕ, 1 ≤ T → ∀ τ : Strategy (Fin 3) (Bool × Bool) Bool,
      (M : ℝ) / (2 * (M + 1)) - M / (2 * T) ≤
        bigMatch.finiteReturn 1 T 0
          (StochasticGame.jointPolicy (bigMatchStrategy M) τ) 0 / T) ∧
    ∀ (T : ℕ) (σ : Strategy (Fin 3) (Bool × Bool) Bool),
      bigMatch.finiteReturn 1 T 0 (StochasticGame.jointPolicy σ
        (Strategy.ofStationary fun _ ↦ coin (1 / 2) (by norm_num) (by norm_num))) 0 = T / 2 :=
  sorry

end TauCetiRoadmap.ZeroSumStochasticGames
