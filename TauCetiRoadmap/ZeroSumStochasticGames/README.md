# Roadmap: zero-sum stochastic games

**Summary.** A two-player zero-sum stochastic game, introduced by Shapley, is played in stages.
At each stage both players observe the current state and choose actions simultaneously. Player 1
receives a stage payoff depending on the state and both actions, player 2 pays it, and the next
state is drawn from a law depending on the same three things. Player 1 maximizes and player 2
minimizes the expected payoff, either its sum over a finite number of stages or its discounted
sum, in which the payoff at time `n` is weighted by `γ^n`. This roadmap takes the state set and
both action sets finite and nonempty. Strategies are behavioural: each player randomizes at every
stage as a function of the whole past, its own and the opponent's past actions included.

The central object is the Shapley operator `T`. It sends a function `v` on the states to the
function whose value at a state is the value of a one-shot matrix game, in which the payoff of
an action pair is the stage payoff plus `γ` times the expected next value of `v`. For every
`γ ≥ 0` this operator is monotone and `γ`-Lipschitz for the sup norm, so for `γ < 1` it has a
unique fixed point, the discounted value; when player 2 has a single action it is the Bellman
operator of a Markov decision process. These facts follow from Tau Ceti's Markov decision
processes and Mathlib's contraction mapping theorem. The headline theorems are these.

- *Finite horizon.* For every `γ ≥ 0`, horizon `N` and terminal value `g`, the `N`-stage game has
  the value `T^N g`. A player who plays, at each time, an optimal strategy of the matrix game of
  the remaining horizon guarantees it against every behavioural strategy of the opponent.
- *Shapley's theorem.* For `γ < 1`, a stationary strategy that plays, in every state, an optimal
  strategy of the matrix game of the discounted value guarantees that value against every
  behavioural strategy of the opponent. Such strategies exist for both players, so the
  discounted game has a value and stationary optimal strategies.
- *Turn-based games.* If in every state the payoff and the transition law depend on one player's
  action only, both players have pure stationary optimal strategies in the discounted game,
  `γ < 1`.
- *Minimax Q-learning.* For `γ < 1`, tabular Q-learning with the maximum replaced by the value
  of a matrix game converges almost surely to the optimal Q-function of the game, under the
  step-size and sampling conditions of tabular Q-learning.

The last layer treats the Big Match of Gillette, an absorbing game. Blackwell and Ferguson's
strategy, which depends on the whole past, guarantees nearly the value `1/2` in every long
finite game at once, which no stationary strategy of player 1 does.

The roadmap builds on Tau Ceti's Markov decision processes and on two roadmaps on main. Tau
Ceti supplies the Markov decision process, the trajectory law of a history-dependent policy, its
returns and the Bellman operator; a stochastic game here is a Markov decision process whose
actions are pairs. RegretMinimizationAndEquilibria supplies matrix games with von Neumann's
minimax theorem, and MarkovDecisionProcesses asynchronous stochastic approximation.

## How to read the build

Layer 1 defines games, behavioural strategies, payoffs, the value of a matrix game and the
Shapley operator. Layer 2 gives the order and contraction properties of the operator, which are
consequences of the libraries and proved in `Suggested.lean`. Layer 3
identifies the values of the finite and discounted games, over behavioural strategies. Layer 4
specializes to turn-based games and to one-player games. Layer 5 is minimax Q-learning, and
Layer 6 the Big Match. Each numbered target has **Checks** where they earn their place, and a
*Needs:* line naming every input its route uses. Every claim carries a source locator in
parentheses or says that it is proved here or in `Suggested.lean`.

## Conventions

- **Sets.** The state set `S` and the action sets `A` of player 1 and `B` of player 2 are finite
  and nonempty, as in Renault's basic model: `[Fintype S] [Nonempty S]`, likewise for `A` and
  `B`. `S` carries a measurable structure in which singletons are measurable; so do `A` and `B`
  wherever a payoff of strategies is used (Layers 3, 4.1 and 6).
- **Games.** `StochasticGame S A B` is Tau Ceti's `TauCeti.MDP S (A × B)`: fields
  `trans s (a, b) : PMF S`, the stage payoff `reward s (a, b)` to player 1, and a bound `R`
  (`rewardBound`) with `|reward s (a, b)| ≤ R`. Player 1 maximizes; player 2 receives
  `−reward`. Its expected next value is `TauCeti.MDP.expect`, so
  `G.expect v s (a, b) = Σ_{s'} trans s (a, b) s' · v s'`.
- **Discount.** `γ : ℝ≥0`, coerced to `ℝ`; statements that need `γ < 1` say so. Payoffs are not
  normalized: the discounted payoff is `Σ_n γ^n reward`, which is `1/λ` times Renault's
  `λ`-discounted payoff when `λ = 1 − γ`. Value functions are plain functions `S → ℝ` with the
  sup norm of the finite product.
- **Strategies.** A behavioural strategy of a player with action set `C` is a
  `Strategy S (A × B) C`: a Markov kernel `first : Kernel S C` and Markov kernels
  `next n : Kernel ((Π i : Iic n, S × (A × B)) × S) C` choosing the action at time `n + 1` from
  the states and both players' actions up to time `n` and the state at time `n + 1`. A Markov
  strategy is `x : ℕ → S → PMF C`, played by `Strategy.ofMarkov`; a stationary one is
  `x : S → PMF C`, played by `Strategy.ofStationary`; a pure stationary one is
  `fun s ↦ PMF.pure (f s)`.
- **Payoffs.** A pair `(σ, τ)` defines the history-dependent policy `jointPolicy σ τ`, a
  `TauCeti.HistoryPolicy S (A × B)` whose kernels are the products `σ.next n ×ₖ τ.next n`: given
  the past, the players randomize independently. The discounted payoff from `s` is
  `TauCeti.MDP.expectedReturn G γ (jointPolicy σ τ) s`; the `N`-stage payoff with terminal value
  `g` is `TauCeti.MDP.finiteReturn G γ N g (jointPolicy σ τ) s`. Both integrate against the
  trajectory law `TauCeti.HistoryPolicy.trajLaw` with the kernel `TauCeti.MDP.transKernel G`,
  the Ionescu-Tulcea law of the play.
- **Matrix games.** `TauCeti.simplex ι` is Tau Ceti's probability simplex, and
  `Matrix.payoff M x y = x ⬝ᵥ (M *ᵥ y)` is that of RegretMinimizationAndEquilibria 2.1; the row
  player maximizes. Write `simplex ι` for `TauCeti.simplex ι` and `Val M` for `matrixValue M`. For
  `p : PMF A`, its weight vector is `fun a ↦ (p a).toReal`, a point of `simplex A`.

## Layer 1: games, strategies and the Shapley operator

### 1.1 Games, strategies and payoffs

