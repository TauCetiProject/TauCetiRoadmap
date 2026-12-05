<!--tauceti-status:v1 {"roadmap":"MarkovChainMixing","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the absolute spectral gap and relaxation time (2.2), spectral mixing bounds (2.3), and the eigenvalue description of 1 - gamma (2.4)","state":"partial"},{"id":"Layer 3","remaining":"Cheeger's inequality (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the coupling bound for the lazy walk on the cycle (4.3)","state":"partial"},{"id":"Layer 5","remaining":"strong stationary times (5.2) and the hypercube and top-to-random bounds (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Glauber dynamics for colourings (6.2) and the error of time averages (6.4)","state":"partial"}],"readme_sha":"640ddb107754569ee4d73d30811ade40cdb8558412a276fd6f3d7c693de16667","roadmap":"MarkovChainMixing","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MarkovChainMixing

This file documents the status of the MarkovChainMixing roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (distances and mixing times) is done. Each of Layers 2 to 6 has its first item or two proved, so all five are partial. Path coupling and the bottleneck bound on mixing time are proved. The relaxation-time headline, Cheeger's inequality and the strong-stationary-time bound have not started.

### Named results

- **Path coupling (Bubley–Dyer)**: a kernel that shrinks the 1-Wasserstein distance by a factor `c` on a set of pairs, through which every other pair splits along a point between them, shrinks it by `c` for all laws ([`wassersteinEDist_comp_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PathCoupling.html#ProbabilityTheory.Kernel.wassersteinEDist_comp_le)). On a space whose distinct points are at distance at least 1, this gives `d(t) ≤ cᵗ · diam` ([`tvToStationary_le_pow_mul_diam`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PathCoupling.html#ProbabilityTheory.Kernel.tvToStationary_le_pow_mul_diam)).
- **Bottlenecks slow mixing**: for every stationary law, `t_mix(1/4) ≥ 1/(4Φ⋆)`, with no reversibility or irreducibility assumed ([`ceil_one_div_four_mul_bottleneckRatio_le_mixingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Bottleneck.html#ProbabilityTheory.Kernel.ceil_one_div_four_mul_bottleneckRatio_le_mixingTime)).
- **The ergodic theorem for finite chains**: from any initial law, the time averages of an irreducible chain converge almost surely to the stationary mean ([`ae_tendsto_inv_smul_sum_range_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Occupation/Ergodic.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_smul_sum_range_markovChainLaw)).
- **Spectral decomposition of a reversible chain**: a chain reversible for a law that charges every state has an orthonormal eigenbasis for the `π`-weighted inner product, and its `t`-step transition probabilities expand in that basis ([`exists_orthonormal_eigenbasis`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Spectral.html#ProbabilityTheory.Kernel.exists_orthonormal_eigenbasis)).
- **Total variation by coupling**: half the total variation distance is the least probability that the two coordinates of a coupling differ, and an optimal coupling attains it ([`isLeast_measureReal_ne_of_isCoupling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Coupling.html#TauCeti.isLeast_measureReal_ne_of_isCoupling)).

### Notable definitions and infrastructure

- **The mixing time** ([`mixingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.mixingTime)) takes values in `ℕ∞`, so a chain that never mixes has mixing time `⊤`. It is tied to the distance to stationarity by an exact criterion, so every later bound on `d(t)` immediately gives a bound on mixing time.
- **The spectral gap** ([`spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap)) is defined variationally through the Dirichlet form. It comes with the Poincaré inequality, the comparison theorem, and the fact that the lazy chain halves it. These are the inputs Cheeger's inequality and the time-average bound need.
- **Markovian couplings** ([`IsMarkovCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Coupling/Basic.html#ProbabilityTheory.Kernel.IsMarkovCoupling)) come with the coupling inequality, the independent coupling, and the coalescing modification that keeps the two copies together once they meet. Concrete coupling arguments such as the walk on the cycle build on these.

### Roadmap coverage

Layer 1 is done: the coupling description of total variation (1.1), the distances `d` and `d̄` with all of 1.2, and the mixing time with the bound `t_mix(ε) ≤ ⌈log₂ ε⁻¹⌉ · t_mix(1/4)` (1.3). Layers 2 to 6 are partial:

- **Layer 2:** the symmetrization and spectral decomposition of 2.1 and the Dirichlet-form part of 2.4 are in. The absolute spectral gap (2.2) and the spectral mixing bounds (2.3) are missing, as is the eigenvalue description of `1 − γ` in 2.4. This window's material does not show whether the primitivity criterion of 2.1 exists.
- **Layer 3:** item 3.1 is done, and Cheeger's inequality (3.2) is not.
- **Layer 4:** items 4.1 and 4.2 are done, and the walk on the cycle (4.3) is not.
- **Layer 5:** separation distance (5.1) is done, including the reversible bound `s_x(2t) ≤ 1 − (1 − d̄(t))²`. Strong stationary times (5.2) and the hypercube and top-to-random examples (5.3) are not.
- **Layer 6:** Glauber dynamics (6.1) and the ergodic theorem (6.3) are done. Colourings (6.2) and the error of time averages (6.4) are not.

## The frontier

- **Cheeger's inequality (3.2)**: the upper bound `γ ≤ 2Φ⋆` only needs the Dirichlet form of an indicator, and both quantities are now defined. The lower bound `Φ⋆²/2 ≤ γ` needs the reduction to the reversible case and the eigenfunction of `1 − γ` from the unfinished part of 2.4.
- **Relaxation time (2.2, 2.3)**: the absolute spectral gap is not yet defined. With the spectral decomposition in place, the upper bound on `d(t)` mainly needs that definition, plus the criterion that the gap is positive exactly when the chain is aperiodic.
- **Glauber dynamics for colourings (6.2)**: both ingredients, path coupling and general Glauber dynamics, have landed. What remains is the colouring kernel and the one-step contraction estimate for the Hamming distance.
- **Strong stationary times (5.2, 5.3)**: separation distance is ready. The bound `s_x(t) ≤ P(τ > t)` waits on the multi-step Markov property relative to a filtration from MarkovChainsAndRenewal, Layer 1, item 1.
- **The error of time averages (6.4)**: the Poincaré inequality and the bound `γ ≤ 2` are in place. What remains is the variance bound for sums along the stationary chain and the Chebyshev step.
