<!--tauceti-status:v1 {"roadmap":"RegretMinimizationAndEquilibria","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"regret matching+ (1.4), Blackwell approachability and its converse (1.5), and the Hedge bound for arbitrary learning rate","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"pure strategies as extreme points of the polytope (4.1), laminar decomposition (4.2), CFR (4.3), sequence-form zero-sum games and Kuhn poker (4.4)","state":"partial"}],"readme_sha":"f53a4d5f611941c824692e4c2547991a727c60cb77e59933b8efb4c8ba54ecd4","roadmap":"RegretMinimizationAndEquilibria","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RegretMinimizationAndEquilibria

This file documents the status of the RegretMinimizationAndEquilibria roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's regret foundations, the tuned Hedge bound and regret matching's `Δ √(n T)` bound are proved. Regret matching+ and Blackwell approachability are still missing. Layer 4 has its first target nearly complete: the sequence-form polytope, Kuhn's theorem in sequence form and best responses. Nothing has landed for matrix games (Layer 2) or for equilibria of finite games (Layer 3).

### Named results

- **The Hedge regret bound** — with the learning rate tuned to the horizon `T`, the number of actions `n` and the payoff range `Δ`, Hedge has external regret at most `Δ √(T log n / 2)` against every payoff sequence of range `Δ` ([`regret_hedge_le_sqrt`](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le_sqrt)).
- **The regret-matching bound** — regret matching has regret at most `Δ √(n T)` against every action ([`regret_regretMatchingStrategy_regretMatchingRegret_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching.html#TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le)). With time-varying ranges `Δ_t` the bound becomes `√(n Σ_t Δ_t²)` ([`regret_regretMatchingStrategy_regretMatchingRegret_le_of_ranges`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching.html#TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le_of_ranges)). Both follow from the potential bound on the positive cumulative regret ([`sum_max_regretMatchingRegret_zero_sq_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching.html#TauCeti.sum_max_regretMatchingRegret_zero_sq_le)).
- **External regret is at most swap regret** — for plays in the simplex, the regret against an action is the gain from the constant swap to it ([`regret_le_swapRegret`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.regret_le_swapRegret)).
- **Kuhn's theorem in sequence form** — the points of the sequence-form polytope of a decision process are exactly the sequence forms of behavioral strategies ([`mem_sequenceFormPolytope_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.mem_sequenceFormPolytope_iff)).
- **Best response in sequence form** — the maximum of a linear utility over the polytope is given by the leaves-up best-value recursion, and a pure strategy attains it ([`isGreatest_linear_bestResponse`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.isGreatest_linear_bestResponse)).

### Notable definitions and infrastructure

- **Regret and swap regret** ([`swapRegret`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.swapRegret)), stated over the roadmap's [`simplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.simplex) for payoff sequences of range `Δ` and deterministic online algorithms. This is the protocol that every later bound, and the equilibrium results of Layer 3, are stated against.
- **The sequence-form polytope** ([`sequenceFormPolytope`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.sequenceFormPolytope)), shown nonempty, compact and convex. Those are the hypotheses Sion's theorem needs for the zero-sum games of 4.4, and the polytope is the comparator set for CFR's regret.
- **Weight normalization** ([`normalizeWeights`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.normalizeWeights)), which sends nonnegative weights with positive total into the simplex. Hedge, regret matching and the Dirichlet distribution now share it.

### Roadmap coverage

**Layer 1** is partial. 1.1 (regret, swap regret and the comparator identities, with the instantaneous-regret bound in a general form) and 1.3 (regret matching) are done. In 1.2, the tuned Hedge bound is proved, but a bound for arbitrary learning rate `η` is not established here. 1.4 (regret matching+) and 1.5 (Blackwell approachability and its converse) are untouched. **Layer 4** is partial. 4.1 is done except for the statement that the pure strategies are the extreme points of the polytope and span it as its convex hull. 4.2–4.4 (counterfactual values, CFR, zero-sum games in sequence form and Kuhn poker) are untouched. **Layers 2 and 3** are untouched.

## The frontier

- **Regret matching+ (1.4)** — the clipped cumulative-regret state and its `Δ √(n T)` bound. This reuses regret matching's potential argument and the existing [`regretMatchingStrategy`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching.html#TauCeti.regretMatchingStrategy).
- **The laminar regret decomposition (4.2)** — counterfactual values, local regrets, and the identity expressing sequence-form regret as a `y`-weighted sum of local regrets. 4.1 now supplies the needed bound `0 ≤ y (parent j) ≤ 1` on polytope points. CFR's bound (4.3) then follows from this and 1.3.
- **The minimax theorem and no-regret self-play (2.1, 2.2)** — `Matrix.exists_saddle_point` and the duality-gap bound `(R₁ + R₂)/T`, from Sion's theorem and the regret bounds already in place. The README follows the names and orientation of Mathlib PR #39393.
- **Coarse and correlated equilibria from regret (3.2, 3.3)** — the equilibrium notions and the theorems that bounded external or swap regret yields them empirically. Nash existence (3.1) needs Tau Ceti's Brouwer theorem, and the Blum–Mansour reduction (3.4) also needs stationary distributions of row-stochastic matrices.
- **Blackwell approachability (1.5)** — the halfspace step via Sion's theorem and the `D/√T` rate, with the converse for sets that are not response-satisfiable.
