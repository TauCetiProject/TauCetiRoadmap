<!--tauceti-status:v1 {"roadmap":"RegretMinimizationAndEquilibria","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Blackwell approachability (1.5): the halfspace step, the D/√T rate and the converse","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Nash equilibria and their existence (3.1), convexity/compactness of equilibrium sets and the product characterization (3.2), Blum–Mansour (3.4)","state":"partial"},{"id":"Layer 4","remaining":"pure strategies as extreme points of the polytope (4.1), laminar decomposition (4.2), CFR (4.3), sequence-form zero-sum games and Kuhn poker (4.4)","state":"partial"}],"readme_sha":"f53a4d5f611941c824692e4c2547991a727c60cb77e59933b8efb4c8ba54ecd4","roadmap":"RegretMinimizationAndEquilibria","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: RegretMinimizationAndEquilibria

This file documents the status of the RegretMinimizationAndEquilibria roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: von Neumann's minimax theorem and the duality-gap bound for no-regret self-play. In Layer 1, only Blackwell approachability is missing. Layer 3 has its two no-regret convergence theorems but not Nash existence or the Blum–Mansour reduction. Layer 4 has not gone past the sequence-form polytope.

### Named results

- **Von Neumann's minimax theorem** — every matrix game has a mixed saddle point ([`Matrix.exists_saddle_point`](https://taucetiproject.org/docs/TauCeti/GameTheory/MatrixGame.html#Matrix.exists_saddle_point)), equivalently a mixed Nash equilibrium for the maximizing row player ([`Matrix.exists_mixedNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/MatrixGame.html#Matrix.exists_mixedNash)), and maximin equals minimax over the simplices ([`Matrix.iSup_iInf_payoff_eq`](https://taucetiproject.org/docs/TauCeti/GameTheory/MatrixGame.html#Matrix.iSup_iInf_payoff_eq)).
- **The duality gap of no-regret play** — if the two players' regrets are at most `R₁` and `R₂` over `T` rounds, the averaged strategies have duality gap at most `(R₁ + R₂)/T`, and so form an approximate equilibrium ([`Matrix.payoff_sub_payoff_le_of_regret_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/MatrixGame/SelfPlay.html#Matrix.payoff_sub_payoff_le_of_regret_le)). A version for regret matching or regret matching+ playing itself is [also proved](https://taucetiproject.org/docs/TauCeti/GameTheory/MatrixGame/SelfPlay.html#TauCeti.payoff_sub_payoff_selfPlay_le_of_regretMatching).
- **No-regret dynamics converge to correlated equilibria** — if each player's external regret is at most `R i`, the empirical distribution of play is a coarse correlated equilibrium with tolerances `R i / T` ([`isCoarseCorrelatedEq_of_regret`](https://taucetiproject.org/docs/TauCeti/GameTheory/CorrelatedEquilibrium.html#TauCeti.isCoarseCorrelatedEq_of_regret)). Bounded swap regret gives a correlated equilibrium in the same way ([`isCorrelatedEq_of_swapRegret`](https://taucetiproject.org/docs/TauCeti/GameTheory/CorrelatedEquilibrium.html#TauCeti.isCorrelatedEq_of_swapRegret)).
- **The Hedge regret bound** — with the learning rate tuned to `T`, `n` and `Δ`, Hedge's external regret is at most `Δ √(T log n / 2)` ([`regret_hedge_le_sqrt`](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le_sqrt)). For an arbitrary rate the bound is `log n / η + η Δ² T / 8` ([`regret_hedge_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le)).
- **The regret-matching bounds** — regret matching has regret at most `Δ √(n T)` ([`regret_regretMatchingStrategy_regretMatchingRegret_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching/Basic.html#TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le)), and so does regret matching+, whose clipped state bounds the true regret ([`regret_regretMatchingStrategy_regretMatchingPlusState_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching/Plus.html#TauCeti.regret_regretMatchingStrategy_regretMatchingPlusState_le)).

### Notable definitions and infrastructure

- **Regret and swap regret** ([`swapRegret`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.swapRegret)) over the roadmap's [`simplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.simplex), for deterministic online algorithms. External regret is bounded by [swap regret](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.regret_le_swapRegret). Hedge, regret matching and regret matching+ are all online algorithms in this sense, so any of them can be plugged into the self-play and equilibrium theorems.
- **Deviation payoffs and the empirical distribution** ([`empiricalDistribution`](https://taucetiproject.org/docs/TauCeti/GameTheory/CorrelatedEquilibrium.html#TauCeti.empiricalDistribution)) turn an `N`-player game into one payoff sequence per player. This is what lets the Layer 1 regret bounds speak about equilibria, and the Blum–Mansour reduction will need it too.
- **The sequence-form polytope** ([`sequenceFormPolytope`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.sequenceFormPolytope)) is nonempty, compact and convex. Its points are exactly the sequence forms of behavioral strategies, which is [Kuhn's theorem in sequence form](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.mem_sequenceFormPolytope_iff). Linear utilities over it are maximized by the [best-response recursion](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.isGreatest_linear_bestResponse), at a pure strategy.

### Roadmap coverage

**Layer 2** is done. Both parts of 2.1 and 2.2 are proved, and so are the matching-pennies, `[[2, 0], [0, 1]]` and one-column checks; the rock-paper-scissors example has no counterpart in the tree. **Layer 1** is partial: 1.1–1.4 are done and 1.5 (Blackwell approachability) is untouched. **Layer 3** is partial:
- 3.3 is done.
- 3.2 has both definitions and the implication from correlated to coarse correlated. It lacks convexity, compactness and nonemptiness of the equilibrium sets, and the characterization of Nash equilibria by product distributions.
- 3.1 has only `expectedUtility` and its value at pure profiles. There is no `IsNash`, no pure-deviation test and no existence theorem.
- 3.4 is untouched.

**Layer 4** is partial: 4.1 is done except for the description of the polytope as the convex hull of the pure strategies, which are its extreme points; 4.2–4.4 are untouched.

## The frontier

- **Mixed Nash existence (3.1)**: define `IsNash`, prove the pure-deviation criterion and support equalization, then apply Nash's map. The Brouwer supplier is in place ([`brouwerFixedPoint_compactConvex_continuousOn`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.html#TauCeti.brouwerFixedPoint_compactConvex_continuousOn)), and so is `expectedUtility`.
- **Finishing 3.2**: convexity and compactness of the correlated and coarse correlated equilibrium sets, their nonemptiness for `ε ≥ 0`, and the theorem that a product distribution is a correlated equilibrium exactly when its profile is Nash. The last of these waits on 3.1.
- **The laminar regret decomposition and CFR (4.2, 4.3)**: counterfactual values, local regrets, and the identity that writes sequence-form regret as a weighted sum of local regrets. Regret matching+ is ready to serve as the local minimizer.
- **The Blum–Mansour reduction (3.4)**: existence of a stationary distribution for an arbitrary row-stochastic matrix, the swap-regret bound `swapRegret_le_sum_regret`, and the `Δ n √T` bound with regret-matching copies. None of these is in the tree.
- **Blackwell approachability (1.5)**: the halfspace step via Sion's theorem, the `D/√T` rate, and the converse for sets that are not response-satisfiable.
