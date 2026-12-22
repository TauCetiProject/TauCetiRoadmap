<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsTheta","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"termwise-differentiated series and parity of iterated derivatives (1.2); identify theta1, theta2, theta4 as characteristic thetas (1.5)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Landsberg-Schaar reciprocity (3.2) and the Laplace transforms (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the power series and lattice sums (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Jacobi's inversion on the imaginary axis (6.1); the mapping theorem, K via theta constants, Carlson forms (6.2-6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ce87191a52307e1528d29ac176a80469234dc9838d1d3fa3bd9a0093908e0289","roadmap":"SpecialFunctionsTheta","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SpecialFunctionsTheta

This file documents the status of the SpecialFunctionsTheta roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 4 are done. Layer 2 covers Riemann's theta formula and everything it implies. Layer 4 covers the products, zeros, theta constants, θ₁′(0) = 2η³, Landen's transformations and Ramanujan's theta function. Layers 1, 3, 5 and 6 each have one or two subsections left, and Layer 7 (genus g) has not begun.

### Named results

- **Riemann's theta formula**: in Jacobi's form, 2θ₃(w)θ₃(x)θ₃(y)θ₃(z) is the sum of the θⱼ at the orthogonally transformed arguments ([`two_mul_jacobiThetaThree_mul_eq_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/RiemannFormula.html#TauCeti.two_mul_jacobiThetaThree_mul_eq_sum)). It yields the quartic identity and the addition and duplication formulas.
- **Jacobi's imaginary transformation**: for all four functions, (−iτ)^{1/2}θⱼ(z|τ) is a Gaussian factor times a theta function at −1/τ, with the principal square root ([for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Inversion.html#TauCeti.jacobiThetaOne_neg_inv)).
- **Jacobi's derivative formula**: θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ) = 2η(τ)³, with Mathlib's Dedekind eta ([`deriv_jacobiThetaOne_zero_eq_eta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/DerivativeFormula.html#TauCeti.deriv_jacobiThetaOne_zero_eq_eta)). It comes together with the sine and cosine products of DLMF 20.5.5–20.5.8.
- **The Mellin transforms of the theta constants**: for Re s > 1, ∫₀^∞ x^{s−1}(θ₃(0|ix²) − 1) dx = π^{−s/2}Γ(s/2)ζ(s) ([`mellin_jacobiThetaThree_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Mellin.html#TauCeti.mellin_jacobiThetaThree_sub_one)). The companions for θ₂ and for 1 − θ₄ include the value log 2 at s = 1.
- **The double products**: each θⱼ is an iterated limit of products of 1 + z/wⱼ(m, n) over the shifted lattice, in Eisenstein's order. They cannot converge absolutely ([for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/DoubleProduct.html#Complex.tendsto_jacobiThetaOne_doubleProd)).

### Notable definitions and infrastructure

- **The four functions** are defined through Mathlib's `jacobiTheta₂` ([`jacobiThetaOne`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.html#TauCeti.jacobiThetaOne) and its companions), so every Mathlib fact about `jacobiTheta₂` transfers directly.
- **The triple product in two forms.** Through the theta product `qTheta`, it gives the zeros and theta constants. In Ramanujan's form f(a, b) = (−a; ab)_∞(−b; ab)_∞(ab; ab)_∞ ([`ramanujanGeneralTheta_eq_tprod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Ramanujan.html#TauCeti.ramanujanGeneralTheta_eq_tprod)), it holds in any complete normed field.
- **The modulus and λ.** k = θ₂²/θ₃² and k′ = θ₄²/θ₃² satisfy [k² + k′² = 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus_sq_add_thetaComplModulus_sq) and swap under τ ↦ −1/τ. Tau Ceti's modular λ is defined as an eta quotient, and it is proved to be [k²](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Theta.html#TauCeti.ModularForm.modularLambda_eq_thetaModulus_sq). Its Γ(2)-invariance, its [inversion law](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Basic.html#TauCeti.ModularForm.modularLambda_neg_one_div), its translation laws and the fact that it avoids 0 and 1 therefore all apply to the theta quotient.

### Roadmap coverage

- **Done: Layers 2 and 4.** In Layer 4, the products of 4.2 are stated as `∏'` identities, backed by locally uniform convergence of the general cosine product. Ready-made `HasProd` statements exist only for θ₃ and θ₄.
- **Layer 1 (partial).** 1.1, 1.3 and the heat equation are done. 1.2 is done apart from the termwise-differentiated series and the parity of iterated derivatives at 0. The content of 1.5 exists in a different normalisation (period 1, real characteristics): the level-k theta sections have the characteristic theta functions as a basis, have [dimension k](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Sections.html#TauCeti.finrank_thetaSections), and satisfy the product rule. Identifying θ₁, θ₂ and θ₄ as characteristic theta functions is not established here.
- **Layer 3 (partial).** The inversion (3.1) and the Mellin transforms (3.3) are done. Landsberg–Schaar reciprocity (3.2) and the Laplace transforms (3.4) are open.
- **Layer 5 (partial).** The logarithmic derivatives, double products, derivatives at zero and Watson's expansion are done. The power series (5.3) are open.
- **Layer 6 (partial).** 6.1 is done except Jacobi's inversion on the imaginary axis. The mapping theorem, K through θ₃², and the Carlson forms (6.2–6.6) are not begun.
- **Layer 7 (untouched).** The index holds a Siegel upper half-space but no genus-g theta function.

## The frontier

- **Jacobi's inversion (6.1).** What remains is the existence and uniqueness, for 0 < k < 1, of the t > 0 with k(it) = k. After that, 6.3's K = (π/2)θ₃²(0|it) needs only the AGM argument: [both halves of the AGM step](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaThree_zero_sq_add_jacobiThetaFour_zero_sq) and the inversion law for λ are already proved.
- **The power series (5.3).** This is the last subsection of Layer 5. It needs the lattice sums δ₂ⱼ, α₂ⱼ, β₂ⱼ, γ₂ⱼ as iterated sums, and the exponential series for θⱼ(πz) in the correct disc for each function. The double products it builds on are in place.
- **Landsberg–Schaar reciprocity (3.2).** [Gauss's evaluation of the quadratic Gauss sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/GaussSum.html#TauCeti.sum_range_cexp_two_pi_I_sq_div) is already in Tau Ceti. What remains is the limit of the inversion at a rational point.
- **The Laplace transforms (3.4).** These need termwise integration for t ≥ 1 and the inversion as t → 0+.
- **Layer 1's loose ends.** Two pieces remain: the termwise-differentiated Fourier series with the parity of iterated derivatives at 0, and identifying the four θⱼ as level-one characteristic theta functions, which would tie 1.5's basis theorem to this roadmap's normalisation.
