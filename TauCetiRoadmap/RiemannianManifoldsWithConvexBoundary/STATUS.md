<!--tauceti-status:v1 {"roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"collar extension and double, extension of metrics, realisation theorem (3.3–3.5)","state":"partial"},{"id":"Layer 4","remaining":"second-order contact and tangent geodesics (4.2); normal exponential, boundary normal coordinates (4.3–4.4); enlargements (4.6)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"exit times, non-trapping and scattering for the examples; small geodesic balls (6.4)","state":"partial"}],"readme_sha":"34ea06523dfc9aaa54332673cc956b37f0f6e3133ee63fce4d5c471daaf26284","roadmap":"RiemannianManifoldsWithConvexBoundary","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: RiemannianManifoldsWithConvexBoundary

This file documents the status of the RiemannianManifoldsWithConvexBoundary roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the boundary as a hypersurface) and Layer 2 (convexity) are done. Regular domains (Layer 3) are done except the collar extension, the double and the realisation theorem. Geodesics at the boundary (Layer 4) have the geodesics of a regular domain and convexity functions, but not second-order contact, the normal exponential, boundary normal coordinates or enlargements. Exit times and scattering (Layer 5) have not begun, and the examples (Layer 6) stop at curvature.

### Named results

- **The Hessian characterisation of strict convexity**: for any boundary defining function `ρ` near `q`, the boundary is strictly convex at `q` exactly when `Hess ρ` is negative definite on `T_q∂M`. So the notion does not depend on the choice of `ρ` ([`isStrictlyConvexAt_iff_forall_hessian_neg`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Hessian.html#TauCeti.IsBoundaryDefiningFunctionOn.isStrictlyConvexAt_iff_forall_hessian_neg)).
- **Stability of strict convexity under families of metrics**: if a compact boundary is strictly convex for `g_{p₀}`, it stays strictly convex for every metric of the family near `p₀`. This holds both for jointly `C¹` families ([`eventually_isStrictlyConvexBoundary_family`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Family.html#TauCeti.eventually_isStrictlyConvexBoundary_family)) and for smooth nondegenerate metric families. The strictly convex pairs `(p, q)` form [an open set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Family.html#TauCeti.isOpen_setOf_isStrictlyConvexAt_family).
- **Convexity of a sublevel domain**: the boundary of `{f ≤ a}` has `II = Hess f/|df|`. It is therefore strictly convex exactly where the level set is strictly concave from the superlevel sets, which is Stefanov–Uhlmann–Vasy's form of convexity ([`isStrictlyConvexAt_scalarRegularSublevel_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/ConcaveLevelSet/Basic.html#TauCeti.isStrictlyConvexAt_scalarRegularSublevel_iff)).
- **Geodesics of a regular domain**: a curve in a regular sublevel is a geodesic exactly when its image is an ambient geodesic ([`isGeodesicCurveOn_subtypeVal_comp_scalarRegularSublevel_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Geodesic/Basic.html#TauCeti.isGeodesicCurveOn_subtypeVal_comp_scalarRegularSublevel_iff)). Also, [no geodesic leaves in an outward direction](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Geodesic/Basic.html#TauCeti.not_isGeodesicCurveOnFrom_Ico_scalarRegularSublevel_of_isOutwardPointing).
- **Existence of convexity functions**: near a point where the boundary of `{ρ ≥ 0}` is strictly convex, there is a local function whose level sets are strictly concave from the superlevel sets, as in Uhlmann–Vasy's construction ([`exists_convexityFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/ConvexityFunction.html#TauCeti.exists_convexityFunction)). Its key input is a local [Finsler lemma](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hessian/Coercivity.html#TauCeti.exists_pos_eventually_mul_norm_sq_le_hessian_add_mul_sq) for the Hessian.

### Notable definitions and infrastructure

- [`IsStrictlyConvexAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Basic.html#TauCeti.IsStrictlyConvexAt) has companion predicates for convexity, strict concavity and convexity on sets. All are isometry-invariant and read off the principal curvatures, and the geodesic and exit-time layers are phrased in them.
- [`scalarRegularSublevelMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Basic.html#TauCeti.scalarRegularSublevelMetric) makes `{f ≤ a}` a Riemannian manifold with boundary whose inclusion is a local Riemannian isometry. The resulting structure [does not depend on the defining function](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/RegularDomain/Basic.html#TauCeti.scalarRegularSublevelRiemannianIsometryOfEq), so ambient Hessians, distances and geodesics can be used inside any regular domain.
- The [second fundamental form of a metric family](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/SecondFundamentalForm/Family.html#TauCeti.Manifold.ContMDiffNondegenerateMetricFamily.boundarySecondFundamentalForm) is jointly continuous in the parameter and the point. This is what the family statements rest on.

### Roadmap coverage

Layers 1 and 2 are done. Layer 2 includes the [uniform bound](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Boundary/Convexity/Uniform.html#TauCeti.IsStrictlyConvexBoundary.exists_pos_mul_boundaryInducedForm_le_boundarySecondFundamentalForm) `II ≥ c h` for compact strictly convex boundaries, and the families of metrics of 2.3.

Layer 3 is partial. Sections 3.1, 3.2 and 3.6 are done, including independence of the defining function and the Gauss equation. The collar extension and the double, the extension of metrics and the realisation theorem (3.3–3.5) are untouched.

Layer 4 is partial:
- 4.1 is proved for regular sublevels; its transfer through a realisation waits on 3.5.
- In 4.5, the uniform Hessian bound and the existence of convexity functions are in. Whether the statement about the sets `O_c` is included is not clear from the docstrings.
- 4.2, 4.3, 4.4 and 4.6 are untouched.

Layer 5 is untouched. Layer 6 is partial. It covers all the curvature statements for balls, exteriors, half-spaces, the cylinder, spherical caps, hyperbolic balls and the conformal ball, and the ball's geodesics are its chords. Missing are exit times, non-trapping, scattering and small geodesic balls (6.4).

## The frontier

- **Tangent geodesics leave a strictly convex boundary** (4.2): prove `(ρ ∘ γ)'' = −|dρ| II(u, u)` along tangent geodesics, then `not_exists_isGeodesicCurveOnFrom_of_isStrictlyConvexAt` and `mem_interior_of_isGeodesicCurveOn`. The ball's tangent chords are already shown to leave.
- **Normal exponential and boundary normal coordinates** (4.3–4.4): the tube, the Gauss lemma, the signed distance, the normalised defining function `ρ̂`, and `II = −½ ∂_r h_r`.
- **Slight enlargements** (4.6): the uniform bound and family stability are in place, so this waits only on `ρ̂` from 4.3.
- **The realisation theorem** (3.3–3.5): this needs GeometricTopology's collar extension and double, and the half-space Seeley extension from ComplexKahlerGeometry.
- **Exit time and scattering relation** (Layer 5): this waits on 4.2–4.4. Once 5.5 exists, the non-trapping examples of Layer 6 can follow.
