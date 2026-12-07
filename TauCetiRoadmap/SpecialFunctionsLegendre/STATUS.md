<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLegendre","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the equation for each function, holomorphy in the parameters and symmetries, contiguous relations, integer and unequal orders (extent of earlier work unclear)","state":"partial"},{"id":"Layer 2","remaining":"integer-order Rodrigues formulas and 𝖯_n = Pₙ, generating functions, orthogonality, Christoffel–Darboux and the addition theorem","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"c73b428af7e7fc9eaa01920abed4c59d0d54a6e9a5384e01d534e2daff52f810","roadmap":"SpecialFunctionsLegendre","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsLegendre

This file documents the status of the SpecialFunctionsLegendre roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Schläfli's and Laplace's integrals for the Legendre polynomials are proved. That completes the integer-degree integrals of Layer 2. Layer 1 has its branch geometry and Abel's identity, but the supplied evidence covers only the latest work, so the overall extent of Layer 1 is not established here. Nothing in the evidence touches Layers 3–11, so their state is unassessed rather than known to be empty.

### Named results

- **Rodrigues' formula** — (d/dx)ⁿ (x² − 1)ⁿ = 2ⁿ n! Pₙ(x), with Pₙ(x) Mathlib's shifted Legendre polynomial at (1 − x)/2 ([`Polynomial.iterate_derivative_X_sq_sub_one_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ShiftedLegendre/Rodrigues.html#Polynomial.iterate_derivative_X_sq_sub_one_pow)). It is proved at order zero only.
- **Schläfli's integral** — for every circle about z, the integral of (t² − 1)ⁿ / (2ⁿ (t − z)ⁿ⁺¹) is 2πi Pₙ(z) ([`Complex.legP_eq_circleIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Complex.legP_eq_circleIntegral)).
- **Laplace's integral** — Pₙ(z) = π⁻¹ ∫₀^π (z + w cos φ)ⁿ dφ for every complex z and either square root w of z² − 1 ([`Complex.legP_eq_inv_pi_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Complex.legP_eq_inv_pi_mul_integral)). It yields the bound |Pₙ(x)| ≤ 1 on [−1, 1] ([`Complex.norm_legP_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Complex.norm_legP_le_one)).
- **Abel's identity for the associated Legendre equation** — for two solutions with the same degree and order, (1 − z²) times their Wronskian is constant on a connected open set ([`TauCeti.one_sub_sq_mul_wronskian_eq_of_legendreEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Wronskian.html#TauCeti.one_sub_sq_mul_wronskian_eq_of_legendreEquation)). This is the identity the roadmap uses in place of a general theory of linear differential equations.
- **The span criterion** — two solutions whose Wronskian is nonzero at a single point span every solution on a connected open set ([`TauCeti.exists_eq_mul_add_mul_of_legendreEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Wronskian.html#TauCeti.exists_eq_mul_add_mul_of_legendreEquation)).

### Notable definitions and infrastructure

- **The branch geometry of the two domains.** The [Möbius map z ↦ (1 + z)/(1 − z)](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SlitPlane.html#Complex.bijOn_one_add_div_one_sub) is a bijection from the doubly cut plane onto the slit plane. Both cut planes are open and connected, and the principal powers in the definitions split into products of factors, such as [(1 − z²)^s = (1 − z)^s (1 + z)^s](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Branch.html#Complex.one_sub_sq_cpow). This makes the identity theorem usable in the variable, and the holomorphy of each power prefactor follows from it.
- **Lagrange's identity for unequal parameters** — the derivative of (1 − z²) times the Wronskian of solutions with different degrees and orders ([`TauCeti.hasDerivAt_one_sub_sq_mul_wronskian_of_legendreEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Wronskian.html#TauCeti.hasDerivAt_one_sub_sq_mul_wronskian_of_legendreEquation)). This is the identity that orthogonality integrates.
- **Abel's identity for Sturm–Liouville equations** ([`TauCeti.mul_wronskian_eq_of_sturmLiouville`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Wronskian.html#TauCeti.mul_wronskian_eq_of_sturmLiouville)). It is a general ODE result, available to other roadmaps that need a Wronskian.

### Roadmap coverage

**Layer 1** is partial. Of 1.1, the branch targets for the powers on both domains are proved. Of 1.3, Abel's identity and the span criterion are proved. The evidence does not establish whether the remaining Layer 1 results exist: the five definitions themselves, holomorphy in the parameters and the symmetries (1.2), the equation for each function, the contiguous relations (1.4), integer order (1.5) or unequal orders (1.6). **Layer 2** is partial. Schläfli's integral, Laplace's integral and the bound (2.2) are done. From 2.1 only the order-zero Rodrigues formula and the endpoint values are present. The generating functions, orthogonality, and the Christoffel–Darboux sum with the addition theorem (2.3–2.5) are not in evidence. **Layers 3–11** cannot be judged from the supplied material.

## The frontier

- **Integer-order Rodrigues formulas and agreement with the polynomial** (2.1). Two pieces remain: the identity 𝖯_n = P_n = Pₙ, and DLMF 14.7.8–14.7.15 for m > 0 with the vanishing for m > n and the parity. This needs the Ferrers function definitions of 1.1 and SpecialFunctionsHypergeometric 9.1.
- **Orthogonality of the Ferrers functions** (2.4). Lagrange's identity supplies the differential step. Still needed are the boundary values from 2.1 and the integer-order Rodrigues formula for the norm.
- **Generating function and the integer-degree addition theorem** (2.3, 2.5). These lead into the spherical harmonics of Layer 3.
- **The equation for each of the five functions** (1.3, first bullet). Abel's identity and the span criterion only become useful for the named functions once each function is shown to solve the equation on its domain.
- **Wronskians and recessive solutions** (5.1). Abel's identity reduces each Wronskian to a constant over (1 − z²). The constant must be read off from Layer 4's behaviour at ±1 and ∞ or the values at the origin, and neither is in evidence yet.
