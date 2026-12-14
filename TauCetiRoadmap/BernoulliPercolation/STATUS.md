<!--tauceti-status:v1 {"roadmap":"BernoulliPercolation","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Harris's inequality for setBernoulli: the finite case from FKG, then martingale convergence","state":"untouched"},{"id":"Layer 4","remaining":"the zero-one law for an infinite cluster via the tail sigma-algebra, and its equivalence with theta(p) \u003e 0","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"closed dual graph and surrounding cycles on Z^2, Peierls's argument for p \u003e 2/3, comparison of dimensions and p_c(d) \u003c= 2/3","state":"untouched"}],"readme_sha":"431a9d28f319551ef01dbc6a03d825beb7c48514b42af0fdf2ee44f8c11223e9","roadmap":"BernoulliPercolation","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: BernoulliPercolation

This file documents the status of the BernoulliPercolation roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the six layers are done: the basic objects (Layer 1), the monotone coupling with monotonicity of θ and the two phases (Layer 2), and the lower bound 1/(2d − 1) ≤ p_c(d) (Layer 5). Harris's inequality, the zero–one law and the planar upper bound p_c(d) ≤ 2/3 have not begun.

### Named results

- **The lower bound on the critical probability**: for every d, 1/(2d − 1) ≤ p_c(d), so p_c(2) ≥ 1/3 and on the integer line p_c(1) = 1 ([`one_div_le_criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/SelfAvoidingWalk.html#TauCeti.one_div_le_criticalProb), [`criticalProb_one`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/SelfAvoidingWalk.html#TauCeti.criticalProb_one)). It follows from θ(p) = 0 whenever (2d − 1)p < 1 ([`percolationProb_eq_zero_of_mul_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/SelfAvoidingWalk.html#TauCeti.percolationProb_eq_zero_of_mul_lt_one)).
- **The monotone coupling**: thresholding independent uniform variables at p gives the Bernoulli random set with parameter p, so increasing events become more likely as p grows ([`map_infinitePi_volume_eq_setBernoulli`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/SetBernoulli.html#ProbabilityTheory.map_infinitePi_volume_eq_setBernoulli), [`stochasticLE_setBernoulli`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/SetBernoulli.html#ProbabilityTheory.stochasticLE_setBernoulli)).
- **Monotonicity of θ and the two phases**: θ is nondecreasing in p ([`percolationProb_mono`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Monotone.html#TauCeti.percolationProb_mono)). It vanishes below p_c ([`percolationProb_eq_zero_of_lt_criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Monotone.html#TauCeti.percolationProb_eq_zero_of_lt_criticalProb)) and is positive above it ([`percolationProb_pos_of_criticalProb_lt`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Monotone.html#TauCeti.percolationProb_pos_of_criticalProb_lt)).
- **Counting self-avoiding walks**: at most 2d(2d − 1)^(n−1) paths of length n start at a point of ℤ^d, and at most (2d − 1)^(n−1) start with a prescribed step ([`latticeGraph_encard_setOfPred_isPath_length_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LatticeGraph.html#TauCeti.latticeGraph_encard_setOfPred_isPath_length_le)). This is the lattice case of a bound for any graph of bounded degree ([`encard_setOfPred_isPath_length_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/PathCount.html#SimpleGraph.encard_setOfPred_isPath_length_le)).
- **Translation invariance of θ**: the open cluster of any point of ℤ^d is infinite with probability θ(p) ([`bondPercolation_real_setOf_supp_infinite_eq_percolationProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TranslationInvariant.html#TauCeti.bondPercolation_real_setOf_supp_infinite_eq_percolationProb)).

### Notable definitions and infrastructure

- **Bernoulli bond percolation** ([`bondPercolation`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.bondPercolation)) is the image of Mathlib's Bernoulli random edge set on the nearest-neighbour lattice of ℤ^d. Under it, k distinct edges are all open with probability p^k ([`bondPercolation_real_setOf_subset_edgeSet`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.bondPercolation_real_setOf_subset_edgeSet)), which is the estimate both path-counting bounds use.
- **θ(p) and p_c(d)** ([`percolationProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.percolationProb), [`criticalProb`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Basic.html#TauCeti.criticalProb)) come with their boundary values and with measurability of the events "the cluster of x is infinite" and "some cluster is infinite". Layer 4 will need the second of these.
- **Stochastic order from couplings** ([`stochasticLE_map_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.stochasticLE_map_of_ae_le)): random variables that are almost surely ordered have stochastically ordered laws. This is the general step behind monotonicity, and the dimension comparison of Layer 6 can reuse it.

### Roadmap coverage

Layers 1, 2 and 5 are done. Every named target of Layers 2 and 5 is in the tree, though the README's single `percolationProb_phases` landed as two theorems, one for each side of p_c. Layers 3 (Harris's inequality), 4 (the zero–one law and its equivalence with θ(p) > 0) and 6 (the closed dual graph, surrounding cycles, Peierls's argument and p_c(d) ≤ 2/3) are untouched. A search of the tree finds no Harris inequality for Bernoulli random sets, no zero–one law for percolation events and no dual graph on ℤ². A sign-free variant of Mathlib's FKG inequality, [`fkg_of_monotone`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FourFunctions.html#TauCeti.fkg_of_monotone), does exist and may help with the finite case of Harris.

## The frontier

- **The zero–one law** (Layer 4): still needed is the tail-event argument that deleting finitely many edges keeps an infinite component, fed to Kolmogorov's law. The equivalence with θ(p) > 0 then follows from translation invariance and the measurability already proved.
- **Harris's inequality** (Layer 3): independent of every other layer. Still needed are the finite case from FKG on the lattice of subsets and the passage to all events by martingale convergence.
- **The closed dual graph and surrounding cycles** (Layer 6.1–6.2): the definitions `closedDualGraph`, `rayEdges` and `Surrounds`, and the theorem that a finite cluster at the origin is enclosed by a closed dual cycle. This is the hardest combinatorial step left.
- **Peierls's argument, θ(p) > 0 for p > 2/3 on ℤ²** (Layer 6.3): needs 6.2. It also needs a count of dual cycles around the origin, and the walk-counting bounds from Layer 5 are ready for that.
- **Comparison of dimensions and p_c(d) ≤ 2/3** (Layer 6.4): monotonicity of θ in d through the embedding-pullback law, which exists, and then p_c(d) ≤ 2/3 for d ≥ 2 once 6.3 is in.
