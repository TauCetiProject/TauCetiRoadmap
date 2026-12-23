<!--tauceti-status:v1 {"roadmap":"MinimalRealizationsOfLinearSystems","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"realization and recursion definitions, the controllability/observability forms (1.2), rational generating series and tfae_realizable","state":"partial"},{"id":"Layer 2","remaining":"the Hankel rank is the McMillan degree, Ho's construction, minimal = controllable and observable","state":"untouched"},{"id":"Layer 3","remaining":"partial realization, minimal recursions with one input or output, Kronecker's theorem","state":"untouched"}],"readme_sha":"814c90a255d899b2ef2331ea85d077a6a89815eb6f6858960b4dad02f391eeb1","roadmap":"MinimalRealizationsOfLinearSystems","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: MinimalRealizationsOfLinearSystems

This file documents the status of the MinimalRealizationsOfLinearSystems roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The block Hankel matrix, its factorization through a realization, the resulting rank bound, and the passage from bounded Hankel rank to a recurrence are proved. Realizations, the McMillan degree, the companion-form realizations and the realizability equivalence are not. Layers 2 and 3 have not begun as targets, though some of the rank facts they need are already in place.

### Named results

**The factorization of block Hankel matrices** — For the Markov sequence `k ↦ C A^k B`, the block Hankel matrix of the `j`-fold shifted sequence is `O_s A^j R_t`. Here `O_s` stacks `C, C A, …, C A^{s−1}` and `R_t` places `B, A B, …, A^{t−1} B` side by side. This is Sontag's Lemma 6.5.5 together with its shifted form ([`Matrix.transpose_extendedCtrbMatrix_mul_pow_mul_extendedCtrbMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/BlockHankel.html#Matrix.transpose_extendedCtrbMatrix_mul_pow_mul_extendedCtrbMatrix)).

**The Hankel rank bound** — Every block Hankel matrix of a realized sequence has rank at most the dimension of the state space ([`Matrix.rank_blockHankelMatrix_le_card`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/BlockHankel.html#Matrix.rank_blockHankelMatrix_le_card)).

**Bounded block Hankel rank gives a common recurrence** — If the square block Hankel matrices of a matrix sequence over a field have bounded rank, then all its entry sequences satisfy one scalar linear recurrence ([`TauCeti.exists_linearRecurrence_of_bddAbove_rank_blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Block.html#TauCeti.exists_linearRecurrence_of_bddAbove_rank_blockHankelMatrix)). The scalar version bounds the order of the recurrence by the rank ([`TauCeti.exists_linearRecurrence_of_rank_hankelMatrix_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel.html#TauCeti.exists_linearRecurrence_of_rank_hankelMatrix_le)).

### Notable definitions and infrastructure

- **Block Hankel matrices.** [`TauCeti.blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Block.html#TauCeti.blockHankelMatrix) matches the roadmap's `blockHankel M s t`. Its entry blocks are the scalar Hankel matrices of the entry sequences, so arguments about scalar Hankel matrices carry over to it.
- **The extended controllability matrix.** [`Matrix.extendedCtrbMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.extendedCtrbMatrix) is `R_t` for any number `t` of block columns. Once `t` is at least the number of states, [its rank is the dimension of the reachable subspace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.rank_extendedCtrbMatrix). This fact, and its transpose for `O_s`, is the rank input to the proof that the Hankel rank equals the McMillan degree (2.1) and to the proof that minimal means controllable and observable (2.3).
- **The Riesz functional criterion for recurrences.** A sequence solves a recurrence exactly when its Riesz functional vanishes on the multiples of the characteristic polynomial ([`TauCeti.isSolution_iff_rieszFunctional_charPoly_mul_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel.html#TauCeti.isSolution_iff_rieszFunctional_charPoly_mul_eq_zero)). This is the route to the recurrence results above.

### Roadmap coverage

**Layer 1** is partial. Of 1.1, the block Hankel matrix, the factorization `O_s R_t`, its shifted form `O_s A R_t` and the rank bound are proved. The definitions `IsRealization`, `realizationDims` and the matrix recursion `IsRecursion` are not in the tree. Of 1.3, only the step from bounded rank to a recursion is proved, stated entrywise as a common scalar recurrence. Section 1.2, the controllability and observability forms, is absent, and so are rationality of the generating series and the realizability equivalence `tfae_realizable`. **Layer 2** (the rank theorem, Ho's construction, minimal realizations) and **Layer 3** (partial realization, minimal recursions, Kronecker's theorem) are untouched: no realization-dimension statements exist yet. The Tau Ceti suppliers these layers name are in the tree, including the Kalman decomposition, the comparison of rank factorizations and the Kalman rank condition.

## The frontier

- **Realizations and recursions as objects (1.1).** Define `IsRealization`, `realizationDims` and `IsRecursion`, and restate the rank bound for `realizationDims`. Everything after depends on these.
- **Controllability and observability forms (1.2).** Build the block-companion realizations on `Fin d × p` and `Fin d × m` from a recursion of order `d`. Controllability follows from observability through Tau Ceti's duality `Matrix.isObservable_iff_isControllable_transpose`.
- **Realizability (1.3).** Recast the existing common scalar recurrence as an `IsRecursion` of `M`. Add the Cayley–Hamilton step from a realization to a recursion, and the two directions between recursions and rational generating series. Then assemble `tfae_realizable`.
- **The Hankel rank is the McMillan degree (2.1).** The factorization, the rank of the extended controllability matrix and `Matrix.exists_kalmanDecomposition` are in place. What remains is the minimality argument, which needs the 1.1 definitions.
- **Ho's construction and minimal realizations (2.2, 2.3).** Both wait on 2.1. The supplier `Matrix.exists_unit_eq_mul_of_rank_factorization` is available.
