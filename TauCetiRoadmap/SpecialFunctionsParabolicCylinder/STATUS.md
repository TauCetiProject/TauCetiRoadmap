<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f","ts":"2026-12-02T20:09:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"entirety in a and joint continuity (2.2), Wronskian and uniqueness (2.4), rotations (2.5)","state":"partial"},{"id":"Layer 3","remaining":"define U, V, D; initial values, Wronskians, special parameters, connection formulas, oscillatory equation","state":"partial"},{"id":"Layer 4","remaining":"the recurrences and derivative formulas DLMF 12.8","state":"untouched"},{"id":"Layer 5","remaining":"Hermite cases of D and V, V(-1/2) via Dawson, hermiteFunction bridge, U(n + 1/2) via Hh_n, erfc cases 5.4","state":"partial"},{"id":"Layer 6","remaining":"integral representations 6.1-6.5 and 6.7, positivity 6.2, holomorphy of Barnes line integrals in the parameters","state":"partial"},{"id":"Layer 7","remaining":"Poincare expansions DLMF 12.9.1-12.9.4 and the recessive-solution characterization","state":"untouched"},{"id":"Layer 8","remaining":"DLMF 12.12.1-12.12.4, 12.13.1-12.13.4, and 12.13.5 instantiated at U once U and 6.1 exist","state":"partial"},{"id":"Layer 9","remaining":"define W(a, x); Wronskian, connection with U, series, Kummer form, Bessel case, large-x expansions","state":"partial"}],"readme_sha":"3d8f32a0707abe37d339ad55b97d5e14106f4812f8a3f184f22ab3c1bf870f6e","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"296190d733c671064f8c8d43af27e0cb62562f2f"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `296190d` (2026-12-02T20:09:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the regularized Kummer function, is done. The even and odd solutions of Weber's equation exist and solve it, but their Wronskian and uniqueness theorem do not, so `U`, `V`, `D` and `W` are still undefined. Much of the auxiliary analysis that later layers consume is already in place: Gamma products and residues, Barnes kernel bounds, Dawson's integral, the repeated Gaussian integrals, the phase `φ₂`, and the Laplace core of the rotational addition theorem. Layers 4 and 7 are untouched.

### Named results

- **Weber's equation for the even and odd solutions** — u₁ and u₂ satisfy w″ = (z²/4 + a)w for all complex `a` and `z`, with initial values (1, 0) and (0, 1) and the series DLMF 12.4.3–12.4.6 ([`deriv_deriv_parabolicCylinderEven`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/WeberEquation.html#TauCeti.deriv_deriv_parabolicCylinderEven)).
- **Kummer's transformation** — 𝐌(a, b, z) = e^z 𝐌(b − a, b, −z) for all complex parameters, DLMF 13.2.39, which gives the exponentially increasing series of u₁ and u₂ ([`regularizedHGFun_singleton_eq_exp_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Transformation.html#Complex.regularizedHGFun_singleton_eq_exp_mul)).
- **The rotational Laplace–Hermite identity** — the Hermite series of shifted Gaussian–Laplace integrals sums to the integral at the rotated argument, on the closed ratio interval under the README's endpoint conditions. This is DLMF 12.13.5 for any entire family with `U`'s Laplace form ([`hasSum_ascPochhammer_mul_hermite_of_abs_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Laplace/Continuation.html#TauCeti.hasSum_ascPochhammer_mul_hermite_of_abs_le_one)).
- **The Gamma modulus product** — ∏ (1 + y²/(x + k)²) = Γ(x)²/|Γ(x + iy)|², DLMF 5.8.3, with its comparison in `x` and |Γ(1 + iy)|² = πy/sinh(πy) ([`hasProd_Gamma_norm_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/ModulusProduct.html#TauCeti.hasProd_Gamma_norm_quotient)).
- **The Barnes kernel bound** — |Γ(t) Γ(A − 2t) 2^t z^{2t}| decays like exp(−(3π/2 − 2|arg z|)|y|) on admissible vertical lines, the input that the Mellin–Barnes forms of `U` need ([`exists_norm_barnes_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/BarnesKernel.html#TauCeti.exists_norm_barnes_kernel_le)).

### Notable definitions and infrastructure

- **The even and odd solutions** ([`parabolicCylinderEven`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Basic.html#TauCeti.parabolicCylinderEven)) are the basis in which `U`, `V` and `W` are all pinned, so every later definition is a combination of them.
- **The repeated Gaussian integrals Hh_n** ([`repeatedGaussianIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/RepeatedIntegral.html#TauCeti.repeatedGaussianIntegral)) have their entirety, derivatives, recurrences, values at zero, positivity and the `erfc` case `Hh₀`, ready for the bridge U(n + ½, z) = e^{z²/4} Hh_n(z).
- **The continuous phase φ₂** ([`gammaHalfPhase`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/CriticalLine/Phase.html#Real.gammaHalfPhase)) carries the phase identity for Γ(½ + ia) that the connection formula for `W` needs.

### Roadmap coverage

Layer 1 is done: the series, the derivative, Kummer's equation ([`regularizedHGFun_singleton_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Contiguous.html#Complex.regularizedHGFun_singleton_ode)), Kummer's transformation, holomorphy in the parameters and the polynomial cases. Layer 2 is partial. It has 2.1 and 2.3, but not entirety in `a` (2.2), the Wronskian and uniqueness (2.4), or the rotations (2.5). Layer 3 is partial only through the general quadratic equation 3.6. Layer 5 is partial: Dawson's integral and the Hh_n API exist, but none of the identities with `D`, `V` or `U`, the `hermiteFunction` bridge, or the `erfc` cases of 5.4. Layer 6 is partial. 6.6 is done except holomorphy of the Barnes line integrals in `A` and `z`, while the integral representations 6.1–6.5 and 6.7 are missing. Layer 8 is partial: the endpoint route and the Laplace core of 8.3 are proved in Hermite form, but none of 12.12 or 12.13 is stated for `U` or `V`. Layer 9 is partial through `φ₂` and the phase identity; `W` is undefined. Layers 4 and 7 are untouched.

## The frontier

- **Wronskian and uniqueness for Weber's equation (2.4)** — u₁u₂′ − u₁′u₂ = 1 and the expansion of every solution in u₁, u₂. Everything it needs is in place. Entirety in `a` (2.2) should follow from the joint holomorphy of the Kummer function.
- **`U`, `V` and `D` (3.1–3.3)** — define them by the pinned reciprocal-Gamma combinations and prove the initial values and Wronskians. This is blocked only on 2.4, and it unlocks Layers 4, 5 and 7.
- **The Laplace form 6.1** — needs 2.4 and 3.2. It is the analytic input for most of Layers 6–8, and the bridge from Hh_n to U(n + ½, ·) runs through the same identification.
- **The rotational addition theorem 12.13.5** — instantiate the proved Laplace–Hermite identity at e^{z²/4} U, then convert the Hermite factors to D_m via 5.1. This needs only 6.1 and 5.1.
- **Barnes line integrals 6.7** — the kernel bounds, connectors and residues are ready. What remains is holomorphy of the line integrals in the parameters, 6.1, and AsymptoticExpansions §§8.2 and 8.7.
