<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"explicit derivatives of the other nine Glaisher functions (DLMF Table 22.13.1)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.1 in the modulus form (needs 3.4); the reciprocal and imaginary moduli, Landen's and Gauss's transformations (4.2–4.5)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Fourier series (6.1) and expansions over the poles (6.2)","state":"partial"},{"id":"Layer 7","remaining":"the ℰ addition theorem and K-shifts (7.2), ℘ (7.1), Weierstrass ζ (7.5), Carlson's form of E (7.4), modulus forms","state":"partial"},{"id":"Layer 8","remaining":"the inversion sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, needing 3.4","state":"partial"}],"readme_sha":"d54f30cd3659d0a417665fcb4e104351cf0d769d8378246e2e2d57efbbef8afc","roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: SpecialFunctionsJacobiElliptic

This file documents the status of the SpecialFunctionsJacobiElliptic roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 5 are done. In the τ form the twelve functions have most of their classical theory, and Jacobi's zeta and epsilon functions reach Legendre's relation. The functions of a complex modulus (Layer 3) have not begun. Every other layer is partial.

### Named results

- **Legendre's relation** — E K′ + E′ K − K K′ = π/2 for every τ in the upper half-plane, with K′ = K(−1/τ) and E′ = E(−1/τ) ([`jacobiETau_legendre`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiETau_legendre)).
- **The addition and duplication theorems** — sn(u + v) = (sn u cn v dn v + sn v cn u dn u)/(1 − k² sn²u sn²v) and its companions hold off the poles; at v = u they give the duplication and halving laws ([`jacobiSnTau_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Addition/Tau.html#TauCeti.jacobiSnTau_add), [`jacobiSnTau_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/DoubleArgument.html#TauCeti.jacobiSnTau_two_mul)).
- **Jacobi's imaginary transformation** — sn(iu|τ) = i sc(u|−1/τ), cn(iu|τ) = nc(u|−1/τ) and dn(iu|τ) = dc(u|−1/τ), with the other nine rows and the forms for ℰ and Z ([`jacobiSnTau_I_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/ImaginaryTransformation.html#TauCeti.jacobiSnTau_I_mul), [`jacobiEpsilonTau_I_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiEpsilonTau_I_mul)).
- **The derivatives and differential equations** — sn′ = cn dn, cn′ = −sn dn and dn′ = −k² sn cn hold off the poles, which gives (sn′)² = (1 − sn²)(1 − k² sn²) and sn″ = −(1 + k²) sn + 2k² sn³ ([`hasDerivAt_jacobiSnTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Derivative.html#TauCeti.hasDerivAt_jacobiSnTau), [`deriv_deriv_jacobiSnTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Derivative.html#TauCeti.deriv_deriv_jacobiSnTau)).
- **Periods and quarter periods** — translation by 2mK + 2niK′ multiplies sn, cn and dn by (−1)^m, (−1)^(m+n) and (−1)^n, and the shifts by K, iK′ and K + iK′ are tabulated for all twelve functions ([`jacobiSnTau_add_lattice`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Periods.html#TauCeti.jacobiSnTau_add_lattice), [`jacobiSnTau_add_jacobiK_add_tau_mul_jacobiK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/QuarterPeriods.html#TauCeti.jacobiSnTau_add_jacobiK_add_tau_mul_jacobiK)).

### Notable definitions and infrastructure

- **Neville's thetas and Glaisher's quotients**: [`nevilleTheta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta) and [`jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiGlaisherTau) are indexed by the letters s, c, d, n, so one statement covers all twelve functions.
- **The theta modulus**: [`thetaModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus) k = θ₂²/θ₃² and k′ = θ₄²/θ₃² are theta quotients, not principal roots. This fixes every sign in the shift tables and transformations.
- **Jacobi's zeta and epsilon functions**: [`jacobiZetaTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiZetaTau) is the logarithmic derivative of θ_n, and [`jacobiEpsilonTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Epsilon.html#TauCeti.jacobiEpsilonTau) is the primitive of dn² that vanishes at 0. Together they carry the quasi-periods behind Legendre's relation.

### Roadmap coverage

- **Layers 2 and 5 are done.** sn²(K/2) = 1/(1 + k′), the last missing item of 2.3, now follows from the halving laws of 5.2.
- **Layer 1 is partial.** 1.1, 1.2 and 1.3 for sn, cn and dn are done. The derivative table of the other nine functions has not landed; only a general quotient rule has.
- **Layer 4 is partial.** 4.1 is done in the τ form. Its modulus form and 4.2–4.5 have not landed.
- **Layer 6 is partial.** 6.3 is done, but the Fourier series (6.1) and the expansions over the poles (6.2) have not begun.
- **Layer 7 is partial.** 7.3 is done in the τ form, and 7.4 has Legendre's relation. 7.2 has the definitions, ℰ′ = dn², E = K(1 − Z′(0)) and Z(K) = 0, but not the addition theorem for ℰ, the shifts by K or the oddness of Z. Carlson's form of E (7.4), ℘ (7.1) and the Weierstrass ζ (7.5) have not landed.
- **Layer 8 is partial.** The derivative, domain and analyticity of x R_F(1 − x², 1 − k²x², 1) are done, but the inversion is not.
- **Layer 3 is untouched.** Searching for Carlson's canonical parameter, the λ-inversion and the complex-modulus functions found nothing.

## The frontier

- **The addition theorem for ℰ (7.2)**: ℰ(u + v) = ℰ(u) + ℰ(v) − k² sn u sn v sn(u + v) remains, along with ℰ(u + K), Z(u + K) and the oddness of Z. Both ℰ′ = dn² and 5.1 are proved.
- **Weierstrass's ℘ and ζ (7.1, 7.5)**: what remains is (2K)⁻²℘(u/2K) = ns²u − (1 + k²)/3 with the half-period values, then ζ against ℰ + cs dn. 7.1 needs the Laurent expansion of ns² at 0, and 7.5 follows from 7.1 by differentiation.
- **Landen's and Gauss's transformations in the τ form (4.4–4.5)**: the laws relating τ and 2τ do not need Layer 3. The theta identities they use are in place, such as [θ₁(z|2τ)θ₄(z|2τ)/θ₁(z|τ) = θ₂(0|τ)/2](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaOne_mul_jacobiThetaFour_div) and [the AGM halves](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Landen.html#TauCeti.jacobiThetaThree_zero_sq_add_jacobiThetaFour_zero_sq).
- **The other nine derivatives (1.3)**: what remains is the explicit table for ns, cs, ds and the rest. The Wronskian identities for Neville's thetas are in place.
- **The modulus (Layer 3)**: nothing has landed yet. Waiting on it are the modulus forms of 4.1–4.3 and 7.3, Carlson's form of E and the inversion of 8.1. [`modularLambda`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Basic.html#TauCeti.ModularForm.modularLambda) exists to build on.
