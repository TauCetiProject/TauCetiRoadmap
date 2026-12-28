<!--tauceti-status:v1 {"roadmap":"SchurComplementsAndInertia","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"4618f820fe5b907940c50874a41f68adccd8dc6799b6fe8a088308b79e57c658","roadmap":"SchurComplementsAndInertia","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SchurComplementsAndInertia

This file documents the status of the SchurComplementsAndInertia roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All three layers are proved, wherever the theory allows for singular pivot blocks: rank, inertia and nullity over a field; the determinant identities over a commutative ring; and the positive semidefinite theory over `ℝ` or `ℂ`, up to the eigenvalue bounds for a generalized Schur complement.

### Named results

- **Sylvester's determinant identity** — over every commutative ring, with no invertibility assumed, the matrix of bordered minors of the leading block `M₁₁` has determinant `(det M₁₁)^(|n| − 1) · det M` whenever the trailing block is nonempty ([`Matrix.det_borderedMinors`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Sylvester.html#Matrix.det_borderedMinors)).
- **Guttman's rank formula** — if `A G B = B` and `C G A = C`, then `rank [[A, B], [C, D]] = rank A + rank (D − C G B)` for rectangular blocks, proved over any commutative domain ([`Matrix.rank_fromBlocks_eq_add_rank_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Rank.html#Matrix.rank_fromBlocks_eq_add_rank_sub)).
- **Haynsworth's inertia formula** — over a linearly ordered field, for symmetric `A` with `A G B = B`, the positive and negative indices of `[[A, B], [Bᵀ, D]]` are the sums of those of `A` and of `D − Bᵀ G B` ([`Matrix.sigPos_sigNeg_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Inertia.html#Matrix.sigPos_sigNeg_fromBlocks)).
- **Albert's criterion with a generalized inverse** — for any `G` with `A G A = A`, `[[A, B], [Bᴴ, D]]` is positive semidefinite exactly when `A` is, `A G B = B` and `D − Bᴴ G B` is ([`Matrix.posSemidef_fromBlocks_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/PosSemidef.html#Matrix.posSemidef_fromBlocks_iff)). The shorted-matrix theorem follows from it: `D − Bᴴ G B` is the Loewner-greatest `X` with `M − [[0, 0], [0, X]]` positive semidefinite ([`Matrix.PosSemidef.isGreatest_shorted`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/PosSemidef.html#Matrix.PosSemidef.isGreatest_shorted)).
- **Interlacing for a generalized Schur complement** — for positive semidefinite `M` and `S = D − Bᴴ G B`, the sorted eigenvalues satisfy `λᵢ(S) ≤ λⱼ(M)` for `j ≤ i` ([`Matrix.PosSemidef.eigenvalues₀_schur_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Eigenvalues.html#Matrix.PosSemidef.eigenvalues₀_schur_le)) and `λⱼ(M) ≤ λᵢ(S)` once `i + rank A ≤ j` ([`Matrix.PosSemidef.eigenvalues₀_le_eigenvalues₀_schur`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Eigenvalues.html#Matrix.PosSemidef.eigenvalues₀_le_eigenvalues₀_schur)). The shift is by `rank A` rather than by the size of `A`.

The nullity theorem ([`Matrix.rank_toBlocks₁₂_add_card`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Nullity.html#Matrix.rank_toBlocks₁₂_add_card)), Schur's formula for commuting blocks ([`Matrix.det_fromBlocks_of_commute`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/FromBlocks.html#Matrix.det_fromBlocks_of_commute)) and the Crabtree–Haynsworth quotient formula ([`Matrix.schurCompl_schurCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Quotient.html#Matrix.schurCompl_schurCompl)) are also proved.

### Notable definitions and infrastructure

- **The Schur complement as a function of the whole matrix**: [`Matrix.schurCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Basic.html#Matrix.schurCompl) is `M₂₂ − M₂₁ M₁₁⁻¹ M₁₂`, with Mathlib's inverse. Because it takes the whole matrix, the quotient formula can be stated as iterating a single operation.
- **Factorization through a generalized Schur complement**: if `A U = B` and `L A = C`, then `[[A, B], [C, D]]` is a unitriangular matrix, times `[[A, 0], [0, D − C U]]`, times another unitriangular matrix ([`Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/Block.html#Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul)). This elimination drives the rank, inertia, positive semidefinite and eigenvalue results.
- **Versions with `A U = B`**: the eigenvalue bounds also hold for a Hermitian block matrix and any `U` with `A U = B`. The lower bound then asks for `D − Bᴴ U` to be positive semidefinite ([`Matrix.IsHermitian.eigenvalues₀_le_eigenvalues₀_schur_of_mul_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Eigenvalues.html#Matrix.IsHermitian.eigenvalues₀_le_eigenvalues₀_schur_of_mul_eq)) and the upper bound for `A` to be. This lets downstream users avoid naming a generalized inverse.

### Roadmap coverage

All three layers are done. Layer 1 (1.1–1.3) and Layer 2 (2.1–2.3) meet or exceed the generality the roadmap asked for. Layer 1 never uses `A G A = A`, and the Schur and Sylvester identities of Layer 2 hold over any commutative ring. Layer 3 is now done as well. Albert's criterion (3.1) and the shorted matrix (3.2) were already in, and the eigenvalue bounds of 3.3 have now landed for every admissible pair of indices, not only the two the roadmap names.

## The frontier

- **Nothing remains on this roadmap.** Every target of Layers 1–3 is in the tree. Its singular-pivot statements are now available to the roadmaps the README names as users of Schur complements, such as KalmanFiltering and OperatorMonotoneFunctionsAndMatrixMeans. Whether any of them yet cite these results is not established here.
