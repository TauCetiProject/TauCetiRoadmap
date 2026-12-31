<!--tauceti-status:v1 {"roadmap":"GaugeQuiltFieldTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"simple connectivity and connectedness for g ≥ 2; M(P,δ) and its holonomy comparison; the smooth two-form Ω and c₁ = 2r[Ω]; §§1.4–1.5","state":"partial"},{"id":"Layer 2","remaining":"smooth Lagrangian handle, two-handles and cylinders, comparison with connections, E_g and B_g, spin lifts on bundles, orientations, gradings","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"2ca7412c43d447b7f820b7bb5a31fee3cbbfdd966cc918774d32fd183a0c167c","roadmap":"GaugeQuiltFieldTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: GaugeQuiltFieldTheory

This file documents the status of the GaugeQuiltFieldTheory roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1's twisted `SU(r)` relation model is built. Its two group-theoretic headline theorems are proved, and the relation moduli is a smooth manifold whose tangent spaces carry Goldman's symplectic form. Two things in Layer 1 are open: simple connectivity in genus two and above, and the smooth two-form `Ω` with `c₁ = 2r[Ω]`. In Layer 2, the one-handle correspondence exists topologically and is Lagrangian at the linear level. Nothing has begun on the gauge-theoretic `M(P,δ)` beyond its `SO(3)` form in rank two, nor on the bordism category, the Cerf comparison, the quilt categories or the field theory.

### Named results

- **The genus-one point theorem** — for a primitive `r`-th root of unity `ζ`, the relation `[A,B] = ζ·1` [has a solution in `SU(r)`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.nonempty_relationModuli_genus_one), and [any two solutions are simultaneously conjugate](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.subsingleton_relationModuli_genus_one), so the torus moduli is a point.
- **Centrality of stabilizers** — in every genus, an element of `SU(r)` that commutes with every entry of a solution is central ([`relationSet_stabilizer_central`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.relationSet_stabilizer_central)), so the effective `PSU(r)` action is free.
- **Poincaré duality for surface groups and Goldman's form** — the cup product pairing on `H¹` of a closed orientable surface group [is nondegenerate](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/SurfaceGroup/CupPairing.html#Representation.nondegenerate_orientableH1Pairing) when the coefficients carry a nondegenerate invariant form. Applied to `𝔰𝔲(r)`, this makes each deformation space a [symplectic vector space](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary/GoldmanForm.html#TauCeti.SpecialUnitaryDeformation.surfaceSymplecticForm).
- **The linear Lagrangian condition for the one-handle** — at every point of every twisted relation set, the handle's deformations, restricted to the two ends, [form a Lagrangian subspace](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Lagrangian.html#TauCeti.GaugeModuli.isLagrangian_range_handleIncomingH1_prod_handleOutgoingH1) for the product of Goldman's forms with the incoming one negated.
- **The doubled spin lift** — the embedding `A ↦ diag(A, A)` of `SO(k)` lifts to `Spin(2k)` by a [unique continuous homomorphism](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/DiagonalLift/Basic.html#TauCeti.eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift), whereas `A ↦ diag(A, 1)` [has no continuous lift](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Stabilization/Obstruction.html#TauCeti.not_exists_continuous_lift_realCliffordSpecialOrthogonalBlockSum_mk_one).

### Notable definitions and infrastructure

- **The smooth relation moduli.** The space of solutions of `[A₁,B₁]⋯[A_g,B_g] = ζ·1` modulo conjugation [is a smooth manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Quotient.html#TauCeti.GaugeModuli.isManifold_relationModuli), and its quotient map is a submersion. Its tangent space at each class [is the first deformation cohomology](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/TangentSpace.html#TauCeti.GaugeModuli.relationModuliTangentEquiv).
- **The handle model** [`handleModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.handleModuli) is the roadmap's `L_g`, realised as an orbit space. Its end maps [give a closed embedding](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Handle/Basic.html#TauCeti.GaugeModuli.isClosedEmbedding_handleModuliIncoming_prodMk_outgoing) into the product of the incoming and outgoing moduli.
- **The rank-two twist orbifold.** The finite group of central twists acts smoothly on the relation moduli, and its action groupoid [is a proper étale groupoid](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Orbifold.html#TauCeti.GaugeModuli.isProperEtaleGroupoid_actionCategory_centerTwist_relationModuli). In rank two, its coarse space is the `SO(3)` holonomy model, and for `w₂ ≠ 0` the flat `SO(3)` moduli [embeds openly](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/SO3/FlatModuli.html#TauCeti.GaugeModuli.isOpenEmbedding_flatModuliToRelationModuliSO3) in that model.

### Roadmap coverage

**Layer 1 is partial.**
- §1.2 is done except for two items: simple connectivity, which is proved only in genus one and rank one, and the homeomorphism with `M(P,δ)`, which is not defined.
- §1.3 has the dimension count, free action, smooth quotient, tangent spaces and a pointwise nondegenerate Goldman form. It lacks connectedness for `g ≥ 2`, the smooth symplectic two-form `Ω` and `c₁ = 2r[Ω]`.
- §1.6 has its `SO(3)` side: the twist quotient, its orbifold structure, and flat `SO(3)` connections with `w₂ ≠ 0` (finite stabilizers, deformation dimension `6g − 6`).
- §1.1, §1.4 and §1.5 have nothing at the level of `M(P,δ)`.

**Layer 2 is partial.** It has the topological one-handle correspondence, the linear Lagrangian condition and the doubled spin lift. It still lacks the following:
- the smooth Lagrangian statement;
- two-handles and cylinders;
- the comparison with connections;
- the bundles `E_g` and `B_g`;
- tangent spin lifts, orientations, gradings and monotonicity.

**Layers 0, 3, 4 and 5 are untouched.**

## The frontier

- **The symplectic two-form on the relation moduli.** Goldman's form is nondegenerate on each tangent space. It remains to assemble it into a smooth closed two-form `Ω` satisfying `TauCeti.SmoothTwoForm.IsSymplectic`, and then to prove `c₁ = 2r[Ω]`.
- **The smooth Lagrangian handle.** The handle model needs a smooth structure making the end maps an immersion whose tangent image is the Lagrangian subspace already proved, so that it is a Lagrangian map in the sense of `IsLagrangianMap`.
- **Two-handles and cylinders.** No relation-model version of these elementary correspondences exists yet.
- **Simple connectivity and connectedness in higher genus.** `relationModuli_simplyConnected` is open for `g ≥ 2`. The roadmap's route goes through `M(P,δ)` and Atiyah–Bott.
- **The fixed-determinant moduli.** §1.1 and the comparison of §1.2 still need `M(P,δ)` and its holonomy homeomorphism with the relation moduli, which require HamiltonianReduction R5 and SmoothBundlesConnections B5. Layer 0's decorated bordisms wait on GeometricTopology's collars and gluing, and Layers 3–5 sit behind both.
