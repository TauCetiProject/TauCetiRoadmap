<!--tauceti-status:v1 {"roadmap":"IntegralGeometryOfConvexBodies","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steiner formula; homogeneity, V_0 = 1 and dimension independence (1.3); all of 1.4; the closed form of the unit ball volume","state":"partial"},{"id":"Layer 2","remaining":"IsHausdorffContinuous and continuity of V_j (parallel-volume continuity is in); Groemer's extension; the Euler characteristic and convex ring index","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Grassmannian measures (4.2), the flat measure (4.3) and the motion measure (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"805e1343710abe11b84964bfb0258548ec233ad9f6eaaa83b799587e592e2872","roadmap":"IntegralGeometryOfConvexBodies","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: IntegralGeometryOfConvexBodies

This file documents the status of the IntegralGeometryOfConvexBodies roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The intrinsic volumes are defined and proved additive and motion invariant. The rotation probability that the integral formulas average over is also in place. Layers 1, 2 and 4 are partial: the Steiner formula, Hausdorff continuity of `V_j` and the Grassmannian, flat and motion measures are still missing. Hadwiger's theorem and the integral formulas (Layers 3, 5, 6 and 7) have not begun.

### Named results

- **Additivity of the intrinsic volumes** — for compact `K` and `M` with convex union, `V_j(K ∪ M) + V_j(K ∩ M) = V_j(K) + V_j(M)`. This is the valuation property Hadwiger's theorem will need ([`intrinsicVolume_union_add_inter`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_union_add_inter)).
- **Motion invariance of the intrinsic volumes** — `V_j(f K) = V_j(K)` for every affine isometry `f` and every set `K` ([`intrinsicVolume_image_affineIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_image_affineIsometryEquiv)).
- **The rotation probability** — the normalized Haar measure on `O(d)` is invariant under left and right translation and under inversion, and it is the only left-invariant probability on the group ([`rotationMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Rotation.html#TauCeti.rotationMeasure_spec)).
- **The uniform law on the sphere from a random rotation** — rotating a fixed unit vector by a random rotation gives the uniform law on the unit sphere ([`map_rotationMeasure_eq_uniformSphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Rotation.html#TauCeti.map_rotationMeasure_eq_uniformSphere)).
- **Hausdorff continuity of the parallel volume** — for any additive Haar measure on a finite-dimensional real normed space, `μ(K + B(x, r))` depends continuously on the convex body `K`. This is the input to the continuity of `V_j` ([`continuous_measureReal_add_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Body/Measure.html#ConvexBody.continuous_measureReal_add_closedBall)).

### Notable definitions and infrastructure

- **The intrinsic volumes** — [`intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume) is defined on all sets by interpolating the parallel volume at `ε = 0, …, d`. Invariance, additivity and the values on the ball all follow by comparing interpolation data, without the Steiner formula.
- **Valuation predicates** — [`IsConvexValuation`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsConvexValuation) and [`IsMotionInvariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsMotionInvariant) are two of the three hypotheses of Hadwiger's theorem. The third, Hausdorff continuity, is not yet defined.
- **Crofton constants** — [`kinematicConst`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Constants.html#TauCeti.kinematicConst) comes with its [Gamma-function closed form](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Constants.html#TauCeti.kinematicConst_eq), positivity and the cocycle identity `c^r_s c^s_t = c^r_t`. The Crofton and kinematic formulas will need these to simplify products of constants.

### Roadmap coverage

- **Layer 1 is partial.** It has the constants and the Gamma closed form of `c^r_s`, the definitions, `V_d = volume`, motion invariance and the [intrinsic volumes of the ball](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_closedBall). Still missing are the Steiner formula; homogeneity, `V_0 = 1` and dimension independence (§1.3); all of §1.4; and the closed form of `κ_j`.
- **Layer 2 is partial.** The predicates and the valuation property of §2.1 are done, and continuity of the volume and parallel volume of convex bodies is proved. `IsHausdorffContinuous` and the continuity of `V_j` are not stated, and §2.2–2.3 are untouched.
- **Layer 4 is partial.** §4.1, the rotation probability and the uniform sphere law, is done. §4.2–4.4 are untouched.
- **Layers 3, 5, 6 and 7 are untouched.**

## The frontier

- **Hausdorff continuity of `V_j`** — define `IsHausdorffContinuous` on `ConvexBody (Eucl d)` and prove that each `V_j` is continuous. The parallel volumes are already known to be continuous in general normed spaces. What remains is to specialize that to `Eucl d` and pass it through the fixed linear combination that gives the interpolation coefficients.
- **The Steiner formula** — prove that `ε ↦ vol(K + ε B^d)` agrees with the Steiner polynomial for all `ε ≥ 0`. Homogeneity, `V_0 = 1`, §1.4 and the generalized Steiner formula all depend on it.
- **Grassmannian, flat and motion measures (§4.2–4.4)** — with the rotation probability in place, these are images and products of it. §4.2 first needs the measurable structure on linear subspaces and the measurability of the rotation action, the complement and the dimension.
- **Groemer's extension and the Euler characteristic** — the inclusion–exclusion extension to the convex ring (§2.2–2.3), which waits on continuity.
- **Hadwiger's theorem** — the summit of Layer 3. It needs Layer 2 complete, dimension independence from §1.3, and the zonoid representation of §3.1, which uses the Funk–Hecke formula from SpecialFunctionsHigherSpheres.
