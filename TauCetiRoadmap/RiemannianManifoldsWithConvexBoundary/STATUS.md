<!--tauceti-status:v1 {"roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"collar extension and double, extension of metrics, realisation theorem (3.3–3.5)","state":"partial"},{"id":"Layer 4","remaining":"second-order contact and tangent geodesics (4.2); normal exponential, boundary normal coordinates (4.3–4.4); enlargements (4.6)","state":"partial"},{"id":"Layer 5","remaining":"sphere-bundle strata (5.1); τ = 0 on tangent vectors, flow identities, non-trapping (5.2); regularity of τ, criteria, scattering (5.4–5.6)","state":"partial"},{"id":"Layer 6","remaining":"exit times, non-trapping and scattering for the examples, including non-trapping of small geodesic balls (6.4)","state":"partial"}],"readme_sha":"34ea06523dfc9aaa54332673cc956b37f0f6e3133ee63fce4d5c471daaf26284","roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RiemannianManifoldsWithConvexBoundary

This file documents the status of the RiemannianManifoldsWithConvexBoundary roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the boundary as a hypersurface) and Layer 2 (convexity) are done. Layer 3 is done except for the collar extension, the double and the realisation theorem. Layer 4 lacks second-order contact, the normal exponential, boundary normal coordinates and enlargements. Layer 5 now has the exit time and its first properties, plus the fold normal form, but nothing of 5.1 or 5.4–5.6. The examples (Layer 6) have all their curvature statements and small geodesic balls, but no exit times or non-trapping.

### Named results

- **The Hessian characterisation of strict convexity**: take any boundary defining function `ρ` near `q`. The boundary is strictly convex at `q` exactly when `Hess ρ` is negative definite on `T_q∂M`, so the notion does not depend on `ρ` ([`isStrictlyConvexAt_iff_forall_hessian_neg`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Hessian.html#TauCeti.IsBoundaryDefiningFunctionOn.isStrictlyConvexAt_iff_forall_hessian_neg)).
- **Stability of strict convexity under families of metrics**: a compact boundary that is strictly convex for `g_{p₀}` stays strictly convex for every nearby metric of the family ([`eventually_isStrictlyConvexBoundary_family`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Family.html#TauCeti.eventually_isStrictlyConvexBoundary_family)).
- **Existence of convexity functions**: near a point where the boundary of `{ρ ≥ 0}` is strictly convex, there is a local function whose level sets are strictly concave from the superlevel sets. This is Uhlmann–Vasy's construction ([`exists_convexityFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/ConvexityFunction.html#TauCeti.exists_convexityFunction)).
- **The realisation formula for the exit time**: on a regular sublevel `D = {f ≤ a}`, `τ(p, v)` is the supremum of the `T` for which the ambient geodesic from `(p, v)` exists on `[0, T]` and stays in `D` ([`exitTime_scalarRegularSublevel_eq_iSup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Geodesic/ExitTime.html#TauCeti.exitTime_scalarRegularSublevel_eq_iSup)).
- **Small closed geodesic balls**: every point is the centre of a normal ball whose smaller closed balls are compact regular domains with strictly convex boundary. For a compact set of centres, one radius works for all of them ([`exists_isNormalDomain_ball_compactSpace_isStrictlyConvexBoundary_geodesicBallSublevel`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Examples/GeodesicBall.html#TauCeti.exists_isNormalDomain_ball_compactSpace_isStrictlyConvexBoundary_geodesicBallSublevel)).

### Notable definitions and infrastructure

- [`IsStrictlyConvexAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Basic.html#TauCeti.IsStrictlyConvexAt) has companion predicates for convexity and strict concavity. All of them are isometry-invariant and are read off the principal curvatures.
- [`scalarRegularSublevelMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Basic.html#TauCeti.scalarRegularSublevelMetric) makes `{f ≤ a}` a Riemannian manifold with boundary that does not depend on the defining function. This lets ambient Hessians, distances and geodesics be used inside any regular domain.
- The [exit time](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/ExitTime.html#TauCeti.Manifold.exitTime) is defined intrinsically on `TM`. It is homogeneous, isometry-invariant and zero on outward vectors, and it is positive at interior points and on inward vectors of a regular sublevel.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is partial. Sections 3.1, 3.2 and 3.6 are done. The collar extension and the double, the extension of metrics and the realisation theorem (3.3–3.5) are untouched.
- **Layer 4** is partial:
  - 4.1 is proved for regular sublevels, where [geodesics are the ambient geodesics that stay inside](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Geodesic/Basic.html#TauCeti.isGeodesicCurveOn_subtypeVal_comp_scalarRegularSublevel_iff).
  - 4.5 has convexity functions and the uniform Hessian bound. Whether the statement about the sets `O_c` is in remains unclear.
  - 4.2, 4.3, 4.4 and 4.6 are untouched.
- **Layer 5** is partial:
  - 5.2 has the definition, the realisation formula, homogeneity, positivity and the vanishing on outward vectors. It lacks `τ = 0` on tangent vectors at a strictly convex boundary, the flow identities on compact `M`, the trapped closed case and `IsNonTrapping`.
  - 5.3 has both calculus lemmas: the fold normal form, and Whitney's theorem on even functions with parameters ([`ContDiff.exists_contDiff_apply_sq_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ContDiff/Even/Smooth.html#ContDiff.exists_contDiff_apply_sq_eq)).
  - 5.1 and 5.4–5.6 are untouched.
- **Layer 6** is partial:
  - The curvature statements are done for balls, exteriors, half-spaces, the cylinder, spherical caps, hyperbolic balls and the conformal ball.
  - Small geodesic balls (6.4) are done except for non-trapping.
  - Exit times, non-trapping and scattering are missing for every example.

## The frontier

- **Tangent geodesics leave a strictly convex boundary** (4.2): prove `(ρ ∘ γ)'' = −|dρ| II(u, u)` along tangent geodesics, then `not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt` and `mem_interior_of_isGeodesicCurveOn`. This also gives 5.2's `τ = 0` on tangent vectors.
- **The rest of 5.2 and the sphere-bundle strata** (5.1): this needs the glancing set, the strata `∂±SM`, `∂₀SM`, the flow identities `τ(φ_t z) = τ(z) − t` on compact `M`, and the definition of non-trapping.
- **Normal exponential and boundary normal coordinates** (4.3–4.4): the tube, the Gauss lemma for hypersurfaces, the signed distance and the normalised defining function `ρ̂`. The slight enlargements of 4.6 then wait only on `ρ̂`.
- **Regularity of the exit time** (5.4): the calculus of 5.3 is in place. Its geometric inputs are 4.2 and 5.1, and the realisation of 3.5. After it, 5.5's non-trapping criteria would finish 6.4.
- **The realisation theorem** (3.3–3.5): this needs GeometricTopology's collar extension and double, and the half-space Seeley extension.
