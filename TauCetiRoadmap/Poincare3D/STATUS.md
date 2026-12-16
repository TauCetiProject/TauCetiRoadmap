<!--tauceti-status:v1 {"roadmap":"Poincare3D","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1's homology and homotopy computation ending in a homotopy equivalence with S3, and 1.2's orientable S2-bundle over S1","state":"partial"},{"id":"Layer 2","remaining":"compact existence adapters, localized Shi estimates, Hamilton-Ivey on an actual flow, unconditional trace Harnack and pointed compactness","state":"partial"},{"id":"Layer 3","remaining":"reduced-action minimizers, the reduced exponential map, reduced volume and its monotonicity, worldline gauges and no-local-collapsing","state":"partial"},{"id":"Layer 4","remaining":"the ancient kappa-solution notion, asymptotic solitons, zero asymptotic volume ratio, the 2D ancient and 3D shrinking classifications and normalized compactness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the complete Ricci flow from the standard cap, and the actual cut-and-cap surgery with its comparison maps","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"component ancestry through surgery events and transport of a fixed nonzero homotopy class","state":"partial"},{"id":"Layer 9","remaining":"continuity of filling area in the C1 topology, hence unconditional family maxima, and the variational disks, annuli and spheres of 9.3-9.5","state":"partial"},{"id":"Layer 10","remaining":"existence of curve shortening with its corrected estimates, annular area growth along ramp flows, and family deformation","state":"partial"},{"id":"Layer 11","remaining":"the forward Dini width estimate for a transported class, event jump bounds and the finite-extinction theorem","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"the factor classification (simply connected space forms, sphere-bundle exclusion) and the assembled smooth endpoint","state":"partial"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the 15.1 topological endpoint and the dimension-three homotopy-equivalence theorems, which wait on 13.1 and 14.1","state":"partial"}],"readme_sha":"2f698121ccc93a8d13648c765dd93ca7042fa05d6c0722e0269aeab1d0e0c502","roadmap":"Poincare3D","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: Poincare3D

This file documents the status of the Poincare3D roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Poincaré statements reduce to the closed simply connected case. Normalized initial metrics exist, and the scalar lower bound holds on an actual flow. Filling area and width have most of their 9.2 and 9.6 interface, and width is continuous along a Ricci flow with bounded Ricci curvature. Flow existence, Shi estimates, pointed compactness, reduced volume, canonical neighbourhoods and the surgery flow are absent, and neither endpoint is proved.

### Named results

- **Reduction of the Poincaré statements to closed simply connected manifolds**: for `n ≥ 2`, a manifold homotopy equivalent to `Sⁿ` is homeomorphic (respectively diffeomorphic) to `Sⁿ` if and only if this holds for compact simply connected manifolds ([`nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PoincareConjecture.html#ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere_of_homotopyEquiv_iff_of_two_le)).
- **The scalar curvature lower bound along Ricci flow**: on a closed three-manifold, the normalized bound `R ≥ -6/(1+4t)` propagates along an actual flow from any nonnegative restart time ([`neg_six_div_one_add_four_mul_le_scalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Comparison.html#TauCeti.IsRicciFlowOn.neg_six_div_one_add_four_mul_le_scalarCurvature)).
- **Continuity of width along Ricci flow**: on a convex time domain with a uniform quadratic Ricci bound, the filling width of a free homotopy class is continuous in time ([`continuousOn_classFillingWidth`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Continuity.html#TauCeti.IsRicciFlowOn.continuousOn_classFillingWidth)).
- **Rigidity of compact shrinking surfaces**: a compact connected gradient shrinking soliton surface has constant positive sectional curvature equal to its shrinking rate ([`hasSectionalCurvatureAt_of_compact_surface_soliton`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Soliton/Surface/Rigidity.html#TauCeti.Manifold.hasSectionalCurvatureAt_of_compact_surface_soliton)).
- **Van Kampen for connected sums**: in dimension at least three, the fundamental group of a connected sum is the free product of the summands' groups ([`fundamentalGroupMulEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/FundamentalGroup.html#TauCeti.ConnectedSum.fundamentalGroupMulEquiv)).

### Notable definitions and infrastructure

- **Normalized initial metrics.** Every closed manifold carries a metric with `|Rm| ≤ 1`, curvature operator at least `-1` and the half-Euclidean small-ball volume bound ([`exists_isNormalizedInitial`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/NormalizedInitial.html#Bundle.ContMDiffRiemannianMetric.exists_isNormalizedInitial)).
- **Reduced distance.** Perelman's [reduced distance](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Distance.html#TauCeti.Manifold.reducedDistance) comes with curvature-comparison bounds and the short-time limit `4τℓ → d²`. The Euclidean reduced volume is [one](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/ReducedGeometry/Euclidean/Volume.html#TauCeti.ReducedGeometry.euclideanReducedVolume_eq_one).
- **Family and class filling width.** The [class width](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Width/Filling/Basic.html#TauCeti.classFillingWidth) is the infimum, over freely homotopic null-loop families, of the largest filling area in the family. It is the quantity the one-variable extinction comparison will consume.

### Roadmap coverage

- **Layer 1** is partial. 1.3 is done. 1.1 has the noncompact half and orientability, and 1.2 has the round quotients. Still missing are 1.1's computation ending in a homotopy equivalence with `S³`, and 1.2's orientable `S²`-bundle over `S¹`.
- **Layer 2** is partial. Present:
  - the scalar bound on an actual flow
  - Hamilton–Ivey in ODE form, with its blow-up consequence for logarithmically pinched families
  - conditional trace-Harnack consequences, distance distortion and completeness transfer
  - chart-level and metric-space tools for compactness

  Missing are flow existence adapters, Shi estimates, Hamilton–Ivey on a flow, an unconditional trace Harnack inequality and pointed compactness itself.
- **Layer 9** is partial. 9.1's comparison `π₂(Λ₀M) ≅ π₃(M)` is done. 9.2 has filling area and its small-loop estimates. 9.6 has its widths, the short-loop criterion and the uniform short-family bound. Missing are `C¹` continuity of filling area and the variational theory of 9.3–9.5.
- **Layers 3, 4, 6, 8, 10, 11, 13 and 15** are partial, each by pieces:
  - Layer 3: reduced action and distance, the κ-noncollapse predicate and product spacetime.
  - Layer 4: shrinking-soliton nonnegativity, compact surface-soliton rigidity, curvature decay at zero asymptotic scalar curvature ratio, a Busemann exhaustion and geodesic asymptotic cones.
  - Layer 6: the standard cap's metric, curvature bounds, truncation and neck profile.
  - Layer 8: connected-sum fundamental groups and hypersurface separation.
  - Layer 10: ramps and curve-shortening variation formulas.
  - Layer 11: width continuity on smooth epochs, extinction arithmetic and the weighted error-budget selection.
  - Layer 13: the [sphere connected-sum identity](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConnectedSum/Oriented.html#TauCeti.OrientedConnectedSum.nonempty_diffeomorph_sphere).
  - Layer 15: the 15.2 reduction.
- **Layers 5, 7, 12 and 14** have nothing yet.

## The frontier

- **The forward width estimate (11.1)**: continuity is proved. The Dini inequality `D⁺W ≤ -2π - (R_min/2)W` is not, and it needs Layer 10's curve-shortening existence and family deformation.
- **Filling-area continuity (9.2)**: collar convergence is proved, but `C¹` continuity is not. It would make family maxima unconditional.
- **Pointed compactness (2.4)**: Gromov precompactness, inductive limits, isometric atlases and the geodesic-collision lemma are in place. Missing are the exhaustion embeddings, the noncollapse-to-injectivity deduction and the derivative hypotheses from 2.2's Shi estimates.
- **Hamilton–Ivey on a flow and flow existence (2.1, 2.3)**: the ODE form and its blow-up consequence exist, but they need a tensor maximum principle on an actual compact flow. The compact initial-value adapters are absent.
- **Reduced volume and noncollapse (3.1, 3.3)**: minimizers, the reduced exponential map and monotonicity of reduced volume, then no-local-collapsing.
