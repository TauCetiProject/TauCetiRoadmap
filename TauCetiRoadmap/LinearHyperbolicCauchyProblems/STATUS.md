<!--tauceti-status:v1 {"roadmap":"LinearHyperbolicCauchyProblems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"scales of Banach spaces (Nirenberg–Nishida), the Cauchy–Kovalevskaya theorem with uniqueness, and the noncharacteristic and higher-order forms (§§1.1–1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the cone and strict-hyperbolicity results of §3.1, the forward fundamental solution, the Cauchy problem and finite speed (§§3.2–3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"1e40defa4072c60f7017d6bce3b02fe0712eb40f1d3238961c1c6fabf03c4414","roadmap":"LinearHyperbolicCauchyProblems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LinearHyperbolicCauchyProblems

This file documents the status of the LinearHyperbolicCauchyProblems roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Two layers are partly done: Layer 1 has Kovalevskaya's counterexample but not the Cauchy–Kovalevskaya theorem, and Layer 3 has the definition of hyperbolicity for complex polynomials with half of its first section. Holmgren's theorem, the necessary conditions, the systems theory and every variable-coefficient layer have not started.

### Named results

- **Kovalevskaya's example**: the heat equation `∂ₜu = ∂ₓ²u` with `u(0, x) = 1/(1 − x)` has no solution that is real-analytic at the origin. This is the roadmap's proof that analyticity alone does not make a Cauchy problem solvable. ([`not_exists_analyticAt_heat`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/LinearHyperbolic/KovalevskayaExample.html#TauCeti.not_exists_analyticAt_heat))
- **Gårding's lower bound**: if `P(ξ + iτθ) ≠ 0` for real `ξ` and `τ < −τ₀`, then `|P(ξ + zθ)| ≥ |P_m(θ)|(−Im z − τ₀)^m` for every complex `z` with `Im z < −τ₀`. This is the estimate the forward fundamental solution will rest on. ([`norm_eval_homogeneousComponent_mul_pow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Complex.html#MvPolynomial.norm_eval_homogeneousComponent_mul_pow_le))
- **The principal part of a hyperbolic polynomial is real hyperbolic**: `P_m = P_m(θ)·p`, where `p` is hyperbolic in Tau Ceti's real homogeneous sense, so Gårding's convexity theory for cones applies to `P_m`. ([`IsHyperbolicWrt.exists_isHyperbolic`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Complex.html#MvPolynomial.IsHyperbolicWrt.exists_isHyperbolic))

### Notable definitions and infrastructure

- **Hyperbolicity with respect to a direction** for complex polynomials of any degree: the principal part does not vanish at `θ`, and `P` has no zeros on `ξ + iτθ` for `τ` very negative. Every constant-coefficient layer is stated in terms of it. ([`MvPolynomial.IsHyperbolicWrt`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Complex.html#MvPolynomial.IsHyperbolicWrt))
- **Cauchy estimates at a point of analyticity**: iterated derivatives grow at most like `n! C/ρⁿ`. This is the growth bound behind Kovalevskaya's example and the quantitative form of analyticity that Layer 1 will need. ([`AnalyticAt.exists_norm_iteratedFDeriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/IteratedFDeriv.html#AnalyticAt.exists_norm_iteratedFDeriv_le))

### Roadmap coverage

Layer 1 is partial: §1.5 (Kovalevskaya's example) is done, and the abstract theorem on scales of Banach spaces, the Cauchy–Kovalevskaya theorem with uniqueness, and the noncharacteristic and higher-order forms (§§1.1–1.4) are open. Layer 3 is partial: two of the four results in §3.1 are done (the lower bound and the principal part), while the cone statement for non-homogeneous `P`, strict hyperbolicity, the forward fundamental solution, the Cauchy problem and finite propagation speed (§§3.2–3.4) are open. A search of the tree found nothing for Layers 2 and 4–13: Holmgren's theorem, Seidenberg's lemma and Gårding's necessity theorem, Kreiss, Brenner and Rauch, the `Hˢ` theory of symmetrizable systems, second-order and strictly hyperbolic equations, Levi conditions, Gevrey theory, Kato's evolution families and geometric optics. Some of their suppliers are in the library already, among them the Tarski–Seidenberg theorem, a Friedrichs lemma on Bessel-potential spaces for scalar Schwartz coefficients, and an evolution-family carrier. These are prerequisites, not milestones of this roadmap.

## The frontier

- **The rest of §3.1.** What remains is to show that `P` is hyperbolic with respect to every `θ′` in the cone `Γ(P_m, θ)`, and that `P_m + Q` is hyperbolic whenever `P_m` is strictly hyperbolic and `Q` has lower degree. The homogeneous case of the first is already available as [`IsHyperbolic.of_mem_gardingCone`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Garding.html#MvPolynomial.IsHyperbolic.of_mem_gardingCone).
- **The forward fundamental solution (§3.2).** This is `E = e^{−τ⟨x,θ⟩}𝓕⁻¹[1/P(ξ + iτθ)]`, with its independence of `τ` and its support in the dual cone. Gårding's lower bound is now in place, and the forward fundamental solution opens the constant-coefficient Cauchy problem and finite speed (§§3.3–3.4).
- **Scales of Banach spaces (§1.1).** This means the linear theorem and the Nirenberg–Nishida nonlinear theorem by Picard iteration and Nishida's weighted contraction. It is the entry point to the Cauchy–Kovalevskaya theorem and, through §1.4's uniform domain, to Holmgren's theorem in Layer 2.
- **Seidenberg's growth lemma (§4.1).** The Tarski–Seidenberg theorem is available ([`instHasSemialgebraicProjectionsReal`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Existence.html#TauCeti.instHasSemialgebraicProjectionsReal)). The lemma is the key to the necessary half of Gårding's theorem and to Petrowsky's condition.
- **Friedrichs' commutator lemma at real order (§6.1).** The goal is `C_b^∞` matrix coefficients. Only the scalar Schwartz case exists ([Friedrichs' lemma on the Bessel-potential scale](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Friedrichs.html#TemperedDistribution.exists_besselPotential_smulLeftCLM_fourierMultiplierCLM_sub_eq_and_norm_le)). The general case waits on the composition and `Hˢ` mapping results of PseudodifferentialOperators.
