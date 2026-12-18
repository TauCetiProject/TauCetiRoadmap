<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's homology and homotopy computation ending in a homotopy equivalence with S3, and 1.2's orientable S2-bundle over S1","state":"partial"},{"id":"Layer 2","remaining":"compact existence adapters, localized Shi estimates, Hamilton-Ivey on an actual flow, unconditional trace Harnack and pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"existence of reduced-action minimizers, the reduced exponential map, reduced volume and its monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"the ancient kappa-solution notion, asymptotic solitons, zero asymptotic volume ratio, the 2D ancient and 3D shrinking classifications and normalized compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the complete Ricci flow from the standard cap, and the actual cut-and-cap surgery with its comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"continuity of filling area in the C1 topology, hence unconditional family maxima, and the variational disks, annuli and spheres of 9.3-9.5","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening with its corrected estimates, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"the forward Dini width estimate for a transported class, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"the factor classification (simply connected space forms, sphere-bundle exclusion) and the assembled smooth endpoint","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"a5be4c99786cb566f210e2c72607a80f22912804ffad5d0a4de3886676feee8c","roadmap":"Poincare3D","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Poincaré statements reduce to the closed simply connected case. Normalized initial metrics exist, and the scalar lower bound holds on an actual flow. Width is continuous along a Ricci flow, and Perelman's reduced action has scaling, coercivity and its Euler equation. Flow existence, Shi estimates, pointed compactness, reduced volume, canonical neighbourhoods and surgery are absent, and neither endpoint is proved.

### Named results

- **Reduction of the Poincaré statements to closed simply connected manifolds**: for `n ≥ 2`, a manifold homotopy equivalent to `Sⁿ` is homeomorphic (respectively diffeomorphic) to `Sⁿ` if and only if this holds for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le)).
- **The scalar curvature lower bound along Ricci flow**: on a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates along an actual flow ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).
- **Continuity of width along Ricci flow**: on a convex time domain with a uniform quadratic Ricci bound, the filling width of a free homotopy class is continuous in time ([`continuousOn_classFillingWidth`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Continuity.html#TauCeti.IsRicciFlowOn.continuousOn_classFillingWidth)).
- **Compactness of bounded-action paths**: with a lower scalar bound and a reference-metric comparison, paths of bounded square-time reduced action are Hölder-½ and have a uniformly convergent subsequence ([`exists_tendstoUniformlyOn_subseq_of_regularizedReducedAction_le`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Coercivity.html#TauCeti.Manifold.exists_tendstoUniformlyOn_subseq_of_regularizedReducedAction_le)).
- **Van Kampen for connected sums**: in dimension at least three, the fundamental group of a connected sum is the free product of the summands' groups ([`fundamentalGroupMulEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/FundamentalGroup.html#TauCeti.ConnectedSum.fundamentalGroupMulEquiv)).

### Notable definitions and infrastructure

- **Normalized initial metrics.** Every closed manifold carries a metric with `|Rm| ≤ 1`, curvature operator at least `-1` and the half-Euclidean small-ball volume bound ([`exists_isNormalizedInitial`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/NormalizedInitial.html#Bundle.ContMDiffRiemannianMetric.exists_isNormalizedInitial)).
- **Square-time reduced geometry.** The [regularized reduced action](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Basic.html#TauCeti.Manifold.regularizedReducedAction) is regular at `τ = 0`. Under regularity hypotheses, its `C²` minimizers satisfy the [reduced Euler equation](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Stationarity.html#TauCeti.Manifold.regularizedReducedEulerCovector_eq_zero_of_minimizing), and [reduced distance](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Distance.html#TauCeti.Manifold.reducedDistance) is invariant under parabolic rescaling.
- **Family and class filling width.** The [class width](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Basic.html#TauCeti.classFillingWidth) is the infimum, over freely homotopic null-loop families, of the largest filling area in the family. Extinction will be measured by it.

### Roadmap coverage

- **Layer 1** is partial. 1.3 is done. 1.1 has the noncompact half and orientability, and 1.2 has the round quotients. Still missing are 1.1's computation ending in a homotopy equivalence with `S³`, and 1.2's orientable `S²`-bundle over `S¹`.
- **Layer 2** is partial. It has the scalar bound on a flow, Hamilton–Ivey in ODE form, conditional trace-Harnack consequences and metric tools for compactness. Missing are flow existence adapters, Shi estimates, Hamilton–Ivey on a flow, an unconditional trace Harnack inequality and pointed compactness.
- **Layer 3** is partial. It has:
  - reduced action and distance with scaling laws, coercivity and the Euler equation of minimizers
  - [worldlines](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock.worldline), maximal product domains and surviving backward paths in product spacetime
  - the [κ-noncollapse predicate](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Noncollapsing/Basic.html#TauCeti.Manifold.IsKappaNoncollapsedOn)

  Missing are minimizer existence, the reduced exponential map, reduced volume and its monotonicity, worldline gauges and no-local-collapsing.
- **Layer 9** is partial. 9.1's comparison `π₂(Λ₀M) ≅ π₃(M)` is done. 9.2 has filling area and its small-loop estimates. 9.6 has its widths and the short-family bound. Missing are `C¹` continuity of filling area and the variational theory of 9.3–9.5.
- **Layers 4, 6, 8, 10, 11, 13 and 15** are partial, each by pieces:
  - Layer 4: shrinking-soliton nonnegativity, compact surface-soliton rigidity, curvature decay at zero asymptotic scalar curvature ratio, and asymptotic cones with a source-volume comparison.
  - Layer 6: the standard cap's metric, curvature bounds, truncation and neck profile.
  - Layer 8: connected-sum fundamental groups and hypersurface separation.
  - Layer 10: ramps and curve-shortening variation formulas.
  - Layer 11: width continuity and the error-budget arithmetic.
  - Layer 13: the sphere connected-sum identity.
  - Layer 15: the 15.2 reduction.
- **Layers 5, 7, 12 and 14** have nothing yet.

## The frontier

- **Reduced-action minimizers (3.1)**: compactness, chart regularity and the Euler equation are in place, but minimizers are not shown to exist. The reduced exponential map, reduced volume, monotonicity and then no-local-collapsing (3.3) follow.
- **The forward width estimate (11.1)**: continuity is proved, but the Dini inequality `D⁺W ≤ -2π - (R_min/2)W` is not. It needs Layer 10's curve-shortening existence and family deformation.
- **Filling-area continuity (9.2)**: `C¹` continuity is not proved; it would make family maxima unconditional.
- **Pointed compactness (2.4)**: the metric-space ingredients are in place. Missing are the exhaustion embeddings, the step from noncollapse to an injectivity-radius bound, and the derivative bounds from 2.2's Shi estimates.
- **Hamilton–Ivey on a flow and flow existence (2.1, 2.3)**: the ODE form exists, but needs a tensor maximum principle on an actual compact flow, and the compact initial-value adapters are absent.
