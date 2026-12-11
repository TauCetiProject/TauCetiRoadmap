<!--tauceti-status:v1 {"roadmap":"MarkovChainMixing","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the criterion of 2.1 that the transition matrix is primitive exactly when the chain is irreducible and aperiodic is not established","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.3: the hypercube walk and top-to-random shuffle, with separation bounds n(1 − 1/n)^t via the coupon-collector time","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"31c5c3141038fd05e76cd83cf385a007841e2c94e0e9da058a17300dfa52afe5","roadmap":"MarkovChainMixing","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: MarkovChainMixing

This file documents the status of the MarkovChainMixing roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are proved: relaxation time, Cheeger's inequality, path coupling and strong stationary times. Layers 1, 3, 4 and 6 are done. Layer 2 is done except for one criterion that the supplied material does not show. Layer 5 now has strong stationary times but not yet its two worked examples, the hypercube and the top-to-random shuffle.

### Named results

- **The relaxation-time bounds**: for a chain with positive absolute spectral gap, `(t_rel − 1) log(1/(2ε)) ≤ t_mix(ε)` holds for any stationary law ([`ceil_inv_absSpectralGap_sub_one_mul_log_le_mixingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RelaxationTime.html#ProbabilityTheory.Kernel.Invariant.ceil_inv_absSpectralGap_sub_one_mul_log_le_mixingTime)). For irreducible reversible chains, `t_mix(ε) ≤ ⌈t_rel (½ log(1/π_min) + log(1/(2ε)))⌉` ([`mixingTime_le_ceil_inv_absSpectralGap_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RelaxationTime.html#ProbabilityTheory.Kernel.IsReversible.mixingTime_le_ceil_inv_absSpectralGap_mul)), along with the simpler form `⌊t_rel log(1/(ε π_min))⌋₊` ([`mixingTime_le_floor_inv_absSpectralGap_mul_log`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RelaxationTime.html#ProbabilityTheory.Kernel.IsReversible.mixingTime_le_floor_inv_absSpectralGap_mul_log)).
- **Cheeger's inequality**: for every stationary law, `Φ⋆²/2 ≤ γ ≤ 2Φ⋆` ([`bottleneckRatio_sq_div_two_le_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Cheeger.html#ProbabilityTheory.Kernel.Invariant.bottleneckRatio_sq_div_two_le_spectralGap), [`spectralGap_le_two_mul_bottleneckRatio`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Cheeger.html#ProbabilityTheory.Kernel.Invariant.spectralGap_le_two_mul_bottleneckRatio)), with no reversibility or irreducibility assumed.
- **Path coupling (Bubley–Dyer)**: a kernel that contracts the 1-Wasserstein distance on a set of pairs, through which every other pair splits along a point between them, contracts it for all laws ([`wassersteinEDist_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PathCoupling.html#ProbabilityTheory.Kernel.wassersteinEDist_comp_le)). This gives `d(t) ≤ cᵗ · diam`.
- **The strong stationary time bound** (Levin–Peres, Lemma 6.12): if `π` is invariant and charges every state, the separation distance of a chain from `π` is at most the probability that a strong stationary time has not yet occurred, `s_x(t) ≤ P(τ > t)` ([`sepDist_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongStationaryTime.html#TauCeti.Probability.IsStrongStationaryTime.sepDist_le)). The total-variation form, Proposition 6.11, is [`tvDist_pow_apply_div_two_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongStationaryTime.html#TauCeti.Probability.IsStrongStationaryTime.tvDist_pow_apply_div_two_le).
- **The error of Markov chain Monte Carlo averages** (Levin–Peres, Theorem 12.21): after a burn-in of `t_mix(ε/2)` steps, a time average of a reversible chain over `t` steps lies within `η` of the stationary mean with probability at least `1 − ε` once `4 Var_π f ≤ η² ε γ t` ([`measureReal_timeAverage_deviation_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/TimeAverage.html#ProbabilityTheory.Kernel.IsReversible.measureReal_timeAverage_deviation_le)).

### Notable definitions and infrastructure

- **The absolute spectral gap** ([`absSpectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AbsoluteSpectralGap.html#ProbabilityTheory.Kernel.absSpectralGap)) is `1 − λ⋆`, read off the complex spectrum of the transition matrix. For an irreducible chain it is positive exactly when the chain is aperiodic. Its reciprocal is the relaxation time.
- **The spectral gap** ([`spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap)) is defined variationally through the Dirichlet form. Cheeger's inequality and the Monte Carlo error bound are both stated in terms of it.
- **Strong stationary times** ([`IsStrongStationaryTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongStationaryTime.html#TauCeti.Probability.IsStrongStationaryTime)) are stopping times of a filtration, possibly infinite, at which the chain's position has law `π` independently of the time. The definition is stated for sets, and it is equivalent to the version for single states on countable spaces. This is the interface the hypercube and shuffle examples of 5.3 will use.

### Roadmap coverage

- **Layers 1, 3, 4 and 6 are done.** These cover the distances and mixing time, the bottleneck bound and Cheeger's inequality, couplings with path coupling and the cycle walk, and Glauber dynamics with colourings, the ergodic theorem and the time-average error.
- **Layer 2** has all of 2.2, 2.3 and 2.4, including the Gelfand limit `d(t)^(1/t) → λ⋆` for every irreducible chain ([`tendsto_tvToStationary_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/SpectralRadius.html#ProbabilityTheory.Kernel.Invariant.tendsto_tvToStationary_rpow)), and the spectral decomposition of 2.1. The supplied material still does not show the criterion in 2.1 that the transition matrix is primitive exactly when the chain is irreducible and aperiodic.
- **Layer 5** has separation distance (5.1) and strong stationary times (5.2), including Remark 6.8. The hypercube walk and top-to-random shuffle of 5.3 are untouched.

## The frontier

- **The hypercube and top-to-random shuffle (5.3)**: define both kernels, exhibit their strong stationary times, and prove the separation bound `n (1 − 1/n)^t` through the coupon-collector tail. This leads to `t_mix(ε) ≤ ⌈n log n + n log(1/ε)⌉₊`. Everything it rests on in 5.2 is now in place.
- **The primitivity criterion (2.1)**: prove that the transition matrix is `Matrix.IsPrimitive` exactly when the chain is irreducible and aperiodic, or confirm that it already exists. Neither this window nor earlier reports show it.
