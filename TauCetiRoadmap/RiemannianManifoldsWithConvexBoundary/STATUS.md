<!--tauceti-status:v1 {"roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"confirm or prove 3.5's compact and compact connected ambient manifold; the main realisation theorem and 3.4 are done","state":"partial"},{"id":"Layer 4","remaining":"distance collar and half-tube smooth collar (4.4); 4.5's O_c statement unclear","state":"partial"},{"id":"Layer 5","remaining":"sphere-bundle strata (5.1); endpoint of exiting geodesics on compact M (5.2); regularity of τ, criteria, scattering (5.4–5.6)","state":"partial"},{"id":"Layer 6","remaining":"exit times, non-trapping and scattering for the examples, including non-trapping of small geodesic balls (6.4)","state":"partial"}],"readme_sha":"34ea06523dfc9aaa54332673cc956b37f0f6e3133ee63fce4d5c471daaf26284","roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: RiemannianManifoldsWithConvexBoundary

This file documents the status of the RiemannianManifoldsWithConvexBoundary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Layer 3 is done, including extension across the boundary and the realisation theorem, except that the compact refinements of 3.5 cannot be confirmed here. Layer 4 is done except for the distance collar of 4.4. Layer 5 has the exit time, non-trapping, the flow identities and the calculus of 5.3, but no sphere-bundle strata, regularity, criteria or scattering. The examples (Layer 6) still stop before exit times.

### Named results

- **The realisation theorem** — every Hausdorff second-countable Riemannian manifold with boundary embeds isometrically, by a smooth embedding, onto a regular domain `{ρ ≥ 0}` of a boundaryless Riemannian manifold, with `0` a regular value of `ρ` ([`exists_isSmoothEmbedding_regularDomain`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Realization.html#TauCeti.exists_isSmoothEmbedding_regularDomain)).
- **The Hessian characterisation of strict convexity** — for any boundary defining function `ρ` near `q`, the boundary is strictly convex at `q` exactly when `Hess ρ` is negative definite on `T_q∂M` ([`isStrictlyConvexAt_iff_forall_hessian_neg`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Hessian.html#TauCeti.IsBoundaryDefiningFunctionOn.isStrictlyConvexAt_iff_forall_hessian_neg)).
- **Tangent geodesics leave a strictly convex boundary** — at a strictly convex boundary point no geodesic of `M` starts in a nonzero tangent direction, so the exit time is `0` there ([`not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Geodesic.html#TauCeti.not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt)).
- **The second fundamental form in boundary normal coordinates** — the metric of a regular domain near its boundary is `dr² + h_r`, and `II = −½ ∂_r h_r` at `r = 0` ([`boundarySecondFundamentalForm_scalarRegularSublevel_eq_neg_half_deriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/NormalCoordinates.html#TauCeti.boundarySecondFundamentalForm_scalarRegularSublevel_eq_neg_half_deriv)).
- **Slight enlargements stay strictly convex** — if the boundary is compact and strictly convex, then for small `δ` the set `{ρ̂ ≥ −δ}` cut out by the normalised defining function is again a strictly convex regular domain, with `M` in its interior ([`exists_isStrictlyConvexBoundary_enlargement`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Enlargement.html#TauCeti.Manifold.IsNormalizedDefiningFunction.exists_isStrictlyConvexBoundary_enlargement)).

### Notable definitions and infrastructure

- [`scalarRegularSublevelMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Basic.html#TauCeti.scalarRegularSublevelMetric) makes `{f ≤ a}` a Riemannian manifold with boundary that does not depend on the defining function. Through the realisation theorem, results proved for regular domains can be carried over to an abstract manifold with boundary.
- The [normal tube](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/TubularNeighborhood/Riemannian/NormalCollar/Tube.html#TauCeti.Manifold.IsNormalTube) packages the normal exponential of a two-sided hypersurface together with its signed distance, which solves the eikonal equation and equals the distance to the boundary near it. It produces the [normalised defining function](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/NormalizedDefiningFunction.html#TauCeti.Manifold.IsNormalizedDefiningFunction) that 4.6 enlarges.
- The [exit time](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/ExitTime.html#TauCeti.Manifold.exitTime) is defined intrinsically on `TM`. It is homogeneous and isometry-invariant, decreases at unit rate along geodesics, and underlies [non-trapping](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/ExitTime/NonTrapping.html#TauCeti.Manifold.IsNonTrapping).

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is partial in one respect. Sections 3.1–3.4 and 3.6 are done; 3.4 covers functions, sections, two-tensors and metrics on noncompact domains too. The main statement of 3.5 is proved. The available docstring does not show 3.5's addenda that the ambient manifold can be taken compact, or compact and connected, when `M` is.
- **Layer 4** is partial. 4.1 is proved for regular sublevels, and 4.2, 4.3 and 4.6 are done. 4.4 has the metric `dr² + h_r`, smoothness of `h_r`, `h_0 = h` and `II = −½ ∂_r h_r`. It lacks the half-tube as a smooth collar and the distance collar `η`. For 4.5, convexity functions are in, but whether the `O_c` statement is there remains unclear.
- **Layer 5** is partial:
  - 5.1 has only the [glancing set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Glancing.html#TangentBundle.IsGlancing).
  - 5.2 is done except for one statement: on compact `M`, an exiting geodesic extends to `[0, τ]` and ends on `∂M` with `μ ≤ 0`.
  - 5.3 is done.
  - 5.4–5.6 are untouched.
- **Layer 6** is partial. The curvature statements are done, and the geodesics of balls, half-planes and exteriors are identified. The boundary normal coordinates of balls, exteriors and half-spaces are computed, and 6.4 is done except for non-trapping. No example has its exit time, non-trapping or scattering yet.

## The frontier

- **Sphere-bundle strata** (5.1): `SM` as a regular domain of `SN`, the strata `∂±SM` and `∂₀SM`, `μ`, and the generator of the geodesic flow on `SM`. The realisation theorem that 5.1 needs is now in.
- **Exiting geodesics on compact `M`** (5.2): extension of the geodesic to `[0, τ]`, its endpoint on `∂M`, and `μ ≤ 0` there. Stating `μ` waits on 5.1.
- **The distance collar** (4.4): a smooth radius `η` on which the normal coordinate is the distance to `∂M`, and the half-tube as a smooth collar. The boundary case of the signed distance in 4.3 is already proved.
- **Regularity of the exit time** (5.4): the calculus of 5.3 and the contact of 4.2 are in, so this now waits only on 5.1.
- **Exit times and non-trapping for the examples** (Layer 6): these wait on 5.5's criteria, which would also finish 6.4.
