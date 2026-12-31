<!--tauceti-status:v1 {"roadmap":"SymplecticGeometry","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"c015579023636ce56caff392be469f90cc385cb26dbb373158f6825ca9ddc37a","roadmap":"SymplecticGeometry/ContactGeometry","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"equivariant Morse exact sequences and rational perfection for fixed components with odd cohomology (localization and fixed-locus Betti bound done)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the orbifold principal torus bundle over locally free chambers and its rational Chern class (variation on slice presentations done)","state":"partial"},{"id":"Layer 5","remaining":"glue local uniqueness into Lerman–Tolman uniqueness: every compact toric orbifold is isomorphic to the model of its labeled polytope","state":"partial"}],"readme_sha":"6a8dfa48f2098652b796122d4d00272e18080ac35363b7644577dd54a0e07b23","roadmap":"SymplecticGeometry/ConvexityToric","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"ae440b5bd2d9145a5e0993be5107ae521559636e02255aa36ee89324a6fb7286","roadmap":"SymplecticGeometry/CotangentLagrangian","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"R1","state":"done"},{"id":"R1a","state":"done"},{"id":"R2","state":"done"},{"id":"R2a","state":"done"},{"id":"R3","state":"done"},{"id":"R4","state":"done"},{"id":"R5","remaining":"compare the Kuranishi model's zero-level stabilizer quotient with the local gauge quotient, stratum by stratum","state":"partial"}],"readme_sha":"84de5bd133c1902b13688ef53be4f417a2303ec23d3e7b59ab5797c5d0b83404","roadmap":"SymplecticGeometry/HamiltonianReduction","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"784a610dcaea5f6d3feb56269f45b7e45830c0b95c83d3efb47d4bb65a8e6b71","roadmap":"SymplecticGeometry/IntegrableSystems","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SymplecticGeometry

This file documents the status of the SymplecticGeometry roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three sub-roadmaps are complete: contact geometry, cotangent and Lagrangian geometry, and integrable systems, which includes Poincaré–Birkhoff. Hamiltonian reduction lacks one gauge-theory step: comparing the symplectic Kuranishi model with the local gauge quotient. The convexity and toric lane still lacks three things: rational equivariant perfection for general fixed components, the orbifold torus bundle in Duistermaat–Heckman theory, and the global gluing step of Lerman–Tolman uniqueness.

### Named results