Define `StochasticGame S A B := TauCeti.MDP S (A × B)` (an `abbrev`, so that the definitions
and theorems of Tau Ceti's Markov decision processes apply to it), the structure
`Strategy S H C` with fields `first`, `next`, `isMarkovKernel_first`, `isMarkovKernel_next`, the
strategies
`Strategy.ofMarkov x` (`first = Kernel.ofPMF (x 0)`, `next n = Kernel.ofPMF (fun (h, s) ↦
x (n + 1) s)`) and `Strategy.ofStationary x = Strategy.ofMarkov (fun _ ↦ x)`, and
`jointPolicy σ τ : TauCeti.HistoryPolicy S (A × B)` with `first = σ.first ×ₖ τ.first` and
`next n = σ.next n ×ₖ τ.next n`, Markov kernels as products of Markov kernels. A strategy of
player 1 sees player 2's past actions, and conversely: Renault's histories
`(k₁, i₁, j₁, …, k_t)` (Renault 2019, §1.1, p. 2–3). Under the trajectory law of `jointPolicy σ τ`
from `s`, the state at time `0` is `s`; given the history up to time `n` and the state `s_{n+1}`,
the two actions at time `n + 1` are independent with laws `σ.next n (h, s_{n+1})` and
`τ.next n (h, s_{n+1})`.

**Checks.**

- `γ = 0`: `expectedReturn G 0 (jointPolicy σ τ) s` is
  `Σ_{a,b} (σ.first s).real {a} · (τ.first s).real {b} · reward s (a, b)`, the expected payoff
  of the first stage, with `0 ^ 0 = 1`.
- `N = 0`: `finiteReturn G γ 0 g (jointPolicy σ τ) s = g s`.
- With `B` a single point, `jointPolicy σ τ` is, up to the identification `A × B ≃ A`, the policy
  `σ` of player 1 alone, and a game is a Markov decision process.

*Needs:* Tau Ceti `TauCeti.MDP`, `TauCeti.HistoryPolicy`, `TauCeti.HistoryPolicy.trajLaw`,
`TauCeti.MDP.expectedReturn`, `TauCeti.MDP.finiteReturn`, `Kernel.ofPMF`; Mathlib `Kernel.prod`.

### 1.2 The value of a matrix game and the Shapley operator

For `M : Matrix ι κ ℝ` define `matrixValue M = ⨆ x : simplex ι, ⨅ y : simplex κ, payoff M x y`,
the common number of RegretMinimizationAndEquilibria 2.1 (`Matrix.iSup_iInf_payoff_eq`). Define
`IsRowOptimal M p`: `p ∈ simplex ι` and `Val M ≤ payoff M p q` for every `q ∈ simplex κ`; and
`IsColOptimal M q`: `q ∈ simplex κ` and `payoff M p q ≤ Val M` for every `p ∈ simplex ι`. For a
game `G`, define the auxiliary matrix
`auxMatrix G γ v s = Matrix.of (fun a b ↦ reward s (a, b) + γ · G.expect v s (a, b))`, the
Shapley operator `shapleyOperator G γ v s = Val (auxMatrix G γ v s)` and the discounted value
`discountedValue G γ = lim_k T^k 0` (`limUnder`, in `S → ℝ`), meaningful for `γ < 1`. With
`γ = 1` and payoffs `g`, `T` is Renault's `Ψ` (Renault 2019, §1.2, p. 5).

**Checks.**

- Matching pennies `[[1, −1], [−1, 1]]` has value `0`, and the uniform strategies are the
  optimal ones; `[[2, 0], [0, 1]]` has value `2/3` with `(1/3, 2/3)` optimal for both players.
- `γ = 0`: `T v s = Val (reward s)` for every `v`, the one-shot game.
- One state and one action for each player: `T v = reward + γ v`.
- With `ι` empty, `⨆` over the empty type is `0` in `ℝ`; the action sets are nonempty, so the
  matrix games of a game never have this junk value.

*Needs:* RegretMinimizationAndEquilibria 2.1 (`Matrix.payoff`, copied); Tau Ceti
`TauCeti.simplex`, `TauCeti.MDP.expect`.

### Examples

Renault's Example 1: one non-absorbing state with actions `T, B` and `L, R`; `(T, L)` pays `0`
and stays, `(T, R)` and `(B, L)` pay `1` and move to an absorbing state paying `1`, `(B, R)`
pays `0` and moves to an absorbing state paying `0` (Renault 2019, p. 2–3).

### Dependencies

Layer 1 uses RegretMinimizationAndEquilibria 2.1 for `Matrix.payoff`, Tau Ceti's Markov decision
processes, trajectory laws, `TauCeti.simplex` and `Kernel.ofPMF`, and Mathlib's kernels.

## Layer 2: the Shapley operator

### 2.1 Order properties

For every `γ ≥ 0` (`shapleyOperator_monotone_add_const_lipschitz`), the following hold. This is
a consequence of Tau Ceti and Mathlib and not a target; proved in `Suggested.lean`.

- `T` is monotone: `v ≤ w` pointwise gives `T v ≤ T w`;
- `T (v + c) = T v + γ c` for every constant `c`;
- `T` is `γ`-Lipschitz for the sup norm: `‖T v − T w‖ ≤ γ ‖v − w‖`; for `γ = 1`, Renault's `Ψ`
  is non-expansive.

(Renault 2019, §1.2, p. 5, "Ψ is non expansive"; Szepesvári–Littman 1996, Appendix B, p. 38, for
the non-expansion of the minimax summary operator, and §4.2, p. 21, for its monotonicity.)

Proof. First the value of a matrix game. For `x ∈ simplex ι` and `y ∈ simplex κ`,
`|payoff M x y| ≤ Σ_{a,b} |M a b|`, since every weight lies in `[0, 1]`; so the functions
`x ↦ ⨅ y, payoff M x y` are bounded, which every `ciSup`/`ciInf` step below needs. Hence
(a) `Val` is monotone in the entries (`ciInf_mono` and `ciSup_mono`), (b)
`Val (M + c) = Val M + c` for a constant matrix `c`, because `payoff (M + c) x y =
payoff M x y + c`, and (c) `Val M ≤ Val N + δ` when `M ≤ N + δ` entrywise, by (a) and (b), so
`|Val M − Val N| ≤ max |M − N|`. Next, `G.expect` is monotone in `v` and
`G.expect (v + c) = G.expect v + c` (`TauCeti.MDP.expect_mono`, `TauCeti.MDP.expect_add_const`;
every function on the finite `S` is integrable). So the auxiliary matrices of `v ≤ w` are ordered,
those of `v + c` and `v` differ by `γ c`, and those of `v` and `w` differ entrywise by at most
`γ ‖v − w‖`; (a), (b), (c) give the three claims, and `LipschitzWith.of_dist_le_mul` the last one.

**Checks.**

- The constant is exact: with one state and one action each, `T v − T w = γ (v − w)`.
- `γ = 0`: `T` is constant.
- The constant `c` is multiplied by `γ`: with one state, one action and `reward = 0`,
  `T (v + c) = γ (v + c)`, not `γ v + c`.

*Needs:* RegretMinimizationAndEquilibria 2.1 (`Matrix.payoff`); Tau Ceti
`TauCeti.mem_simplex_iff`, `TauCeti.MDP.expect_mono`, `TauCeti.MDP.expect_add_const`; Mathlib
`ciSup_mono`, `ciInf_mono`, `ciSup_add`, `ciInf_add`, `LipschitzWith.of_dist_le_mul`.

### 2.2 Contraction and the discounted value

For `γ < 1` (`contractingWith_shapleyOperator`), `T` is `ContractingWith γ` on `S → ℝ`,
`discountedValue G γ` is a fixed point of `T`, every fixed point of `T` is
`discountedValue G γ`, and `|discountedValue G γ s| ≤ R / (1 − γ)` for every `s`. This is a
consequence of 2.1, Tau Ceti and Mathlib and not a target; proved in `Suggested.lean`.
(Renault 2019, Proposition 1.3 (2) and the remark after its proof, p. 4–5, "by the contracting
fixed point theorem … uniquely characterized by the Shapley equations"; Szepesvári–Littman 1996,
Lemma 5 and Theorem 5, Appendix A, p. 33–34.)

Proof. 2.1 gives `LipschitzWith γ`, which with `γ < 1` is `ContractingWith γ`. The space
`S → ℝ` is complete and nonempty, so `ContractingWith.tendsto_iterate_fixedPoint` makes the
iterates from `0` converge to the fixed point, which is therefore `discountedValue G γ`, and
`ContractingWith.fixedPoint_unique'` gives uniqueness. By (a) and (b) of the proof of 2.1
applied to constant matrices, `|Val M| ≤ C` when every entry of `M` has absolute value at most
`C`. Every entry of `auxMatrix G γ v s` has absolute value at most `R + γ ‖v‖`, because
`|G.expect v s (a, b)| ≤ ‖v‖` (`MeasureTheory.norm_integral_le_of_norm_le_const`). So
`‖T v‖ ≤ R + γ ‖v‖` (with `R ≥ 0`, `TauCeti.MDP.rewardBound_nonneg`), and at the fixed point this
gives `‖v⋆‖ ≤ R + γ ‖v⋆‖`, that is `‖v⋆‖ ≤ R / (1 − γ)`.

**Checks.**

- One state and one action each, `reward = r`: `discountedValue = r / (1 − γ)`.
- Renault's Example 1 (Layer 1): at the non-absorbing state the discounted value is
  `1 / ((1 − γ)(1 + √(1 − γ)))`, Renault's `v_λ = 1/(1 + √λ)` with `λ = 1 − γ` (Renault 2019,
  p. 5); at `γ = 0` it is `1/2`, the value of `[[0, 1], [1, 0]]`.
