<!--tauceti-status:v1 {"roadmap":"MorseNovikov","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"cover subgroup of the Klein-bottle cover is exactly ⟨b²⟩ (universal abelian, deck group ≅ H₁); compactified cutoff trajectory spaces with orientation and gluing","state":"partial"},{"id":"Layer 3","remaining":"the Novikov differential from trajectory counts, continuation maps, the completed Morse-cellular comparison and top-degree vanishing","state":"partial"},{"id":"Layer 4","remaining":"determinant-line multiplicativity, period-order topology with deck torsion, subdivision invariance of torsion, Novikov inequalities for a one-form","state":"partial"},{"id":"Layer 5","remaining":"return-map index on transverse sections and finiteness of closed orbits below each cutoff for a general closed one-form","state":"partial"},{"id":"Layer 6","remaining":"the dynamical invariant, bifurcations and cutoff limits; cellular cone torsion of the mapping torus; Novikov and zeta sides of the circle calculations; surgery","state":"partial"},{"id":"Layer 7","remaining":"Euler chains, determinant volumes and the refined equality","state":"partial"}],"readme_sha":"cb70edafb80b53cfc78277a0703d4c2317f6dc6225ff930e7abf221c53ec2bc4","roadmap":"MorseNovikov","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: MorseNovikov

This file documents the status of the MorseNovikov roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the period-controlled completion, is done. Both classical theorems in Suggested.lean, Poincaré–Hopf and Lefschetz, are proved. The torsion and zeta algebra is nearly complete. Nothing built from the trajectories of a closed one-form exists yet, so the Novikov complex of a form, the dynamical invariant, Euler structures and the main equality have not begun.

### Named results

- **The Poincaré–Hopf theorem**: on a compact boundaryless manifold, orientable or not, the indices of a C¹ vector field with nondegenerate zeros sum to the alternating sum of the Betti numbers. ([`finsum_zeroSign_eq_sum_range_bettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/PoincareHopf.html#TauCeti.finsum_zeroSign_eq_sum_range_bettiNumber)).
- **The Lefschetz fixed-point formula**: for a self-map of a compact manifold whose fixed points are all nondegenerate, the signs sgn det(1−df_x) sum to the Lefschetz number ([`intCast_finsum_sign_det_id_sub_fixedPointDerivative_eq_lefschetzNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FixedPointIndex/Lefschetz.html#TauCeti.intCast_finsum_sign_det_id_sub_fixedPointDerivative_eq_lefschetzNumber)).
- **The mapping-torus zeta function is the Lefschetz zeta function**: when every iterate of the monodromy is nondegenerate, the orbit zeta function of the suspension, pushed forward along the time period, is exp(Σ L(fⁿ)tⁿ/n) ([`mapRingHom_orbitZeta_eq_ofPowerSeries_lefschetzZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/MappingTorus/ClosedOrbit/FixedPointIndex.html#TauCeti.SmoothMappingTorus.mapRingHom_orbitZeta_eq_ofPowerSeries_lefschetzZeta)).
- **Milnor's multiplicativity theorem**: in a short exact sequence of based complexes, the middle torsion is the product of the outer ones and the torsion of the homology sequence ([`reidemeisterTorsionWithHomology_eq_mul_of_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/HomologySequence.html#HomologicalComplex.reidemeisterTorsionWithHomology_eq_mul_of_shortExact)).
- **The cellular torsion of the circle**: for the cover ℝ → ℝ/Pℤ with nonzero period, the cellular torsion class is (1 − t)⁻¹ along any map to a field, where t is the deck translation ([`cellularTorsionClass_addCircle_eq_inv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/ReidemeisterTorsion/Circle.html#TauCeti.cellularTorsionClass_addCircle_eq_inv)).

### Notable definitions and infrastructure

- **Cellular torsion of a cover.** [`cellularTorsionClass`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/ReidemeisterTorsion.html#TauCeti.cellularTorsionClass) is the torsion of the cellular chains over the group ring. Modulo signs and deck monomials it does not depend on the lifts; it is τcell, the right side of the main equality.
- **Componentwise torsion and its ambiguity.** [`componentwiseReidemeisterTorsion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Componentwise/Basic.html#HomologicalComplex.componentwiseReidemeisterTorsion) is computed one field component at a time and vanishes exactly on the non-acyclic ones. [`TorsionClass`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Ambiguity.html#TauCeti.TorsionClass) is its target modulo signs and deck monomials.
- **The period-kernel cover.** For every real class, even with dense periods, a component of the space of local primitives covers the manifold, and [its deck group is the group of periods](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/PrimitiveSpace.html#TauCeti.PrimitiveSpace.componentDeckEquiv). For a mapping torus [that group is ℤ](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/MappingTorus/PeriodKernelCover.html#TauCeti.SmoothMappingTorus.timeFormComponentDeckEquiv).

### Roadmap coverage

Layer 1 is done. Layers 2 to 7 are partial.

- **Layer 2** has Morse one-forms, periods, the period-kernel cover, trajectory energy bounds and prescribed metric duals. The Klein bottle's ℤ × ℤ/2 cover [covers the period-kernel cover](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/KleinBottle/PeriodKernelCover.html#TauCeti.KleinBottle.AbelianCover.isCoveringMap_toPrimitiveSpace). Missing: that its cover subgroup is exactly ⟨b²⟩, and the cutoff trajectory spaces.
- **Layer 3** has the based equivariant cellular complex and an algebraic Novikov complex, but not the trajectory-count differential, continuation, the completed cellular comparison or top-degree vanishing.
- **Layer 4** has scalar, componentwise and cellular torsion, with their change-of-basis, mapping-cone and Milnor formulas. It lacks multiplicativity stated for determinant lines (the scalar form with homology bases is proved), the period-order topology for deck groups with torsion, subdivision invariance and the Novikov inequalities.
- **Layer 5** has the zeta algebra, closed orbits and a local fixed-point index. For a general closed one-form it lacks the return-map index and finiteness of orbits below a cutoff.
- **Layer 6** has the Lefschetz and Hopf trace formulas, the algebraic mapping-torus torsion, the zeta side of the mapping-torus calculation, and τcell of the circle. The suspension field of a mapping torus is now [complete, with the suspension flow as its maximal flow](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/MappingTorus/Flow.html#TauCeti.SmoothMappingTorus.flowOf_timeVectorField). Missing: the dynamical invariant with its bifurcations and cutoff limits, the cellular cone 1−tφ# of a mapping torus, the Novikov and zeta sides of the circle, and surgery.
- **Layer 7** has Poincaré–Hopf (§7.3). Euler chains, determinant volumes and the refined equality have not begun.

## The frontier

- **Torsion of the mapping torus (Layer 6)**: build the based equivariant cellular cone 1−tφ# and compute its cellular torsion class. The algebraic cone formula is in place.
- **The Klein bottle as universal abelian cover (Layer 2)**: show that every loop that lifts to a loop of the cover lies in ⟨b²⟩, and identify the deck quotient with H₁(X;ℤ).
- **The rest of the circle calculations (Layer 6)**: show τNov = 1 and ζ = (1−t)⁻¹ for the circle without critical points. The circle with two critical points and the exact circle need the trajectory differential of Layer 3.
- **Subdivision invariance (Layer 4)**: the cellular torsion class is unchanged by subdivision and change of triangulation.
- **Cutoff trajectory spaces (Layer 2)**: build the compactified lifted moduli spaces with bounded potential drop. They depend on HeegaardFloer Lane M and block the Novikov complex, the Novikov inequalities and orbit finiteness.
