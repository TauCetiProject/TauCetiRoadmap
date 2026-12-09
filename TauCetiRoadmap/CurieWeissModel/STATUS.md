<!--tauceti-status:v1 {"roadmap":"CurieWeissModel","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: the Curie–Weiss law, partition function and magnetisation, with the binomial decomposition, spin-flip symmetry and heat-bath formula","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"d354d8543a19fa81f4e7568ba3c4755d209b2f35bdbb3c89179a2c4f60928bc1","roadmap":"CurieWeissModel","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: CurieWeissModel

This file documents the status of the CurieWeissModel roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The deterministic half of the mean-field theory is in place: the free energy, pressure, rate function and spontaneous magnetisation are defined, and the mean-field equation is solved for every real `β` (Layer 2 is done). The Curie–Weiss law on `N` spins has not landed, and nothing probabilistic has begun: the thermodynamic limit, concentration and slow mixing are untouched.

### Named results

- **The solutions of the mean-field equation** — for every real `β`, the real solutions of `tanh(βm) = m` are exactly `−m*(β)`, `0` and `m*(β)`, collapsing to `0` alone when `β ≤ 1` ([`setOf_tanh_mul_eq_self`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.setOf_tanh_mul_eq_self), [`setOf_tanh_mul_eq_self_of_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.setOf_tanh_mul_eq_self_of_le_one)).
- **The minimisers of the free energy** — on `[−1, 1]` the free energy is minimised exactly at `±m*(β)`, so at `0` alone for `β ≤ 1` ([`isMinOn_freeEnergy_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.isMinOn_freeEnergy_iff)).
- **The phase transition at `β = 1`** — the spontaneous magnetisation is positive exactly when `β > 1` ([`spontaneousMagnetization_pos_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.spontaneousMagnetization_pos_iff)).
- **The critical bound `m*(β)² ≤ 3(β − 1)`** — the magnetisation vanishes continuously at the critical point, with the sharp constant, obtained from the cubic lower bound on `artanh` ([`spontaneousMagnetization_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.spontaneousMagnetization_sq_le); the roadmap's packaged form is [`spontaneousMagnetization_spec`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.spontaneousMagnetization_spec)).
- **The zero-field pressure** — `ψ(β, 0) = −f_β(m*(β))` for every real `β`, and at zero field the rate function vanishes on `[−1, 1]` exactly at `±m*(β)`, the input Layer 4 needs ([`pressure_zero_right_eq_neg_freeEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.pressure_zero_right_eq_neg_freeEnergy), [`rateFunction_zero_middle_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.rateFunction_zero_middle_eq_zero_iff)).

### Notable definitions and infrastructure

- **The mean-field free energy** — `f_β(m) = −βm²/2 − s(m)` with `s` the binary entropy of a `±1` spin of mean `m`; its derivative `artanh m − βm` on `(−1, 1)` turns the mean-field equation into a statement about critical points ([`freeEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/FreeEnergy.html#TauCeti.CurieWeiss.freeEnergy), [`deriv_freeEnergy_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/FreeEnergy.html#TauCeti.CurieWeiss.deriv_freeEnergy_eq_zero_iff)).
- **The pressure and rate function** — the variational pressure, attained on `[−1, 1]` and convex in the field, and the rate function, nonnegative there and zero exactly at the maximisers; these are the limits Layer 3 must reach ([`pressure`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/FreeEnergy.html#TauCeti.CurieWeiss.pressure), [`rateFunction`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/FreeEnergy.html#TauCeti.CurieWeiss.rateFunction)).
- **Inverse hyperbolic tangent estimates** — `x + x³/3 ≤ artanh x` on `[0, 1)` and strict convexity there, which carry both the uniqueness argument and the critical bound ([`Real.add_pow_three_div_three_le_artanh`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Artanh.html#Real.add_pow_three_div_three_le_artanh), [`Real.strictConvexOn_artanh`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Artanh.html#Real.strictConvexOn_artanh)).

### Roadmap coverage

Layer 2 is done: both 2.1 and 2.2 are proved, for every real `β`. Layer 1 is partial: 1.2 (free energy, pressure, rate function, spontaneous magnetisation and the listed API) is done, but 1.1, the Curie–Weiss law with its energy, partition function, magnetisation, binomial decomposition, spin-flip symmetry and heat-bath formula, has not landed. Layers 3, 4 and 5 are untouched.

## The frontier

- **The Curie–Weiss law (1.1)** — define the energy, the Gibbs law, the partition function and the magnetisation, and prove the binomial form of the law, spin-flip symmetry and the heat-bath formula. Every later layer waits on this; it uses the copied `spin`, `ising` and `gibbs` of QuantumOptimization and SimulatedAnnealing.
- **The thermodynamic limit of the pressure (3.1)** — `(1/N) log Z_N(β, h) → ψ(β, h)` via the elementary binomial–entropy estimate; the variational side is already in place, so only 1.1 and the counting remain.
- **Large deviations of the magnetisation on intervals (3.2)** — the limit `−inf_J` of the rate function for intervals with nonempty interior, from 3.1.
- **Exponential concentration at high and low temperature (4.1, 4.2)** — Layer 2 already supplies the zeros of the zero-field rate function, so these need only 3.2.
- **The exchangeable-pair bound (4.3) and slow Glauber mixing (5.1)** — both need 1.1 and MarkovChainMixing's Glauber dynamics; 5.1 also needs 3.1 and the bottleneck bound.