- `γ = 1` is excluded: with one state, one action and `reward = 1`, `T^k 0 = k` has no limit.

*Needs:* 2.1; Tau Ceti `TauCeti.MDP.rewardBound_nonneg`; Mathlib `ContractingWith`,
`ContractingWith.tendsto_iterate_fixedPoint`, `ContractingWith.fixedPoint_isFixedPt`,
`ContractingWith.fixedPoint_unique'`, `MeasureTheory.norm_integral_le_of_norm_le_const`,
`pi_norm_le_iff_of_nonneg`.

### Examples

Value iteration on Renault's Example 1 for `γ = 1/2`. At the non-absorbing state `T 0 = 1/2`
(the value of `[[0, 1], [1, 0]]`) and `T² 0 = 9/11` (the value of `[[1/4, 3/2], [3/2, 0]]`). The
fixed point is `v⋆ = 4 − 2√2 ≈ 1.172` there, the root in `[0, 2]` of `x² − 8x + 8 = 0`, and
`‖v⋆‖ = 2`, attained at the absorbing state paying `1`. At `k = 2` the error is
`0.354` at the non-absorbing state and `1/2` at the absorbing state paying `1` (where
`T^k 0 = 2(1 − γ^k)`), so `‖T² 0 − v⋆‖ = 0.5 = γ² ‖v⋆‖`: the bound `‖T^k 0 − v⋆‖ ≤ γ^k ‖v⋆‖` of
2.2 holds with equality.

### Dependencies

Layer 2 uses Layer 1, Tau Ceti's Markov decision processes and Mathlib's contraction mapping
theorem.

## Layer 3: values of the game

### 3.1 The finite-horizon game

For every `γ ≥ 0`, horizon `N`, terminal value `g : S → ℝ`, state `s` and Markov strategies
`x : ℕ → S → PMF A`, `y : ℕ → S → PMF B` such that for every `n < N` and every state, `x n s`
is `IsRowOptimal` and `y n s` is `IsColOptimal` in `auxMatrix G γ (T^(N−n−1) g) s`, prove
(`finiteReturn_guarantee`):

- `T^N g s ≤ finiteReturn G γ N g (jointPolicy (ofMarkov x) τ) s` for every strategy `τ` of
  player 2;
- `finiteReturn G γ N g (jointPolicy σ (ofMarkov y)) s ≤ T^N g s` for every strategy `σ` of
  player 1.

Such `x` and `y` exist by the existence argument of 3.2, so `T^N g s` is the value of the
`N`-stage game and both players have Markov optimal strategies. With `γ = 1` and `g = 0` this is
Renault's `n v_n = Ψ^n(0)`. (Renault 2019, Proposition 1.3 (1) and its proof, p. 4, for `γ = 1`
and `g = 0` with payoffs averaged over the `n` stages; the statement for every `γ` and `g` is
proved here along the same induction.)

Route. Fix `τ`, write `V_j = T^j g`, regarded in `TauCeti.BoundedFn S` (every function on the
finite `S` is bounded), and `ω n = (s_n, (a_n, b_n))` under the trajectory law `P` of
`jointPolicy (ofMarkov x) τ` from `s`. Tau Ceti's residual decomposition
`TauCeti.MDP.finiteReturn_eq_add_sum_integral`, applied to the joint policy and to `v n = V_{N−n}`,
writes `finiteReturn G γ N g` as `V_N s` plus `Σ_{n<N} γ^n ∫ r_n dP`, with the residual
`r_n = auxMatrix G γ V_{N−n−1} s_n (a_n, b_n) − V_{N−n}(s_n)`. It suffices that `∫ r_n dP ≥ 0`
for every `n < N`. By `TauCeti.HistoryPolicy.trajLaw_map_eval_zero` (at `n = 0`) and
`TauCeti.HistoryPolicy.trajLaw_map_history_state_action_succ` (at `n ≥ 1`), the law of `ω n` is
the integral, over the law of the history before time `n` and the state `s_n`, of the product of
the two players' kernels there (`Kernel.prod_apply`, `Measure.integral_compProd`). Given that
history and `s_n`, the actions are independent with laws `x n s_n` and some law `ρ` on `B` (a
kernel of `τ` evaluated at the history), so the conditional mean of `r_n` is
`payoff (auxMatrix G γ V_{N−n−1} s_n) (x n s_n) ρ − V_{N−n}(s_n)` (`PMF.integral_eq_sum`). This is
`≥ 0` by `IsRowOptimal`, since `Val (auxMatrix G γ V_{N−n−1} s_n) = T V_{N−n−1} s_n = V_{N−n}(s_n)`.
The second claim is the same computation with `IsColOptimal`.

**Checks.**

