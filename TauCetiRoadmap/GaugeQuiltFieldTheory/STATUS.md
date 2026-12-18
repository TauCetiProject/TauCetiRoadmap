<!--tauceti-status:v1 {"roadmap":"GaugeQuiltFieldTheory","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"simple connectivity for g ≥ 2; M(P,δ) and its holonomy comparison; the smooth symplectic quotient and c₁ = 2r[Ω]; §§1.4–1.6 for M(P,δ)","state":"partial"},{"id":"Layer 2","remaining":"smooth Lagrangian handle statement, two-handles and cylinders, comparison with connections, E_g and B_g, spin lifts on bundles, orientations, gradings","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6283059cfd7d0e2a18327ef733061d409163b2554e6bb82eef37d7100e9b4aa8","roadmap":"GaugeQuiltFieldTheory","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: GaugeQuiltFieldTheory

This file documents the status of the GaugeQuiltFieldTheory roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1's twisted `SU(r)` relation model is built. Two of its three headline theorems are proved, the genus-one point theorem and the centrality of stabilizers, and the relation set is now a smooth embedded manifold. Simple connectivity in genus two and above is still open, and so is any smooth structure on the quotient. Layer 2 has the one-handle correspondence in relation-model form, with its topology and first-order deformation theory, and the group-level spin lifts. Nothing has begun on the gauge-theoretic moduli `M(P,δ)`, the symplectic structures, the bordism category, the Cerf comparison, the quilt categories or the field theory.

### Named results

- **The genus-one point theorem.** For a primitive `r`-th root of unity `ζ`, the relation `[A,B] = ζ·1` [has a solution in `SU(r)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.nonempty_relationModuli_genus_one), and [any two solutions are simultaneously conjugate](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.subsingleton_relationModuli_genus_one). So the torus moduli is a point.
- **Centrality of stabilizers.** In every genus, an element of `SU(r)` that commutes with every entry of a solution is central ([`relationSet_stabilizer_central`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.relationSet_stabilizer_central)). As a result, the effective `PSU(r)` action is free.
- **The embedded handle correspondence.** The pair of end maps from the one-handle model to the incoming and outgoing relation moduli [is a closed embedding](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.isClosedEmbedding_handleModuliIncoming_prodMk_outgoing). In genus one the model is `SU(r)`, so it is simply connected.
- **Half-dimensionality of handle deformations.** At a primitive twist, the handle's deformation cohomology has dimension `(2g−1)(r²−1)`, which is [half the total of its two ends](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Deformation.html#TauCeti.GaugeModuli.two_mul_finrank_handleH1). It [injects into the outgoing cohomology](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Deformation.html#TauCeti.GaugeModuli.handleOutgoingH1_injective), as in Wehrheim–Woodward's Lemma 3.4.4(b2): the linear shadow of the Lagrangian condition.
- **The doubled spin lift.** The embedding `A ↦ diag(A, A)` of `SO(k)` lifts to `Spin(2k)` by a [unique continuous homomorphism](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/DiagonalLift/Basic.html#TauCeti.eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift). The one-block embedding `A ↦ diag(A, 1)` [has no continuous lift](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Stabilization/Obstruction.html#TauCeti.not_exists_continuous_lift_realCliffordSpecialOrthogonalBlockSum_mk_one).

### Notable definitions and infrastructure

- **The relation moduli** [`relationModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.relationModuli) is the space of solutions of `[A₁,B₁]⋯[A_g,B_g] = ζ·1` modulo conjugation. It is compact and Hausdorff, and it is the orbit space of a free, proper `PSU(r)` action.
- **The smooth relation set.** The solution set [is a manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Manifold.html#TauCeti.GaugeModuli.isManifold_relationSet). It is a regular fibre of the commutator product, smoothly embedded in `SU(r)^{2g}`, of dimension `(2g−1)(r²−1)`, and its tangent spaces are the kernels of the derivative. The smooth quotient and the symplectic form will be built on it.
- **The handle model** [`handleModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleModuli) is the roadmap's `L_g = P_g ×_conj SU(r)`, realised as an orbit space. It comes with a [comparison of framings](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleFramingHomeomorph), the topological form of `q*P_(g+1) ≅ p*P_g`.

### Roadmap coverage

**Layer 1 is partial.** §1.2 is done except for two items:
- simple connectivity, which is proved only in genus one and in rank one;
- the comparison with `M(P,δ)`, which is not defined.

Toward §1.3, the relation model has the dimension count and the stabilizer vanishing, and the relation set has its smooth atlas. The quotient is not yet smooth or symplectic, and `c₁ = 2r[Ω]` is not proved. Nothing has landed for §1.1 or for §§1.4–1.6 at the level of `M(P,δ)`.

**Layer 2 is partial.** It has the topological one-handle correspondence and its deformation cohomology, the free `PSU(r)` action, the adjoint rotation representation and the doubled spin lift. Not yet built:
- the smooth Lagrangian statement;
- two-handles and cylinders;
- the comparison with connections on three-manifolds;
- the bundles `E_g` and `B_g`;
- tangent spin lifts, orientation lines, gradings and monotonicity.

**Layers 0, 3, 4 and 5 are untouched.**

## The frontier

- **The smooth relation moduli.** The relation set is now a manifold, and the `PSU(r)` action on it is free and proper. What remains is to descend the atlas to the quotient, which has dimension `(2g−2)(r²−1)`, and then to build the symplectic form `Ω` on it.
- **The handle as a Lagrangian.** The topological embedding and the linear count are done. The smooth handle model and the Lagrangian condition itself wait on the smooth relation moduli.
- **Simple connectivity in higher genus.** `relationModuli_simplyConnected` is open for `g ≥ 2`. The roadmap's route goes through `M(P,δ)` and the Atiyah–Bott stratification.
- **The fixed-determinant moduli and its comparison.** §§1.1–1.2 still need `M(P,δ)` and its holonomy homeomorphism with `relationModuli`. This needs HamiltonianReduction R5 and SmoothBundlesConnections B5.
- **Evaluation bundles and the bordism category.** §2.2's `E_g`, `B_g` and the bundle form of `δ(E)` need SpinGeometry G4. Layer 0's decorated bordisms depend on GeometricTopology's collars and gluing. Layers 3–5 sit behind both.
