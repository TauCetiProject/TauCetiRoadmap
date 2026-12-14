<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLegendre","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the five function definitions, the equation for each, holomorphy and symmetries (1.2), contiguous relations (1.4), integer order (1.5), 1.6 on all of D","state":"partial"},{"id":"Layer 2","remaining":"integer-order Rodrigues and 𝖯_n = Pₙ (2.1), orthogonality for m \u003e 0 (2.4), the addition theorem in Ferrers form (2.5)","state":"partial"},{"id":"Layer 3","remaining":"everything; needs Y_{l,m}, hence the Ferrers functions of 1.1","state":"untouched"},{"id":"Layer 4","remaining":"all of 4.1–4.4, and 4.5 beyond Heine's order-zero Q_ν","state":"partial"},{"id":"Layer 5","remaining":"Wronskians of the named functions, connection formulas, Whipple's formula, values on the cut","state":"untouched"},{"id":"Layer 6","remaining":"local constancy of the zero count (6.1) and the zero counts of DLMF §14.16 (6.2)","state":"partial"},{"id":"Layer 7","remaining":"second-kind recurrences for general order, 𝖰_n and Q_n (7.2), DLMF 14.11 derivatives, continued fractions (7.4)","state":"partial"},{"id":"Layer 8","remaining":"everything; Heine's-integral Q_ν exists but is not yet identified with associatedLegendreQ","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"everything; Jacobi functions exist in Tau Ceti but are not yet linked to Legendre functions","state":"untouched"}],"readme_sha":"c73b428af7e7fc9eaa01920abed4c59d0d54a6e9a5384e01d534e2daff52f810","roadmap":"SpecialFunctionsLegendre","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SpecialFunctionsLegendre

This file documents the status of the SpecialFunctionsLegendre roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Legendre polynomials themselves are essentially finished. They have Schläfli's and Laplace's integrals, both generating functions, orthogonality with the norms, and the Christoffel–Darboux formula. None of the five Legendre functions of general degree and order has been defined yet. Every layer that is stated in terms of them is therefore either partial or not begun.

### Named results

- **The generating function of the Legendre polynomials**: ∑ Pₙ(z) hⁿ = (1 − 2zh + h²)^{−1/2} for every complex z with |h| < min|z ± (z² − 1)^{1/2}|. It comes with the expansion at infinity in its corrected sign ([`Complex.hasSum_legP_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/GeneratingFunction.html#Complex.hasSum_legP_mul_pow)).
- **Orthogonality of the Legendre polynomials**: ∫₋₁¹ Pₗ(x) Pₙ(x) dx is 2/(2n + 1) when l = n and 0 otherwise ([`TauCeti.Real.integral_legP_mul_legP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Orthogonality.html#TauCeti.Real.integral_legP_mul_legP)).
- **Laplace's integral**: Pₙ(z) = π⁻¹ ∫₀^π (z + w cos φ)ⁿ dφ for every complex z and either square root w of z² − 1. It follows from Schläfli's contour integral ([`Complex.legP_eq_inv_pi_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Complex.legP_eq_inv_pi_mul_integral)).
- **The Christoffel–Darboux formula**: (x − y) ∑_{k ≤ n} (2k + 1) Pₖ(x) Pₖ(y) = (n + 1)(Pₙ₊₁(x) Pₙ(y) − Pₙ(x) Pₙ₊₁(y)), over any field where 2 ≠ 0. A confluent form is also proved ([`TauCeti.legP_christoffelDarboux`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/ChristoffelDarboux.html#TauCeti.legP_christoffelDarboux)).
- **Sturm's comparison theorem**: if q₁ ≤ q₂, then between consecutive zeros of a solution of p y″ + p′ y′ + q₁ y = 0, every solution for q₂ has a zero, unless it is a multiple of the first solution. ([`TauCeti.exists_mem_Ioo_eq_zero_or_eq_mul_of_sturmLiouville`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Sturm.html#TauCeti.exists_mem_Ioo_eq_zero_or_eq_mul_of_sturmLiouville)).

### Notable definitions and infrastructure

- **Abel's identity and the span criterion for the associated Legendre equation.** (1 − z²) times the Wronskian of two solutions is constant, and two solutions whose Wronskian is nonzero span all solutions ([`TauCeti.one_sub_sq_mul_wronskian_eq_of_legendreEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Wronskian.html#TauCeti.one_sub_sq_mul_wronskian_eq_of_legendreEquation)).
- **The branch geometry of the two cut planes.** The Möbius map and the splittings of the principal powers make the identity theorem usable in the variable ([`Complex.one_sub_sq_cpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/Branch.html#Complex.one_sub_sq_cpow)).
- **Heine's function of the second kind.** Q_ν(t) is defined on t > 1 by Heine's integral ([`Complex.legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.legendreQ)). It already has its hypergeometric form, Legendre's equation, its logarithmic singularity at 1, its decay at ∞, and the three-term recurrence. It is not yet identified with the roadmap's `associatedLegendreQ`.

### Roadmap coverage

**Layer 2** is partial. Schläfli's and Laplace's integrals (2.2) and the generating functions of the first kind (2.3) are done. Orthogonality (2.4) is done only at order m = 0. The Christoffel–Darboux sum (2.5) is done for the polynomials. The addition theorem exists only in the Wigner form d^l_{m0} from SU(2) representation theory ([`TauCeti.SU2.legendre_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Addition.html#TauCeti.SU2.legendre_addition)), not in Ferrers form. Of 2.1, only the order-zero Rodrigues formula is present.

**Layer 1** is partial. It has the branch targets (1.1), Abel's identity and the span criterion (1.3), and the equation with two unequal orders (1.6), the last only under a norm bound. The tree holds none of `ferrersP`, `ferrersQ`, `associatedLegendreP`, `associatedLegendreQ` or `olverLegendreQ`. That leaves 1.2, 1.4, 1.5 and the equation for each function open.

**Layers 4 and 7** are partial only through Heine's Q_ν at order zero. That gives its behaviour at 1 and ∞ (4.5), its recurrence and its values Q₀ and Q₁ (7.1–7.2), and its derivative in the degree. **Layer 6** is partial: the Sturm comparison and separation theorems of 6.1 are proved, but the continuity of the zero count and all of 6.2 are not.

**Layers 3, 5, 8, 9, 10 and 11** are untouched in the roadmap's terms, because each needs the named functions. Some inputs exist elsewhere in Tau Ceti, such as the L² density of spherical harmonics and the Jacobi functions.

## The frontier

- **The five functions (1.1).** Define 𝖯^μ_ν, 𝖰^μ_ν, P^μ_ν, Q^μ_ν and 𝑸^μ_ν through the regularized Gauss function, then prove the equation for each (1.3). Most other layers are blocked on this.
- **Agreement and the integer-order Rodrigues formulas (2.1).** Two pieces remain: 𝖯_n = P_n = Pₙ, and DLMF 14.7.8–14.7.15 for m > 0 with vanishing and parity. This needs 1.1.
- **Ferrers orthogonality and the Ferrers addition theorem (2.4–2.5).** Orthogonality is open for m > 0. The SU(2) addition theorem could transfer once d^l_{m0} is identified with 𝖯^m_l up to normalization.
- **Identifying Heine's Q_ν with `associatedLegendreQ` (8.3).** This would turn the existing asymptotics and recurrence into milestones of 4.5 and 7.1.
- **Zero counts (6.1–6.2).** What remains is the local constancy of the zero count in a family, followed by DLMF §14.16. This needs the Wronskians of 5.1 and the endpoint behaviour of 4.5.
