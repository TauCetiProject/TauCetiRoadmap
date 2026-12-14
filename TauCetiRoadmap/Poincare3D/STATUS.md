<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's homology and homotopy computation ending in a homotopy equivalence with S3, and 1.2's orientable S2-bundle over S1","state":"partial"},{"id":"Layer 2","remaining":"compact existence adapters, localized Shi estimates, Hamilton-Ivey on an actual flow, unconditional trace Harnack and pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"reduced-action minimizers, the reduced exponential map, reduced volume and its monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"the ancient kappa-solution notion, asymptotic solitons, zero asymptotic volume ratio, the 2D and 3D classifications and normalized compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the complete Ricci flow from the standard cap, and the actual cut-and-cap surgery with its comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"continuity of filling area in the C1 topology, hence unconditional family maxima, and the variational disks, annuli and spheres of 9.3-9.5","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening with its corrected estimates, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"width of a transported class along the flow, its forward estimate, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"the factor classification (simply connected space forms, sphere-bundle exclusion) and the assembled smooth endpoint","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"2f698121ccc93a8d13648c765dd93ca7042fa05d6c0722e0269aeab1d0e0c502","roadmap":"Poincare3D","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Poincaré statements reduce to the closed simply connected case. Normalized initial metrics exist, and the scalar lower bound holds on an actual flow. Filling area and width have most of their 9.2 and 9.6 interface, and the connected-sum topology for the endpoint has begun. Flow existence, Shi estimates, pointed compactness, reduced volume, canonical neighbourhoods and the surgery flow are absent, and neither endpoint is proved.

### Named results

- **Reduction of the Poincaré statements to closed simply connected manifolds**: for `n ≥ 2`, a manifold homotopy equivalent to `Sⁿ` is homeomorphic (respectively diffeomorphic) to `Sⁿ` if and only if this holds for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le), [`nonemptyDiffeomorphSphere_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonemptyDiffeomorphSphere_iff_of_two_le)).
- **The scalar curvature lower bound along Ricci flow**: along an actual Ricci flow on a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates from any nonnegative restart time ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).
- **Van Kampen for connected sums**: in dimension at least three, the fundamental group of a connected sum is the free product of the summands' groups ([`fundamentalGroupMulEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/FundamentalGroup.html#TauCeti.ConnectedSum.fundamentalGroupMulEquiv)), so it is simply connected exactly when every factor is.
- **Connected sum with a sphere is trivial**: `X # Sⁿ ≅ X` for every nonempty Hausdorff smooth manifold and all orientations ([`nonempty_diffeomorph_sphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/Oriented.html#TauCeti.OrientedConnectedSum.nonempty_diffeomorph_sphere)), so a finite connected sum of spheres is a sphere.
- **The injectivity radius of a Riemannian quotient**: at a geodesically complete point upstairs, the quotient's injectivity radius is the smaller of the upstairs radius and half the shortest nonidentity deck displacement ([`injectivityRadiusAt_eq_min_iInf_ofReal_dist_smul_div_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Covering/InjectivityRadius.html#IsQuotientCoveringMap.injectivityRadiusAt_eq_min_iInf_ofReal_dist_smul_div_two)).

### Notable definitions and infrastructure

- **Normalized initial metrics.** Every closed manifold carries a metric with `|Rm| ≤ 1`, curvature operator at least `-1` and the half-Euclidean small-ball volume bound ([`exists_isNormalizedInitial`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/NormalizedInitial.html#Bundle.ContMDiffRiemannianMetric.exists_isNormalizedInitial)).
- **Reduced distance.** Perelman's [reduced distance](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Distance.html#TauCeti.Manifold.reducedDistance) is the normalized infimum of square-time path actions, with curvature-comparison bounds, the short-time limit `4τℓ → d²`, and the Euclidean reduced volume [equal to one](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Euclidean/Volume.html#TauCeti.ReducedGeometry.euclideanReducedVolume_eq_one).
- **Family and class filling width.** The [class width](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Basic.html#TauCeti.classFillingWidth) is the infimum, over freely homotopic null-loop families, of the largest filling area in the family. It is what the one-variable extinction bound will consume once a class is transported along the flow.

### Roadmap coverage

- **Layer 1** is partial. 1.3 is done. 1.1 has the noncompact half and orientability, and 1.2 the round quotients. Still missing are 1.1's computation ending in a homotopy equivalence with `S³`, and 1.2's orientable `S²`-bundle over `S¹`.
- **Layer 2** is partial. It has the scalar bound on an actual flow, Hamilton–Ivey in ODE form, conditional trace-Harnack consequences, distance distortion, completeness transfer between time slices and chart-level compactness. Still missing are compact existence adapters, Shi estimates, Hamilton–Ivey on a flow, an unconditional trace Harnack inequality and pointed compactness.
- **Layer 9** is partial. It has the regular-loop comparison [`π₂(Λ₀M) ≅ π₃(M)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothApprox/FreeLoop.html#TauCeti.contractibleRegularLoopsHomotopyGroupMulEquivSucc), filling area with small-loop estimates and the short-loop criterion. Missing are `C¹` continuity of filling area and the variational theory of 9.3–9.5.
- **Layers 3, 4, 6, 8, 10, 11, 13 and 15** are partial, each by pieces:
  - Layer 3: reduced action and distance, the κ-noncollapse predicate, product spacetime, and Lipschitz weak calculus.
  - Layer 4: shrinking-soliton nonnegativity and properness, the surface-soliton sphere theorem, curvature decay under zero asymptotic scalar curvature ratio, and a Busemann exhaustion with convexity assumed.
  - Layer 6: the standard cap's metric, completeness, curvature bounds, truncation and neck profile.
  - Layer 8: connected-sum fundamental groups and hypersurface separation.
  - Layer 10: ramps and curve-shortening variation formulas.
  - Layer 11: extinction arithmetic and the weighted error-budget selection.
  - Layer 13: the sphere connected-sum identity.
  - Layer 15: the 15.2 reduction.
- **Layers 5, 7, 12 and 14** have nothing yet.

## The frontier

- **Filling-area continuity (9.2, 9.6)**: collar convergence is proved, but not `C¹` continuity, which would make family maxima unconditional.
- **Pointed compactness (2.4)**: the chart-level pieces exist. Missing are the exhaustion embeddings, the noncollapse-to-injectivity deduction, and the derivative hypotheses, which need 2.2's localized Shi estimates.
- **Hamilton–Ivey on a flow and flow existence (2.1, 2.3)**: the ODE form needs a tensor maximum principle on an actual compact flow, and the compact initial-value adapters are absent.
- **Reduced volume and noncollapse (3.1, 3.3)**: minimizers, the reduced exponential map and the monotonicity of reduced volume, followed by no-local-collapsing. The κ-noncollapse predicate and its rescaling laws already exist.
- **The topology of 1.1 and 8.1**: the computation `π₃ ≅ ℤ` and the homotopy equivalence with `S³` for closed simply connected three-manifolds, and transport of a nonzero class through surgery ancestry.
