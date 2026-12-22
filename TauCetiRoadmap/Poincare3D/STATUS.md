<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's homotopy equivalence with S3 and exclusion of two-sided projective planes; 1.2's orientable S2-bundle over S1","state":"partial"},{"id":"Layer 2","remaining":"compact existence adapters, localized Shi estimates, Hamilton-Ivey on an actual flow, unconditional trace Harnack and smooth pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"global reduced-action minimizers, exponential Jacobian comparison, reduced-volume monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"the ancient kappa-solution notion, asymptotic solitons, zero asymptotic volume ratio, the 2D ancient and 3D shrinking classifications and compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Ricci flow from the standard cap, surgery on selected necks of an actual flow with its estimates, and comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"C1 continuity of filling area, minimizing disks and annuli, least-area sphere attainment and the branched sphere inequality","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening with its corrected estimates, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"the forward Dini width estimate for a transported class, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"the assembled smooth endpoint, which waits on Layer 12's reconstruction and an actual surgery flow","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"4cc673225d39b430f709f336490098fd89c8a4607b4c666beade05bdc48dbef6","roadmap":"Poincare3D","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The topology at both ends is largely in place: the Poincaré statements reduce to the closed simply connected case, and surgery factors are classified. The analysis has initial metrics, the scalar bound on a flow, width continuity, reduced volume and the gluing for surgery. Flow existence, Shi estimates, compactness of flows, reduced-volume monotonicity, canonical neighbourhoods, actual surgery and reconstruction are absent, and neither endpoint is proved.

### Named results

- **Classification of surgery factors**: a simply connected three-manifold that is a finite connected sum of free quotients of `S³` and `S²`-bundles over the circle is diffeomorphic to `S³` ([`nonempty_diffeomorph_sphere_of_isSurgeryFactor`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Surgery/FactorClassification.html#TauCeti.IsIteratedConnectedSum.nonempty_diffeomorph_sphere_of_isSurgeryFactor)).
- **Reduction of the Poincaré statements to closed simply connected manifolds**: for `n ≥ 2`, a manifold homotopy equivalent to `Sⁿ` is homeomorphic (respectively diffeomorphic) to `Sⁿ` if and only if this holds for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le)).
- **The third homotopy group of a closed simply connected three-manifold**: such a manifold is 2-connected, and its `π₃` is infinite cyclic ([`homotopyGroupThreeManifoldAddEquiv`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/SimplyConnectedThreeManifold.html#TauCeti.homotopyGroupThreeManifoldAddEquiv)).
- **The scalar curvature lower bound along Ricci flow**: on a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates along an actual flow ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).
- **Continuity of width along Ricci flow**: with a uniform quadratic Ricci bound on a convex time domain, the filling width of a free homotopy class is continuous in time ([`continuousOn_classFillingWidth`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Continuity.html#TauCeti.IsRicciFlowOn.continuousOn_classFillingWidth)).

### Notable definitions and infrastructure

- **Square-time reduced geometry.** The [regularized reduced action](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Basic.html#TauCeti.Manifold.regularizedReducedAction) stays regular at `τ = 0` and has the scaling laws. It has chart-local minimizers and a local reduced exponential map. [Reduced volume](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Volume/Basic.html#TauCeti.Manifold.reducedVolume) is defined, equals one for static Euclidean space, and is bounded in terms of reduced distance.
- **Cap attachment.** Gluing closed balls to a manifold along its boundary spheres [gives a smooth manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/CapAttachment.html#TauCeti.CapAttachment.isManifold). A [surgery neck metric](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Surgery/NeckMetric.html#Bundle.ContMDiffRiemannianMetric.surgeryNeckMetric) interpolates the old neck and the cap, and the collapse onto the cap is distance-nonincreasing. This is the carrier for 6.2's surgery.
- **Normalized initial metrics.** Every closed manifold carries a metric with `|Rm| ≤ 1`, curvature operator at least `-1` and the half-Euclidean small-ball volume bound ([`exists_isNormalizedInitial`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/NormalizedInitial.html#Bundle.ContMDiffRiemannianMetric.exists_isNormalizedInitial)).

### Roadmap coverage

- **Layer 1** is partial. 1.3 is done. 1.1 has orientability, the noncompact half, vanishing codimension-one homology, `H₃ ≅ ℤ`, `π₂ = 0` and `π₃ ≅ ℤ`. It lacks the homotopy equivalence with `S³` and the exclusion of two-sided projective planes. 1.2 has the round quotients, with orientability of odd-sphere quotients, and the punctured `RP³` model, but not the orientable `S²`-bundle over `S¹`.
- **Layer 13** is partial. The factor classification and the sphere connected-sum identity are proved. The assembled smooth endpoint waits on Layer 12 and on an actual surgery flow.
- **Layers 2, 3, 4, 6, 8, 9, 10, 11 and 15** are partial, by pieces:
  - Layer 2: the scalar bound on a flow; Hamilton–Ivey in ODE form; algebraic matrix Harnack; Bishop and Günther volume bounds; marked compactness of balls.
  - Layer 3: reduced action, distance and volume, worldlines and the noncollapse predicate.
  - Layer 4: soliton rigidity, cylinder quotients, noncollapse of model flows.
  - Layer 6: the standard cap, cap attachment and the neck metric.
  - Layer 8: connected-sum fundamental groups and hypersurface separation.
  - Layer 9: filling area, least sphere area and minimal-sphere area decay.
  - Layer 10: ramps and energy variation formulas.
  - Layer 11: width continuity and the error-budget arithmetic.
  - Layer 15: the 15.2 reduction.
- **Layers 5, 7, 12 and 14** have nothing yet.

## The frontier

- **A homotopy equivalence with `S³` (1.1)**: the homology and homotopy groups are computed, and [Whitehead's theorem](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv) is in the library. What remains is a map realizing the generator of `π₃` and the step to a homotopy equivalence.
- **Reduced-volume monotonicity and no-local-collapsing (3.1, 3.3)**: reduced volume exists, but global minimizers for `τ > 0`, the Jacobian comparison for the reduced exponential map and monotonicity do not.
- **Actual metric surgery (6.1–6.2)**: the gluing and blended metric exist. Missing are the Ricci flow from the standard cap, surgery on selected necks of a flow with its quantitative estimates, and the comparison maps on surviving regions.
- **The forward width estimate (11.1)**: the Dini inequality `D⁺W ≤ -2π - (R_min/2)W` is not proved. It needs Layer 10's curve-shortening existence and family deformation.
- **Flow existence and compactness of flows (2.1–2.4)**: the compact initial-value adapters, Shi estimates, Hamilton–Ivey on an actual flow, and the passage from metric ball convergence to smooth pointed convergence of flows are absent.
