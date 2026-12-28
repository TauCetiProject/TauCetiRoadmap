<!--tauceti-status:v1 {"roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"ba93fb2fc546c48777a41248e252fec1c685acbed6cd795d6354706dc62d964f","roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: PositiveDefiniteSequencesAndToeplitzForms

This file documents the status of the PositiveDefiniteSequencesAndToeplitzForms roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target of the roadmap is proved. All four headline theorems are in place: Sylvester's criterion with its semidefinite form, the positivity criterion for group matrices on finite abelian groups, the Fejér–Riesz theorem with uniqueness, and the Carathéodory–Fejér theorem with uniqueness for singular sections. All five layers are done.

### Named results

- **The Carathéodory–Fejér decomposition** — a Toeplitz section of size N is positive semidefinite exactly when the values φ(k) with |k| < N are moments of positive weights at as many points of the circle as the rank of the section. Its measure form, the Carathéodory–Toeplitz theorem, asks only for some finite measure with these moments ([`TauCeti.posSemidef_toeplitzSection_iff_exists_finset`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/TruncatedMoment.html#TauCeti.posSemidef_toeplitzSection_iff_exists_finset), [`TauCeti.posSemidef_toeplitzSection_iff_exists_measure`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/TruncatedMoment.html#TauCeti.posSemidef_toeplitzSection_iff_exists_measure)).
- **Uniqueness for singular sections** — when the section of size N is not positive definite, at most one finite measure on the circle has the moments φ(k) for |k| < N ([`TauCeti.measure_eq_of_not_posDef_toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/MomentDeterminacy.html#TauCeti.measure_eq_of_not_posDef_toeplitzSection)).
- **The Fejér–Riesz theorem** — a trigonometric polynomial of degree at most n that is nonnegative on the circle and not identically zero is |q|² there for exactly one polynomial q of degree at most n with no zero in the open unit disc and q(0) > 0 ([`TauCeti.existsUnique_polynomial_fejerRiesz`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/FejerRiesz.html#TauCeti.existsUnique_polynomial_fejerRiesz)).
- **Sylvester's criterion and its semidefinite form** — a Hermitian matrix is positive definite exactly when its leading principal minors are positive, over any star-ordered field. Over ℝ or ℂ it is positive semidefinite exactly when all its principal minors are nonnegative ([`Matrix.posDef_iff_forall_det_leadingMinor_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.posDef_iff_forall_det_leadingMinor_pos), [`Matrix.posSemidef_iff_forall_principalMinor_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosSemidef/PrincipalMinor.html#Matrix.posSemidef_iff_forall_principalMinor_nonneg)).
- **Positive definite group matrices** — on a finite abelian group the matrix (f(x − y)) is positive definite exactly when every Fourier coefficient of f is real and positive ([`Matrix.posDef_circulant_iff_forall_sum_conj_mul_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/Circulant.html#Matrix.posDef_circulant_iff_forall_sum_conj_mul_pos)).

### Notable definitions and infrastructure

- **Toeplitz sections and circle moments**: the n × n matrix with entry φ(i − j), and the moment sequence k ↦ ∫ zᵏ dμ of a measure on the circle. The quadratic form of a moment section is an integral of |p|² for a polynomial p, and this identity drives positivity, the kernel description and uniqueness throughout Layers 3 and 5 ([`TauCeti.toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.toeplitzSection), [`MeasureTheory.Measure.circleMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.circleMoment)).
- **The rank of a moment section**: the section of size n of the moments of a finite measure has rank min n |supp μ|. This rank formula connects the finitely atomic case to the decomposition, where the number of atoms must equal the rank ([`MeasureTheory.Measure.rank_toeplitzSection_circleMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.rank_toeplitzSection_circleMoment)).
- **Positive-definite extension of a section**: a positive semidefinite section of size N extends to a positive-definite sequence on ℤ whose section of size N + 1 is singular. Built from stationary families of vectors in a finite-dimensional inner product space, it reduces the Carathéodory–Fejér decomposition to the finitely atomic case ([`TauCeti.exists_isPositiveDefiniteSub_of_posSemidef_toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/TruncatedMoment.html#TauCeti.exists_isPositiveDefiniteSub_of_posSemidef_toeplitzSection)).

### Roadmap coverage

All five layers are done, each milestone proved under the name the README asks for. Layer 1 has 1.1 and 1.2, Layer 2 has 2.1, and Layer 4 has 4.1. Layer 3 has Toeplitz sections (3.1), positive definite moment sections (3.2), Toeplitz determinants (3.3, [`TauCeti.forall_posDef_toeplitzSection_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.forall_posDef_toeplitzSection_iff)) and the finitely atomic case with its rank formula (3.4, [`TauCeti.exists_finset_of_not_posDef_toeplitzSection`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/FinitelyAtomic.html#TauCeti.exists_finset_of_not_posDef_toeplitzSection)). Layer 5 has 5.1, 5.2 and 5.3.

## The frontier

- **No targets remain**: every milestone of Layers 1–5 is in the tree. The README places the natural continuations outside this roadmap: Hankel matrices and the Hamburger and Stieltjes problems, Szegő's theorems and orthogonal polynomials on the circle, the Schur algorithm and Nevanlinna–Pick interpolation, and Fejér–Riesz factorization with operator coefficients or in several variables. Pursuing any of them would need a new or revised roadmap.
