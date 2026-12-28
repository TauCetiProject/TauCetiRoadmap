<!--tauceti-status:v1 {"roadmap":"TimeReversalOfMarkovChains","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a published statement identifying the propagator with the Dirac-scattering propagator (3.1); its consequences are proved","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"b4d55a519e1023af35d4eca7be8b7ee776308a5d20fbe17ea17115c0ddbc4a96","roadmap":"TimeReversalOfMarkovChains","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: TimeReversalOfMarkovChains

This file documents the status of the TimeReversalOfMarkovChains roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. Discrete time has the reverse Markov property and its stationary consequences. Continuous time has the propagator of time-dependent rates and its reversal, now worked out for constant rates as well. One README statement still has no published counterpart: the identification in 3.1 of the propagator with the Dirac-scattering propagator. The consequences it was meant to supply are proved directly.

### Named results

- **The reverse Markov property** — take a chain with step-dependent Markov kernels on a standard Borel space and read it backwards from a horizon `T`. It is the chain started from its time-`T` law whose steps are the Bayes posteriors of the forward kernels under the forward marginals ([`chainPath_map_reverseIndex_eq_chainPath_reversedKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/TimeReversal.html#TauCeti.Probability.chainPath_map_reverseIndex_eq_chainPath_reversedKernel)).
- **Reversibility as time symmetry** — for an invariant law and any `T ≥ 1`, detailed balance holds exactly when reversing time leaves the stationary path law up to `T` unchanged ([`isReversible_iff_chainPath_map_reverseIndex_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ChainPath.html#ProbabilityTheory.Kernel.isReversible_iff_chainPath_map_reverseIndex_eq)). It sits beside the posterior criterion, under which a kernel is reversible exactly when it agrees almost everywhere with its own posterior.
- **Time reversal of time-dependent rates** — if the rates are Q-matrices on `[0, T]` and the marginals are positive, then the reversed rates are again Q-matrices and the marginals read backwards solve their forward equation ([`isQMatrix_reversedRate_and_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.isQMatrix_reversedRate_and_hasDerivWithinAt)).
- **The reversed chain is driven by the reversed rates** — the Bayes transition matrices of the reversed chain start at the identity, solve the forward equation of the reversed rates and are stochastic ([`reversedTransition_forward_and_mem_rowStochastic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedTransition_forward_and_mem_rowStochastic)).
- **Reversibility of constant rates** — for constant rates with nonvanishing stationary masses `π`, the reversed transition function equals the forward propagator exactly when `Q` satisfies detailed balance for `π` ([`reversedTransition_const_eq_propagator_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedTransition_const_eq_propagator_iff)). Without detailed balance, the reversed transition function is still the [exponential of the reversed rates](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedTransition_const_eq_propagator_reversedRate).

### Notable definitions and infrastructure

- **The finite path law** ([`chainPath`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ChainPath.html#TauCeti.Probability.chainPath)) is the law of a chain with step-dependent kernels up to a horizon, with the expected marginals and consecutive-pair laws. Every discrete-time reversal statement reverses this object.
- **The propagator** ([`propagator`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.propagator)) is the Dyson series of the shifted rates. It satisfies the forward and backward Kolmogorov equations and the composition law, and it is stochastic forward in time. Through [uniqueness on intervals](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.eq_vecMul_propagator), it carries every marginal flow `p′ = p Q`.
- **Matrix rate reversal** ([`Matrix.reversedRate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate)) transposes and reweights the off-diagonal rates and then corrects the diagonal. It is now identified with the [conjugated transpose `D⁻¹ Qᵀ D`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate_eq_inv_diagonal_mul_transpose_mul) at a stationary law, and in general with that transpose minus a relative velocity on the diagonal. It is [its own reversal](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate_eq_self_iff) exactly under detailed balance.

### Roadmap coverage

- **Layers 1, 2 and 4: done.**
  - Layer 1 has the path law (1.1), the reverse Markov property with uniqueness of the reversed kernels (1.2) and Bayes' formula at atoms (1.3). It also has the two-state example with its posterior rows.
  - Layer 2 has the stationary reversal and the rest of 2.1, and all three reversibility criteria of 2.2. Its examples now include the [Metropolis chain as its own reversal](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Metropolis.html#TauCeti.posterior_metropolis).
  - Layer 4 has 4.1 and 4.2, the stationary constant-rate case and the README's Checks. Those Checks cover the non-reversible three-state chain, the self-reversing birth–death chain, the uniform-noising diagonal, and the failure of positivity at a point mass.
- **Layer 3: done, with one exception.** Its consequences, composition and locality, are proved directly, and so are the Checks that stochasticity needs both `s ≤ t` and zero row sums. What has no published statement is the 3.1 identification of the propagator with the Dirac-scattering propagator.

## The frontier

- **Identifying the two propagators (3.1).** What remains is a statement that `v ↦ v ᵥ* propagator Q s t` is the Dirac-scattering propagator `N_A(t, s)` for the coefficient `A(r) v = v ᵥ* Q(r)`. Nothing in this roadmap depends on it, so it matters only for linking with DiracScatteringAndNonlinearFourierTransform.
- **Downstream use.** The README leaves two things to consumers: discrete-state diffusion models built on Layer 4, and path-law divergences computed along the reversed chain of 1.2. Neither is in scope here.
