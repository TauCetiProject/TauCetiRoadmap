<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLegendre","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"olverLegendreQ, associatedLegendreQ; the equation for ferrersQ; contiguous relations (1.4); Euler-transformed and derivative forms (1.5); 1.6 on all of D","state":"partial"},{"id":"Layer 2","remaining":"integer-order Rodrigues, vanishing and parity (2.1); orthogonality for m \u003e 0 (2.4); the addition theorem in Ferrers form (2.5)","state":"partial"},{"id":"Layer 3","remaining":"everything; Y_{l,m} can be built from ferrersP","state":"untouched"},{"id":"Layer 4","remaining":"ferrersP at 0 (4.1); even–odd and quotient forms (4.2); 4.3; 4.4; 4.5 beyond Heine's order-zero Q_ν","state":"partial"},{"id":"Layer 5","remaining":"Wronskians of the named functions, connection formulas, Whipple's formula, values on the cut","state":"untouched"},{"id":"Layer 6","remaining":"the zero counts of DLMF §14.16 (6.2)","state":"partial"},{"id":"Layer 7","remaining":"general-order recurrences (7.1); Ferrers 𝖰_n, Q_n = n!𝑸_n, 14.7.20 and complex 14.7.22 (7.2); order derivatives (7.3); continued fractions (7.4)","state":"partial"},{"id":"Layer 8","remaining":"8.1, 8.2, and 8.3 beyond Neumann's integral for Heine's Q_n on (1, ∞); needs associatedLegendreQ","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"10.1–10.3; Heine's expansion for complex first argument and its uniform convergence; Christoffel's formula in Ferrers form","state":"partial"},{"id":"Layer 11","remaining":"everything; Jacobi functions exist in Tau Ceti but are not yet linked to Legendre functions","state":"untouched"}],"readme_sha":"c73b428af7e7fc9eaa01920abed4c59d0d54a6e9a5384e01d534e2daff52f810","roadmap":"SpecialFunctionsLegendre","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SpecialFunctionsLegendre

This file documents the status of the SpecialFunctionsLegendre roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Legendre polynomials are essentially finished, and Heine's Q_ν has its integer-degree theory on (1, ∞). Three of the five Legendre functions are defined, 𝖯^μ_ν, P^μ_ν and 𝖰^μ_ν, and the first two satisfy the equation. 𝑸^μ_ν, Q^μ_ν and the spherical harmonic Y_{l,m} are not defined. Layers 3, 5, 9 and 11 are untouched; every other layer is partial.

### Named results

- **The associated Legendre equation for the functions of the first kind** — 𝖯^μ_ν on the doubly cut plane and P^μ_ν on the cut plane solve the associated Legendre equation for all complex ν, μ ([`Complex.ferrersP_legendreEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/FirstKind.html#Complex.ferrersP_legendreEquation)).
- **Heine's expansion** — 1/(t − z) = ∑ (2n + 1) Qₙ(t) Pₙ(z) for z inside the ellipse with foci ±1 through a real point t > 1 ([`Complex.hasSum_heine_ofReal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/HeineExpansion.html#Complex.hasSum_heine_ofReal)).
- **Neumann's integral** — Qₙ(t) = ½ ∫₋₁¹ Pₙ(s)/(t − s) ds for t > 1 ([`Complex.legendreQ_nat_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/Nat.html#Complex.legendreQ_nat_eq_integral)).
- **The generating function of the Legendre polynomials** — ∑ Pₙ(z) hⁿ = (1 − 2zh + h²)^{−1/2} for every complex z inside the printed radius ([`Complex.hasSum_legP_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/GeneratingFunction.html#Complex.hasSum_legP_mul_pow)).
- **Orthogonality of the Legendre polynomials** — ∫₋₁¹ Pₗ Pₙ dx is 2/(2n + 1) when l = n and 0 otherwise ([`TauCeti.Real.integral_legP_mul_legP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Orthogonality.html#TauCeti.Real.integral_legP_mul_legP)).

### Notable definitions and infrastructure

- **The Ferrers and associated Legendre functions of the first kind.** Both are defined for all complex ν, μ through the regularized Gauss function, are jointly analytic in (ν, μ, z), and reduce to Pₙ at integer degree and order zero; the negative-integer-order relation (ν − m + 1)_{2m} 𝖯^{−m}_ν = (−1)^m 𝖯^m_ν holds for every ν ([`Complex.ferrersP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/FirstKind.html#Complex.ferrersP), [`Complex.ferrersP_neg_nat_order`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/IntegerOrder.html#Complex.ferrersP_neg_nat_order)).
- **Two functions of the second kind.** The Ferrers function 𝖰^μ_ν is defined through its even and odd components w₁, w₂ (DLMF 14.3.12–14.3.14), with joint holomorphy and conjugation ([`Complex.ferrersQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/Ferrers.html#Complex.ferrersQ)). Heine's Q_ν is defined on t > 1 by Heine's integral ([`Complex.legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind/Basic.html#Complex.legendreQ)). It is not yet identified with `associatedLegendreQ`, which does not exist.
- **Sturm theory for p y″ + p′ y′ + q y = 0.** Comparison, separation, simple zeros and [continuity of the zero count in a parameter](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm.html#TauCeti.continuousOn_ncard_setOf_eq_zero_of_sturmLiouville): the ODE input for Layer 6.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: 1.1 and 1.2 except for `olverLegendreQ` and `associatedLegendreQ`; the equation for 𝖯^μ_ν and P^μ_ν, Abel's identity and the span criterion (1.3); and the negative integer order of 1.5 (DLMF 14.9.3, 14.9.13).
  - Missing: the equation for 𝖰^μ_ν; the contiguous relations (1.4); the Euler-transformed forms and derivative formulas of 1.5.
  - 1.6 is proved only under a norm bound.
- **Layer 2** is partial.
  - Done: agreement with the polynomial, Schläfli and Laplace, the generating functions, Christoffel–Darboux, and orthogonality at order zero.
  - Missing: integer-order Rodrigues formulas and parity; orthogonality for m > 0; the addition theorem outside SU(2) form ([`TauCeti.SU2.legendre_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Addition.html#TauCeti.SU2.legendre_addition)).
- **Layer 4** is partial.
  - Done: 𝖰^μ_ν(0) and 𝖰^μ_ν′(0) (4.1), w₁ and w₂ (4.2), and Heine's Q_ν at 1 and ∞ (4.5).
  - Missing: 𝖯^μ_ν(0); the even–odd and quotient forms (4.2); 4.3; 4.4.
- **Layer 6** is partial: Sturm theory (6.1), but no zero counts (6.2).
- **Layers 7, 8 and 10** are partial only through Heine's Q_ν on (1, ∞). They have its recurrence, Qₙ₊₁ = Pₙ₊₁ Q₀ − Wₙ and 14.7.22 for real h (7.1–7.2), Neumann's integral (8.3), and Christoffel's second formula and Heine's expansion (10.4).
- **Layers 3, 5, 9 and 11** are untouched.

## The frontier

- **The equation for 𝖰^μ_ν and the even–odd form (1.3, 4.2).** What remains is the equation for w₁ and w₂ in the variable z², and 14.3.11, which writes 𝖯^μ_ν through them and needs 𝖯^μ_ν(0). Together they give the Wronskian 14.2.4, the entry to Layer 5.
- **The functions of the second kind on U (1.1).** Define `olverLegendreQ` and `associatedLegendreQ`, and identify Heine's Q_ν with `associatedLegendreQ` at μ = 0.
- **Contiguous relations and integer order (1.4–1.5).** The relations 14.10.1–14.10.7 and the derivative formulas 14.6.1–14.6.5 remain. The latter would also identify Wigner's d^l_{m0}, already written through derivatives of Pₗ, with 𝖯^m_l, opening the Ferrers addition theorem (2.5).
- **Spherical harmonics (Layer 3).** Y_{l,m} can be defined from `ferrersP`. Tau Ceti has a [Funk–Hecke formula for harmonic polynomials](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/FunkHecke.html#TauCeti.integral_sphereEval_smul_comp_inner_of_continuous) in zonal form that 3.4 could transfer once 3.3 links Y_{l,m} to harmonic polynomials.
- **Zero counts (6.2).** Sturm theory is ready; the counts need the Wronskians of 5.1 and the endpoint behaviour of 4.5.
