<!--tauceti-status:v1 {"roadmap":"ZerosOfOrthogonalPolynomials","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: orthogonality of jacobiMeasure and the reality, simplicity and location of the Jacobi, Laguerre and Hermite zeros","state":"partial"},{"id":"Layer 2","remaining":"the Laguerre equilibrium, the Stieltjes energy maximum and the Jacobi discriminant","state":"partial"},{"id":"Layer 3","remaining":"the Christoffel numbers of measureT, waiting on the general theory's christoffelNumber","state":"partial"},{"id":"Layer 4","remaining":"the moments of measureT (4.1), the limit for convergent recurrences (4.4) and for the Jacobi zeros (4.5)","state":"partial"}],"readme_sha":"e3c220543baa64b3b5b1e6b953aeaf3b2a45548ea15a24eeb9d9af51f2d5a6e4","roadmap":"ZerosOfOrthogonalPolynomials","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ZerosOfOrthogonalPolynomials

This file documents the status of the ZerosOfOrthogonalPolynomials roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both headlines have their first instances. Stieltjes' electrostatic characterisation is proved for the Jacobi and Hermite zeros, and the arcsine limit is proved for the Chebyshev zeros, together with the criterion that tests it. Every layer is partial. Not yet begun: the Laguerre equilibrium, the energy maximum and discriminant, the classical families as instances of the general theory of zeros, and the arcsine limit beyond Chebyshev.

### Named results

- **Stieltjes' theorem for the Jacobi zeros**: n distinct points away from ±1 are in equilibrium, with charges (α+1)/2 at 1 and (β+1)/2 at −1, exactly when they are the zeros of Pₙ^{(α,β)}. It is proved over any field of characteristic zero whenever (n+α+β+1)ₙ ≠ 0, and over ℝ for α+β > −2, which is wider than the roadmap's α, β > −1. See [`jacobi_equilibrium_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Equilibrium.html#Polynomial.jacobi_equilibrium_iff) and [`jacobi_equilibrium_iff_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Equilibrium.html#Polynomial.jacobi_equilibrium_iff_real).
- **Stieltjes' theorem for the Hermite zeros**: distinct points on the line, repelling one another in the field x²/4, are in equilibrium exactly when their monic nodal polynomial is the probabilists' Hermite polynomial. See [`hermite_equilibrium_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Hermite/Equilibrium.html#Polynomial.hermite_equilibrium_iff).
- **The arcsine law for the Chebyshev zeros**: for every function continuous on [−1, 1], its average over the zeros of Tₙ tends to its integral against dx/(π√(1−x²)). See [`tendsto_integral_rootMeasure_T`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Arcsine.html#Polynomial.Chebyshev.tendsto_integral_rootMeasure_T).
- **Weyl's criterion in Chebyshev form**: probability measures carried by [−1, 1] converge to the arcsine law exactly when their integrals of every Tₖ with k ≠ 0 tend to zero. See [`tendsto_integral_measureT_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Arcsine.html#Polynomial.Chebyshev.tendsto_integral_measureT_iff).
- **Chebyshev–Gauss quadrature as a statement about zeros**: the average of a polynomial of degree below 2n over the zeros of Tₙ equals its arcsine integral exactly. See [`integral_eval_rootMeasure_T`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Arcsine.html#Polynomial.Chebyshev.integral_eval_rootMeasure_T).

### Notable definitions and infrastructure

- **The node identity**: at a node of a nodal polynomial f, f'' equals 2f' times the sum of the reciprocal differences to the other nodes. This is the single place where the equilibrium sums meet polynomials, and both equilibrium theorems pass through it. See [`eval_derivative_derivative_nodal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.eval_derivative_derivative_nodal).
- **Uniqueness for the Jacobi equation**: when (n+α+β+1)ₙ ≠ 0, a polynomial of degree at most n solving the Jacobi equation of index n is a multiple of Pₙ^{(α,β)}. See [`eq_C_mul_jacobi_of_ode`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Derivative.html#Polynomial.eq_C_mul_jacobi_of_ode).
- **The root-counting measure** `Polynomial.rootMeasure`: it averages the Dirac masses at the real roots. Integration against it, the change under affine substitution, and its identification with the spectral measure for a characteristic polynomial are already in place. Every arcsine statement is phrased through it.

### Roadmap coverage

Layer 1 has the node identity (1.1) and the root-counting measure with its API (1.2). Its third part, which puts the Jacobi, Laguerre and Hermite families inside the general theory of zeros (orthogonality of `jacobiMeasure` and the reality and location of the zeros), is untouched. In Layer 2, the differential equations and the Jacobi uniqueness statement (2.1) are present. The equilibrium theorems (2.2) are done for Jacobi and Hermite but not for Laguerre, and the energy maximum and the discriminant (2.3) are untouched. Layer 3 has the Chebyshev–Gauss identity but not the Christoffel-number statement. Layer 4 has the Chebyshev limit (4.2) and the criterion (4.3). The arcsine moments (4.1), the limit for convergent recurrences (4.4) and the limit for the Jacobi zeros (4.5) are untouched.

## The frontier

- **The Laguerre equilibrium**: the Laguerre differential equation and derivative relation are present, so the Jacobi argument should carry over. It needs a Laguerre uniqueness lemma, which requires no parameter hypothesis.
- **The moments of the arcsine law (4.1)**: the closed form of ∫xᵏ against `measureT`, and its identification with the arcsine law on [0, 1]. This needs only Mathlib's Wallis integrals and Tau Ceti's `arcsineMeasure`, and 4.4 depends on it.
- **The energy maximum and the Jacobi discriminant (2.3)**: define the Stieltjes energy and show that its maxima on the cube are the Jacobi zeros. The critical-point half is already 2.2. The discriminant formula also needs `discr_eq_prod` from SpecialFunctionsOrthogonalPolynomialsGeneral.
- **The arcsine limit for convergent recurrences and for the Jacobi zeros (4.4, 4.5)**: the trace-of-powers argument needs the tridiagonal Jacobi matrix and `charpoly_jacobiMatrix` from SpecialFunctionsOrthogonalPolynomialsGeneral, which do not appear to be in place yet. 4.5 then needs the explicit Jacobi recurrence coefficients.
- **The classical families as instances (1.3) and the Christoffel numbers of `measureT` (Layer 3)**: both wait on the zeros, Christoffel numbers and Gauss quadrature of SpecialFunctionsOrthogonalPolynomialsGeneral.
