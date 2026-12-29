<!--tauceti-status:v1 {"roadmap":"SymplecticGeometry","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"c015579023636ce56caff392be469f90cc385cb26dbb373158f6825ca9ddc37a","roadmap":"SymplecticGeometry/ContactGeometry","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"equivariant Morse exact sequences and rational perfection for fixed components with odd cohomology (localization and fixed-locus Betti bound done)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the orbifold principal torus bundle over locally free chambers and its rational Chern class comparison (polynomial volumes done for manifold quotients)","state":"partial"},{"id":"Layer 5","remaining":"Lerman–Tolman uniqueness of toric orbifolds with a given labeled polytope (isomorphisms and their invariants defined)","state":"partial"}],"readme_sha":"6a8dfa48f2098652b796122d4d00272e18080ac35363b7644577dd54a0e07b23","roadmap":"SymplecticGeometry/ConvexityToric","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"ae440b5bd2d9145a5e0993be5107ae521559636e02255aa36ee89324a6fb7286","roadmap":"SymplecticGeometry/CotangentLagrangian","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"R1","state":"done"},{"id":"R1a","state":"done"},{"id":"R2","state":"done"},{"id":"R2a","state":"done"},{"id":"R3","state":"done"},{"id":"R4","state":"done"},{"id":"R5","remaining":"compare the Kuranishi model's zero-level stabilizer quotient with the local gauge quotient, stratum by stratum","state":"partial"}],"readme_sha":"84de5bd133c1902b13688ef53be4f417a2303ec23d3e7b59ab5797c5d0b83404","roadmap":"SymplecticGeometry/HamiltonianReduction","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"784a610dcaea5f6d3feb56269f45b7e45830c0b95c83d3efb47d4bb65a8e6b71","roadmap":"SymplecticGeometry/IntegrableSystems","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SymplecticGeometry

This file documents the status of the SymplecticGeometry roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three sub-roadmaps are complete: contact geometry, cotangent and Lagrangian geometry, and integrable systems (including Poincaré–Birkhoff). Hamiltonian reduction lacks only one gauge-theory step: comparing the symplectic Kuranishi model with the local gauge quotient. The toric and convexity lane still lacks three things: rational equivariant perfection for general fixed components, the orbifold torus bundle in Duistermaat–Heckman theory, and Lerman–Tolman uniqueness.

### Named results

