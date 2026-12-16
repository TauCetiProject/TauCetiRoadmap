<!--tauceti-status:v1 {"roadmap":"GaugeQuiltFieldTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"simple connectivity for g ≥ 2; M(P,δ) and its holonomy comparison; the smooth symplectic quotient and c₁ = 2r[Ω]; §§1.4–1.6 for M(P,δ)","state":"partial"},{"id":"Layer 2","remaining":"smooth Lagrangian handle statement, two-handles and cylinders, comparison with connections, E_g and B_g, spin lifts on bundles, orientations, gradings","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"51fe171009399aa9a7205e753d9afae13d435d4770498718cd7cd34583b52898","roadmap":"GaugeQuiltFieldTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: GaugeQuiltFieldTheory

This file documents the status of the GaugeQuiltFieldTheory roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's twisted `SU(r)` relation model is largely built, and two of its three headline theorems are proved: the genus-one point theorem and the centrality of stabilizers. Simple connectivity is still open in genus two and above. Layer 2 now has the one-handle correspondence in relation-model form, with its topology and its first-order deformation theory, plus the group-level spin lifts. The gauge-theoretic moduli `M(P,δ)`, smooth and symplectic structures, the bordism category, the Cerf comparison, the quilt categories and the field theory have not begun.

### Named results

- **The genus-one point theorem.** For a primitive `r`-th root of unity `ζ`, the relation `[A,B] = ζ·1` [has a solution in `SU(r)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.nonempty_relationModuli_genus_one), and [any two solutions are simultaneously conjugate](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.subsingleton_relationModuli_genus_one), so the torus moduli is a point.
- **Centrality of stabilizers.** In every genus, an element of `SU(r)` commuting with every entry of a solution is central ([`relationSet_stabilizer_central`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.relationSet_stabilizer_central)). As a consequence, the effective `PSU(r)` action is free.
- **The embedded handle correspondence.** The one-handle model maps into the product of the incoming and outgoing relation moduli by restriction to its two ends, and this map [is a closed embedding](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.isClosedEmbedding_handleModuliIncoming_prodMk_outgoing). In genus one the model [is `SU(r)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleModuliGenusOneHomeomorph), and so it is [simply connected](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.simplyConnectedSpace_handleModuli_genus_one).
- **Half-dimensionality of handle deformations.** At a primitive twist, the handle's deformation cohomology has dimension `(2g−1)(r²−1)`, [half the total of its two ends](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Deformation.html#TauCeti.GaugeModuli.two_mul_finrank_handleH1). It [injects into the outgoing surface's cohomology](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Deformation.html#TauCeti.GaugeModuli.handleOutgoingH1_injective), as in Wehrheim–Woodward's Lemma 3.4.4(b2). This is the linear shadow of the Lagrangian condition (TauCeti#54429).
- **The doubled spin lift.** The embedding `A ↦ diag(A, A)` of `SO(k)` lifts to `Spin(2k)` by a [unique continuous homomorphism](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/DiagonalLift/Basic.html#TauCeti.eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift). The one-block embedding `A ↦ diag(A, 1)` [has no continuous lift](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Stabilization/Obstruction.html#TauCeti.not_exists_continuous_lift_realCliffordSpecialOrthogonalBlockSum_mk_one).

### Notable definitions and infrastructure

- **The relation moduli** [`relationModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.relationModuli) is the space of solutions of `[A₁,B₁]⋯[A_g,B_g] = ζ·1` modulo conjugation. It is compact and Hausdorff, and it is the orbit space of a free, proper `PSU(r)` action. Its deformation complex has the expected [Euler formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary/Deformation.html#TauCeti.finrank_ker_quotient_range_commutatorProductCoboundary_of_isPrimitiveRoot), giving dimension `(2g−2)(r²−1)`, and the commutator product [is a submersion along the coprime relation set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Submersion.html#TauCeti.GaugeModuli.range_fderiv_matrixCommutatorProduct_mul_of_mem_relationSet). These are the ingredients of a smooth structure that has not been built yet.
- **The handle model** [`handleModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleModuli) is the roadmap's `L_g = P_g ×_conj SU(r)`, realised as an orbit space. Its [comparison of framings](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleFramingHomeomorph) is the topological form of `q*P_(g+1) ≅ p*P_g`, which is what §2.3 builds its relative-spin data on.
- **The abstract doubled spin lift** [`diagSpinLift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/DiagonalLift/Basic.html#CliffordAlgebra.diagSpinLift) works for any nondegenerate quadratic form and has an ordered direct-sum law. These are the group-level laws that §2.2 asks of `δ(E)`.

### Roadmap coverage

**Layer 1 is partial.** In §1.2 the following are proved: compactness, Hausdorffness, the sphere and positive-genus cases, orientation reversal, the central twist and its non-freeness, and the genus-one and stabilizer theorems. Simple connectivity is proved only at genus one and in rank one. Nothing has landed for §1.1 or §§1.3–1.6 at the level of `M(P,δ)`, which is not yet defined; the relation-model dimension count of §1.3 is in place.

**Layer 2 is partial.** It has the topological one-handle correspondence with its deformation cohomology (§§2.1 and 2.3), the free `PSU(r)` action, the adjoint rotation representation and the doubled spin lift. Not yet built:
- the smooth Lagrangian statement;
- two-handles and cylinders;
- the comparison with connections on three-manifolds;
- the bundles `E_g` and `B_g`;
- tangent spin lifts, orientation lines, gradings and monotonicity.

Layers 0, 3, 4 and 5 are untouched.

## The frontier

- **The handle as a Lagrangian.** The topological embedding and the dimension count are done. What remains is a smooth and symplectic structure on the relation moduli and the handle model, and then the Lagrangian condition itself. The submersion theorem is the natural starting point.
- **Simple connectivity in higher genus.** `relationModuli_simplyConnected` remains open for `g ≥ 2`. The roadmap's route goes through `M(P,δ)` and the Atiyah–Bott stratification.
- **The fixed-determinant moduli and its comparison.** §§1.1–1.2 still need `M(P,δ)` and its homeomorphism with `relationModuli` through holonomy. This needs HamiltonianReduction R5 and SmoothBundlesConnections B5.
- **Evaluation bundles and `δ(E)` on bundles.** §2.2's `E_g`, `B_g` and the stable lift `δ(E)` of an ordered double are not built. The group-level lift is ready, but the bundle version needs SpinGeometry G4.
- **The decorated bordism category.** Layer 0 has not begun; it depends on GeometricTopology's collars and gluing. Layers 3–5 sit behind it and Layer 2.
