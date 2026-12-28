<!--tauceti-status:v1 {"roadmap":"RandomTelegraphProcess","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1: the two-state parity process and the product formula for its finite-dimensional laws (needs ContinuousTimeMarkovChains 2.2)","state":"partial"},{"id":"Layer 3","remaining":"3.3 for an independent random initial sign; the characteristic function (3.4); the diffusive limit (3.5)","state":"partial"}],"readme_sha":"56e3518484b89ab6d164670c21ddfb4cf1dfedb6e34a84fea1074786421445ac","roadmap":"RandomTelegraphProcess","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: RandomTelegraphProcess

This file documents the status of the RandomTelegraphProcess roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The telegraph process itself is built, with its moments, the shape of its law, the first-switch equation and Kac's first-order system. Kac's telegraph equation holds only for a deterministic initial direction. Three parts have not begun: the two-state process with its finite-dimensional laws (2.1), the characteristic function (3.4) and the diffusive limit (3.5).

### Named results

- **Moments of the telegraph position** — for independent exponential holding times of rate `a` and an independent initial sign, `E X_t = c E[σ] (1 − e^(−2at))/(2a)` and `E X_t² = (c²/a)(t − (1 − e^(−2at))/(2a))`. The velocity has correlations `c² e^(−2a|u − s|)`. ([`integral_telegraphPosition`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Moments.html#TauCeti.Probability.integral_telegraphPosition), [`integral_telegraphPosition_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Moments.html#TauCeti.Probability.integral_telegraphPosition_sq))
- **The law of the position** — two Dirac atoms, from the paths that never switch, plus an absolutely continuous measure carried by the open interval between them. For a sign that is almost surely `±1`, the sign only has to be independent of the first holding time. ([`exists_map_telegraphPosition_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Law.html#TauCeti.Probability.exists_map_telegraphPosition_eq))
- **The first-switch equation** — conditioning on the first reversal gives `E f(x + X^c_t) = e^(−at) f(x + ct) + ∫₀ᵗ a e^(−as) E f(x + cs + X^(−c)_(t−s)) ds` for bounded measurable `f`. ([`integral_comp_telegraphPosition_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/FirstSwitch.html#TauCeti.Probability.integral_comp_telegraphPosition_eq))
- **Kac's first-order system** — for `C¹` functions `f`, `∂_t u_c = c E f′(x + X^c_t) + a (u_(−c) − u_c)`, where `u_c(t, x) = E f(x + X^c_t)`. ([`hasDerivWithinAt_integral_comp_telegraphPosition`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/KacSystem.html#TauCeti.Probability.hasDerivWithinAt_integral_comp_telegraphPosition))
- **Kac's telegraph equation, deterministic start** — for `C²` functions `f` and initial sign `1`, the time derivative `v_c` of `u_c` satisfies `∂_t v_c = c² E f″(x + X^c_t) − 2a v_c`, at every signed speed `c`. ([`hasDerivWithinAt_telegraph_equation_one`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Equation.html#TauCeti.Probability.hasDerivWithinAt_telegraph_equation_one))

### Notable definitions and infrastructure

- **Telegraph velocity and position**: [`telegraphVelocity`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Basic.html#TauCeti.Probability.telegraphVelocity) is `c σ (−1)^(N_t)`, and [`telegraphPosition`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Basic.html#TauCeti.Probability.telegraphPosition) is its integral. Both come with joint measurability, continuity and the Lipschitz bound, and Fubini needs these to move expectations inside time integrals.
- **The first-switch decomposition**: [after the first switch the particle continues as the telegraph process with speed `−c`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Basic.html#TauCeti.Probability.telegraphPosition_eq_add_telegraphPosition_sub), driven by the shifted holding times. This is the pathwise identity behind the first-switch equation, and through it Kac's system.
- **The Poisson parity moment**: [`E[(−1)^N] = e^(−2r)`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Basic.html#ProbabilityTheory.HasLaw.integral_neg_one_pow_poissonMeasure) for a Poisson variable. The moment formulas use it in place of the roadmap's route through the two-state process, so 2.2 did not have to wait for 2.1.

### Roadmap coverage

Layer 1 (1.1) is done. Layer 2 is partial. 2.2 (the definitions, measurability, bounds and both moment formulas) and 2.3 (the decomposition of the law into atoms and an absolutely continuous part) are done. 2.3 is stated existentially, as [`exists_map_telegraphPosition_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Telegraph/Law.html#TauCeti.Probability.exists_map_telegraphPosition_eq), not under the README's name. 2.1 is untouched: a search of the library finds no two-state parity process and no product formula for its laws. Layer 3 is partial. 3.1 and 3.2 are done. 3.3 is proved for the start `σ = 1` at every signed speed, which covers both deterministic directions, but not for an independent random sign. A search finds no characteristic function of the position (3.4) and no diffusive limit (3.5).

## The frontier

- **Kac's theorem for a random initial sign (3.3)**: what remains is the mixture step. Write `u = p u_c + (1 − p) u_(−c)` using the independence of `σ`, and identify the time derivative with `E[V_t f′(x + X_t)]`. Then state the equation `u_tt + 2a u_t = c² u_xx` with the initial data `u(0, x) = f(x)` and `u_t(0, x) = c E[σ] f′(x)`. The deterministic-start equation and the space derivatives are already in place.
- **The characteristic function (3.4)**: apply 3.3 to `cos(ξ·)` and `sin(ξ·)`, then use uniqueness for the resulting linear ODE. This needs the random-sign form of 3.3, or at least its two deterministic cases mixed together.
- **The diffusive limit (3.5)**: convergence in distribution to the Gaussian of variance `st` follows from 3.4 by Lévy's continuity theorem, which the roadmap takes from Mathlib.
- **Finite-dimensional laws of the two-state process (2.1)**: define the parity process and prove the product formula for its laws. The identification step needs the characterisation of stochastic semigroups as `exp(tQ)` (ContinuousTimeMarkovChains 2.2), and a search of the library still finds no such result. Nothing else in the roadmap is waiting on 2.1, because the moments went another way.
