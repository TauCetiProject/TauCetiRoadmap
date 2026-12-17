<!--tauceti-status:v1 {"roadmap":"ApproximateNashEquilibria","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: 0-approximate equilibria are the IsNash equilibria of the two-player finite game; 1.3: approximate equilibria lie near exact ones","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"IsKUniform, the sampling theorem 3.1, and k-uniform well-supported equilibria with logarithmic support (3.2)","state":"untouched"}],"readme_sha":"5a02b57104ce3692d7ac3976b22f19027af0d7952547f0376ac5d20bf6bd1234","roadmap":"ApproximateNashEquilibria","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: ApproximateNashEquilibria

This file documents the status of the ApproximateNashEquilibria roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both constructions of Layer 2 are proved for games with payoffs in `[0, 1]`, and so are the basic relations between approximate and well-supported equilibria (Layer 1.1). The rest of Layer 1 is still open: the link to exact Nash equilibria of the finite game, and closeness to exact equilibria. Layer 3, on equilibria with small supports, has not begun.

### Named results

- **The Daskalakis-Mehta-Papadimitriou `1/2`-approximate equilibrium.** Take any row, a column that best-responds to it and a row that best-responds to that column. Mixing the two rows evenly against the column gives a `1/2`-approximate equilibrium with supports of size at most two and one ([`Matrix.isApproxNash_half`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_half)). A variant needs only unit bounds on two payoff gaps instead of full normalisation ([`Matrix.isApproxNash_half_of_le_add_one`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_half_of_le_add_one)).
- **From approximate to well-supported equilibria.** In a rectangular game, every `ε²/8`-approximate equilibrium yields an `ε`-well-supported one inside its supports. The tolerance does not depend on the size of the game ([`Matrix.exists_isWellSupportedNash_of_isApproxNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.exists_isWellSupportedNash_of_isApproxNash)).
- **Pure deviations suffice.** A pair is `ε`-approximate exactly when no single row or column gains its player more than `ε` ([`Matrix.isApproxNash_iff_forall_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_iff_forall_le)).
- **Scale invariance.** Multiplying the payoffs by `c > 0` and shifting them multiplies the tolerance by `c` ([`Matrix.isApproxNash_smul_add_const_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.isApproxNash_smul_add_const_iff)). This is why additive tolerances require normalised payoffs.

### Notable definitions and infrastructure

- **Approximate and well-supported equilibria** ([`Matrix.IsApproxNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.IsApproxNash), [`Matrix.IsWellSupportedNash`](https://taucetiproject.org/docs/TauCeti/GameTheory/Bimatrix/Approximate.html#Matrix.IsWellSupportedNash)). They are the two notions every later statement is phrased in. Every well-supported equilibrium is approximate with no assumption on the payoffs, and the two agree at tolerance zero.
- **Deleting actions and renormalising.** Simplex lemmas show that removing a set of small mass from a mixed strategy and renormalising gives a mixed strategy. They also bound how much this moves expected payoffs ([`TauCeti.mulVec_normalizeWeights_indicator_compl_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/DotProduct.html#TauCeti.mulVec_normalizeWeights_indicator_compl_le)). This is the engine of the Layer 2.1 construction.

### Roadmap coverage

Layer 2 is done: both 2.1 and 2.2 are proved as stated. Layer 1 is partial. All of 1.1 is proved. 1.2 is missing: neither the encoding as a two-player finite game (`biUtility`, `biProfile`) nor copies of `expectedUtility` and `IsNash` appear in the tree. 1.3 is also missing: the index contains no theorem that approximate equilibria lie near exact ones. Layer 3 is untouched: the tree has neither `k`-uniform strategies nor the sampling theorem nor the logarithmic-support equilibria.

## The frontier

- **Exact equilibria as Nash equilibria (1.2).** What remains is to copy `expectedUtility` and `IsNash` from RegretMinimizationAndEquilibria, encode the bimatrix game over players `Bool`, and prove that `0`-approximate equilibria are exactly the Nash equilibria. The proof is reindexing a finite sum.
- **Approximate equilibria are near exact ones (1.3).** A compactness argument on the product of simplices, using the pure-deviation characterisation already proved. The `δ` depends on the game.
- **`k`-uniform strategies and the sampling theorem (3.1).** First define `IsKUniform`. Then the proof samples `k` actions independently and applies Hoeffding's inequality to each of finitely many functions, plus a union bound. This is the main remaining probabilistic input.
- **Uniform equilibria with logarithmic support (3.2).** This follows from 3.1 with accuracy `ε/2`, using the already-proved fact that well-supported equilibria are approximate. The unconditional form also needs the existence of Nash equilibria from RegretMinimizationAndEquilibria, through 1.2.
