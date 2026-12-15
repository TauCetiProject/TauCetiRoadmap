<!--tauceti-status:v1 {"roadmap":"RegretMinimizationAndEquilibria","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Blackwell approachability (1.5): the halfspace step, the D/√T rate and the converse","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"pure strategies as extreme points of the polytope (4.1), laminar decomposition (4.2), CFR (4.3), sequence-form zero-sum games and Kuhn poker (4.4)","state":"partial"}],"readme_sha":"f53a4d5f611941c824692e4c2547991a727c60cb77e59933b8efb4c8ba54ecd4","roadmap":"RegretMinimizationAndEquilibria","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: RegretMinimizationAndEquilibria

This file documents the status of the RegretMinimizationAndEquilibria roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's regret bounds for Hedge, regret matching and regret matching+ are all proved, so Blackwell approachability is all that Layer 1 still lacks. In Layer 4, the sequence-form polytope, Kuhn's theorem in sequence form and best responses are in place, but nothing beyond 4.1 has landed. Matrix games (Layer 2) and equilibria of finite games (Layer 3) have not begun.

### Named results

- **The Hedge regret bound**: with the learning rate tuned to the horizon `T`, the number of actions `n` and the range `Δ`, Hedge's external regret is at most `Δ √(T log n / 2)` ([`regret_hedge_le_sqrt`](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le_sqrt)). For an arbitrary rate `η > 0` the bound is `log n / η + η Δ² T / 8` ([`regret_hedge_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le)).
- **The regret-matching bound**: regret matching has regret at most `Δ √(n T)` against every action, and at most `√(n Σ_t Δ_t²)` when the ranges vary with time ([`regret_regretMatchingStrategy_regretMatchingRegret_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching/Basic.html#TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le)).
- **The regret-matching+ bound**: the variant that clips its cumulative regrets at zero after every round satisfies the same `Δ √(n T)` bound ([`regret_regretMatchingStrategy_regretMatchingPlusState_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Matching/Plus.html#TauCeti.regret_regretMatchingStrategy_regretMatchingPlusState_le)), because the clipped state bounds the true regret.
- **Kuhn's theorem in sequence form**: the points of the sequence-form polytope of a decision process are exactly the sequence forms of behavioral strategies ([`mem_sequenceFormPolytope_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.mem_sequenceFormPolytope_iff)).
- **Best response in sequence form**: the leaves-up best-value recursion computes the maximum of a linear utility over the polytope, and a pure strategy attains it ([`isGreatest_linear_bestResponse`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.isGreatest_linear_bestResponse)).

### Notable definitions and infrastructure

- **Regret and swap regret** ([`swapRegret`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.swapRegret)) over the roadmap's [`simplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.simplex), for payoff sequences of range `Δ` and deterministic online algorithms, with external regret bounded by [swap regret](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.regret_le_swapRegret). Every later bound is stated in this protocol, and so are the equilibrium results Layer 3 will need.
- **The square-root reduction** ([`regret_le_sqrt_of_sum_sq_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Regret/Basic.html#TauCeti.regret_le_sqrt_of_sum_sq_le)) turns a score that dominates the regret and has controlled squared norm into a `√(n Σ_t Δ_t²)` regret bound. Regret matching and regret matching+ both get their bounds from it, and CFR's local regret minimizers can too.
- **The sequence-form polytope** ([`sequenceFormPolytope`](https://taucetiproject.org/docs/TauCeti/GameTheory/SequenceForm.html#TauCeti.sequenceFormPolytope)) is proved nonempty, compact and convex. These are the hypotheses Sion's theorem needs for the zero-sum games of 4.4, and the polytope is the comparator set for CFR.

### Roadmap coverage

**Layer 1** is partial. 1.1–1.4 (regret and swap regret, Hedge with both its general and its tuned bound, regret matching, regret matching+) are done. 1.5 (Blackwell approachability, the halfspace step and the converse) is untouched: the tree index has no response-satisfiability or approachability statement. **Layer 4** is partial. 4.1 is done except for the statement that the pure strategies are the extreme points of the polytope and that the polytope is their convex hull. 4.2–4.4 (counterfactual values, CFR, zero-sum games in sequence form, Kuhn poker) are untouched. **Layers 2 and 3** are untouched: there is no matrix-game saddle point, no mixed Nash equilibrium and no correlated equilibrium notion yet.

## The frontier

- **The laminar regret decomposition (4.2)**: counterfactual values, local regrets, and the identity that writes sequence-form regret as a `y`-weighted sum of local regrets. Then CFR's bound (4.3) follows from it and the regret-matching bounds, with regret matching+ as a ready-made local minimizer.
- **The minimax theorem and no-regret self-play (2.1, 2.2)**: `Matrix.exists_saddle_point` from Sion's theorem, and the duality-gap bound `(R₁ + R₂)/T` from the regret bounds already in place.
- **Coarse and correlated equilibria from regret (3.2, 3.3)**: the two equilibrium notions, and the theorems that bounded external or swap regret makes the empirical play an approximate equilibrium.
- **Mixed Nash existence (3.1)**: the supplier Brouwer theorem the README asks for is now in the tree ([`brouwerFixedPoint_compactConvex_continuousOn`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.html#TauCeti.brouwerFixedPoint_compactConvex_continuousOn)), so what remains is `expectedUtility`, `IsNash` and Nash's map. The Blum–Mansour reduction (3.4) also needs stationary distributions of row-stochastic matrices.
- **Blackwell approachability (1.5)**: the halfspace step via Sion's theorem, the `D/√T` rate, and the converse for sets that are not response-satisfiable.
