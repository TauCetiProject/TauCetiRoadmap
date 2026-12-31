<!--tauceti-status:v1 {"roadmap":"ComparisonOfMarkovChains","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the worked example γ_adj ≥ 1/(2n³), which needs the exact gap γ_rt = 2/n","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"94e9859ec534612583e83ab0f48a1a8a95be18a285e46c11fb2b4c84d7498295","roadmap":"ComparisonOfMarkovChains","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: ComparisonOfMarkovChains

This file documents the status of the ComparisonOfMarkovChains roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved. Layer 1 has the path comparison and the canonical-path bound, Layer 2 the comparison of walks on groups and of random against adjacent transpositions, and Layer 3 the eigenvalue-by-eigenvalue and log-Sobolev comparisons. What remains is one worked example of Layer 2 and work downstream of the roadmap.

### Named results

- **Comparison of Dirichlet forms by paths** — route each transition of a second chain through a probability weight on paths of the first. If the load on every edge is at most `B` times its conductance, then `E' ≤ B E` for any two kernels and measures ([`dirichletForm_le_of_edgeLoad_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.dirichletForm_le_of_edgeLoad_le)).
- **The canonical-path bound** — when `π` charges two states and the pairs weighted by `π(x) π(y)` are routed with load at most `B Q(e)`, the spectral gap is at least `1/B` ([`inv_le_spectralGap_of_edgeLoad_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.inv_le_spectralGap_of_edgeLoad_le)). Shortest arcs on the cycle give [a gap of order `1/n²`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/LazyCycle/GeodesicPaths.html#TauCeti.Probability.div_le_spectralGap_cycleWalk).
- **Comparison of random walks on a finite group** — write each element charged by `μ'` as a weighted mixture of words in letters charged by `μ`. If the length-weighted letter counts are at most `B μ(s)` for every `s ≠ 1`, then `γ' ≤ B γ` ([`spectralGap_multiplicativeWalk_le`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/Comparison.html#MeasureTheory.Measure.spectralGap_multiplicativeWalk_le)). The roadmap also imposes the hypothesis at `s = 1`; here it is not needed.
- **Random against adjacent transpositions** — under the uniform law on permutations of `n` cards, `γ_rt ≤ 4n² γ_adj` ([`spectralGap_randomTransposition_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Comparison.html#TauCeti.Probability.spectralGap_randomTransposition_le)).
- **Comparison of eigenvalues one by one** — for Markov kernels reversible for measures charging every state, `E' ≤ a E` gives `1 − λ'_k ≤ max_x (π(x)/π'(x)) · a · (1 − λ_k)` for every `k` ([`one_sub_transitionEigenvalues_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.one_sub_transitionEigenvalues_le)). Its companion, [`logSobolevConstant_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Comparison.html#ProbabilityTheory.Kernel.logSobolevConstant_le_of_dirichletForm_le), compares log-Sobolev constants under absolute continuity, which is weaker than the roadmap's positivity of `π'`.

### Notable definitions and infrastructure

- **Paths, flows and edge loads.** [`IsPathFlow`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.IsPathFlow) and [`edgeLoad`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.edgeLoad) count every passage through an edge, weighted by path length, in the multiplicity form of the congestion. Direct paths give the [comparison of conductances](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForm_le_of_conductance_le) as a special case.
- **Counting steps of partial-product paths.** [`List.sum_count_consecutivePairs_scanl_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Group/List/ConsecutivePairs.html#List.sum_count_consecutivePairs_scanl_mul) says that, summed over all starting points, a word's path steps from `z` to `z s` as often as `s` occurs in it. This turns the edge load of a group walk into letter counts.
- **The eigenvalue list of a chain**, [`transitionEigenvalues`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Eigenvalues.html#ProbabilityTheory.Kernel.transitionEigenvalues), lists the sorted real roots of the characteristic polynomial. It has one entry per state for a reversible chain with a positive law, and it is computed explicitly for two-state chains and for lazy chains.

### Roadmap coverage

All three layers are done. Layer 1 has 1.1, 1.2 and 1.4, and 1.3 is the intended composite of 1.2 with the existing gap comparison. Its examples are proved too: the two-state pair, the lazy cycle with geodesic paths, and the lazy chain. Layer 2 has 2.1 and 2.2. Its one listed example, `γ_adj ≥ 1/(2n³)` from `γ_rt = 2/n`, is not in the tree index. Layer 3 has 3.1 and 3.2, with the hypothesis variants noted above, and its examples and counterexamples are proved, including the four-state chain whose spectrum is not real.

## The frontier

- **The lower bound `γ_adj ≥ 1/(2n³)`** — combine the transposition comparison with the exact gap `γ_rt = 2/n`. A search of the tree index finds the random transposition eigenvalues by shape, but no statement of its spectral gap. So the missing step is reading `2/n` off the shape `(n − 1, 1)` as the gap.
- **Downstream: mixing of the adjacent-transposition shuffle** — the roadmap names card shuffles and Glauber dynamics as consumers, through the gap–mixing-time bounds of MarkovChainMixing. No mixing-time statement for `adjacentTransposition` appears in the tree index. This lies outside the roadmap's own milestones.
