<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"5a6d6866a623330eb6a57a74cddf620f43508598fbd98e84751270ab63c28db6","roadmap":"SpecialFunctionsParabolicCylinder","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: SpecialFunctionsParabolicCylinder

This file documents the status of the SpecialFunctionsParabolicCylinder roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers are done. Together they give the algebraic and differential theory of Weber's functions, every integral representation in DLMF 12.5, the large-argument asymptotics in principal and adjacent sectors, the definite integrals and addition theorems, and the real solutions W(a, ±x) with their large-x expansions. Nothing the README's scope lists is outstanding.

### Named results

- **The Laplace form of `U`** — U(a, z) = e^{−z²/4}/Γ(½ + a) · ∫₀^∞ t^{a−½} e^{−t²/2 − zt} dt for Re a > −½ and all complex z, DLMF 12.5.1. Most of the later analysis starts from this formula ([`parabolicCylinderU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LaplaceForm.html#TauCeti.parabolicCylinderU_eq_integral)).
- **The Poincaré expansion of `U`** — e^{z²/4} z^{a+½} U(a, z) ∼ ∑ (−1)^s (½ + a)_{2s}/(s! (2z²)^s) as z → ∞ in |arg z| ≤ 3π/4 − δ, for every complex a, with an O(|z|^{−2N}) remainder at every order (DLMF 12.9.1, [`isBigO_parabolicCylinderU_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/LargeArgument.html#TauCeti.isBigO_parabolicCylinderU_sub_sum)). The same holds for V, and for both in the adjacent sectors.
- **The rotational addition theorem** — DLMF 12.13.5 with the factor (cos t)^{−a−½}: U(a, x cos t + y sin t) is a series in (tan t)^m U(a+m, x) U(−m−½, y). It holds for |t| < π/4, on the closed range, and as an Abel limit at the endpoint ([`hasSum_parabolicCylinderU_rotational_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RotationalAddition.html#TauCeti.hasSum_parabolicCylinderU_rotational_addition)).
- **The connection of `W` with `U`** — W(a, x) = √(k/2) e^{πa/4} (e^{iρ} U(ia, x e^{−iπ/4}) + e^{−iρ} U(−ia, x e^{iπ/4})) for all real a and x, with k = √(1 + e^{2πa}) − e^{πa} and ρ = π/8 + φ₂(a)/2 (DLMF 12.14.4, [`parabolicCylinderW_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RotatedConnection.html#Real.parabolicCylinderW_eq)).
- **The large-x expansion of `W(a, ±x)`** — for x > 0, e^{−iω}(√(x/(2k)) W(a, x) + i √(kx/2) W(a, −x)) ∼ ∑ (−i)^r (½ + ia)_{2r}/(2^r r! x^{2r}), so that W(a, x) ≈ √(2k/x) cos ω and W(a, −x) ≈ √(2/(kx)) sin ω (DLMF 12.14.17–12.14.23, [`isBigO_parabolicCylinderW_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/OscillatoryExpansion.html#Real.isBigO_parabolicCylinderW_sub_sum)).

### Notable definitions and infrastructure

- **Joint holomorphy of `U`, `V` and `D`** in (a, z) ([`differentiable_uncurry_parabolicCylinderU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/Functions.html#TauCeti.differentiable_uncurry_parabolicCylinderU)). It drives every identity-theorem continuation in the parameter, from the definite integrals 12.12.1–12.12.3 to the parameter shifts that extend 12.9.1 from Re a > −½ to all a.
- **The real solution `W`** ([`parabolicCylinderW`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RealSolutions.html#Real.parabolicCylinderW)) is defined as the real part of a rotated combination of the even and odd solutions, with the Gamma-quotient initial values of DLMF 12.14.1–12.14.2. It is what Layer 9's Wronskian, series, Kummer, Bessel and asymptotic results are stated about.
- **Watson's lemma along a rotated ray** ([`hasAsymptoticExpansion_rayLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Ray.html#TauCeti.hasAsymptoticExpansion_rayLaplace)) works in logarithmic coordinates. It turns the rotated Laplace form into the sectorial expansions of Layer 7.

### Roadmap coverage

Layers 1–5 are done: the Kummer theory, Weber's equation with uniqueness, U, V and D with their Wronskians and connection formulas, the recurrences and iterated derivatives, and the Hermite and erfc cases. Layer 6 is done, from the Laplace form through the loop, straight-line and Barnes integrals. Layer 7 is done, covering the principal and adjacent sectors and the recessive characterization of U. Layer 8 is now done: the Taylor shifts and the rotational addition theorem were already in, and the last definite integral, 12.12.4 for U(a, z)² + Ū(a, z)² ([`parabolicCylinderU_sq_add_sq_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/ProductIntegral.html#TauCeti.parabolicCylinderU_sq_add_sq_eq_integral)), has joined 12.12.1–12.12.3. Layer 9 is now done as well. The connection 9.3 and the large-x expansions 9.7 complete the definition, Wronskian, Maclaurin series, Kummer forms and Bessel case proved earlier. The README's checks are in too, such as W(a, 0) > 0, W′(a, 0) < 0, φ₂(−a) = −φ₂(a), φ₂′(0) = −γ − 2 log 2 and w₁(0, x) = 1 − x⁴/48 + O(x⁸).

## The frontier

- **Nothing within scope remains.** Every item in the README's completion list is proved. The README puts the natural next topics outside its scope: uniform expansions for large parameter, the zeros, the complex-erfc expansion 12.13.6, and Kummer's second function with the Whittaker functions.
