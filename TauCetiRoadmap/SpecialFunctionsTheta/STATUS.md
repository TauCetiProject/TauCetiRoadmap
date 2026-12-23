<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsTheta","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"termwise-differentiated Fourier series and parity of iterated derivatives at 0 (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Landsberg-Schaar reciprocity in unsquared form (3.2) and the Laplace transforms (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the power series and lattice sums (5.3)","state":"partial"},{"id":"Layer 6","remaining":"mapping theorem (6.2), hypergeometric and Carlson forms on F + 2n (6.4), Carlson forms in z (6.5), combined theta functions (6.6)","state":"partial"},{"id":"Layer 7","remaining":"holomorphy in Omega (7.1), order-N theta functions (7.4), Riemann's formula in genus g (7.5), the modular transformation (7.6)","state":"partial"}],"readme_sha":"ce87191a52307e1528d29ac176a80469234dc9838d1d3fa3bd9a0093908e0289","roadmap":"SpecialFunctionsTheta","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SpecialFunctionsTheta

This file documents the status of the SpecialFunctionsTheta roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 4 are done. Layer 2 is Riemann's theta formula and its consequences; Layer 4 is the products, zeros, theta constants and Landen's transformations. Every other layer has started. Layer 6 now has Jacobi's inversion and K through θ₃², but not the mapping theorem or what depends on it. Layer 7 (genus g) has its definition, convergence, quasi-periodicity and parity, but none of its later results.

### Named results

- **Riemann's theta formula**: in Jacobi's form, 2θ₃(w)θ₃(x)θ₃(y)θ₃(z) is the sum of the θⱼ evaluated at the orthogonally transformed arguments ([`two_mul_jacobiThetaThree_mul_eq_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/RiemannFormula.html#TauCeti.two_mul_jacobiThetaThree_mul_eq_sum)).
- **Jacobi's imaginary transformation**: for all four functions, (−iτ)^{1/2}θⱼ(z|τ) is a Gaussian factor times a theta function at −1/τ, with the principal square root ([for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Inversion.html#TauCeti.jacobiThetaOne_neg_inv)).
- **Jacobi's derivative formula**: θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ) = 2η(τ)³, using Mathlib's Dedekind eta ([`deriv_jacobiThetaOne_zero_eq_eta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/DerivativeFormula.html#TauCeti.deriv_jacobiThetaOne_zero_eq_eta)).
- **Jacobi's inversion and Jacobi's formula for K**: every k in (0, 1) is k(it) for exactly one t > 0 ([`existsUnique_thetaModulus_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/AGM.html#TauCeti.existsUnique_thetaModulus_eq)). At that t, K(k) = (π/2)θ₃²(0|it) and K(k′) = tK(k) ([`legendreK_thetaModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/AGM.html#TauCeti.legendreK_thetaModulus)). Both are proved through the AGM of the theta constants.
- **The Mellin transforms of the theta constants**: for Re s > 1, ∫₀^∞ x^{s−1}(θ₃(0|ix²) − 1) dx = π^{−s/2}Γ(s/2)ζ(s) ([`mellin_jacobiThetaThree_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Mellin.html#TauCeti.mellin_jacobiThetaThree_sub_one)). There are companions for θ₂ and for 1 − θ₄, including the value log 2 at s = 1.

### Notable definitions and infrastructure

- **The modulus and λ.** k = θ₂²/θ₃² and k′ = θ₄²/θ₃² satisfy [k² + k′² = 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus_sq_add_thetaComplModulus_sq). Tau Ceti defines the modular λ as an eta quotient and proves it equals [k²](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Theta.html#TauCeti.ModularForm.modularLambda_eq_thetaModulus_sq). Its Γ(2)-invariance, inversion and translation laws therefore apply to the theta quotient.
- **Theta functions of order N.** The basis [`thetaBasis`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/OrderN.html#TauCeti.thetaBasis) Θ^{a,b}_{N,r} spans the entire functions with the order-N quasi-periodicity, with unique coefficients. At level one it gives θ₃, θ₄, θ₂ and iθ₁.
- **The genus-g theta function with characteristics** ([`riemannThetaChar`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RiemannTheta/Basic.html#TauCeti.riemannThetaChar)). It converges absolutely and uniformly on slabs whenever the quadratic form of Im Ω is positive. It is entire in z and quasi-periodic, and its parity under half-integer characteristics is proved. Joint holomorphy in Ω is not stated.

### Roadmap coverage

- **Done:** Layers 2 and 4.
- **Layer 1 (partial).** 1.1, 1.3, 1.4 and 1.5 are done. 1.2 is done except the termwise-differentiated series and the parity of iterated derivatives at 0.
- **Layer 3 (partial).** The inversion (3.1) and the Mellin transforms (3.3) are done. The Laplace transforms (3.4) are open. For Landsberg–Schaar (3.2), only a squared form is in the index ([`sq_sum_range_cexp_two_pi_I_mul_sq_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/SqrtTwoCubic.html#TauCeti.sq_sum_range_cexp_two_pi_I_mul_sq_div), from another roadmap's module).
- **Layer 5 (partial).** Everything except the power series and lattice sums of 5.3.
- **Layer 6 (partial).** 6.1 and 6.3 are done. From 6.5, only the rectangular Carlson identities of DLMF 20.9.4–20.9.5 are proved. 6.4 has only a Carlson formula for λ on preconnected regions that meet a line Re τ = 2n and avoid the cut. The mapping theorem (6.2), the hypergeometric form, Carlson's forms in z, and the combined theta functions (6.6) are not found.
- **Layer 7 (partial).** 7.1–7.3 are done, except holomorphy in Ω. The order-N theory (7.4), Riemann's formula in genus g (7.5) and the symplectic transformation law (7.6) are not found.

## The frontier

- **The mapping theorem (6.2).** λ maps F bijectively onto the slit plane. Tau Ceti already has the [argument principle](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/ArgumentPrinciple.html#TauCeti.argumentPrinciple_windingNumber_of_analyticOnNhd) it needs, along with λ's cusp limits and translation laws. Once 6.2 is proved, the [preconnected Carlson formula](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Carlson.html#TauCeti.carlsonRF_one_sub_modularLambda_of_isPreconnected) should specialise to F + 2n, and the hypergeometric form of 6.4 can follow.
- **Theta functions of order N and Riemann's formula in genus g (7.4–7.5).** The genus-one proof of the basis theorem is the model for 7.4. The Riemann formula needs the orthogonal change of variables on (ℤ^g)⁴.
- **The power series (5.3).** This is the last subsection of Layer 5. It needs the lattice sums δ₂ⱼ, α₂ⱼ, β₂ⱼ, γ₂ⱼ as iterated sums, and each θⱼ(πz) as an exponential series in its own disc.
- **Carlson's forms in z and the combined theta functions (6.5–6.6).** Neither has begun.
- **Layer 3's remainder and Layer 1's loose end.** For Landsberg–Schaar, the unsquared identity with its sign is missing. The Laplace transforms (3.4) are open, as are the termwise-differentiated Fourier series of 1.2. The modular transformation in genus g (7.6) is further off: it needs Poisson summation on ℤ^g and generators of Sp_{2g}(ℤ).
