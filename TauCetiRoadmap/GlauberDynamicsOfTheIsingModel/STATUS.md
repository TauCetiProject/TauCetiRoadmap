<!--tauceti-status:v1 {"roadmap":"GlauberDynamicsOfTheIsingModel","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Chen's theorem (2.1) and the one-step Hamming couplings of the Ising heat bath (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"fast mixing for Δ tanh β \u003c 1 and its even-degree form, the complete graph, and the coalescence bound for coupling from the past","state":"untouched"},{"id":"Layer 4","remaining":"exact relaxation time of the cycle, the b-ary tree bound, and the spectral-gap comparison under removal of edges","state":"untouched"}],"readme_sha":"2917e06c8c44f0b203126ca22c4d268b5cfb30d2499479796c310ee84710133e","roadmap":"GlauberDynamicsOfTheIsingModel","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: GlauberDynamicsOfTheIsingModel

This file documents the status of the GlauberDynamicsOfTheIsingModel roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Ising law, the heat-bath formula for its Glauber dynamics, and the monotone heat-bath update that realises it. Layers 2, 3 and 4 are untouched, which covers Chen's theorem, the coupling bounds, fast mixing, the cycle, the tree and the removal of edges. So none of the mixing-time headlines is proved yet.

### Named results

- **The heat-bath formula** — From any configuration, the Glauber dynamics of the Ising law picks a uniform vertex and gives it the spin `+1` with probability `(1 + tanh(βS))/2`, where `S` is the sum of the neighbouring spins. This holds for every real `β` ([`glauber_isingGibbs_apply`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.glauber_isingGibbs_apply)).
- **The heat-bath update realises the Glauber dynamics** — Drive the update with a uniform vertex and an independent uniform number in `[0, 1]`. Then its law from `x` is exactly the Glauber row at `x`, for every real `β` ([`map_isingUpdate`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/HeatBath.html#SimpleGraph.map_isingUpdate)).
- **Monotonicity of the heat-bath update** — For `β ≥ 0`, every update preserves the coordinatewise order on configurations. This makes it a monotone grand coupling for coupling from the past ([`monotone_isingUpdate`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/HeatBath.html#SimpleGraph.monotone_isingUpdate)).
- **The rows of the Glauber dynamics of any Gibbs law** — For a Gibbs law on configurations, a uniform site gets the value `a` with probability proportional to the Boltzmann weight of the configuration updated to `a` there. The Ising formula is a special case of it ([`glauber_gibbs_apply`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Glauber.html#TauCeti.glauber_gibbs_apply)).

### Notable definitions and infrastructure

- **The Ising law** [`isingGibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.isingGibbs) — This is the Gibbs law of the energy whose coupling matrix is `−½` times the adjacency matrix, so each edge is counted once. Every configuration has positive mass under it ([`isingGibbs_singleton_pos`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.isingGibbs_singleton_pos)).
- **The heat-bath update** [`isingUpdate`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/HeatBath.html#SimpleGraph.isingUpdate) — It refreshes one spin by comparing a uniform number with the heat-bath probability, and it is jointly measurable. Running it on a configuration and on that configuration with one spin flipped, with the same vertex and the same number, is the coupling that 2.2 is built on.
- **The local field** [`neighborSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/NeighborSum.html#SimpleGraph.neighborSum) — It does not depend on the spin at its own vertex, and it is bounded by the degree. It is antitone in the configuration, and flipping one spin changes the energy by twice the local field. The parity `S ≡ deg v (mod 2)` needed for the even-degree bounds is not stated separately. It follows directly from [`neighborSum_eq_degree_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/NeighborSum.html#SimpleGraph.neighborSum_eq_degree_sub).

### Roadmap coverage

Layer 1 is done. That covers 1.1 (the Ising law and the local field), 1.2 (the heat-bath formula) and 1.3 (the update's law and its monotonicity for `β ≥ 0`). Layers 2, 3 and 4 are untouched. I searched the tree index and found none of the following:

- a theorem bounding eigenvalues by a Wasserstein contraction, in the style of Chen;
- a one-step Hamming coupling for the Ising chain;
- an Ising fast-mixing bound or a complete-graph bound;
- a coalescence bound for the Ising update;
- anything on the cycle or the `b`-ary tree;
- an edge-removal comparison of spectral gaps.

## The frontier

- **The one-step coupling (2.2).** The coupling now exists: it is the update of 1.3 run from two adjacent configurations with shared noise. What remains is the computation. It bounds the expected Hamming distance by `1 − (1 − Δ tanh β)/n`, and by `1 − (1 − (Δ/2) tanh 2β)/n` when every degree is even, via the monotonicity of `tanh(β(t+1)) − tanh(β(t−1))` (Lemma 15.3).
- **Chen's theorem (2.1).** The statement: if one step contracts the transportation distance between rows by `θ`, then every eigenvalue other than `1` has modulus at most `θ`. It depends on nothing in this roadmap and can be done now.
- **Removing edges (4.3).** Within this roadmap it needs only 1.1 and 1.2, which are proved. It compares Dirichlet forms to show that the spectral gap after removing `r` edges is at most `exp(2β(Δ + 2r))` times the original gap.
- **Fast mixing in the Dobrushin regime (3.1).** The main theorem; it waits on 2.1 and 2.2. The complete graph (3.2), the cycle (4.1) and the tree (4.2) all wait on it in turn.
- **Exact sampling (3.3).** The monotone update is now in place. Tau Ceti already has Propp and Wilson's bound for monotone updates ([`measureReal_backwardMap_bot_ne_top_le_height_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CouplingFromThePast/Monotone.html#TauCeti.Probability.measureReal_backwardMap_bot_ne_top_le_height_mul)). The coalescence bound `P(T > t) ≤ 2n²(1 − c/n)^t` still needs the mixing bound of 3.1 and the fact that the all-`−1` configuration has height `n`.
