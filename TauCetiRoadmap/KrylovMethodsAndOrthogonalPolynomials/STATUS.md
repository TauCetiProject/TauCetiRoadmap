<!--tauceti-status:v1 {"roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison with diagMeasure (1.1); CG exact termination and strict decrease (1.2), which needs a conjugate gradient iterate API","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6d7895f054feb40915c9a4bd736c55b99aec09e48d974a5b42371593e51b36aa","roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: KrylovMethodsAndOrthogonalPolynomials

This file documents the status of the KrylovMethodsAndOrthogonalPolynomials roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's foundation is nearly finished. For a Hermitian matrix and a vector, the spectral measure now has its moment identity, its support, the grade formula and the spectral bound. Two Layer 1 items remain open: the comparison with the operator's diagonal measure, and exact termination of conjugate gradients. A search of the current tree finds nothing yet for Lanczos, conjugate gradients, the worst-case theorems or Ritz values (Layers 2 to 5), so none of the three main theorems has begun.

### Named results

**The grade formula** — for Hermitian `A`, the Krylov space `K_k(A, b)` has dimension `min(k, |supp μ|)`, where `μ` is the spectral measure of `A` at `b` ([`Matrix.IsHermitian.finrank_krylov`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Krylov.html#Matrix.IsHermitian.finrank_krylov)). So the grade of `b` is the number of atoms of `μ` ([`Matrix.IsHermitian.finrank_krylov_card`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Krylov.html#Matrix.IsHermitian.finrank_krylov_card)). Every later layer counts with this number.

**The moment identity** — the inner product of `p(A) b` and `q(A) b` is the pairing `∫ p q dμ` of the two real polynomials against the spectral measure ([`Matrix.IsHermitian.pairing_vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.IsHermitian.pairing_vectorSpectralMeasure)). This is the isometry that turns Krylov vectors into polynomials.

**The spectral bound** — if `|p| ≤ M` on the support of `μ`, then `‖p(A) b‖ ≤ M ‖b‖` ([`Matrix.IsHermitian.norm_aeval_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.IsHermitian.norm_aeval_mulVec_le)), and for positive semidefinite `A` the same bound holds in the energy seminorm ([`Matrix.PosSemidef.sqrt_re_star_dotProduct_mulVec_aeval_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.PosSemidef.sqrt_re_star_dotProduct_mulVec_aeval_mulVec_le)).

**The support of the spectral measure** — it is the finite set of eigenvalues whose eigenspace is not orthogonal to `b` ([`Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff)).

### Notable definitions and infrastructure

**The spectral measure of a matrix and a vector** — Tau Ceti's [`Matrix.IsHermitian.vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Vector.html#Matrix.IsHermitian.vectorSpectralMeasure) places mass `|c_i|²` at each eigenvalue. It is the measure the roadmap calls `spectralMeasure`, and every Layer 1 result is stated for it under this existing name; no definition with the roadmap's name exists.

**Annihilating polynomials** — `p(A) b = 0` exactly when `p` vanishes on the support of `μ` ([`Matrix.IsHermitian.aeval_mulVec_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Krylov.html#Matrix.IsHermitian.aeval_mulVec_eq_zero_iff)). This is the step the roadmap's route to conjugate gradient termination (1.2) uses.

**Orthogonal polynomials of a measure** — Tau Ceti already has the monic polynomials, the recurrence coefficients and a Gauss quadrature theorem ([`TauCeti.OrthogonalPolynomials.gauss_quadrature`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gauss_quadrature)). Layer 2 builds on these. Its main theorems are stated under `IsOrthogonalityMeasure`, which requires infinite support, so they do not apply directly to a spectral measure with finitely many atoms.

### Roadmap coverage

Layer 1 is partial. Of milestone 1.1, the moment identity, support, grade and spectral bound are proved. The comparison with the operator's diagonal measure `diagMeasure` for complex `A` is not in the tree. Nothing for milestone 1.2, exact termination and strict decrease of conjugate gradients, is in the tree, and neither is the conjugate gradient iterate it is stated for. Layers 2 to 5 are untouched. Searches find no Lanczos vectors or Lanczos matrix, no Hestenes–Stiefel recurrence, no discrete lower bound, Greenbaum theorem or heavy-ball comparison, and no Kaniel–Paige–Saad bound.

## The frontier

- **The comparison with the diagonal measure (1.1)** — for complex Hermitian `A`, prove the spectral measure is the image of [`ContinuousLinearMap.diagMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/DiagonalMeasure.html#ContinuousLinearMap.diagMeasure) of `Matrix.toEuclideanCLM A` under `z ↦ Re z`. Both ingredients are in place: the moment identity and the diagonal measure's integral formula.
- **Lanczos as the Stieltjes procedure (2.1)** — define the Lanczos vectors and Lanczos matrix, and identify them with the orthonormal polynomials and Jacobi matrix of `μ`, including the junk values past the grade. The grade formula and the moment identity it needs are now done. The orthogonal polynomial API it reuses is set up for measures with infinite support, so the finite-support case needs care.
- **Exact termination of conjugate gradients (1.2)** — the iterate equals `A⁻¹ b` exactly when `k` is at least the number of atoms, with strict decrease before that. The annihilator lemma covers the spectral side. No conjugate gradient iterate (`IsCGIterate`, from IterativeMethodsForLinearSystems) appears in the tree, and that is the blocker.
- **Lanczos is Gauss quadrature (2.3)** — `b* q(A) b = ‖b‖² q(T_k)₀₀` for degree below `2k`. It follows 2.1.
