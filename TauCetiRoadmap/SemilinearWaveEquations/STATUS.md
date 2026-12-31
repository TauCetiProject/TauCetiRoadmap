<!--tauceti-status:v1 {"roadmap":"SemilinearWaveEquations","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Duhamel equivalence for the power forcing, translation and gluing, finite speed of propagation (§1.2), nonlinear scaling","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"everything except Nirenberg's example: commuting vector fields, Klainerman–Sobolev, small data in d ≥ 4, the null-condition theorem","state":"partial"},{"id":"Layer 7","remaining":"John's theorem (§7.1) and the classical-solution corollary of Kato's theorem, which needs §1.2 and §2.4","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"§10.1–§10.3 (energy solutions of Pu = |u|^p, blow-up below and at the Strauss exponent), the 1D global theory and classical corollary","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"706d22b5c2f9ecf5b0087001d2ec2ee395eeeaa3ecc2c77d2a4a6cc9ec4241a5","roadmap":"SemilinearWaveEquations","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SemilinearWaveEquations

This file documents the status of the SemilinearWaveEquations roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Kato's blow-up theorem (§7.2) is proved over its whole range for cone-supported `C²` functions. Layer 1 has its solution concept, the energy, scattering and Lorentz invariance, but not finite speed of propagation or the full Duhamel equivalence. Local well-posedness, energy conservation, the Morawetz estimate, the critical theory, the vector-field method and Klein–Gordon decay have not begun.

### Named results

- **Kato's blow-up theorem** — in dimension `d`, a real `C²` function that vanishes outside the forward cone `‖x‖ ≤ R + t` and whose initial velocity has positive integral cannot solve `Pu = |u|^q` for all positive times when `(d − 1)(q − 1) ≤ 2`. This includes Kato's endpoint `q = (d + 1)/(d − 1)` ([`not_forall_waveOp_eq_abs_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/KatoBlowup.html#TauCeti.not_forall_waveOp_eq_abs_rpow)). It is also proved for the inequality `A|u|^q ≤ Pu`, and in one dimension for every `q > 1`.
- **Kato's theorem under the alternative datum condition** — the same conclusion holds when `∫ ∂ₜu(0) ≥ 0` and the data are not both zero, which contains Kato's second hypothesis `∫ ∂ₜu(0) = 0`, `∫ u(0) ≠ 0` ([`not_forall_waveOp_eq_abs_rpow_of_integral_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/KatoBlowup.html#TauCeti.not_forall_waveOp_eq_abs_rpow_of_integral_nonneg)).
- **Lorentz invariance** — a `C²` solution of `Pu = G(u)` on a set `Ω` stays a solution, on the preimage of `Ω`, after composition with any linear isometry of the Minkowski form ([`eqOn_waveOp_curry_comp_of_mem_isometryGroup`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Lorentz.html#TauCeti.eqOn_waveOp_curry_comp_of_mem_isometryGroup)), and in particular after a boost.
- **Scattering is convergence to a free wave** — a curve in `Ḣ¹ × L²` has convergent wave profiles exactly when it approaches some free wave `S(t)w` in the energy norm ([`scattersInEnergySpace_iff_exists_tendsto_sub_wavePropagator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.HomogeneousH1.scattersInEnergySpace_iff_exists_tendsto_sub_wavePropagator)). The free wave is unique.
- **Energy solutions are Duhamel solutions** — for continuous `L²`-valued forcing, an energy-class curve solves the equation exactly when it satisfies Duhamel's formula ([`isNLWSolution_iff_eqOn_waveDuhamelSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/Energy/Solution.html#TauCeti.isNLWSolution_iff_eqOn_waveDuhamelSolution)). The power-nonlinearity forcing is not yet covered.

### Notable definitions and infrastructure

- **Energy-class solutions** ([`IsNLWSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/Energy/Solution.html#TauCeti.IsNLWSolution)) — the object that Layers 2–5 and §9.3 make statements about. Only restriction to subintervals is proved for it so far, not translation or gluing.
- **The energy** ([`NLW.energy`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/Energy/Basic.html#TauCeti.NLW.energy)) — finite and [continuous on `H¹ × L²`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/Energy/Basic.html#TauCeti.NLW.tendsto_energy) up to the energy-critical power, and coercive when `μ ≥ 0`. These are the inputs §3.1's conservation law and the global-existence arguments need.
- **Kato's ordinary differential inequality** ([`not_forall_mul_rpow_le_of_linear_growth`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/KatoInequality.html#TauCeti.not_forall_mul_rpow_le_of_linear_growth)) — a linearly growing `F` cannot satisfy `F″ ≥ C(R + t)^{−k}F^q` on a half-line when `k ≤ q + 1`. The case `k = q + 1` is Kato's Lemma 2. It drives §7.2 and §10.4.

### Roadmap coverage

**Layer 1 is partial.** §1.1 has the definition and the Duhamel equivalence for continuous forcing. It also has the gradient-norm API: finiteness [exactly on `H¹`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Basic.html#MeasureTheory.Lp.eHomogeneousSobolevNorm_ne_top_iff_memSobolev), and the [sum of the partial derivatives](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Basic.html#MeasureTheory.Lp.eHomogeneousSobolevNorm_one_sq). With these come the potential term and the energy. It lacks the equivalence for the power forcing, and translation and gluing. §1.2 has neither the local energy identity nor finite speed of propagation. §1.3 has scattering, constant free-wave profiles, the profile norm identity, Lorentz invariance and the linear scaling of the propagators, but not the nonlinear scaling `u_λ`.

**Layers 6, 7 and 10 are partial.** Layer 6 has only [Nirenberg's transformation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Nirenberg.html#TauCeti.exists_waveOp_eq_nullFormQ₀_iff_exists_pos_freeWave). Layer 7 has §7.2 in full for cone-supported `C²` functions, but neither its classical-solution corollary nor John's theorem (§7.1). Layer 10 has the blow-up half of §10.4 under either datum condition, again for cone-supported functions. It lacks the one-dimensional global theory and §10.1–§10.3.

**Layers 2–5, 8, 9 and 11 are untouched.**

## The frontier

- **Finite speed of propagation for `C²` solutions (§1.2)** — the local energy identity on truncated cones and the domain-of-dependence statement. Together with §2.4's classical solutions, which are not in the tree, this turns Kato's theorem into `not_exists_isClassicalSolution_of_integral_pos` and `not_exists_isClassicalSolution_of_finrank_eq_one`.
- **The full §1.1 equivalence** — extend the Duhamel characterization to `F = −m²u − μ|u|^{p−1}u` for `1 < p ≤ p*` by approximation. The Sobolev embedding and the potential-term bounds that the approximation uses are now in place. Translation and gluing of solutions also remain.
- **Nonlinear scaling (§1.3)** — show that `u_λ(t, x) = λ^{2/(p−1)}u(λt, λx)` maps solutions to solutions, and compute its action on `‖∇f‖₂`. This is the last missing item of §1.3.
- **Subcritical local well-posedness (§2.1)** — maximal solutions with the blow-up alternative for `p < p*`. It waits on the full §1.1 equivalence.
- **John's theorem (§7.1)** — blow-up below `1 + √2` and small-data existence above it in three dimensions. It needs §1.2 and §2.4.
