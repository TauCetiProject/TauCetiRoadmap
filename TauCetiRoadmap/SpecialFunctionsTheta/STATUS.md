<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsTheta","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Laplace transforms of DLMF 20.10.4-20.10.5 (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the power series and lattice sums (5.3)","state":"partial"},{"id":"Layer 6","remaining":"mapping theorem (6.2), hypergeometric and Carlson forms on F + 2n (6.4), Carlson forms in z (6.5)","state":"partial"},{"id":"Layer 7","remaining":"the order-N basis theorem in genus g (7.4) and the symplectic transformation law (7.6)","state":"partial"}],"readme_sha":"ce87191a52307e1528d29ac176a80469234dc9838d1d3fa3bd9a0093908e0289","roadmap":"SpecialFunctionsTheta","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: SpecialFunctionsTheta

This file documents the status of the SpecialFunctionsTheta roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 are done. Layer 3 lacks only the Laplace transforms, and Layer 5 lacks only the power series. In Layer 6 the mapping theorem for λ, and everything that depends on it, is still missing. Layer 7 now has Riemann's formula and joint holomorphy, but neither the order-N basis theorem nor the symplectic transformation law.

### Named results

- **Riemann's theta formula**: in Jacobi's form, 2θ₃(w)θ₃(x)θ₃(y)θ₃(z) is the sum of the θⱼ at the orthogonally transformed arguments ([`two_mul_jacobiThetaThree_mul_eq_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/RiemannFormula.html#TauCeti.two_mul_jacobiThetaThree_mul_eq_sum)). In genus g, θ(x)θ(y)θ(u)θ(v) is 2^{−g} times a sum over all half-integer characteristics ([`riemannTheta_mul_four`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RiemannTheta/RiemannFormula.html#TauCeti.riemannTheta_mul_four)).
- **Jacobi's imaginary transformation**: for all four functions, (−iτ)^{1/2}θⱼ(z|τ) is a Gaussian factor times a theta function at −1/τ ([for θ₁](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Inversion.html#TauCeti.jacobiThetaOne_neg_inv)). Its arithmetic shadow, **Landsberg–Schaar reciprocity**, states n^{−1/2}G(m, n) = e^{−πi/4}m^{−1/2}G(−n, m) for mn even ([`sum_range_cexp_neg_pi_I_sq_mul_div_reciprocity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/GaussSum.html#TauCeti.sum_range_cexp_neg_pi_I_sq_mul_div_reciprocity)).
- **Jacobi's derivative formula**: θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ) = 2η(τ)³ ([`deriv_jacobiThetaOne_zero_eq_eta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/DerivativeFormula.html#TauCeti.deriv_jacobiThetaOne_zero_eq_eta)).
- **Jacobi's inversion and Jacobi's formula for K**: every k in (0, 1) is k(it) for exactly one t > 0 ([`existsUnique_thetaModulus_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/AGM.html#TauCeti.existsUnique_thetaModulus_eq)). At that t, K(k) = (π/2)θ₃²(0|it) and K(k′) = tK(k) ([`legendreK_thetaModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/AGM.html#TauCeti.legendreK_thetaModulus)). Both are proved through the AGM of the theta constants.
- **The Mellin transforms of the theta constants**: for Re s > 1, ∫₀^∞ x^{s−1}(θ₃(0|ix²) − 1) dx = π^{−s/2}Γ(s/2)ζ(s) ([`mellin_jacobiThetaThree_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Mellin.html#TauCeti.mellin_jacobiThetaThree_sub_one)). Companions cover θ₂ and 1 − θ₄, including the value log 2 at s = 1.

### Notable definitions and infrastructure

- **The modulus and λ.** k = θ₂²/θ₃² and k′ = θ₄²/θ₃² satisfy [k² + k′² = 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus_sq_add_thetaComplModulus_sq). The modular λ, defined as an eta quotient, equals [k²](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Theta.html#TauCeti.ModularForm.modularLambda_eq_thetaModulus_sq), so its Γ(2) laws apply to the theta quotient.
- **Carlson's combined theta functions** ([`combinedTheta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/CombinedQuotient.html#TauCeti.combinedTheta)). One definition covers the twelve quotients φ_{p,q}, and they are shown to be the Jacobian elliptic functions of u = θ₃²(0|τ)z. This is the bridge that the downstream elliptic-function roadmaps consume.
- **The genus-g theta function with characteristics** ([`riemannThetaChar`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RiemannTheta/Basic.html#TauCeti.riemannThetaChar)). It converges absolutely and locally uniformly in (z, Ω), and it is [holomorphic on the Siegel upper half space](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RiemannTheta/Analytic.html#TauCeti.contMDiff_riemannThetaChar). It is quasi-periodic, its parity is known, and it satisfies the [product formula](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RiemannTheta/Product.html#TauCeti.riemannTheta_mul_riemannTheta) into the functions of order 2.

### Roadmap coverage

- **Done:** Layers 1, 2 and 4. Layer 1's termwise-differentiated series and the parity of derivatives at 0 have now landed.
- **Layer 3 (partial).** The inversion, the Landsberg–Schaar reciprocity and the Mellin transforms are done. The Laplace transforms (3.4) are not found.
- **Layer 5 (partial).** Everything except the power series and lattice sums of 5.3.
- **Layer 6 (partial).** 6.1, 6.3 and 6.6 are done. From 6.5, only the rectangular Carlson identities of DLMF 20.9.4–20.9.5 are proved. 6.4 has only a Carlson formula for λ on preconnected regions that meet a line Re τ = 2n and avoid the cut. The mapping theorem (6.2), the hypergeometric form on F + 2n and Carlson's forms in z are not found.
- **Layer 7 (partial).** 7.1–7.3 and 7.5 are done. 7.4 has the product rule and the square identity, but not the basis theorem for order-N functions. The symplectic transformation law (7.6) is not found.

## The frontier

- **The mapping theorem (6.2).** This says that λ maps F bijectively onto the slit plane. The [argument principle](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/ArgumentPrinciple.html#TauCeti.argumentPrinciple_windingNumber_of_analyticOnNhd) is available, as are λ's cusp limits and translation laws. Once 6.2 is proved, the [preconnected Carlson formula](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Carlson.html#TauCeti.carlsonRF_one_sub_modularLambda_of_isPreconnected) should specialise to F + 2n, giving the rest of 6.4.
- **The order-N basis in genus g (7.4).** The space of order-N theta functions has the N^g functions θ[a/N, 0](Nz|NΩ) as a basis, with unique coefficients. The genus-one [expansion theorem](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/OrderN.html#TauCeti.existsUnique_eq_sum_thetaBasis) is the model.
- **The power series (5.3).** These need the lattice sums δ₂ⱼ, α₂ⱼ, β₂ⱼ and γ₂ⱼ as iterated sums, and each θⱼ(πz) as an exponential series in its own disc.
- **Carlson's forms in z (6.5).** These are the two corrected identities for R_F of the normalised θⱼ², one on the rectangle for τ = it and one near 0 for general τ. Neither has begun.
- **The Laplace transforms (3.4) and the symplectic law (7.6).** The Laplace transforms are the last item of Layer 3. The symplectic law is further off: it needs Poisson summation on ℤ^g and generators of Sp_{2g}(ℤ).
