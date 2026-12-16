<!--tauceti-status:v1 {"roadmap":"IndexTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"I1.1: orthogonal vs native package comparison; norm-continuous triangular normal form with kernel and cokernel isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"symbol representability, ind_a on K_c(T*M), its naturality, excision and the order-zero norm closure","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"I4.1 pullback, restriction and tensoring; ind_a^G on K_(G,c)(T*M); symbol-class product formula; associated-fibre theorem","state":"partial"},{"id":"Layer 5","remaining":"sphere de Rham index, clutching class of the circle operator, R(O(n)) detection and Bott index, embedding invariance, ind_a = ind_t","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"c01c5be86bcd0f11ad2594dc333f599205186136571be1182cd093d8295204df","roadmap":"IndexTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: IndexTheory

This file documents the status of the IndexTheory roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Hilbert-space Fredholm connectors, is done except for the orthogonal-package comparison and triangular normal form of I1.1. Layers 2, 4 and 5 each have real pieces, but not their defining constructions: the analytic index on `K_c(T*M)`, its equivariant version, and the Bott index. Layers 3, 6, 7 and 8 have not begun.

### Named results

- **Norm-path classification of Fredholm operators.** Two Fredholm maps between complex Hilbert spaces are joined by a path of Fredholm maps exactly when their indices agree ([`nonempty_path_iff_index_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/PathConnected.html#ContinuousLinearMap.nonempty_path_iff_index_eq)). For endomorphisms of an infinite-dimensional space, the components form a group isomorphic to ℤ ([`fredholmIndexMulEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/ComponentGroup.html#ZerothHomotopy.fredholmIndexMulEquiv)). No separability is assumed.
- **The Putnam–Wintner unitary logarithm.** Every unitary is exp(iA) for its self-adjoint Borel argument A ([`exp_I_smul_borelArg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.exp_I_smul_borelArg)), with ‖A‖ ≤ π.
- **Atkinson's theorem in the Calkin algebra.** An operator is Fredholm exactly when its class modulo compact operators is invertible ([`isUnit_mk_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Calkin.html#TauCeti.CalkinAlgebra.isUnit_mk_iff)).
- **Fredholm's criterion for degenerate kernels.** For `K u = Σⱼ ⟨gⱼ, u⟩ fⱼ` on L², `Id + K` is bijective exactly when `det(1 + ⟨gᵢ, fⱼ⟩) ≠ 0` ([`bijective_one_add_sum_rankOne_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/DegenerateKernel.html#TauCeti.bijective_one_add_sum_rankOne_iff)). The equation `u + Ku = h` reduces to a finite linear system.
- **Real normal form of an orthogonal matrix.** Every real orthogonal matrix is orthogonally conjugate to a block matrix of signs ±1 and planar rotations ([`exists_mem_orthogonalGroup_transpose_mul_mul_eq_reindex_diagonalRotationBlockMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearIsometry/NormalForm.html#Matrix.exists_mem_orthogonalGroup_transpose_mul_mul_eq_reindex_diagonalRotationBlockMatrix)). I5.3 owns this block theorem.

### Notable definitions and infrastructure

- **The Calkin algebra.** [`CalkinAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/Calkin.html#TauCeti.CalkinAlgebra) is the algebra of bounded operators modulo compact ones, with the essential norm. Its unit has norm 1 in infinite dimensions, which normalizes Layer 2.6's essential-norm identity.
- **The equivariant index of an intertwiner.** [`equivariantIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex.html#ContIntertwiningMap.equivariantIndex) is the virtual representation `[ker T] − [coker T]`. It changes sign under adjoints ([`equivariantIndex_adjoint`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex.html#ContIntertwiningMap.equivariantIndex_adjoint)) and is homotopy invariant. On compact manifolds it gives an [equivariant index of elliptic operators](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex.html#TauCeti.sectionChartSobolevEquivariantIndex) that depends only on the principal symbol.
- **The circle index operator.** [`circleFourierIndexOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Basic.html#TauCeti.circleFourierIndexOperator) shifts the nonnegative Fourier modes and fixes the rest. It has index −1 and is the analytic input for 5.2.

### Roadmap coverage

- **Layer 1 (partial).**
  - I1.2 and I1.4–I1.6 are done.
  - I1.3 is done, including the L² degenerate-kernel equations. The variant for continuous kernels on a compact space has no statement of its own.
  - I1.1 has these pieces: index equality under complexification, the transverse-subspace lemma, and the Fredholm and index criteria through the Schur complement ([`index_coprod_prod_coprod`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SchurComplement.html#ContinuousLinearEquiv.index_coprod_prod_coprod)). Still missing are the comparison of the orthogonal and native packages, and the norm-continuous normal form `diag(A, D − C₁A⁻¹B)` with its kernel and cokernel isomorphisms.
- **Layer 2 (partial).** For elliptic operators on compact manifolds, the Sobolev index equals the smooth index and adds under direct sums. Symbol representability and `ind_a` on `K_c(T*M)` are absent.
- **Layer 4 (partial).**
  - I4.1 has additivity, the adjoint sign, invariance under conjugation and homotopy invariance. It lacks pullback, restriction and tensoring with finite representations.
  - The equivariant index is multiplicative under external products of operators ([`equivariantIndex_externalProductBlockCompletion`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex/ExternalProduct.html#ContIntertwiningMap.equivariantIndex_externalProductBlockCompletion)). Missing are `ind_a^G` on `K_(G,c)(T*M)`, the symbol-class product formula and the associated-fibre theorem.
- **Layer 5 (partial).** The circle operator's index −1 and the orthogonal block theorem are in place. The sphere de Rham index, the clutching class, the Bott index, embedding invariance and `ind_a = ind_t` are not.
- **Layers 3, 6, 7 and 8 (untouched).**

## The frontier

- **Triangular normal form (I1.1).** The Schur-complement index identity is proved. What remains is to build the normal form norm-continuously near a fixed T₀ in its orthogonal decompositions, give the kernel and cokernel isomorphisms with `D − C₁A⁻¹B`, and compare the orthogonal and native packages. OperatorKTheory K4.1 is a stated prerequisite.
- **The rest of I4.1.** Prove pullback along compact Lie group homomorphisms, restriction to subgroups and tensoring with a finite representation for the equivariant index of an intertwiner.
- **Block subgroups detect R(O(n)) (I5.3).** With the orthogonal normal form in place, the remaining step is the character argument: equal restrictions to every `O(1)^a × SO(2)^b` force equal virtual representations, by Peter–Weyl orthogonality. Deducing the O(n) Bott index from it also needs 4.3, 5.1 and 5.2.
- **The analytic index (I2.3).** Define `ind_a` on `K_c(T*M)` and prove that it does not depend on the choices made. This needs symbol representability (I2.2) and PseudodifferentialOperators P5–P7.
- **The circle operator's K-class (I5.2).** Use an explicit clutching homotopy to identify its local class as `−w_(ℝ⊗ℂ)`. This depends on Layers 2.5 and 5.1.
