<!--tauceti-status:v1 {"roadmap":"IndexTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"symbol representability, ind_a on K_c(T*M) with naturality and excision, and the order-zero norm closure (I2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"I4.1 tensoring with a finite representation; ind_a^G on K_(G,c)(T*M); symbol-class product formula; associated-fibre theorem","state":"partial"},{"id":"Layer 5","remaining":"sphere de Rham index, clutching class of the circle operator, SO(2)/block/O(n) Bott index, embedding invariance, ind_a = ind_t","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"01960d001dc41d42eb6fade429f636b08874fbaa5a0217eebe2cc0d85b88abd5","roadmap":"IndexTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: IndexTheory

This file documents the status of the IndexTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layers 2, 4 and 5 have substantial pieces, now including the detection of `R(O(n))` by block subgroups, but none yet has its defining construction: the analytic index on `K_c(T*M)`, its equivariant version, and the Bott index. Layers 3, 6, 7 and 8 have not begun.

### Named results

- **Norm-path classification of Fredholm operators.** Two Fredholm maps between complex Hilbert spaces are joined by a path of Fredholm maps exactly when their indices agree, with no separability assumed ([`nonempty_path_iff_index_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/PathConnected.html#ContinuousLinearMap.nonempty_path_iff_index_eq)). For endomorphisms of an infinite-dimensional space the path components form a group isomorphic to ℤ ([`fredholmIndexMulEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/ComponentGroup.html#ZerothHomotopy.fredholmIndexMulEquiv)).
- **The triangular normal form.** Near a Fredholm `T₀`, norm-continuous unitriangular coordinate changes bring `T` to `A ⊕ (D − C A⁻¹ B)` ([`triangularCodomainEquiv_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/NormalForm/Triangular.html#ContinuousLinearMap.FredholmPackage.triangularCodomainEquiv_comp)). The kernel and cokernel are those of the finite-dimensional Schur complement, so the index is locally constant.
- **Atkinson's theorem in the Calkin algebra.** An operator is Fredholm exactly when its class modulo compact operators is invertible ([`isUnit_mk_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Calkin.html#TauCeti.CalkinAlgebra.isUnit_mk_iff)).
- **Block subgroups detect the representation ring of O(n).** Two virtual continuous representations of O(n) over ℝ or ℂ are equal once their restrictions to every block subgroup `O(1)^s × SO(2)^r` agree ([`eq_of_forall_contRepRingRes_orthogonalBlockHom_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Continuous/Orthogonal.html#TauCeti.eq_of_forall_contRepRingRes_orthogonalBlockHom_eq)). This is the special case of a general detection theorem for compact groups ([`eq_of_forall_contRepRingRes_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Compact.html#TauCeti.eq_of_forall_contRepRingRes_eq)).
- **The Putnam–Wintner unitary logarithm.** Every unitary is exp(iA) for its self-adjoint Borel argument A ([`exp_I_smul_borelArg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.exp_I_smul_borelArg)), with ‖A‖ ≤ π.

### Notable definitions and infrastructure

- **The equivariant index of an intertwiner.** [`equivariantIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex.html#ContIntertwiningMap.equivariantIndex) is the virtual representation `[ker T] − [coker T]`. It is homotopy invariant, changes sign under adjoints, is multiplicative under external products and now commutes with restriction along any continuous homomorphism ([`contRepRingRes_equivariantIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex/Restriction.html#ContIntertwiningMap.contRepRingRes_equivariantIndex)). On compact manifolds it gives an [equivariant index of elliptic operators](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex.html#TauCeti.sectionChartSobolevEquivariantIndex) that depends only on the principal symbol.
- **The orthogonal Fredholm package.** [`orthogonalFredholmPackage`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/OrthogonalPackage.html#ContinuousLinearMap.IsFredholm.orthogonalFredholmPackage) is the native package for the splittings `(ker T)^⊥ ⊕ ker T` and `range T ⊕ ker T*`. It is the Hilbert-space model that Layer 2's section realizations are meant to use.
- **The circle index operator.** [`circleFourierIndexOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Basic.html#TauCeti.circleFourierIndexOperator) shifts the nonnegative Fourier modes and fixes the rest. It has index −1 and is the analytic input for I5.2.

### Roadmap coverage

- **Layer 1 (done).** Every milestone of I1.1–I1.6 is proved, including Fredholm's degenerate-kernel criterion in its L² form ([`bijective_one_add_sum_rankOne_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/DegenerateKernel.html#TauCeti.bijective_one_add_sum_rankOne_iff)). The variant for continuous kernels on a compact space has no statement of its own.
- **Layer 2 (partial).** For elliptic operators on compact manifolds, the Sobolev index equals the smooth index and adds under direct sums. Searches of the index found no symbol representability, no `ind_a` on `K_c(T*M)` with naturality and excision, and no norm closure of the order-zero algebra (I2.6).
- **Layer 4 (partial).** I4.1 has additivity, the adjoint sign, invariance under compact perturbation, homotopy invariance, invariance under composition with equivariant isomorphisms, and restriction along continuous homomorphisms, which includes the forgetful map. Missing: tensoring with a finite representation, `ind_a^G` on `K_(G,c)(T*M)`, the symbol-class product formula and the associated-fibre theorem.
- **Layer 5 (partial).** In place: the circle operator's index −1, and both the block theorem and the character detection of I5.3. Missing: the sphere de Rham index (I5.1), the clutching class (I5.2), the Bott index for SO(2), the block products and O(n), embedding invariance and `ind_a = ind_t`.
- **Layers 3, 6, 7 and 8 (untouched).**

## The frontier

- **Tensoring in I4.1.** Show that tensoring a Fredholm intertwiner with a finite-dimensional representation multiplies its equivariant index by that representation's class. This is the last operation I4.1 lists.
- **The Bott index of I5.3.** Detection is now proved. What remains is the computation: `b = 1` for SO(2) from the sphere equation `2b = 2`, Bott index 1 on each block product via 4.3's products, and then the O(n) statement by detection. The sphere equation needs 5.1, and the O(1) factor needs 5.2.
- **The analytic index (I2.2–I2.3).** Show that symbol classes are representable, then define `ind_a` on `K_c(T*M)` and prove that it does not depend on choices. This needs PseudodifferentialOperators P5–P7.
- **The circle operator's K-class (I5.2).** An explicit clutching homotopy should identify its local class as `−w_(ℝ⊗ℂ)`. This depends on 2.5 and 5.1.
- **The order-zero C*-sequence (I2.6).** Build `0 → K → closure Ψ⁰ → C(S*M; End) → 0` and the essential-norm identity. The Calkin algebra it lands in is already in place.
