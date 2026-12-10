<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"entirety of u₁ and u₂ in the parameter and joint continuity (2.2)","state":"partial"},{"id":"Layer 3","remaining":"entirety and joint continuity (3.1) and initial values 3.2 not shown as separate statements","state":"partial"},{"id":"Layer 4","remaining":"iterated derivatives DLMF 12.8.9–12.8.12 (4.3) and Whittaker's form 4.4","state":"partial"},{"id":"Layer 5","remaining":"complementary error function cases DLMF 12.7.5–12.7.6 (5.4)","state":"partial"},{"id":"Layer 6","remaining":"positivity 6.2, integrals 6.3–6.5, Barnes line integrals 6.7 and their holomorphy in the parameters","state":"partial"},{"id":"Layer 7","remaining":"Poincaré expansions DLMF 12.9.1–12.9.4 and the recessive-solution characterization","state":"untouched"},{"id":"Layer 8","remaining":"DLMF 12.12.1–12.12.4, the Taylor shift 8.2, and 12.13.5 instantiated at U","state":"partial"},{"id":"Layer 9","remaining":"define W(a, x); Wronskian, connection with U, series, Kummer form, Bessel case, large-x expansions","state":"partial"}],"readme_sha":"5a6d6866a623330eb6a57a74cddf620f43508598fbd98e84751270ab63c28db6","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic theory of Weber's functions is essentially complete. Layer 1 is done, and Layers 2 and 3 lack only analyticity statements. The Wronskians, the connection formulas, the parameter recurrences, the Hermite cases and the Laplace form 6.1 are all proved. Iterated derivatives, the erfc cases, most integral representations and all large-argument asymptotics are still open, and `W` is undefined.

### Named results

- **Uniqueness for Weber's equation** — every entire solution of w″ = (z²/4 + a)w equals f(0) u₁(a, ·) + f′(0) u₂(a, ·), by Abel's identity and u₁u₂′ − u₁′u₂ = 1 ([`eq_parabolicCylinderEven_add_parabolicCylinderOdd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Wronskian.html#TauCeti.eq_parabolicCylinderEven_add_parabolicCylinderOdd)).
- **The Wronskian of Weber's functions** — U V′ − U′ V = √(2/π) for every complex a, so U(a, ·) and V(a, ·) are independent for every parameter; the companion Wronskians of U and of V with their reflections and rotations are also proved ([`parabolicCylinderU_mul_deriv_parabolicCylinderV_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/StandardWronskians.html#TauCeti.parabolicCylinderU_mul_deriv_parabolicCylinderV_sub)).
- **The connection formulas** — DLMF 12.2.15–12.2.20 express U and V at −z and ±iz through each other, for every complex a with reciprocal-Gamma coefficients, such as U(a, −z) = −sin(πa) U(a, z) + π/Γ(½ + a) · V(a, z) ([`parabolicCylinderU_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Connection.html#TauCeti.parabolicCylinderU_neg)).
- **The Laplace form of `U`** — U(a, z) = e^{−z²/4}/Γ(½ + a) · ∫₀^∞ t^{a−½} e^{−t²/2 − zt} dt for Re a > −½ and all complex z, DLMF 12.5.1 ([`parabolicCylinderU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LaplaceForm.html#TauCeti.parabolicCylinderU_eq_integral)).
- **The Hermite case of `D`** — D_n(z) = e^{−z²/4} He_n(z) for natural n, which makes the normalized Hermite functions rescaled parabolic cylinder functions ([`parabolicCylinderD_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Hermite.html#TauCeti.parabolicCylinderD_natCast)).

### Notable definitions and infrastructure

- **The rotational Laplace–Hermite identity** ([`hasSum_ascPochhammer_mul_hermite_of_abs_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Laplace/Continuation.html#TauCeti.hasSum_ascPochhammer_mul_hermite_of_abs_le_one)) sums a Hermite series of shifted Gaussian–Laplace integrals on the closed angle range. It is the analytic core of the addition theorem 12.13.5, stated for any family with `U`'s Laplace form.
- **The half-line Gaussian–Laplace integrals** satisfy their differential equation 2b L_s″ − z L_s′ = s L_s ([`deriv_deriv_integral_cpow_mul_cexp_neg_mul_sq_sub_mul_Ioi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/LaplaceIntegral.html#TauCeti.deriv_deriv_integral_cpow_mul_cexp_neg_mul_sq_sub_mul_Ioi)) and a recurrence in s. They underlie 6.1 and will serve the further real integrals 6.3.
- **The Barnes kernel bound** ([`exists_norm_barnes_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/BarnesKernel.html#TauCeti.exists_norm_barnes_kernel_le)) is in place with the Gamma residues, ready for the Mellin–Barnes forms 6.7.

### Roadmap coverage

Layer 1 is done. Layer 2 is done except 2.2, the entirety of u₁ and u₂ in `a` and their joint continuity. Layer 3 is done in substance: the Wronskians 3.3, special parameters 3.4, connection formulas 3.5 with their reciprocal-Gamma forms, the quadratic equation 3.6 and the oscillatory equation 3.7 are proved. What the supplied material does not show is the entirety and joint continuity of 3.1, or the initial values 3.2, as separate statements. Layer 4 has the recurrences 4.1–4.2 but not the iterated derivatives 4.3 or Whittaker's form 4.4. Layer 5 is done except the erfc cases 5.4. Layer 6 has 6.1 and most of 6.6, but not positivity 6.2, the integrals 6.3–6.5 or the Barnes line integrals 6.7. Layer 8 has only the Laplace core of 8.3 in Hermite form. Layer 9 has the phase φ₂ and its identity, and `W` is undefined. Layer 7 is untouched.

## The frontier

- **Iterated derivatives (4.3), then the erfc cases (5.4)** — DLMF 12.8.9–12.8.12 should follow from the proved recurrences by induction. They unlock 5.4 and the Taylor shift 8.2. Whittaker's form 4.4 needs only 4.1 and can go at any time.
- **The rotational addition theorem 12.13.5 (8.3)** — instantiate the proved Laplace–Hermite identity at e^{z²/4} U using 6.1. The Hermite cases 5.1 it needs are now proved; the Taylor expansion 8.2 still waits on 4.3.
- **The principal-sector expansion 12.9.1 (7.1)** — both inputs from this roadmap, 4.1 and 6.1, are proved. What remains is the rotated Laplace representation and Watson's lemma in sectors from AsymptoticExpansions §4.3. The connection formulas are now available for extending it to V and adjacent sectors (7.2–7.3).
- **Barnes line integrals (6.7)** — the connection formulas, 6.1 and the kernel bounds of 6.6 are in. What remains is the contour shifts and residue corrections, using AsymptoticExpansions §§8.2 and 8.7.
- **Entirety in the parameter (2.2), then `W`** — 2.2 should follow from the joint holomorphy of the Kummer function, and it is the last prerequisite for defining `W(a, x)` in 9.1. The connection with `U` (9.3) can now draw on 3.5 and 3.7.
