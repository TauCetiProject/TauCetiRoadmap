<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the first form A_n, B_n, C_n of an orthogonal system's recurrence, with A_{n-1} A_n C_n \u003e 0 (3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the bound for monotone weights (5.7)","state":"partial"},{"id":"Layer 6","remaining":"quadratic substitution, Christoffel's theorem, Uvarov, Geronimus and the Darboux factorization (6.3–6.7)","state":"partial"},{"id":"Layer 7","remaining":"Hamburger's theorem in the Δ_n \u003e 0 form (7.3) and uniqueness of the Favard measure (7.4)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"zeros of the associated polynomials (rest of 9.1) and Markov's theorem (9.3)","state":"partial"},{"id":"Layer 10","remaining":"the imaginary central difference (10.2), Sheffer sequences (10.3), semi-classical measures (10.4)","state":"partial"}],"readme_sha":"fa6f1d511e25485690f9353a9b0f9e14211dcaa346aeaec55af1d08e3d7aad4b","roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SpecialFunctionsOrthogonalPolynomialsGeneral

This file documents the status of the SpecialFunctionsOrthogonalPolynomialsGeneral roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite theory on the real line is essentially complete. Layers 1, 2 and 4 are done, Layers 3 and 5 each lack one milestone, and Favard's theorem now opens the moment problem. Layers 6, 7, 9 and 10 are partial. Their main gaps are the measure modifications beyond parity, uniqueness of the Favard measure, and Markov's theorem. Orthogonal expansions (Layer 8) have not begun.

### Named results

