<!--tauceti-status:v1 {"roadmap":"PositiveScalarCurvature","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Scal(CP^d)=4d(d+1) and Scal(HP^d)=16d(d+2) on the projective carriers","state":"partial"},{"id":"Layer 2","remaining":"smooth evaluation action and dimension bound for Isom; connection metrics g_eps and their scalar formula; projective-plane bundles","state":"partial"},{"id":"Layer 3","remaining":"tube estimates around spheres of positive dimension, the surgery theorem, relative, naturality and family versions","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"9a990edcd25a526fb039110070d5a65fd06090b00ae8550f4a97f42dac30f5bb","roadmap":"PositiveScalarCurvature","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: PositiveScalarCurvature

This file documents the status of the PositiveScalarCurvature roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the projective model computations. Layer 2 has a Lie structure on the isometry group, smooth associated bundles and O'Neill's formula, but no connection metrics yet. Layer 3 has the bending machinery and the point-case tube estimates, but not the surgery theorem. Layers 4, 5 and 6 (bordism, the α-obstruction and exotic spheres) have not begun.

### Named results

- **Isotopic metrics are concordant** — On a closed manifold, two metrics joined by a C²-continuous path of PSC metrics are concordant: [`JoinedIn.concordant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Isotopy.html#JoinedIn.concordant).
- **The Myers–Steenrod theorem** — On a closed Riemannian manifold, the compact group of distance isometries carries a smooth Euclidean atlas making it a Lie group: [`IsometryEquiv.exists_lieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/LieGroup.html#IsometryEquiv.exists_lieGroup). It rests on the smoothness half, that [distance-preserving maps into a complete manifold are smooth](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#Isometry.contMDiff).
- **O'Neill's scalar-curvature formula for totally geodesic fibres** — For a Riemannian submersion with totally geodesic fibres, Scal_M = Scal_N + (fibre term) − |A|²: [`scalarCurvature_eq_of_eventually_oneillT_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Submersion/Curvature/Scalar.html#TauCeti.IsRiemannianSubmersion.scalarCurvature_eq_of_eventually_oneillT_eq_zero).
- **The mean curvature of small geodesic spheres** — Near a point p, the sphere of radius d about p has mean curvature (n−1)/d + O(1). This is the point case of the tube estimates: [`exists_abs_metricTrace_hessian_dist_sub_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hessian/Distance/MeanCurvature.html#TauCeti.Manifold.exists_abs_metricTrace_hessian_dist_sub_le).
- **The Gromov–Lawson bent metric** — For every codimension q≥3, scalar lower bound R₀>0, error constant and tube radius, there is a bending function whose bent cylinder metric over a path of metrics has PSC: [`exists_hasPositiveScalarCurvature_compTime`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Bending/Tube.html#TauCeti.exists_hasPositiveScalarCurvature_compTime).

### Notable definitions and infrastructure

- **The topologies on metrics.** The [chart Cᵏ topology](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.html#Bundle.ContMDiffRiemannianMetric.chartCkTopology) agrees with the section topology, which comes from a finite-atlas norm under which Cᵏ sections form a [Banach space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/FiniteAtlas.html#ContMDiffSection.completeSpace_finiteAtlas). In that topology PSC is [open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Topology.html#Bundle.ContMDiffRiemannianMetric.isOpen_setOf_hasPositiveScalarCurvature_chartC2), and this is what the isotopy and family arguments run on.
- **Scalar curvature through the 2-jet.** [`scalarCurvatureOfJet`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Jet.html#TauCeti.Manifold.scalarCurvatureOfJet) underlies every continuity statement about PSC and the scalar curvature of the bent cylinders.
- **Smooth associated bundles.** The bundle P ×_G F of a smooth principal bundle and a smooth action [is a smooth fibre bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Associated/Basic.html#TauCeti.AssociatedBundle.contMDiffFiberBundle). This is the carrier on which 2.2's connection metrics are to be built.

### Roadmap coverage

- **Layer 1 is partial, with one item left.** Sym²(T*M), the Cᵏ and C∞ topologies, openness of PSC, uniform gaps, the scaling, product, union and restriction laws, the round sphere and isotopy-implies-concordance are all done. Only Scal(CPᵈ)=4d(d+1) and Scal(HPᵈ)=16d(d+2) remain. The index has Fubini–Study algebraic curvature tensors but no scalar-curvature statement on the projective manifolds.
- **Layer 2 is partial.** 2.1 has the Lie structure on the isometry group, but the index shows neither joint smoothness of evaluation (φ,x)↦φx nor the bound dim ≤ n(n+1)/2. 2.2 has smooth associated bundles, O'Neill's formula and the |A|² contraction, but not the connection metric g_ε, its scalar formula or the small-ε positivity. 2.3 is untouched.
- **Layer 3 is partial.** The torpedo and handle metrics, the bending curves, the bent metric with an arbitrary error constant, the point-case tube estimates and connected sums along a matching neck are done. Tube estimates around spheres of positive dimension, the surgery theorem and all of 3.3 are missing.
- **Layers 4, 5 and 6 are untouched.** For Layer 5, the Lichnerowicz formula and its [vanishing theorem for harmonic spinors under PSC](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.IsMetricCompatible.eq_zero_of_diracOperator_eq_zero_of_scalarCurvature_pos) are in the tree. α(M)=0 for a closed Spin PSC manifold is not.

## The frontier

- **The surgery theorem (3.2)** — Join the tube estimates to the bent metric and glue it to the exterior with a uniform positive margin. The point case, which would give unconditional connected sums, already has its tube estimates and is probably the closest.
- **Tube estimates around spheres (3.1)** — For Sᵏ with k≥1 and codimension q≥3, show that q−1 principal curvatures of a small tube are −1/r+O(1) and the other k are O(1). Then prove the rescaled C² comparison with the normal sphere-bundle metric. The index has normal sphere bundles of a tubular neighbourhood, but no curvature estimates for them.
- **Connection metrics (2.2)** — Smooth associated bundles are now available. What remains is the horizontal distribution from a principal connection, the metrics g_ε, the formula Scal(g_ε)=Scal(g_B)+ε⁻²Scal(g_F)−ε²|A|² from O'Neill's formula, and the choice of a small ε.
- **Finishing Myers–Steenrod (2.1)** — Prove that the evaluation action is smooth and bound the dimension by n(n+1)/2. This gives 2.2 its isometry structure group.
- **Projective examples (1.3)** — Compute Scal(CPᵈ) and Scal(HPᵈ) on the projective carriers of RiemannianGeometry R1. These close Layer 1, and 2.3 needs them.
