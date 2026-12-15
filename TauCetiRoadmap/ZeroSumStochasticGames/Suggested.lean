import Mathlib
import TauCeti.Analysis.Convex.StdSimplex.ProbabilitySimplex
import TauCeti.Probability.Kernel.PMF
import TauCeti.Probability.MDP.Bellman
import TauCeti.Probability.MDP.Return

/-!
# Zero-sum stochastic games: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
target theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The helper bound
`inv_sq_intCast_mem_Icc`, which the Big Match strategy needs to be a probability, is proved, and
so are the statements of 2.1, 2.2 and 4.2, which are consequences of Tau Ceti and Mathlib and not
targets.

A game is Tau Ceti's Markov decision process `TauCeti.MDP` with pairs of actions, and its
payoffs are Tau Ceti's `TauCeti.MDP.expectedReturn` and `TauCeti.MDP.finiteReturn` of a
`TauCeti.HistoryPolicy`; mixed strategies are the points of `TauCeti.simplex`. A roadmap's Lean
file never imports another roadmap, so `Matrix.payoff` is copied from
RegretMinimizationAndEquilibria 2.1, with its owner named in its docstring and declared in this
roadmap's namespace.

Suppliers used by the README and not restated here: RegretMinimizationAndEquilibria 2.1
(`Matrix.iSup_iInf_payoff_eq`); MarkovDecisionProcesses 6.2 (`IsAsyncSA`,
`weightedMaxNorm`, `ae_tendsto_asyncSA`); Tau Ceti `TauCeti.MDP.finiteReturn_eq_add_sum_integral`,
`TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le`, `TauCeti.MDP.tendsto_iterate_bellman`,
`Kernel.ofPMF`; Mathlib `ContractingWith`, `ContractingWith.fixedPoint_unique'`,
`ContractingWith.tendsto_iterate_fixedPoint`, `Kernel.prod`, `PMF.ofFintype`,
`Sion.exists_isSaddlePointOn`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset Matrix
open scoped NNReal ENNReal

namespace TauCetiRoadmap.ZeroSumStochasticGames

/-! ## Copied from RegretMinimizationAndEquilibria -/

section MatrixGame

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]

/-- The expected payoff `x ⬝ᵥ (M *ᵥ y)` with general index types. (Copied from
RegretMinimizationAndEquilibria 2.1, with its name and orientation; there it is declared in the
root namespace, here in this roadmap's namespace.) -/
def Matrix.payoff (M : Matrix ι κ ℝ) (x : ι → ℝ) (y : κ → ℝ) : ℝ := x ⬝ᵥ (M *ᵥ y)

end MatrixGame

/-! ## Layer 1: games, strategies, payoffs and the Shapley operator -/

section MatrixValue

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]

/-- 1.2: the value of the matrix game `M` (the row player maximizes `Matrix.payoff M`): the
common number of RegretMinimizationAndEquilibria 2.1. -/
def matrixValue (M : Matrix ι κ ℝ) : ℝ :=
  ⨆ x : TauCeti.simplex ι, ⨅ y : TauCeti.simplex κ, Matrix.payoff M x y

/-- 1.2: `p` is an optimal strategy of the row player of `M`: a mixed strategy that guarantees
the value against every mixed strategy of the column player. -/
def IsRowOptimal (M : Matrix ι κ ℝ) (p : ι → ℝ) : Prop :=
  p ∈ TauCeti.simplex ι ∧ ∀ q ∈ TauCeti.simplex κ, matrixValue M ≤ Matrix.payoff M p q

/-- 1.2: `q` is an optimal strategy of the column player of `M`. -/
def IsColOptimal (M : Matrix ι κ ℝ) (q : κ → ℝ) : Prop :=
  q ∈ TauCeti.simplex κ ∧ ∀ p ∈ TauCeti.simplex ι, Matrix.payoff M p q ≤ matrixValue M

