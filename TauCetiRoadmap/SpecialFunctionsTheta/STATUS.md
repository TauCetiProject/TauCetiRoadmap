<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsTheta","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"theta functions of order N (1.5); termwise-differentiated series and parity of iterated derivatives at 0 (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Landsberg-Schaar reciprocity (3.2), Mellin transforms and zeta (3.3), Laplace transforms (3.4)","state":"partial"},{"id":"Layer 4","remaining":"theta1'(0) = 2 eta^3 and the sine products (4.3), Ramanujan's theta (4.5); HasProd form of the 4.2 products not established","state":"partial"},{"id":"Layer 5","remaining":"double products (5.2), power series (5.3), Watson's expansion (5.5)","state":"partial"},{"id":"Layer 6","remaining":"the modulus and lambda (6.1) first; the AGM step identities it needs for 6.3 are already proved","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ce87191a52307e1528d29ac176a80469234dc9838d1d3fa3bd9a0093908e0289","roadmap":"SpecialFunctionsTheta","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SpecialFunctionsTheta

This file documents the status of the SpecialFunctionsTheta roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is now done: Riemann's theta formula and all the identities it implies, through addition, duplication and Watson's identities between τ and 2τ. Layers 1, 3, 4 and 5 each have their core results and some open subsections. The modular function λ with the elliptic integrals (Layer 6) and genus g (Layer 7) have not begun.

### Named results

- **Riemann's theta formula** — in Jacobi's form, 2θ₃(w)θ₃(x)θ₃(y)θ₃(z) is the sum over j of θⱼ at the orthogonally transformed arguments, for all complex arguments (`TauCeti.two_mul_jacobiThetaThree_mul_eq_sum`). Its specialisations give Jacobi's quartic identity θ₃⁴(0|τ) = θ₂⁴(0|τ) + θ₄⁴(0|τ) and the addition formulas, such as [θ₁(z + w)θ₁(z − w)θ₄²(0) = θ₃²(z)θ₂²(w) − θ₂²(z)θ₃²(w)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Addition.html#TauCeti.jacobiThetaOne_add_mul_jacobiThetaOne_sub).
- **Jacobi's imaginary transformation** — for all four functions, (−iτ)^{1/2} θⱼ(z|τ) is an explicit Gaussian factor times a theta function at −1/τ, with the principal square root (`TauCeti.jacobiThetaOne_neg_inv` and its three companions).
- **The zeros of the theta functions** — for Im τ > 0, θ₁ vanishes exactly on the lattice (m + nτ)π ([`jacobiThetaOne_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.jacobiThetaOne_eq_zero_iff)), the other three vanish exactly on its half-period translates, and every zero is simple. Jacobi's derivative formula θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ) comes from the same products.
- **Landen's transformations** — θⱼ at (2z|2τ) and (4z|4τ) as products of theta functions at τ, for all four functions ([order 2 for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaOne_two_mul_two_mul)). They come with the eta form θ₁(z|2τ)θ₃(z|2τ)/θ₁(z|τ + ½) = e^{−iπ/8}η(τ)η(4τ)/η(2τ) ([`jacobiThetaOne_mul_jacobiThetaThree_div_eq_eta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaOne_mul_jacobiThetaThree_div_eq_eta)), which corrects DLMF 20.7.34.
- **The heat equation** — ∂θⱼ/∂τ = −(iπ/4)∂²θⱼ/∂z² for each of the four functions, for Im τ ≠ 0 ([for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/HeatEquation.html#TauCeti.hasDerivAt_jacobiThetaOne_snd)).

### Notable definitions and infrastructure

- **The four functions** [`jacobiThetaOne`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.jacobiThetaOne), …, [`jacobiThetaFour`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.jacobiThetaFour) are defined through Mathlib's `jacobiTheta₂`, so every Mathlib fact about `jacobiTheta₂` transfers directly.
- **The triple product through `qTheta`** ([`jacobiThetaOne_eq_qTheta_mul_tprod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Product.html#TauCeti.jacobiThetaOne_eq_qTheta_mul_tprod) and its companions) writes each θⱼ as an elementary factor times the theta product times Euler's function. The zeros and theta constants come from it.
- **The general cosine product** ∏_{k ≥ 0}(1 − 2bQᵏ cos 2z + b²Q²ᵏ) has its logarithmic derivative computed once, with locally uniform convergence ([`hasSumLocallyUniformlyOn_logDeriv_tprod_cos`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/LogDeriv.html#TauCeti.hasSumLocallyUniformlyOn_logDeriv_tprod_cos)), along with its second derivative at 0. Specialising b and Q gives all four logarithmic derivatives and all four derivatives at zero of Layer 5.

### Roadmap coverage

- **Layer 1 (partial).** 1.1, 1.3 and the heat equation (1.4) are done, as is 1.2 apart from the termwise-differentiated series and the parity of iterated derivatives at 0. The theta functions of order N (1.5) are open.
- **Layer 2 (done).** Riemann's formula, the quadratic relations, the quartic identity, the addition and duplication formulas, the derivative of θ₂/θ₄, and Watson's identities.
- **Layer 3 (partial).** The inversion (3.1) is done. Landsberg–Schaar reciprocity, the Mellin transforms and the Laplace transforms (3.2–3.4) are open.
- **Layer 4 (partial).** Done: the products, zeros, theta constants, Jacobi's derivative formula, the classical cosine products of DLMF 20.5.1–20.5.4 as identities with `∏'`, and Landen's transformations with the eta form (4.4). Open: θ₁′(0|τ) = 2η(τ)³ and the sine products (4.3), and Ramanujan's theta function (4.5). Whether the 4.2 products are available as `HasProd` with locally uniform convergence is not established here.
- **Layer 5 (partial).** The logarithmic derivatives (5.1) and the derivatives at zero (5.4) are done. The double products (5.2), the power series (5.3) and Watson's expansion (5.5) are open.
- **Layers 6 and 7 (untouched).**

## The frontier

- **θ₁′(0|τ) = 2η(τ)³ (4.3).** The product side is proved; what remains is matching e^{iπτ/4}(∏(1 − Qⁿ))³ with the cube of Mathlib's `ModularForm.eta`. The sine products of DLMF 20.5.5–20.5.8 are also still open.
- **The modulus and λ (6.1).** The quartic identity gives k² + k′² = 1, and τ ↦ τ + 1 with the inversion gives the transformation laws. Jacobi's inversion on the imaginary axis is the substantive part. Both halves of the AGM step are proved ([`jacobiThetaThree_zero_sq_add_jacobiThetaFour_zero_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaThree_zero_sq_add_jacobiThetaFour_zero_sq)), so the formula K = (π/2)θ₃²(0|it) in 6.3 waits only on 6.1.
- **Watson's expansion (5.5).** It needs only the products of 4.2,. The double products and power series, iterated limits in Eisenstein's order, are the harder part of Layer 5.
- **The theta functions of order N (1.5).** This would finish Layer 1, and it is the model for 7.4.
- **Landsberg–Schaar reciprocity (3.2).** Gauss's evaluation of the quadratic Gauss sum is already in Tau Ceti. What remains is the limit of the inversion at a rational point.
