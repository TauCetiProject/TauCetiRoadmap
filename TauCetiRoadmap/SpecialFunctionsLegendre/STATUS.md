<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLegendre","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"ferrersQ, olverLegendreQ, associatedLegendreQ; the equation for each function; contiguous relations (1.4); integer order (1.5); 1.6 on all of D","state":"partial"},{"id":"Layer 2","remaining":"integer-order Rodrigues, vanishing and parity (2.1); orthogonality for m \u003e 0 (2.4); the addition theorem in Ferrers form (2.5)","state":"partial"},{"id":"Layer 3","remaining":"everything; Y_{l,m} can now be built from ferrersP","state":"untouched"},{"id":"Layer 4","remaining":"4.1–4.4, and 4.5 beyond Heine's order-zero Q_ν","state":"partial"},{"id":"Layer 5","remaining":"Wronskians of the named functions, connection formulas, Whipple's formula, values on the cut","state":"untouched"},{"id":"Layer 6","remaining":"the zero counts of DLMF §14.16 (6.2)","state":"partial"},{"id":"Layer 7","remaining":"general-order recurrences (7.1); Ferrers 𝖰_n, Q_n = n!𝑸_n, second-kind generating functions (7.2); order derivatives (7.3); continued fractions (7.4)","state":"partial"},{"id":"Layer 8","remaining":"8.1, 8.2, and 8.3 beyond Neumann's integral for Heine's Q_n on (1, ∞); needs associatedLegendreQ","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"10.1–10.3; Heine's expansion for complex first argument and its uniform convergence; Christoffel's formula in Ferrers form","state":"partial"},{"id":"Layer 11","remaining":"everything; Jacobi functions exist in Tau Ceti but are not yet linked to Legendre functions","state":"untouched"}],"readme_sha":"c73b428af7e7fc9eaa01920abed4c59d0d54a6e9a5384e01d534e2daff52f810","roadmap":"SpecialFunctionsLegendre","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SpecialFunctionsLegendre

This file documents the status of the SpecialFunctionsLegendre roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Legendre polynomials are essentially finished, and Heine's Q_ν now has its integer-degree theory on (1, ∞), up to Heine's expansion. The two functions of the first kind, 𝖯^μ_ν and P^μ_ν, are defined with their holomorphy and symmetries. The three functions of the second kind are not, and neither is the spherical harmonic Y_{l,m}. That leaves Layers 3, 5, 9 and 11 untouched and every other layer partial.

### Named results

- **Heine's expansion** — 1/(t − z) = ∑ (2n + 1) Qₙ(t) Pₙ(z) for z inside the ellipse with foci ±1 through a real point t > 1 ([`Complex.hasSum_heine_ofReal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/HeineExpansion.html#Complex.hasSum_heine_ofReal)).
- **Neumann's integral** — Qₙ(t) = ½ ∫₋₁¹ Pₙ(s)/(t − s) ds for t > 1, connecting Heine's function of the second kind to the polynomials ([`Complex.legendreQ_nat_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/Nat.html#Complex.legendreQ_nat_eq_integral)).
- **The generating function of the Legendre polynomials** — ∑ Pₙ(z) hⁿ = (1 − 2zh + h²)^{−1/2} for every complex z with |h| < min|z ± (z² − 1)^{1/2}|. The expansion at infinity is also proved, with its sign corrected ([`Complex.hasSum_legP_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/GeneratingFunction.html#Complex.hasSum_legP_mul_pow)).
- **Orthogonality of the Legendre polynomials** — ∫₋₁¹ Pₗ Pₙ dx is 2/(2n + 1) when l = n and 0 otherwise ([`TauCeti.Real.integral_legP_mul_legP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Orthogonality.html#TauCeti.Real.integral_legP_mul_legP)).
- **Laplace's integral** — Pₙ(z) = π⁻¹ ∫₀^π (z + w cos φ)ⁿ dφ for every complex z and either square root w of z² − 1. ([`Complex.legP_eq_inv_pi_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Complex.legP_eq_inv_pi_mul_integral)).

### Notable definitions and infrastructure

- **The Ferrers function and the associated Legendre function of the first kind.** Both are defined for all complex ν, μ through the regularized Gauss function. Both are jointly analytic in (ν, μ, z) on their cut planes, and at integer degree and order zero both agree with the Legendre polynomial ([`Complex.ferrersP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/FirstKind.html#Complex.ferrersP)).
- **Heine's function of the second kind.** Q_ν(t) is defined on t > 1 by Heine's integral ([`Complex.legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/Basic.html#Complex.legendreQ)). It has its hypergeometric form, Legendre's equation, its behaviour at 1 and ∞, the three-term recurrence and geometric decay in the degree. It is not yet identified with the roadmap's `associatedLegendreQ`, which does not exist yet.
- **Sturm theory for p y″ + p′ y′ + q y = 0.** It has the comparison and separation theorems, simple zeros, and [continuity of the zero count in a parameter](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm.html#TauCeti.continuousOn_ncard_setOf_eq_zero_of_sturmLiouville). This is the input the zero counts of Layer 6 need.

### Roadmap coverage

**Layer 1** is partial.
- Done: the branch targets of 1.1, with 𝖯^μ_ν and P^μ_ν; their holomorphy, conjugation and degree symmetry (1.2); Abel's identity and the span criterion (1.3).
- Missing: `ferrersQ`, `associatedLegendreQ` and `olverLegendreQ`, the equation for each named function, the contiguous relations (1.4) and integer order (1.5).
- 1.6 is proved only under a norm bound.

**Layer 2** is partial.
- Done: agreement with the polynomial (2.1), Schläfli and Laplace (2.2), the generating functions (2.3), and Christoffel–Darboux (2.5).
- Done at order zero only: orthogonality (2.4).
- Missing: the integer-order Rodrigues formulas and parity of 2.1.
- The addition theorem exists only in the SU(2) form ([`TauCeti.SU2.legendre_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Addition.html#TauCeti.SU2.legendre_addition)).

**Layer 6** is partial. Sturm theory (6.1) is in place, but none of the zero counts of 6.2.

**Layers 4, 7, 8 and 10** are partial only through Heine's Q_ν on (1, ∞):
- its behaviour at 1 and ∞ (4.5);
- its recurrence, and Qₙ₊₁ = Pₙ₊₁ Q₀ − Wₙ (7.1–7.2);
- Neumann's integral (8.3);
- Christoffel's second formula and Heine's expansion for a real first argument (10.4).

**Layers 3, 5, 9 and 11** are untouched. Each needs Y_{l,m} or a function of the second kind.

## The frontier

- **The functions of the second kind (1.1).** Define `ferrersQ`, `olverLegendreQ` and `associatedLegendreQ`, then identify Heine's Q_ν with `associatedLegendreQ` at μ = 0. The second step turns this window's integer-degree results into milestones on U.
- **The equation for 𝖯^μ_ν and P^μ_ν (1.3), and the contiguous relations (1.4).** The definitions and holomorphy are in place. What remains is the reduction to the hypergeometric equation, and Layer 2's integer-order Rodrigues formulas.
- **Ferrers orthogonality and the Ferrers addition theorem (2.4–2.5).** Both are open for m > 0. The SU(2) addition theorem could transfer once d^l_{m0} is identified with 𝖯^m_l.
- **Spherical harmonics (Layer 3).** Y_{l,m} can now be defined from `ferrersP`. Tau Ceti already has L² density of spherical harmonics in the polynomial picture.
- **Zero counts (6.2).** Sturm theory is ready. The counts still need the Wronskians of 5.1 and the endpoint behaviour of 4.5 for the named functions.