omit [Nonempty ι] [Nonempty κ] in
/-- 2.1: on the simplices, the payoff is bounded by the sum of the absolute entries. -/
private theorem abs_payoff_le (M : Matrix ι κ ℝ) {x : ι → ℝ} {y : κ → ℝ}
    (hx : x ∈ TauCeti.simplex ι) (hy : y ∈ TauCeti.simplex κ) :
    |Matrix.payoff M x y| ≤ ∑ a, ∑ b, |M a b| := by
  obtain ⟨hx0, hx1⟩ := TauCeti.mem_simplex_iff.1 hx
  obtain ⟨hy0, hy1⟩ := TauCeti.mem_simplex_iff.1 hy
  have hxl : ∀ a, x a ≤ 1 := fun a ↦ hx1 ▸ Finset.single_le_sum (fun i _ ↦ hx0 i) (mem_univ a)
  have hyl : ∀ b, y b ≤ 1 := fun b ↦ hy1 ▸ Finset.single_le_sum (fun i _ ↦ hy0 i) (mem_univ b)
  simp only [Matrix.payoff, dotProduct, Matrix.mulVec, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun a _ ↦
    (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun b _ ↦ ?_))
  rw [abs_mul, abs_mul, abs_of_nonneg (hx0 a), abs_of_nonneg (hy0 b)]
  have h1 : |M a b| * y b ≤ |M a b| := mul_le_of_le_one_right (abs_nonneg _) (hyl b)
  calc x a * (|M a b| * y b) ≤ 1 * |M a b| :=
        mul_le_mul (hxl a) h1 (mul_nonneg (abs_nonneg _) (hy0 b)) zero_le_one
    _ = |M a b| := one_mul _

/-- 2.1: the value of a matrix game is monotone in the entries. -/
private theorem matrixValue_mono {M N : Matrix ι κ ℝ} (h : ∀ a b, M a b ≤ N a b) :
    matrixValue M ≤ matrixValue N := by
  have : Nonempty (TauCeti.simplex ι) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
  have : Nonempty (TauCeti.simplex κ) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
  have hbd : ∀ (P : Matrix ι κ ℝ) (x : TauCeti.simplex ι),
      BddBelow (Set.range fun y : TauCeti.simplex κ ↦ Matrix.payoff P x y) :=
    fun P x ↦ ⟨-∑ a, ∑ b, |P a b|, by
      rintro _ ⟨y, rfl⟩; exact neg_le_of_abs_le (abs_payoff_le P x.2 y.2)⟩
  have hub : ∀ P : Matrix ι κ ℝ,
      BddAbove (Set.range fun x : TauCeti.simplex ι ↦
        ⨅ y : TauCeti.simplex κ, Matrix.payoff P x y) :=
    fun P ↦ ⟨∑ a, ∑ b, |P a b|, by
      rintro _ ⟨x, rfl⟩
      obtain ⟨y⟩ := ‹Nonempty (TauCeti.simplex κ)›
      exact (ciInf_le (hbd P x) y).trans (le_of_abs_le (abs_payoff_le P x.2 y.2))⟩
  refine ciSup_mono (hub N) fun x ↦ ciInf_mono (hbd M x) fun y ↦ ?_
  obtain ⟨hx0, -⟩ := TauCeti.mem_simplex_iff.1 x.2
  obtain ⟨hy0, -⟩ := TauCeti.mem_simplex_iff.1 y.2
  simp only [Matrix.payoff, dotProduct, Matrix.mulVec]
  exact Finset.sum_le_sum fun a _ ↦ mul_le_mul_of_nonneg_left
    (Finset.sum_le_sum fun b _ ↦ mul_le_mul_of_nonneg_right (h a b) (hy0 b)) (hx0 a)

