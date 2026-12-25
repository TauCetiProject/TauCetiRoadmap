<!--tauceti-status:v1 {"roadmap":"TotalNonnegativityAndBidiagonalFactorization","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the imaxWord parametrization and uniqueness (2.1–2.2), Whitney density, Loewner–Whitney and both Gasca–Peña tests; only 2.7 is done","state":"partial"},{"id":"Layer 3","remaining":"Schoenberg's variation diminishing for totally nonnegative matrices (3.3), which waits on Whitney density","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"7d9efea08d6f3336e1d4d0b8db957c5141d24928a946bb387b3463cded745362","roadmap":"TotalNonnegativityAndBidiagonalFactorization","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: TotalNonnegativityAndBidiagonalFactorization

This file documents the status of the TotalNonnegativityAndBidiagonalFactorization roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Fekete's criterion, Cryer's lemma and the Desnanot–Jacobi identity) and Layer 4 (the partial Laplace inequalities) are done. Layer 3 is partial: the Gantmacher–Krein inequality is in, and Schoenberg's theorem for totally nonnegative matrices remains. Layer 2 is partial too, but only its triangular test has landed. The bidiagonal parametrization, Whitney density, Loewner–Whitney and the Gasca–Peña tests have not begun.

### Named results

- **Fekete's criterion**: every minor of order at most `k` is positive exactly when every solid minor of order at most `k` is positive. It is proved over any linearly ordered commutative ring, through Sylvester's three-term identity ([`Matrix.forall_minor_pos_iff_forall_solidMinor_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Fekete.html#Matrix.forall_minor_pos_iff_forall_solidMinor_pos)).
- **The Gantmacher–Krein inequality**: a totally positive `A` maps a nonzero `x` to a vector with `S⁺(A x) ≤ S⁻(x)` ([`Matrix.IsTotallyPos.maxSignVariations_mulVec_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/SignVariations.html#Matrix.IsTotallyPos.maxSignVariations_mulVec_le)). It comes from a more general bound for rectangular matrices with positive maximal minors.
- **Alternation of the partial Laplace sums**: for a totally nonnegative matrix, the partial sums of the Laplace expansion along any row lie alternately above and below the determinant. This is Gantmacher–Krein for the first row and Fallat–Vishwakarma for every row ([`Matrix.IsTotallyNonneg.neg_one_pow_mul_sum_mul_adjugate_sub_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/PartialLaplace.html#Matrix.IsTotallyNonneg.neg_one_pow_mul_sum_mul_adjugate_sub_nonneg)).
- **Cryer's lemma**: an invertible totally nonnegative matrix has every leading principal minor positive ([`Matrix.leadingMinor_pos_of_isTotallyNonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Cryer.html#Matrix.leadingMinor_pos_of_isTotallyNonneg)).
- **The Desnanot–Jacobi identity** over any commutative ring ([`Matrix.det_mul_det_submatrix_eq_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/DesnanotJacobi.html#Matrix.det_mul_det_submatrix_eq_sub)). Fekete's criterion, Cryer's lemma and the Laplace inequalities all use it.

### Notable definitions and infrastructure

- **Total positivity** ([`Matrix.IsTotallyPos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/TotallyPos.html#Matrix.IsTotallyPos)) is defined, and it is known to pass to transposes and submatrices and to imply total nonnegativity. Every remaining target of Layers 2 and 3 is stated in terms of it.
- **The maximal sign-change count `S⁺`** ([`TauCeti.maxSignVariations`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations)) counts sign changes after signing each zero entry so as to get the most changes. It comes with its duality against `S⁻` of the alternated vector ([`TauCeti.maxSignVariations_add_signVariations_alternate`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_add_signVariations_alternate)).
- **Closure of total nonnegativity under products** ([`Matrix.IsTotallyNonneg.mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Basic.html#Matrix.IsTotallyNonneg.mul)) is the Cauchy–Binet step used in the routes of Whitney density, the second Gasca–Peña test and the converse of Loewner–Whitney.

### Roadmap coverage

Layers 1 and 4 are done: targets 1.1–1.3 and 4.1 are all proved. Layer 3 is partial. The duality 3.1 and Gantmacher–Krein 3.2 are done, and so is the totally positive case of variation diminishing ([`Matrix.IsTotallyPos.signVariations_mulVec_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/SignVariations.html#Matrix.IsTotallyPos.signVariations_mulVec_le)). Schoenberg's theorem 3.3 for totally nonnegative matrices remains. Layer 2 is partial: only the triangular test 2.7 ([`Matrix.isTotallyNonneg_of_lowerTriangular_of_initialColumnMinors_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Triangular.html#Matrix.isTotallyNonneg_of_lowerTriangular_of_initialColumnMinors_pos)) is done. The tree has nothing named `imaxWord` or `imaxProduct`, and nothing on the closure of the totally positive matrices. So 2.1–2.6 remain.

## The frontier

- **The `imaxWord` network and the parametrization (2.1–2.2).** This means building the levelled quiver of the word, identifying its path matrix with `imaxProduct`, and proving that it has no crossings, that it is totally connected and that the initial minors have unique vertex-disjoint families. The Lindström–Gessel–Viennot lemma ([`TauCeti.Quiver.det_pathMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/LindstromGesselViennot.html#TauCeti.Quiver.det_pathMatrix)) is available. The first Gasca–Peña test (2.5) follows from 2.1 and the same network.
- **Whitney density (2.3).** It needs only the easy direction of 2.1, to supply the totally positive approximants `G_δ`, together with Cauchy–Binet.
- **Schoenberg's variation diminishing (3.3).** With Gantmacher–Krein proved, what remains is the limiting argument, and that waits on Whitney density.
- **Loewner–Whitney (2.4).** It needs 2.1 and 2.3. Cryer's lemma, which keeps the parameters bounded, is already in place.
- **The Gasca–Peña test for total nonnegativity (2.6).** It needs the easy direction of 2.1. The triangular test it reduces to is done.
