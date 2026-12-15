<!--tauceti-status:v1 {"roadmap":"TimeReversalOfMarkovChains","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reverse Markov property chainPath_map_reverseIndex (1.2) and uniqueness of the reversed kernels","state":"partial"},{"id":"Layer 2","remaining":"the posterior involution, the stationary path-law reversal (2.1) and the path-law criterion isReversible_iff_map_reverseIndex_eq (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"b4d55a519e1023af35d4eca7be8b7ee776308a5d20fbe17ea17115c0ddbc4a96","roadmap":"TimeReversalOfMarkovChains","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: TimeReversalOfMarkovChains

This file documents the status of the TimeReversalOfMarkovChains roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The continuous-time half is done: Layer 3 (the propagator of time-dependent rates) and Layer 4 (reversing them) are both done. The discrete-time half is partial. The path law and Bayes' formula at atoms are in place, but the reverse Markov property is not, and neither are the stationary path-law results that rest on it.

### Named results

- **The reversed chain is driven by the reversed rates** — for rates that are Q-matrices on `[0, T]` and positive marginals, the Bayes transition matrices of the reversed chain start at the identity, solve the forward equation of the reversed rates and are stochastic ([`reversedTransition_forward_and_mem_rowStochastic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedTransition_forward_and_mem_rowStochastic)).
- **Time reversal of time-dependent rates** — the reversed rates are again Q-matrices, and the marginals read backwards solve their forward equation ([`isQMatrix_reversedRate_and_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.isQMatrix_reversedRate_and_hasDerivWithinAt)).
- **The Kolmogorov equations for time-dependent rates** — for continuous rates the propagator `P(s, t)` satisfies the [forward equation](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.hasDerivAt_propagator_right) in `t` and the [backward equation](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.hasDerivAt_propagator_left) in `s`, and it is a [stochastic matrix](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.propagator_mem_rowStochastic) forward in time when the rates are Q-matrices.
- **The posterior criterion for reversibility** — a Markov kernel is reversible for a finite measure `π` exactly when `π` is invariant and the posterior under `π` agrees with the kernel `π`-almost everywhere ([`isReversible_iff_invariant_and_ae_eq_posterior`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Reversibility.html#ProbabilityTheory.Kernel.isReversible_iff_invariant_and_ae_eq_posterior)).
- **Bayes' formula at atoms** — at an observation of positive marginal mass, the posterior mass of a parameter atom is its joint mass with the observation divided by that marginal mass ([`posterior_apply_singleton_eq_div`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.posterior_apply_singleton_eq_div)).

### Notable definitions and infrastructure

- **The propagator** ([`propagator`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.propagator)) is the Dyson series of the shifted rates. It has the [composition law](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.propagator_mul_propagator) for times in any order and depends only on the rates between its two times. Through [uniqueness on intervals](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Propagator.html#TauCeti.Probability.eq_vecMul_propagator), every marginal flow `p′ = p Q` is a propagator applied to its initial value.
- **The finite path law** ([`chainPath`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ChainPath.html#TauCeti.Probability.chainPath)) describes a chain with step-dependent kernels. It has the expected marginals, consecutive-pair laws, restriction to shorter horizons and agreement with the homogeneous trajectory law. This is the object that the reverse Markov property will reverse.
- **Matrix rate reversal** ([`Matrix.reversedRate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate)) transposes and reweights the off-diagonal rates and then corrects the diagonal. It is also expressed as a [conjugated transpose](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.diagonal_mul_reversedRate).

### Roadmap coverage

- **Layers 3 and 4: done.** Every Layer 3 target is in: the propagator, the forward and backward equations, uniqueness on intervals and stochasticity. The one exception is the 3.1 bullet identifying this propagator with the Dirac-scattering propagator, which is not a published statement. Its consequences, composition and locality, are proved. In Layer 4, both 4.1 and 4.2 are in, and the reversed transition function is also identified with the propagator of the reversed rates on `[0, T]`.
- **Layer 1: partial.** The path law and its marginals (1.1) and Bayes' formula at atoms (1.3) are in the tree. The reverse Markov property (1.2) is missing, and so is the uniqueness of the reversed kernels.
- **Layer 2: partial.**
  - From 2.1, the posterior's invariance and the stationary Bayes identity are in. The atom formula follows from 1.3 once invariance rewrites the denominator, but it has no statement of its own. The involution and the stationary path-law reversal are missing.
  - From 2.2, the swap-symmetry and posterior criteria are in. The path-law criterion is missing.

## The frontier

- **The reverse Markov property (1.2).** Still needed: `chainPath_map_reverseIndex`, which says the reversed path law is the chain of posterior kernels started from the time-`T` law, together with uniqueness of the reversed kernels. Its inputs are in place: the path law, the consecutive-pair law and Bayes' formula at atoms. This is the roadmap's central theorem.
- **Reversal is an involution (2.1).** Still needed: `(κ†π)†π = κ` `π`-almost everywhere for invariant `π`. It depends on no other layer.
- **The stationary chain read backwards (2.1).** Still needed: `chainPath_map_reverseIndex_of_invariant`. It is blocked on 1.2.
- **Reversibility as reversal invariance of the path law (2.2).** Still needed: `isReversible_iff_map_reverseIndex_eq` for invariant `π` and `T ≥ 1`. It is blocked on 1.2 and the stationary reversal.
- **Identifying the two propagators (3.1).** Still needed: a published statement that `v ↦ v ᵥ* propagator Q s t` is the Dirac-scattering propagator. Nothing downstream in this roadmap needs it now.