/-- 2.1: adding a constant to every entry adds it to the value. -/
private theorem matrixValue_add_const (M : Matrix ι κ ℝ) (c : ℝ) :
    matrixValue (Matrix.of fun a b ↦ M a b + c) = matrixValue M + c := by
  have : Nonempty (TauCeti.simplex ι) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
  have : Nonempty (TauCeti.simplex κ) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
  have hpay : ∀ (x : TauCeti.simplex ι) (y : TauCeti.simplex κ),
      Matrix.payoff (Matrix.of fun a b ↦ M a b + c) x y = Matrix.payoff M x y + c := by
    intro x y
    obtain ⟨-, hx1⟩ := TauCeti.mem_simplex_iff.1 x.2
    obtain ⟨-, hy1⟩ := TauCeti.mem_simplex_iff.1 y.2
    simp only [Matrix.payoff, dotProduct, Matrix.mulVec, Matrix.of_apply, add_mul,
      Finset.sum_add_distrib, mul_add, ← Finset.sum_mul, ← Finset.mul_sum, hy1, mul_one, hx1,
      one_mul]
  have hbd : ∀ x : TauCeti.simplex ι,
      BddBelow (Set.range fun y : TauCeti.simplex κ ↦ Matrix.payoff M x y) :=
    fun x ↦ ⟨-∑ a, ∑ b, |M a b|, by
      rintro _ ⟨y, rfl⟩; exact neg_le_of_abs_le (abs_payoff_le M x.2 y.2)⟩
  have hub : BddAbove (Set.range fun x : TauCeti.simplex ι ↦
      ⨅ y : TauCeti.simplex κ, Matrix.payoff M x y) :=
    ⟨∑ a, ∑ b, |M a b|, by
      rintro _ ⟨x, rfl⟩
      obtain ⟨y⟩ := ‹Nonempty (TauCeti.simplex κ)›
      exact (ciInf_le (hbd x) y).trans (le_of_abs_le (abs_payoff_le M x.2 y.2))⟩
  simp only [matrixValue, hpay, ← ciInf_add (hbd _), ciSup_add hub]


end MatrixValue

/-- 1.1: a two-player zero-sum stochastic game with state space `S`, action set `A` of the
maximizing player 1 and action set `B` of the minimizing player 2: a Markov decision process
whose actions are the pairs of simultaneous actions, with `reward s (a, b)` the stage payoff to
player 1. -/
abbrev StochasticGame (S A B : Type*) : Type _ := TauCeti.MDP S (A × B)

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
    TauCeti.HistoryPolicy S (A × B) where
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

omit [Nonempty S] in
/-- 2.1: the Shapley operator is monotone, commutes with adding constants up to the factor
`γ`, and is `γ`-Lipschitz for the sup norm, for every `γ ≥ 0`. (A consequence of Tau Ceti and
Mathlib; not a target.) -/
theorem shapleyOperator_monotone_add_const_lipschitz (γ : ℝ≥0) :
    Monotone (G.shapleyOperator γ) ∧
      (∀ (v : S → ℝ) (c : ℝ),
        G.shapleyOperator γ (v + fun _ ↦ c) = G.shapleyOperator γ v + fun _ ↦ (γ : ℝ) * c) ∧
      LipschitzWith γ (G.shapleyOperator γ) := by
  have hint : ∀ (v : S → ℝ) s ab, Integrable v (G.trans s ab).toMeasure :=
    fun v s ab ↦ Integrable.of_finite
  have hmono : Monotone (G.shapleyOperator γ) := fun v w hvw s ↦
    matrixValue_mono fun a b ↦ by
      simp only [auxMatrix, Matrix.of_apply]
      gcongr
      exact G.expect_mono (hint v s _) (hint w s _) hvw
  have hadd : ∀ (v : S → ℝ) (c : ℝ),
      G.shapleyOperator γ (v + fun _ ↦ c) = G.shapleyOperator γ v + fun _ ↦ (γ : ℝ) * c := by
    intro v c; funext s
    have : G.auxMatrix γ (v + fun _ ↦ c) s =
        Matrix.of fun a b ↦ G.auxMatrix γ v s a b + γ * c := by
      ext a b
      simp only [auxMatrix, Matrix.of_apply, Pi.add_def, G.expect_add_const (hint v s _)]
      ring
    simp only [shapleyOperator, this, matrixValue_add_const, Pi.add_apply]
  refine ⟨hmono, hadd, LipschitzWith.of_dist_le_mul fun v w ↦ ?_⟩
  have key : ∀ v w : S → ℝ, ∀ s, G.shapleyOperator γ v s ≤
      G.shapleyOperator γ w s + γ * dist v w := by
    intro v w s
    have h := hmono (show v ≤ w + fun _ ↦ dist v w from fun t ↦ by
      have := dist_le_pi_dist v w t
      rw [Real.dist_eq] at this
      simp only [Pi.add_apply]; linarith [le_abs_self (v t - w t)]) s
    rwa [hadd, Pi.add_apply] at h
  refine (dist_pi_le_iff (by positivity)).2 fun s ↦ ?_
  rw [Real.dist_eq, abs_le]
  have h2 := key w v s
  rw [dist_comm] at h2
  constructor <;> linarith [key v w s]

