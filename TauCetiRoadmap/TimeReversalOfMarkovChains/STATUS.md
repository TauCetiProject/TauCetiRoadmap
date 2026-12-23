<!--tauceti-status:v1 {"roadmap":"TimeReversalOfMarkovChains","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a published statement identifying the propagator with the Dirac-scattering propagator (3.1); its consequences are proved","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"b4d55a519e1023af35d4eca7be8b7ee776308a5d20fbe17ea17115c0ddbc4a96","roadmap":"TimeReversalOfMarkovChains","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: TimeReversalOfMarkovChains

This file documents the status of the TimeReversalOfMarkovChains roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The discrete-time half now has the reverse Markov property and its stationary consequences, and the continuous-time half has the propagator of time-dependent rates and its reversal. Only one README statement has not been published: the identification in 3.1 of the propagator with the Dirac-scattering propagator. Its consequences are proved directly.

### Named results

- **The reverse Markov property** — take a chain with step-dependent Markov kernels on a standard Borel space and read it backwards from a horizon `T`. The result is the chain started from its time-`T` law whose steps are the Bayes posteriors of the forward kernels under the forward marginals ([`chainPath_map_reverseIndex_eq_chainPath_reversedKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/TimeReversal.html#TauCeti.Probability.chainPath_map_reverseIndex_eq_chainPath_reversedKernel)).
- **Time reversal of a stationary chain** — if `π` is invariant for `κ`, the stationary chain read backwards is the stationary chain of the posterior kernel of `κ` under `π` ([`chainPath_map_reverseIndex_of_invariant`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/TimeReversal.html#ProbabilityTheory.Kernel.chainPath_map_reverseIndex_of_invariant)).
- **Reversibility as time symmetry** — for an invariant law and any `T ≥ 1`, detailed balance holds exactly when the stationary path law up to `T` is unchanged by reversing time ([`isReversible_iff_chainPath_map_reverseIndex_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ChainPath.html#ProbabilityTheory.Kernel.isReversible_iff_chainPath_map_reverseIndex_eq)). This sits alongside the earlier criterion, under which a kernel is reversible exactly when it agrees almost everywhere with its own posterior.
- **Time reversal of time-dependent rates** — suppose the rates are Q-matrices on `[0, T]` and the marginals are positive. Then the reversed rates are again Q-matrices, and the marginals read backwards solve their forward equation ([`isQMatrix_reversedRate_and_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.isQMatrix_reversedRate_and_hasDerivWithinAt)).
- **The reversed chain is driven by the reversed rates** — the Bayes transition matrices of the reversed chain start at the identity, solve the forward equation of the reversed rates and are stochastic ([`reversedTransition_forward_and_mem_rowStochastic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedTransition_forward_and_mem_rowStochastic)).

### Notable definitions and infrastructure

- **The finite path law** ([`chainPath`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ChainPath.html#TauCeti.Probability.chainPath)) is the law of a chain with step-dependent kernels up to a horizon. It has the expected marginals and consecutive-pair laws, and it restricts correctly to shorter horizons. It is the object that every discrete-time reversal statement reverses.
- **The propagator** ([`propagator`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.propagator)) is the Dyson series of the shifted rates. It satisfies the [forward](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.hasDerivAt_propagator_right) and [backward](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.hasDerivAt_propagator_left) Kolmogorov equations and the composition law, and it is stochastic forward in time. Through [uniqueness on intervals](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.eq_vecMul_propagator), it carries every marginal flow `p′ = p Q`.
- **Uniform rates** ([`Matrix.uniformRate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UniformRate.html#Matrix.uniformRate)), `J − nI`, are the rates of discrete-state diffusion noising. Time-scaled by `β(t)`, they have a [closed-form propagator](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/UniformRates.html#TauCeti.Probability.propagator_smul_uniformRate). This makes the README's three-state uniform-noising example fully formal, including the reversed rate that blows up when the chain starts from a point mass.

### Roadmap coverage

- **Layers 1, 2 and 4: done.**
  - Layer 1 has the path law and its marginals (1.1), the reverse Markov property with the uniqueness of the reversed kernels (1.2), and Bayes' formula at atoms (1.3).
  - Layer 2 has the full 2.1 list: invariance of the posterior, the Bayes identity, the [involution](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.Kernel.Invariant.posterior_posterior), the atom formula and the stationary reversal. It also has all three reversibility criteria of 2.2: swap symmetry, the posterior criterion and the path-law criterion.
  - Layer 4 has 4.1 and 4.2. It also identifies the reversed transition function with the propagator of the reversed rates on `[0, T]`.
- **Layer 3: done, with one exception.** The tree has no published statement of the 3.1 bullet identifying the propagator with the Dirac-scattering propagator. The consequences that the identification was meant to deliver, composition and locality, are proved directly.

## The frontier

- **Identifying the two propagators (3.1).** What remains is a statement that `v ↦ v ᵥ* propagator Q s t` is the Dirac-scattering propagator `N_A(t, s)` for the coefficient `A(r) v = v ᵥ* Q(r)`. Nothing in this roadmap depends on it any longer, so it matters only for linking with DiracScatteringAndNonlinearFourierTransform.
- **The remaining README examples.** The cycles, the biased walk and uniform noising are formal. The tree has no posterior statements for the two-state chain of 1.1 or for the three-state Metropolis chains of Layer 2. These are checks, not milestones.
