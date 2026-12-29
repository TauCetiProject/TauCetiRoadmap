<!--tauceti-status:v1 {"roadmap":"HiddenMarkovModels","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: prediction condDistrib_state_eq_predict, the normalizer as a conditional density, and the time-zero filter as the posterior kernel","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"stability of the filter tsum_abs_filter_sub_le (6.2), which needs the backward kernels of 3.2","state":"partial"}],"readme_sha":"cac3f67b7a9c9adb8dd3b7af1320e91c0c5cca3862b5caf2a5f583deb651996e","roadmap":"HiddenMarkovModels","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HiddenMarkovModels

This file documents the status of the HiddenMarkovModels roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the model, its path law and its finite-dimensional densities) is done. Layer 2 is done except three conditional-law statements in 2.3: the filter recursion is proved, and the filter is identified as the conditional law of the present state. Layer 6 has its contraction lemma but not filter stability. Smoothing, Viterbi decoding and Baum–Welch estimation have not begun.

### Named results

- **The filter is the conditional law of the present state** — almost surely, the conditional probability that the state at time `t` is `s`, given the observations through time `t`, is the filter weight of `s`. A reduction to a σ-finite reference measure, which changes neither the path law nor the joint densities, supports the proof ([`HMM.condDistrib_state_ae_eq_filter`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/ConditionalLaw.html#TauCeti.HMM.condDistrib_state_ae_eq_filter)).
- **The normalized filter recursion** — the filter predicts with the transition law, weights by the new emission density and divides by the normalizer. The likelihood is the product of the normalizers, and this holds even when a likelihood vanishes ([`HMM.filter_succ`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Filter.html#TauCeti.HMM.filter_succ), [`HMM.likelihood_eq_prod_normalizer`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Filter.html#TauCeti.HMM.likelihood_eq_prod_normalizer)).
- **Conditional independence of the observations and the finite-dimensional densities** — given the states, the observations up to time `n` are independent with the emission laws of their states. For a σ-finite reference measure, the joint law of the two records therefore has the joint density, and the observations have the likelihood as their density ([`HMM.jointLaw_map_prefix`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PrefixLaw.html#TauCeti.HMM.jointLaw_map_prefix), [`HMM.jointLaw_map_obs`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PrefixLaw.html#TauCeti.HMM.jointLaw_map_obs)).
- **Correctness of the forward recursion** — the forward variable is the sum of the joint density over the state paths that end at a given state. On a finite state space the likelihood is also a product of transition-times-diagonal-emission matrices ([`HMM.forward_eq_tsum`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.forward_eq_tsum), [`HMM.likelihood_eq_matrix`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood_eq_matrix)).
- **Contraction under a minorization** — if every row of a transition family dominates `ε` times a fixed law, one step shrinks the `ℓ¹` distance between two mass functions by the factor `1 − ε` (van Handel, Lemma 5.2) ([`PMF.tsum_abs_bind_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/ProbabilityMassFunction/Minorization.html#PMF.tsum_abs_bind_sub_le)).

### Notable definitions and infrastructure

- **The model and its joint density.** [`HMM`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM) packages initial and transition laws with emission densities against a common reference measure, covering finite alphabets and Gaussian emissions alike. [`HMM.jointDensity`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM.jointDensity) is the integrand in which every later identity is stated.
- **The path law** [`HMM.jointLaw`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.jointLaw), the Markov chain of state–observation pairs on `ℕ → S × Y`. Under it the hidden states form [the Markov chain of the model](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.jointLaw_map_states), and every conditional-law statement of Layers 2, 3 and 6 is about this measure.
- **Posteriors of hidden records as derivatives.** On one full-measure set of observation records, every finite hidden record has conditional probability equal to the Radon–Nikodym derivative of its observed subprobability measure ([`HMM.condDistrib_hiddenRecord_apply_singleton_ae_eq_rnDeriv`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/ObservedPosterior.html#TauCeti.HMM.condDistrib_hiddenRecord_apply_singleton_ae_eq_rnDeriv)). This is groundwork for the conditional law of the state path in 3.2.

### Roadmap coverage

Layer 1 is done: models and joint densities (1.1), the path law with its conditional laws and the conditional independence of the observation record (1.2), and the finite-dimensional densities (1.3). Layer 2 is partial. 2.1 and 2.2 are done, and 2.3 has the filter as a conditional law. Still missing from 2.3 are prediction (`condDistrib_state_eq_predict`), the normalizer as the conditional density of the next observation, and the time-zero filter as Mathlib's posterior kernel. Layer 6 is partial: 6.1 is done and filter stability (6.2) is absent. Layers 3, 4 and 5 (smoothing, decoding and Baum–Welch) are untouched. A search of the tree finds no backward, Viterbi or auxiliary-function declarations.

## The frontier

- **Prediction and the rest of 2.3** — the `k`-step prediction as a conditional law, the normalizer as a conditional density, and the time-zero posterior kernel. The README's route for prediction is induction on `k` from the filter statement and the one-step state law of 1.2, both now in place.
- **The backward variable and the forward–backward identity (3.1)** — the backward recursion, its sum-over-paths form and `tsum_forward_mul_backward`. This needs only 2.1, which is done.
- **Baum's inequality (5.1)** — define the auxiliary function and prove `auxiliary_sub_le` by Jensen's inequality for the logarithm. It needs only 1.1 and `forward_eq_tsum`, so it can start before smoothing. The update and monotonicity (5.2, 5.3) wait on 3.2.
- **The Viterbi recursion (4.1)** — the max-product and max-sum variables and their identification with the largest joint density over paths. This needs only the joint density of 1.1.
- **Stability of the filter (6.2)** — the geometric bound `ε⁻² (1 − ε²)^(k − l)` on the distance between two filters. The contraction of 6.1 is ready, but the route runs through the backward kernels of 3.2, which do not yet exist.
