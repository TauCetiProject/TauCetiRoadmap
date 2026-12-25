<!--tauceti-status:v1 {"roadmap":"ApproximateNashEquilibria","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: 0-approximate equilibria are the IsNash equilibria of the two-player finite game; 1.3: approximate equilibria lie near exact ones","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 second item: a k-uniform well-supported equilibrium in every nonempty game, via exists_isNash and 1.2","state":"partial"}],"readme_sha":"5a02b57104ce3692d7ac3976b22f19027af0d7952547f0376ac5d20bf6bd1234","roadmap":"ApproximateNashEquilibria","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: ApproximateNashEquilibria

This file documents the status of the ApproximateNashEquilibria roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's two constructions are proved for games with payoffs in `[0, 1]`, and so are the sampling theorem and the logarithmic-support equilibria that refine a given exact equilibrium. What remains is the bridge to exact Nash equilibria of the finite game (1.2), closeness of approximate to exact equilibria (1.3), and the unconditional form of 3.2 that depends on them.

### Named results

- **The Lipton-Markakis-Mehta theorem, relative to an exact equilibrium** — take a game with payoffs in `[0, 1]`, an exact equilibrium, `ε > 0` and `2 log (2 max(m, n)) < kε²`. Then there is a `k`-uniform `ε`-well-supported equilibrium inside its supports, with both payoffs within `ε/2` ([`Matrix.exists_isKUniform_near_isApproxNash_zero`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Sampling.html#Matrix.exists_isKUniform_near_isApproxNash_zero)).
- **The sampling theorem of Althöfer and Lipton-Young** — for finitely many `[0, 1]`-valued functions and `log |J| < 2kε²`, some `k`-uniform strategy inside the support of a mixed strategy loses at most `ε` against it on all of them ([`TauCeti.exists_isKUniform_ge`](https://taucetiproject.org/docs/TauCeti/GameTheory/KUniform.html#TauCeti.exists_isKUniform_ge)).
- **The Daskalakis-Mehta-Papadimitriou `1/2`-approximate equilibrium** — take a row, a best-responding column and a best-responding row, and mix the two rows evenly against the column ([`Matrix.isApproxNash_half`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_half)).
- **From approximate to well-supported equilibria** — every `ε²/8`-approximate equilibrium of a rectangular game yields an `ε`-well-supported one inside its supports, with a tolerance independent of the size of the game ([`Matrix.exists_isWellSupportedNash_of_isApproxNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.exists_isWellSupportedNash_of_isApproxNash)).
- **Pure deviations suffice** — a pair is `ε`-approximate exactly when no single row or column gains its player more than `ε` ([`Matrix.isApproxNash_iff_forall_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_iff_forall_le)).

### Notable definitions and infrastructure

- **Approximate and well-supported equilibria** ([`Matrix.IsApproxNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.IsApproxNash), [`Matrix.IsWellSupportedNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.IsWellSupportedNash)) — every later statement is phrased in these two notions. Well-supported implies approximate with no assumption on the payoffs, and the two agree at tolerance zero.
- **`k`-uniform strategies** ([`TauCeti.IsKUniform`](https://taucetiproject.org/docs/TauCeti/GameTheory/KUniform.html#TauCeti.IsKUniform)) — uniform distributions on multisets of `k` actions. These are the small-support strategies that Layer 3 produces.
- **Finite Hoeffding inequality** ([`TauCeti.Probability.measureReal_pi_sum_sub_integral_ge_le_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGaussian/FiniteHoeffding.html#TauCeti.Probability.measureReal_pi_sum_sub_integral_ge_le_exp)) — the tail bound for the coordinates of a finite product of probability measures. Together with the passage from simplex points to [probability mass functions](https://taucetiproject.org/docs/TauCeti/Probability/ProbabilityMassFunction/StdSimplex.html#Convexity.StdSimplex.toPMF), it drives the sampling argument.

### Roadmap coverage

Layer 2 is done: 2.1 and 2.2 are proved as stated. Layer 1 is partial. All of 1.1 is proved, but 1.2 and 1.3 are not. The tree has no encoding of the bimatrix game as a two-player finite game (`biUtility`, `biProfile`) and no copy of `IsNash` or `expectedUtility` for it. Nor does it have a theorem that approximate equilibria lie near exact ones. Layer 3 is partial. `IsKUniform` and the sampling theorem 3.1 are proved, and so is the first item of 3.2. The second item, a `k`-uniform well-supported equilibrium in every nonempty game, is missing.

## The frontier

- **Exact equilibria as Nash equilibria (1.2).** Copy `expectedUtility` and `IsNash` from RegretMinimizationAndEquilibria, encode the game over the players `Bool`, and prove that `0`-approximate equilibria are exactly its Nash equilibria. The proof reindexes a finite sum.
- **Unconditional logarithmic-support equilibria (3.2, second item).** Only the existence of an exact equilibrium is missing: the refinement step is proved. The route goes through RegretMinimizationAndEquilibria's `exists_isNash` and 1.2. The search found no game-theoretic `IsNash` or `exists_isNash` in the tree.
- **Approximate equilibria are near exact ones (1.3).** This is a compactness argument on the product of simplices, using the pure-deviation characterisation that is already proved. The `δ` depends on the game.
