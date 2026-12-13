<!--tauceti-status:v1 {"roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the principal-minor criterion for positive semidefiniteness (1.2)","state":"partial"},{"id":"Layer 2","remaining":"the Fourier-coefficient criterion for positive definite group matrices (2.1)","state":"untouched"},{"id":"Layer 3","remaining":"circleMoment and positive definite moment sections (3.2), Toeplitz determinants (3.3), singular sections and finitely many atoms (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the Fejér–Riesz factorisation with uniqueness of the outer factor (4.1)","state":"untouched"},{"id":"Layer 5","remaining":"the Carathéodory–Fejér decomposition, the Carathéodory–Toeplitz theorem and uniqueness for singular sections","state":"untouched"}],"readme_sha":"ba93fb2fc546c48777a41248e252fec1c685acbed6cd795d6354706dc62d964f","roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: PositiveDefiniteSequencesAndToeplitzForms

This file documents the status of the PositiveDefiniteSequencesAndToeplitzForms roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first target of each of the two foundational layers is proved: Sylvester's criterion (1.1) and the characterisation of positive-definite sequences by their Toeplitz sections (3.1). The rest of Layers 1 and 3 remains open, and nothing has landed for group matrices, the Fejér–Riesz theorem or the truncated moment problem.

### Named results

- **Sylvester's criterion** — a Hermitian matrix is positive definite exactly when every leading principal minor, including the empty one, is positive; it is proved over any star-ordered field, which covers the real and complex cases the roadmap asks for ([`Matrix.posDef_iff_forall_det_leadingMinor_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.posDef_iff_forall_det_leadingMinor_pos)).
- **Positive-definite sequences via Toeplitz sections** — a sequence on the integers is positive definite exactly when each of its finite Toeplitz sections is positive semidefinite ([`TauCeti.isPositiveDefiniteSub_iff_forall_posSemidef_toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.isPositiveDefiniteSub_iff_forall_posSemidef_toeplitzSection)).

### Notable definitions and infrastructure

- **Toeplitz sections** — the `n × n` matrix with entry `φ(i − j)`, together with the facts that its leading blocks are smaller sections and that it is a principal submatrix of the full difference kernel; this is what lets the Layer 1 determinant criteria be applied to sequences in 3.3 ([`TauCeti.toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.toeplitzSection)).
- **The bordering step of Sylvester's criterion** — a Hermitian matrix with positive definite leading block, bordered by at most one row and column, is positive definite exactly when its determinant is positive; it packages the Schur-complement step of the induction ([`Matrix.PosDef.posDef_iff_det_pos_of_toBlocks₁₁`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.PosDef.posDef_iff_det_pos_of_toBlocks₁₁)).

### Roadmap coverage

Layer 1 is partial: Sylvester's criterion (1.1) is done, the principal-minor criterion for semidefiniteness (1.2) is not. Layer 3 is partial: Toeplitz sections and their link to positive-definite sequences (3.1) are done, while the circle moment sequence `circleMoment` and positive definite sections of moment sequences (3.2), Toeplitz determinants (3.3) and the finitely atomic case (3.4) are not. Layers 2, 4 and 5 are untouched.

## The frontier

- **Toeplitz determinants (3.3)** — every section is positive definite exactly when `φ` is conjugate-symmetric with real positive Toeplitz determinants; both ingredients, Sylvester's criterion and the leading-block lemma for sections, are now in place.
- **Principal minors and semidefiniteness (1.2)** — show a Hermitian matrix is positive semidefinite exactly when all principal minors are nonnegative, by perturbing to `A + t · 1` and applying 1.1; only Mathlib's minor-expansion lemma and Tau Ceti's principal minors are needed besides 1.1.
- **Moment sequences on the circle (3.2, then 3.4)** — define `circleMoment` and show the section of size `n` is positive definite exactly when no set of fewer than `n` points carries the measure; 3.4 then combines this with the Herglotz theorem to get finitely many atoms and the rank formula.
- **Positive definite group matrices (2.1)** — the coefficient criterion for `Matrix.circulant f` on a finite abelian group, by diagonalising with characters; independent of every other layer.
- **The Fejér–Riesz theorem (4.1) and the Carathéodory–Fejér decomposition (5.1)** — the root-pairing factorisation is self-contained; 5.1 waits on 3.4's Vandermonde rank computation.
