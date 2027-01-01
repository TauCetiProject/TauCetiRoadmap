<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the inversion k² ↦ τ (3.1), Carlson's canonical parameter (3.3), the functions of a complex modulus (3.4) and the limits k → 0, 1 (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the reciprocal and imaginary moduli (4.2, 4.3) and the modulus forms of 4.1, 4.4 and 4.5, all needing 3.4","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Fourier series (6.1) and expansions over the poles (6.2)","state":"partial"},{"id":"Layer 7","remaining":"the ℰ addition theorem and the K-shifts of ℰ and Z (7.2), Carlson's form of E (7.4), modulus forms","state":"partial"},{"id":"Layer 8","remaining":"the inversion sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, needing 3.4","state":"partial"}],"readme_sha":"d54f30cd3659d0a417665fcb4e104351cf0d769d8378246e2e2d57efbbef8afc","roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SpecialFunctionsJacobiElliptic

This file documents the status of the SpecialFunctionsJacobiElliptic roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 5 are done. In the τ form the twelve functions have nearly all their classical theory. What is missing mostly needs the functions of a complex modulus, and Layer 3 has only its first result, so Layers 3, 4, 6, 7 and 8 are partial.

### Named results

- **Legendre's relation**: E K′ + E′ K − K K′ = π/2 for every τ in the upper half-plane, with K′ = K(−1/τ) and E′ = E(−1/τ) ([`jacobiETau_legendre`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiETau_legendre)).
- **Weierstrass's ℘ through the Jacobian functions**: for the lattice ℤτ + ℤ, (2K)⁻²℘(u/2K) = ns²u − (1 + k²)/3, with the three half-period values, and the Weierstrass ζ is ℰ + cs dn − (2 − k²)u/3 after the same scaling ([`weierstrassP_jacobiK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Weierstrass.html#TauCeti.weierstrassP_jacobiK), [`weierstrassZeta_div_two_mul_jacobiK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Weierstrass.html#TauCeti.weierstrassZeta_div_two_mul_jacobiK)).
- **Landen's and Gauss's transformations**: sn((1 + k₁)w|τ) = (1 + k₁) sn(w|2τ)/(1 + k₁ sn²(w|2τ)) with k₁ = k(2τ) = (1 − k′)/(1 + k′) and (1 + k₁)K(2τ) = K(τ). Companions for cn and dn and Gauss's laws from τ/2 to τ come with it ([`jacobiSnTau_landen`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Landen.html#TauCeti.jacobiSnTau_landen), [`jacobiSnTau_gauss`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Landen.html#TauCeti.jacobiSnTau_gauss)).
- **The addition theorems**: sn(u + v) = (sn u cn v dn v + sn v cn u dn u)/(1 − k² sn²u sn²v) and its companions hold off the poles ([`jacobiSnTau_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Addition/Tau.html#TauCeti.jacobiSnTau_add)).
- **Jacobi's imaginary transformation**: sn(iu|τ) = i sc(u|−1/τ), cn(iu|τ) = nc(u|−1/τ) and dn(iu|τ) = dc(u|−1/τ), with the other nine rows and the forms for ℰ and Z ([`jacobiSnTau_I_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/ImaginaryTransformation.html#TauCeti.jacobiSnTau_I_mul)).

### Notable definitions and infrastructure

- **Neville's thetas and Glaisher's quotients**: [`nevilleTheta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta) and [`jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiGlaisherTau) are indexed by the letters s, c, d, n, so a single statement covers all twelve functions.
- **The theta modulus**: [`thetaModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus) k = θ₂²/θ₃² and k′ = θ₄²/θ₃² are theta quotients rather than principal roots. This fixes every sign in the transformations.
- **Jacobi's zeta and epsilon functions**: [`jacobiZetaTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiZetaTau) is the logarithmic derivative of θ_n, and [`jacobiEpsilonTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiEpsilonTau) is the primitive of dn² that vanishes at 0. They carry the quasi-periods behind Legendre's relation.

### Roadmap coverage

- **Layers 1, 2 and 5 are done.** Layer 1's last gap, the derivatives of the other nine functions, closed with [`hasDerivAt_jacobiGlaisherTau_n_s`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Derivative.html#TauCeti.hasDerivAt_jacobiGlaisherTau_n_s) and its eight companions.
- **Layer 3 is partial.** 3.2 is done: the twelve functions [depend on τ only through λ](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Modulus.html#TauCeti.jacobiGlaisherTau_eq_of_modularLambda_eq), and so does ℰ. The index has nothing for 3.1, 3.3, 3.4 or 3.5: the inversion k² ↦ τ, Carlson's parameter, the functions of a complex modulus and their limits.
- **Layer 4 is partial.** 4.1, 4.4 and 4.5 are done in the τ form. The reciprocal and imaginary moduli (4.2, 4.3) and all modulus forms are missing.
- **Layer 7 is partial.** 7.1, 7.3 and 7.5 are done in the τ form, Z and ℰ are odd, and 7.4 has Legendre's relation. Still missing are the addition theorem for ℰ, the shifts ℰ(u + K) and Z(u + K) (7.2), and Carlson's form of E (7.4).
- **Layer 6 is partial.** The products (6.3) are done, but the Fourier series (6.1) and the cosecant expansions (6.2) are not.
- **Layer 8 is partial.** The derivative, domain and analyticity of x R_F(1 − x², 1 − k²x², 1) are done ([`Complex.hasDerivAt_mul_carlsonRF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.hasDerivAt_mul_carlsonRF)), but the inversion of sn is not.

## The frontier

- **The addition theorem for ℰ (7.2)**: ℰ(u + v) = ℰ(u) + ℰ(v) − k² sn u sn v sn(u + v) remains, together with ℰ(u + K) = ℰ(u) + E − k² sn u cd u and Z(u + K). ℰ′ = dn² and 5.1 are in place.
- **The inversion k² ↦ τ and Carlson's parameter (3.1, 3.3)**: what remains is that every μ ∉ {0, 1} is a value of λ, plus `carlsonTau` with its specification. The index already has [λ never equal to 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Basic.html#TauCeti.ModularForm.modularLambda_ne_one) and a [Carlson formula for λ](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Carlson.html#TauCeti.carlsonRF_one_sub_modularLambda_of_isPreconnected) on preconnected regions, but nothing showing that λ takes every other value. That is the mapping theorem of SpecialFunctionsTheta 6.2.
- **The functions of a complex modulus (3.4–3.5)**: with 3.2 proved, these need 3.1, and 3.3 for the reconciliation with the real functions. The modulus forms of Layers 4 and 7 and Carlson's form of E wait on them.
- **The inversion of sn by R_F (8.1)**: sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain. It needs 3.4.
- **Fourier series and expansions over the poles (6.1, 6.2)**: neither has begun; the residues of 2.3 they need are proved.
