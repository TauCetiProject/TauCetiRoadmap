<!--tauceti-status:v1 {"roadmap":"HiddenMarkovModels","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditional independence of the observation record jointLaw_map_prefix with its condDistrib (1.2), and the finite-dimensional densities jointLaw_prefix_apply (1.3)","state":"partial"},{"id":"Layer 2","remaining":"jointLaw_map_obs (2.1), the filter and normalizer recursion (2.2), and the filter and prediction as conditional laws (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cac3f67b7a9c9adb8dd3b7af1320e91c0c5cca3862b5caf2a5f583deb651996e","roadmap":"HiddenMarkovModels","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: HiddenMarkovModels

This file documents the status of the HiddenMarkovModels roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The model, its joint density and the forward algorithm are done, and the path law now exists, with its Markov structure and one-step conditional laws. What is missing in Layers 1 and 2 is the conditional independence of the observation record, the finite-dimensional densities, the observation density and everything about the filter. Smoothing, Viterbi decoding, Baum–Welch estimation and filter stability have not begun.

### Named results

- **The hidden states form a Markov chain** — under the path law, the state process is the Markov chain with the model's initial law and transition kernel, so the state at time `n` has the initial law moved `n` steps ([`HMM.jointLaw_map_states`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.jointLaw_map_states)).
- **The Markov property of the pair chain, with its conditional laws** — the pairs up to time `n` extend to time `n + 1` by the pair kernel ([`HMM.jointLaw_map_prefix_succ`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.jointLaw_map_prefix_succ)); hence, given the past, the next state follows the transition law of the current state, and the next observation, given also the next state, follows that state's emission law ([`HMM.condDistrib_obs_succ_ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.condDistrib_obs_succ_ae_eq)).
- **Correctness of the forward recursion** — the forward variable at time `t` and state `s` is the sum of the joint density over all state paths ending at `s`, so the likelihood is the sum of the joint density over every path ([`HMM.forward_eq_tsum`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.forward_eq_tsum)).
- **The matrix form of the likelihood** — on a finite state space the likelihood is the row of initial weights times the ordered product of transition-times-diagonal-emission matrices, times the all-ones vector ([`HMM.likelihood_eq_matrix`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood_eq_matrix)).
- **Dominated emission laws are densities** — every family of emission laws dominated by a σ-finite reference measure is the emission family of a model, with Radon–Nikodym derivatives as densities ([`HMM.withDensity_ofMeasure_dens`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM.withDensity_ofMeasure_dens)).

### Notable definitions and infrastructure

- **The model and its joint density.** [`HMM`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM) packages initial and transition laws with emission densities against a common reference measure, serving finite alphabets and Gaussian emissions alike; [`HMM.jointDensity`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM.jointDensity) is the integrand every later identity is stated with.
- **The path law** [`HMM.jointLaw`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.jointLaw), built from the [emission kernel](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.emitKernel) and the [pair kernel](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.pairKernel) as a Markov chain law on `ℕ → S × Y`. Every probabilistic statement of Layers 2, 3 and 6 is about this measure.
- **Posteriors of hidden records as derivatives.** On one full-measure set of observation records, every finite hidden record has conditional probability equal to the Radon–Nikodym derivative of its observed subprobability measure ([`HMM.condDistrib_hiddenRecord_apply_singleton_ae_eq_rnDeriv`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/ObservedPosterior.html#TauCeti.HMM.condDistrib_hiddenRecord_apply_singleton_ae_eq_rnDeriv)). Computing that derivative as joint density over likelihood would give the conditional law of the state path in 3.2.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done. Item 1.2 is done except the conditional independence of the whole observation record given the state record (`jointLaw_map_prefix`, with its `condDistrib` form); only the single-time statement, [the observation at time `n` given the states](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/PathLaw.html#TauCeti.HMM.condDistrib_obs_states_ae_eq), is in place. The finite-dimensional densities of 1.3 (`jointLaw_prefix_apply`) are absent. Layer 2 is partial: 2.1 is done except `jointLaw_map_obs`, which waits on 1.3, and the filter recursion (2.2) and the conditional-law statements of 2.3 are absent. Layers 3 to 6 (smoothing, decoding, Baum–Welch, forgetting of the initial law) are untouched. The posterior lemma above is groundwork for 3.2, not one of its milestones.

## The frontier

- **The filter recursion (2.2)** — define the filter and normalizers and prove `filter_succ` and `likelihood_eq_prod_normalizer`, with the zero and infinite likelihood cases as the README specifies. It is pure `ℝ≥0∞` algebra on top of 2.1.
- **Conditional independence and finite-dimensional densities (1.2, 1.3)** — `jointLaw_map_prefix`, the observation record given the state record as the product of emission laws, then `jointLaw_prefix_apply` and `jointLaw_map_obs` to close 2.1. The path law they need is now in place; the density statements assume a σ-finite reference measure.
- **The backward variable and the forward–backward identity (3.1)** — the backward recursion, its sum-over-paths form and `tsum_forward_mul_backward`. The deterministic parts need only 2.1.
- **The Viterbi recursion (4.1)** — the max-product and max-sum variables and their identification with the largest joint density over paths; this needs only the joint density of 1.1.
- **The filter and prediction as conditional laws (2.3)** — needs 2.2 and 1.3; the Radon–Nikodym form of hidden-record posteriors is a likely ingredient.
