<!--tauceti-status:v1 {"roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"elementary edge sets, Harary's determinant formula, Sachs's coefficient theorem and the isolated-vertex recurrence","state":"unassessed"},{"id":"Layer 2","remaining":"lowest term of the matching polynomial, nullity and determinant of a forest","state":"unassessed"},{"id":"Layer 3","remaining":"tensor product and join spectra, the complement via main angles, energy bounds and integrality","state":"unassessed"},{"id":"Layer 4","remaining":"star sets and star complements with the Bell-Rowlinson bound (4.3); Huang's hypercube signing and the sensitivity graph form (4.4)","state":"partial"}],"readme_sha":"ad1b2aa7b6d7475bba705bb4bf0292938c6f9c855a7a6750dbd22f7f5da98eee","roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: CharacteristicPolynomialsAndStarComplements

This file documents the status of the CharacteristicPolynomialsAndStarComplements roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first half of Layer 4 is done: the interlacing predicates and the theorem that tight interlacing of a compression forces invariance of the compressed subspace are proved. Star sets and star complements and Huang's signing of the hypercube have not begun. Nothing for Layers 1–3 appears in the evidence available to this report, which is the roadmap's first, so their state is not established here.

### Named results

- **Tight interlacing for compressions** — if `S` has orthonormal columns and the eigenvalues of the compression `B = SᴴAS` of a Hermitian matrix `A` interlace those of `A` tightly, then `AS = SB`, so the column space of `S` is `A`-invariant ([BH, Theorem 2.5.1 (iv)]; [`Matrix.IsHermitian.mul_eq_of_isTightInterlacing`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.mul_eq_of_isTightInterlacing)).
- **Tight interlacing for operators** — the same statement for a symmetric operator compressed along a linear isometry, the form from which the matrix theorem is derived ([`LinearMap.IsSymmetric.apply_isometry_eq_of_eigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/TightInterlacing.html#LinearMap.IsSymmetric.apply_isometry_eq_of_eigenvalues_eq)).
- **Equality on an eigenvector span** — a vector in the span of eigenvectors with eigenvalues at most `c` whose Rayleigh form equals `c‖x‖²` is a `c`-eigenvector, and dually for "at least `c`" ([`LinearMap.apply_eq_smul_of_re_inner_eq_of_eigenbasis`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CourantFischer.html#LinearMap.apply_eq_smul_of_re_inner_eq_of_eigenbasis), [dual](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CourantFischer.html#LinearMap.apply_eq_smul_of_re_inner_eq_of_eigenbasis')).
- **Cauchy interlacing in predicate form** — the sorted eigenvalues of a principal submatrix, and of any compression by a matrix with orthonormal columns, interlace those of the Hermitian matrix; the roadmap attributes Cauchy interlacing itself to RandomMatrices 1.2 ([`Matrix.IsHermitian.interlaces_eigenvalues₀_submatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.interlaces_eigenvalues₀_submatrix), [`Matrix.IsHermitian.interlaces_eigenvalues₀_conjTranspose_mul_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.interlaces_eigenvalues₀_conjTranspose_mul_mul)).

### Notable definitions and infrastructure

- **The interlacing predicates** — [`Interlaces`](https://taucetiproject.org/docs/TauCeti/Order/Fin/Interlacing.html#TauCeti.Interlaces) and [`IsTightInterlacing`](https://taucetiproject.org/docs/TauCeti/Order/Fin/Interlacing.html#TauCeti.IsTightInterlacing) turn the inequalities of the interlacing theorems into a single named conclusion, with equal lengths admitted; the Gelfand–Tsetlin pattern API elsewhere in the library also reads its row conditions through interlacing.
- **Matrices with orthonormal columns as isometries** — [`Matrix.toEuclideanLinearIsometry`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EuclideanLin.html#Matrix.toEuclideanLinearIsometry) lets operator-level spectral arguments be transported to matrix compressions `SᴴAS`.

### Roadmap coverage

Layer 4 is partial: 4.1 (the predicates) and 4.2 (equality on an eigenvector span and tight interlacing) are done; 4.3 (star sets, the star-complement identity, reconstruction and the Bell–Rowlinson bound) and 4.4 (Huang's signing of the hypercube and the graph form of the sensitivity theorem) are untouched. Layers 1 (Harary, Sachs and the isolated-vertex recurrence), 2 (nullity and determinant of forests) and 3 (tensor products, joins, complements and energy) have no work in the evidence available here and are unassessed.

## The frontier

- **Star sets and star complements (4.3)** — existence of a star set for every eigenvalue, the Schur-complement identity `θI - A_X = B(θI - C)⁻¹Bᵀ`, the eigenspace description, reconstruction, and the bound `n ≤ t(t+1)/2` for `θ ∉ {-1, 0}` with the `K₂` and `2K₂` exceptions. The bound uses the positive Perron vector of GraphSpectra 3.2.
- **Huang's signing of the hypercube (4.4)** — the signing, its pattern, `B² = dI`, the spectrum `±√d` with multiplicities `2^{d-1}`, and the translation of DecisionTreeComplexity 5.1 to the maximum degree of an induced subgraph of `hypercube d`.
- **The isolated-vertex recurrence (1.3)** — `p_G = t p_{G-v}` for an isolated `v`, a block-triangular determinant independent of the rest of Layer 1; not established here.
- **Harary and Sachs (1.1–1.2)** — elementary edge sets with their component and cycle counts, Harary's determinant formula, Sachs's coefficient theorem and the first three coefficients. Layer 2's forest determinant waits on Harary's formula.
- **Energy (3.3)** — the bounds `2√m ≤ E ≤ √(2mn)`, the determinant bound and integrality, resting only on the trace identities of SpectralGraphBounds 1.1; not established here.
