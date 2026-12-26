<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the real integrals 12.5.2–12.5.3, the loop and straight-line integrals 6.4–6.5, and the Barnes line integrals 6.7","state":"partial"},{"id":"Layer 7","remaining":"Poincaré expansions DLMF 12.9.1–12.9.4 in principal and adjacent sectors, and the recessive-solution characterization","state":"untouched"},{"id":"Layer 8","remaining":"the definite integrals DLMF 12.12.1–12.12.4 (8.1)","state":"partial"},{"id":"Layer 9","remaining":"connection with U (9.3), Kummer form 9.5, Bessel case a = 0 (9.6), large-x expansions 9.7","state":"partial"}],"readme_sha":"5a6d6866a623330eb6a57a74cddf620f43508598fbd98e84751270ab63c28db6","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic and differential theory of Weber's functions is complete: Layers 1–5 are done. Layers 6, 8 and 9 are partial. Of the integral forms, only the Laplace form, the cosine integral and positivity are in. Layer 8 has the Taylor shifts and the rotational addition theorem but not the definite integrals. W(a, x) has its Wronskian and Maclaurin series but no connection with U. The large-argument asymptotics of Layer 7 have not begun.

### Named results

- **Uniqueness for Weber's equation** — every entire solution of w″ = (z²/4 + a)w equals f(0) u₁(a, ·) + f′(0) u₂(a, ·), by Abel's identity and u₁u₂′ − u₁′u₂ = 1 ([`eq_parabolicCylinderEven_add_parabolicCylinderOdd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Wronskian.html#TauCeti.eq_parabolicCylinderEven_add_parabolicCylinderOdd)).
- **The connection formulas** — DLMF 12.2.15–12.2.20 express U and V at −z and ±iz through each other for every complex a, such as U(a, −z) = −sin(πa) U(a, z) + π/Γ(½ + a) · V(a, z) ([`parabolicCylinderU_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Connection.html#TauCeti.parabolicCylinderU_neg)).
- **The Laplace form of `U`** — U(a, z) = e^{−z²/4}/Γ(½ + a) · ∫₀^∞ t^{a−½} e^{−t²/2 − zt} dt for Re a > −½ and all complex z, DLMF 12.5.1, the main analytic input of the roadmap ([`parabolicCylinderU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LaplaceForm.html#TauCeti.parabolicCylinderU_eq_integral)).
- **The rotational addition theorem** — DLMF 12.13.5 with the factor (cos t)^{−a−½}: U(a, x cos t + y sin t) is a series in (tan t)^m U(a+m, x) U(−m−½, y), for complex a and x, real y and |t| < π/4 ([`hasSum_parabolicCylinderU_rotational_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RotationalAddition.html#TauCeti.hasSum_parabolicCylinderU_rotational_addition)). A closed-range version and the Abel-limit form at t = ±π/4 come with it.
- **The Wronskian of the real solutions** — 𝒲{W(a, x), W(a, −x)} = 1 for all real a and x, DLMF 12.14.3, so W(a, ±x) is a fundamental pair for the oscillatory equation ([`parabolicCylinderW_mul_deriv_neg_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RealSolutions.html#Real.parabolicCylinderW_mul_deriv_neg_sub)).

### Notable definitions and infrastructure

- **Joint holomorphy of `U`, `V` and `D`** in (a, z) ([`differentiable_uncurry_parabolicCylinderU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Functions.html#TauCeti.differentiable_uncurry_parabolicCylinderU)), and the same for u₁ and u₂. The identity theorem in a needs this to extend the definite integrals of 8.1 beyond the half-plane of 6.1.
- **The Maclaurin coefficients of the oscillatory equation** αₙ(a), βₙ(a) ([`parabolicCylinderWEvenCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Maclaurin.html#Real.parabolicCylinderWEvenCoeff)). With them every entire solution has an explicit series, which is the input for the Kummer form 9.5 and the Bessel case 9.6.
- **The Barnes kernel bounds** ([`exists_norm_barnes_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/BarnesKernel.html#TauCeti.exists_norm_barnes_kernel_le)), with the Gamma residues and horizontal connectors, are ready for the Mellin–Barnes forms 6.7.

### Roadmap coverage

Layers 1–5 are done, from the Kummer derivative theory through the definitions, recurrences, iterated derivatives and the Hermite and erfc cases. Layer 6 has the Laplace form 6.1, positivity and reality 6.2, the cosine integral 12.5.4 of 6.3 and most of 6.6. It lacks 12.5.2–12.5.3, the loop and straight-line integrals 6.4–6.5, and the Barnes line integrals 6.7. Layer 8 has the Taylor shifts 8.2 and the rotational addition theorem 8.3, but not the definite integrals 12.12.1–12.12.4 of 8.1. Layer 9 has the definition, reality and Wronskian of W (9.1–9.2) and the Maclaurin series 9.4. Still to come are the connection with U 9.3 (only the phase φ₂ is in), the Kummer form 9.5, the Bessel case 9.6 and the large-x expansions 9.7. Layer 7 is untouched.

## The frontier

- **W connected to U (9.3)**: W, the oscillatory solutions 3.7, the connection formulas 3.5 and the phase φ₂ are all in. What remains is the identity DLMF 12.14.4 itself, which 9.7 then needs.
- **The Kummer form and the case a = 0 (9.5–9.6)**: everything they need is proved, namely Kummer's transformation, the series 9.4 and the complex form of the rotated solutions without the real part. The Bessel case also needs Mathlib's `Complex.besselJ`.
- **The real integrals 12.5.2–12.5.3 (6.3)**: they need only 3.2 and 6.1, both proved, plus changes of variables on the half-line.
- **The principal-sector expansion 12.9.1 (7.1)**: the inputs 4.1 and 6.1 are proved. What remains is the rotated Laplace representation and Watson's lemma in sectors (AsymptoticExpansions §4.3). It gates the rest of Layer 7 and 9.7, and the convergence at infinity in the definite integrals 8.1.
- **Loop, straight-line and Barnes integrals (6.4, 6.5, 6.7)**: all of these need contour deformation. For 6.7 the kernel bounds are in. What remains is the Fubini step on the Laplace form and the residue corrections, using AsymptoticExpansions §§8.2 and 8.7.
