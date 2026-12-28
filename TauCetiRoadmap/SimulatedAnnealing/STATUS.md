<!--tauceti-status:v1 {"roadmap":"SimulatedAnnealing","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the row-overlap formula δ(κ) = 1 − min Σ_z min(κ(x,{z}), κ(y,{z})) of 1.1","state":"partial"},{"id":"Layer 2","remaining":"products P_(m,n), the block criterion and the Isaacson–Madsen theorem","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the block coefficient bound 4.2 and convergence under logarithmic cooling 4.3","state":"partial"}],"readme_sha":"390e2da70d8225ed5879b444c65a81f1afa60d5ffb7fd151f1c34addd015076b","roadmap":"SimulatedAnnealing","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SimulatedAnnealing

This file documents the status of the SimulatedAnnealing roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: Gibbs measures, their concentration at low temperature and their summable variation. Layer 1 is done except for the row-overlap formula. Layer 4 has the Metropolis kernel and its detailed balance, but not the block bound or the logarithmic-cooling summit. Layer 2 (inhomogeneous products, the block criterion and the Isaacson–Madsen theorem) has not begun.

### Named results

- **Concentration of Gibbs measures on the global minimisers** — as `β → ∞`, the Gibbs law `π_β` converges in total variation to the uniform law on `argmin U` ([`TauCeti.tendsto_tvDist_gibbs_uniformOn`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.tendsto_tvDist_gibbs_uniformOn)).
- **Summable variation of Gibbs laws** — along any nondecreasing sequence of inverse temperatures, consecutive Gibbs laws have summable total variation distances. The Isaacson–Madsen theorem needs exactly this input for the annealing chain ([`TauCeti.summable_tvDist_gibbs`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/LowTemperature.html#TauCeti.summable_tvDist_gibbs)).
- **Detailed balance for the Metropolis kernel** — for a symmetric proposal, the Metropolis kernel at inverse temperature `β` is reversible with respect to `π_β` ([`TauCeti.isReversible_metropolis`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis.html#TauCeti.isReversible_metropolis)), so `π_β` is stationary for it ([`TauCeti.invariant_metropolis`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis.html#TauCeti.invariant_metropolis)).
- **Dobrushin's contraction** — after `t` steps, the distance between two evolved laws is at most their initial distance times the worst-case distance between point starts. At `t = 1` that factor is Dobrushin's coefficient, so this gives 1.2 ([`ProbabilityTheory.Kernel.tvDist_pow_comp_le_mul_tvBetweenStarts`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.tvDist_pow_comp_le_mul_tvBetweenStarts)).
- **Submultiplicativity of Dobrushin's coefficient** — `δ(κη) ≤ δ(κ) δ(η)` for two different kernels ([`ProbabilityTheory.Kernel.dobrushinCoeff_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.dobrushinCoeff_comp_le)). It extends to finite lists of Markov kernels ([`dobrushinCoeff_list_prod_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_list_prod_le)).

### Notable definitions and infrastructure

- **The Metropolis kernel** — from `x` it moves to `y` with probability `q x y · exp(−β (U y − U x)⁺)` and otherwise stays put. It is Markov for `β ≥ 0`, and for a symmetric proposal it is the Metropolis–Hastings kernel of the weights `exp(−βU)`. Layer 4's annealing chain will be built from it ([`TauCeti.metropolis`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis.html#TauCeti.metropolis)).
- **The accept–reject kernel** — the general kernel of a proposal matrix and an acceptance matrix, with a Markov criterion. Both the Metropolis and the Metropolis–Hastings kernels are instances of it ([`TauCeti.acceptRejectKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/AcceptReject.html#TauCeti.acceptRejectKernel)).
- **The column-minimum bound** — Dobrushin's coefficient is at most one minus the sum of the column minima. This is the tool 4.2 needs to bound a block of Metropolis kernels ([`ProbabilityTheory.Kernel.dobrushinCoeff_le_one_sub_sum_iInf`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.dobrushinCoeff_le_one_sub_sum_iInf)).

### Roadmap coverage

**Layer 3** is done: 3.1, 3.2 and 3.3 have all landed. **Layer 1** is done except for one item of 1.1, the row-overlap formula `δ(κ) = 1 − min Σ_z min(κ(x,{z}), κ(y,{z}))`. The zero characterisation, `δ(κ) = 0` exactly when all rows agree ([`tvBetweenStarts_one_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.tvBetweenStarts_one_eq_zero_iff)), is now recorded as landed. The column-minimum bound, the contraction 1.2 and submultiplicativity 1.3 are proved. **Layer 4** is partial. 4.1 is done: the kernel is Markov, reversible and stationary for `π_β`, and at `β = 0` it equals the proposal. A search of the tree finds neither the block bound 4.2 nor the convergence theorem 4.3. **Layer 2** is untouched: a search finds no inhomogeneous products, no weak or strong ergodicity and no Isaacson–Madsen theorem.

## The frontier

- **Inhomogeneous products (2.1) and the block criterion (2.2)** — define `P_(m,n)`, then prove Chapman–Kolmogorov and that `n ↦ δ(P_(m,n))` is nonincreasing. After that comes the block characterisation of weak ergodicity. Submultiplicativity for lists and the contraction are already available.
- **The block bound for Metropolis kernels (4.2)** — bound the column-`z` entries of a product of `r` Metropolis kernels along proposal-graph paths, then apply the column-minimum bound. Both inputs are in place.
- **The Isaacson–Madsen theorem (2.3)** — strong ergodicity from weak ergodicity plus summable variation of the stationary laws. It waits on 2.1 and 2.2.
- **The row-overlap formula (1.1)** — the last Layer 1 item, and no later layer depends on it. Two ingredients are in the tree: total variation on a countable space as a sum over points ([`tvDist_eq_tsum_abs_singleton`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.tvDist_eq_tsum_abs_singleton)) and Scheffé's overlap identity for two laws ([`integral_min_rnDeriv_eq_one_sub_tvDist_div_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/RNDeriv.html#MeasureTheory.integral_min_rnDeriv_eq_one_sub_tvDist_div_two)).
- **Convergence under logarithmic cooling (4.3)** — the summit. It combines 2.2, 2.3, 3.2, 3.3, 4.1 and 4.2. Of these, 3.2, 3.3 and 4.1 are proved.
