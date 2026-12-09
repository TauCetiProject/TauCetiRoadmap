<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"quadratic relations (1.2); derivatives of sn, cn, dn and the differential equations (1.3)","state":"partial"},{"id":"Layer 2","remaining":"quarter-period translations, periods, simple zeros, residues, special values; zeros restated via K and iK′","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the inversion sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, needing 1.3 and 3.4","state":"partial"}],"readme_sha":"27782708f0555b490a16f877eb839172a2db0d2b56600b122f5fb2e02277325b","roadmap":"SpecialFunctionsJacobiElliptic","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsJacobiElliptic

This file documents the status of the SpecialFunctionsJacobiElliptic roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The functions exist: Neville's thetas and the sixteen Glaisher quotients are defined and proved meromorphic, so subsection 1.1 is done. The zeros of the thetas are located, and the derivative and domain half of the inverse function (8.1) is in place. The quadratic relations and derivatives of sn, cn and dn are missing, and Layers 3 to 7 have not begun.

### Named results

- **Meromorphy of the Jacobian elliptic functions** — for Im τ > 0, each Neville theta is entire and each quotient pq(·|τ) is meromorphic on ℂ ([`meromorphic_jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.meromorphic_jacobiGlaisherTau)).
- **No common zero of two Neville thetas** — the zeros of θ_s, θ_c, θ_d, θ_n are four disjoint translates of one lattice, so every pq is in lowest terms and its junk set is exactly its pole set ([`nevilleTheta_ne_zero_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta_ne_zero_of_eq_zero)).
- **The zeros of the Neville thetas** — θ_p(u|τ) = 0 exactly when u/θ₃²(0|τ) lies in π(ℤ + τℤ) shifted by the half-period offset of p ([`nevilleTheta_eq_zero_iff_zeroOffset`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta_eq_zero_iff_zeroOffset)). This is the first bullet of 2.3, stated in the theta argument rather than through K and iK′.
- **The derivative of the first-kind integral in sin φ** — for every complex k, x ↦ x R_F(1 − x², 1 − k²x², 1) has derivative (1 − x²)^(−1/2)(1 − k²x²)^(−1/2) wherever both bases lie in the slit plane ([`Complex.hasDerivAt_mul_carlsonRF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.hasDerivAt_mul_carlsonRF)). This is the derivative half of 8.1.
- **The chain rule for Carlson's R_F** — R_F of three differentiable functions is differentiable, and its partial derivatives are −R_D/6 with the arguments permuted ([`HasDerivAt.carlsonRF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/JointAnalytic.html#HasDerivAt.carlsonRF)). The R_F–R_D connection formula of DLMF 19.21.8 is proved alongside it ([`Complex.sub_mul_carlsonRD_add_sub_mul_carlsonRD`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/Connection.html#Complex.sub_mul_carlsonRD_add_sub_mul_carlsonRD)).

### Notable definitions and infrastructure

- **Neville's thetas and Glaisher's quotients** — [`nevilleTheta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta) and [`jacobiGlaisherTau`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiGlaisherTau) are indexed by the four letters s, c, d, n. One definition covers all twelve functions. Their [normalization](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.nevilleTheta_zero) gives sn(u) = u + O(u²), the starting point for the Taylor-coefficient arguments of 3.2 and 8.1.
- **The quarter period** — [`jacobiK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.html#TauCeti.jacobiK) is K(τ) = (π/2)θ₃²(0|τ), with iK′ = τK. Layer 2 is phrased through it.
- **The star-shaped domain of arcsn** — the set where 1 − x² and 1 − k²x² lie in the slit plane is [star-shaped about 0](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.starConvex_zero_setOf_one_sub_sq_mem_slitPlane_and_one_sub_mul_sq_mem_slitPlane) and open, and the integral is [analytic on it](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/FirstKindSine.html#Complex.analyticOnNhd_mul_carlsonRF). The identity-theorem step of 8.1 needs exactly this.

### Roadmap coverage

- **Layer 1 is partial** — 1.1 is done; the quadratic relations (1.2) and the derivatives and differential equations (1.3) are missing.
- **Layer 2 is partial** — only the zero sets of 2.3 are proved, in theta-argument form; the quarter-period translations (2.1), the periods (2.2), and the simplicity, residues and special values of 2.3 are missing.
- **Layer 8 is partial** — it has the derivative, domain and analyticity of x R_F(1 − x², 1 − k²x², 1), but not the inversion sn(g(x), k) = x.
- **Layers 3 to 7 are untouched** — the modulus, transformations, addition, series and products, and the Weierstrass and epsilon functions.

## The frontier

- **Quadratic relations and derivatives (1.2–1.3)** — remaining are θ_s² + θ_c² = θ_n² and its two companions, then sn′ = cn dn, cn′ = −sn dn and dn′ = −k² sn cn, then the differential equations. They come from SpecialFunctionsTheta 2.2–2.3. Most of the roadmap depends on them, including 3.2, the reciprocal and imaginary moduli, and 8.1.
- **Translations, periods and residues (2.1–2.3)** — remaining are the nine-row shift table by K, iK′ and K + iK′, the periods as that table applied twice, the zero sets restated at 2mK + 2niK′ and its companions, and simplicity, the residues at iK′ and the special values at K and K + iK′.
- **The modulus (3.1–3.4)** — remaining are every k² ≠ 0, 1 as a value of λ, the dependence on λ only, Carlson's canonical parameter, and sn of a complex modulus with its reconciliation with Tau Ceti's real functions; these rest on SpecialFunctionsTheta 6.1–6.4 and on 1.3.
- **arcsn as R_F (8.1)** — remaining is sn(x R_F(1 − x², 1 − k²x², 1), k) = x on the star-shaped domain, with its special values at x = 1 and at k = 0, 1. It is blocked on the complex-modulus sn of 3.4 and on sn′ from 1.3.
- **Addition, series and products (Layers 5–6)** — nothing has landed yet. Their dependencies are only Layers 1–2 and SpecialFunctionsTheta, so they open once Layers 1–2 are finished.
