<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's homology and homotopy computation ending in a homotopy equivalence with S3, and 1.2's orientable S2-bundle over S1","state":"partial"},{"id":"Layer 2","remaining":"compact existence adapters, localized Shi estimates, Hamilton-Ivey on an actual flow, unconditional trace Harnack and pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"global reduced-action minimizers, exponential Jacobian comparison, reduced volume and its monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"the ancient kappa-solution notion, asymptotic solitons, zero asymptotic volume ratio, the 2D ancient and 3D shrinking classifications and normalized compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the complete Ricci flow from the standard cap, and the actual cut-and-cap surgery with its comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"C1 continuity of filling area, minimizing disks and annuli (9.3-9.4), least-area sphere attainment and the branched sphere inequality","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening with its corrected estimates, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"the forward Dini width estimate for a transported class, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"the factor classification (simply connected space forms, sphere-bundle exclusion) and the assembled smooth endpoint","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"4cc673225d39b430f709f336490098fd89c8a4607b4c666beade05bdc48dbef6","roadmap":"Poincare3D","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Poincaré statements reduce to the closed simply connected case. Normalized initial metrics exist, the scalar lower bound holds on an actual flow, and width is continuous along a Ricci flow. Reduced geometry now has chart-local minimizers and a local reduced exponential chart. Flow existence, Shi estimates, pointed compactness, reduced volume, canonical neighbourhoods and surgery are absent; neither endpoint is proved.

### Named results

- **Reduction of the Poincaré statements to closed simply connected manifolds**: for `n ≥ 2`, a manifold homotopy equivalent to `Sⁿ` is homeomorphic (respectively diffeomorphic) to `Sⁿ` if and only if this holds for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le)).
- **The scalar curvature lower bound along Ricci flow**: on a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates along an actual flow ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).
- **Continuity of width along Ricci flow**: on a convex time domain with a uniform quadratic Ricci bound, the filling width of a free homotopy class is continuous in time ([`continuousOn_classFillingWidth`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Continuity.html#TauCeti.IsRicciFlowOn.continuousOn_classFillingWidth)).
- **Area decay of minimal spheres along Ricci flow**: at an interior time, a smooth minimal immersed two-sphere has area derivative at most `-4π - (ρ/2)A`. This is 9.5's inequality for unbranched spheres ([`exists_hasDerivAt_immersionVolume_le_of_homeomorph_sphere`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Volume/MinimalSurface/Sphere.html#TauCeti.IsRicciFlowOn.exists_hasDerivAt_immersionVolume_le_of_homeomorph_sphere)).
- **Free involutive quotients of the round cylinder**: for `n ≥ 2`, the quotient of `Sⁿ × ℝ` by a fixed-point-free involutive isometry is `RPⁿ × ℝ` or `RPⁿ⁺¹` minus a point ([`nonempty_diffeomorph_prod_or_nonempty_diffeomorph_puncture`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Projectivization/SphereLineQuotient.html#TauCeti.SphereLineQuotient.nonempty_diffeomorph_prod_or_nonempty_diffeomorph_puncture)).

### Notable definitions and infrastructure

- **Normalized initial metrics.** Every closed manifold carries a metric with `|Rm| ≤ 1`, curvature operator at least `-1` and the half-Euclidean small-ball volume bound ([`exists_isNormalizedInitial`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/NormalizedInitial.html#Bundle.ContMDiffRiemannianMetric.exists_isNormalizedInitial)).
- **Square-time reduced geometry.** The [regularized reduced action](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Basic.html#TauCeti.Manifold.regularizedReducedAction) is regular at `τ = 0` and has scaling laws, coercivity and the Euler equation. It [attains its minimum](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedAction/Chart/Attainment.html#TauCeti.Manifold.exists_regularizedReducedAction_minimizer_of_isCompact) within a compact chart constraint. Its Euler branches are [parametrized locally](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Exponential/Local.html#TauCeti.Manifold.exists_reducedEulerEndpointChart) by square-root time and endpoint displacement: a local reduced exponential map.
- **Hamilton's matrix Harnack expression.** The [Harnack matrix](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Harnack/Matrix/Basic.html#CovariantDerivative.harnackMatrix) is defined, and when it is positive semidefinite its [reaction term is nonnegative](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Harnack/Matrix/Reaction.html#TauCeti.RicciFlow.Harnack.hamiltonReaction_nonneg_of_posSemidef). This is the algebraic core of a maximum-principle proof of Harnack.

### Roadmap coverage

- **Layer 1** is partial. 1.3 is done. 1.2 has the round quotients and the punctured `RP³` model. 1.1 has the noncompact half and orientability. Still missing are 1.1's computation ending in a homotopy equivalence with `S³`, and 1.2's orientable `S²`-bundle over `S¹`.
- **Layers 2 and 3** are partial. Layer 2 has:
  - the scalar bound on an actual flow
  - Hamilton–Ivey in ODE form
  - the algebraic matrix Harnack and conditional trace-Harnack consequences
  - metric tools for compactness

  Layer 3 has reduced action and distance with chart-local minimizers, Euclidean reduced volume, worldlines, surviving paths and the κ-noncollapse predicate.
- **Layer 9** is partial. 9.1 is done. 9.2 has filling area, small-loop estimates and convergence along geodesic collars. 9.5 has the variation inequality for smooth minimal spheres. 9.6 has its widths.
- **Layers 4, 6, 8, 10, 11, 13 and 15** are partial, each by pieces:
  - Layer 4: soliton rigidity, curvature decay, asymptotic cones and the cylinder quotients.
  - Layer 6: a complete standard cap and its doubled metric.
  - Layer 8: connected-sum fundamental groups and hypersurface separation.
  - Layer 10: ramps and variation formulas.
  - Layer 11: width continuity and the error-budget arithmetic.
  - Layer 13: the sphere connected-sum identity.
  - Layer 15: the 15.2 reduction.
- **Layers 5, 7, 12 and 14** have nothing yet.

## The frontier

- **Reduced-action minimizers on a complete flow (3.1)**: attainment and regularity hold inside one compact chart constraint. What remains is global existence for `τ > 0`, the Jacobian comparison for the reduced exponential map, reduced volume for actual flows and its monotonicity, and then no-local-collapsing (3.3).
- **The forward width estimate (11.1)**: continuity is proved, but the Dini inequality `D⁺W ≤ -2π - (R_min/2)W` is not. It needs Layer 10's curve-shortening existence and family deformation.
- **Filling-area continuity and variational surfaces (9.2–9.5)**: continuity in the `C¹` topology is not stated, so family maxima stay conditional. Minimizing disks and annuli, least-area spheres and the branched sphere inequality are absent.
- **Pointed compactness (2.4)**: the metric-space ingredients and injectivity-radius collision bounds are in place. Missing are the exhaustion embeddings, the step from noncollapse to an injectivity-radius bound, and Shi estimates.
- **Flow existence, Shi estimates and Hamilton–Ivey on a flow (2.1–2.3)**: the compact initial-value adapters, localized derivative estimates and a tensor maximum principle on an actual flow are absent.
