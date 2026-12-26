<!--tauceti-status:v1 {"roadmap":"IntegralGeometryOfConvexBodies","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steiner formula; homogeneity, V_0 = 1 and dimension independence (1.3); all of 1.4","state":"partial"},{"id":"Layer 2","remaining":"Groemer's extension (2.2); the Euler characteristic and convex ring index (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"805e1343710abe11b84964bfb0258548ec233ad9f6eaaa83b799587e592e2872","roadmap":"IntegralGeometryOfConvexBodies","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: IntegralGeometryOfConvexBodies

This file documents the status of the IntegralGeometryOfConvexBodies roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done: the rotation probability, the Grassmannian measures, the measure on affine flats and the motion measure are all in place. Layers 1 and 2 are partial. The intrinsic volumes are defined and proved additive, motion invariant and Hausdorff continuous, but the Steiner formula, Groemer's extension and the Euler characteristic are still unproved. Hadwiger's theorem and the integral formulas (Layers 3, 5, 6 and 7) have not begun.

### Named results

- **Continuity of the intrinsic volumes**: every `V_j` is continuous on convex bodies for the Hausdorff metric. Together with additivity and motion invariance, this means the intrinsic volumes satisfy all three hypotheses of Hadwiger's theorem ([`isHausdorffContinuous_intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Continuity.html#TauCeti.isHausdorffContinuous_intrinsicVolume)).
- **Additivity of the intrinsic volumes**: for compact `K` and `M` with convex union, `V_j(K ∪ M) + V_j(K ∩ M) = V_j(K) + V_j(M)` ([`intrinsicVolume_union_add_inter`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_union_add_inter)). Motion invariance holds for every affine isometry and every set ([`intrinsicVolume_image_affineIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_image_affineIsometryEquiv)).
- **The flat measure**: affine isometries act on the parameters `(ϑ, y)` of the affine `k`-flats `ϑ (L_k + y)` by measure-preserving maps, and the flats meeting the unit ball have measure `κ_{d-k}` ([`flatMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Flat.html#TauCeti.flatMeasure_spec)). This is the measure that Crofton's formula integrates against.
- **Existence and uniqueness of the Grassmannian measure**: `ν_k` is the only rotation-invariant probability on the `k`-dimensional subspaces. It is the image of the rotation probability starting from any such subspace, and orthogonal complementation carries it to `ν_{d-k}` ([`grassmannianMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Grassmannian.html#TauCeti.grassmannianMeasure_spec), [`grassmannianMeasure_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Grassmannian.html#TauCeti.grassmannianMeasure_unique)).
- **The rotation and motion measures**: the normalized Haar measure on `O(d)` is bi-invariant, inversion invariant and the unique left-invariant probability ([`rotationMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Rotation.html#TauCeti.rotationMeasure_spec)). The motion measure is invariant on both sides and under inversion, and it gives measure `κ_d` to the motions carrying a point into the unit ball ([`motionMeasure_spec`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Motion.html#TauCeti.motionMeasure_spec)).

### Notable definitions and infrastructure

- **The intrinsic volumes**: [`intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume) is defined on all sets by interpolating the parallel volume at `ε = 0, …, d`. Invariance, additivity and continuity all follow from the interpolation data alone; only the results that need values between the nodes wait on the Steiner formula.
- **Continuity on convex bodies**: [`IsHausdorffContinuous`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Body/HausdorffContinuous.html#TauCeti.IsHausdorffContinuous), with [`IsConvexValuation`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsConvexValuation) and [`IsMotionInvariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsMotionInvariant), is the hypothesis language of Hadwiger's theorem. It is stable under linear combinations, Minkowski addition of a fixed body and linear pullback.
- **Affine flats and rigid motions**: [`affineFlat`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Flat.html#TauCeti.affineFlat) and [`motion`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Motion.html#TauCeti.motion) parametrize flats and motions by a rotation and a vector, so the invariant measures are plain product measures. Every affine isometry is [such a motion](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Motion.html#AffineIsometryEquiv.motion_ofLinearIsometryEquiv).

### Roadmap coverage

- **Layer 4 is done.** §4.1 to §4.4 are all proved.
- **Layer 1 is partial.** The constants of §1.1 are done. In §1.2 and §1.3, the definitions, `V_d = volume`, motion invariance and the intrinsic volumes of the ball are proved. The Steiner formula itself is missing, as are homogeneity, `V_0 = 1` and dimension independence (§1.3) and all of §1.4. The index has no declarations for any of these.
- **Layer 2 is partial.** §2.1 is done: all three predicates are defined, and the intrinsic volumes satisfy all three. §2.2 and §2.3 (the convex ring, Groemer's extension, the Euler characteristic and the convex ring index) are untouched.
- **Layers 3, 5, 6 and 7 are untouched.** The index has no zonoids, Hadwiger theorem, Crofton, Kubota or kinematic formulas.

## The frontier

- **The Steiner formula**: prove that `ε ↦ vol(K + ε B^d)` agrees with the Steiner polynomial for all `ε ≥ 0` on convex bodies. Homogeneity, `V_0 = 1`, dimension independence, the lower-dimensional and surface-area identities of §1.4 and the generalized Steiner formula all depend on it.
- **Groemer's extension (§2.2)**: the inclusion–exclusion extension of a continuous valuation to finite unions of convex bodies. With the continuity of `V_j` now proved, the hypotheses it needs for the intrinsic volumes are all available.
- **The Euler characteristic and convex ring index (§2.3)**: identifying `V_0` on polyconvex sets with the Euler characteristic. This needs §2.2 and `V_0 = 1` from §1.3.
- **Hadwiger's theorem**: the summit of Layer 3. It needs Groemer's extension, dimension independence from §1.3, and the zonoid representation of §3.1, which uses the Funk–Hecke formula from SpecialFunctionsHigherSpheres.
- **Crofton's formula (§5.1)**: every invariant measure it integrates against is now in place. The roadmap's route identifies the integral as a homogeneous continuous valuation, so it waits on Hadwiger's theorem.
