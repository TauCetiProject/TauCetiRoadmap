<!--tauceti-status:v1 {"roadmap":"MarkovChainMixing","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the criterion of 2.1 that the transition matrix is primitive exactly when the chain is irreducible and aperiodic is not established","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"strong stationary times (5.2) and the hypercube and top-to-random separation bounds (5.3)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"640ddb107754569ee4d73d30811ade40cdb8558412a276fd6f3d7c693de16667","roadmap":"MarkovChainMixing","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: MarkovChainMixing

This file documents the status of the MarkovChainMixing roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headline theorems are proved: relaxation time, Cheeger's inequality and path coupling. Layers 1, 3, 4 and 6 are done. Layer 2 is done except for one criterion that the supplied material does not show. Layer 5 has separation distance but nothing yet on strong stationary times, so the fourth headline has not started.

### Named results

- **The relaxation-time bounds**: for a chain with positive absolute spectral gap, `(t_rel − 1) log(1/(2ε)) ≤ t_mix(ε)` holds for any stationary law ([`ceil_inv_absSpectralGap_sub_one_mul_log_le_mixingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RelaxationTime.html#ProbabilityTheory.Kernel.Invariant.ceil_inv_absSpectralGap_sub_one_mul_log_le_mixingTime)). For irreducible reversible chains, `t_mix(ε) ≤ ⌈t_rel (½ log(1/π_min) + log(1/(2ε)))⌉` ([`mixingTime_le_ceil_inv_absSpectralGap_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RelaxationTime.html#ProbabilityTheory.Kernel.IsReversible.mixingTime_le_ceil_inv_absSpectralGap_mul)).
- **Cheeger's inequality**: for every stationary law, `Φ⋆²/2 ≤ γ ≤ 2Φ⋆` ([`bottleneckRatio_sq_div_two_le_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Cheeger.html#ProbabilityTheory.Kernel.Invariant.bottleneckRatio_sq_div_two_le_spectralGap), [`spectralGap_le_two_mul_bottleneckRatio`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Cheeger.html#ProbabilityTheory.Kernel.Invariant.spectralGap_le_two_mul_bottleneckRatio)), with no reversibility or irreducibility assumed. Together with `t_mix(1/4) ≥ 1/(4Φ⋆)`, this completes the bottleneck headline.
- **Path coupling (Bubley–Dyer)**: a kernel that contracts the 1-Wasserstein distance on a set of pairs, through which every other pair splits along a point between them, contracts it for all laws ([`wassersteinEDist_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PathCoupling.html#ProbabilityTheory.Kernel.wassersteinEDist_comp_le)). This gives `d(t) ≤ cᵗ · diam`.
- **The Gelfand limit of the distance to stationarity**: for every irreducible chain, `d(t)^(1/t)` tends to the largest modulus of an eigenvalue other than `1` ([`tendsto_tvToStationary_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/SpectralRadius.html#ProbabilityTheory.Kernel.Invariant.tendsto_tvToStationary_rpow)). This is more general than the source, which assumes reversible aperiodic chains.
- **The error of Markov chain Monte Carlo averages** (Levin–Peres, Theorem 12.21): after a burn-in of `t_mix(ε/2)` steps, a time average of a reversible chain over `t` steps lies within `η` of the stationary mean with probability at least `1 − ε` once `4 Var_π f ≤ η² ε γ t` ([`measureReal_timeAverage_deviation_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/TimeAverage.html#ProbabilityTheory.Kernel.IsReversible.measureReal_timeAverage_deviation_le)).

### Notable definitions and infrastructure

- **The absolute spectral gap** ([`absSpectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AbsoluteSpectralGap.html#ProbabilityTheory.Kernel.absSpectralGap)) is `1 − λ⋆`, read off the complex spectrum of the transition matrix. For an irreducible chain it is positive exactly when the chain is aperiodic ([`absSpectralGap_pos_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AbsoluteSpectralGap.html#ProbabilityTheory.Kernel.absSpectralGap_pos_iff)). Its reciprocal is the relaxation time of the first headline.
- **The spectral gap** ([`spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap)) is defined variationally through the Dirichlet form. For an irreducible reversible chain, `1 − γ` is identified as the greatest real eigenvalue other than `1`. Cheeger's inequality and the Monte Carlo error bound are both stated in terms of it.
- **Markovian couplings** ([`IsMarkovCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Coupling/Basic.html#ProbabilityTheory.Kernel.IsMarkovCoupling)) come with the coupling inequality. The concrete coupling bounds, such as the one for the walk on the cycle, rest on them.

### Roadmap coverage

- **Layers 1, 3, 4 and 6 are done.** Layer 4 now includes the bound `4t · d(t) ≤ n²` for the lazy walk on the cycle with any drift ([`tvToStationary_cycleWalk_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/LazyCycle.html#TauCeti.Probability.tvToStationary_cycleWalk_le)). Layer 6 now includes rapid mixing of Glauber dynamics for colourings when `q > 2Δ` ([`tvToStationary_coloringGlauber_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/Coloring/Mixing.html#SimpleGraph.tvToStationary_coloringGlauber_le)) and both parts of 6.4.
- **Layer 2** has all of 2.2, 2.3 and 2.4, and the spectral decomposition of 2.1. The supplied material still does not show the criterion in 2.1 that the transition matrix is primitive exactly when the chain is irreducible and aperiodic.
- **Layer 5** has separation distance (5.1). Strong stationary times (5.2) and the hypercube and top-to-random bounds (5.3) are untouched.

## The frontier

- **Strong stationary times (5.2)**: the bound `s_x(t) ≤ P(τ > t)`, and the remark `P(τ ≤ t, X_t = y) = P(τ ≤ t) π(y)` that leads to it. This waits on the multi-step Markov property relative to a filtration, from MarkovChainsAndRenewal, Layer 1, item 1.
- **The hypercube and top-to-random shuffle (5.3)**: both kernels, and the bound `n (1 − 1/n)^t` on separation through the coupon-collector time. This depends on 5.2.
- **The primitivity criterion (2.1)**: prove that the transition matrix is `Matrix.IsPrimitive` exactly when the chain is irreducible and aperiodic, or confirm that it already exists. Neither this window nor earlier reports show it.
