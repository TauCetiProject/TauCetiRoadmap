<!--tauceti-status:v1 {"roadmap":"RandomWalksOnFiniteGroups","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"2a1718ecfffb1ddee802734358ec348059c4a0b7a3d1fa79f93351a74a68097c","roadmap":"RandomWalksOnFiniteGroups","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: RandomWalksOnFiniteGroups

This file documents the status of the RandomWalksOnFiniteGroups roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered milestone of all four layers is proved: the convergence criterion, the upper bound lemma, and the cutoff at (1/2) n log n for both the hypercube walk and the random transposition shuffle. What remains are some of the README's worked examples, for the hypercube and for random transpositions on small symmetric groups.

### Named results

- **Cutoff for random transpositions** — for 0 < ε < 1, the mixing time of the random transposition shuffle of n cards is (1/2) n log n up to an error of at most Cn, with C depending only on ε ([`mixingTime_randomTransposition_window`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Cutoff.html#TauCeti.Probability.mixingTime_randomTransposition_window)).
- **The Diaconis–Shahshahani bound** — there is a constant A such that after k = (n/2)(log n + c) random transpositions, with c ≥ 0, both the total variation distance to uniform and the normalised ℓ² distance are at most A e^(−c) ([`exists_tvDist_mconvolutionPower_randomTransposition_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/UpperBound.html#TauCeti.Probability.exists_tvDist_mconvolutionPower_randomTransposition_le)). The README asks only for c > 0.
- **Cutoff for the hypercube walk** — for 0 < ε < 1, the mixing time of the lazy walk on the n-dimensional hypercube is (1/2) n log n up to an error of at most Cn ([`mixingTime_hypercubeWalk_window`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/HypercubeWalk/Cutoff.html#TauCeti.Probability.mixingTime_hypercubeWalk_window)).
- **Convergence of a random walk on a finite group** — μ^{*t} tends to the uniform law in total variation exactly when the support of μ generates the group and lies in no coset of a proper normal subgroup ([`tendsto_tvDist_mconvolutionPower_iff`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/Convergence.html#MeasureTheory.Measure.tendsto_tvDist_mconvolutionPower_iff)).
- **The upper bound lemma for central measures** — if μ is constant on conjugacy classes, then 4‖μ^{*t} − U‖² ≤ Σ_{χ≠1} χ(1)²|r_χ|^{2t}, with r_χ = Σ_g μ(g)χ(g)/χ(1) ([`four_mul_sq_tvDist_mconvolutionPower_div_two_le`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.four_mul_sq_tvDist_mconvolutionPower_div_two_le)). Its input for the shuffle is Frobenius's formula at a transposition, n(n − 1) χ^λ((i j)) = 2·(content sum of λ)·χ^λ(1) ([`mul_spechtChar_swap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Transposition.html#TauCeti.mul_spechtChar_swap)).

### Notable definitions and infrastructure

- **The random walk kernel** — the walk moves from a to a·b with b of law μ, and its n-step law is μ^{*n} translated by the start. This reduces the distance to stationarity to the distance from μ^{*n} to the uniform law ([`multiplicativeWalk`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RandomWalk.html#MeasureTheory.Measure.multiplicativeWalk)).
- **The eigenvalues of random transpositions** — r_μ = 1/n + 2C(μ)/n², with C(μ) the content sum of μ ([`randomTranspositionEigenvalue`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Plancherel.html#TauCeti.Probability.randomTranspositionEigenvalue)). They are ordered by dominance, and if j cells of μ lie below the first row, then r_μ is at most [1 − 2j(n − j + 1)/n²](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/UpperBound.html#TauCeti.Probability.randomTranspositionEigenvalue_le_one_sub_mul_div_sq). That bound is what turns the character sum into the exponential estimate.
- **The distinguishing-statistic bound** — a square-integrable statistic whose means differ under two laws bounds their total variation distance from below in terms of the variances. It drives both lower bounds ([`one_sub_four_mul_variance_add_div_sq_le_tvDist_div_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Variance.html#MeasureTheory.one_sub_four_mul_variance_add_div_sq_le_tvDist_div_two)).

### Roadmap coverage

All four layers are done in their numbered milestones.

- **Layer 1:** 1.1 and 1.2. Its S₃ examples are also proved: the transposition walk stays at distance 1/2 forever, and the walk driven by (0 1) and (0 1 2) converges at [distance (4/3)(1/2)^t](https://taucetiproject.org/docs/TauCeti/Examples/Probability/FiniteGroup.html#TauCeti.Examples.FiniteGroupWalk.tvDist_swapCycleLaw_mconvolutionPower).
- **Layer 2:** 2.1 and 2.2, including the commutative form of Plancherel's identity. Its S₃ and point-mass examples are proved. No separate example on the cyclic group of order 3 appears in the tree index.
- **Layer 3:** 3.1 to 3.4.
- **Layer 4:** 4.1 to 4.4.

The worked examples of Layers 3 and 4 are not in the tree index.

## The frontier

- **Hypercube examples** — exact distances in dimensions 1, 2 and 3, the dimension 10⁴ against both bounds, and the walk with holding probability 1/(n + 1) for contrast. No such example module appears in the tree.
- **Random transposition examples** — exact distances on S₂, S₃ and S₄, for instance the README's check that d(t) on S₃ is 5/6, 1/3, 5/54, … for t = 0, 1, 2, …. Also n = 10 against the lower bound. None of these have landed.
- **The cyclic group of order 3** — the README lists it as a Layer 2 example. The general commutative Plancherel identity ([`card_mul_sum_sq_mconvolutionPower_sub_inv_card_eq_of_isMulCommutative`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.card_mul_sum_sq_mconvolutionPower_sub_inv_card_eq_of_isMulCommutative)) covers it, but no explicit instance appears in the tree index.
