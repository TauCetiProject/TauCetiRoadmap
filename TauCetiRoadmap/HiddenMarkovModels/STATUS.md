<!--tauceti-status:v1 {"roadmap":"HiddenMarkovModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the path law jointLaw with its conditional laws (1.2) and the finite-dimensional densities jointLaw_prefix_apply (1.3)","state":"partial"},{"id":"Layer 2","remaining":"jointLaw_map_obs (2.1), the filter and normalizer recursion (2.2), and the filter and prediction as conditional laws (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cac3f67b7a9c9adb8dd3b7af1320e91c0c5cca3862b5caf2a5f583deb651996e","roadmap":"HiddenMarkovModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HiddenMarkovModels

This file documents the status of the HiddenMarkovModels roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definition of a hidden Markov model and its joint density (1.1) are done, and so is the deterministic half of the forward algorithm (2.1): forward variable, likelihood, sum over paths and matrix form. The path law, finite-dimensional densities and every conditional-law statement are still missing. So are the filter recursion, smoothing, Viterbi decoding, Baum–Welch estimation and filter stability.

### Named results

- **Correctness of the forward recursion** — the forward variable at time `t` and state `s` is the sum of the joint density over all state paths that end at `s` at time `t` ([`HMM.forward_eq_tsum`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.forward_eq_tsum)).
- **The likelihood as a sum over paths** — summing the forward variable over the states gives the sum of the joint density over every state path of the horizon, the textbook definition of the likelihood ([`HMM.likelihood_eq_tsum`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood_eq_tsum)).
- **The matrix form of the likelihood** — on a finite state space the likelihood is the row of initial weights times the ordered product of the matrices `A * D(y_{t+1})`, transition matrix times diagonal emission matrix, times the all-ones vector ([`HMM.likelihood_eq_matrix`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood_eq_matrix)).
- **Finiteness of the likelihood under bounded densities** — the likelihood is finite whenever, at each time, the emission densities at the observation are bounded over the states. This matters because on an infinite state space the likelihood can be infinite ([`HMM.likelihood_ne_top_of_bddAbove`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood_ne_top_of_bddAbove)).
- **Dominated emission laws are densities** — every family of emission laws dominated by a σ-finite reference measure is the family of emission laws of a model, with the Radon–Nikodym derivatives as densities ([`HMM.withDensity_ofMeasure_dens`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM.withDensity_ofMeasure_dens)).

### Notable definitions and infrastructure

- **The model** [`HMM`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM) packages initial and transition laws on the states with emission densities against a common reference measure. This one structure serves both finite alphabets, via counting measure, and continuous observations such as Gaussian emissions.
- **The joint density** [`HMM.jointDensity`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Basic.html#TauCeti.HMM.jointDensity) of a state path and an observation sequence up to a horizon. It comes with its one-step recursion and with measurability in the observation sequence and in finite observation records, which is the integrand the finite-dimensional densities of 1.3 will need.
- **The forward variable** [`HMM.forward`](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.forward) and the [likelihood](https://taucetiproject.org/docs/TauCeti/Probability/HiddenMarkovModel/Forward.html#TauCeti.HMM.likelihood), the quantities that the filter, the forward–backward identity and the Baum–Welch update are all stated in terms of.

### Roadmap coverage

Layer 1 is partial. Item 1.1 (models, joint densities, the `ofPMF` constructor and the realisation of dominated emission laws) is done. The path law of 1.2 (transition, emission and pair kernels, `jointLaw` and its conditional laws) is untouched, and so are the finite-dimensional densities of 1.3. Layer 2 is partial. Item 2.1 is done except for `jointLaw_map_obs`, which identifies the likelihood as the density of the observation record and waits on 1.3. The filter recursion (2.2) and the conditional-law statements of 2.3 are untouched. Layers 3 to 6 (smoothing, decoding, Baum–Welch and forgetting of the initial law) are untouched.

## The frontier

- **The filter recursion (2.2)** — define the filter and the normalizers, and prove the normalized recursion `filter_succ` and `likelihood_eq_prod_normalizer`. It is pure `ℝ≥0∞` algebra on top of 2.1, with the zero and infinite likelihood cases handled as the README specifies.
- **The backward variable and the forward–backward identity (3.1)** — the backward recursion, its sum-over-paths form and `tsum_forward_mul_backward`. The deterministic parts need only 2.1; the conditional-density reading needs 1.3.
- **The Viterbi recursion (4.1)** — the max-product and max-sum variables and their identification with the largest joint density over paths. This needs only the joint density of 1.1.
- **The path law (1.2)** — the emission and pair kernels, `jointLaw` as a Markov chain law on `ℕ → S × Y`, the hidden chain as its state marginal, and conditional independence of the observations. The README builds it on Tau Ceti's `markovChainLaw` API and `Kernel.ofPMF`. Every probabilistic statement in Layers 2, 3 and 6 waits on it.
- **Finite-dimensional densities (1.3) and the observation density** — `jointLaw_prefix_apply`, then `jointLaw_map_obs` to close 2.1. Both assume a σ-finite reference measure and need 1.2.
