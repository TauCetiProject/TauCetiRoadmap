<!--tauceti-status:v1 {"roadmap":"SchurComplementsAndInertia","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668","ts":"2026-12-07T16:53:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Schur's formula for commuting blocks, Sylvester's bordered-minor identity, and the quotient formula with schurCompl","state":"untouched"},{"id":"Layer 3","remaining":"Albert's criterion with a generalized inverse, the shorted matrix, and the eigenvalue bounds for a generalized Schur complement","state":"untouched"}],"readme_sha":"4618f820fe5b907940c50874a41f68adccd8dc6799b6fe8a088308b79e57c658","roadmap":"SchurComplementsAndInertia","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668"}-->
# Status: SchurComplementsAndInertia

This file documents the status of the SchurComplementsAndInertia roadmap up until `9f054df` (2026-12-07T16:53:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Guttman's rank formula, Haynsworth's inertia formula and the nullity theorem are all proved, for singular pivot blocks. Nothing has landed yet for the determinant identities of Layer 2 or the positive semidefinite block theory of Layer 3.

### Named results

- **Guttman's rank formula for generalized Schur complements**: if `A G B = B` and `C G A = C`, then `rank [[A, B], [C, D]] = rank A + rank (D − C G B)`. The blocks may be rectangular, and the proof works over any commutative domain, not only over a field ([`Matrix.rank_fromBlocks_eq_add_rank_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Rank.html#Matrix.rank_fromBlocks_eq_add_rank_sub)).
- **Haynsworth's inertia formula**: over a linearly ordered field, for symmetric `A` with `A G B = B`, the positive and negative indices of the quadratic form of `[[A, B], [Bᵀ, D]]` are the sums of those of `A` and of `D − Bᵀ G B` ([`Matrix.sigPos_sigNeg_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement/Inertia.html#Matrix.sigPos_sigNeg_fromBlocks)).
- **The nullity theorem**: if two block matrices are inverse to each other, complementary corners have the same nullity, so `rank M₁₂ + |n| = rank N₁₂ + |q|`. This is also proved over a commutative domain ([`Matrix.rank_toBlocks₁₂_add_card`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Nullity.html#Matrix.rank_toBlocks₁₂_add_card)).

As the roadmap intended, none of these assumes `A G A = A`. Each uses only the block identities that make the elimination work.

### Notable definitions and infrastructure

- **Factorization through a generalized Schur complement**: if `A U = B` and `L A = C`, then `[[A, B], [C, D]]` factors as a lower unitriangular matrix, times the block diagonal `[[A, 0], [0, D − C U]]`, times an upper unitriangular matrix ([`Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/Block.html#Matrix.fromBlocks_eq_mul_fromBlocks_zero_mul)). This elimination is the step that the routes of 1.1, 1.2, 3.1 and 3.3 all start from.
- **The block-elimination isometry**: for symmetric `A` with `A U = B`, the change of coordinates `(u, v) ↦ (u + U v, v)` carries the form of `[[A, B], [Bᵀ, D]]` onto the product of the forms of `A` and `D − Bᵀ U` ([`Matrix.isometryEquivFromBlocksOfMulEq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ToQuadraticForm.html#Matrix.isometryEquivFromBlocksOfMulEq)). The inertia formula follows from it, and it is the quadratic-form counterpart of the congruence that Albert's criterion needs.
- **Rank additivity for block matrices**: the rank of a block-diagonal or block-triangular matrix (with `L A = C`) is the sum of the ranks of its diagonal blocks. There is also a version in `ℕ∞` for index types of any size ([`Matrix.rank_fromBlocks_zero₁₂_of_mul_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Block.html#Matrix.rank_fromBlocks_zero₁₂_of_mul_eq)).

### Roadmap coverage

Layer 1 (rank, inertia and nullity) is done: all three of 1.1, 1.2 and 1.3 are proved, and 1.1 and 1.3 are proved over commutative domains rather than just over fields. Layer 2 (Schur's formula for commuting blocks, Sylvester's bordered-minor identity, and the quotient formula with its `schurCompl` and `borderedMinors` definitions) is untouched. Layer 3 (Albert's criterion with a generalized inverse, the shorted matrix and Schur-complement eigenvalue bounds) is also untouched.

## The frontier

- **Albert's criterion with a generalized inverse (3.1)**: `[[A, B], [Bᴴ, D]]` is positive semidefinite exactly when `A` is, `A G B = B` holds and `D − Bᴴ G B` is. The congruence it needs mirrors the one already behind Haynsworth's formula, now over `RCLike` with conjugate transposes. The suppliers it names, the positive semidefinite block lemmas and the range inclusion for the off-diagonal block, are existing Tau Ceti results.
- **The shorted matrix (3.2)**: `D − Bᴴ G B` is the Loewner-greatest `X` such that `M − [[0, 0], [0, X]]` is positive semidefinite. This waits only on 3.1.
- **Eigenvalues of a generalized Schur complement (3.3)**: `λ_(i + rank A)(M) ≤ λ_i(S) ≤ λ_i(M)`. Its Layer 1 input, Guttman's formula, is now available, so it waits on 3.1 and 3.2 together with the existing eigenvalue perturbation bounds.
- **Schur's determinant formula for commuting blocks (2.1)**: `det [[A, B], [C, D]] = det (A D − C B)` when `A C = C A`, over any commutative ring. It has no prerequisites within the roadmap; the route cancels `det A` through the characteristic matrix over `R[X]`.
- **Sylvester's identity and the quotient formula (2.2, 2.3)**: first define `schurCompl` and prove `(M/K)/(E/K) = M/E`. Then prove `det (borderedMinors M) = (det M₁₁)^(|n| − 1) · det M` over every commutative ring by passing to the generic matrix.
