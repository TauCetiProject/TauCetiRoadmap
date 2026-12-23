<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"positivity 6.2, the further real, loop and straight-line integrals 6.3–6.5, and the Barnes line integrals 6.7","state":"partial"},{"id":"Layer 7","remaining":"Poincaré expansions DLMF 12.9.1–12.9.4 in principal and adjacent sectors, and the recessive-solution characterization","state":"untouched"},{"id":"Layer 8","remaining":"definite integrals DLMF 12.12.1–12.12.4, and the rotational addition theorem 12.13.5 instantiated at U","state":"partial"},{"id":"Layer 9","remaining":"connection with U (9.3), Maclaurin series 9.4, Kummer form 9.5, Bessel case a = 0 (9.6), large-x expansions 9.7","state":"partial"}],"readme_sha":"5a6d6866a623330eb6a57a74cddf620f43508598fbd98e84751270ab63c28db6","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic and differential theory of Weber's functions is complete: Layers 1–5 are done, including the joint holomorphy of u₁, u₂, U, V and D in parameter and argument. Layers 6, 8 and 9 are partial: there is one integral representation, the Taylor shifts but not the definite integrals or the rotational addition theorem, and W(a, x) with its Wronskian but nothing beyond. The large-argument asymptotics of Layer 7 have not begun.

### Named results

- **Uniqueness for Weber's equation** — every entire solution of w″ = (z²/4 + a)w equals f(0) u₁(a, ·) + f′(0) u₂(a, ·), by Abel's identity and u₁u₂′ − u₁′u₂ = 1 ([`eq_parabolicCylinderEven_add_parabolicCylinderOdd`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Wronskian.html#TauCeti.eq_parabolicCylinderEven_add_parabolicCylinderOdd)).
- **The connection formulas** — DLMF 12.2.15–12.2.20 express U and V at −z and ±iz through each other for every complex a, with reciprocal-Gamma coefficients, such as U(a, −z) = −sin(πa) U(a, z) + π/Γ(½ + a) · V(a, z) ([`parabolicCylinderU_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Connection.html#TauCeti.parabolicCylinderU_neg)).
- **The Laplace form of `U`** — U(a, z) = e^{−z²/4}/Γ(½ + a) · ∫₀^∞ t^{a−½} e^{−t²/2 − zt} dt for Re a > −½ and all complex z, DLMF 12.5.1 ([`parabolicCylinderU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LaplaceForm.html#TauCeti.parabolicCylinderU_eq_integral)).
- **The Taylor expansions in a shift of the argument** — DLMF 12.13.1–12.13.4 for all complex a, x, y, such as U(a, x + y) = e^{xy/2 + y²/4} ∑ (−y)^m/m! · U(a − m, x), derived from the iterated derivatives DLMF 12.8.9–12.8.12 ([`hasSum_parabolicCylinderU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Shift.html#TauCeti.hasSum_parabolicCylinderU_add)).
- **The Wronskian of the real solutions** — 𝒲{W(a, x), W(a, −x)} = 1 for all real a and x, DLMF 12.14.3, so W(a, x) and W(a, −x) form a fundamental pair for the oscillatory equation ([`parabolicCylinderW_mul_deriv_neg_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RealSolutions.html#Real.parabolicCylinderW_mul_deriv_neg_sub)).

### Notable definitions and infrastructure

- **Joint holomorphy of `U`, `V` and `D`** in (a, z) ([`differentiable_uncurry_parabolicCylinderU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Functions.html#TauCeti.differentiable_uncurry_parabolicCylinderU)), and the same for u₁ and u₂. This is what the identity theorem in a needs to extend the definite integrals of 8.1 beyond the half-plane of 6.1.
- **The rotational Laplace–Hermite identity** ([`hasSum_ascPochhammer_mul_hermite_of_abs_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Laplace/Continuation.html#TauCeti.hasSum_ascPochhammer_mul_hermite_of_abs_le_one)) sums a Hermite series of shifted Gaussian–Laplace integrals on the closed angle range. It is the analytic core of 12.13.5, stated for any family with `U`'s Laplace form.
- **The Barnes kernel bound** ([`exists_norm_barnes_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/BarnesKernel.html#TauCeti.exists_norm_barnes_kernel_le)) is in place with the Gamma residues, ready for the Mellin–Barnes forms 6.7.

### Roadmap coverage

Layers 1–5 are done. The open items the earlier report gave for Layers 2 and 3 are in fact proved: u₁ and u₂ are jointly holomorphic, and the initial values 3.2 are stated, as in [`parabolicCylinderU_zero_right`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Functions.html#TauCeti.parabolicCylinderU_zero_right). Layer 4 now has the iterated derivatives 4.3 and Whittaker's recurrences 4.4, and Layer 5 has the erfc cases 5.4 for real argument. Layer 6 has the Laplace form 6.1 and most of 6.6, but not positivity 6.2, the further integrals 6.3–6.5 or the Barnes line integrals 6.7. Layer 8 has the Taylor shifts 8.2 and the Laplace core of 8.3. It lacks the definite integrals 12.12.1–12.12.4 and 12.13.5 stated for `U`. Layer 9 has the definition, reality, smoothness, initial values and Wronskian of W (9.1–9.2) and the phase φ₂. The connection with `U` 9.3, the series 9.4, the Kummer form 9.5, the Bessel case 9.6 and the large-x expansions 9.7 remain. Layer 7 is untouched.

## The frontier

- **The rotational addition theorem 12.13.5 (8.3)** — every input is now proved: the Hermite cases 5.1, the Laplace form 6.1, the shifts 8.2 and the Laplace–Hermite identity. What remains is to instantiate that identity at e^{z²/4} U, with the endpoint and Abel-limit conventions of the README.
- **W connected to U (9.3)** — W, the oscillatory solutions 3.7, the connection formulas 3.5 and the phase φ₂ are all in. The Maclaurin series 9.4 and Kummer form 9.5 need only 2.1 and 9.1 and can go in parallel; the Bessel case 9.6 follows from 9.4.
- **Positivity and the further integrals (6.2–6.5)** — positivity 6.2 and the real integrals 6.3 need only 3.2 and 6.1, both proved. The loop and straight-line integrals 6.4–6.5 also need contour deformation.
- **The principal-sector expansion 12.9.1 (7.1)** — both inputs from this roadmap, 4.1 and 6.1, are proved. What remains is the rotated Laplace representation and Watson's lemma in sectors (AsymptoticExpansions §4.3). It gates the rest of Layer 7, 8.1 and 9.7.
- **Barnes line integrals (6.7)** — the connection formulas, 6.1 and the kernel bounds of 6.6 are in. What remains is the contour shifts and residue corrections, using AsymptoticExpansions §§8.2 and 8.7.
