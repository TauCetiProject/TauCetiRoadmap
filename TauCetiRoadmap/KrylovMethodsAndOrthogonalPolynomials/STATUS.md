<!--tauceti-status:v1 {"roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"not established here: moment identity, grade formula, spectral bound, diagonal-measure comparison (1.1); CG exact termination (1.2)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"6d7895f054feb40915c9a4bd736c55b99aec09e48d974a5b42371593e51b36aa","roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: KrylovMethodsAndOrthogonalPolynomials

This file documents the status of the KrylovMethodsAndOrthogonalPolynomials roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work established here is in Layer 1: the support of the spectral measure of a Hermitian matrix and a vector has been characterized. None of the three main theorems (Lanczos as the Stieltjes procedure, conjugate gradients through Lanczos, Greenbaum's worst-case theorem) has been reported. This is the first report on the roadmap, and the material supplied does not show what, if anything, landed for it before this window.

### Named results

**The support of the spectral measure** — for Hermitian `A` and a vector `b`, the support of the scalar spectral measure is the set of eigenvalues of `A` whose eigenspace is not orthogonal to `b` ([`Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff)), and it is a finite set ([`Matrix.IsHermitian.finite_support_vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.finite_support_vectorSpectralMeasure)). Its cardinality is the grade of `b`, the count that every later layer depends on. This is the support bullet of milestone 1.1 (TauCeti#53013).

### Notable definitions and infrastructure

**The eigenbasis form of the support** — a point is in the support exactly when it is an eigenvalue and `b` has a nonzero coordinate along some eigenbasis vector for it ([`Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff_exists_eigenvectorBasis_repr_ne_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff_exists_eigenvectorBasis_repr_ne_zero)). This is the form needed to count atoms and to compare the grade with Krylov dimensions. These results are stated for Tau Ceti's existing `vectorSpectralMeasure`, not under the roadmap's planned name `spectralMeasure`; whether the two are meant to coincide is not settled by the material here.

### Roadmap coverage

Layer 1 is partial. Of milestone 1.1, the support bullet is in place. The moment identity `(p(A)b)*(q(A)b) = ∫ pq dμ`, the grade formula `dim K_k = min(k, |supp μ|)`, the spectral bound and the comparison with the diagonal measure are not established here. Milestone 1.2, exact termination and strict decrease of conjugate gradients, is not established either. Layers 2 to 5 cover Lanczos and Gauss quadrature, conjugate gradients through Lanczos, lower bounds and worst cases, and Ritz values. Nothing for them appears in this window, and with no earlier report their state cannot be judged.

## The frontier

- **The rest of milestone 1.1** — the moment identity, the grade formula and the spectral bound for the spectral measure. The grade formula needs the Hankel rank result `rank_hankelSection_eq_min` from HankelFormsAndRealMomentProblems. Whether `vectorSpectralMeasure` serves as the roadmap's `spectralMeasure` should be settled first.
- **The comparison with the diagonal measure** — for complex `A`, that the spectral measure is the image of the operator's diagonal measure under `z ↦ Re z`.
- **Exact termination of conjugate gradients (1.2)** — the iterate equals `A⁻¹ b` exactly when `k` is at least the number of atoms of the residual's spectral measure, with strict decrease before that. It depends on 1.1 and the conjugate-gradient API of IterativeMethodsForLinearSystems.
- **Lanczos as the Stieltjes procedure (2.1)** — the first main theorem: the Lanczos vectors are the orthonormal polynomials of `μ` applied to `b`. It needs the grade from 1.1 and the orthogonal polynomial machinery of SpecialFunctionsOrthogonalPolynomialsGeneral.
