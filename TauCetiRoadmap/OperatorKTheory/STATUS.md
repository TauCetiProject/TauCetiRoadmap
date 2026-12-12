<!--tauceti-status:v1 {"roadmap":"OperatorKTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
# Status: OperatorKTheory

This file documents the status of the OperatorKTheory roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** K1 (K₀) is done apart from vector bundles. Most of K2 (K₁ and functorial properties) is in place, but stability under tensoring with the compacts and Morita invariance are not established. K3 has begun: the Bott map is defined, but periodicity and the six-term sequence are not proved. The first gradings and graded Fredholm pairs of K4–K5, quasicentral approximate units for K6 and Ext/Tor groundwork for K8 have also landed. KK-groups, the Kasparov product, K7 and E-theory have not begun.

### Named results

- **Atkinson's theorem**: an operator between Banach spaces is Fredholm exactly when it is invertible modulo compact operators. It covers 4.1 in Banach-space generality ([`isFredholm_iff_exists_isCompactOperator_comp_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/CompactPerturbation.html#TauCeti.isFredholm_iff_exists_isCompactOperator_comp_sub_one)).
- **Projections versus projective modules**: over a unital C*-algebra, the Grothendieck group of matrix projections is naturally isomorphic to K₀ of finitely generated projective modules. ([`ProjectionKZero.kZeroEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/ProjectiveModule.html#TauCeti.ProjectionKZero.kZeroEquiv)).
- **Half-exactness of K₀ and K₁**: for an extension 0 → J → A → Q → 0, the sequences K_i(J) → K_i(A) → K_i(Q) are exact in the middle ([`UnitizationKZero.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Projection/KZero/Exact.html#TauCeti.UnitizationKZero.range_map_eq_ker_map), [`UnitizationKOne.range_map_eq_ker_map`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Exact.html#TauCeti.UnitizationKOne.range_map_eq_ker_map)).
- **Continuity of K₀**: the projection K₀-group of a C*-inductive limit is the direct limit of the K₀-groups of the stages. Trace pairings pass to the limit compatibly ([`projectionKZeroDirectLimitEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/InductiveLimit/KZero/DirectLimit.html#TauCeti.CStarInductiveLimit.projectionKZeroDirectLimitEquiv)).
- **K₀(ℂ) = ℤ**: the rank identifies the projection K₀-group of ℝ or ℂ with ℤ ([`ProjectionKZero.rankAddEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ProjectionKZero.html#TauCeti.ProjectionKZero.rankAddEquiv)).

### Notable definitions and infrastructure

- **Nonunital K-groups**: [K₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.html#TauCeti.UnitizationKZero) is the kernel of K₀(A⁺) → K₀(ℂ), and [K₁](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.html#TauCeti.UnitizationKOne) is defined in the same way from the stable component group. Both are functorial for nonunital maps and homotopy invariant, and every later layer is stated in terms of them.
- **The Bott map**: [b_A : K₀(A) → K₁(SA)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/BottMap.html#TauCeti.UnitizationKZero.bott) is built from the loops exp(2πit)e + (1 − e) and is natural in A. It comes with the roadmap's [explicit homotopy](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/BottLoop.html#TauCeti.bottHomotopy) to the exponential loop of the cone extension.
- **Graded Fredholm pairs**: gradings of C*-algebras and of [Hilbert modules](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Graded.html#TauCeti.CStarModuleGrading) lead to [graded Fredholm pairs](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/FredholmPair.html#TauCeti.GradedFredholmPair). The pairs have unitary equivalence, opposites, degenerate pairs and compact perturbation. This is the cycle model the module index will use.

### Roadmap coverage

- **K1** is done except 1.6 (vector bundles), which is untouched. This covers unital and nonunital K₀ with the split decomposition, the projective-module comparison, and the cone, scale, order unit and trace pairing. The representative normal form of 1.3 and K₀(K) ≅ ℤ are not established in the material here.
- **K2** is partial. 2.1 is in place, with unitary representatives, the stable homotopy criterion and the polar comparison. 2.2 lacks the rank-one stability K_i(A) ≅ K_i(A ⊗ K), though finite-matrix stability of K₀ is proved. 2.3 has continuity, countability, cone and mapping-cone sequences and half-exactness. Morita invariance is not established here, and K₁ continuity is not yet packaged as an isomorphism. 2.4 is unassessed.
- **K3** is partial: 3.1 has the Bott map, its naturality and the Bott projection, but not periodicity. 3.2–3.5 are untouched.
- **K4, K5, K6 and K8** each have a start. K4 has Atkinson's theorem and graded Fredholm pairs, but no index and no corona extension. K5.1 has gradings, the pinned Cl₂ model and graded interior tensor products. K6.1 has quasicentral approximate units with estimates on separable sets, but not the technical theorem. K8.2 has Ext¹(R/fR, −), Tor₁ balance, Tor commuting with direct sums and freeness of subgroups of free abelian groups.
- **K7 and K9**, and the rest of K4–K6 and K8, are untouched.

## The frontier

- **Bott periodicity (3.1)**: prove b_A is an isomorphism for every A, identify it with the exponential boundary of 0 → SA → CA → A → 0 via the existing homotopy, and show the Bott class β is nonzero. The roadmap's direct proof needs holomorphic functional calculus on loops.
- **Stability and K₀(K) (2.2)**: the rank-one corner isomorphism K_i(A) ≅ K_i(A ⊗ K) and K₀(K) ≅ ℤ. K₁ continuity can also be packaged as an isomorphism from the existing lifting and descent lemmas.
- **The six-term sequence (3.2)**: construct the index and exponential boundaries and prove exactness at all six places. The half-exactness, unitary-lifting and mapping-cone results are ready. Closing the cycle needs periodicity.
- **The module index (4.2)**: give graded Fredholm pairs homotopy, direct sums and stabilization, identify their homotopy group with K₀(A), and prove that K-theory vanishes for M(A ⊗ K).
- **Kasparov's technical theorem (6.1)**: build the M, N decomposition from the quasicentral approximate units already proved, first ungraded and then with even M, N.
