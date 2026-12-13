<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"derivatives of sn, cn, dn and the other nine functions, and the differential equations (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the K + iK′ shift row and the other nine functions' rows of 2.1; sn²(K/2) = (1 + k′)⁻¹, which needs 5.2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the inversion sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, needing 1.3 and 3.4","state":"partial"}],"readme_sha":"d54f30cd3659d0a417665fcb4e104351cf0d769d8378246e2e2d57efbbef8afc","roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsJacobiElliptic

This file documents the status of the SpecialFunctionsJacobiElliptic roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The twelve functions exist, are meromorphic and satisfy their quadratic relations. Layer 2 is nearly done, with a few quarter-period rows missing. The derivatives of sn, cn and dn are absent, Layer 8 has only the derivative half of the inversion, and Layers 3 to 7 have not begun.

### Named results

- **Meromorphy of the Jacobian elliptic functions**: for Im τ > 0, each Neville theta is entire and each quotient pq(·|τ) is meromorphic on ℂ ([`meromorphic_jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.meromorphic_jacobiGlaisherTau)).
- **The quadratic relations**: θ_s² + θ_c² = θ_n², θ_d² + k²θ_s² = θ_n² and θ_d² − k²θ_c² = k′²θ_n², hence sn² + cn² = 1, dn² + k²sn² = 1 and dn² − k²cn² = k′² off the poles ([`nevilleTheta_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Quadratic.html#TauCeti.nevilleTheta_sq_add_sq)).
- **The periods of sn, cn and dn**: translation by 2mK + 2niK′ multiplies sn, cn and dn by (−1)^m, (−1)^(m+n) and (−1)^n, so 4K and 2iK′ are periods of sn, 4K and 2K + 2iK′ of cn, and 2K and 4iK′ of dn ([`jacobiSnTau_add_lattice`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Periods.html#TauCeti.jacobiSnTau_add_lattice), [`jacobiSnTau_add_two_mul_jacobiK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Periods.html#TauCeti.jacobiSnTau_add_two_mul_jacobiK)).
- **The zeros and poles**: θ_s vanishes exactly on 2mK + 2niK′, and θ_c, θ_d, θ_n on its translates by K, K + iK′ and iK′. Every such zero is simple, so every pq has simple zeros and simple poles ([`nevilleTheta_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Zeros.html#TauCeti.nevilleTheta_eq_zero_iff), [`deriv_nevilleTheta_ne_zero_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Zeros.html#TauCeti.deriv_nevilleTheta_ne_zero_of_eq_zero)).
- **The derivative of the first-kind integral in sin φ**: for every complex k, x ↦ x R_F(1 − x², 1 − k²x², 1) has derivative (1 − x²)^(−1/2)(1 − k²x²)^(−1/2) wherever both bases lie in the slit plane ([`Complex.hasDerivAt_mul_carlsonRF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.hasDerivAt_mul_carlsonRF)). This is the derivative half of 8.1.

### Notable definitions and infrastructure

- **Neville's thetas and Glaisher's quotients**: [`nevilleTheta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta) and [`jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiGlaisherTau) are indexed by the letters s, c, d, n, so one definition covers all twelve functions. The [quarter period](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiK) K = (π/2)θ₃²(0|τ), with iK′ = τK, is the unit in which Layer 2 is stated.
- **The theta modulus**: [`thetaModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus) k = θ₂²/θ₃² and [`thetaComplModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaComplModulus) k′ = θ₄²/θ₃² are theta quotients, not principal roots, with [k² + k′² = 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiTheta/Modulus.html#TauCeti.thetaModulus_sq_add_thetaComplModulus_sq). The signs in the shift table and residues depend on this choice.
- **The star-shaped domain of arcsn**: the set where 1 − x² and 1 − k²x² lie in the slit plane is open and [star-shaped about 0](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.starConvex_zero_setOf_one_sub_sq_mem_slitPlane_and_one_sub_mul_sq_mem_slitPlane), and the integral is [analytic on it](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.analyticOnNhd_mul_carlsonRF). The identity-theorem step of 8.1 needs exactly this.

### Roadmap coverage

- **Layer 1 is partial.** Definitions and meromorphy (1.1) and the quadratic relations (1.2) are done. The derivatives and differential equations (1.3) are missing.
- **Layer 2 is partial, and close to done.** The periods (2.2) are done. Of 2.3, everything is proved except sn²(K/2) = (1 + k′)⁻¹, which comes from 5.2. Of the quarter-period shifts (2.1), the rows for K and iK′ are proved for sn, cn, dn and the four thetas. The K + iK′ row and the rows for the other nine functions are missing.
- **Layer 8 is partial.** It has the derivative, domain and analyticity of x R_F(1 − x², 1 − k²x², 1), but not the inversion sn(g(x), k) = x.
- **Layers 3 to 7 are untouched.**

## The frontier

- **Derivatives and differential equations (1.3)**: what remains is sn′ = cn dn, cn′ = −sn dn, dn′ = −k² sn cn, the other nine derivatives, and the differential equations, which follow from these and 1.2. Layers 3 and 8 depend on them.
- **The rest of the quarter-period table (2.1)**: what remains is the K + iK′ row and the rows for the other nine functions. The four thetas already shift by K and by iK′, so these should follow by composing and dividing.
- **The modulus (3.1–3.5)**: nothing has landed. It rests on SpecialFunctionsTheta 6.1–6.4 and on 1.3.
- **arcsn as R_F (8.1)**: what remains is sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, with the special values at x = 1 and k = 0, 1. It is blocked on 1.3 and on the complex-modulus sn of 3.4.
- **Addition, series and products (Layers 5–6)**: nothing has landed. They need only Layers 1–2 and SpecialFunctionsTheta, and 5.2 would also complete 2.3.
