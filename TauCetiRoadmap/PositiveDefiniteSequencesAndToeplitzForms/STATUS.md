<!--tauceti-status:v1 {"roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Fourier-coefficient criterion for positive definite group matrices (2.1)","state":"untouched"},{"id":"Layer 3","remaining":"Toeplitz determinants (3.3); singular sections, finitely many atoms and the rank formula (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Carathéodory–Fejér decomposition, the Carathéodory–Toeplitz theorem and uniqueness for singular sections","state":"untouched"}],"readme_sha":"ba93fb2fc546c48777a41248e252fec1c685acbed6cd795d6354706dc62d964f","roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: PositiveDefiniteSequencesAndToeplitzForms

This file documents the status of the PositiveDefiniteSequencesAndToeplitzForms roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline theorems are proved. Sylvester's criterion is done in both its definite and semidefinite forms, so Layer 1 is complete, and the Fejér–Riesz theorem is done with uniqueness, so Layer 4 is complete. Layer 3 is half done. It has Toeplitz sections and moment sequences on the circle, but neither Toeplitz determinants nor the finitely atomic case. Nothing has landed for group matrices (Layer 2) or for the Carathéodory–Fejér theorem and the truncated moment problem (Layer 5).

### Named results

- **The Fejér–Riesz theorem** — a trigonometric polynomial of degree at most n that is nonnegative on the circle and not identically zero is |q|² there for exactly one polynomial q of degree at most n with no zero in the open unit disc and q(0) > 0 ([`TauCeti.existsUnique_polynomial_fejerRiesz`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/FejerRiesz.html#TauCeti.existsUnique_polynomial_fejerRiesz)).
- **Sylvester's criterion** — a Hermitian matrix is positive definite exactly when every leading principal minor is positive. It is proved over any star-ordered field ([`Matrix.posDef_iff_forall_det_leadingMinor_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.posDef_iff_forall_det_leadingMinor_pos)).
- **The principal-minor criterion for semidefiniteness** — a Hermitian matrix over ℝ or ℂ is positive semidefinite exactly when all its principal minors, not only the leading ones, are nonnegative ([`Matrix.posSemidef_iff_forall_principalMinor_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosSemidef/PrincipalMinor.html#Matrix.posSemidef_iff_forall_principalMinor_nonneg)).
- **Positive definite moment sections** — the Toeplitz section of size n of the moments of a finite measure on the circle is positive definite exactly when every finite set carrying the measure has at least n points ([`MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff)).
- **Positive-definite sequences via Toeplitz sections** — a sequence on the integers is positive definite exactly when each of its finite Toeplitz sections is positive semidefinite ([`TauCeti.isPositiveDefiniteSub_iff_forall_posSemidef_toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.isPositiveDefiniteSub_iff_forall_posSemidef_toeplitzSection)).

### Notable definitions and infrastructure

- **Toeplitz sections**: the n × n matrix with entry φ(i − j). Its leading blocks are smaller sections, and it is Hermitian when φ is conjugate-symmetric on the differences that occur. These two facts are exactly what applying Sylvester's criterion to Toeplitz determinants needs ([`TauCeti.toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.toeplitzSection)).
- **Circle moments and their quadratic form**: the moment sequence k ↦ ∫ zᵏ dμ of a measure on the circle. The quadratic form of each of its sections is the integral of |p|² for the matching polynomial p. This identity drives the Carathéodory–Toeplitz theorem and the uniqueness statement of Layer 5 ([`MeasureTheory.Measure.circleMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.circleMoment), [quadratic form](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.star_dotProduct_toeplitzSection_circleMoment_mulVec)).
- **Principal-minor expansion of A + t·1**: the determinant of a matrix shifted by t·1 is expanded as a sum over subsets of powers of t times principal minors. This perturbation argument carries the semidefinite criterion ([`Matrix.det_add_smul_one_eq_sum_principalMinor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/AddSmulOne.html#Matrix.det_add_smul_one_eq_sum_principalMinor)).

### Roadmap coverage

Layers 1 and 4 are done: 1.1, 1.2 and 4.1 are all proved as stated. Layer 3 is partial. Toeplitz sections (3.1) and positive definite moment sections (3.2) are done. Toeplitz determinants (3.3) and singular sections with finitely many atoms (3.4) are not. Layers 2 and 5 are untouched. For Layer 2, the tree already shows that a circulant matrix maps each additive character to a multiple of itself, but it has no positivity criterion for group matrices.

## The frontier

- **Toeplitz determinants (3.3)**: show that every section is positive definite exactly when φ is conjugate-symmetric and all Toeplitz determinants are real and positive. All the ingredients are in place: Sylvester's criterion, the leading-block lemma for sections, and the Hermitian criterion for sections.
- **Singular sections and finitely many atoms (3.4)**: combine Herglotz's theorem with 3.2 to get a representation by at most n atoms, then compute the rank of each section through Vandermonde minors. 3.2 is now available.
- **Positive definite group matrices (2.1)**: prove that `Matrix.circulant f` on a finite abelian group is positive definite exactly when every Fourier coefficient is real and positive. The eigenvector step is already available as [`Matrix.circulant_mulVec_addChar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Circulant.html#Matrix.circulant_mulVec_addChar). What remains is the unitary diagonalisation by characters and reading off positivity. This target does not depend on any other layer.
- **The Carathéodory–Fejér decomposition (5.1)**: represent a positive semidefinite section of rank r by r atoms with positive weights. It needs 3.4's Vandermonde rank computation.
- **The Carathéodory–Toeplitz theorem and uniqueness (5.2, 5.3)**: 5.2 follows from 5.1. The positive semidefiniteness of moment sections, already proved, gives its converse direction. 5.3 needs only 3.2's quadratic-form identity and a Vandermonde system.
