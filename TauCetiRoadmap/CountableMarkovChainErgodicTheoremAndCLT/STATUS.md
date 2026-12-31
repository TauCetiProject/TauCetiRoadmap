<!--tauceti-status:v1 {"roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"65f4d37fde164d8d85062385411a30ed4fa0274b0680ab58c04f73af0f839a28","roadmap":"CountableMarkovChainErgodicTheoremAndCLT","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: CountableMarkovChainErgodicTheoremAndCLT

This file documents the status of the CountableMarkovChainErgodicTheoremAndCLT roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. The ratio limit theorem and the strong law, the first-entrance solution of the Poisson equation with the constancy of integrable harmonic functions, the regenerative variance with its Poisson forms and its vanishing criterion, the central limit theorem from every initial law and the autocovariance formula are all proved for chains on countable state spaces. What is left is a few of the README's worked counterexamples.

### Named results

- **The central limit theorem for countable Markov chains** — for an irreducible chain with invariant probability `π`, if the sum of `|f − E_π f|` over one return cycle to `x` is square integrable, then from every initial law `n^{-1/2}(S_n − n E_π f)` converges in law to a centred Gaussian of variance `σ²_x(f)`. Aperiodicity is not assumed, and the variance may vanish ([`Invariant.tendstoInDistribution_markovChainLaw_of_memLp_cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Regenerative.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw_of_memLp_cycleSum)).
- **The ratio limit theorem** — on an irreducible chain recurrent at a state, with an invariant measure `μ` that may be infinite, the ratio of the partial sums of two `μ`-integrable functions tends almost surely to the ratio of their integrals, from every initial law. With `μ = π` this is the strong law, which is also proved with infinite mean ([`Invariant.ae_tendsto_sum_div_sum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_sum_div_sum)).
- **The Poisson equation by first-entrance sums** — for `π`-integrable Banach-valued `f`, the expected sum of `f − E_π f` before the first entrance to `x` solves `ĝ − P ĝ = f − E_π f` ([`Invariant.poissonSolution_sub_integral`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation/FirstEntrance.html#ProbabilityTheory.Kernel.Invariant.poissonSolution_sub_integral)). Integrable harmonic functions are constant, for any nonzero finite invariant measure ([`Invariant.exists_eq_const_of_isHarmonic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Harmonic.html#ProbabilityTheory.Kernel.Invariant.exists_eq_const_of_isHarmonic)).
- **When the regenerative variance vanishes** — `σ²_x(f) = 0` exactly when the centred function is a coboundary `u(y) − u(z)` along every transition of positive probability. The centred sums are then increments `u(X_0) − u(X_n)` of a function of the state ([`Invariant.regenerativeVariance_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RegenerativeVariance.html#ProbabilityTheory.Kernel.Invariant.regenerativeVariance_eq_zero_iff)).
- **The autocovariance formula** — if the Poisson solution is square integrable for `π` and the series of stationary autocovariances converges, not necessarily absolutely, then `σ²_x(f) = γ_0 + 2 Σ_{k≥1} γ_k`, without aperiodicity ([`Invariant.regenerativeVariance_eq_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RegenerativeVariance/Autocovariance.html#ProbabilityTheory.Kernel.Invariant.regenerativeVariance_eq_add_two_mul)).

### Notable definitions and infrastructure

- **The regenerative variance**, `π{x}` times the expected square of the centred sum over one return cycle. The central limit theorem shows it does not depend on `x`, and on a finite chain it equals the asymptotic variance defined through the fundamental matrix ([`regenerativeVariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RegenerativeVariance.html#ProbabilityTheory.Kernel.regenerativeVariance), [`Invariant.regenerativeVariance_eq_asymptoticVariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RegenerativeVariance/Finite.html#ProbabilityTheory.Kernel.Invariant.regenerativeVariance_eq_asymptoticVariance)).
- **Cycle and entrance sums**, a function summed along the path up to the first return to `x` or the first entrance to it. Together with the cycle formula they turn integrals against invariant measures into expectations over one excursion, and they carry every route in Layers 2 and 3 ([`cycleSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CycleSum.html#TauCeti.Probability.cycleSum), [`entranceSum`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/EntranceSum.html#TauCeti.Probability.entranceSum)).
- **Anscombe's theorem**, the central limit theorem with a random number of summands. It is what moves the classical central limit theorem from the excursion sums to the path ([`tendstoInDistribution_inv_sqrt_mul_sum_sub_of_tendstoInMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/RandomIndex.html#ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub_of_tendstoInMeasure)).

### Roadmap coverage

All three layers are done: Layer 1 (1.1 and 1.2, with the infinite-mean case), Layer 2 (2.1 to 2.4) and Layer 3 (3.1 and 3.2). Most of the README's examples are also in the library: the success-run chain, from its strong laws through its central limit theorem; the symmetric integer walk, with the checks that recurrence and `∫ g ≠ 0` are needed; and the two-state chain's variance `42/125`.

## The frontier

- **The coboundary chain and the descending chain of 2.4.** A search of the index finds neither the three-state chain on which `f = (0, 1, −1)` has `σ² = 0`, nor the chain with jump probabilities `j⁻³/ζ(3)`. The second one shows that the vanishing criterion and the central limit theorem need the square-integrability hypothesis.
- **The square integrability of the Poisson solution in 3.2.** The README's check that the moment hypothesis does not make `ĝ_x` square integrable, the descending chain with jumps proportional to `j⁻⁴`, is not in the index. As in the README, the theorem assumes this square integrability separately.
- **The periodic path `a – b – c`.** Its closed-form checks are not found in the index: `σ²_b = 1/8` for the indicator of `a`, the binomial computation of 3.1, and `σ² = γ_0 = 1/2` in 3.2. These are examples only; no milestone depends on them.
