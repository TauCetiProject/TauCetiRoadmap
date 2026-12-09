<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the J-fraction and its continuants (1.4); diagonal conjugation of a real Jacobi matrix to symmetric form (1.3)","state":"partial"},{"id":"Layer 2","remaining":"point-mass and Stieltjes measures (2.1); systems and constants (2.3); Hankel determinants (2.4); least squares (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"de4d9253a6bb60a6b13c4293e233cc1a95b96aaccc6bcd958db6e2ebe8f21565","roadmap":"SpecialFunctionsOrthogonalPolynomialsGeneral","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsOrthogonalPolynomialsGeneral

This file documents the status of the SpecialFunctionsOrthogonalPolynomialsGeneral roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two foundational layers have started and are each partly done. The pure algebra of three-term recurrences and Jacobi matrices (Layer 1) is missing only the J-fraction and the symmetrization of a Jacobi matrix. On the measure side (Layer 2), the monic orthogonal polynomials are constructed and characterized. The recurrence of an orthogonal system (Layer 3) and everything downstream of it have not begun: Christoffel–Darboux, zeros, Gauss quadrature, Favard, Hamburger and Markov.

### Named results

- **Existence and uniqueness of the monic orthogonal polynomials** — for a measure with finite moments whose support has at least n points, the Gram–Schmidt polynomial of degree n is [orthogonal to all lower degrees](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.pairing_monic_eq_zero) and is [the unique monic polynomial with that property](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.eq_monic_iff).
- **Orthogonality measures as positive-definite functionals** — a measure with finite moments has infinite support exactly when ⟨q, q⟩ > 0 for every nonzero polynomial q ([`isOrthogonalityMeasure_iff_pairing_self_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.isOrthogonalityMeasure_iff_pairing_self_pos)).
- **The characteristic polynomial of a Jacobi matrix** — over any commutative ring, the characteristic polynomial of the n × n tridiagonal matrix is the n-th monic recurrence polynomial with α_k = b_k and β_k = a_{k−1}c_k ([`charpoly_jacobiMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#TauCeti.charpoly_jacobiMatrix)).
- **The Casoratian** — the recurrence polynomials and their corecursive companions satisfy p_n p⁽⁰⁾_{n+1} − p_{n+1} p⁽⁰⁾_n = β₁⋯β_n ([`monicThreeTerm_mul_corecursive_sub_mul_corecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#Polynomial.monicThreeTerm_mul_corecursive_sub_mul_corecursive)).
- **The last polynomial of a finite system** — when the support has exactly n points, the n-th monic orthogonal polynomial vanishes on it ([`eval_monic_eq_zero_of_mem_support`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.eval_monic_eq_zero_of_mem_support)).

### Notable definitions and infrastructure

- **Orthogonality measures and their pairing**: [`IsOrthogonalityMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure) requires finite moments and infinite support, and [`pairing`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.pairing) is ⟨p, q⟩ = ∫ pq dμ. Weights with finite moments, Lebesgue measure on a compact interval and Gaussian measures are already shown to qualify, so the classical families have their measures ready.
- **The Gram–Schmidt polynomials** [`monic`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Basic.html#TauCeti.OrthogonalPolynomials.monic) are defined for every measure and are always monic of degree n. Every later layer is stated in terms of this object.
- **The recurrence polynomials** [`monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#Polynomial.monicThreeTerm), with [`corecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#Polynomial.corecursive) and [`jacobiMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.html#TauCeti.jacobiMatrix), are defined over any commutative ring and are compatible with ring homomorphisms. They are checked against Mathlib's Chebyshev U and Hermite polynomials.

### Roadmap coverage

Layer 1 is partial. Sections 1.1 and 1.2 are done, including the Chebyshev and Hermite checks and the shift identity for the first associated polynomials. Section 1.3 has the characteristic polynomial and the symmetry criterion, but not the diagonal conjugation over ℝ to a symmetric matrix. Section 1.4, the J-fraction and its continuants, is untouched. Layer 2 is partial. Section 2.2 is done. Section 2.1 has finiteness, L² membership, positive definiteness, weights and the Legendre and Gaussian examples, but not countable point-mass measures or Lebesgue–Stieltjes measures. Sections 2.3 (systems, constants, orthonormal polynomials), 2.4 (Hankel determinants) and 2.5 (least squares) are untouched. Layers 3 through 10 are untouched.

## The frontier

- **The second-form recurrence (3.1)** — the step that joins the two finished halves: x p_n expands into three terms of an orthogonal system. It needs the finite expansion and the constants h_n, k_n of 2.3 first. With 3.3 it identifies `monic μ` with `monicThreeTerm`.
- **Systems and constants (2.3)** — `IsOrthogonal`, the norms h_n, the coefficients k_n, k̃_n, the orthonormal standardization, and the finite expansion of a polynomial in the system. It needs only 2.2, which is done.
- **Hankel determinants (2.4)** — positivity of Δ_n and the formula Δ_n = ∏ h_k. These need 2.3 and the monic-change-of-basis invariance from ClassicalArithmeticCompletion §6.21.
- **The J-fraction continuants (1.4)** — define `jFraction` and show that Mathlib's continuants are the corecursive and recurrence polynomials. This is pure algebra on top of 1.1–1.2, with no other blocker, and Layer 9 needs it.
- **The rest of 2.1** — the point-mass measures Σ w_x δ_x, needed for every discrete family, and Lebesgue–Stieltjes measures.