- `N = 0`: both sides are `g s`, and the hypotheses on `x`, `y` are empty.
- `N = 1`, `g = 0`: `T 0 s = Val (reward s)`, the one-shot game.
- The index `N − n − 1` matters: in Renault's Example 1 with `γ = 1`, `g = 0` and `N = 2`,
  `T 0` is `1/2`, `1` and `0` at the three states, so at time `0` the matrix is
  `[[1/2, 2], [2, 0]]`, with value `8/7 = T² 0` (Renault's `v₂ = 4/7`). The strategy optimal at
  time `0` plays `T` with probability `4/7`, not the probability `1/2` that is optimal in the
  one-shot game `[[0, 1], [1, 0]]` of time `1`.
- `γ > 1` is allowed: with one state, one action and `reward = 1`, both sides are
  `Σ_{n<N} γ^n + γ^N g`.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.MDP.finiteReturn_eq_add_sum_integral`,
`TauCeti.HistoryPolicy.trajLaw_map_eval_zero`,
`TauCeti.HistoryPolicy.trajLaw_map_history_state_action_succ`; Mathlib
`Measure.integral_compProd`, `Kernel.prod_apply`, `PMF.integral_eq_sum`.

### 3.2 Shapley's theorem: the discounted game

For `γ < 1`, prove (`stationary_guarantee`):

- if `x : S → PMF A` and `y : S → PMF B` satisfy, at every state, `IsRowOptimal` and
  `IsColOptimal` in `auxMatrix G γ (discountedValue G γ) s`, then for every `s`,
  `discountedValue G γ s ≤ expectedReturn G γ (jointPolicy (ofStationary x) τ) s` for every
  strategy `τ` of player 2, and
  `expectedReturn G γ (jointPolicy σ (ofStationary y)) s ≤ discountedValue G γ s` for every
  strategy `σ` of player 1;
- such `x` and `y` exist.

Hence `discountedValue G γ s` is the value of the discounted game from `s`, and both players
have stationary optimal strategies, optimal against all behavioural strategies of the opponent.
(Renault 2019, Proposition 1.3 (2), p. 4; Szepesvári–Littman 1996, §4.2, p. 21, Equation (7) and
the sentence after it; attributed there to Shapley 1953; proved here.)

Route. Existence: fix a state and write `M` for its auxiliary matrix. Mathlib's minimax theorem
`Sion.exists_isSaddlePointOn` applies with `X = simplex B`, `Y = simplex A` and
`f q p = payoff M p q`. Both sets are nonempty, convex and compact (`TauCeti.convex_simplex`,
`TauCeti.isCompact_simplex`), and `f` is continuous and linear in each argument, hence
semicontinuous, quasiconvex and quasiconcave in the required ways. It gives `b ∈ simplex B` and
`a ∈ simplex A` with `payoff M x' b ≤ payoff M a y'` for all `x' ∈ simplex A` and
`y' ∈ simplex B`, so `payoff M x' b ≤ payoff M a b ≤ payoff M a y'`. Then `Val M = payoff M a b`:
`Val M ≥ ⨅ y', payoff M a y' ≥ payoff M a b`, and for every `x'`,
`⨅ y', payoff M x' y' ≤ payoff M x' b ≤ payoff M a b`. So `a` is row optimal and `b` column
optimal; `PMF.ofFintype` turns their weights into laws on `A` and `B`. Guarantee: write
`v⋆ = discountedValue G γ`. Since `T v⋆ = v⋆` (2.2), `T^j v⋆ = v⋆` for all `j`, so the constant
Markov strategy `fun _ ↦ x` satisfies the hypothesis of 3.1 with `g = v⋆` and every `N`, and
`v⋆ s ≤ finiteReturn G γ N v⋆ (jointPolicy (ofStationary x) τ) s`. By Tau Ceti's tail bound
`TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le`, `expectedReturn`
differs from `finiteReturn G γ N 0` by at most `γ^N R/(1 − γ)`, and `finiteReturn G γ N v⋆`
differs from `finiteReturn G γ N 0` by at most `γ^N ‖v⋆‖`. Let `N → ∞`. The second claim is
symmetric.

**Checks.**

- One state and one action each: both sides are `reward / (1 − γ)` for every pair of strategies.
- `γ = 0`: the claim is the minimax theorem for the matrix games `reward s`.
- Optimal stationary strategies need not be pure: with one state, `trans = pure` that state and
  matching pennies as payoff, `v⋆ = 0` and the only optimal strategies are uniform.

*Needs:* 2.2, 3.1; Tau Ceti `TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le`,
`TauCeti.convex_simplex`, `TauCeti.isCompact_simplex`; Mathlib `Sion.exists_isSaddlePointOn`,
`PMF.ofFintype`.

### Examples

The Big Match of Layer 6 at `γ < 1`: the discounted value at the non-absorbing state is
`1/(2(1 − γ))`, and the stationary strategies that play `T` with probability `(1 − γ)/(2 − γ)`
at that state, and `L` and `R` with probability `1/2` each, are optimal in its auxiliary game
(6.1 Checks), hence optimal by 3.2.

### Dependencies

Layer 3 uses Layers 1 and 2, Mathlib's minimax theorem, and Tau Ceti's residual
decomposition, trajectory laws and tail bound for Markov decision processes.

## Layer 4: turn-based games and one-player games

### 4.1 Turn-based games

Define `IsTurnBased G`: at every state `s`, either `trans s (a, b)` and `reward s (a, b)` do not
depend on `b`, or they do not depend on `a`. This says that in each state at most one player has
an action that matters, Szepesvári and Littman's alternating Markov games with `X₁` and `X₂` the
states controlled by the two players. Prove (`exists_pure_stationary_optimal`): if
`IsTurnBased G` and `γ < 1`, there are `f : S → A` and `h : S → B` such that the pure stationary
strategies `fun s ↦ PMF.pure (f s)` and `fun s ↦ PMF.pure (h s)` guarantee `discountedValue G γ`
in the sense of 3.2 against every behavioural strategy of the opponent. (Szepesvári–Littman 1996,
§1.2, p. 5: "For both players, there is always a deterministic stationary optimal policy",
attributed there to Condon 1992; proved here.)

Route. Let `v⋆ = discountedValue G γ` and `M = auxMatrix G γ v⋆ s`. At a state where `trans` and
`reward` do not depend on `b`, `M a b = c a` for one vector `c`. Pick `f s` maximizing `c` and any
`h s`. Then `payoff M x q = Σ_a x a · c a` for all `x`, `q`, so `Val M = max c`. The pure row
`f s` gets `max c` against every `q`, and the pure column `h s` concedes `Σ_a p a · c a ≤ max c`;
so both are optimal in `M`. At a state where they do not depend on `a`, symmetrically, `h s`
minimizes the vector and `f s` is arbitrary. A state where neither depends on the actions falls
under both cases. Then 3.2 applies to `x = fun s ↦ PMF.pure (f s)` and `y = fun s ↦ PMF.pure (h s)`.

**Checks.**

- Every game in which `B` is a single point is turn-based, and then `f` is an optimal pure
  stationary policy of the Markov decision process of 4.2.
- Matching pennies at one state is not turn-based, and has no pure optimal strategy (3.2 Checks).
- At a state where only player 1's action matters, `T v⋆ s = max_a M a b₀` for any `b₀`; where
  only player 2's matters, `T v⋆ s = min_b M a₀ b`: value iteration on a turn-based game takes a
  maximum or a minimum at each state, and the two kinds of states need not alternate.

*Needs:* 1.2, 3.2.

### 4.2 One-player games are Markov decision processes

For `[Unique B]`, define `toMDP G : TauCeti.MDP S A` with `trans s a = G.trans s (a, default)`,
`reward s a = G.reward s (a, default)` and the same bound. The following two statements are a
consequence of Tau Ceti and not a target; `Suggested.lean` proves them.

- `shapleyOperator G γ v = TauCeti.MDP.bellman (toMDP G) γ v` for every `γ` and every
  `v : TauCeti.BoundedFn S` (`shapleyOperator_eq_bellman`), with Tau Ceti's Bellman optimality
  operator;
- for `γ < 1`, `discountedValue G γ = TauCeti.MDP.optimalValue (toMDP G) γ`
  (`discountedValue_eq_optimalValue`).

(Renault 2019, §1.3.1, p. 5–6: when `J` is a singleton the matrix games of the Shapley equations
have one column; Szepesvári–Littman 1996, §1.2, p. 5: Markov decision processes are the
alternating Markov games with `X₂ = ∅`.)

Proof. A matrix `M` with one column `c` has `payoff M x q = Σ_a x a · c a` for the only `q` in
`simplex B`, so `Val M = max_a c a`: every point of the simplex averages `c`
(`TauCeti.mem_simplex_iff`), and the vertex of a maximizing `a` attains it
(`TauCeti.single_mem_simplex`). With `c a = reward s (a, default) + γ G.expect v s (a, default)`,
which is the term of `TauCeti.MDP.bellman_apply` at `a`, this is the first claim. For the second,
by the first claim and induction, `T^k 0 = ⇑(bellman^k 0)` for every `k`. By
`TauCeti.MDP.tendsto_iterate_bellman`, `bellman^k 0 → optimalValue` in `TauCeti.BoundedFn S`, and
the coercion to `S → ℝ` is continuous (`lp.uniformContinuous_coe`), so `T^k 0 → ⇑optimalValue`,
which is therefore `discountedValue G γ`.

**Checks.**

- One state: `T v = max_a reward a + γ v`, the Bellman operator.
- A game in which player 2 has several actions that do not matter is not of this form; it is
  turn-based, and 4.1 applies.

*Needs:* 1.2; Tau Ceti `TauCeti.MDP.bellman`, `TauCeti.MDP.bellman_apply`,
`TauCeti.MDP.optimalValue`, `TauCeti.MDP.tendsto_iterate_bellman`, `TauCeti.mem_simplex_iff`,
`TauCeti.single_mem_simplex`; Mathlib `lp.uniformContinuous_coe`.

### Examples

Renault's Example 2 is a one-player game with deterministic transitions (Renault 2019, p. 3):
by 4.2 its discounted values are the optimal values of a Markov decision process.

### Dependencies

4.1 uses 1.2 and 3.2; 4.2 uses 1.2 and Tau Ceti's Bellman optimality operator.

## Layer 5: minimax Q-learning

### 5.1 Convergence of minimax Q-learning

Define the optimal Q-function of the game,
`shapleyQ G γ (s, (a, b)) = reward s (a, b) + γ G.expect (discountedValue G γ) s (a, b)`. Let
`γ < 1` and, for every triple `(s, (a, b))` and time `t`, let `α t`, `snext t` and `rew t`
satisfy the hypotheses of tabular Q-learning in MarkovDecisionProcesses 6.3 with `S × (A × B)`
in place of `S × A`. That is: `α` is adapted with values in `[0, 1]`; almost surely
`Σ_t α t (s, (a, b)) = ∞` and `Σ_t α t (s, (a, b))² < ∞` for every triple; `snext t` and `rew t`
are `ℱ (t+1)`-measurable and `rew t` is square-integrable; and almost surely on the event
`α t (s, (a, b)) ≠ 0`, `P(snext t (s, (a, b)) = s' | ℱ t) = trans s (a, b) s'`,
`P[rew t (s, (a, b)) | ℱ t] = reward s (a, b)` and `P[rew t (s, (a, b))² | ℱ t] ≤ C`. Let
`q 0` be deterministic and

    q (t+1) (s, ab) = q t (s, ab)
      + α t (s, ab) · (rew t (s, ab) + γ Val (q t (snext t (s, ab), ·, ·)) − q t (s, ab)),

where `q t (s', ·, ·)` is the matrix `(a, b) ↦ q t (s', (a, b))`. Prove that `q t → shapleyQ G γ`
almost surely (`minimaxQ_ae_tendsto`). (Szepesvári–Littman 1996, §4.2, p. 21, for the update
rule and its convergence, as a case of §4.1, p. 20, and Theorem 3.1, p. 15; proved here through
MarkovDecisionProcesses 6.2.)

Route. Apply MarkovDecisionProcesses 6.2 (`ae_tendsto_asyncSA`) with `ι = S × (A × B)`,
`ξ = 1`, `β = γ`, no delays (`τ t i j = t`), and the map
`F q (s, ab) = reward s ab + γ G.expect (fun s' ↦ Val (q (s', ·, ·))) s ab`.

- `F` contracts towards `shapleyQ`: by the non-expansion (c) of the proof of 2.1,
  `|F q − F q'| ≤ γ ‖q − q'‖`. Also `F (shapleyQ) = shapleyQ`, because the matrix
  `shapleyQ (s', ·, ·)` is `auxMatrix G γ v⋆ s'`, whose value is `T v⋆ s' = v⋆ s'` (2.2).
- The noise is `w t (s, ab) = rew t (s, ab) − reward s ab + γ (Val (q t (snext t (s, ab), ·, ·)) −
  G.expect (fun s' ↦ Val (q t (s', ·, ·))) s ab)` on the event `α t (s, ab) ≠ 0`, and `0` elsewhere.
- By induction `q t` is `ℱ t`-measurable and square-integrable, `Val` being `1`-Lipschitz, hence
  continuous, by (c) of the proof of 2.1.
- The noise has conditional mean `0`, because `S` is finite and `q t` is `ℱ t`-measurable, and
  conditional second moment at most `2C + 8γ² ‖q t‖²`, which is the variance condition of 6.2.

This is the route of MarkovDecisionProcesses 6.3 with `max_b` replaced by `Val`, and `Val` is
non-expansive as `max` is.

**Checks.**

- `B` a single point: `Val (q (s', ·, ·)) = max_a q (s', a)`, and the iteration is tabular
  Q-learning on `toMDP G` (4.2), with the limit of MarkovDecisionProcesses 6.3.
- One state and one action each, `rew = c` and `α t = 1/(t + 1)`: `q` is deterministic and
  tends to `c / (1 − γ)`.
- `γ = 0` and `rew t = reward`: `q t (s, ab)` is a weighted average of `reward s ab` and
  `q 0 (s, ab)` tending to `reward s ab`.
- `max_a min_b q (s', a, b)` in place of `Val` converges to a different limit: on one state with
  matching pennies and `γ = 1/2`, the pure maximin is `−1` while the value is `0`, so the fixed
  point of the pure-strategy operator is `−1 / (1 − γ) = −2` at the state, not `0`.

*Needs:* 2.1, 2.2; MarkovDecisionProcesses 6.2 (`IsAsyncSA`, `weightedMaxNorm`,
`ae_tendsto_asyncSA`).

### Examples

Matching pennies with one state: payoff `1` when the two actions agree and `−1` otherwise. The
matrix game `[[1 + γv, −1 + γv], [−1 + γv, 1 + γv]]` has the value `γv`, so `v⋆ = 0` for every
`γ < 1`, and the limit of minimax Q-learning in 5.1 is the payoff matrix itself,
`Q⋆ = [[1, −1], [−1, 1]]`.

### Dependencies

Layer 5 uses Layer 2 and MarkovDecisionProcesses 6.2.

## Layer 6: the Big Match

### 6.1 Blackwell and Ferguson's strategy

Define the Big Match `bigMatch : StochasticGame (Fin 3) Bool Bool`. State `0` is non-absorbing,
state `1` is absorbing with payoff `1` and state `2` is absorbing with payoff `0`. Player 1's
`true` is Renault's `T` and `false` his `B`; player 2's `true` is `L` and `false` is `R`. At
state `0` the payoff is `1` when the two actions are equal and `0` otherwise; `(T, L)` moves to
state `1`, `(T, R)` to state `2`, and `(B, ·)` stays at `0` (Renault 2019, §1.4.1, p. 9).
Define `coin p`, the law on `Bool` giving `true` the probability `p ∈ [0, 1]`, and
`rightMinusLeft h`, the number of `R` minus the number of `L` among player 2's actions in a
history `h`. Define `bigMatchStrategy M` for `M : ℕ`: at time `0` it plays `T` with probability
`1/(M + 1)²`; at time `n + 1` it plays `T` with probability `1/(m + M + 1)²`, where
`m = rightMinusLeft h` over the history `h` up to time `n`; that these numbers lie in `[0, 1]`
is `inv_sq_intCast_mem_Icc`, proved in `Suggested.lean`. (At `m + M + 1 = 0` the formula gives
`0`, by `0⁻¹ = 0`; this happens with probability `0` while the play is at state `0`, because at
`m = −M` the strategy plays `T` surely.) Prove (`bigMatch_guarantees`), from state `0`:

- for every `M`, every `T ≥ 1` and every strategy `τ` of player 2,
  `M/(2(M + 1)) − M/(2T) ≤ finiteReturn bigMatch 1 T 0 (jointPolicy (bigMatchStrategy M) τ) 0 / T`;
- for every `T` and every strategy `σ` of player 1, the stationary strategy `coin (1/2)` of
  player 2 gives `finiteReturn bigMatch 1 T 0 (jointPolicy σ (ofStationary (fun _ ↦ coin (1/2)))) 0
  = T / 2`.

So, for every `ε > 0`, one strategy of player 1 guarantees an average payoff of at least
`1/2 − ε` in all `T`-stage games with `T` large enough, and one strategy of player 2 holds every
`T`-stage average to `1/2`. These are the two inequalities from which Renault concludes that the
Big Match has a uniform value; the uniform value is not defined in this roadmap. (Renault 2019,
Proposition 1.8, inequality (1) and Lemma 1.9, with their proofs, p. 9–10, and the sentence before
Proposition 1.8 for player 2; attributed there to Blackwell and Ferguson 1968; proved here.)

Route. First claim. Let `t⋆` be the first time `< T` at which player 1 plays `T` (or `T` if
there is none), and use Renault's fictitious payoff: `X_n = 1/2` for `n < t⋆`, and for
`n ≥ t⋆`, `X_n = 1` if player 2 played `L` at `t⋆` and `0` otherwise.

- While the play is at state `0`, `m_n ≥ −M` almost surely: at `m = −M` the probability of `T`
  is `1`, and `m` changes by `±1` per stage.
- Counting stages, the total payoff over the `T` stages is `R_{t⋆} + (T − t⋆)·[L at t⋆]`, where
  `R_{t⋆}` is the number of `R` before `t⋆`. Since `R_{t⋆} = (m_{t⋆} + t⋆)/2 ≥ (t⋆ − M)/2`, it is
  at least `Σ_{n<T} X_n − M/2`.
- Lemma 1.9: for each `n < T`, `E X_n ≥ f(M)` with `f(K) = K/(2(K + 1))`. In conditional form:
  given the history up to time `k ≤ n` with the play at state `0` and `K = m_k + M`, the
  conditional mean of `X_n` is at least `f(K)`, by backward induction on `k`. At `k = n`, with
  `p = 1/(K + 1)²` and `ℓ` the conditional probability of `L`, the mean is
  `p ℓ + (1 − p)/2 ≥ (1 − p)/2 = K(K + 2)/(2(K + 1)²) ≥ f(K)`. For `k < n`: after `L` the mean is
  `p + (1 − p) f(K − 1) = f(K)`, after `R` it is `(1 − p) f(K + 1) = f(K)` (exact identities for
  `K ≥ 1`; at `K = 0`, `p = 1`, the mean is `1` after `L` and `0 = f(0)` after `R`), so any
  mixture of `L` and `R` gives at least `f(K)`. Once absorbed, `X_n` is
  determined.
- Summing, the expected total is at least `T f(M) − M/2`; divide by `T`.

The conditional laws are read off the trajectory law as in 3.1. Second claim: from state `0`,
the expected stage payoff is `1/2` whatever player 1 plays, and from state `0` the action `T`
moves to states `1` and `2` with probability `1/2` each. So
`u(0, r) = r/2`, `u(1, r) = r`, `u(2, r) = 0` satisfy the one-step equations for every action of
player 1, and the residual decomposition used in 3.1 gives `T/2`.

**Checks.**

- The discounted Big Match: the stationary strategies playing `T` with probability
  `(1 − γ)/(2 − γ)` at state `0`, and `L`, `R` with probability `1/2` each, are optimal in the
  auxiliary game at state `0` of the Check below, both rows and both columns giving `1/(2(1 − γ))`.
- `M = 0`: the bound is `0`, and `bigMatchStrategy 0` plays `T` at time `0` with probability `1`.
- `T = 1`: the bound is `M/(2(M + 1)) − M/2 = −M²/(2(M + 1))`, which is `0` only for `M = 0`;
  `M = 2`, `T = 4` gives `1/3 − 1/4 = 1/12`.
- The discounted values are `1/(2(1 − γ))` at state `0` for every `γ < 1`, Renault's
  `v_λ = 1/2`: with `v⋆(1) = 1/(1 − γ)` and `v⋆(2) = 0`, the auxiliary matrix at state `0` is
  `[[1/(1 − γ), 0], [γ v⋆(0), 1 + γ v⋆(0)]]`, and its value is `v⋆(0)` exactly when
  `v⋆(0) = 1/(2(1 − γ))`.
- No stationary strategy of player 1 works for all horizons: the stationary strategy playing `T`
  with probability `p > 0` at state `0` is answered by player 2's `R` forever, whose total payoff
  over `T` stages tends to `(1 − p)/p` and does not grow with `T`; with `p = 0`, `L` forever gives
  `0`.

*Needs:* 1.1; Tau Ceti `TauCeti.MDP.finiteReturn_eq_add_sum_integral`,
`TauCeti.HistoryPolicy.trajLaw_map_eval_zero`,
`TauCeti.HistoryPolicy.trajLaw_map_history_state_action_succ`; Mathlib
`Measure.integral_compProd`, `Kernel.prod_apply`, `PMF.ofFintype`.

### Examples

The worst fixed sequence of player 2 against `bigMatchStrategy 2`, computed exactly over all
`2^T` sequences: the least expected total payoff is `1/9` at `T = 1` (sequence `L`), `4/9` at
`T = 2` (`LL`), `10/9` at `T = 4` (`LLRL`) and `28/9` at `T = 10` (`LLRLLLLLLL`). The bound
`T f(2) − 1 = T/3 − 1` of 6.1 gives `−2/3`, `−1/3`, `1/3` and `7/3`.

### Dependencies

Layer 6 uses Layer 1 and Tau Ceti's residual decomposition and trajectory laws.

## Scope and ownership

This roadmap owns two-player zero-sum stochastic games with finitely many states and actions as
`TauCeti.MDP S (A × B)`, behavioural strategies over joint histories, the value of a matrix game
as a definition, the Shapley operator, the values of the
finite-horizon and discounted games over behavioural strategies, turn-based games, the
map from a game with one action for player 2 to a Markov decision process, minimax Q-learning and
the Big Match.

Already in the libraries, and not restated. Tau Ceti's Markov decision processes give the game,
its payoffs and the one-player operator: `TauCeti.MDP`, `TauCeti.MDP.expect`,
`TauCeti.MDP.expect_mono` and `TauCeti.MDP.expect_add_const`
(`TauCeti/Probability/MDP/Basic.lean`); `TauCeti.BoundedFn`
(`TauCeti/Analysis/Normed/Lp/Infty.lean`); `TauCeti.HistoryPolicy`
(`TauCeti/Probability/MDP/HistoryPolicy.lean`); `TauCeti.HistoryPolicy.trajLaw` and its marginals
(`TauCeti/Probability/MDP/Trajectory.lean`); `TauCeti.MDP.transKernel`,
`TauCeti.MDP.expectedReturn`, `TauCeti.MDP.finiteReturn` and the tail bound
`TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le` (`TauCeti/Probability/MDP/Return.lean`),
used in 3.2; the residual decomposition `TauCeti.MDP.finiteReturn_eq_add_sum_integral`
(`TauCeti/Probability/MDP/FiniteHorizon.lean`), used in 3.1 and 6.1; `TauCeti.MDP.bellman`,
`TauCeti.MDP.optimalValue` and `TauCeti.MDP.tendsto_iterate_bellman`
(`TauCeti/Probability/MDP/Bellman.lean`), used in 4.2. Mixed strategies are the points of
`TauCeti.simplex` (`TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.lean`). The one-player
cases of 3.1 and 3.2 are Tau Ceti's backward induction `TauCeti.MDP.isGreatest_finiteReturn`
(`TauCeti/Probability/MDP/FiniteHorizon.lean`) and `TauCeti.MDP.isGreatest_expectedReturn`
(`TauCeti/Probability/MDP/Evaluation.lean`). The two statements of 4.2, which say how a game with
one action for player 2 meets these objects, are a consequence of Tau Ceti and not a target. The
order properties of the Shapley operator (2.1) and its contraction, fixed point and bound (2.2)
are consequences of Tau Ceti and Mathlib (`TauCeti.MDP.expect_mono`,
`TauCeti.MDP.expect_add_const`, `ContractingWith.tendsto_iterate_fixedPoint`) and not targets;
`Suggested.lean` proves 2.1, 2.2 and 4.2.

Taken from other roadmaps on main, and not restated:

- RegretMinimizationAndEquilibria (by the author of this roadmap): `Matrix.payoff` (copied). Von
  Neumann's theorem, which it states in 2.1, is taken here from Mathlib's
  `Sion.exists_isSaddlePointOn` in 3.2. The number
  `matrixValue M` is the common value of its `Matrix.iSup_iInf_payoff_eq`; the monotonicity and
  non-expansion of that number in the entries are not stated there and are proved in
  `Suggested.lean` as part of 2.1.
- MarkovDecisionProcesses (by the author of this roadmap): asynchronous stochastic approximation
  6.2, used in 5.1. Its scope places stochastic games outside it.

Neighbouring roadmaps, not used by any route here. ExtensiveFormGames treats finite game trees
with chance moves, and Zermelo–Kuhn's pure subgame-perfect equilibria of finite games of perfect
information; a turn-based game here is an infinite-horizon game on a finite state graph with
discounted payoffs, and its pure stationary strategies are not tree strategies. Its multi-stage
games with observed actions have no state and no transition law. OmegaAutomataAndParityGames
proves positional determinacy of parity games, turn-based games with deterministic moves and
winning conditions instead of discounted payoffs. RepeatedGamesAndBargaining treats repeated
games, which are stochastic games with one state, with discounted payoffs for several players
and folk theorems; a zero-sum repeated game is the one-state case of 3.2 here.

**Prior formalization.** E. Gershuni's Lean library
[GameTheory](https://github.com/elazarg/GameTheory) (Apache-2.0; read at commit 8aab006) has
finite matrix games and an opt-in layer of stochastic games with PMF transitions on any state type.

- `GameTheory/Analysis/MatrixValue.lean`, with its own `MatrixGame.value` on `PMF` strategies:
  `value_le_of_entrywise_le` (`A ≤ B + δ` entrywise gives `value A ≤ value B + δ`), `value_const`
  and `abs_value_sub_le_of_entrywise_abs_le`. These are the facts (a)–(c) of the proof of 2.1.
- `GameTheory/Analysis/Stochastic/Discounted.lean`, for the normalized operator
  `v ↦ value ((1 − β) g + β E v)` on bounded functions over any state type with bounded stage
  payoff: `lipschitzWith_boundedShapleyOperator` (the Lipschitz bound of 2.1 in that
  normalization), `contractingWith_boundedShapleyOperator` and `existsUnique_shapleyValue` (the
  contraction and the unique bounded fixed point of 2.2 in that normalization), and
  `stationarySaddleProfile_isSaddlePoint`, optimal strategies of each auxiliary game at the fixed
  point.

The documentation of `Discounted.lean` states that it introduces no law of infinite plays and claims
no optimality against strategies depending on infinite histories. It has no statement of 3.1, 3.2,
4.1, 4.2, 5.1 or 6.1. Its general-sum stationary equilibria (`Fink.lean`) are outside this roadmap.
The Lean development `facebookresearch/atlas-lean` (read at commit f99a5a5dc) has finite minimax and
expectimax trees (`CSLibExt/Algorithms/Lean/GameTree/Expectimax.lean`, `expectimax_unfoldTree`: the
expectimax value of the depth-`k` unfolding of a finite MDP is its `k`-step value) and alpha-beta
pruning with the Knuth–Moore leaf counts (`CSLibExt/Algorithms/Lean/GameTree/KnuthMoore.lean`); it
has no stochastic games. Zhang's
[rl-theory-in-lean](https://github.com/ShangtongZhang/rl-theory-in-lean) (read at commit fec0b5d)
proves almost sure convergence of Q-learning for finite Markov decision processes with i.i.d. or
Markovian samples (`RLTheory/Algorithm/QLearning.lean`, `ae_tendsto_of_QLearning_iid`,
`ae_tendsto_of_QLearning_markov`); it has no games. Mathlib and the pinned Tau Ceti have no
stochastic games, Shapley operators or matrix-game values as definitions.

Not treated here: uncountable state spaces and infinite action sets; the limit of the values
as `γ → 1` and as `N → ∞`, the Bewley–Kohlberg expansion (Renault 2019, Theorem 1.5) and the
Mertens–Neyman uniform value (Theorem 1.10); Blackwell optimality for one player (Theorem 1.4),
which belongs with Markov decision processes; general-sum stochastic games and stationary
equilibria; games with incomplete information or imperfect monitoring; the double-estimator bias
of maximum-based targets, which concerns estimators in Markov decision processes; search
algorithms of every kind (alpha-beta pruning, Monte Carlo tree search), which are not theorems
about games.

## Exact supplier contracts

### From Mathlib

- `ContractingWith`, `ContractingWith.tendsto_iterate_fixedPoint` (for `f` contracting on a
  complete nonempty metric space, `f^[n] x → fixedPoint f`) and `ContractingWith.fixedPoint_unique'`
  (two fixed points of a contraction are equal), `ContractingWith.fixedPoint_isFixedPt`,
  `Mathlib/Topology/MetricSpace/Contracting.lean`;
  `LipschitzWith.of_dist_le_mul`, `Mathlib/Topology/MetricSpace/Lipschitz.lean`.
- `ciSup_mono` (for `BddAbove (range g)` and `f ≤ g`, `iSup f ≤ iSup g`) and `ciInf_mono`,
  `Mathlib/Order/ConditionallyCompleteLattice/Indexed.lean`; `ciSup_add` and `ciInf_add` (adding
  a constant commutes with a bounded supremum or infimum over a nonempty index type).
- `MeasureTheory.norm_integral_le_of_norm_le_const` (a function bounded by `C` has integral of
  norm at most `C` times the mass) and `pi_norm_le_iff_of_nonneg` (for `0 ≤ r`, `‖f‖ ≤ r` iff
  `‖f i‖ ≤ r` for all `i`).
- `Kernel.prod` and `Kernel.prod_apply` (for s-finite kernels, `(κ ×ₖ η) a = (κ a).prod (η a)`),
  `Mathlib/Probability/Kernel/Composition/Prod.lean`; `Measure.integral_compProd` (for `f`
  integrable for `μ ⊗ₘ κ`, `∫ f ∂(μ ⊗ₘ κ) = ∫ a, ∫ b, f (a, b) ∂κ a ∂μ`).
- `Sion.exists_isSaddlePointOn`, `Mathlib/Topology/Sion.lean`: for nonempty convex compact sets
  `X`, `Y` in real topological vector spaces and `f : E → F → ℝ` lower semicontinuous and
  quasiconvex in `x ∈ X`, upper semicontinuous and quasiconcave in `y ∈ Y`, there are `a ∈ X`,
  `b ∈ Y` with `f a y ≤ f x b` for all `x ∈ X`, `y ∈ Y`.
- `PMF.ofFintype` and `PMF.integral_eq_sum` (on a finite type with measurable singletons,
  `∫ f ∂p.toMeasure = Σ_a (p a).toReal • f a`); `lp.uniformContinuous_coe` (the coercion of
  `lp` to functions is uniformly continuous).

### From Tau Ceti

- `Kernel.ofPMF` (`TauCeti/Probability/Kernel/PMF.lean`): for `p : α → PMF β` on a countable `α`
  with measurable singletons, the kernel whose row at `a` is `p a`, with
  `IsMarkovKernel (Kernel.ofPMF p)`.
- `TauCeti.simplex`, `TauCeti.mem_simplex_iff` (a vector is in the simplex exactly when its
  coordinates are nonnegative and sum to `1`), `TauCeti.single_mem_simplex`,
  `TauCeti.convex_simplex` and `TauCeti.isCompact_simplex` (over a finite type)
  (`TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.lean`).
- `TauCeti.MDP`, `TauCeti.MDP.rewardBound_nonneg` (on nonempty types `0 ≤ R`),
  `TauCeti.MDP.expect`, `TauCeti.MDP.expect_mono` and
  `TauCeti.MDP.expect_add_const` (for integrable values, the expected next value is monotone and
  `expect (v + c) = expect v + c`) (`TauCeti/Probability/MDP/Basic.lean`); `TauCeti.BoundedFn`
  (`TauCeti/Analysis/Normed/Lp/Infty.lean`).
- `TauCeti.HistoryPolicy` (`TauCeti/Probability/MDP/HistoryPolicy.lean`);
  `TauCeti.HistoryPolicy.trajLaw`, `TauCeti.HistoryPolicy.trajLaw_map_eval_zero` (the pair at time
  `0` has law `dirac s ⊗ₘ first`) and `TauCeti.HistoryPolicy.trajLaw_map_history_state_action_succ`
  (given the history up to time `n` and the state at time `n + 1`, the action at time `n + 1` has
  law `next n`) (`TauCeti/Probability/MDP/Trajectory.lean`).
- `TauCeti.MDP.transKernel`, `TauCeti.MDP.expectedReturn`, `TauCeti.MDP.finiteReturn` and
  `TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le` (for `γ < 1`,
  `|expectedReturn M γ π s − finiteReturn M γ N 0 π s| ≤ γ^N R/(1 − γ)`)
  (`TauCeti/Probability/MDP/Return.lean`).
- `TauCeti.MDP.finiteReturn_eq_add_sum_integral` (for every policy `π` and bounded `v n`,
  `finiteReturn M γ N (v N) π s = v 0 s + Σ_{n<N} γ^n ∫ (reward + γ expect (v (n + 1)) − v n)`
  at the pair visited at time `n`) (`TauCeti/Probability/MDP/FiniteHorizon.lean`).
- `TauCeti.MDP.bellman`, `TauCeti.MDP.bellman_apply` (`bellman M γ v s = ⨆ a, reward s a +
  γ expect v s a`), `TauCeti.MDP.optimalValue` and `TauCeti.MDP.tendsto_iterate_bellman` (for
  `γ < 1` the iterates of `bellman` converge to `optimalValue`)
  (`TauCeti/Probability/MDP/Bellman.lean`).

### From TauCetiRoadmap.RegretMinimizationAndEquilibria

- `Matrix.payoff` (2.1), copied; the copy is declared in this roadmap's namespace, so the two
  Lean files share no declaration name.

### From TauCetiRoadmap.MarkovDecisionProcesses

- `IsAsyncSA`, `weightedMaxNorm` and `ae_tendsto_asyncSA` (6.2): for `β < 1`, `ξ > 0` and `F`
  with `‖F x − x⋆‖_ξ ≤ β ‖x − x⋆‖_ξ` for all `x`, an asynchronous stochastic-approximation
  iteration for `F` converges to `x⋆` almost surely.

## References

- J. Renault, *A tutorial on zero-sum stochastic games*, arXiv:1905.06577v1 (2019).
- Cs. Szepesvári and M. L. Littman, *Generalized Markov decision processes:
  dynamic-programming and reinforcement-learning algorithms*, Technical Report CS-96-11, Brown
  University, 1996.
- L. S. Shapley, *Stochastic games*, Proc. Natl. Acad. Sci. USA **39** (1953), 1095–1100.
- D. Blackwell and T. S. Ferguson, *The big match*, Ann. Math. Statist. **39** (1968), 159–163.
- D. Gillette, *Stochastic games with zero stop probabilities*, in *Contributions to the Theory of
  Games III*, Ann. of Math. Stud. **39**, Princeton University Press, 1957, 179–187.
- A. Condon, *The complexity of stochastic games*, Inform. and Comput. **96** (1992), 203–224.
- M. L. Littman, *Markov games as a framework for multi-agent reinforcement learning*, in
  *Proceedings of the Eleventh International Conference on Machine Learning*, 1994.