- **Kirwan's convexity theorem**: let a compact connected group act on a compact connected symplectic manifold. Then the moment image in the closed Weyl chamber is a rational polytope, and its fibres are connected ([`exists_finset_setOf_mem_closedChamber_apply_mem_range_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/Kirwan/Rational.html#TauCeti.IsRootPlaneDecomposition.exists_finset_setOf_mem_closedChamber_apply_mem_range_eq)).
- **The Poincaré–Birkhoff theorem**: an area-preserving diffeomorphism of the closed annulus that moves its boundary circles in opposite directions has two distinct fixed points ([`exists_ne_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Annulus/FixedPoints.html#TauCeti.IsPoincareBirkhoffLift.exists_ne_fixedPoints)).
- **The compactly supported flux theorem**: on a connected σ-compact symplectic manifold, compact or not, Symp_(c,0)/Ham_c ≃ H¹_c/Γ is an isomorphism of topological groups ([`quotientCompactHamiltonianGroupContinuousMulEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Flux/CompactSupport/Topology.html#TauCeti.quotientCompactHamiltonianGroupContinuousMulEquiv)).
- **Delzant uniqueness**: two compact connected symplectic toric manifolds with the same moment image are equivariantly symplectomorphic, compatibly with their moment maps ([`exists_diffeomorph_of_range_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/LocalUniqueness/Delzant.html#TauCeti.SmoothTwoForm.HamiltonianTorusData.exists_diffeomorph_of_range_eq)).
- **The Sobolev flat moduli homeomorphism**: over a compact connected base, the moduli space of weakly flat H^s connections is homeomorphic, through holonomy, to the locus of π₁-representations whose flat bundle is the given one. It is also homeomorphic to the smooth flat moduli space ([`sobolevFlatModuliHolonomyHomeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative/Sobolev/FlatModuli/Homeomorph.html#TauCeti.AssociatedBundle.sobolevFlatModuliHolonomyHomeomorph), [`flatModuliHomeomorphSobolevFlatModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative/Sobolev/FlatModuli/Homeomorph.html#TauCeti.AssociatedBundle.flatModuliHomeomorphSobolevFlatModuli)).

### Notable definitions and infrastructure

- **[The symplectic Kuranishi model](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/AtiyahBott/Kuranishi.html#TauCeti.AssociatedBundle.atiyahBottForm_adHarmonicOneFormsEquiv)** sits at a connection with central curvature and rests on the nonlinear Coulomb slice. On it the Atiyah–Bott form restricts to the cup-product pairing on H¹, and the residual curvature is [an equivariant moment map for the stabilizer](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/AtiyahBott/StabilizerMoment.html#TauCeti.PrincipalBundle.hasDerivAt_stabilizerMoment_add_smul). On the regular semisimple locus it is [an unobstructed chart](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/AtiyahBott/LocalModel.html#TauCeti.AssociatedBundle.exists_openPartialHomeomorph_preimage_harmonicOneForms_of_adDerivedCohomologyZero_eq_bot).
- **[Toric orbifold presentations](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ToricOrbifold/Basic.html#TauCeti.SmoothTwoForm.IsToricOrbifoldPresentation)** present a toric orbifold by a group action on a manifold, and now have [isomorphisms](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ToricOrbifold/Isomorphism.html#TauCeti.SmoothTwoForm.IsToricOrbifoldIso) that preserve the moment image and isotropy orders. Two Lerman–Tolman results are proved for them. [Every labeled polytope is realised](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Delzant/Quotient/ToricOrbifold.html#TauCeti.Toric.IsRationalSimple.isToricOrbifoldPresentation_delzantLevel), and every compact toric orbifold [has a rational simple polytope as its moment image](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/Convexity/Orbifold/Polytope.html#TauCeti.SmoothTwoForm.IsMomentMap.existsUnique_isRationalSimple_facetPolyhedron_eq_range_isomorphismClasses).
- **[Level trivializations](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/DuistermaatHeckman/Chamber/Trivialization.html#TauCeti.SmoothTwoForm.IsMomentMap.exists_isLevelTrivialization_of_contractibleSpace)** of a moment map over a contractible chamber identify all the levels at once. They carry the Duistermaat–Heckman variation of reduced classes, and with it the theorem that [reduced volumes are polynomial](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/DuistermaatHeckman/ReducedVolume.html#TauCeti.SmoothTwoForm.IsMomentMap.exists_totalDegree_le_liouvilleMeasure_real_univ_eq_eval) over star-shaped sets of regular values.

### Roadmap coverage

- **Done:**
  - ContactGeometry 1–6, CotangentLagrangian 1–4 and IntegrableSystems 1–5.
  - ConvexityToric 1 and 3.
  - HamiltonianReduction R1, R1a, R2, R2a, R3 and R4.
- **HamiltonianReduction R5 is partial.** It now has these pieces:
  - the Sobolev–smooth homeomorphism of flat quotients and the holonomy homeomorphism;
  - the symplectic Kuranishi model and the regular semisimple local model;
  - the framed regular locus as a manifold;
  - the U(1), SO(3) (w₂ ≠ 0) and O(2) tests.

  What it lacks is the comparison between the model's zero-level stabilizer quotient and the local gauge quotient, stratum by stratum.
- **ConvexityToric 2, 4 and 5 are partial.**
  - Layer 2 has localization, Leray–Hirsch and perfection when the critical pieces have even cohomology, and a bound on the Betti numbers of the fixed locus. It lacks the equivariant Morse exact sequences and perfection in general.
  - Layer 4 has the Duistermaat–Heckman density as an orbifold volume, the variation of reduced classes through Chern classes, and polynomial reduced volumes, all on manifold quotients. It lacks the orbifold principal torus bundle.
  - Layer 5 has Delzant uniqueness and Lerman–Tolman existence, together with the moment image theorem. It lacks uniqueness for toric orbifolds.

## The frontier

- **Lerman–Tolman uniqueness.** Isomorphisms of toric orbifolds and their invariants are defined. What remains is to show that two compact toric orbifolds with the same labeled polytope are isomorphic.
- **The local gauge quotient.** The Kuranishi thickening has its symplectic form and its stabilizer moment map. What remains is to identify the model's zero-level quotient by the stabilizer with a neighbourhood in the gauge quotient, preserving stabilizer types and the descended forms on every orbit-type stratum.
- **The orbifold principal torus bundle.** The Duistermaat–Heckman variation and polynomial volumes are proved for manifold quotients. What remains is the level orbibundle over locally free chambers, with the variation written through its rational Chern class.
- **Rational equivariant perfection.** Localization by nonzero weights, the Leray–Hirsch theorem for even cohomology and the fixed-locus Betti bound are in place. What remains is the equivariant Morse exact sequences with their Euler classes, and perfection when the fixed components have odd cohomology.
