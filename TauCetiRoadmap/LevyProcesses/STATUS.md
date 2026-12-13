<!--tauceti-status:v1 {"roadmap":"LevyProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 in triplet form, finite-dimensional and path-law uniqueness (1.3), existence in law (1.4), Poisson/drift Checks and the non-càdlàg example","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1e3868bda462d71d065f923d84545b5fa5b8c204dfea7b336922200a45ad55db","roadmap":"LevyProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: LevyProcesses

This file documents the status of the LevyProcesses roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partly done. Both definitions are in place, and so is the formula for the law at time `t`, stated through a distinguished logarithm rather than a Lévy triplet. Uniqueness is proved only for the laws at single times, and existence has not begun. Layers 2–5, covering small times, subordinators, martingales and the strong Markov property, are untouched.

### Named results

- **The law at time t** ([`IsLevyProcessInLaw.charFun_map_eq_cexp_mul_distLog`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CharFun.html#TauCeti.IsLevyProcessInLaw.charFun_map_eq_cexp_mul_distLog)) — for a Lévy process in law, the characteristic function of `X_t` is `exp(t·L)`, where `L` is the distinguished logarithm of the characteristic function of `X_1`. This is the content of 1.2, but it is not yet in the roadmap's triplet form.
- **The law of X₁ determines each marginal** ([`IsLevyProcessInLaw.map_eval_eq`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CharFun.html#TauCeti.IsLevyProcessInLaw.map_eval_eq)) — two Lévy processes in law, on any two measure spaces, whose values at time `1` are equal in law are equal in law at every time. This is the first step of 1.3.
- **Brownian motion is a Lévy process** ([`IsLevyProcess.of_isBrownianReal`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcess.of_isBrownianReal)) — a Brownian motion with measurable coordinates is a Lévy process, and [a pre-Brownian motion is a Lévy process in law](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcessInLaw.of_isPreBrownianReal). This settles the first Check of 1.1.

### Notable definitions and infrastructure

- **Lévy process in law** ([`IsLevyProcessInLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcessInLaw)) — Sato's Definition 1.6, which imposes no condition on paths. It is the hypothesis of every law-level theorem in the roadmap. Its basic API already gives a probability measure, a Dirac law at time `0` and stationary increments.
- **Lévy process** ([`IsLevyProcess`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcess)) — a Lévy process in law with almost surely càdlàg paths, the setting of the path theorems in 2.2 and 3.1.
- **Multiplicativity of characteristic functions along time** ([`IsLevyProcessInLaw.charFun_map_add`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CharFun.html#TauCeti.IsLevyProcessInLaw.charFun_map_add)) — this identity, together with the fact that these characteristic functions have no zeros and vary continuously in time, carries the proof of 1.2. These lemmas will also be needed for any later passage to triplets.

### Roadmap coverage

Layer 1 is partial. 1.1 has both definitions and the Brownian Check, but the Poisson and drift Checks and the counterexample separating the two notions are missing. 1.2 is proved with the distinguished logarithm of the law of `X_1` in place of the exponent `ψ` of a given triplet. 1.3 is proved only for one-dimensional marginals, not for finite-dimensional or path laws. 1.4, existence on the path space, has not started. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **1.2 in triplet form** — if the law of `X_1` has triplet `T` with exponent `ψ`, then `charFun μ_t = exp(tψ)`. What remains is to identify `ψ` with the distinguished logarithm, using the uniqueness half of `existsUnique_distLog` from InfinitelyDivisibleLawsAndTriangularArrays §2.2 and continuity of `ψ`. Most of Layers 2–5 is stated in this form.
- **Uniqueness of path laws (1.3)** — finite-dimensional laws through the partial-sum map and independent increments, then uniqueness of projective limits. The one-dimensional step is done.
- **Remaining Layer 1 Checks** — the deterministic drift, the Poisson process as a Lévy process in law, and the modified Poisson process that is a Lévy process in law but not càdlàg.
- **Existence in law (1.4)** — a Lévy process in law with a given triplet on `ℝ≥0 → ℝ`. This needs §3.2 of InfinitelyDivisibleLawsAndTriangularArrays and Tau Ceti's countable Kolmogorov extension. Nothing has landed yet.
- **Small-time behaviour (2.1)** — `t⁻¹ E f(X_t) → ∫ f dν`. It depends on 1.2 in triplet form, on compound Poisson laws and on convergence through triplets (§4.1 of the infinitely divisible roadmap).
