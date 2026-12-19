<!--tauceti-status:v1 {"roadmap":"OperatorKTheory","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
# Status: OperatorKTheory

This file documents the status of the OperatorKTheory roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** K1 (K₀) is done apart from vector bundles and the example K₀(K) ≅ ℤ. K2 (K₁ and functoriality) is mostly in place, but stability under tensoring with the compacts and Morita invariance are not established. K3 has begun: the Bott map and the index boundary δ₁ are built, but periodicity, the exponential boundary and full six-term exactness are not. K4–K6 and K8 have first pieces. KK-groups, the Kasparov product, K7 and E-theory have not begun.

### Named results

- **The index map of an extension** — for 0 → J → A → Q → 0, the boundary δ₁ : K₁(Q) → K₀(J) is defined by lifting diag(u, u⋆). It is independent of the lift, natural, additive and agrees with the partial-isometry formula ([`UnitizationKOne.indexMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap.html#TauCeti.UnitizationKOne.indexMap)).
- **Half-exactness of K₀ and K₁** — for an extension 0 → J → A → Q → 0, the sequences K_i(J) → K_i(A) → K_i(Q) are exact in the middle ([`UnitizationKZero.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/Exact.html#TauCeti.UnitizationKZero.range_map_eq_ker_map), [`UnitizationKOne.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Exact.html#TauCeti.UnitizationKOne.range_map_eq_ker_map)).
- **K₀ of bounded operators vanishes** — K₀(B(H)) = 0 exactly when H is zero or infinite-dimensional, with no separability assumed; the proof is an Eilenberg swindle ([`UnitizationKZero.subsingleton_continuousLinearMap_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/BoundedOperator.html#TauCeti.UnitizationKZero.subsingleton_continuousLinearMap_iff)).
- **Atkinson's theorem** — an operator between Banach spaces is Fredholm exactly when it is invertible modulo compact operators ([`isFredholm_iff_exists_isCompactOperator_comp_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/CompactPerturbation.html#TauCeti.isFredholm_iff_exists_isCompactOperator_comp_sub_one)).
- **Projections versus projective modules** — over a unital C*-algebra, the Grothendieck group of matrix projections is naturally isomorphic to K₀ of finitely generated projective modules ([`ProjectionKZero.kZeroEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/ProjectiveModule.html#TauCeti.ProjectionKZero.kZeroEquiv)).

### Notable definitions and infrastructure

- **Nonunital K-groups**: [K₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.html#TauCeti.UnitizationKZero) is the kernel of K₀(A⁺) → K₀(ℂ), and [K₁](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.html#TauCeti.UnitizationKOne) is defined in the same way from the stable component group. Both are functorial and homotopy invariant. K₀ classes have [standard representatives](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Representatives.html#TauCeti.UnitizationKZero.exists_eq_sub_inl_fromBlocks_zero_one) [e] − [0 ⊕ 1] with matching scalar parts, which is the form the boundary maps produce.
- **The Bott map**: [b_A : K₀(A) → K₁(SA)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/BottMap.html#TauCeti.UnitizationKZero.bott) is built from the loops exp(2πit)e + (1 − e) and is natural in A. It comes with the roadmap's [explicit homotopy](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/BottLoop.html#TauCeti.bottHomotopy) to the exponential loop of the cone extension.
- **Graded Fredholm pairs**: gradings of C*-algebras and of [Hilbert modules](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Graded.html#TauCeti.CStarModuleGrading) lead to [graded Fredholm pairs](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/FredholmPair.html#TauCeti.GradedFredholmPair), with unitary equivalence and compact perturbation: the cycle model for the module index.

### Roadmap coverage

- **K1** is done except 1.6 (vector bundles), which is untouched. This includes the representative normal form of 1.3, the projective-module comparison and the order, scale and trace pairing. Of the examples, K₀(B(H)) = 0 is proved; K₀(K) ≅ ℤ is not established.
- **K2** is partial. 2.1 is in place. 2.2 has finite-matrix stability of K₀ but not the rank-one stability K_i(A) ≅ K_i(A ⊗ K). 2.3 has K₀ continuity, countability, cone and mapping-cone sequences and half-exactness. Morita invariance of C*-algebras is not established, and K₁ continuity is not packaged as an isomorphism. 2.4 is unassessed.
- **K3** is partial. 3.1 has the Bott map, its naturality and the Bott projection, but not periodicity. 3.2 has δ₁ with lift independence, naturality, additivity, the partial-isometry formula and the two vanishing composites, but not the reverse inclusions, δ₀ or the Toeplitz computation. 3.3–3.5 are untouched.
- **K4, K5, K6 and K8** each have a start. K4 has Atkinson's theorem and graded Fredholm pairs, but no module index and no corona extension. K5.1 has gradings and graded interior tensor products. K6.1 has quasicentral approximate units, but not the technical theorem. K8.2 has Ext and Tor groundwork over ℤ.
- **K7 and K9**, and the rest of K4–K6 and K8, are untouched.

## The frontier

- **Exactness at K₁(Q) and K₀(J) (3.2)**: δ₁ ∘ K₁(π) = 0 and K₀(ι) ∘ δ₁ = 0 are proved. What remains is the reverse inclusions: a unitary with zero index lifts stably, and a class of K₀(J) that dies in K₀(A) is an index.
- **The exponential boundary δ₀ (3.2)**: define [exp(2πi x)] from a self-adjoint lift, prove lift independence and naturality, and close the six-term cycle, which needs periodicity.
- **Bott periodicity (3.1)**: prove b_A is an isomorphism for every A and that the Bott class is nonzero. The roadmap's direct proof needs holomorphic functional calculus on loops.
- **Stability and K₀(K) (2.2)**: the rank-one corner isomorphism K_i(A) ≅ K_i(A ⊗ K) and K₀(K) ≅ ℤ. With K₁(B(H)) = 0 and exactness, these would give the Calkin check δ₁ : K₁(Q(H)) ≅ ℤ.
- **The module index (4.2)**: give graded Fredholm pairs homotopy, direct sums and stabilization, identify their homotopy group with K₀(A), and prove K-theory vanishes for M(A ⊗ K).
