<!--tauceti-status:v1 {"roadmap":"GlauberDynamicsOfTheIsingModel","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: the heat-bath update isingUpdate, its law (map_isingUpdate) and its monotonicity for β ≥ 0","state":"partial"},{"id":"Layer 2","remaining":"Chen's theorem (2.1) and the one-step Hamming couplings of the Ising heat bath (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"fast mixing for Δ tanh β \u003c 1 and its even-degree form, the complete graph, and the coalescence bound for coupling from the past","state":"untouched"},{"id":"Layer 4","remaining":"exact relaxation time of the cycle, the b-ary tree bound, and the spectral-gap comparison under removal of edges","state":"untouched"}],"readme_sha":"2917e06c8c44f0b203126ca22c4d268b5cfb30d2499479796c310ee84710133e","roadmap":"GlauberDynamicsOfTheIsingModel","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: GlauberDynamicsOfTheIsingModel

This file documents the status of the GlauberDynamicsOfTheIsingModel roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Ising law of a finite simple graph is defined, and the heat-bath formula for its Glauber dynamics is proved, which covers the first two sections of Layer 1. The monotone heat-bath update that would finish Layer 1 is not there yet. Nothing from Chen's theorem onward exists, so none of the mixing-time headlines has been proved.

### Named results

- **The heat-bath formula.** From any configuration, the Glauber dynamics of the Ising law picks a uniform vertex and gives it the spin `+1` with probability `(1 + tanh(βS))/2`, where `S` is the sum of the neighbouring spins. It holds for every real `β` ([`glauber_isingGibbs_apply`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.glauber_isingGibbs_apply)).
- **The mass of a configuration under the Ising law.** It is proportional to `exp(β Σ σ(v)σ(w))`, with the sum over the edges, and it is always positive ([`isingGibbs_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.isingGibbs_singleton), [`isingGibbs_singleton_pos`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.isingGibbs_singleton_pos)).
- **The rows of the Glauber dynamics of any Gibbs law.** For a Gibbs law on configurations, a uniform site gets the value `a` with probability proportional to the Boltzmann weight of the configuration updated to `a` at that site. This is the general fact the Ising formula specialises ([`glauber_gibbs_apply`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Glauber.html#TauCeti.glauber_gibbs_apply), resting on the single-site conditional law [`cond_gibbs_pi_compl_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Glauber.html#TauCeti.cond_gibbs_pi_compl_singleton)).

### Notable definitions and infrastructure

- **The Ising law** [`isingGibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Glauber.html#SimpleGraph.isingGibbs). It is the Gibbs law of the energy with coupling matrix `−½` times the adjacency matrix, which counts each edge once, and it is registered as a probability measure. Every later layer is a statement about its Glauber dynamics.
- **The local field** [`neighborSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/NeighborSum.html#SimpleGraph.neighborSum), the sum of the neighbours' spins. It does not depend on the spin at its own vertex, it is at most the degree (and so at most `Δ`) in absolute value, and flipping one spin changes the energy by twice the local field ([`ising_update_true_sub_ising_update_false`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/NeighborSum.html#SimpleGraph.ising_update_true_sub_ising_update_false)). These are the inputs that the coupling bounds of Layer 2 will use. The parity `S ≡ deg v (mod 2)` is not stated on its own, but it follows directly from [`neighborSum_eq_degree_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/NeighborSum.html#SimpleGraph.neighborSum_eq_degree_sub).

### Roadmap coverage

Layer 1 is partial. Section 1.1 (the Ising law and the local field) is done. Section 1.2 (the heat-bath formula) is done, both as stated and with its general Gibbs-law form. Section 1.3 (the heat-bath update `isingUpdate`, its law, and its monotonicity for `β ≥ 0`) has nothing in the tree. Layers 2, 3 and 4 are untouched. A search of the tree index found no contraction-to-eigenvalue theorem in the style of Chen, no one-step Hamming coupling for the Ising chain, no fast-mixing or complete-graph bound, no coalescence bound, nothing on the cycle or the `b`-ary tree, and no edge-removal comparison.

## The frontier

- **The monotone heat-bath update (1.3).** This means defining `isingUpdate` from a uniform vertex and a uniform `u ∈ [0, 1]`, showing that it has law equal to the Glauber row (via 1.2), and showing that it is monotone for `β ≥ 0`. Everything 1.3 needs from this roadmap is now in place. It closes Layer 1 and feeds both 2.2 and the coupling-from-the-past bound.
- **Chen's theorem (2.1).** If one step contracts the transportation distance between rows by a factor `θ`, then every eigenvalue other than `1` has modulus at most `θ`. It does not depend on the Ising layers and could be done in parallel now.
- **Removing edges (4.3).** Within this roadmap it needs only 1.1 and 1.2, which are both proved. It compares Dirichlet forms to bound the spectral gap after removing `r` edges by a factor `exp(2β(Δ + 2r))`, so it is reachable before any of Layers 2–3.
- **The one-step coupling (2.2).** These are the bounds on expected Hamming distance, `1 − (1 − Δ tanh β)/n` in general and the even-degree improvement. They wait on 1.3.
- **Fast mixing in the Dobrushin regime (3.1).** This is the roadmap's main theorem. It waits on 2.1 and 2.2, and the complete graph (3.2), the cycle (4.1) and the tree (4.2) all wait on it in turn.
