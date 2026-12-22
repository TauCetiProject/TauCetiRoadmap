<!--tauceti-status:v1 {"roadmap":"GaugeQuiltFieldTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"simple connectivity for g ≥ 2; M(P,δ) and its holonomy comparison; the smooth quotient, the two-form Ω and c₁ = 2r[Ω]; §§1.4–1.6 for M(P,δ)","state":"partial"},{"id":"Layer 2","remaining":"handle isotropy and the smooth Lagrangian statement, two-handles and cylinders, comparison with connections, E_g and B_g, spin lifts on bundles, orientations, gradings","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"2ca7412c43d447b7f820b7bb5a31fee3cbbfdd966cc918774d32fd183a0c167c","roadmap":"GaugeQuiltFieldTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GaugeQuiltFieldTheory

This file documents the status of the GaugeQuiltFieldTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1's twisted `SU(r)` relation model is built:
- the genus-one point theorem and the centrality of stabilizers are proved;
- the relation set is a smooth embedded manifold;
- each deformation space now carries Goldman's symplectic form.

Two things in Layer 1 are still open: simple connectivity in genus two and above, and any smooth or symplectic structure on the quotient. Layer 2 has the one-handle correspondence in relation-model form, with its topology and first-order deformation theory, and the group-level spin lifts. Nothing has begun on the gauge-theoretic moduli `M(P,δ)`, the bordism category, the Cerf comparison, the quilt categories or the field theory.

### Named results

- **The genus-one point theorem.** For a primitive `r`-th root of unity `ζ`, the relation `[A,B] = ζ·1` [has a solution in `SU(r)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.nonempty_relationModuli_genus_one). [Any two solutions are simultaneously conjugate](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.subsingleton_relationModuli_genus_one), so the torus moduli is a point.
- **Centrality of stabilizers.** In every genus, an element of `SU(r)` that commutes with every entry of a solution is central ([`relationSet_stabilizer_central`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.relationSet_stabilizer_central)). As a result, the effective `PSU(r)` action is free.
- **Goldman's symplectic form and Poincaré duality.** For a closed orientable surface group, the cup product pairing on `H¹` with coefficients in a representation carrying a nondegenerate invariant form [is nondegenerate](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/SurfaceGroup/CupPairing.html#Representation.nondegenerate_orientableH1Pairing). Applied to `𝔰𝔲(r)` at a point of the relation set, it gives [Goldman's form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary/GoldmanForm.html#TauCeti.SpecialUnitaryDeformation.surfaceGoldmanForm), which is alternating and [nondegenerate](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary/GoldmanForm.html#TauCeti.SpecialUnitaryDeformation.nondegenerate_surfaceGoldmanForm).
- **The one-handle correspondence.** The pair of end maps from the handle model [is a closed embedding](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.isClosedEmbedding_handleModuliIncoming_prodMk_outgoing). Its deformation cohomology is [half the total of its two ends](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Deformation.html#TauCeti.GaugeModuli.two_mul_finrank_handleH1), and it injects into the outgoing cohomology, as in Wehrheim–Woodward's Lemma 3.4.4(b2).
- **The doubled spin lift.** The embedding `A ↦ diag(A, A)` of `SO(k)` lifts to `Spin(2k)` by a [unique continuous homomorphism](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/DiagonalLift/Basic.html#TauCeti.eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift). The one-block embedding `A ↦ diag(A, 1)` [has no continuous lift](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Stabilization/Obstruction.html#TauCeti.not_exists_continuous_lift_realCliffordSpecialOrthogonalBlockSum_mk_one).

### Notable definitions and infrastructure

- **The relation moduli** [`relationModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.relationModuli) is the space of solutions of `[A₁,B₁]⋯[A_g,B_g] = ζ·1` modulo conjugation. It is compact and Hausdorff, and it is the orbit space of a free, proper `PSU(r)` action.
- **The smooth relation set.** The solution set [is a manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Manifold.html#TauCeti.GaugeModuli.isManifold_relationSet) of dimension `(2g−1)(r²−1)`, smoothly embedded in `SU(r)^{2g}`. Its tangent spaces are the first-order deformations, whose cohomology now carries Goldman's form.
- **The handle model** [`handleModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleModuli) is the roadmap's `L_g = P_g ×_conj SU(r)`, realised as an orbit space. It has the topological form of the framing comparison `q*P_(g+1) ≅ p*P_g`.

### Roadmap coverage

**Layer 1 is partial.** §1.2 is done except for two items:
- simple connectivity, which is proved only in genus one and in rank one;
- the comparison with `M(P,δ)`, which is not defined.

Toward §1.3, the relation model has the dimension count, the vanishing of stabilizers, a smooth atlas on the relation set and a pointwise nondegenerate Goldman form. It does not yet have the following:
- a smooth quotient;
- a symplectic two-form `Ω`;
- `c₁ = 2r[Ω]`.

Nothing has landed for §1.1 or for §§1.4–1.6 at the level of `M(P,δ)`.

**Layer 2 is partial.** It has the topological one-handle correspondence and its deformation cohomology, the free `PSU(r)` action and the doubled spin lift. Not yet built:
- the Lagrangian statement, linear or smooth;
- two-handles and cylinders;
- the comparison with connections;
- the bundles `E_g` and `B_g`;
- tangent spin lifts, orientations, gradings and monotonicity.

**Layers 0, 3, 4 and 5 are untouched.**

## The frontier

- **The linear Lagrangian condition for the handle.** Goldman's form exists on both ends, and the handle's deformation space is half-dimensional. What remains is to show that this space is isotropic for the form on `N_g⁻ × N_(g+1)`.
- **The smooth symplectic relation moduli.** The atlas still has to descend through the free, proper `PSU(r)` action to the quotient, which has dimension `(2g−2)(r²−1)`. Then its tangent spaces must be identified with the deformation cohomology, so that Goldman's form becomes a closed two-form `Ω`. After that comes `c₁ = 2r[Ω]`.
- **Simple connectivity in higher genus.** `relationModuli_simplyConnected` is open for `g ≥ 2`. The roadmap's route is through `M(P,δ)` and Atiyah–Bott.
- **The fixed-determinant moduli and its comparison.** §§1.1–1.2 still need `M(P,δ)` and its holonomy homeomorphism with `relationModuli`. This needs HamiltonianReduction R5 and SmoothBundlesConnections B5.
- **Evaluation bundles and the bordism category.** §2.2's `E_g` and `B_g` need SpinGeometry G4. Layer 0's decorated bordisms depend on GeometricTopology's collars and gluing. Layers 3–5 sit behind both.
