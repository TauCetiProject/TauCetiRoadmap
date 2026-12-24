<!--tauceti-status:v1 {"roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ratio limit theorem ae_tendsto_sum_div_sum (assembling excursions from every initial law) and the strong law 1.2 with its infinite-mean case","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"65f4d37fde164d8d85062385411a30ed4fa0274b0680ab58c04f73af0f839a28","roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: CountableMarkovChainErgodicTheoremAndCLT

This file documents the status of the CountableMarkovChainErgodicTheoremAndCLT roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its regenerative ingredients but not its theorems. The cycle formula for an arbitrary invariant measure, a strong law for excursion sums and the finiteness of invariant masses are proved. The ratio limit theorem and the strong law on a countable state space are not. Layers 2 and 3 (the Poisson equation, the regenerative variance and the central limit theorem on a countable state space) have not begun. Their finite-state counterparts, which the README cites, are already in the library.

### Named results

- **The cycle formula against an invariant measure.** On an irreducible chain recurrent at `x`, every invariant measure `μ`, finite or infinite, integrates a `μ`-integrable function to `μ{x}` times its expected sum over one return cycle from `x`. This turns integrals against `μ` into expectations of cycle sums, and it holds for null recurrent chains too ([`Invariant.integral_eq_measureReal_smul_integral_cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.Invariant.integral_eq_measureReal_smul_integral_cycleSum); for `[0, ∞]`-valued functions, [`Invariant.lintegral_eq_mul_lintegral_cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.Invariant.lintegral_eq_mul_lintegral_cycleSum)).
- **The cycle formula.** At a recurrent state, the expected cycle sum of a function integrable for the cycle occupation measure is its integral against that measure ([`IsRecurrent.integral_cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.IsRecurrent.integral_cycleSum)).
- **The strong law for excursion sums.** At a recurrent state of a countable chain, this is the almost-sure limit of the averages of the sums of a Banach-valued, cycle-integrable function over successive excursions. It is the excursion step of the route to the ratio limit theorem ([`IsRecurrent.ae_tendsto_inv_smul_sum_excursion`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#ProbabilityTheory.Kernel.IsRecurrent.ae_tendsto_inv_smul_sum_excursion)).
- **The infinite-mass dichotomy.** If an invariant measure of an irreducible chain gives one state infinite mass, it gives every state infinite mass and integrates only the zero function. So the hypothesis `∫ g dμ ≠ 0` of the ratio limit theorem forces `0 < μ{x} < ∞` ([`Invariant.eq_zero_of_integrable_of_apply_singleton_eq_top`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Reachability.html#ProbabilityTheory.Kernel.Invariant.eq_zero_of_integrable_of_apply_singleton_eq_top)).

### Notable definitions and infrastructure

- **The cycle sum** of a function along a path: its sum over the times before the first return to `x`. This is the roadmap's `cycleSum x h`, and its integrability, measurability and almost-everywhere congruence for the cycle occupation measure are in place ([`cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#TauCeti.Probability.cycleSum)). The companion first-entrance sum `entranceSum`, which Layer 2 needs, is not yet defined.

### Roadmap coverage

Layer 1 is partial. The cycle formula, the bounds `0 < μ{x} < ∞` and the excursion strong law from its route are proved. The ratio limit theorem 1.1 itself and the strong law 1.2, including its infinite-mean case, are not. Layer 2 is untouched: the index holds no first-entrance Poisson solution, no constancy theorem for integrable harmonic functions on a countable space, and no regenerative variance. Layer 3 is untouched: the index holds no countable-state central limit theorem and no autocovariance formula. On a finite state space the strong law, the Poisson equation and Gordin's central limit theorem are already in the library, as the README records ([`Invariant.tendstoInDistribution_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw)).

## The frontier

- **The ratio limit theorem (1.1).** What remains is the assembly. Start from an arbitrary initial law and use the strong Markov property at the first entrance to `x`. Then split the partial sums at the visits to `x` into an initial piece, whole excursions and a last partial excursion bounded by an excursion sum of `|h|`, and divide by the number of visits. The cycle formula, the mass bounds and the excursion strong law are now available.
- **The strong law with infinite mean (1.2).** This is a monotone truncation argument on top of 1.1, and it is blocked only by 1.1.
- **Integrable harmonic functions are constant (2.2).** The route needs only martingale convergence and the infinitely many visits of a recurrent chain, not 1.1, so it can start now.
- **The first-entrance Poisson solution (2.1).** This needs the entrance sum and `poissonSolution`, then first-step conditioning. It uses the cycle formula, which is in place, and the positivity of `P_x(H_y < T_x⁺)` from the route of 1.1.
- **The regenerative variance and the central limit theorem (2.3, 3.1).** These come after 2.1. The central limit theorem also needs the excursion decomposition of 1.1 and the random-index argument with Kolmogorov's maximal inequality.
