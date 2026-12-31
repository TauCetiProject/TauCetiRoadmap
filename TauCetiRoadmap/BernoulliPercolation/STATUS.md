<!--tauceti-status:v1 {"roadmap":"BernoulliPercolation","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"431a9d28f319551ef01dbc6a03d825beb7c48514b42af0fdf2ee44f8c11223e9","roadmap":"BernoulliPercolation","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: BernoulliPercolation

This file documents the status of the BernoulliPercolation roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done, and with them the roadmap's summit. In every dimension p_c(d) is at least 1/(2d − 1), and for d ≥ 2 it is at most 2/3, so 1/3 ≤ p_c(2) ≤ 2/3. The tree has the two bounds separately, not the combined statement for d = 2 as one theorem.

### Named results

- **Peierls's theorem on ℤ²** — for p > 2/3 the origin lies in an infinite open cluster with positive probability, θ(p) > 0 ([`percolationProb_pos_of_two_thirds_lt`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/UpperBound.html#TauCeti.percolationProb_pos_of_two_thirds_lt)).
- **The upper bound on the critical probability** — p_c(d) ≤ 2/3 for every d ≥ 2, derived from the planar case by comparing dimensions ([`criticalProb_le_two_thirds`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/UpperBound.html#TauCeti.criticalProb_le_two_thirds)).
- **The lower bound on the critical probability** — 1/(2d − 1) ≤ p_c(d) in every dimension, proved by counting self-avoiding walks ([`one_div_le_criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/SelfAvoidingWalk.html#TauCeti.one_div_le_criticalProb)).
- **Harris's inequality** — for a Bernoulli random subset of a countable set, any two measurable increasing families of sets are positively correlated ([`setBernoulli_mul_le_of_isUpperSet`](https://taucetiproject.org/docs/TauCeti/Probability/ProductMeasure/Harris.html#ProbabilityTheory.setBernoulli_mul_le_of_isUpperSet)).
- **The zero–one law for an infinite cluster** — the probability that some open cluster is infinite is 0 or 1 ([`bondPercolation_setOf_exists_supp_infinite_eq_zero_or_one`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/ZeroOne.html#TauCeti.bondPercolation_setOf_exists_supp_infinite_eq_zero_or_one)), and it is 1 exactly when θ(p) > 0 ([`bondPercolation_setOf_exists_supp_infinite_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/ZeroOne.html#TauCeti.bondPercolation_setOf_exists_supp_infinite_eq_one_iff)).

### Notable definitions and infrastructure

- **The closed dual graph and surrounding walks** ([`closedDualGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LatticeGraph/Dual.html#SimpleGraph.closedDualGraph), [`Surrounds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LatticeGraph/Dual.html#SimpleGraph.Walk.Surrounds)) make planar duality combinatorial: a closed walk surrounds the origin when it uses an odd number of ray edges. These definitions support the [enclosure of finite clusters by closed dual cycles](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LatticeGraph/Dual.html#SimpleGraph.exists_isCycle_surrounds_of_finite) and the whole of Peierls's argument.
- **Counting cycles by their first step** ([`encard_setOfPred_isCycle_length_snd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/PathCount.html#SimpleGraph.encard_setOfPred_isCycle_length_snd_le)): in a graph of maximum degree k, at most (k − 1)^(n − 2) cycles of length n start with a given step. It feeds [Peierls's contour bound](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Peierls.html#TauCeti.bondPercolation_real_closedDualCycleEvent_le) and applies to any bounded-degree graph.
- **Kolmogorov's zero–one law for Bernoulli random sets** ([`setBernoulli_eq_zero_or_one`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/SetBernoulli.html#ProbabilityTheory.setBernoulli_eq_zero_or_one)): an event insensitive to finitely many elements has probability 0 or 1. Other zero–one arguments can reuse it.

### Roadmap coverage

Every layer is done. Layer 1 covers the lattice, the percolation measure, θ and p_c. Layer 2 is the monotone coupling, with θ [nondecreasing in p](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Monotone.html#TauCeti.percolationProb_mono). Layer 3 is Harris's inequality, Layer 4 the zero–one law and Layer 5 the self-avoiding-walk lower bound. Layer 6 is planar duality, the enclosure theorem, Peierls's argument and the comparison of dimensions, where [θ is nondecreasing in d](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Dimension.html#TauCeti.percolationProb_le_of_le). A few results landed under names different from the README's. The README's single `percolationProb_phases` is two theorems, one for each side of p_c. The README's check θ(4/5) ≥ 151/160 is an [example](https://taucetiproject.org/docs/TauCeti/Examples/Probability/Percolation/UpperBound.html#TauCeti.Examples.Percolation.le_percolationProb_two_four_fifths).

## The frontier

- **The two-sided bound 1/3 ≤ p_c(2) ≤ 2/3 as one statement**: both halves are in the tree, but no single theorem states them together. This is a corollary of two lines, a convenience rather than a missing result.
- **Nothing else remains on this roadmap**: every milestone in the README is proved. Any further percolation targets would need a new roadmap.
