<!--tauceti-status:v1 {"roadmap":"TimeReversalOfMarkovChains","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chainPath and marginals, the reverse Markov property chainPath_map_reverseIndex, and Bayes' formula at atoms","state":"untouched"},{"id":"Layer 2","remaining":"involution and atom formula of the posterior, stationary path-law reversal, and the path-law criterion for reversibility","state":"partial"},{"id":"Layer 3","remaining":"the Dyson-series propagator, its forward and backward equations, eq_vecMul_propagator, and stochasticity","state":"untouched"},{"id":"Layer 4","remaining":"the reversed transition function of 4.2, which needs the Layer 3 propagator","state":"partial"}],"readme_sha":"b4d55a519e1023af35d4eca7be8b7ee776308a5d20fbe17ea17115c0ddbc4a96","roadmap":"TimeReversalOfMarkovChains","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: TimeReversalOfMarkovChains

This file documents the status of the TimeReversalOfMarkovChains roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two pieces are done: the posterior criterion for reversibility (Layer 2.2) and the reversal of time-dependent rates at the level of the forward equation (Layer 4.1). The rest of Layers 2 and 4 is partial. Layer 1 (path laws and the reverse Markov property) and Layer 3 (the propagator) have not begun.

### Named results

- **The posterior criterion for reversibility** — a Markov kernel is reversible for a finite measure `π` exactly when `π` is invariant and the posterior kernel under `π` agrees with the kernel `π`-almost everywhere ([`isReversible_iff_invariant_and_ae_eq_posterior`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Reversibility.html#ProbabilityTheory.Kernel.isReversible_iff_invariant_and_ae_eq_posterior)).
- **Detailed balance as swap symmetry** — a finite kernel satisfies detailed balance for `π` exactly when its two-time law `π ⊗ₘ κ` is unchanged by exchanging the two coordinates ([`isReversible_iff_map_swap_compProd_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Invariance.html#ProbabilityTheory.Kernel.isReversible_iff_map_swap_compProd_eq)).
- **The stationary reversed kernel** — if `π` is invariant for a Markov kernel, its posterior under `π` also leaves `π` invariant ([`Invariant.posterior`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.Kernel.Invariant.posterior)), and their two-time laws are swaps of each other ([`Invariant.compProd_posterior_eq_map_swap`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.Kernel.Invariant.compProd_posterior_eq_map_swap)).
- **Time reversal of time-dependent rates** — suppose the rates are Q-matrices on `[0, T]` and a positive solution `p` of `p′ = p Q` is given. Then the reversed rates are Q-matrices, and `s ↦ p (T − s)` solves the forward equation of the reversed rates ([`isQMatrix_reversedRate_and_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.isQMatrix_reversedRate_and_hasDerivWithinAt)).

### Notable definitions and infrastructure

- **Matrix rate reversal** ([`Matrix.reversedRate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate)) transposes the off-diagonal rates, reweights them by a mass vector and sets the diagonal so that each row sums to zero. Its lemmas say three things: reversal [negates the velocity](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.vecMul_reversedRate) `p ᵥ* Q`; Metzler matrices [reverse to Q-matrices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.IsMetzler.isQMatrix_reversedRate); and at a stationary law [the diagonal is unchanged](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RateReversal.html#Matrix.reversedRate_apply_self_of_vecMul_eq_zero). Together these give the stationary checks of 4.1 directly.
- **Time-dependent reversed rates** ([`reversedRate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.reversedRate)) apply the matrix reversal at the reflected time. They are [continuous on `[0, T]`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RateReversal.html#TauCeti.Probability.continuousOn_reversedRate), which the uniqueness argument of 4.2 will need.

### Roadmap coverage

- **Layer 1 and Layer 3: untouched.** Nothing has landed for path laws and marginals (1.1), the reverse Markov property (1.2), Bayes' formula at atoms (1.3), or the Dyson-series propagator and its uniqueness and stochasticity (3.1–3.3).
- **Layer 2: partial.**
  - From 2.1, the invariance of the posterior and the stationary Bayes identity are in. The involution, the atom formula and the stationary path-law reversal are still missing.
  - From 2.2, the first two criteria are in. The third, reversal invariance of the stationary path law, is still missing.
- **Layer 4: partial.** 4.1 is done. The reversed transition function of 4.2 has not been started.

## The frontier

- **Bayes' formula at atoms (1.3).** `posterior_apply_singleton_eq_div` is self-contained: it needs only Mathlib's Bayes identity evaluated on a rectangle. It would immediately give the pointwise formula for the stationary reversed kernel in 2.1.
- **Reversal is an involution (2.1).** That `(κ†π)†π = κ` holds `π`-almost everywhere should follow from Mathlib's `posterior_posterior` together with invariance, and needs no other layer.
- **Path laws and the reverse Markov property (1.1–1.2).** `chainPath`, `chainMarginal`, `reversedKernel` and `chainPath_map_reverseIndex` are the roadmap's central theorem, and none of them exists yet. Two Layer 2 targets depend on them: the stationary reversed chain of 2.1 and the path-law criterion of 2.2.
- **The propagator (Layer 3).** Define the propagator from the Dyson series, then prove the forward and backward equations, evolution of marginals on intervals (`eq_vecMul_propagator`) and stochasticity. None of this has started.
- **The reversed transition function (4.2).** This is blocked on Layer 3: it needs the backward equation, `eq_vecMul_propagator` and stochasticity. The reversed rates and their continuity are already in place.
