<!--tauceti-status:v1 {"roadmap":"BernoulliPercolation","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the uniform-variable coupling of setBernoulli, monotonicity of increasing events, percolationProb_mono and the two phases","state":"untouched"},{"id":"Layer 3","remaining":"Harris's inequality for setBernoulli: finite case from fkg, then martingale convergence","state":"untouched"},{"id":"Layer 4","remaining":"the zero-one law for an infinite cluster and its equivalence with theta(p) \u003e 0","state":"untouched"},{"id":"Layer 5","remaining":"counting self-avoiding walks and the lower bound 1/(2d - 1) \u003c= p_c(d)","state":"untouched"},{"id":"Layer 6","remaining":"closed dual graph, surrounding dual cycles, Peierls's argument on Z^2 and the comparison of dimensions","state":"untouched"}],"readme_sha":"431a9d28f319551ef01dbc6a03d825beb7c48514b42af0fdf2ee44f8c11223e9","roadmap":"BernoulliPercolation","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: BernoulliPercolation

This file documents the status of the BernoulliPercolation roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the lattice, the bond percolation measure, θ and p_c, the measurability of the infinite-cluster events and translation invariance. Nothing has landed yet toward the five layers that carry the headline theorems: the monotone coupling, Harris's inequality, the zero–one law, the lower bound on p_c and the planar upper bound.

### Named results

- **Translation invariance of θ** — for every point x of ℤ^d, the probability that the open cluster of x is infinite equals θ(p) ([`bondPercolation_real_setOf_supp_infinite_eq_percolationProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TranslationInvariant.html#TauCeti.bondPercolation_real_setOf_supp_infinite_eq_percolationProb)). It follows from the invariance of the measure itself under pulling back along a translation ([`bondPercolation_map_comap_addRight`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TranslationInvariant.html#TauCeti.bondPercolation_map_comap_addRight)).
- **Restriction of a Bernoulli random graph to a subgraph** — pulling back a graph whose edges are sampled independently along a vertex embedding gives, in law, independent sampling of the edges of the pulled-back graph ([`map_comap_map_fromEdgeSet_setBernoulli`](https://taucetiproject.org/docs/TauCeti/Probability/Combinatorics/BinomialRandomGraph/Basic.html#SimpleGraph.map_comap_map_fromEdgeSet_setBernoulli)). This is the general fact behind translation invariance, and also the measure-theoretic step of the comparison of dimensions in Layer 6.
- **Probabilities of finitely many edges** — k distinct lattice edges are all open with probability p^k ([`bondPercolation_real_setOf_subset_edgeSet`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.bondPercolation_real_setOf_subset_edgeSet)) and all closed with probability (1 − p)^k. These are the estimates that the path-counting arguments of Layers 5 and 6 consume.
- **Measurability of the infinite-cluster events** — on any countable vertex type, the events "the component of x is infinite" ([`measurableSet_setOf_supp_infinite`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/MeasurableSpace/SimpleGraph.html#TauCeti.measurableSet_setOf_supp_infinite)) and "some component is infinite" ([`measurableSet_setOf_exists_supp_infinite`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/MeasurableSpace/SimpleGraph.html#TauCeti.measurableSet_setOf_exists_supp_infinite)) are measurable.

### Notable definitions and infrastructure

- **Bernoulli bond percolation** ([`bondPercolation`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.bondPercolation)) — the image of Mathlib's Bernoulli random edge set under the graph-of-edges map, on the nearest-neighbour [lattice graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LatticeGraph.html#TauCeti.latticeGraph) of ℤ^d. That graph is connected, and every point has 2d neighbours. The measure is the point mass at the empty graph when p = 0 and at the full lattice when p = 1.
- **The percolation probability θ(p)** ([`percolationProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.percolationProb)) — the probability that the cluster of the origin is infinite. θ(0) = 0, θ(1) = 1 in positive dimension, and θ vanishes identically on ℤ^0.
- **The critical probability p_c(d)** ([`criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.criticalProb)) — the supremum of the p with θ(p) = 0. It is proved to lie in [0, 1], with p_c(0) = 1, and comes with the order lemmas that the phase-transition arguments will need.

### Roadmap coverage

Layer 1 is done: sections 1.1–1.5 all landed, including every boundary-value check the README asks for. Layers 2 (the monotone coupling), 3 (Harris's inequality), 4 (the zero–one law), 5 (self-avoiding walks and the lower bound) and 6 (planar duality and the upper bound) are untouched, though the general pullback law that Layer 6's comparison of dimensions will use already exists.

## The frontier

- **Monotonicity of θ** (Layer 2) — still needed: the coupling of Bernoulli random sets through uniform variables, monotonicity of increasing events in p, then `percolationProb_mono` and the two phases on either side of p_c. Every Layer 1 input it needs is now present.
- **The zero–one law** (Layer 4) — still needed: the tail-event argument for "some cluster is infinite" via Kolmogorov's law. After that, the equivalence with θ(p) > 0 follows almost at once from translation invariance and the measurability already proved.
- **The lower bound 1/(2d − 1) ≤ p_c(d)** (Layer 5) — still needed: the count of self-avoiding walks on the lattice. The probabilistic input, that n distinct edges are all open with probability p^n, is already in place.
- **Harris's inequality** (Layer 3) — independent of every other layer. Still needed: the finite case from Mathlib's FKG inequality, then the passage to all events by martingale convergence.
- **Peierls's argument and p_c(d) ≤ 2/3** (Layer 6) — the longest step. It needs the closed dual graph, the theorem that a finite cluster is surrounded by a closed dual cycle, and Layers 3 and 5. The dimension comparison can reuse the embedding-pullback law above.
