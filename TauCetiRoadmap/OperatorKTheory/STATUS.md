<!--tauceti-status:v1 {"roadmap":"OperatorKTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
# Status: OperatorKTheory

This file documents the status of the OperatorKTheory roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of operator K-theory is in place. Nonunital K₀ and K₁ are defined, stable under tensoring with the compacts, and satisfy Bott periodicity, and every extension has an exact six-term sequence. K1 lacks only vector bundles, and K2 lacks K₁ continuity as an isomorphism and Morita invariance. K3 has periodicity and the six-term sequence but not the β and S²A statements, Mayer–Vietoris, products or Fréchet subalgebras. K4–K6, K8 and K9 have first pieces. KK-groups and K7 have not begun.

### Named results

- **Bott periodicity** — for every C⋆-algebra A, unital or not, the positive Bott map b_A : K₀(A) → K₁(SA) is bijective ([`UnitizationKZero.bott_bijective`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/Bott/Periodicity.html#TauCeti.UnitizationKZero.bott_bijective)). It is proved directly, without KK-theory, and the natural isomorphism K₁(A) ≅ K₀(SA) ([`UnitizationKOne.suspensionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/KOneSuspension.html#TauCeti.UnitizationKOne.suspensionEquiv)) handles the other parity.
- **The six-term exact sequence** — for 0 → J → A → Q → 0, the index map δ₁ and the [exponential map δ₀](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/ExponentialMap/Basic.html#TauCeti.UnitizationKZero.exponentialMap) are natural and independent of lifts. The sequence is exact at all six positions, the last two being [K₀(Q)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/ExponentialMap/Exact.html#TauCeti.UnitizationKZero.range_map_eq_ker_exponentialMap) and [K₁(J)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/ExponentialMap/Exact.html#TauCeti.UnitizationKZero.range_exponentialMap_eq_ker_map).
- **The Calkin index isomorphism** — when H is zero or infinite-dimensional, δ₁ : K₁(Q(H)) → K₀(K(H)) is an isomorphism ([`CalkinAlgebra.indexEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/IndexMap/Calkin.html#TauCeti.CalkinAlgebra.indexEquiv)). It sends a Fredholm operator T to [P_ker T] − [P_ker T⋆], and rests on K₀(B(H)) = K₁(B(H)) = 0.
- **Stability under the compacts** — the rank-one corner a ↦ a ⊗ p gives K_i(A) ≅ K_i(A ⊗min K(H)) ([`UnitizationKZero.map_tmulProjection_compact_bijective`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompactOperatorKTheory.html#TauCeti.UnitizationKZero.map_tmulProjection_compact_bijective)). The generator of [K₀(K) ≅ ℤ](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompactOperatorKTheory.html#TauCeti.compactKZeroEquiv) is the class of any rank-one projection.
- **The Toeplitz boundary** — in the Toeplitz extension the symbol z has boundary −[e₀₀] ([`toeplitzAlgebra.indexMap_ofUnits_of_coe_eq_coordinate`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Toeplitz/KTheory.html#TauCeti.toeplitzAlgebra.indexMap_ofUnits_of_coe_eq_coordinate)). [K₀ of the Toeplitz algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Toeplitz/KTheory.html#TauCeti.toeplitzAlgebra.kZeroEquiv) is ℤ, and its K₁ vanishes.

### Notable definitions and infrastructure

- **Nonunital K-groups**: [K₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.html#TauCeti.UnitizationKZero) and [K₁](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.html#TauCeti.UnitizationKOne) are defined through the unitization. They are functorial, homotopy invariant and half-exact.
- **The loop splitting**: over a complex Banach algebra, the stable component group of loops [is the product](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/StableComponent/IdempotentLoop/Splitting.html#TauCeti.StableComponentGroup.loopEquiv) of the constant classes and the Grothendieck group of idempotents. This is the uniqueness step that closed the periodicity proof.
- **Mapping cones and pullbacks**: the mapping cone of J → A [has the K-theory of SQ](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/ExponentialMap/Exact.html#TauCeti.CStarMappingCone.unitizationKZero_map_toSuspension_bijective). This comparison proved exactness at δ₀.

### Roadmap coverage

- **K1** is done except 1.6 (vector bundles and Serre–Swan), which is untouched. The example K₀(K) ≅ ℤ is now proved.
- **K2** is partial. 2.1 and 2.2 are done, the latter including stability. In 2.3, K₀ continuity, the cone and mapping-cone sequences and orientation reversal are in place. K₁ continuity is still stated as lifting and descent rather than as an isomorphism, and Morita invariance for C⋆-algebras is not established. 2.4 is unassessed.
- **K3** is partial. In 3.1, periodicity and the identification of the cone boundary with b_A are proved. The remaining items are θ(b_ℂ[1]) = β, β ≠ 0, an explicit K_i(S²A) ≅ K_i(A), and the comparison with topological K-theory. 3.2 is done: both boundaries, all six exactness positions, the Toeplitz computation and the Calkin check. 3.3 has the pullback algebra but no K-theory sequence, and 3.4–3.5 are untouched.
- **K4, K5, K6, K8 and K9** each have a start. K4 has Atkinson's theorem, graded Fredholm pairs without a module index, and the Calkin index isomorphism. K5 has gradings (5.1), K6 has quasicentral approximate units (6.1), and K8 has the Ext and Tor groundwork (8.2). K9 has the [Bartle–Graves theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/ContinuousRightInverse.html#ContinuousLinearMap.exists_continuous_rightInverse) (9.2), stated without homogeneity or a norm bound.
- **K7**, the KK-groups of K5.2 onward, and the rest of K4–K6, K8 and K9 are untouched.

## The frontier

- **Finishing 3.1**: state K_i(S²A) ≅ K_i(A) with the fixed coordinate and boundary maps, now an assembly of the Bott isomorphism and K₁(A) ≅ K₀(SA). Then prove θ_(Sℂ)(b_ℂ[1]) = β and β ≠ 0.
- **Pullback Mayer–Vietoris (3.3)**: the C⋆-pullback and the exactness of its inclusion from the kernel exist. What remains is the boundary ∂_i, exactness by the diagram chase between two six-term sequences, and naturality.
- **Continuity and Morita invariance (2.3)**: package K₁ lifting and descent as K₁(lim Aᵢ) ≅ lim K₁(Aᵢ), and prove Morita invariance for σ-unital algebras from the Hilbert-module layers.
- **The module index (4.2)**: give graded Fredholm pairs homotopy, sums and stabilization, identify their group with K₀(A), and prove that K-theory vanishes for M(A ⊗ K).
- **Asymptotic morphisms (9.1–9.2)**: strengthen Bartle–Graves to a positively homogeneous, norm-bounded section. Then apply it to C_b → B_∞ to replace asymptotic morphisms by continuous maps.
