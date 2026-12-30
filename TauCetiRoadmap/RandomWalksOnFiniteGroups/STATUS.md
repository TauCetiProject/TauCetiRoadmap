<!--tauceti-status:v1 {"roadmap":"RandomWalksOnFiniteGroups","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2: bound the character sum by (A e^(−c))² at k = (n/2)(log n + c); then the cutoff 4.4","state":"partial"}],"readme_sha":"11e3aef51baf556c304675138dfe001737f40fc194e59980c1feffca5372785a","roadmap":"RandomWalksOnFiniteGroups","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: RandomWalksOnFiniteGroups

This file documents the status of the RandomWalksOnFiniteGroups roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four layers are done: the convergence criterion, the upper bound lemma, and the hypercube walk through to its cutoff at (1/2) n log n. Layer 4 has Frobenius's formula, the character form of the upper bound for random transpositions and the fixed-point lower bound for their mixing time. It still lacks the Diaconis–Shahshahani exponential estimate and the cutoff.

### Named results

- **Cutoff for the hypercube walk** — for 0 < ε < 1, the mixing time of the lazy walk on the n-dimensional hypercube is (1/2) n log n up to an error of at most Cn, with C depending only on ε ([`mixingTime_hypercubeWalk_window`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/HypercubeWalk/Cutoff.html#TauCeti.Probability.mixingTime_hypercubeWalk_window)).
- **Convergence of a random walk on a finite group** — μ^{*t} tends to the uniform law in total variation exactly when the support of μ generates the group and lies in no coset of a proper normal subgroup ([`tendsto_tvDist_mconvolutionPower_iff`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/Convergence.html#MeasureTheory.Measure.tendsto_tvDist_mconvolutionPower_iff)).
- **The upper bound lemma for central measures** — if μ is constant on conjugacy classes, then 4‖μ^{*t} − U‖² ≤ Σ_{χ≠1} χ(1)²|r_χ|^{2t}, with r_χ = Σ_g μ(g)χ(g)/χ(1) ([`four_mul_sq_tvDist_mconvolutionPower_div_two_le`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.four_mul_sq_tvDist_mconvolutionPower_div_two_le)). It specialises to [the shuffle by random transpositions](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Plancherel.html#TauCeti.Probability.four_mul_sq_tvDist_mconvolutionPower_randomTransposition_div_two_le), summed over partitions μ ≠ (n).
- **Frobenius's formula at a transposition** — n(n − 1) χ^λ((i j)) = 2·(content sum of λ)·χ^λ(1) ([`mul_spechtChar_swap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Transposition.html#TauCeti.mul_spechtChar_swap)).
- **Lower bound for random transpositions** — for ε < 1, the mixing time of the random transposition shuffle of n cards is at least ⌈((n − 1)/2) log((1 − ε) n / 6)⌉₊. The proof counts the cards that no transposition has touched ([`ceil_le_mixingTime_randomTransposition`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/LowerBound.html#TauCeti.Probability.ceil_le_mixingTime_randomTransposition)).

### Notable definitions and infrastructure

- **The random walk kernel** — the walk moves from a to a·b with b of law μ, and its n-step law is μ^{*n} translated by the start. This reduces the distance to stationarity to the distance from μ^{*n} to the uniform law ([`multiplicativeWalk`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RandomWalk.html#MeasureTheory.Measure.multiplicativeWalk)).
- **The eigenvalues of random transpositions** — r_μ = 1/n + 2C(μ)/n², with C(μ) the content sum of μ. They are ordered by dominance, and the eigenvalues at (n − 1, 1) and at the sign bound every nontrivial one in absolute value ([`randomTranspositionEigenvalue`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Plancherel.html#TauCeti.Probability.randomTranspositionEigenvalue), [the absolute bound](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Eigenvalue.html#Nat.Partition.abs_randomTranspositionEigenvalue_le)).
- **The distinguishing-statistic bound** — a square-integrable statistic whose means differ under two laws bounds their total variation distance from below in terms of the variances. It drives both lower bounds ([`one_sub_four_mul_variance_add_div_sq_le_tvDist_div_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Variance.html#MeasureTheory.one_sub_four_mul_variance_add_div_sq_le_tvDist_div_two)).

### Roadmap coverage

Layers 1, 2 and 3 are done.

- **Layer 1:** convolution powers, the walk and its distance to stationarity, the right-invariance of the uniform law, and the generation-and-coset criterion 1.2.
- **Layer 2:** Plancherel's identity and the upper bound lemma, for a single measure and for central convolution powers.
- **Layer 3:** the Fourier coefficients 1 − |S|/n, the upper and lower bounds, and the cutoff.

Layer 4 is partial. Done:

- 4.1, Frobenius's formula;
- 4.3, the lower bound;
- the measure of 4.2, with its Plancherel identity and its character-sum upper bound.

What 4.2 still lacks is the bound of that sum by (A e^(−c))² at k = (n/2)(log n + c). Without it there is no cutoff (4.4).

## The frontier

- **The Diaconis–Shahshahani bound (4.2)** — bound Σ_{μ≠(n)} d_μ² r_μ^{2k} by (A e^(−c))² at k = (n/2)(log n + c), and then deduce the total variation bound. The inputs are in place: [Plancherel's identity for the shuffle](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/RandomTransposition/Plancherel.html#TauCeti.Probability.factorial_mul_sum_sq_mconvolutionPower_randomTransposition_sub_inv_eq), the eigenvalue ordering by dominance, and [the bound on squared degrees by first-row length](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/SumOfSquares.html#Nat.sum_sq_standardCount_rowLen_eq_le) together with its column version. What remains is the analytic estimate over partitions grouped by first row or column.
- **Cutoff for random transpositions (4.4)** — combine 4.2 at k = ⌈(1/2) n log n + Cn⌉₊ with the existing lower bound, as was done for the hypercube. It waits only on 4.2.
