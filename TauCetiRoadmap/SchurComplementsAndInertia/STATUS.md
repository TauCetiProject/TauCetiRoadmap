<!--tauceti-status:v1 {"roadmap":"SchurComplementsAndInertia","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3: the eigenvalue bounds λ_(i + rank A)(M) ≤ λ_i(D − Bᴴ G B) ≤ λ_i(M) for a positive semidefinite block matrix","state":"partial"}],"readme_sha":"4618f820fe5b907940c50874a41f68adccd8dc6799b6fe8a088308b79e57c658","roadmap":"SchurComplementsAndInertia","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SchurComplementsAndInertia

This file documents the status of the SchurComplementsAndInertia roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Layer 1 covers the rank, inertia and nullity theorems, and Layer 2 covers the determinant identities and the quotient formula. Layer 3 is partial: Albert's criterion and the shorted matrix are proved, but the eigenvalue bounds for a generalized Schur complement (3.3) have not begun.

### Named results

- **Sylvester's determinant identity** — over every commutative ring, with no invertibility assumed, the matrix of bordered minors of the leading block `M₁₁` has determinant `(det M₁₁)^(|n| − 1) · det M` whenever the trailing block is nonempty ([`Matrix.det_borderedMinors`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Sylvester.html#Matrix.det_borderedMinors)).
- **Albert's criterion with a generalized inverse** — for any `G` with `A G A = A`, `[[A, B], [Bᴴ, D]]` is positive semidefinite exactly when `A` is, `A G B = B` and `D − Bᴴ G B` is ([`Matrix.posSemidef_fromBlocks_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/PosSemidef.html#Matrix.posSemidef_fromBlocks_iff)).
- **Guttman's rank formula** — if `A G B = B` and `C G A = C`, then `rank [[A, B], [C, D]] = rank A + rank (D − C G B)` for rectangular blocks, proved over any commutative domain ([`Matrix.rank_fromBlocks_eq_add_rank_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Rank.html#Matrix.rank_fromBlocks_eq_add_rank_sub)).
- **Haynsworth's inertia formula** — over a linearly ordered field, for symmetric `A` with `A G B = B`, the positive and negative indices of `[[A, B], [Bᵀ, D]]` are the sums of those of `A` and of `D − Bᵀ G B` ([`Matrix.sigPos_sigNeg_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Inertia.html#Matrix.sigPos_sigNeg_fromBlocks)).
- **The shorted matrix** — in a positive semidefinite block matrix, `D − Bᴴ G B` is the Loewner-greatest `X` with `M − [[0, 0], [0, X]]` positive semidefinite ([`Matrix.PosSemidef.isGreatest_shorted`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/PosSemidef.html#Matrix.PosSemidef.isGreatest_shorted)).

The nullity theorem, Schur's formula for commuting blocks ([`Matrix.det_fromBlocks_of_commute`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/FromBlocks.html#Matrix.det_fromBlocks_of_commute)) and the Crabtree–Haynsworth quotient formula ([`Matrix.schurCompl_schurCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Quotient.html#Matrix.schurCompl_schurCompl)) are also proved.

### Notable definitions and infrastructure

- **The Schur complement as a function of the whole matrix**: [`Matrix.schurCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Basic.html#Matrix.schurCompl) is `M₂₂ − M₂₁ M₁₁⁻¹ M₁₂`, with Mathlib's inverse. Because it takes the whole matrix as input, the quotient formula can be stated as iterating a single operation, and Schur's determinant formula and the block-inverse formula are restated through it.
- **Factorization through a generalized Schur complement**: if `A U = B` and `L A = C`, then `[[A, B], [C, D]]` is a unitriangular matrix, times `[[A, 0], [0, D − C U]]`, times another unitriangular matrix ([`Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/Block.html#Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul)). This is the elimination behind the rank, inertia and positive semidefinite results.
- **The range condition from positivity**: in a positive semidefinite block matrix, every generalized inverse `G` of `A` satisfies `A G B = B` ([`Matrix.PosSemidef.mul_mul_eq_of_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/PosSemidef.html#Matrix.PosSemidef.mul_mul_eq_of_fromBlocks)). This is the step that lets 3.3 write `B = A Y` and apply Guttman's formula to `M − Z`.

### Roadmap coverage

Layer 1 (1.1–1.3) and Layer 2 (2.1–2.3) are done, all at or beyond the generality the roadmap asked for. Layer 1 makes no use of `A G A = A`, and Layer 2's Schur and Sylvester identities hold over any commutative ring. Layer 3 is partial: 3.1 (Albert's criterion) and 3.2 (the shorted matrix) are proved, and nothing in the tree yet realises 3.3, the eigenvalue bounds `λ_(i + rank A)(M) ≤ λ_i(S) ≤ λ_i(M)`.

## The frontier

- **Eigenvalues of a generalized Schur complement (3.3)**: prove `λ_(i + rank A)(M) ≤ λ_i(D − Bᴴ G B) ≤ λ_i(M)` for a positive semidefinite `M`. Every input the route names is now in the tree: Guttman's formula, Albert's criterion, the shorted matrix, and the eigenvalue perturbation bound [`Matrix.IsHermitian.eigenvalues₀_le_of_rank_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Basic.html#Matrix.IsHermitian.eigenvalues₀_le_of_rank_sub_le). What remains is to transport Loewner monotonicity to `eigenvalues₀`, and to show that the sorted eigenvalues of `[[0, 0], [0, S]]` are those of `S` followed by zeros. This is the last open target of the roadmap.
