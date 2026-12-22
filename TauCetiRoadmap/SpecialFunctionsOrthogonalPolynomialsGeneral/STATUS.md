<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"diagonal conjugation of a real Jacobi matrix to symmetric form (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the shifted Hankel determinant Δ′_n and k̃_n = −Δ′_n/Δ_n (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the first form (3.2), the Jacobi matrix of a measure (3.4), recurrence coefficients from moments and their bounds (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the kernel polynomial and the Christoffel function extremal property (4.3)","state":"partial"},{"id":"Layer 5","remaining":"zeros as eigenvalues (5.2), Gauss measure and Jacobi-matrix parts of 5.3, interlacing, Markov–Stieltjes, discriminant, monotone-weight bound (5.4–5.7)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the imaginary central difference (10.2), Sheffer sequences (10.3), semi-classical measures (10.4)","state":"partial"}],"readme_sha":"fa6f1d511e25485690f9353a9b0f9e14211dcaa346aeaec55af1d08e3d7aad4b","roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: SpecialFunctionsOrthogonalPolynomialsGeneral

This file documents the status of the SpecialFunctionsOrthogonalPolynomialsGeneral roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of the theory is proved. The two foundational layers are done except for one small piece each. The three-term recurrence, the Christoffel–Darboux identity, the reality of the zeros and now Gauss quadrature are all in place. Layers 3–5 are still partial: the Jacobi matrix of a measure, the zeros as eigenvalues, interlacing and the Christoffel function are missing. The measure modifications, the moment problem, the L² expansions and Markov's theorem (Layers 6–9) have not begun.

### Named results

- **Gauss quadrature** — for an orthogonality measure, the zeros of p_n with the positive Christoffel numbers as weights integrate every polynomial of degree at most 2n − 1 exactly ([`gauss_quadrature`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gauss_quadrature)). The weights are [the reciprocals of the Christoffel function](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.christoffelNumber_eq) at the nodes, and they sum to μ(ℝ).
- **The monic orthogonal polynomials satisfy a three-term recurrence** — `monic μ` equals the recurrence polynomials with α_n = h̃_n/h_n and β_n = h_n/h_{n−1} > 0 ([`monic_eq_monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/MonicRecurrence.html#TauCeti.OrthogonalPolynomials.monic_eq_monicThreeTerm)).
- **The Christoffel–Darboux identity** — the kernel Σ_{ℓ≤n} p_ℓ(x)p_ℓ(y)/h_ℓ is a divided difference of p_n and p_{n+1} ([`cdKernel_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/ChristoffelDarboux.html#TauCeti.OrthogonalPolynomials.cdKernel_eq)). The confluent form and the reproducing property are also proved.
- **The zeros are real and simple** — `monic μ n` has n distinct real zeros ([`zeros_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Zeros.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure.zeros_spec)). When μ is concentrated on [a, b], they lie in (a, b).
- **Hankel determinants as products of norms** — Δ_n = h₀ ⋯ h_{n−1} for the moments of μ ([`hankelDet_moment_eq_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Hankel.html#TauCeti.OrthogonalPolynomials.hankelDet_moment_eq_prod)). So Δ_n > 0 exactly when the support has at least n points, and p_n has a determinant formula.

### Notable definitions and infrastructure

- **Orthogonality measures and orthogonal systems.** [`IsOrthogonalityMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure) asks for finite moments and infinite support, and covers weights, weighted point masses and Lebesgue–Stieltjes measures. [`IsOrthogonal`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/System.html#TauCeti.OrthogonalPolynomials.IsOrthogonal) makes every standardization a nonzero rescaling of `monic μ`.
- **The Christoffel numbers.** [`christoffelNumber`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.christoffelNumber) and their positivity are the input that interlacing for m < n, the Markov–Stieltjes inequalities, Favard's theorem and Markov's theorem all need.
- **The algebra of recurrences.** [`monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#Polynomial.monicThreeTerm), the Jacobi matrix with [its characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#TauCeti.charpoly_jacobiMatrix) and the [J-fraction](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/JFraction.html#TauCeti.jFraction) all work over any commutative ring.

### Roadmap coverage

The following pieces are missing from layers that are otherwise done:

- **Layer 1:** only the diagonal conjugation of a real Jacobi matrix to symmetric form (1.3). The symmetry criterion itself is proved.
- **Layer 2:** only the shifted determinant Δ′_n and k̃_n = −Δ′_n/Δ_n (2.4).
- **Layer 4:** only the Christoffel function (4.3).

The remaining layers stand as follows:

- **Layer 3:** 3.1 and 3.3 are done. The first form (3.2), the Jacobi matrix of a measure (3.4) and the coefficients from the moments (3.5) remain.
- **Layer 5:** 5.1 is done, and 5.3 is done except three parts: the eigenvector formula for the weights, the Gauss measure as an object, and the moments from powers of J_N. Still missing are 5.2, 5.4, 5.5, 5.6 and 5.7.
- **Layer 10:** 10.1 is done. 10.2–10.4 remain.
- **Layers 6, 7, 8 and 9:** untouched. Outside this roadmap, Tau Ceti has [a truncated Hamburger theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Truncated.html#TauCeti.exists_representsUpTo_iff).

## The frontier

- **Interlacing and separation (5.4)** — prove that the zeros of p_n and p_{n+1} strictly interlace, and that a zero of p_n lies between any two zeros of p_m for m < n. Every prerequisite is now proved: the positivity of the Christoffel–Darboux bracket, the zeros of 5.1 and Gauss quadrature.
- **Markov–Stieltjes and convergence of the quadrature sums (5.5)** — this needs only 5.3. For a measure on a bounded interval, the convergence for continuous f follows from Weierstrass approximation, the positivity of the weights and Σ w_i = μ(ℝ), all of which are now in place.
- **The Jacobi matrix of a measure and the zeros as eigenvalues (3.4, 5.2)** — prove p_n = k_n · charpoly(J_n) and the truncated eigenvector relation, then read the zeros off the symmetric J_n. This would also give the eigenvector formula for the weights and the moments μ_k = μ₀(J_N^k)₀₀ that 5.3 still lacks. Tau Ceti already shows that a Hermitian Jacobi matrix has [simple eigenvalues](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Jacobi.html#Matrix.IsHermitian.eigenvalues₀_strictAnti_of_jacobiMatrix).
- **The Christoffel function (4.3)** — define the kernel polynomial and prove the extremal property 1/K_n(y, y) ≤ ∫ q² dμ. It needs only 2.3 and 4.2, both done.
- **Recurrence coefficients from moments (3.5)** — this needs Δ′_n, the remaining piece of 2.4, first. Then prove α_n and β_n as Hankel quotients, and the bounds a < α_n < b and β_{n+1} ≤ max(a², b²). Hamburger's theorem and uniqueness in Layer 7 need it.
