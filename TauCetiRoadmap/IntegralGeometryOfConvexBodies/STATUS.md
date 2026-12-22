<!--tauceti-status:v1 {"roadmap":"IntegralGeometryOfConvexBodies","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steiner formula; homogeneity, V_0 = 1 and dimension independence (1.3); all of 1.4","state":"partial"},{"id":"Layer 2","remaining":"Hausdorff continuity of V_j; Groemer's extension; the Euler characteristic and convex ring index","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the flat measure on affine flats (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"805e1343710abe11b84964bfb0258548ec233ad9f6eaaa83b799587e592e2872","roadmap":"IntegralGeometryOfConvexBodies","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: IntegralGeometryOfConvexBodies

This file documents the status of the IntegralGeometryOfConvexBodies roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done except for the measure on affine flats. The rotation probability, the Grassmannian measures and the motion measure are all in place. Layers 1 and 2 are partial: the intrinsic volumes are defined, additive and motion invariant, but the Steiner formula and the Hausdorff continuity of `V_j` are still unproved. Hadwiger's theorem and the integral formulas (Layers 3, 5, 6 and 7) have not begun.

### Named results

- **Additivity of the intrinsic volumes**: for compact `K` and `M` with convex union, `V_j(K ∪ M) + V_j(K ∩ M) = V_j(K) + V_j(M)`. This is the valuation property that Hadwiger's theorem needs ([`intrinsicVolume_union_add_inter`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_union_add_inter)).
- **Motion invariance of the intrinsic volumes**: `V_j(f K) = V_j(K)` for every affine isometry `f` and every set `K` ([`intrinsicVolume_image_affineIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_image_affineIsometryEquiv)).
- **The rotation probability**: the normalized Haar measure on `O(d)` is invariant under left and right translation and under inversion, and no other left-invariant probability on the group exists. Rotating a fixed unit vector by it gives the uniform law on the sphere ([`rotationMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Rotation.html#TauCeti.rotationMeasure_spec)).
- **Existence and uniqueness of the Grassmannian measure**: `ν_k` is a rotation-invariant probability on the `k`-dimensional subspaces, and it is the only one. It is the image of the rotation probability starting from any `k`-dimensional subspace, and orthogonal complementation carries it to `ν_{d-k}` ([`grassmannianMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Grassmannian.html#TauCeti.grassmannianMeasure_spec), [`grassmannianMeasure_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Grassmannian.html#TauCeti.grassmannianMeasure_unique)).
- **The motion measure**: the product of the rotation probability and Lebesgue measure on the parameters of `x ↦ ϑx + t`. It is invariant under composition with a fixed motion on either side and under inversion, and the motions that carry a point into the unit ball have measure `κ_d` ([`motionMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Motion.html#TauCeti.motionMeasure_spec)).

### Notable definitions and infrastructure

- **The intrinsic volumes**: [`intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume) is defined on all sets by interpolating the parallel volume at `ε = 0, …, d`. Invariance, additivity and the ball's values follow from the interpolation data alone, without the Steiner formula.
- **Continuity on convex bodies**: [`IsHausdorffContinuous`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Body/HausdorffContinuous.html#TauCeti.IsHausdorffContinuous) is the third hypothesis of Hadwiger's theorem, after [`IsConvexValuation`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsConvexValuation) and [`IsMotionInvariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsMotionInvariant). It is stable under linear combinations, under Minkowski addition of a fixed body and under linear pullback. Together with the Hausdorff continuity of [the parallel volume](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Body/Measure.html#ConvexBody.continuous_measureReal_add_closedBall), it is the language in which the continuity of `V_j` will be stated.
- **The space of linear subspaces**: [`Subspaces`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Grassmannian.html#TauCeti.Subspaces) gives the subspaces of `ℝ^d` the Borel structure of their orthogonal projections. This makes the rotation action, the complement and the dimension measurable, so that images of measures under them are meaningful.

### Roadmap coverage

- **Layer 1 is partial.** The constants of §1.1 are done, including the closed form of `κ_j` ([`unitBallVolume_toReal`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Volume/UnitBall.html#TauCeti.unitBallVolume_toReal)) and the Gamma form of `c^r_s` ([`kinematicConst_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Constants.html#TauCeti.kinematicConst_eq)). The other proved parts are the definitions, `V_d = volume`, motion invariance and the intrinsic volumes of the ball. Still missing are the Steiner formula itself; homogeneity, `V_0 = 1` and dimension independence (§1.3); and all of §1.4.
- **Layer 2 is partial.** All three predicates of §2.1 are defined, and the valuation property is proved. The Hausdorff continuity of `V_j` is not. §2.2–2.3 (Groemer's extension, the Euler characteristic and the convex ring index) are untouched.
- **Layer 4 is partial.** §4.1, §4.2 and §4.4 are done. §4.3, the flat measure, is untouched.
- **Layers 3, 5, 6 and 7 are untouched.**

## The frontier

- **Hausdorff continuity of `V_j`**: prove `isHausdorffContinuous_intrinsicVolume`. Each `V_j` is a fixed linear combination of parallel volumes `vol(K + i B^d)`. Continuity of the volume, the closure of `IsHausdorffContinuous` under Minkowski addition of a fixed body, and its closure under finite linear combinations now look like all the ingredients needed. What remains is to assemble them on `Eucl d`.
- **The flat measure (§4.3)**: define `affineFlat` and `flatMeasure`, and prove that affine isometries act on the parameters by measure-preserving maps and that the flats meeting the unit ball have measure `κ_{d-k}`. Its ingredients, the rotation probability and the coordinate subspaces `L_k`, are in place.
- **The Steiner formula**: prove that `ε ↦ vol(K + ε B^d)` agrees with the Steiner polynomial for all `ε ≥ 0`. Homogeneity, `V_0 = 1`, dimension independence, §1.4 and the generalized Steiner formula all depend on it.
- **Groemer's extension and the Euler characteristic (§2.2–2.3)**: the inclusion–exclusion extension to the convex ring. It waits on the continuity of `V_j`.
- **Hadwiger's theorem**: the summit of Layer 3. It needs Layer 2 complete, dimension independence from §1.3, and the zonoid representation of §3.1, which uses the Funk–Hecke formula from SpecialFunctionsHigherSpheres.
