<!--tauceti-status:v1 {"roadmap":"SimulatedAnnealing","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"strong ergodicity, uniqueness of its limit and the Isaacson–Madsen theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"convergence under logarithmic cooling (4.3), which waits on 2.3","state":"partial"}],"readme_sha":"390e2da70d8225ed5879b444c65a81f1afa60d5ffb7fd151f1c34addd015076b","roadmap":"SimulatedAnnealing","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SimulatedAnnealing

This file documents the status of the SimulatedAnnealing roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done: Dobrushin's coefficient and its properties, and the Gibbs measures at low temperature. Layer 2 has products of kernels and the block criterion for weak ergodicity, but not strong ergodicity or the Isaacson–Madsen theorem. Layer 4 has the Metropolis kernel and the block bound, but not the logarithmic-cooling summit.

### Named results

- **The block criterion** — a sequence of Markov kernels on a finite set is weakly ergodic exactly when the time axis can be cut into blocks whose numbers `1 − δ(block)` have a divergent series ([`TauCeti.isWeaklyErgodic_iff_exists_strictMono`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Inhomogeneous.html#TauCeti.isWeaklyErgodic_iff_exists_strictMono)).
- **The coefficient of a block of Metropolis kernels** — the product of `r` Metropolis kernels has every column-`z` entry bounded below, and so has coefficient bounded away from `1`. This is the estimate the cooling theorem needs to feed the block criterion ([`TauCeti.dobrushinCoeff_list_prod_metropolis_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis/Dobrushin.html#TauCeti.dobrushinCoeff_list_prod_metropolis_le)).
- **Concentration of Gibbs measures on the global minimisers** — as `β → ∞`, the Gibbs law `π_β` converges in total variation to the uniform law on `argmin U` ([`TauCeti.tendsto_tvDist_gibbs_uniformOn`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.tendsto_tvDist_gibbs_uniformOn)).
- **Summable variation of Gibbs laws** — along any nondecreasing sequence of inverse temperatures, consecutive Gibbs laws have summable total variation distances, which is the hypothesis Isaacson–Madsen needs ([`TauCeti.summable_tvDist_gibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.summable_tvDist_gibbs)).
- **Detailed balance for the Metropolis kernel** — for a symmetric proposal, the Metropolis kernel at `β` is reversible with respect to `π_β`, so `π_β` is stationary for it ([`TauCeti.isReversible_metropolis`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis.html#TauCeti.isReversible_metropolis)).

### Notable definitions and infrastructure

- **Inhomogeneous products** — the kernel `P_(m,n)` from time `m` to time `m + n`, with Chapman–Kolmogorov, its identification with powers for a constant sequence and monotonicity of its coefficient. Weak and, later, strong ergodicity are stated through it ([`TauCeti.inhomProd`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Composition/Inhomogeneous.html#TauCeti.inhomProd)).
- **Completeness for total variation** — probability measures whose consecutive distances are summable converge in total variation to a probability measure. This is the first step of the Isaacson–Madsen route, where the stationary laws `π_k` need a limit ([`MeasureTheory.exists_isProbabilityMeasure_tendsto_tvDist_of_summable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Limit.html#MeasureTheory.exists_isProbabilityMeasure_tendsto_tvDist_of_summable)).
- **Dobrushin's coefficient and its calculus** — the row-overlap formula ([`dobrushinCoeff_eq_one_sub_iInf_sum_min`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_eq_one_sub_iInf_sum_min)) and the column-minimum bound ([`dobrushinCoeff_le_one_sub_sum_iInf`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_le_one_sub_sum_iInf)), alongside the contraction ([`tvDist_pow_comp_le_mul_tvBetweenStarts`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.tvDist_pow_comp_le_mul_tvBetweenStarts)) and submultiplicativity for two different kernels ([`dobrushinCoeff_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.dobrushinCoeff_comp_le)).

### Roadmap coverage

**Layer 1** is done: everything in 1.1 is proved, including the zero characterisation, the row-overlap formula and the column-minimum bound, and so are the contraction 1.2 (in its `t`-step form) and submultiplicativity 1.3. The README's checks are worked examples. **Layer 3** is done: 3.1, 3.2 and 3.3. **Layer 2** is partial. 2.1 and 2.2 are proved, but a search of the tree finds no strong ergodicity, so 2.3 (uniqueness of the strong limit and the Isaacson–Madsen theorem) remains. **Layer 4** is partial. 4.1 and 4.2 are proved, and a search finds nothing for the convergence theorem 4.3.

## The frontier

- **Strong ergodicity and the Isaacson–Madsen theorem (2.3)** — define `IsStronglyErgodic P π`, show that it implies weak ergodicity with a unique limit, and prove strong ergodicity from weak ergodicity plus summable variation of stationary laws. The block criterion, the contraction and the convergence of the `π_k` are all in place, so what remains is the telescoping estimate and the three-term split.
- **Convergence under logarithmic cooling (4.3)** — the summit. It combines 2.2, 2.3, 3.2, 3.3, 4.1 and 4.2, and of these only 2.3 is missing. The remaining work beyond 2.3 is turning the block bound into a divergent series under the schedule `β k ≤ log(k + 1)/c + b` with `c ≥ rL`.
