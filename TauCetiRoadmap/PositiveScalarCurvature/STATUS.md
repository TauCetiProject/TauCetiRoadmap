<!--tauceti-status:v1 {"roadmap":"PositiveScalarCurvature","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Scal(CP^d)=4d(d+1) and Scal(HP^d)=16d(d+2) on the projective carriers","state":"partial"},{"id":"Layer 2","remaining":"smooth evaluation action and dimension bound for Isom; associated bundles, connection metrics g_eps and their scalar formula; projective-plane bundles","state":"partial"},{"id":"Layer 3","remaining":"tube estimates around spheres of positive dimension, the surgery theorem, relative, naturality and family versions","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"bb3392b5ec3bba24e1cf11bbddeca1c6f5b6dabe987bfe652c95f0bc6daf7097","roadmap":"PositiveScalarCurvature","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: PositiveScalarCurvature

This file documents the status of the PositiveScalarCurvature roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the projective model computations. The isometry-group part of Layer 2 is essentially done, since the isometry group of a closed manifold is now a Lie group. Connection metrics in Layer 2 have only O'Neill's formula so far. Layer 3 has the bending machinery and the point case of the tube estimates, but not the surgery theorem. Layers 4, 5 and 6 (bordism, the α-obstruction, exotic spheres) have not begun.

### Named results

- **Isotopic metrics are concordant** — On a closed manifold, two metrics joined by a C²-continuous path of PSC metrics are concordant: [`JoinedIn.concordant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Isotopy.html#JoinedIn.concordant).
- **The Myers–Steenrod theorem** — On a closed Riemannian manifold, the compact group of distance isometries carries a smooth Euclidean atlas making it a Lie group: [`IsometryEquiv.exists_lieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/LieGroup.html#IsometryEquiv.exists_lieGroup). It rests on the smoothness half, that [distance-preserving maps into a complete manifold are smooth](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#Isometry.contMDiff).
- **O'Neill's scalar-curvature formula for totally geodesic fibres** — For a Riemannian submersion whose fibres are totally geodesic, Scal_M = Scal_N + (fibre term) − |A|²: [`scalarCurvature_eq_of_eventually_oneillT_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Submersion/Curvature/Scalar.html#TauCeti.IsRiemannianSubmersion.scalarCurvature_eq_of_eventually_oneillT_eq_zero).
- **The mean curvature of small geodesic spheres** — Near a point p, the sphere of radius d about p has mean curvature (n−1)/d + O(1). This is the point case of the tube estimates: [`exists_abs_metricTrace_hessian_dist_sub_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hessian/Distance/MeanCurvature.html#TauCeti.Manifold.exists_abs_metricTrace_hessian_dist_sub_le).
- **The Gromov–Lawson bent metric** — For every codimension q≥3, scalar lower bound R₀>0, error constant and tube radius, a bending function exists whose bent cylinder metric has PSC: [`exists_hasPositiveScalarCurvature_compTime`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Bending/Tube.html#TauCeti.exists_hasPositiveScalarCurvature_compTime). This extends the earlier flat-product case to a cylinder over a path of metrics.

### Notable definitions and infrastructure

- **The topologies on metrics.** The [chart Cᵏ topology](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.html#Bundle.ContMDiffRiemannianMetric.chartCkTopology) agrees with the section topology. That topology now comes from a finite-atlas norm under which Cᵏ sections form a [Banach space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/FiniteAtlas.html#ContMDiffSection.completeSpace_finiteAtlas), and the metrics are an [open cone](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/FiniteAtlas.html#TauCeti.Manifold.isOpen_positiveDefiniteSymmetricSections_finiteAtlas) in that space. In that topology PSC is [open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveScalarCurvature/Topology.html#Bundle.ContMDiffRiemannianMetric.isOpen_setOf_hasPositiveScalarCurvature_chartC2). All of this holds on manifolds with boundary.
- **Scalar curvature through the 2-jet.** [`scalarCurvatureOfJet`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Jet.html#TauCeti.Manifold.scalarCurvatureOfJet) underlies every continuity statement about PSC, and now also the scalar curvature of cylinders over paths of metrics used in bending.
- **No small subgroups.** A compact Hausdorff group [is a Lie group exactly when it has no small subgroups](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/CompactUnitary.html#TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup). This route through Peter–Weyl turns the isometry group's lack of small subgroups into its Lie structure.

### Roadmap coverage

- **Layer 1 is partial, with one item left.** Sym²(T*M), the Cᵏ and C∞ topologies, openness of PSC, uniform gaps, the scaling, product, union and restriction laws, the round sphere and isotopy-implies-concordance are all done. Only Scal(CPᵈ)=4d(d+1) and Scal(HPᵈ)=16d(d+2) remain.
- **Layer 2 is partial.**
  - 2.1 has the Lie structure on the isometry group. The supplied material does not establish smooth evaluation (φ,x)↦φx or the bound dim ≤ n(n+1)/2.
  - 2.2 has O'Neill's formula for totally geodesic fibres and the |A|² contraction, but not associated bundles or connection metrics.
  - 2.3 is untouched.
- **Layer 3 is partial.** The following are done:
  - The torpedo and handle metrics.
  - The bending curves and the bent metric, with an arbitrary error constant.
  - The point-case tube estimates, with a rescaled comparison at a point.
  - Connected sums along a matching neck.

  Tube estimates around spheres of positive dimension, the surgery theorem and all of 3.3 are missing.
- **Layers 4, 5 and 6 are untouched.**

## The frontier

- **The surgery theorem (3.2)** — Join the tube estimates to the bent metric and glue it to the exterior with a uniform positive margin. The point case, which gives unconditional connected sums, now has its tube estimates and may be closest.
- **Tube estimates around spheres (3.1)** — For Sᵏ with k≥1 and codimension q≥3, prove that q−1 principal curvatures of a small tube are −1/r+O(1) and the remaining k are O(1). Also prove the rescaled C² comparison with the normal sphere-bundle metric. This needs GeometricTopology's tubular neighbourhoods.
- **Finishing Myers–Steenrod (2.1)** — Prove that the evaluation action is smooth and bound the dimension by n(n+1)/2. Layer 2.2 then has its isometry structure group.
- **Connection metrics (2.2)** — Construct associated bundles P×_G F and the metrics g_ε, and derive Scal(g_ε)=Scal(g_B)+ε⁻²Scal(g_F)−ε²|A|² from the O'Neill formula now available. Then shrink a PSC fibre. This waits on SmoothBundlesConnections B1 and B3.1.
- **Projective examples (1.3)** — Scal(CPᵈ) and Scal(HPᵈ) on RiemannianGeometry R1's projective carriers. These close Layer 1, and 2.3 needs them.