- **Kirwan's convexity theorem**: let a compact connected group act on a compact connected symplectic manifold. Then the moment image in the closed Weyl chamber is a rational polytope, and its fibres are connected ([`exists_finset_setOf_mem_closedChamber_apply_mem_range_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/Kirwan/Rational.html#TauCeti.IsRootPlaneDecomposition.exists_finset_setOf_mem_closedChamber_apply_mem_range_eq)).
- **The Poincaré–Birkhoff theorem**: an area-preserving diffeomorphism of the closed annulus that moves its boundary circles in opposite directions has two distinct fixed points ([`exists_ne_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Annulus/FixedPoints.html#TauCeti.IsPoincareBirkhoffLift.exists_ne_fixedPoints)).
- **The compactly supported flux theorem**: on a connected σ-compact symplectic manifold, compact or not, Symp_(c,0)/Ham_c ≃ H¹_c/Γ is an isomorphism of topological groups ([`quotientCompactHamiltonianGroupContinuousMulEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Flux/CompactSupport/Topology.html#TauCeti.quotientCompactHamiltonianGroupContinuousMulEquiv)).
- **Delzant uniqueness**: two compact connected symplectic toric manifolds with the same moment image are equivariantly symplectomorphic, compatibly with their moment maps ([`exists_diffeomorph_of_range_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/LocalUniqueness/Delzant.html#TauCeti.SmoothTwoForm.HamiltonianTorusData.exists_diffeomorph_of_range_eq)).
- **The moduli space of good representations is a manifold**: let a closed surface group map into a compact connected Lie group, and call a representation good when its centralizer is the centre. The good representations up to conjugation form a smooth manifold of dimension (2g − 2) dim 𝔤 + 2 dim 𝔷, whose tangent spaces are H¹ ([`isManifold_homGoodModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RepresentationSpace/GoodLocus/Quotient.html#TauCeti.Lie.isManifold_homGoodModuli)).

### Notable definitions and infrastructure

- **[The symplectic Kuranishi model](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/AtiyahBott/Kuranishi.html#TauCeti.AssociatedBundle.atiyahBottForm_adHarmonicOneFormsEquiv)** sits at a connection with central curvature. On it the Atiyah–Bott form restricts to the cup-product pairing on H¹, and the residual curvature is a moment map for the stabilizer. The chart can now be taken on [a stabilizer-invariant neighbourhood](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative/Sobolev/Kuranishi/Equivariant.html#TauCeti.AssociatedBundle.exists_openPartialHomeomorph_forall_sobolevGaugeTransform_mem_source). The homeomorphism between the Sobolev and smooth flat moduli spaces now [respects stabilizer-type strata](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative/Sobolev/FlatModuli/Stabilizer.html#TauCeti.AssociatedBundle.flatModuliStratumHomeomorphSobolevFlatModuliStratum).
- **[Toric orbifold presentations](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ToricOrbifold/Basic.html#TauCeti.SmoothTwoForm.IsToricOrbifoldPresentation)** present a toric orbifold by a group action on a manifold. Every labeled polytope is realised by one. The model orbifolds [are classified by their labeled polytopes](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Delzant/Quotient/Isomorphism.html#TauCeti.Toric.IsRationalSimple.exists_isToricOrbifoldIso_delzantLevel_iff). Any presentation is [locally unique](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ToricOrbifold/LocalUniqueness.html#TauCeti.SmoothTwoForm.IsToricOrbifoldPresentation.exists_partialDiffeomorph_apply_eq), and its orbit space [is its moment polytope](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ToricOrbifold/Fiber.html#TauCeti.SmoothTwoForm.IsToricOrbifoldPresentation.orbitRelQuotientHomeomorph).
- **[Level trivializations](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/DuistermaatHeckman/Chamber/Trivialization.html#TauCeti.SmoothTwoForm.IsMomentMap.exists_isLevelTrivialization_of_contractibleSpace)** of a moment map over a contractible chamber carry the Duistermaat–Heckman variation of reduced classes. They give polynomial reduced volumes for manifold quotients. They now also give the variation [on orbifold presentations of locally free reduced spaces](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/DuistermaatHeckman/Orbifold/Transport.html#TauCeti.SmoothTwoForm.IsMomentMap.sliceGaussManinTransport_mk_mpullback).

### Roadmap coverage

- **Done:**
  - ContactGeometry 1–6, CotangentLagrangian 1–4 and IntegrableSystems 1–5.
  - ConvexityToric 1 and 3.
  - HamiltonianReduction R1, R1a, R2, R2a, R3 and R4.
- **HamiltonianReduction R5 is partial.** It has these pieces:
  - the Sobolev–smooth and holonomy homeomorphisms, framed and stratum by stratum;
  - the symplectic Kuranishi model on invariant neighbourhoods;
  - the good and regular loci as manifolds;
  - the U(1), SO(3) (w₂ ≠ 0) and O(2) tests.

  It lacks the comparison between the model's zero-level stabilizer quotient and the local gauge quotient.
- **ConvexityToric 2, 4 and 5 are partial.**
  - Layer 2 lacks the equivariant Morse exact sequences and perfection when the fixed components have odd cohomology.
  - Layer 4 lacks the orbifold principal torus bundle and its rational Chern class.
  - Layer 5 lacks the global step of Lerman–Tolman uniqueness.

## The frontier

- **Lerman–Tolman uniqueness.** The ingredients are in place: local uniqueness, fibres equal to orbits, the orbit space equal to the polytope, and isotropy as a function on the polytope. The models are also classified by their labels. What remains is to glue the local isomorphisms. That would show that every compact toric orbifold is isomorphic to the model of its labeled polytope.
- **The local gauge quotient.** The Kuranishi chart is now stabilizer-invariant, and stabilizer types are matched with centralizers of holonomy. What remains is to identify the model's zero-level quotient by the stabilizer with a neighbourhood in the gauge quotient, preserving stabilizer types and the descended forms on every orbit-type stratum.
- **The orbifold principal torus bundle.** The Duistermaat–Heckman variation holds on slice presentations, written through first Chern classes and detected by integrals over a Borel model. What remains is the level orbibundle over locally free chambers, with the variation stated through its rational Chern class.
- **Rational equivariant perfection.** Localization, Leray–Hirsch for even cohomology and the fixed-locus Betti bound are in place. What remains is the equivariant Morse exact sequences with their Euler classes, and perfection when the fixed components have odd cohomology.
