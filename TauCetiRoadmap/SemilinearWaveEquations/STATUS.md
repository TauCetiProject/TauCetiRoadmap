<!--tauceti-status:v1 {"roadmap":"SemilinearWaveEquations","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Duhamel equivalence for the power forcing, energy API, finite speed of propagation (§1.2), scattering predicate and constant profiles, nonlinear scaling, Lorentz invariance","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"everything except Nirenberg's example: commuting vector fields, Klainerman–Sobolev, small data in d ≥ 4, the null-condition theorem","state":"partial"},{"id":"Layer 7","remaining":"John's theorem (§7.1); Kato's endpoint q = (d+1)/(d−1), the ∫∂ₜu(0) = 0 case and the classical-solution corollary","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"§10.1–§10.3 (energy solutions of Pu = |u|^p, blow-up below and at the Strauss exponent) and the one-dimensional global theory of §10.4","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"706d22b5c2f9ecf5b0087001d2ec2ee395eeeaa3ecc2c77d2a4a6cc9ec4241a5","roadmap":"SemilinearWaveEquations","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: SemilinearWaveEquations

This file documents the status of the SemilinearWaveEquations roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 1 has its solution concept, the Duhamel characterization for continuous forcing and the scattering profiles. Kato's blow-up theorem is proved away from its endpoint, which opens Layer 7 and, in one dimension, Layer 10. Local well-posedness, energy conservation, the Morawetz estimate, the critical theory, the vector-field method and Klein–Gordon decay have not begun.

### Named results

- **Kato's blow-up theorem** — in dimension `d` with `(d − 1)(q − 1) < 2`, a real `C²` function vanishing outside the forward cone `‖x‖ ≤ R + t`, with positive initial velocity integral, cannot solve `Pu = |u|^q` for all positive times ([`not_forall_waveOp_eq_abs_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/KatoBlowup.html#TauCeti.not_forall_waveOp_eq_abs_rpow)). It is also proved for the inequality `A|u|^q ≤ Pu`. The endpoint `q = (d + 1)/(d − 1)` is not covered.
- **Kato's blow-up in one space dimension** — in `d = 1` the same conclusion holds for every `q > 1` ([`not_forall_waveOp_eq_abs_rpow_of_finrank_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/KatoBlowup.html#TauCeti.not_forall_waveOp_eq_abs_rpow_of_finrank_eq_one)), which is the blow-up half of §10.4.
- **Energy solutions are Duhamel solutions** — for continuous `L²`-valued forcing, a pair `(u, v)` is an energy-class solution exactly when `u` satisfies Duhamel's formula ([`isNLWSolution_iff_eqOn_waveDuhamelSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.isNLWSolution_iff_eqOn_waveDuhamelSolution)). The power-nonlinearity forcing is not yet covered.
- **The profile norm identity** — the squared `L²` norms of the two wave profiles of energy data add up to twice the squared data norm ([`norm_waveProfile_one_sq_add_norm_waveProfile_neg_one_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.norm_waveProfile_one_sq_add_norm_waveProfile_neg_one_sq)). For Schwartz data that norm is `2(‖∇f‖₂² + ‖g‖₂²)`.
- **Nirenberg's transformation** — `Pu = Q₀(u, u)` has a `C²` solution with given data exactly when the corresponding free wave stays positive ([`exists_waveOp_eq_nullFormQ₀_iff_exists_pos_freeWave`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Nirenberg.html#TauCeti.exists_waveOp_eq_nullFormQ₀_iff_exists_pos_freeWave)). This is one of Layer 6's acceptance examples.

### Notable definitions and infrastructure

- **Energy-class solutions** ([`IsNLWSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.IsNLWSolution)) — the object that Layers 2–5 and §9.3 make statements about. Translation and gluing are not yet proved.
- **Wave profiles** ([`waveProfile`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.waveProfile)) — the half-wave Fourier profiles that §1.3's notion of scattering is built on.
- **Kato's ordinary differential inequality** ([`not_forall_mul_rpow_le_of_linear_growth`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/KatoInequality.html#TauCeti.not_forall_mul_rpow_le_of_linear_growth)) — a linearly growing `F` cannot satisfy `F″ ≥ C(R + t)^{−k}F^q` on a half-line when `k < q + 1`. It drives §7.2 and §10.4. Its endpoint `k = q + 1` is open.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 has the definition, the power nonlinearity, the space-time exponent and the Duhamel equivalence for continuous forcing. It lacks the equivalence for the nonlinear forcing, the energy API, and translation and gluing.
- §1.2 has neither the local energy identity nor finite speed of propagation.
- §1.3 has the profiles and their norm identity and the linear scaling of the propagators. It lacks the scattering predicate, constant profiles along free waves, nonlinear scaling and Lorentz invariance.

**Layers 6, 7 and 10 are partial, each in a narrow sense.**
- Layer 6 has only Nirenberg's example.
- Layer 7 has Kato's theorem (§7.2) below the endpoint for cone-supported `C²` functions, but not John's theorem (§7.1).
- Layer 10 has the one-dimensional blow-up of §10.4 under `∫ g > 0`. It lacks the one-dimensional global theory and §10.1–§10.3: energy solutions of `Pu = |u|^p`, and blow-up below and at the Strauss exponent.

**Layers 2–5, 8, 9 and 11 are untouched.** Nothing has landed for local well-posedness, energy conservation, the Morawetz estimate, the critical theory, Klein–Gordon equations, decay and scattering, or small data above the Strauss exponent.

## The frontier

- **Kato's endpoint and second hypothesis** — prove the critical case `k = q + 1` of Kato's Lemma 2. That gives `q = (d + 1)/(d − 1)` in §7.2. Separately, add the alternative datum condition `∫ ∂_t u(0) = 0`, `∫ u(0) ≠ 0`.
- **Finite speed of propagation for `C²` solutions (§1.2)** — the local energy identity on truncated cones and the domain-of-dependence statement,. It is also what turns Kato's theorem into the classical-solution statements `not_exists_isClassicalSolution_of_integral_pos` and `not_exists_isClassicalSolution_of_finrank_eq_one`. Those also need §2.4's `IsClassicalSolution`, which is not in the tree.
- **The full §1.1 equivalence and the energy** — extend the Duhamel characterization to `F = −m²u − μ|u|^{p−1}u` for `1 < p ≤ p*` by approximation. Then add the gradient norm, the potential term and the energy, with finiteness and continuity on `H¹ × L²`.
- **Scattering and constant profiles** — define scattering in `Ḣ¹ × L²` through `waveProfile`, and prove that a free wave's profiles do not depend on `t`.
- **Subcritical local well-posedness (§2.1)** — maximal solutions with the blow-up alternative for `p < p*`, by contraction using the forced Strichartz estimate. It waits on the full §1.1 equivalence.
