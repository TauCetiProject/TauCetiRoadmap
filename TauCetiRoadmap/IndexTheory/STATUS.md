<!--tauceti-status:v1 {"roadmap":"IndexTheory","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"symbol representability, ind_a on K_c(T*M) with naturality and excision, and the order-zero norm closure (I2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"I4.1 pullback, restriction and tensoring; ind_a^G on K_(G,c)(T*M); symbol-class product formula; associated-fibre theorem","state":"partial"},{"id":"Layer 5","remaining":"sphere de Rham index, clutching class of the circle operator, R(O(n)) detection and Bott index, embedding invariance, ind_a = ind_t","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0404ea976d0b6177b5436883686288356f0f945f2ac57eac20f31644c6edb9bd","roadmap":"IndexTheory","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: IndexTheory

This file documents the status of the IndexTheory roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: its last open part, the triangular normal form of I1.1, is now proved. Layers 2, 4 and 5 have real pieces, but none has its defining construction yet. Those are the analytic index on `K_c(T*M)`, its equivariant version and the Bott index. Layers 3, 6, 7 and 8 have not begun.

### Named results

- **Norm-path classification of Fredholm operators.** Two Fredholm maps between complex Hilbert spaces are joined by a path of Fredholm maps exactly when their indices agree ([`nonempty_path_iff_index_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/PathConnected.html#ContinuousLinearMap.nonempty_path_iff_index_eq)). For endomorphisms of an infinite-dimensional space, the path components form a group isomorphic to ℤ ([`fredholmIndexMulEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/ComponentGroup.html#ZerothHomotopy.fredholmIndexMulEquiv)). No separability is assumed.
- **The triangular normal form.** Near a Fredholm `T₀`, norm-continuous unitriangular coordinate changes bring `T` to `A ⊕ (D − C A⁻¹ B)` ([`triangularCodomainEquiv_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/NormalForm/Triangular.html#ContinuousLinearMap.FredholmPackage.triangularCodomainEquiv_comp)). Kernel and cokernel are those of the finite-dimensional Schur complement, so the index is locally constant.
- **Atkinson's theorem in the Calkin algebra.** An operator is Fredholm exactly when its class modulo compact operators is invertible ([`isUnit_mk_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Calkin.html#TauCeti.CalkinAlgebra.isUnit_mk_iff)).
- **The Putnam–Wintner unitary logarithm.** Every unitary is exp(iA) for its self-adjoint Borel argument A ([`exp_I_smul_borelArg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.exp_I_smul_borelArg)), with ‖A‖ ≤ π.
- **Fredholm's criterion for degenerate kernels.** For `K u = Σⱼ ⟨gⱼ, u⟩ fⱼ` on L², `Id + K` is bijective exactly when `det(1 + ⟨gᵢ, fⱼ⟩) ≠ 0` ([`bijective_one_add_sum_rankOne_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/DegenerateKernel.html#TauCeti.bijective_one_add_sum_rankOne_iff)).

### Notable definitions and infrastructure

- **The orthogonal Fredholm package.** [`orthogonalFredholmPackage`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/OrthogonalPackage.html#ContinuousLinearMap.IsFredholm.orthogonalFredholmPackage) is the native Fredholm package for the splittings `(ker T)^⊥ ⊕ ker T` and `range T ⊕ ker T*`, and its projections are the orthogonal ones. It is the Hilbert-space model that Layer 2's section realizations are meant to use.
- **The equivariant index of an intertwiner.** [`equivariantIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex.html#ContIntertwiningMap.equivariantIndex) is the virtual representation `[ker T] − [coker T]`. It is homotopy invariant, changes sign under adjoints and is multiplicative under external products. On compact manifolds it gives an [equivariant index of elliptic operators](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex.html#TauCeti.sectionChartSobolevEquivariantIndex) that depends only on the principal symbol.
- **The circle index operator.** [`circleFourierIndexOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Basic.html#TauCeti.circleFourierIndexOperator) shifts the nonnegative Fourier modes and fixes the rest. It has index −1 and is the analytic input for 5.2.

### Roadmap coverage

- **Layer 1 (done).**
  - Every milestone of I1.1–I1.6 is proved, including the comparison of orthogonal and native packages and the transverse-subspace dimension relations.
  - The degenerate-kernel theory of I1.3 is in its L² form. The variant for continuous kernels on a compact space has no statement of its own.
- **Layer 2 (partial).**
  - For elliptic operators on compact manifolds, the Sobolev index equals the smooth index and adds under direct sums.
  - Missing: symbol representability, `ind_a` on `K_c(T*M)` with its naturality and excision, and the norm closure of the order-zero algebra (I2.6). Searches of the index found none of these.
- **Layer 4 (partial).**
  - I4.1 has additivity, the adjoint sign, invariance under compact perturbation and homotopy invariance. The equivariant index is also multiplicative under external products ([`equivariantIndex_externalProductBlockCompletion`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex/ExternalProduct.html#ContIntertwiningMap.equivariantIndex_externalProductBlockCompletion)).
  - Missing: pullback along group homomorphisms, restriction to subgroups, tensoring with finite representations, `ind_a^G` on `K_(G,c)(T*M)`, the symbol-class product formula and the associated-fibre theorem.
- **Layer 5 (partial).**
  - In place: the circle operator's index −1 and the [real normal form of an orthogonal matrix](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearIsometry/NormalForm.html#Matrix.exists_mem_orthogonalGroup_transpose_mul_mul_eq_reindex_diagonalRotationBlockMatrix), the block theorem that I5.3 owns.
  - Missing: the sphere de Rham index, the clutching class, the Bott index, embedding invariance and `ind_a = ind_t`.
- **Layers 3, 6, 7 and 8 (untouched).**

## The frontier

- **The rest of I4.1.** Prove that the equivariant index of an intertwiner behaves correctly under three operations: pullback along compact Lie group homomorphisms, restriction to subgroups, and tensoring with a finite-dimensional representation.
- **Block subgroups detect R(O(n)) (I5.3).** The orthogonal normal form is in place. What remains is the character argument: by Peter–Weyl orthogonality, equal restrictions to every `O(1)^a × SO(2)^b` force equal virtual representations. Deducing the O(n) Bott index from this also needs 4.3, 5.1 and 5.2.
- **The analytic index (I2.2–I2.3).** Show that symbol classes are representable, then define `ind_a` on `K_c(T*M)` and prove that it does not depend on choices. This needs PseudodifferentialOperators P5–P7.
- **The circle operator's K-class (I5.2).** An explicit clutching homotopy should identify its local class as `−w_(ℝ⊗ℂ)`. This depends on 2.5 and 5.1.
- **The order-zero C*-sequence (I2.6).** Build `0 → K → closure Ψ⁰ → C(S*M; End) → 0` and the essential-norm identity. The Calkin algebra it lands in is already in place.