- **Favard's theorem** — every recurrence with real α_n and β_{n+1} > 0 is the recurrence of the monic orthogonal polynomials of some probability orthogonality measure ([`favard`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Favard.html#TauCeti.OrthogonalPolynomials.favard)). It is also proved in the first, second and orthonormal forms of the recurrence.
- **Gauss quadrature** — the n zeros of p_n, weighted by the positive Christoffel numbers, integrate every polynomial of degree at most 2n − 1 exactly ([`gauss_quadrature`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gauss_quadrature)).
- **Convergence of Gauss quadrature** — for a measure on [a, b], the Gauss sums of a continuous function converge to its integral ([`tendsto_gauss_quadrature`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/QuadratureConvergence.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure.tendsto_gauss_quadrature)). The Gauss measures themselves converge weakly to μ.
- **The zeros are the eigenvalues of the Jacobi matrix** — the increasing zeros of p_n are the sorted eigenvalues of the symmetric orthonormal Jacobi matrix J_n ([`zeros_eq_eigenvalues₀_rev`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Eigenvalues.html#TauCeti.OrthogonalPolynomials.zeros_eq_eigenvalues₀_rev)).
- **Interlacing of zeros** — the zeros of p_n and p_{n+1} strictly interlace ([`zeros_interlace`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Interlacing.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure.zeros_interlace)). For m < n, a zero of p_n also lies between any two zeros of p_m.

### Notable definitions and infrastructure

- **The functional of a recurrence.** [`recurrenceFunctional`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence/Functional.html#Polynomial.recurrenceFunctional) is the linear functional for which the recurrence polynomials are orthogonal, with L(p_n²) = β₁⋯β_n. It has an exact Gauss rule with positive weights. Representing it by a measure is how Favard's theorem is reached.
- **The Gauss measure.** [`gaussMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gaussMeasure) is Σ w_i δ_{x_i}, which lives in (a, b) when μ lives on [a, b]. This lets weak convergence act on quadrature, as Markov's theorem will need.
- **The Jacobi matrix of a measure.** [`orthonormalJacobiMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Eigenvalues.html#TauCeti.OrthogonalPolynomials.orthonormalJacobiMatrix) is the symmetric tridiagonal matrix of α_k and √β_k, and its characteristic polynomial is p_n. This connects the zeros, the Christoffel numbers and the moments to spectral theory.

### Roadmap coverage

**Layers 1, 2 and 4 are done.**

**Layer 3** is done except 3.2. The first form A_n, B_n, C_n of an orthogonal system's recurrence is not stated, although Favard accepts it as a hypothesis. The Jacobi matrix of 3.4 is now in the tree.

**Layer 5** is done except 5.7, the bound for monotone weights. Several of its milestones are in the tree although earlier reports counted them missing:
- [the Markov–Stieltjes inequalities](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/MarkovStieltjes.html#TauCeti.OrthogonalPolynomials.markov_stieltjes);
- [positivity of the discriminant](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Discriminant.html#TauCeti.OrthogonalPolynomials.IsOrthogonal.discr_pos);
- [Gautschi's eigenvector formula for the weights](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/SpectralQuadrature.html#TauCeti.OrthogonalPolynomials.christoffelNumber_eq_mul_sq_of_eigenvector);
- [μ_k = μ₀(J_N^k)₀₀](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/SpectralQuadrature.html#TauCeti.OrthogonalPolynomials.moment_eq_jacobiMatrix_pow).

**Layer 6** has 6.1 and [parity for even measures](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Parity.html#TauCeti.OrthogonalPolynomials.monic_comp_neg) (6.2). Everything from 6.3 to 6.7 remains: the quadratic substitution, Christoffel's theorem, Uvarov, Geronimus and the Darboux factorization.

**Layer 7** has 7.1 and 7.2, but 7.3 and 7.4 are open:
- 7.3 is not stated in the roadmap's Δ_n > 0 form. Tau Ceti does prove [Hamburger's theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Hamburger.html#TauCeti.posSemidef_hankel_iff_exists_represents) for positive semidefinite Hankel matrices.
- The uniqueness results of 7.4 are missing.

**Layer 9** is partial:
- In the tree: [the corecursive polynomials as integrals](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/JFraction.html#TauCeti.OrthogonalPolynomials.integral_eval_monic_divByMonic_of_le_encard) and [the J-fraction convergents as partial fractions](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/JFraction.html#TauCeti.OrthogonalPolynomials.sum_christoffelNumber_div_eq_convs_of_le_encard).
- Missing: the zeros of the associated polynomials (rest of 9.1) and Markov's theorem (9.3).

**Layer 10** has 10.1 only.

**Layer 8** is untouched.

## The frontier

- **Markov's theorem (9.3)** — what remains is to show that the J-fraction converges to the Stieltjes transform uniformly on compact subsets of ℂ \ [a, b]. The partial-fraction form and weak convergence of the Gauss measures are proved; the uniformity in z is what is left.
- **Uniqueness of the Favard measure (7.4)** — bounded coefficients should confine the measure to [−(A + 2B), A + 2B] by Gershgorin, and determinacy then gives uniqueness. Neither this nor the proportionality statement is in the tree yet.
- **Hamburger's theorem in Hankel-determinant form (7.3)** — Δ_n > 0 for all n iff m is the moment sequence of an orthogonality measure. Its ingredients (2.4, 3.5, 7.2) are proved, and Tau Ceti's semidefinite Hamburger theorem may shorten the route.
- **Orthogonal expansions (8.1)** — the orthonormal polynomials should form a Hilbert basis of L²(μ) under an exponential moment. The Tau Ceti suppliers [`hilbertBasisOfOrthogonalSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/WeightedOrthogonalBasis.html#TauCeti.hilbertBasisOfOrthogonalSystem) and [`orthogonal_span_range_bareNormalizedLp_eq_bot`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/PolynomialCompleteness.html#TauCeti.orthogonal_span_range_bareNormalizedLp_eq_bot) that the roadmap names are both in the tree.
- **Quadratic substitution and Uvarov's formula (6.3, 6.5)** — the prerequisites are proved: parity (6.2), the Christoffel modification at y = 0 (6.1) and the kernel polynomial (4.3).
