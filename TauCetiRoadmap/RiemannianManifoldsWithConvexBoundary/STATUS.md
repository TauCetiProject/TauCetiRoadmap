<!--tauceti-status:v1 {"roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"extension of functions and metrics across the boundary (3.4) and the realisation theorem (3.5)","state":"partial"},{"id":"Layer 4","remaining":"signed distance and normalised defining function (4.3); boundary normal coordinates (4.4); enlargements (4.6)","state":"partial"},{"id":"Layer 5","remaining":"sphere-bundle strata (5.1); flow identities and non-trapping (5.2); regularity of τ, criteria, scattering (5.4–5.6)","state":"partial"},{"id":"Layer 6","remaining":"exit times, non-trapping and scattering for the examples, including non-trapping of small geodesic balls (6.4)","state":"partial"}],"readme_sha":"34ea06523dfc9aaa54332673cc956b37f0f6e3133ee63fce4d5c471daaf26284","roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: RiemannianManifoldsWithConvexBoundary

This file documents the status of the RiemannianManifoldsWithConvexBoundary roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the boundary as a hypersurface) and Layer 2 (convexity) are done. Layer 3 is done except for the extension of metrics and the realisation theorem. In Layer 4, second-order contact is done and the normal tube has begun. Layer 5 has the exit time, the glancing set and the calculus of 5.3, but no sphere-bundle strata, non-trapping, regularity or scattering. The examples (Layer 6) stop before exit times.

### Named results

- **The Hessian characterisation of strict convexity** — for any boundary defining function `ρ` near `q`, the boundary is strictly convex at `q` exactly when `Hess ρ` is negative definite on `T_q∂M`, so the notion does not depend on `ρ` ([`isStrictlyConvexAt_iff_forall_hessian_neg`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Hessian.html#TauCeti.IsBoundaryDefiningFunctionOn.isStrictlyConvexAt_iff_forall_hessian_neg)).
- **Tangent geodesics leave a strictly convex boundary** — at a strictly convex boundary point, no geodesic of `M` starts in a nonzero tangent direction, so the exit time is `0` there ([`not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Geodesic.html#TauCeti.not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt)).
- **No interior tangency** — if the whole boundary is strictly convex, every nonconstant geodesic on `[a, b]` lies in the interior strictly between its endpoints ([`mem_interior_of_isGeodesicCurveOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Geodesic.html#TauCeti.mem_interior_of_isGeodesicCurveOn)).
- **Existence of convexity functions** — near a point where the boundary of `{ρ ≥ 0}` is strictly convex, there is a local function whose level sets are strictly concave from the superlevel sets (Uhlmann–Vasy, [`exists_convexityFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/ConvexityFunction.html#TauCeti.exists_convexityFunction)).
- **Small closed geodesic balls** — every point is the centre of a normal ball whose smaller closed balls are compact regular domains with strictly convex boundary, and one radius serves a compact set of centres ([`exists_isNormalDomain_ball_compactSpace_isStrictlyConvexBoundary_geodesicBallSublevel`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Examples/GeodesicBall.html#TauCeti.exists_isNormalDomain_ball_compactSpace_isStrictlyConvexBoundary_geodesicBallSublevel)).

### Notable definitions and infrastructure

- [`scalarRegularSublevelMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Basic.html#TauCeti.scalarRegularSublevelMetric) makes `{f ≤ a}` a Riemannian manifold with boundary that does not depend on the defining function. Ambient Hessians, distances and geodesics then work inside any regular domain.
- The [exit time](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/ExitTime.html#TauCeti.Manifold.exitTime) is defined intrinsically on `TM`. It is homogeneous and isometry-invariant, zero on outward and on strictly convex tangent vectors, and computed on a regular sublevel by the ambient geodesic.
- The [collar extension](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/CollarExtension.html#TauCeti.CollarExtension) is a boundaryless manifold. It and the double carry defining functions in which `M` is [diffeomorphic onto `{ρ ≥ 0}`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/DefiningFunction.html#TauCeti.BoundaryPushout.IsSeamDefiningFunction.sublevelDiffeomorph). This is the smooth half of realisation.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is partial. Sections 3.1, 3.2, 3.3 and 3.6 are done. The extension of functions and metrics across the boundary (3.4) and the realisation theorem (3.5) are untouched, with nothing in the tree index that realises them.
- **Layer 4** is partial:
  - 4.1 is proved for regular sublevels, and 4.2 is done.
  - 4.3 has the [tube of a regular level set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/TubularNeighborhood/Riemannian/NormalCollar/LevelSet.html#TauCeti.Manifold.exists_partialDiffeomorph_riemannianExpAlong_coe_regularLevel), with the sign of `f` and the Gauss lemma. It lacks the signed distance `r_Σ`, its identification with the distance, and the normalised defining function `ρ̂`.
  - 4.5 has convexity functions and the uniform Hessian bound. Whether the `O_c` statement is in is unclear.
  - 4.4 and 4.6 are untouched.
- **Layer 5** is partial:
  - 5.1 has only the [glancing set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Glancing.html#TangentBundle.IsGlancing), which is closed and preserved by diffeomorphisms.
  - 5.2 lacks the flow identities on compact `M`, the trapped closed case and `IsNonTrapping`.
  - 5.3 is done.
  - 5.4–5.6 are untouched.
- **Layer 6** is partial:
  - The curvature statements are done, and the geodesics of balls, half-planes and exteriors are identified.
  - 6.4 is done except for non-trapping.
  - Exit times, non-trapping and scattering are missing for every example.

## The frontier

- **Signed distance and the normalised defining function** (4.3): the tube and the Gauss lemma are in place. What remains is `r_Σ` with `|grad r_Σ| = 1`, `|r_Σ| = d(·, Σ)` near `Σ`, and `ρ̂`. Boundary normal coordinates (4.4) and the slight enlargements (4.6) follow from these.
- **Extension of metrics and the realisation theorem** (3.4–3.5): the defining functions on the collar extension and the double are in place. What remains is extending functions and metrics across the boundary, using the half-space Seeley extension, and then the isometric embedding.
- **Sphere-bundle strata** (5.1): `SM` as a regular domain of `SN`, the strata `∂±SM` and `∂₀SM`, `μ`, and the generator of the geodesic flow on `SM`. The rest of 5.2 then needs the flow identities `τ(φ_t z) = τ(z) − t` and the definition of non-trapping.
- **Regularity of the exit time** (5.4): 5.3's calculus and 4.2's contact are in. It waits on 5.1 and on the realisation of 3.5.
- **Exit times and non-trapping for the examples** (Layer 6): these wait on 5.2 and on 5.5's criteria, which would also finish 6.4.
