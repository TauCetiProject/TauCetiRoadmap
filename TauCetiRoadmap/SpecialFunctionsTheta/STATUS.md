<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsTheta","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the heat equation (1.4), theta functions of order N (1.5), termwise-differentiated series in 1.2","state":"partial"},{"id":"Layer 2","remaining":"addition and duplication formulas (2.3) and Watson's identities between tau and 2 tau (2.4)","state":"partial"},{"id":"Layer 3","remaining":"Landsberg-Schaar reciprocity (3.2), Mellin transforms and zeta (3.3), Laplace transforms (3.4)","state":"partial"},{"id":"Layer 4","remaining":"eta form and sine products (4.3), HasProd for theta1 and theta2, Landen's transformations (4.4), Ramanujan's theta (4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ce87191a52307e1528d29ac176a80469234dc9838d1d3fa3bd9a0093908e0289","roadmap":"SpecialFunctionsTheta","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsTheta

This file documents the status of the SpecialFunctionsTheta roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Jacobi's four theta functions are in place, with their series, symmetries and quasi-periodicity. The core results of Layers 2–4 have landed: Riemann's theta formula and the quartic identity, the inversion τ ↦ −1/τ, and the zeros and derivative formula from the products. Every one of Layers 1–4 still has open subsections. Logarithmic derivatives (Layer 5), the modular function λ with the elliptic integrals (Layer 6) and genus g (Layer 7) have not begun.

### Named results

- **Riemann's theta formula** — in Jacobi's form, 2θ₃(w)θ₃(x)θ₃(y)θ₃(z) is the sum over j of θⱼ at the orthogonally transformed arguments, for all complex arguments (`TauCeti.two_mul_jacobiThetaThree_mul_eq_sum`). Its specialisations give the four quadratic relations and **Jacobi's quartic identity** θ₃⁴(0|τ) = θ₂⁴(0|τ) + θ₄⁴(0|τ) (`TauCeti.jacobiThetaThree_zero_pow_four`).
- **Jacobi's imaginary transformation** — for all four functions, (−iτ)^{1/2} θⱼ(z|τ) is an explicit Gaussian factor times a theta function at −1/τ, with the principal square root (`TauCeti.jacobiThetaOne_neg_inv` and its three companions).
- **The zeros of the theta functions** — for Im τ > 0, θ₁ vanishes exactly on the lattice (m + nτ)π ([`jacobiThetaOne_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.jacobiThetaOne_eq_zero_iff)), the other three vanish exactly on its half-period translates, and every zero is simple ([`deriv_jacobiThetaOne_ne_zero_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.deriv_jacobiThetaOne_ne_zero_of_eq_zero)).
- **Jacobi's derivative formula** — θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ) (`TauCeti.deriv_jacobiThetaOne_zero`). The product form θ₁′(0|τ) = 2e^{iπτ/4}(∏(1 − Qⁿ))³ with Q = e^{2πiτ} is [`hasDerivAt_jacobiThetaOne_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.hasDerivAt_jacobiThetaOne_zero).
- **Quasi-periodicity on the lattice πℤ + πτℤ** — each θⱼ picks up the factor ±q^{−n²}e^{−2inz} under z ↦ z + (m + nτ)π ([`jacobiThetaOne_add_lattice`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Periodicity.html#TauCeti.jacobiThetaOne_add_lattice)). The same file has the half-period translations and the law under τ ↦ τ + 1.

### Notable definitions and infrastructure

- **The four functions** [`jacobiThetaOne`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.jacobiThetaOne), …, [`jacobiThetaFour`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.jacobiThetaFour) are defined through Mathlib's `jacobiTheta₂`, with the multiplier [`thetaMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.thetaMultiplier). Every Mathlib fact about `jacobiTheta₂` therefore transfers directly. The Fourier series are proved as theorems.
- **The triple product through `qTheta`** ([`jacobiThetaOne_eq_qTheta_mul_tprod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.jacobiThetaOne_eq_qTheta_mul_tprod) and its companions) writes each θⱼ as an elementary factor times the theta product times Euler's function. Everything multiplicative in Layers 4–5 will come from this.

### Roadmap coverage

- **Layer 1 (partial).** 1.1 and 1.3 are done, as is 1.2 apart from the termwise-differentiated series and the parity statements for iterated derivatives. The heat equation (1.4) and the spaces of theta functions of order N (1.5) are open.
- **Layer 2 (partial).** Riemann's formula, the quadratic relations and the quartic identity (2.1–2.2) are done. Addition and duplication (2.3) and Watson's identities between τ and 2τ (2.4) are open.
- **Layer 3 (partial).** The inversion (3.1) is done. Landsberg–Schaar reciprocity, the Mellin transforms and the Laplace transforms (3.2–3.4) are open.
- **Layer 4 (partial).** The product formulas, zeros, simplicity, non-vanishing of the theta constants and Jacobi's derivative formula are done. Two gaps remain in 4.2–4.3: θ₁ and θ₂ appear only as identities through `qTheta`, not as `HasProd` of their sine and cosine factors, and the η-form and the sine products are missing. Landen's transformations (4.4) and Ramanujan's theta function (4.5) are open.
- **Layers 5, 6 and 7 (untouched).**

## The frontier

- **θ₁′(0|τ) = 2η(τ)³ (4.3).** The product side is already proved, so what remains is to identify (∏(1 − Qⁿ))³e^{iπτ/4} with the cube of Mathlib's `ModularForm.eta`. The sine and cosine products of DLMF 20.5.5–20.5.8 are also still to be done.
- **Addition, duplication and Watson's identities (2.3–2.4).** These are specialisations of Riemann's formula and a reindexing of a double sum. Landen's transformations (4.4) and the AGM step of 6.3 depend on them.
- **The modulus and λ (6.1).** The inputs are now there. The quartic identity gives k² + k′² = 1, the non-vanishing theta constants make k holomorphic, and τ ↦ τ + 1 and the inversion give the transformation laws of λ. Jacobi's inversion on the imaginary axis is the substantive part.
- **The heat equation and the theta functions of order N (1.4–1.5).** These would finish Layer 1, and 1.5 is also the model for 7.4. Tau Ceti has a related space of level-k theta sections with real characteristics (`TauCeti.characteristicTheta`), which may shorten 1.5.
- **Landsberg–Schaar reciprocity (3.2).** Gauss's evaluation of the quadratic Gauss sum is already in Tau Ceti. What remains is the limit of the inversion at a rational point.
