<!--tauceti-status:v1 {"roadmap":"MorseNovikov","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"universal-abelian identification of the Klein-bottle cover and compactified cutoff trajectory spaces with orientation and gluing","state":"partial"},{"id":"Layer 3","remaining":"the Novikov differential from trajectory counts, continuation maps, the completed Morse-cellular comparison and top-degree vanishing","state":"partial"},{"id":"Layer 4","remaining":"determinant-line multiplicativity, period-order topology with deck torsion, subdivision invariance of torsion, Novikov inequalities for a one-form","state":"partial"},{"id":"Layer 5","remaining":"return-map index on transverse sections and finiteness of closed orbits below each cutoff for a general closed one-form","state":"partial"},{"id":"Layer 6","remaining":"the dynamical invariant, bifurcations and cutoff limits; cellular cone torsion of the mapping torus; circle and surgery calculations","state":"partial"},{"id":"Layer 7","remaining":"Euler chains, determinant volumes and the refined equality","state":"partial"}],"readme_sha":"f503721d690663dad224a031c38439195f55018dcad66c1dcb991b59fd6ee4b5","roadmap":"MorseNovikov","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MorseNovikov

This file documents the status of the MorseNovikov roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the period-controlled completion, is done. Both classical theorems stated in Suggested.lean, Poincaré–Hopf and the Lefschetz fixed-point formula, are proved in the tree. The torsion and zeta algebra is nearly complete. Nothing built from trajectories of a closed one-form exists yet. The Novikov complex of a form, the dynamical invariant, Euler structures and the main equality have not begun.

### Named results

- **The Poincaré–Hopf theorem** — on a compact boundaryless manifold, orientable or not, the indices of a C¹ vector field with nondegenerate zeros sum to the alternating sum of the Betti numbers over any division ring in the manifold's universe, rational ones included ([`finsum_zeroSign_eq_sum_range_bettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/PoincareHopf.html#TauCeti.finsum_zeroSign_eq_sum_range_bettiNumber)).
- **The Lefschetz fixed-point formula** — for a self-map of a compact manifold whose fixed points are all nondegenerate, the sum of the signs sgn det(1−df_x) is the Lefschetz number, over every field ([`intCast_finsum_sign_det_id_sub_fixedPointDerivative_eq_lefschetzNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FixedPointIndex/Lefschetz.html#TauCeti.intCast_finsum_sign_det_id_sub_fixedPointDerivative_eq_lefschetzNumber)). Earlier reports listed it as missing.
- **The mapping-torus zeta function is the Lefschetz zeta function** — for a perturbation all of whose iterates are nondegenerate, the orbit zeta function of the suspension, pushed forward along the time period, is exp(Σ L(fⁿ)tⁿ/n). For a degree-one surface map this is det(1−tP)/(1−t)² ([`mapRingHom_orbitZeta_eq_ofPowerSeries_lefschetzZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/MappingTorus/ClosedOrbit/FixedPointIndex.html#TauCeti.SmoothMappingTorus.mapRingHom_orbitZeta_eq_ofPowerSeries_lefschetzZeta)).
- **Milnor's multiplicativity theorem** — for a short exact sequence of based complexes with homology bases, the middle torsion is the product of the outer torsions and the torsion of the long exact homology sequence ([`reidemeisterTorsionWithHomology_eq_mul_of_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/HomologySequence.html#HomologicalComplex.reidemeisterTorsionWithHomology_eq_mul_of_shortExact)).
- **The product formula and integrality of the orbit zeta function** — when the signs of the iterates form a geometric sequence, the zeta function is an Euler product over primitive orbits, so its coefficients are integers ([`orbitZeta_eq_mapRingHom_eulerProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/OrbitZeta/Basic.html#TauCeti.NovikovSeries.orbitZeta_eq_mapRingHom_eulerProduct)).

### Notable definitions and infrastructure

- **Cellular torsion of a cover.** [`cellularTorsionClass`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/ReidemeisterTorsion.html#TauCeti.cellularTorsionClass) is the torsion of the cellular chains over the group ring, taken modulo signs and deck monomials and independent of the chosen lifts. This is τcell, the right-hand side of the main equality.
- **Componentwise torsion and its ambiguity.** [`componentwiseReidemeisterTorsion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Componentwise/Basic.html#HomologicalComplex.componentwiseReidemeisterTorsion) is computed one field component at a time and vanishes exactly on the non-acyclic components. [`TorsionClass`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Ambiguity.html#TauCeti.TorsionClass) is its target modulo signs and deck monomials.
- **The period-kernel cover.** For every real class, including one with dense periods, a component of the space of local primitives covers the manifold, and [its deck group is the group of periods](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/PrimitiveSpace.html#TauCeti.PrimitiveSpace.componentDeckEquiv).

### Roadmap coverage

Layer 1 is done. Layers 2 to 7 are all partial.

- **Layer 2** has Morse one-forms, periods, the period-kernel cover, trajectory energy and length bounds, the Klein bottle's ℤ × ℤ/2 cover, and [prescribed metric duals](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/OneForm/PrescribedDual.html#TauCeti.IsSmoothForm.exists_contMDiffRiemannianMetric_metricDual_eq). It lacks the universal-abelian identification of the Klein-bottle cover and the cutoff trajectory spaces.
- **Layer 3** has the based equivariant cellular complex and an [algebraic Novikov complex](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/NovikovComplex.html#TauCeti.NovikovModule.novikovComplex). It lacks the differential built from trajectory counts, continuation, the completed cellular comparison and top-degree vanishing.
- **Layer 4** has scalar, componentwise and cellular torsion, and their change-of-basis, mapping-cone and Milnor formulas. It lacks determinant-line multiplicativity, the period-order topology on components when the deck group has torsion, subdivision invariance, and the Novikov inequalities for a one-form.
- **Layer 5** has the zeta algebra, closed orbits with their multiplicities, and a continuous local fixed-point index on manifolds. For a general closed one-form it has neither the return-map index on transverse sections nor finiteness of orbits below a cutoff.
- **Layer 6** has the Lefschetz formula, the Hopf trace formula, the algebraic mapping-torus torsion, and the zeta side of the mapping-torus calculation together with its metric. It lacks the dynamical invariant, its bifurcations and cutoff limits, the based cellular cone 1−tφ# of a mapping torus, and the circle and surgery calculations.
- **Layer 7** has Poincaré–Hopf (§7.3). Euler chains, determinant volumes and the refined equality have not begun.

## The frontier

- **Torsion of the mapping torus (Layer 6)**: build the based cellular cone 1−tφ# and compute its cellular torsion class. The zeta side is done.
- **The circle calculations (Layer 6)**: with cellular torsion now defined, prove τcell = (1−t)⁻¹ for the circle and the torsions and zeta functions of its two forms.
- **Subdivision invariance (Layer 4)**: show that the cellular torsion class is unchanged by subdivision and change of triangulation.
- **The Klein bottle as universal abelian cover (Layer 2)**: identify the cover subgroup through π₁, and compare it with the smaller period-kernel cover.
- **Cutoff trajectory spaces (Layer 2)**: compactified lifted moduli with bounded drop. They depend on HeegaardFloer Lane M, and block the Novikov complex, the Novikov inequalities and orbit finiteness.
