<!--tauceti-status:v1 {"roadmap":"ComparisonOfMarkovChains","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison of walks on a finite group by words (2.1); lazy adjacent transpositions and γ_rt ≤ 4n² γ_adj (2.2)","state":"untouched"},{"id":"Layer 3","state":"done"}],"readme_sha":"24316be319bbefa331a71e377689fa5344e77d1708c27ec0cddd1a5a652644e3","roadmap":"ComparisonOfMarkovChains","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: ComparisonOfMarkovChains

This file documents the status of the ComparisonOfMarkovChains roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Layer 1 now has the comparison of Dirichlet forms by paths and the canonical-path bound, and Layer 3 has the eigenvalue-by-eigenvalue comparison and the comparison of logarithmic Sobolev constants. Layer 2, the specialization to random walks on finite groups and the transposition shuffles, has not begun.

### Named results

- **Comparison of Dirichlet forms by paths** — route each transition of a second chain through a probability weight on paths of the first. If the load on every edge between distinct states is at most `B` times that edge's conductance, then `E' ≤ B E`, for any two kernels and measures ([`dirichletForm_le_of_edgeLoad_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.dirichletForm_le_of_edgeLoad_le)).
- **The canonical-path bound** — suppose `π` charges two distinct states and the pairs `(x, y)`, weighted by `π(x) π(y)`, are routed with every edge load at most `B Q(e)`. Then the spectral gap is at least `1/B` ([`inv_le_spectralGap_of_edgeLoad_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.inv_le_spectralGap_of_edgeLoad_le)).
- **Comparison of eigenvalues one by one** — take two Markov kernels reversible for measures charging every state, with `E' ≤ a E`. Their `k`-th largest eigenvalues satisfy `1 − λ'_k ≤ max_x (π(x)/π'(x)) · a · (1 − λ_k)` for every `k` ([`one_sub_transitionEigenvalues_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.one_sub_transitionEigenvalues_le)). It is stated for finite measures, where the roadmap asks for probability laws.
- **Comparison of logarithmic Sobolev constants** — when `π` is stationary for `κ` and `E' ≤ a E`, the second log-Sobolev constant is at most `max_x (π(x)/π'(x)) · a` times the first ([`logSobolevConstant_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Comparison.html#ProbabilityTheory.Kernel.logSobolevConstant_le_of_dirichletForm_le)). It assumes only that `π` is absolutely continuous with respect to `π'`, which is weaker than the roadmap's positivity of `π'`.
- **Courant–Fischer for a reversible chain** — `1 − λ_k` is characterised through the Dirichlet form over subspaces of dimension `k + 1`. It is proved in an [upper half](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.IsReversible.exists_ne_zero_mul_le_dirichletForm) and a [lower half](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EigenvalueComparison.html#ProbabilityTheory.Kernel.IsReversible.exists_submodule_forall_dirichletForm_le).

### Notable definitions and infrastructure

- **Paths, flows and edge loads.** [`IsPathFlow`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.IsPathFlow) is a unit-mass weight on admissible paths for each charged pair. [`edgeLoad`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.edgeLoad) counts every passage through an edge and weights it by path length, as in the multiplicity form of the congestion. A single path per pair is [a special case](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Comparison.html#ProbabilityTheory.Kernel.IsPathFlow.single). This is the input 2.1 will feed with words in a group.
- **The eigenvalue list of a chain**, [`transitionEigenvalues`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Eigenvalues.html#ProbabilityTheory.Kernel.transitionEigenvalues), lists the sorted real roots of the characteristic polynomial. For a reversible chain with a positive law it has [one entry per state](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Eigenvalues.html#ProbabilityTheory.Kernel.IsReversible.length_transitionEigenvalues).
- **Comparison of spectral gaps from Dirichlet forms**, [`spectralGap_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap_le_of_dirichletForm_le), combines with the path comparison to give the one-step consequence 1.3. The roadmap does not make 1.3 a separate target, and 2.1 will use the same combination.

### Roadmap coverage

Layer 1 is done: paths, flows and edge loads (1.1), the comparison of Dirichlet forms (1.2) and the canonical-path bound (1.4) are proved, and the gap consequence 1.3 is the composite of 1.2 with the existing gap comparison, as the roadmap intends. Layer 3 is done, with the hypothesis variants noted above. Layer 2 is untouched. A search of the tree index finds no `spectralGap_randomWalk_le`, no `adjacentTransposition` measure and no `spectralGap_randomTransposition_le`, and no differently named comparison of group walks by words in their place.

## The frontier

- **Comparison of walks on a group (2.1)** — route the edge `(x, x a)` of the walk of `μ'` along the partial products of words with product `a`. Then compute the edge load from letter counts and apply the path comparison and the gap comparison with `π = π' = U`. Both prerequisites now exist, so this is the nearest target.
- **Random against adjacent transpositions (2.2)** — define the lazy adjacent-transposition measure, then bound the congestion of the explicit words for `(a b)` by `4n²` to get `γ_rt ≤ 4n² γ_adj`. This waits on 2.1.
