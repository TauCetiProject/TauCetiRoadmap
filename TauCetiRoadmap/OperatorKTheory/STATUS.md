<!--tauceti-status:v1 {"roadmap":"OperatorKTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
# Status: OperatorKTheory

This file documents the status of the OperatorKTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** K1 (K₀) is done apart from vector bundles and the example K₀(K) ≅ ℤ. K2 (K₁ and functoriality) is mostly in place, without stability under tensoring with the compacts or Morita invariance. K3 is partial. The six-term sequence is exact at four of its six positions, and most of the analytic reduction for Bott periodicity is in place, but periodicity and the exponential boundary δ₀ are not. K4–K6 and K8 have first pieces; KK-groups, K7 and E-theory have not begun.

### Named results

- **The index map and its exactness** — for 0 → J → A → Q → 0, the boundary δ₁ : K₁(Q) → K₀(J) is defined by lifting diag(u, u⋆) ([`UnitizationKOne.indexMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap/Basic.html#TauCeti.UnitizationKOne.indexMap)). It is natural and independent of the lift, and the sequence is exact at [K₁(Q)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap/Exact.html#TauCeti.UnitizationKOne.range_map_eq_ker_indexMap) and at [K₀(J)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap/Exact.html#TauCeti.UnitizationKOne.range_indexMap_eq_ker_map).
- **Half-exactness of K₀ and K₁** — the sequences K_i(J) → K_i(A) → K_i(Q) are exact in the middle ([`UnitizationKZero.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/Exact.html#TauCeti.UnitizationKZero.range_map_eq_ker_map), [`UnitizationKOne.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Exact.html#TauCeti.UnitizationKOne.range_map_eq_ker_map)).
- **Linearization of invertible loops** — over a complex Banach algebra, every class of invertible matrix loops is, after multiplication by a power of z, the class of a loop that is linear in z; it is the polynomial-loop and companion-matrix step of the periodicity proof ([`StableComponentGroup.exists_mk_scalar_fourierUnit_mul_eq_mk_linear`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/StableComponent/LoopLinearization.html#TauCeti.StableComponentGroup.exists_mk_scalar_fourierUnit_mul_eq_mk_linear)).
- **K₀ of bounded operators vanishes** — K₀(B(H)) = 0 exactly when H is zero or infinite-dimensional, by an Eilenberg swindle ([`UnitizationKZero.subsingleton_continuousLinearMap_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/BoundedOperator.html#TauCeti.UnitizationKZero.subsingleton_continuousLinearMap_iff)).
- **Projections versus projective modules** — over a unital C*-algebra, the Grothendieck group of matrix projections is naturally isomorphic to K₀ of finitely generated projective modules ([`ProjectionKZero.kZeroEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/ProjectiveModule.html#TauCeti.ProjectionKZero.kZeroEquiv)).

### Notable definitions and infrastructure

- **Nonunital K-groups**: [K₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.html#TauCeti.UnitizationKZero) is the kernel of K₀(A⁺) → K₀(ℂ), and [K₁](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.html#TauCeti.UnitizationKOne) is defined in the same way from the stable component group. Both are functorial and homotopy invariant.
- **The Bott map**: [b_A : K₀(A) → K₁(SA)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/BottMap.html#TauCeti.UnitizationKZero.bott) is built from the loops exp(2πit)e + (1 − e) and is natural in A. It comes with the [explicit homotopy](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/BottLoop.html#TauCeti.bottHomotopy) to the exponential loop of the cone extension.
- **Idempotents of linear loops**: the Riesz idempotent of the part of the spectrum in re μ > 1/2 gives the [idempotent of a linear loop](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/HolomorphicFunctionalCalculus/Riesz/LinearLoop.html#TauCeti.linearLoopIdempotent). Every invertible linear loop is homotopic to a loop of idempotents, unique up to a path: the spectral-separation step of the periodicity proof.

### Roadmap coverage

- **K1** is done except 1.6 (vector bundles), which is untouched, and the example K₀(K) ≅ ℤ. Murray–von Neumann equivalence over nonunital C⋆-algebras is now [characterized by homotopy in opposite corners](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/Perturbation.html#Matrix.isMurrayVonNeumannEquivalent_iff_exists_path_fromBlocks).
- **K2** is partial. 2.1 is in place. 2.2 has finite-matrix stability but not K_i(A) ≅ K_i(A ⊗ K). 2.3 has K₀ continuity, cone and mapping-cone sequences and half-exactness. Morita invariance for C⋆-algebras is not established, and K₁ continuity is stated as lifting and descent rather than as an isomorphism. 2.4 is unassessed.
- **K3** is partial. 3.1 has the Bott map, its naturality, the Bott projection, the cone homotopy, density of Laurent polynomial loops, loop linearization and the idempotent-loop step, but not periodicity, β ≠ 0 or K_i(S²A) ≅ K_i(A). 3.2 has δ₁ with exactness at K₁(Q) and K₀(J), but not δ₀, exactness at K₀(Q) and K₁(J), or the Toeplitz computation. 3.3–3.5 are untouched.
- **K4, K5, K6 and K8** each have a start: Atkinson's theorem and graded Fredholm pairs without a module index (K4), gradings (K5.1), quasicentral approximate units (K6.1), and Ext and Tor groundwork (K8.2).
- **K7 and K9**, and the rest of K4–K6 and K8, are untouched.

## The frontier

- **Bott periodicity (3.1)**: linearization and the idempotent-loop step are proved. What remains is to combine them, with the uniqueness statement, into surjectivity and injectivity of b_A, then to prove β ≠ 0 and K_i(S²A) ≅ K_i(A).
- **The exponential boundary δ₀ (3.2)**: define [exp(2πi x)] from a self-adjoint lift, prove lift independence and naturality, and prove exactness at K₀(Q) and K₁(J).
- **Stability and K₀(K) (2.2)**: the rank-one corner isomorphism K_i(A) ≅ K_i(A ⊗ K) and K₀(K) ≅ ℤ. With exactness at K₁(Q) and K₀(J) now proved, these and K₁(B(H)) = 0, which is not established here, would give the Calkin check δ₁ : K₁(Q(H)) ≅ ℤ.
- **The Toeplitz boundary (3.2)**: compute δ₁[z] = −1 for the Toeplitz extension and its K-groups. The Fredholm index of Toeplitz operators is proved; the K-theoretic comparison is not.
- **The module index (4.2)**: give graded Fredholm pairs homotopy, direct sums and stabilization, identify their homotopy group with K₀(A), and prove K-theory vanishes for M(A ⊗ K).
