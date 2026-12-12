<!--tauceti-status:v1 {"roadmap":"SimulatedAnnealing","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Dobrushin's contraction (1.2), the row-overlap formula and the zero characterisation of 1.1","state":"partial"},{"id":"Layer 2","remaining":"products P_(m,n), the block criterion and the Isaacson–Madsen theorem","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Metropolis kernel, the block coefficient bound and convergence under logarithmic cooling","state":"untouched"}],"readme_sha":"390e2da70d8225ed5879b444c65a81f1afa60d5ffb7fd151f1c34addd015076b","roadmap":"SimulatedAnnealing","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: SimulatedAnnealing

This file documents the status of the SimulatedAnnealing roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: Gibbs measures, their low-temperature concentration and their summable variation are all proved. Layer 1 is partial, with submultiplicativity and the column-minimum bound proved but not Dobrushin's contraction itself. Layer 2 (inhomogeneous products, the block criterion, Isaacson–Madsen) and Layer 4 (Metropolis kernels and logarithmic cooling) have not begun.

### Named results

- **Concentration of Gibbs measures on the global minimisers** — as `β → ∞`, the Gibbs law `π_β` converges in total variation to the uniform law on `argmin U` ([`TauCeti.tendsto_tvDist_gibbs_uniformOn`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.tendsto_tvDist_gibbs_uniformOn)).
- **Summable variation of Gibbs laws** — for any nondecreasing sequence of inverse temperatures, the total variation distances between consecutive Gibbs laws are summable. This is the input that the Isaacson–Madsen theorem needs for the annealing chain. It is proved through bounded variation of each point mass rather than the roadmap's telescoping route ([`TauCeti.summable_tvDist_gibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.summable_tvDist_gibbs)).
- **Submultiplicativity of Dobrushin's coefficient** — `δ(κη) ≤ δ(κ) δ(η)` for two different kernels, with the first Markov and the second finite ([`ProbabilityTheory.Kernel.dobrushinCoeff_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.dobrushinCoeff_comp_le)). It extends to finite lists of Markov kernels ([`dobrushinCoeff_list_prod_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_list_prod_le)).
- **The column-minimum bound** — the coefficient is at most one minus the sum over columns of the least entry in each column. This is the tool Layer 4 needs to bound blocks of Metropolis kernels ([`ProbabilityTheory.Kernel.dobrushinCoeff_le_one_sub_sum_iInf`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_le_one_sub_sum_iInf)).
- **Monotonicity of Gibbs masses** — the mass of a global minimiser is nondecreasing in `β` on all of `ℝ` ([`TauCeti.gibbs_real_singleton_monotone`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.gibbs_real_singleton_monotone)). Every other mass is eventually nonincreasing ([`TauCeti.exists_gibbs_real_singleton_antitoneOn`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.exists_gibbs_real_singleton_antitoneOn)).

### Notable definitions and infrastructure

- **The Gibbs law** — `π_β` on a finite set, proved equal to the exponential tilt of counting measure. Its derivative in `β` is `π_β{x}` times the excess of the mean energy over `U x`, which gives the Lipschitz bound used below the monotone range ([`TauCeti.gibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Basic.html#TauCeti.gibbs), [`TauCeti.hasDerivAt_gibbs_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Basic.html#TauCeti.hasDerivAt_gibbs_real_singleton)).
- **Dobrushin's coefficient** — an abbreviation for the one-step distance between starting points of the Markov chain mixing development, also characterised as the supremum of half the distances between rows. All coefficient bounds of Layers 1, 2 and 4 are stated against it ([`ProbabilityTheory.Kernel.dobrushinCoeff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.dobrushinCoeff)).
- **Bounded variation gives summable increments** — along a monotone sequence, a function of bounded variation has summable consecutive distances. This is the general lemma behind the summability theorem ([`BoundedVariationOn.summable_dist`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/BoundedVariation.html#BoundedVariationOn.summable_dist)).

### Roadmap coverage

Layer 3 is done. Its three items have landed: the Gibbs measure with its tilt identification, shift invariance and derivative bound (3.1), concentration on `argmin U` (3.2), and monotonicity with summable variation (3.3). Layer 1 is partial. 1.3 is proved, including the list version, and so is the column-minimum item of 1.1. Still missing are the characterisation `δ(κ) = 0` iff all rows agree, the row-overlap formula `δ(κ) = 1 − min Σ_z min(κ(x,{z}), κ(y,{z}))`, and Dobrushin's contraction 1.2 for two arbitrary initial laws. Layers 2 and 4 are untouched.

## The frontier

- **Dobrushin's contraction (1.2)** — prove `tvDist (μ.bind κ) (ν.bind κ) / 2 ≤ δ(κ) · tvDist μ ν / 2` for probability measures. Layer 2's Isaacson–Madsen argument needs this inequality, and so does the rest of 1.1, the row-overlap formula and the zero characterisation.
- **Inhomogeneous products and the block criterion (2.1–2.2)** — define `P_(m,n)`, prove Chapman–Kolmogorov and monotonicity of `n ↦ δ(P_(m,n))`, then the block characterisation of weak ergodicity. Submultiplicativity is already in place.
- **The Isaacson–Madsen theorem (2.3)** — strong ergodicity from weak ergodicity plus summable variation of stationary laws. It needs 1.2 and 2.2.
- **The Metropolis kernel (4.1) and the block bound (4.2)** — define the kernel and prove it Markov and reversible for `π_β`, via the Metropolis–Hastings reversibility of MathematicalStatisticsFoundations 9.4. Then bound the coefficient of `r` consecutive kernels through the column-minimum bound already proved.
- **Convergence under logarithmic cooling (4.3)** — the summit. It assembles 2.2, 2.3, 3.2, 3.3, 4.1 and 4.2. The Layer 3 inputs are ready.
