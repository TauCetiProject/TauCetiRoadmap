<!--tauceti-status:v1 {"roadmap":"ZerosOfOrthogonalPolynomials","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"667d9e19b996cadbd1978958d656a34cf735268700e0de3ff73346488923ce39","roadmap":"ZerosOfOrthogonalPolynomials","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: ZerosOfOrthogonalPolynomials

This file documents the status of the ZerosOfOrthogonalPolynomials roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every named target of the roadmap is proved. That covers Stieltjes' electrostatics for the three classical families, in critical-point and maximum form and with the Jacobi discriminant, the Chebyshev quadrature bridge, and the arcsine law for the Chebyshev zeros, for recurrences with convergent coefficients and for the Jacobi zeros. Several theorems hold under weaker hypotheses than the roadmap asks for.

### Named results

- **Nevai's arcsine law for convergent recurrences.** If αₖ → a and βₖ → b² with βₖ ≥ 0, the zeros of the monic recurrence polynomials are distributed in the limit by the arcsine law of [a − 2b, a + 2b], or by the Dirac mass at a when b = 0. See [`tendsto_integral_rootMeasure_monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RootMeasure/ThreeTerm.html#Polynomial.tendsto_integral_rootMeasure_monicThreeTerm).
- **The arcsine law for the Jacobi zeros.** For α, β ≥ −1 with α + β > −2, the average of a continuous function over the zeros of Pₙ^{(α,β)} tends to its integral against dx/(π√(1−x²)), whatever the two charges are. See [`tendsto_integral_rootMeasure_jacobi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Zeros.html#Polynomial.tendsto_integral_rootMeasure_jacobi). The Chebyshev case, [`tendsto_integral_rootMeasure_T`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Arcsine/Zeros.html#Polynomial.Chebyshev.tendsto_integral_rootMeasure_T), came first and is the model for the density argument.
- **Stieltjes' theorem, maximum form.** For α, β > −1, a configuration of n points of [−1, 1] maximises ∏(1 − yᵢ)^{(α+1)/2}(1 + yᵢ)^{(β+1)/2} ∏_{i<j}|yᵢ − yⱼ| exactly when its points are the zeros of Pₙ^{(α,β)}. See [`isMaxOn_stieltjesEnergy_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Equilibrium.html#Polynomial.isMaxOn_stieltjesEnergy_iff).
- **Stieltjes' equilibrium theorem for the three classical families.** Distinct points are in electrostatic equilibrium exactly when they are the zeros of the Jacobi, Hermite or Laguerre polynomial. The Laguerre case holds for every α. See [`jacobi_equilibrium_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Equilibrium.html#Polynomial.jacobi_equilibrium_iff), [`hermite_equilibrium_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Hermite/Equilibrium.html#Polynomial.hermite_equilibrium_iff) and [`laguerre_equilibrium_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Laguerre/Equilibrium.html#Polynomial.laguerre_equilibrium_iff).
- **The discriminant of the Jacobi polynomials.** It is 2^{−n(n−1)} ∏ ν^{ν−2n+2}(ν+α)^{ν−1}(ν+β)^{ν−1}(n+ν+α+β)^{n−ν}. This holds over any field of characteristic zero whenever Pₙ^{(α,β)} has degree n, and over ℝ for α + β > −2. See [`discr_jacobi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Discriminant.html#Polynomial.discr_jacobi) and [`discr_jacobi_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Discriminant.html#Polynomial.discr_jacobi_real).

### Notable definitions and infrastructure

- **The root-counting measure.** It averages the Dirac masses at the real roots, and every arcsine statement is phrased in it. On a Hermitian matrix it [is the spectral measure of the characteristic polynomial](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/CharpolyRootMeasure.html#Matrix.IsHermitian.rootMeasure_charpoly). This is what turns zeros of recurrence polynomials into eigenvalues of Jacobi matrices. See [`rootMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RootMeasure.html#Polynomial.rootMeasure).
- **Stability of spectral limits under small perturbations.** A perturbation whose Frobenius norm is o(√n) does not change the weak limit of the spectral measures. This lets the Jacobi matrix of a convergent recurrence be replaced by a constant tridiagonal one. See [`tendsto_spectralMeasure_iff_of_frobenius_norm_sub_div_sqrt_card_tendsto_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/WeakConvergence.html#Matrix.tendsto_spectralMeasure_iff_of_frobenius_norm_sub_div_sqrt_card_tendsto_zero).
- **The monic Jacobi recurrence.** It writes Pₙ^{(α,β)} as its leading coefficient times a monic three-term recurrence polynomial with explicit coefficients (DLMF 18.9.2). This is how the general arcsine law reaches the Jacobi zeros. See [`jacobi_eq_C_mul_monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/MonicRecurrence.html#Polynomial.jacobi_eq_C_mul_monicThreeTerm).

### Roadmap coverage

All four layers are done.

- **Layer 1.** It has the node identity [`eval_derivative_derivative_nodal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.eval_derivative_derivative_nodal), the root-counting measure with its bridge to the characteristic polynomial, and the reality and location of the Jacobi, Laguerre and Hermite zeros.
- **Layer 2.** It has the differential equations and uniqueness, the three equilibrium theorems, the energy maximum and now the discriminant.
- **Layer 3.** It has the Chebyshev–Gauss identity [`integral_eval_rootMeasure_T`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Arcsine/Zeros.html#Polynomial.Chebyshev.integral_eval_rootMeasure_T) and the Christoffel numbers [`christoffelNumber_measureT`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Chebyshev.html#TauCeti.OrthogonalPolynomials.christoffelNumber_measureT), which are π/n. The Christoffel numbers sit in the namespace of the general theory, not `Polynomial.Chebyshev` as the README proposed.
- **Layer 4.** It has the moments of the Chebyshev weight and their identification with the arcsine law (4.1), the Chebyshev zeros (4.2), Weyl's criterion in Chebyshev form (4.3), convergent recurrences (4.4) and the Jacobi zeros (4.5).

## The frontier

- **No roadmap target remains.** Each statement the README names, or proposes in prose, has a counterpart in the tree.
- **Varying weights (beyond this roadmap).** The README records the semicircle law for the Hermite zeros rescaled by 2√n, and the Marchenko–Pastur law for rescaled Laguerre zeros, as outside its scope. They would need 4.4 for coefficients that converge only after a rescaling that depends on n. The tree index holds no root-measure statement for Hermite or Laguerre zeros.
- **The Erdős–Turán discrepancy bound for zeros (beyond this roadmap).** This is the quantitative form of Layer 4. It depends on discrepancy machinery owned by ProbabilisticAndMetricNumberTheory, and on sup-norm estimates for orthogonal polynomials that no roadmap states.
