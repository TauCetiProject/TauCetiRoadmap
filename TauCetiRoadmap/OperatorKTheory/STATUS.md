<!--tauceti-status:v1 {"roadmap":"OperatorKTheory","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
# Status: OperatorKTheory

This file documents the status of the OperatorKTheory roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of operator K-theory, layers K1 to K3, is close to complete. Nonunital K₀ and K₁ are stable and continuous, and the roadmap has Bott periodicity in both forms, the six-term sequence and pullback Mayer–Vietoris. External products are partly built. K4 now has Busby invariants and the Ext monoid but only one direction of invertibility. K5, K6, K8 and K9 have first pieces, and the KK-groups and K7 have not begun.

### Named results

- **Bott periodicity** — for every C⋆-algebra A, the positive Bott map K₀(A) → K₁(SA) [is bijective](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/Bott/Periodicity.html#TauCeti.UnitizationKZero.bott_bijective), proved without KK-theory. The explicit [K₀(A) ≅ K₀(S²A)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/Bott/DoubleSuspension.html#TauCeti.UnitizationKZero.doubleSuspensionEquiv) and its K₁ analogue are natural, and they send [1] to the [nonzero Bott class](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/Bott/BottClass.html#TauCeti.bottClass_ne_zero).
- **The six-term exact sequence** — for 0 → J → A → Q → 0, the index map and the [exponential map](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/ExponentialMap/Basic.html#TauCeti.UnitizationKZero.exponentialMap) are natural and the sequence is exact at all six positions, with no separability or splitting assumption.
- **Pullback Mayer–Vietoris** — when one leg of A → C ← B is surjective, the cyclic sequence of A ×_C B is exact at every term, for example [at K₀(A ×_C B)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Pullback/MayerVietoris/Basic.html#TauCeti.CStarPullback.exact_indexBoundary_prod), and its boundaries are natural.
- **The corona index isomorphism** — for every A, K₁ of the corona algebra of A ⊗ K(H) [is K₀(A)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Multiplier/CompactOperator/KTheory.html#TauCeti.CoronaAlgebra.tensorCompactIndexEquiv), because the multiplier algebra has trivial K-theory. The [Calkin case](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap/Calkin.html#TauCeti.CalkinAlgebra.indexEquiv) sends a Fredholm operator T to [P_ker T] − [P_ker T⋆].
- **Classification of extensions by Busby invariants** — two extensions of A by J are isomorphic over J and A [exactly when their Busby invariants agree](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Extension/Busby/Basic.html#NonUnitalStarAlgHom.exists_starAlgEquiv_iff_busbyInvariant_eq).

### Notable definitions and infrastructure

- **Nonunital K-groups**: [K₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.html#TauCeti.UnitizationKZero) and [K₁](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.html#TauCeti.UnitizationKOne) are defined through the unitization. They are homotopy invariant, stable under the compacts and continuous for inductive limits.
- **External products**: the [product on K₀](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/ExternalProduct/Basic.html#TauCeti.UnitizationKZero.externalProduct) extends through suspension to all four parities. The Bott map is [multiplication by the Bott class](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/ExternalProduct/Bott.html#TauCeti.UnitizationKZero.bott_eq_externalProductKZero).
- **The Ext monoid**: [strong equivalence classes of Busby invariants modulo split ones](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Extension/Ext/Basic.html#TauCeti.CStarExt), added along Cuntz families. It carries an index homomorphism, and K6 will compare it with KK₁.

### Roadmap coverage

- **K1** is done except 1.6. Its two halves exist, Swan's theorem for compact X ([`TopologicalKZero.kZeroEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/SerreSwan.html#TauCeti.TopologicalKZero.kZeroEquiv)) and the comparison of projections with projective modules. They are not composed into K₀(C(X)) ≅ K⁰(X), and locally compact X is not done.
- **K2** is partial. 2.1 and 2.2 are done. In 2.3, continuity of K₀ and K₁ as isomorphisms, the trace pairing under limits and the cone sequences are done. Countable direct-sum additivity and Morita invariance are not found. 2.4 is unassessed.
- **K3** is partial. 3.1 is done except the comparison with topological periodicity, and 3.2 is done. 3.3 is done except the unital comparison with algebraic K₁. In 3.4 the products are natural, associative and unital, commute for K₀ × K₀ and K₀ × K₁, and are compatible with Bott maps. 3.4 lacks the sign for K₁ × K₁, boundary compatibility, the bundle comparison and the torus pinning. 3.5 is untouched.
- **K4** is partial. 4.1 and 4.4 are done. 4.2 has the vanishing of K_*(M(A ⊗ K)) and the corona index, but [graded Fredholm pairs](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/FredholmPair.html#TauCeti.GradedFredholmPair) have no homotopy group or index. 4.3 is untouched. 4.5 has the Ext monoid, stable equivalence, the nonzero Toeplitz class and "invertible ⇒ completely positive lift".
- **K5, K6, K8 and K9** keep their first pieces: gradings, quasicentral approximate units, Ext and Tor over ℤ, and Bartle–Graves. KK-groups from 5.2 onward and K7 are untouched.

## The frontier

- **Invertibility of extensions (4.3–4.5)**: build Hilbert-module Kasparov–Stinespring dilation, then prove that a completely positive contractive lift makes a class invertible. That gives Ext(A, B) as a group for nuclear A and Ext(C(𝕋), K) ≅ ℤ.
- **Finishing external products (3.4)**: prove the (−1)^(ij) sign under the flip for K₁ × K₁, and compatibility with boundary maps when the tensored extension stays exact. Some exactness tools are in place, including [exactness of unitizations](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Exact/Unitization.html#TauCeti.CStarAlgebra.IsExact.unitization). The torus pinning remains.
- **The module index (4.2)**: give graded Fredholm pairs homotopy, sums and stabilization, and identify their group with K₀(A) through the corona index that now exists.
- **Morita invariance and additivity (2.3)**: prove Morita invariance for σ-unital algebras from the Hilbert-module layers, and deduce countable direct-sum additivity from continuity.
- **Commutative comparison (1.6, 3.1)**: compose Swan's theorem with the projection–module isomorphism to get K₀(C(X)) ≅ K⁰(X). Then match the operator Bott class with the topological [Bott class of S²](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Sphere.html#TauCeti.TopologicalKZero.sphereBottClass).
