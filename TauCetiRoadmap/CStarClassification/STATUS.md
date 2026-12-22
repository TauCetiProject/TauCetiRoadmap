<!--tauceti-status:v1 {"roadmap":"CStarClassification","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 stabilization; 1.3 semiprojectivity; 1.4 lifting of scaled K₀-maps; K-theory maps of the 1.5 limit","state":"partial"},{"id":"Layer 2","remaining":"Bratteli local characterization, Bratteli diagrams, real rank zero and cancellation, remaining permanence, scaled-map factorization, AF classification","state":"partial"},{"id":"Layer 3","remaining":"positive direct limits, scaled range theorem, ideals and traces of AF algebras, UHF algebras and Glimm classification","state":"partial"},{"id":"Layer 4","remaining":"hereditary and stabilized Cuntz comparison, matrix form of proper infiniteness, purely infinite simple algebras, tensor criterion, Cuntz algebras","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"3acd0751ec6e6b4c2909aca1a6c0828ac90fb4e8d1fc70ae32356cc24ca4eb4d","roadmap":"CStarClassification","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: CStarClassification

This file documents the status of the CStarClassification roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Elliott's approximate intertwining theorem, the summit of Layer 1, is proved. Maps between finite-dimensional algebras are classified by multiplicity matrices, and approximately unitarily equivalent maps agree on K₀ and K₁. Layers 1–4 are partial: semiprojectivity, the lifting of K₀-maps, the AF classification, the scaled range theorem, UHF algebras and purely infinite simple algebras are all still missing. Layers 5–8 have not begun.

### Named results

- **Elliott's approximate intertwining theorem**: for separable unital A and B, *-homomorphisms φ : A → B and ψ : B → A whose composites are approximately unitarily equivalent to the identities give a *-isomorphism A ≅ B that is approximately unitarily equivalent to φ ([`elliott_intertwining`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateIntertwining/Unitary.html#TauCeti.elliott_intertwining)).
- **Classification of maps between finite-dimensional algebras**: *-homomorphisms between finite direct sums of complex matrix algebras are unitarily conjugate exactly when their multiplicity matrices agree ([`exists_unitary_conj_iff_multiplicityMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/FiniteDimensional/MultiplicityMatrix/Classification.html#NonUnitalStarAlgHom.exists_unitary_conj_iff_multiplicityMatrix_eq)). The induced K₀-map [is the multiplicity matrix](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/FiniteDimensional/MultiplicityMatrix/KZero.html#NonUnitalStarAlgHom.cstarMatrixPiRankEquiv_map).
- **The Effros–Handelman–Shen theorem**: a partially ordered abelian group is a countable dimension group exactly when it is a sequential limit of the simplicial groups ℤʳ along positive maps ([`effros_handelman_shen`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/DimensionGroup/EffrosHandelmanShen.html#TauCeti.effros_handelman_shen)).
- **Cuntz comparison of projections**: for projections, p ≼ q exactly when p is Murray–von Neumann subequivalent to q, that is, when some v has v*v = p and vv* ≤ q ([`cuntzLE_iff_exists_star_mul_self_eq_and_mul_star_self_le`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cuntz/Projection.html#TauCeti.cuntzLE_iff_exists_star_mul_self_eq_and_mul_star_self_le)).
- **AF algebras as inductive limits**: an algebra is AF exactly when it is the C*-inductive limit of a sequence of finite-dimensional algebras, where the connecting maps may fail to be injective ([`isAF_iff_nonempty_starAlgEquiv_cStarInductiveLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/AF/InductiveLimit.html#TauCeti.isAF_iff_nonempty_starAlgEquiv_cStarInductiveLimit)).

### Notable definitions and infrastructure

- **Approximate and asymptotic unitary equivalence** ([`ApproximatelyUnitarilyEquivalent`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/Basic.html#TauCeti.ApproximatelyUnitarilyEquivalent), [`AsymptoticallyUnitarilyEquivalent`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/Asymptotic.html#TauCeti.AsymptoticallyUnitarilyEquivalent)): every uniqueness theorem is stated in these relations. Equivalent maps [induce the same map on K₀](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/KZero.html#TauCeti.ApproximatelyUnitarilyEquivalent.projectionKZero_map_eq) and [on K₁](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/KOne.html#TauCeti.ApproximatelyUnitarilyEquivalent.unitizationKOne_map_eq), including for nonunital sources and with unitaries in the unitization of the target.
- **Projection cancellation** ([`HasProjectionCancellation`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Cancellation.html#TauCeti.HasProjectionCancellation)): the K₀-lifting theorem of §1.4 assumes it of the target. It is cancellativity of the Murray–von Neumann semigroup, and holds over ℝ and ℂ.
- **Order ideals** ([`OrderIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/DimensionGroup/OrderIdeal.html#TauCeti.OrderIdeal)): these give the group side of the ideal correspondence in §3.4. Quotients by them remain dimension groups.

### Roadmap coverage

**Layer 1** is partial.
- §1.2 is done for complex scalars.
- §1.5 is done apart from identifying the K-theory maps of the limit isomorphism.
- §1.1 is done except for stabilization. It has the relations in all three versions, their sequential criteria and agreement on K₀ and K₁. Restriction to a subalgebra of the source is a case of [precomposition](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/Basic.html#TauCeti.ApproximatelyUnitarilyEquivalent.precomp), which is proved. For stabilization, only [finite matrix amplification](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnitaryEquivalence/Matrix.html#TauCeti.ApproximatelyUnitarilyEquivalent.matrix_map) is covered.
- §1.4 has the cancellation property but not the lifting theorem.
- §1.3 is untouched.

**Layer 2** is partial. `IsAF`, its inductive-limit form and permanence under quotients, products and unitization are in place. Bratteli's local characterization, Bratteli diagrams, real rank zero and cancellation, the remaining permanence results, finite-stage factorization and the classification all remain.

**Layer 3** is partial.
- §3.2 is done.
- §3.1 has dimension groups, order units, order ideals and quotients. A general positive direct limit of ordered groups could not be confirmed beyond the simplicial presentations.
- §3.3 has scales but not the scaled range theorem.
- §3.4 has only the order-ideal side for groups.
- §3.5 has the supernatural invariant and the groups Q_ν, but no UHF algebras.

**Layer 4** is partial.
- §4.1 has the projection form and the cutdown characterization, but neither hereditary subalgebras nor the stabilized relation.
- §4.2 has invariance under equivalence, passage to corners and countable splitting, but not the matrix form p ⊕ p ≼ p.
- §4.3–§4.6 are untouched.

**Layers 5–8** are untouched.

## The frontier

- **Lifting K₀-maps from finite-dimensional sources (§1.4)**: the main theorem remains, that scaled K₀-maps into a target with cancellation are induced by *-homomorphisms, unique up to conjugacy.
- **Proper infiniteness and pure infiniteness (§4.1–§4.3)**: the next steps are the matrix form p ⊕ p ≼ p, compatibility with hereditary subalgebras and the stabilized Cuntz relation. These lead into purely infinite simple algebras.
- **Semiprojectivity (§1.3)**: lifting finite-dimensional maps through increasing ideals, and finite-stage perturbation. This needs CStarAlgebras C9, and it leads to Bratteli's local characterization (§2.1).
- **Closing out Layer 1**: invariance of the equivalence relations under full stabilization A ⊗ K, and the K-theory maps of the isomorphism produced by approximate intertwining.
- **UHF algebras and Glimm's classification (§3.5)**: presentations, the formula K₀ = Q_ν, and the classification and embedding theorems. According to the README, this also needs the AF classification (§2.6) and OperatorAlgebraDynamics D8.
