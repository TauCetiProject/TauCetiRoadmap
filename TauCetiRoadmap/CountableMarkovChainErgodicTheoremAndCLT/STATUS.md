<!--tauceti-status:v1 {"roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"first-entrance Poisson solution 2.1, constancy of integrable harmonic functions 2.2, regenerative variance 2.3 and its vanishing criterion 2.4","state":"untouched"},{"id":"Layer 3","remaining":"the central limit theorem from every initial law 3.1 and the autocovariance formula for the variance","state":"untouched"}],"readme_sha":"65f4d37fde164d8d85062385411a30ed4fa0274b0680ab58c04f73af0f839a28","roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: CountableMarkovChainErgodicTheoremAndCLT

This file documents the status of the CountableMarkovChainErgodicTheoremAndCLT roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The ratio limit theorem, for any invariant measure, finite or not, and the strong law, including its infinite-mean case, are both proved from every initial law. Layers 2 and 3 have not begun on a countable state space: the Poisson equation, the regenerative variance and the central limit theorem. Their finite-state counterparts are in the library.

### Named results

- **The ratio limit theorem** — on an irreducible chain recurrent at a state, with an invariant measure `μ` that may be infinite, the ratio of the partial sums of two `μ`-integrable functions tends almost surely to the ratio of their integrals, from every initial law. This covers null recurrent chains such as the symmetric walk on `ℤ` ([`Invariant.ae_tendsto_sum_div_sum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_sum_div_sum); vector form [`Invariant.ae_tendsto_inv_sum_smul_sum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_sum_smul_sum)).
- **The strong law of large numbers on a countable state space** — if an irreducible chain has an invariant probability `π`, then `S_n/n → ∫ f dπ` almost surely, for every `π`-integrable Banach-valued `f` and every initial law. Aperiodicity is not assumed ([`Invariant.ae_tendsto_inv_smul_sum_range_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_smul_sum_range_markovChainLaw)).
- **The strong law with infinite mean** — for `f` with values in `[0, ∞]`, the averages tend to `∫ f dπ` in `[0, ∞]`, also when that integral is infinite ([`Invariant.ae_tendsto_inv_mul_sum_range_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_mul_sum_range_markovChainLaw)).
- **The cycle formula against an invariant measure** — every invariant measure `μ`, finite or not, integrates a `μ`-integrable function to `μ{x}` times its expected sum over one return cycle from `x`. Layers 2 and 3 will lean on this again ([`Invariant.integral_eq_measureReal_smul_integral_cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.Invariant.integral_eq_measureReal_smul_integral_cycleSum)).
- **The strong law for excursion sums** — at a recurrent state, the averages of a cycle-integrable function's sums over successive excursions converge almost surely ([`IsRecurrent.ae_tendsto_inv_smul_sum_excursion`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.IsRecurrent.ae_tendsto_inv_smul_sum_excursion)).

### Notable definitions and infrastructure

- **The cycle sum** of a function along a path, its sum up to the first return to `x`. Through the cycle formula it turns integrals against invariant measures into expectations over one excursion ([`cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#TauCeti.Probability.cycleSum)). The companion first-entrance sum `entranceSum`, which Layer 2 needs, is not in the index.
- **Restarting at the first entrance**: from any initial law, a property that holds almost surely for the chain started at `y` holds for the path after its first entrance to `y`. This moves point-started limits to arbitrary initial laws, and the central limit theorem of Layer 3 needs it in the same way ([`ae_shift_iterate_of_hittingAfter_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Visits.html#MeasureTheory.Measure.ae_shift_iterate_of_hittingAfter_eq)).
- **Cutting sums along a sequence at its visits**: deterministic identities and bounds that split a partial sum into an initial piece, whole return cycles and a last partial cycle. This decomposition is the one the central limit theorem's route reuses ([`sum_range_visitTime_eq_add_sum_excursion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExcursionProcess.html#TauCeti.sum_range_visitTime_eq_add_sum_excursion), [`norm_sum_range_sub_add_sum_excursion_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#TauCeti.norm_sum_range_sub_add_sum_excursion_le)).

### Roadmap coverage

Layer 1 is done: the ratio limit theorem 1.1 and the strong law 1.2, with its infinite-mean case, are proved. Layers 2 and 3 are untouched. A search of the index finds no `poissonSolution` or entrance sum, no constancy theorem for integrable harmonic functions on a countable space, no `regenerativeVariance` or criterion for it to vanish, and no countable-state central limit theorem or autocovariance formula. On a finite state space the Poisson equation through the fundamental matrix and Gordin's central limit theorem are already in the library, as the README records ([`Invariant.tendstoInDistribution_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw)).

## The frontier

- **Integrable harmonic functions are constant (2.2).** This can start now. It needs the martingale `u(X_n)` under the stationary chain, its L¹-bounded convergence, and the infinitely many visits to every state.
- **The first-entrance Poisson solution (2.1).** Define the entrance sum and `poissonSolution`, then condition on the first step. The cycle formula is in place. The positivity of `P_x(H_y < T_x⁺)` and the strong Markov step at `H_y` are still to be stated.
- **The regenerative variance (2.3) and when it vanishes (2.4).** Both need 2.1, then the expansion of the squared cycle sum by conditioning on the path up to each time.
- **The central limit theorem from every initial law (3.1).** This needs 2.3. The excursion decomposition and the restart at the first entrance are now available. The random-index argument with Kolmogorov's maximal inequality is still to be done.
- **The autocovariance formula for the variance (3.2).** This needs 2.1 and 2.3, and also square integrability of the Poisson solution for `π`.
