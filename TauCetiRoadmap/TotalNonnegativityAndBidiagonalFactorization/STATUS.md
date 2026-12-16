<!--tauceti-status:v1 {"roadmap":"TotalNonnegativityAndBidiagonalFactorization","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fekete–Schoenberg (1.1), together with a definition of total positivity","state":"partial"},{"id":"Layer 2","remaining":"the imaxWord parametrization and uniqueness (2.1–2.2), Whitney density, Loewner–Whitney and both Gasca–Peña tests; only 2.7 is done","state":"partial"},{"id":"Layer 3","remaining":"Gantmacher–Krein S⁺(Ax) ≤ S⁻(x) (3.2) and Schoenberg's variation diminishing (3.3)","state":"partial"},{"id":"Layer 4","remaining":"alternation of partial Laplace sums (4.1)","state":"untouched"}],"readme_sha":"7d9efea08d6f3336e1d4d0b8db957c5141d24928a946bb387b3463cded745362","roadmap":"TotalNonnegativityAndBidiagonalFactorization","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: TotalNonnegativityAndBidiagonalFactorization

This file documents the status of the TotalNonnegativityAndBidiagonalFactorization roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The determinant tools and the total-nonnegativity results that need no notion of total positivity are done: the Desnanot–Jacobi identity, Cryer's lemma, the triangular test and the `S⁺`/`S⁻` duality. The tree has no definition of a totally positive matrix yet. So Fekete–Schoenberg, the bidiagonal parametrization, Whitney density, Loewner–Whitney, both Gasca–Peña tests, the two sign-change theorems and the partial Laplace inequalities have not begun.

### Named results

- **The Desnanot–Jacobi identity**: over any commutative ring, `det A` times the minor with two rows and two columns deleted equals the difference of two products of single-deletion minors ([`Matrix.det_mul_det_submatrix_eq_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/DesnanotJacobi.html#Matrix.det_mul_det_submatrix_eq_sub)). This is target 1.3, which Fekete–Schoenberg, Cryer and the Laplace inequalities all use.
- **Cryer's lemma**: a totally nonnegative matrix with nonzero determinant has every leading principal minor strictly positive ([`Matrix.leadingMinor_pos_of_isTotallyNonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Cryer.html#Matrix.leadingMinor_pos_of_isTotallyNonneg)). It is proved over any strictly ordered commutative ring, not only `ℝ`.
- **The test for lower triangular matrices**: a lower triangular matrix whose minors on consecutive rows and initial columns are all positive is totally nonnegative ([`Matrix.isTotallyNonneg_of_lowerTriangular_of_initialColumnMinors_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Triangular.html#Matrix.isTotallyNonneg_of_lowerTriangular_of_initialColumnMinors_pos)). It is proved by Neville elimination of the first column, as in target 2.7.
- **The duality of `S⁺` and `S⁻`**: for `x` of length `n + 1` and its alternation `x̄ᵢ = (−1)ⁱ xᵢ`, `S⁺(x) + S⁻(x̄) = n`, zero vector included ([`TauCeti.maxSignVariations_add_signVariations_alternate`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_add_signVariations_alternate)).

### Notable definitions and infrastructure

- **The maximal sign-change count `S⁺`** ([`TauCeti.maxSignVariations`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations)) is defined through explicit fillings of the zero entries. It has the comparison `S⁻ ≤ S⁺`, attainment by a filling, and the bound [`S⁺(x) ≤ n`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_le) with [equality at zero](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_zero). That is the vocabulary the Gantmacher–Krein inequality needs.
- **Closure of total nonnegativity under products** ([`Matrix.IsTotallyNonneg.mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyNonneg/Basic.html#Matrix.IsTotallyNonneg.mul)) is the Cauchy–Binet step that the routes of 2.3, 2.6 and the converse of Loewner–Whitney rely on.
- **The Lindström–Gessel–Viennot lemma** from the neighbouring roadmap ([`TauCeti.Quiver.det_pathMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/LindstromGesselViennot.html#TauCeti.Quiver.det_pathMatrix)) is in the tree. Layer 2's prerequisite is therefore available, though the network of `imaxWord` has not been built.

### Roadmap coverage

Layer 1 is partial: 1.2 and 1.3 are done, and Fekete–Schoenberg (1.1) remains. Layer 2 is partial: only the triangular test 2.7 has landed. The tree has nothing named `imaxWord` or `imaxProduct`, so the parametrization and its uniqueness (2.1–2.2), Whitney density (2.3), Loewner–Whitney (2.4) and the Gasca–Peña tests (2.5–2.6) remain. Layer 3 is partial: the duality 3.1 and the `S⁺` API are done, while Gantmacher–Krein (3.2) and Schoenberg (3.3) remain. Layer 4 (4.1) is untouched.

## The frontier

- **Total positivity and Fekete–Schoenberg (1.1).** The first step is to define `IsTotallyPos`, which nothing in the tree provides. After that, the solid-minor criterion needs the three-term identity derived from the Desnanot–Jacobi identity, which is already available.
- **Gantmacher–Krein (3.2).** `S⁺(A x) ≤ S⁻(x)` for totally positive `A` and `x ≠ 0`. The `S⁺` side is ready. The proof needs only the definition of total positivity, Laplace expansion along a column and multilinearity of the determinant.
- **Partial Laplace alternation (4.1).** Its only roadmap prerequisite, the Desnanot–Jacobi identity, is done. What remains is the induction on the order through the truncated-row matrix `B`.
- **The `imaxWord` network and the parametrization (2.1–2.2, 2.5).** This means building the levelled quiver of the word, identifying its path matrix with `imaxProduct`, and proving the absence of crossings, total connectivity and the uniqueness of the initial-minor families (Fomin–Zelevinsky, Lemmas 6 and 7). Then the Lindström–Gessel–Viennot lemma gives 2.1, and 2.2 and the first Gasca–Peña test follow.
- **Whitney density and its consequences (2.3, 2.4, 2.6, 3.3).** These all wait on the easy direction of 2.1. Loewner–Whitney also needs 2.3 and Cryer's lemma, Schoenberg needs 2.3 and 3.2, and the second Gasca–Peña test needs 2.1 and the triangular test.
