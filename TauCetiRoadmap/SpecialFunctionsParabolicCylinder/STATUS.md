<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b","ts":"2026-12-08T20:24:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"entirety of u₁ and u₂ in the parameter and joint continuity (2.2)","state":"partial"},{"id":"Layer 3","remaining":"D; connection formulas 3.5; oscillatory equation 3.7 for U; initial values 3.2 and entirety as stated targets not shown","state":"partial"},{"id":"Layer 4","remaining":"iterated derivatives DLMF 12.8.9–12.8.12 (4.3) and Whittaker's form 4.4","state":"partial"},{"id":"Layer 5","remaining":"Hermite cases of D and V, V(−½) via Dawson (5.1), hermiteFunction bridge 5.2, erfc cases 5.4","state":"partial"},{"id":"Layer 6","remaining":"positivity 6.2, integrals 6.3–6.5, Barnes line integrals 6.7 and their holomorphy in the parameters","state":"partial"},{"id":"Layer 7","remaining":"Poincaré expansions DLMF 12.9.1–12.9.4 and the recessive-solution characterization","state":"untouched"},{"id":"Layer 8","remaining":"DLMF 12.12.1–12.12.4, the Taylor shift 8.2, and 12.13.5 instantiated at U","state":"partial"},{"id":"Layer 9","remaining":"define W(a, x); Wronskian, connection with U, series, Kummer form, Bessel case, large-x expansions","state":"partial"}],"readme_sha":"3d8f32a0707abe37d339ad55b97d5e14106f4812f8a3f184f22ab3c1bf870f6e","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `70d9711` (2026-12-08T20:24:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except entirety in the parameter. The algebraic core of Layers 3 and 4 is in: the Wronskians and Hermite-parameter parities of `U` and `V`, and all eight parameter recurrences. The Laplace form 6.1, the analytic input for most later layers, is proved. Whittaker's `D`, the connection formulas, the iterated derivatives and everything in Layer 7 have not begun, and `W` is still undefined.

### Named results

- **Uniqueness for Weber's equation** — every entire solution of w″ = (z²/4 + a)w equals f(0) u₁(a, ·) + f′(0) u₂(a, ·), by Abel's identity and u₁u₂′ − u₁′u₂ = 1 ([`eq_parabolicCylinderEven_add_parabolicCylinderOdd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Wronskian.html#TauCeti.eq_parabolicCylinderEven_add_parabolicCylinderOdd)).
- **The Laplace form of `U`** — U(a, z) = e^{−z²/4}/Γ(½ + a) · ∫₀^∞ t^{a−½} e^{−t²/2 − zt} dt for Re a > −½ and all complex z, DLMF 12.5.1 ([`parabolicCylinderU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LaplaceForm.html#TauCeti.parabolicCylinderU_eq_integral)).
- **The Wronskian of Weber's functions** — U V′ − U′ V = √(2/π) for every complex a, so U(a, ·) and V(a, ·) are independent for every parameter. The companions 12.2.11–12.2.12 for U(a, −z) and U(−a, ±iz) are also proved ([`parabolicCylinderU_mul_deriv_parabolicCylinderV_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/StandardWronskians.html#TauCeti.parabolicCylinderU_mul_deriv_parabolicCylinderV_sub)).
- **The three-term recurrence of `U`** — z U(a, z) − U(a − 1, z) + (a + ½) U(a + 1, z) = 0, DLMF 12.8.1, with the other seven identities of DLMF 12.8.1–12.8.8 for U and V ([`parabolicCylinderU_recurrence`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Recurrences.html#TauCeti.parabolicCylinderU_recurrence)).
- **The rotational Laplace–Hermite identity** — a Hermite series of shifted Gaussian–Laplace integrals sums to the integral at the rotated argument, on the closed angle range. It is DLMF 12.13.5 for any entire family with `U`'s Laplace form ([`hasSum_ascPochhammer_mul_hermite_of_abs_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Laplace/Continuation.html#TauCeti.hasSum_ascPochhammer_mul_hermite_of_abs_le_one)).

### Notable definitions and infrastructure

- **The even and odd solutions** ([`parabolicCylinderEven`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Basic.html#TauCeti.parabolicCylinderEven)) are now a proved fundamental system. Identities between solutions now reduce to comparing initial values.
- **The half-line Gaussian–Laplace integrals** L_s(z) = ∫₀^∞ u^{s−1} e^{−bu² − zu} du satisfy their differential equation 2b L_s″ − z L_s′ = s L_s ([`deriv_deriv_integral_cpow_mul_cexp_neg_mul_sq_sub_mul_Ioi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/LaplaceIntegral.html#TauCeti.deriv_deriv_integral_cpow_mul_cexp_neg_mul_sq_sub_mul_Ioi)) and a recurrence in s. They underlie 6.1 and will serve 6.3.
- **The Barnes kernel bound** ([`exists_norm_barnes_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/BarnesKernel.html#TauCeti.exists_norm_barnes_kernel_le)) is in place with the Gamma residues, ready for the Mellin–Barnes forms 6.7.

### Roadmap coverage

Layer 1 is done. Layer 2 is done except 2.2, the entirety of u₁ and u₂ in `a` and their joint continuity; the Wronskian and uniqueness (2.4) and the rotations, including the passage to the oscillatory equation (2.5), are proved. Layer 3 is partial. The Wronskians 3.3, the special parameters 3.4 and the quadratic equation 3.6 are proved. `U` and `V` exist, but the supplied material does not show their initial values 3.2 or their entirety as separate statements. `D`, the connection formulas 3.5 and the oscillatory equation 3.7 stated for `U` are missing. Layer 4 has 4.1–4.2, and lacks the iterated derivatives 4.3 and Whittaker's form 4.4. Layer 5 is partial. 5.3 is complete with the bridge to U(n + ½, ·), and Dawson's integral exists, but the Hermite cases 5.1, the `hermiteFunction` bridge 5.2 and the `erfc` cases 5.4 are missing. Layer 6 has 6.1 and most of 6.6, but not positivity 6.2, the integrals 6.3–6.5 or the Barnes line integrals 6.7. Layer 8 has only the Laplace core of 8.3 in Hermite form. Layer 9 has the phase φ₂ and its identity, and `W` is undefined. Layer 7 is untouched.

## The frontier

- **Connection formulas and `D` (3.1, 3.5)** — define D_ν = U(−ν − ½, ·) and prove 12.2.15–12.2.20 with their reciprocal-Gamma rearrangements. Their inputs are proved; 6.7, 7.2–7.3 and 8.1 wait on this.
- **The principal-sector expansion 12.9.1 (7.1)** — both inputs from this roadmap, 4.1 and 6.1, are proved. What remains is the rotated Laplace representation, and Watson's lemma in sectors from AsymptoticExpansions §4.3.
- **Hermite cases (5.1–5.2)** — D_n = e^{−z²/4} He_n, V(n + ½, ·) via He_n(iz), and V(−½, ·) via Dawson's integral, then the `hermiteFunction` bridge. 5.1 needs the initial values 3.2.
- **Entirety in the parameter (2.2), then `W`** — 2.2 should follow from the joint holomorphy of the Kummer function. With 2.3–2.5 already proved, it is the last prerequisite for defining `W(a, x)` in 9.1.
- **The rotational addition theorem 12.13.5 (8.3)** — instantiate the proved Laplace–Hermite identity at e^{z²/4} U using 6.1. Converting the Hermite factors to D_m needs 5.1, and the Taylor expansion 8.2 needs the iterated derivatives 4.3.
