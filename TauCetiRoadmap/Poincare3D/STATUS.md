<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's exclusion of two-sided projective planes; 1.2's orientable S2-bundle over S1 with its projection and fundamental group","state":"partial"},{"id":"Layer 2","remaining":"compact existence theorem, localized Shi estimates, Hamilton-Ivey and the Harnack inequality on an actual flow, injectivity from noncollapse and smooth pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"global reduced-action minimizers, the reduced Jacobian comparison, reduced-volume monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"asymptotic solitons, harmonicity of Busemann functions, zero asymptotic volume ratio, the noncompact 3D models, the 2D classification and pointed compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Ricci flow from the standard cap, surgery on selected necks of an actual flow with its estimates, and comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events of an actual flow and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"C1 continuity of filling area, minimizing disks and attained annuli, least-area sphere attainment and the branched sphere inequality","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening to feed the total-curvature bound, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"the forward Dini width estimate for a transported class, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","remaining":"the finite event history, ancestry indices and reverse induction to an iterated connected sum for an actual surgery flow","state":"partial"},{"id":"Layer 13","remaining":"the assembled smooth endpoint, which waits on Layer 12's reconstruction and an actual surgery flow","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"4cc673225d39b430f709f336490098fd89c8a4607b4c666beade05bdc48dbef6","roadmap":"Poincare3D","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the topology at both ends is done. The Poincaré statements reduce to the closed simply connected case, and such a manifold is homotopy equivalent to `S³`. Surgery factors are classified, and a single surgery cut can be reversed by a connected sum. The analysis has pieces of most layers, but several are missing: flow existence, Shi estimates, compactness of flows, reduced-volume monotonicity, canonical neighbourhoods, actual surgery and reconstruction from a finite history. Neither endpoint is proved.

### Named results

- **The homotopy type of the three-sphere.** A Hausdorff smooth three-manifold without boundary is homotopy equivalent to `S³` exactly when it is compact and simply connected ([`nonempty_homotopyEquiv_sphere_three_iff`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/HomotopySphere.html#TauCeti.nonempty_homotopyEquiv_sphere_three_iff)).
- **Classification of surgery factors.** A simply connected three-manifold that is a finite connected sum of free quotients of `S³` and of `S²`-bundles over the circle is diffeomorphic to `S³` ([`nonempty_diffeomorph_sphere_of_isSurgeryFactor`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Surgery/FactorClassification.html#TauCeti.IsIteratedConnectedSum.nonempty_diffeomorph_sphere_of_isSurgeryFactor)).
- **Reduction of the Poincaré statements to closed simply connected manifolds.** For `n ≥ 2`, the homotopy-equivalence forms of the topological and smooth statements hold exactly when they hold for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le)).
- **Rigidity of compact positively Ricci-curved solitons in dimension three.** A compact three-dimensional gradient Ricci soliton with positive Ricci curvature has locally constant potential and constant sectional curvature ([`isLocallyConstant_and_hasConstantSectionalCurvature_of_ricciTensor_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Soliton/CompactRigidity.html#TauCeti.Manifold.SatisfiesGradientRicciSolitonEquation.isLocallyConstant_and_hasConstantSectionalCurvature_of_ricciTensor_pos)).
- **The scalar curvature lower bound along Ricci flow.** On a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates along an actual flow ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).

### Notable definitions and infrastructure

- **Ancient κ-solutions.** The [notion](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/AncientKappa/Basic.html#TauCeti.IsAncientKappaSolution) is a connected, boundaryless ancient flow with noncollapse constant `κ`. It is stable under parabolic rescaling and restriction. The round shrinking sphere and compact positive Einstein flows with nonnegative curvature operator are examples.
- **Square-time reduced geometry.** The [regularized reduced action](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Basic.html#TauCeti.Manifold.regularizedReducedAction) stays regular at `τ = 0`. It has chart-local minimizers, a local reduced exponential map with a continuous Jacobian, and the Hamilton–Jacobi equation at lower contacts. Reduced volume splits over products. Its backward limit is computed for shrinking Einstein metrics, the round cylinder and [spherical quotients](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Volume/Einstein/SphereQuotient.html#TauCeti.tendsto_reducedVolume_einsteinFlow_sphereRoundQuotientMetric_atTop).
- **Cap attachment and its reversal.** Gluing closed balls along boundary spheres [gives a smooth manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/CapAttachment.html#TauCeti.CapAttachment.isManifold). Capping both sides of a separating cut and taking their connected sum [recovers the original manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/CapAttachment.html#TauCeti.ConnectedSum.diffeomorphOfSingleCapAttachments) (Morgan–Tian, Proposition 15.3).

### Roadmap coverage

- **Layer 1** is partial.
  - 1.3 is done.
  - 1.1 is done except the exclusion of two-sided projective planes in orientable three-manifolds.
  - 1.2 lacks the orientable `S²`-bundle over `S¹` with its projection and fundamental group.
- **Layers 12 and 13** are partial.
  - Layer 12 has the single-cut connected-sum reversal, but no finite event history or reverse induction.
  - Layer 13 has the factor classification. Its assembled endpoint waits on Layer 12 and an actual surgery flow.
- **Layers 2, 3, 4, 6, 8, 9, 10, 11 and 15** are partial.
  - Layer 2 has the scalar bound on a flow, Hamilton–Ivey in ODE form, the Harnack matrix algebra and Bishop–Gromov. It also has exponential pullback bounds with uniform subsequential limits, and smooth structure on chart-distance limits.
  - Layer 3 has reduced action, distance, volume and the noncollapse predicate.
  - Layer 4 has ancient κ-solutions, compact soliton rigidity, conditional splitting and the asymptotic volume ratio.
  - Layer 6 has the cap, its attachment and the neck metric.
  - Layer 8 has connected-sum fundamental groups and single-cap component bookkeeping.
  - Layers 9–11 have disk and annular filling area, width, ramps, a total-curvature bound for given curves and width continuity.
  - Layer 15 has the 15.2 reduction.
- **Layers 5, 7 and 14** are untouched.

## The frontier

- **Injectivity radius from noncollapse and pointed compactness (2.4).** The exponential pullback metrics now converge along subsequences under curvature bounds, and limits of chart distances carry smooth metrics. The injectivity-radius estimate and Hamilton compactness for complete pointed flows remain.
- **The Cheeger–Gromoll splitting (4.2).** Splitting along a smooth harmonic Busemann function is proved. What remains is to show that the Busemann function of a line is smooth and harmonic.
- **Three-dimensional shrinking models (4.2).** The compact positive-Ricci case is done. The cylinder and its quotients, asymptotic solitons, and zero asymptotic volume ratio for noncompact κ-solutions remain.
- **Reduced-volume monotonicity and no-local-collapsing (3.1, 3.3).** Global minimizers for `τ > 0`, the Jacobian comparison and monotonicity itself are not proved.
- **The projective-plane exclusion (1.1).** It remains to show that an orientable three-manifold contains no embedded two-sided projective plane.
