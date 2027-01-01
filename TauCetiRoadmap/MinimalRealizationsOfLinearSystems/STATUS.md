<!--tauceti-status:v1 {"roadmap":"MinimalRealizationsOfLinearSystems","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"realizationDims, the Cayley–Hamilton step to IsRecursion, rational generating series and tfae_realizable","state":"partial"},{"id":"Layer 2","remaining":"the Hankel rank is the McMillan degree (2.1), minimal iff controllable and observable, and uniqueness up to similarity (2.3)","state":"partial"},{"id":"Layer 3","remaining":"minimal recursions with one input or output (3.3) and Kronecker's theorem (3.4)","state":"partial"}],"readme_sha":"814c90a255d899b2ef2331ea85d077a6a89815eb6f6858960b4dad02f391eeb1","roadmap":"MinimalRealizationsOfLinearSystems","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: MinimalRealizationsOfLinearSystems

This file documents the status of the MinimalRealizationsOfLinearSystems roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The constructive side of the theory is in place. Ho's construction, the partial realization theorem and the controllability and observability forms are proved. What is missing is the notion of least dimension. Without `realizationDims`, no statement about the McMillan degree exists yet: not the rank theorem, not the characterization of minimal realizations, not Kronecker's theorem. All three layers are partial.

### Named results

**Ho's construction** — If a sufficiently large block Hankel matrix is factored as `O R` through its rank, exactly one state matrix `A` satisfies `O A R = H⁺`, even when the given realization is not minimal ([`Matrix.existsUnique_mul_mul_eq_blockHankelMatrix_succ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/HoKalman.html#Matrix.existsUnique_mul_mul_eq_blockHankelMatrix_succ)). Taking the first block column of `R` and the first block row of `O` then gives a controllable and observable realization of the whole sequence ([`Matrix.hoKalman`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/HoKalman.html#Matrix.hoKalman)).

**The partial realization theorem** — Suppose an `s × t` block Hankel matrix has rank at most `r`, neither one-block extension raises its rank, and `2r ≤ s + t`. Then exactly one sequence realizable on `r` states begins with the given `s + t` samples ([`TauCeti.existsUnique_of_rank_blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/PartialRealization.html#TauCeti.existsUnique_of_rank_blockHankelMatrix)). This is more general than the roadmap's square `n × n` form.

**The controllability and observability forms** — A recursion of order `d` yields a controllable realization on `Fin d × m` and an observable one on `Fin d × p` ([`TauCeti.exists_isRealization_of_isRecursion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Realization.html#TauCeti.exists_isRealization_of_isRecursion)).

**The factorization of block Hankel matrices** — For `k ↦ C A^k B`, the block Hankel matrix of the `j`-fold shifted sequence is `O_s A^j R_t` (Sontag, Lemma 6.5.5). Hence every block Hankel matrix has rank at most the state dimension ([`Matrix.transpose_extendedCtrbMatrix_mul_pow_mul_extendedCtrbMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/BlockHankel.html#Matrix.transpose_extendedCtrbMatrix_mul_pow_mul_extendedCtrbMatrix)).

**Bounded block Hankel rank gives a common recurrence** — If the square block Hankel matrices of a matrix sequence have bounded rank, all of its entries satisfy one scalar linear recurrence ([`TauCeti.exists_linearRecurrence_of_bddAbove_rank_blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Block.html#TauCeti.exists_linearRecurrence_of_bddAbove_rank_blockHankelMatrix)).

### Notable definitions and infrastructure

- **Realizations and recursions.** [`TauCeti.IsRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Realization.html#TauCeti.IsRealization) and [`TauCeti.IsRecursion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Realization.html#TauCeti.IsRecursion) are the roadmap's own predicates. Both are stable under transposition, which is how the controllability form comes from the observability form.
- **Block Hankel matrices.** [`TauCeti.blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Block.html#TauCeti.blockHankelMatrix) is the roadmap's `blockHankel M s t`. Its entry blocks are scalar Hankel matrices, so scalar recurrence arguments carry over to it.
- **Comparison of rank factorizations.** Two factorizations of a matrix through a type whose cardinality equals the rank differ by exactly one invertible change of basis ([`Matrix.exists_unit_eq_mul_of_rank_factorization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Factorization.html#Matrix.exists_unit_eq_mul_of_rank_factorization)). This is the input to the uniqueness of minimal realizations up to similarity (2.3).

### Roadmap coverage

**Layer 1** is partial. Section 1.2 is done. Of 1.1, the realization and recursion predicates, the block Hankel matrix, its factorization and the rank bound are proved, but `realizationDims` is not defined. Of 1.3, only the step from bounded rank to a recursion is proved, and only entrywise, as a common scalar recurrence. Still absent are the Cayley–Hamilton step from a realization to an `IsRecursion`, rationality of the generating series, and `tfae_realizable`. **Layer 2** is partial: Ho's construction (2.2) is proved. The rank theorem (2.1) and the statement that minimal means controllable and observable (2.3) are not. A related result is in place: a realization is controllable and observable as soon as one of its block Hankel matrices has rank equal to the state dimension ([`Matrix.isControllable_and_isObservable_of_rank_blockHankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/BlockHankel.html#Matrix.isControllable_and_isObservable_of_rank_blockHankelMatrix)). **Layer 3** is partial. The finite determination of Markov parameters (3.1) is in the tree as [`Matrix.mul_pow_mul_eq_of_forall_lt_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Observability.html#Matrix.mul_pow_mul_eq_of_forall_lt_add), and the partial realization theorem (3.2) is proved in a generalized form. Minimal recursions with one input or output (3.3) and Kronecker's theorem (3.4) are not.

## The frontier

- **Realization dimensions (1.1).** Define `realizationDims M` and restate the rank bound for it. Every McMillan-degree statement in Layers 2 and 3 is phrased through it.
- **The Hankel rank is the McMillan degree (2.1).** The factorization, the rank of the extended controllability matrix and the [Kalman decomposition](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/KalmanDecomposition.html#Matrix.exists_kalmanDecomposition) are in place. What remains is the minimality argument, which waits on `realizationDims`.
- **Minimal realizations (2.3).** The full-rank criterion for controllability and observability and the comparison of rank factorizations are available. Still needed: `isLeast_realizationDims_iff` and the similarity uniqueness `existsUnique_similarity`.
- **Realizability (1.3).** Recast the common scalar recurrence as an `IsRecursion` of `M`, add the Cayley–Hamilton step and the two directions between recursions and rational series, then assemble `tfae_realizable`.
- **Minimal recursions and Kronecker's theorem (3.3, 3.4).** Both need 2.1. Kronecker's theorem also needs the rational-series machinery of 1.3.
