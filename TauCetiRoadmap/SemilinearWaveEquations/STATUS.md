<!--tauceti-status:v1 {"roadmap":"SemilinearWaveEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Duhamel equivalence for the nonlinear forcing, energy API, finite speed of propagation (§1.2), scattering predicate, scaling and Lorentz invariance","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"8fd94979b1dd00295a4b1aa3ea4f27d7a301f96535dc7df19cf1d190736b98c2","roadmap":"SemilinearWaveEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SemilinearWaveEquations

This file documents the status of the SemilinearWaveEquations roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has started. The solution concept exists, and it is tied to Duhamel's formula for continuous `L²` forcing. The scattering profiles are defined, with their norm identity. Finite speed of propagation, the symmetries, and everything from local well-posedness (Layer 2) through Klein–Gordon decay (Layer 8) are still to come.

### Named results

- **Energy solutions are Duhamel solutions** — for continuous `L²`-valued forcing, a pair `(u, v)` is an energy-class solution exactly when `u` satisfies Duhamel's formula ([`isNLWSolution_iff_eqOn_waveDuhamelSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.isNLWSolution_iff_eqOn_waveDuhamelSolution)). This is the first half of the §1.1 equivalence. The forcing `−m²u − μ|u|^{p−1}u` itself is not yet covered.
- **Free energy solutions are free waves** — for `m = μ = 0`, an energy solution is `cos(tD)u(0) + D⁻¹sin(tD)v(0)` ([`IsNLWSolution.eqOn_waveCosPropagator_add_waveSinPropagator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.IsNLWSolution.eqOn_waveCosPropagator_add_waveSinPropagator)).
- **The profile norm identity** — the two wave profiles of energy data have squared `L²` norms adding up to twice the squared energy-data norm ([`norm_waveProfile_one_sq_add_norm_waveProfile_neg_one_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.norm_waveProfile_one_sq_add_norm_waveProfile_neg_one_sq)). For Schwartz data that norm is `2(‖∇f‖₂² + ‖g‖₂²)`.
- **The three-dimensional space-time exponent** — the energy-class exponent `2(d + 1)/(d − 2)` is `8` in `d = 3`, one of the layer's acceptance examples ([`NLW.strichartzExponent_eq_eight`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.NLW.strichartzExponent_eq_eight)).

### Notable definitions and infrastructure

- **Energy-class solutions** ([`IsNLWSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Semilinear/EnergySolution.html#TauCeti.IsNLWSolution)) — this is the object that every statement in Layers 2–5 is about: maximal solutions, energy conservation, the Morawetz estimate and the critical theory. So far it restricts to subintervals, but translation and gluing are not yet proved.
- **Wave profiles** ([`waveProfile`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.waveProfile)) — the half-wave Fourier profiles `e^{±2πit|ξ|}(2π|ξ|f̂ ± iĝ)`, from which §1.3 defines scattering. The roadmap's downstream consumers, including the focusing critical theory, use that scattering notion.
- **The Fourier displacement `D f̂`** ([`SchwartzMap.sqrtNegLaplacianFourierToLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Laplacian/Symbol.html#SchwartzMap.sqrtNegLaplacianFourierToLp)) — this sends a Schwartz function into `L²`. Its norm is the homogeneous `Ḣ¹` seminorm and the sum of the squared directional-derivative norms, which links the Fourier definition of `‖∇f‖₂` to actual derivatives.

### Roadmap coverage

Layer 1 is partial. §1.1 has the definition, the power nonlinearity, the space-time exponent and the Duhamel equivalence for continuous forcing. It lacks the equivalence for the nonlinear forcing, which comes by approximation. The facts for this roadmap also do not show the gradient-norm, potential-energy and energy API (finiteness and continuity on `H¹ × L²`), or time translation and gluing of solutions. §1.2, the local energy identity on cones and finite speed of propagation, is untouched. §1.3 has the profiles and their norm identity, but not the scattering predicate, the constancy of profiles along free waves, scaling or Lorentz invariance. Layers 2–8 are untouched: local well-posedness, energy conservation and global existence, the Morawetz estimate, the defocusing energy-critical theory, vector fields and the null condition, John's and Kato's blow-up, and Klein–Gordon decay.

## The frontier

- **The full §1.1 equivalence** — extend the Duhamel characterization from continuous `L²` forcing to `F = −m²u − μ|u|^{p−1}u` for `1 < p ≤ p*`, by approximation using `|F(u)| ≲ |u| + |u|^p` and Sobolev's embedding. It needs the Gagliardo–Nirenberg inequality from IncompressibleFluids §3.1.
- **The energy and its continuity** — `‖∇f‖₂²`, the potential term and `E`, with finiteness and continuity on `H¹ × L²` for `p ≤ p*`. These are a prerequisite for Layer 3's energy conservation.
- **Scattering and constant profiles** — define scattering in `Ḣ¹ × L²` through `waveProfile`, and prove that a free wave's profiles are independent of `t`. The norm identity and the free-wave formula above are the ingredients.
- **Finite speed of propagation for `C²` solutions (§1.2)** — the local energy identity on truncated cones and the domain-of-dependence statement, by the cut-off and Grönwall argument of SymmetricHyperbolicSystems §2.2.
- **Subcritical local well-posedness (§2.1)** — maximal solutions with the blow-up alternative for `p < p*`, by contraction using the forced Strichartz estimate that Tau Ceti already supplies. This must wait for the full §1.1 equivalence.