/-- 2.2: for `γ < 1` the Shapley operator is a `γ`-contraction, the discounted value is its
unique fixed point, and the discounted value is bounded by `R / (1 - γ)`. (A consequence of 2.1,
Tau Ceti and Mathlib; not a target.) -/
theorem contractingWith_shapleyOperator {γ : ℝ≥0} (hγ : γ < 1) :
    ContractingWith γ (G.shapleyOperator γ) ∧
      G.shapleyOperator γ (G.discountedValue γ) = G.discountedValue γ ∧
      (∀ v, G.shapleyOperator γ v = v → v = G.discountedValue γ) ∧
      ∀ s, |G.discountedValue γ s| ≤ G.rewardBound / (1 - γ) := by
  have hc : ContractingWith γ (G.shapleyOperator γ) :=
    ⟨hγ, (G.shapleyOperator_monotone_add_const_lipschitz γ).2.2⟩
  have hfix : G.discountedValue γ = ContractingWith.fixedPoint _ hc :=
    (hc.tendsto_iterate_fixedPoint 0).limUnder_eq
  have hT : G.shapleyOperator γ (G.discountedValue γ) = G.discountedValue γ :=
    hfix ▸ hc.fixedPoint_isFixedPt
  refine ⟨hc, hT, fun v hv ↦ hc.fixedPoint_unique' hv hT, fun s ↦ ?_⟩
  have hR : 0 ≤ G.rewardBound := G.rewardBound_nonneg
  have hc' : ∀ c : ℝ, matrixValue (Matrix.of fun (_ : A) (_ : B) ↦ c) = c := fun c ↦ by
    have h0 : matrixValue (0 : Matrix A B ℝ) = 0 := by simp [matrixValue, Matrix.payoff]
    simpa [h0] using matrixValue_add_const (0 : Matrix A B ℝ) c
  have hval : ∀ (M : Matrix A B ℝ) (C : ℝ), (∀ a b, |M a b| ≤ C) → |matrixValue M| ≤ C := by
    intro M C h
    refine abs_le.2 ⟨?_, ?_⟩
    · simpa [hc'] using matrixValue_mono (M := Matrix.of fun _ _ ↦ -C) (N := M)
        fun a b ↦ (abs_le.1 (h a b)).1
    · simpa [hc'] using matrixValue_mono (M := M) (N := Matrix.of fun _ _ ↦ C)
        fun a b ↦ (abs_le.1 (h a b)).2
  have hT1 : ∀ v : S → ℝ, ‖G.shapleyOperator γ v‖ ≤ G.rewardBound + γ * ‖v‖ := by
    intro v
    refine (pi_norm_le_iff_of_nonneg (add_nonneg hR (by positivity))).2 fun s ↦ ?_
    rw [Real.norm_eq_abs]
    refine hval _ _ fun a b ↦ ?_
    have he : |G.expect v s (a, b)| ≤ ‖v‖ := by
      simpa [TauCeti.MDP.expect] using norm_integral_le_of_norm_le_const
        (μ := (G.trans s (a, b)).toMeasure) (Eventually.of_forall fun t ↦ norm_le_pi_norm v t)
    simp only [auxMatrix, Matrix.of_apply]
    refine (abs_add_le _ _).trans (add_le_add (G.abs_reward_le s (a, b)) ?_)
    rw [abs_mul, NNReal.abs_eq]
    exact mul_le_mul_of_nonneg_left he γ.coe_nonneg
  have hx := hT1 (G.discountedValue γ)
  rw [hT] at hx
  have h1 : (0 : ℝ) < 1 - γ := sub_pos.2 (by exact_mod_cast hγ)
  rw [le_div_iff₀ h1]
  nlinarith [norm_le_pi_norm (G.discountedValue γ) s, Real.norm_eq_abs (G.discountedValue γ s),
    γ.coe_nonneg]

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
def toMDP [Unique B] : TauCeti.MDP S A where
  trans s a := G.trans s (a, default)
  reward s a := G.reward s (a, default)
  rewardBound := G.rewardBound
  abs_reward_le s a := G.abs_reward_le s (a, default)

omit [Fintype S] [Nonempty S] [MeasurableSingletonClass S] in
/-- 4.2: when player 2 has one action, the Shapley operator is Tau Ceti's Bellman optimality
operator of player 1's Markov decision process. (A consequence of Tau Ceti; not a target.) -/
theorem shapleyOperator_eq_bellman [Unique B] (γ : ℝ≥0) (v : TauCeti.BoundedFn S) :
    G.shapleyOperator γ ⇑v = ⇑(G.toMDP.bellman γ v) := by
  classical
  funext s
  rw [TauCeti.MDP.bellman_apply]
  set f : A → ℝ := fun a ↦ G.toMDP.reward s a + γ * G.toMDP.expect v s a
  have hpay : ∀ (x : A → ℝ) (y : TauCeti.simplex B),
      Matrix.payoff (G.auxMatrix γ v s) x y = ∑ a, x a * f a := by
    intro x ⟨y, hy⟩
    have hy1 : y = fun _ ↦ 1 := by
      have := (TauCeti.mem_simplex_iff.1 hy).2
      rw [Fintype.sum_unique] at this
      funext b; rwa [Unique.eq_default b]
    subst hy1
    simp [Matrix.payoff, auxMatrix, dotProduct, Matrix.mulVec, f, toMDP, Unique.eq_default]
    rfl
  have hval : ∀ x : TauCeti.simplex A,
      ⨅ y : TauCeti.simplex B, Matrix.payoff (G.auxMatrix γ v s) x y = ∑ a, x.1 a * f a := by
    intro x
    have : Nonempty (TauCeti.simplex B) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
    simp only [hpay, ciInf_const]
  have hle : ∀ x : TauCeti.simplex A, ∑ a, x.1 a * f a ≤ ⨆ a, f a := by
    intro ⟨x, hx⟩
    obtain ⟨h0, h1⟩ := TauCeti.mem_simplex_iff.1 hx
    calc ∑ a, x a * f a ≤ ∑ a, x a * ⨆ a, f a :=
          Finset.sum_le_sum fun a _ ↦ mul_le_mul_of_nonneg_left
            (le_ciSup (Finite.bddAbove_range f) a) (h0 a)
      _ = ⨆ a, f a := by rw [← Finset.sum_mul, h1, one_mul]
  have : Nonempty (TauCeti.simplex A) := ⟨⟨_, TauCeti.const_inv_card_mem_simplex⟩⟩
  simp only [shapleyOperator, matrixValue, hval]
  apply le_antisymm (ciSup_le hle)
  obtain ⟨a, ha⟩ := exists_eq_ciSup_of_finite (f := f)
  rw [← ha]
  refine le_trans ?_ (le_ciSup ⟨⨆ a, f a, by rintro _ ⟨x, rfl⟩; exact hle x⟩
    ⟨Pi.single a 1, TauCeti.single_mem_simplex a⟩)
  simp [Pi.single_apply]

omit [Nonempty S] in
/-- 4.2: when player 2 has one action and `γ < 1`, the discounted value is Tau Ceti's optimal
value of player 1's Markov decision process. (A consequence of Tau Ceti; not a target.) -/
theorem discountedValue_eq_optimalValue [Unique B] {γ : ℝ≥0} (hγ : γ < 1) :
    G.discountedValue γ = ⇑(G.toMDP.optimalValue γ) := by
  have hit : ∀ k, (G.shapleyOperator γ)^[k] 0 = ⇑((G.toMDP.bellman γ)^[k] 0) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih,
        shapleyOperator_eq_bellman]
  have ht := (G.toMDP.tendsto_iterate_bellman hγ 0)
  have ht' : Tendsto (fun k ↦ (G.shapleyOperator γ)^[k] 0) atTop
      (𝓝 ⇑(G.toMDP.optimalValue γ)) := by
    simp only [hit]
    exact ((lp.uniformContinuous_coe (E := fun _ : S ↦ ℝ) (p := ∞)).continuous.tendsto _).comp ht
  exact ht'.limUnder_eq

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
