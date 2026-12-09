<!--tauceti-status:v1 {"roadmap":"IntegralGeometryOfConvexBodies","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steiner formula; homogeneity, V_0 = 1 and dimension independence (1.3); all of 1.4; the closed form of the unit ball volume","state":"partial"},{"id":"Layer 2","remaining":"Hausdorff continuity of V_j; Groemer's extension; the Euler characteristic and convex ring index","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0d4f02be537cf132c3fa0ed1ee7b7bdeadc2eda9f3e0ffaa43b69f279e5fe729","roadmap":"IntegralGeometryOfConvexBodies","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: IntegralGeometryOfConvexBodies

This file documents the status of the IntegralGeometryOfConvexBodies roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are in place: the intrinsic volumes are defined and proved additive and motion invariant, and the integral-geometric constants are defined. Layers 1 and 2 are both partial, because Steiner's formula and Hausdorff continuity are still missing. Nothing in Hadwiger's theorem, the invariant measures or the integral formulas (Layers 3 to 7) has begun.

### Named results

- **Additivity of the intrinsic volumes** — for compact `K` and `M` with convex union, `V_j(K ∪ M) + V_j(K ∩ M) = V_j(K) + V_j(M)`. The proof goes through the parallel sets of the two bodies, and it is the valuation property that Hadwiger's theorem will need ([`intrinsicVolume_union_add_inter`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_union_add_inter), packaged as [`isConvexValuation_intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.isConvexValuation_intrinsicVolume)).
- **Motion invariance of the intrinsic volumes** — `V_j(f K) = V_j(K)` for every affine isometry `f` and every set `K` ([`intrinsicVolume_image_affineIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_image_affineIsometryEquiv)).
- **The intrinsic volumes of the ball** — `V_j(B^d) = (d choose j) κ_d / κ_{d-j}`, computed from the Steiner polynomial `κ_d (ε + 1)^d` of the ball ([`intrinsicVolume_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_closedBall)).
- **The top intrinsic volume is the volume** — `V_d(K)` is the Lebesgue volume of `K` for every set `K` ([`intrinsicVolume_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume_top)).
- **Closed form of the Crofton constants** — `c^r_s` evaluated through the Gamma function with an integer power of `2√π`, the form the roadmap requires in place of the misprinted one ([`kinematicConst_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Constants.html#TauCeti.kinematicConst_eq)).

### Notable definitions and infrastructure

- **The intrinsic volumes** — [`intrinsicVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.intrinsicVolume) is defined on all sets through the interpolating [Steiner polynomial](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.steinerPolynomial). Invariance and additivity follow by comparing interpolation data, without the Steiner formula. A [characterization lemma](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.steinerPolynomial_eq_of_eval_eq) lets any polynomial that matches the parallel volume at the nodes stand in for it.
- **Valuation predicates** — [`IsConvexValuation`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsConvexValuation) and [`IsMotionInvariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.html#TauCeti.IsMotionInvariant) are the hypotheses of Hadwiger's theorem, with invariance asked only for proper rigid motions.
- **Crofton constants** — [`kinematicConst`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Constants.html#TauCeti.kinematicConst) has positivity and the cocycle identity `c^r_s c^s_t = c^r_t`. These are what the Crofton and kinematic formulas will need to simplify products of constants.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1: the constants and the Gamma closed form of `c^r_s` are there, though not under the combined target name. The closed form `κ_j = π^{j/2}/Γ(j/2 + 1)` is not among this material.
- §1.2: the definitions and `V_d = volume` are done, but the Steiner formula is not.
- §1.3: invariance and the ball are done; homogeneity, `V_0(K) = 1` and dimension independence remain.
- §1.4: lower-dimensional bodies, surface area, products and the generalized Steiner formula are untouched.

**Layer 2 is partial.** In §2.1 the two predicates and the valuation property are done. `IsHausdorffContinuous` and the continuity of `V_j` are not. §2.2 (Groemer's extension) and §2.3 (the Euler characteristic) are untouched.

**Layers 3 to 7 are untouched.**

## The frontier

- **The Steiner formula** — prove that `ε ↦ vol(K + ε B^d)` agrees with the Steiner polynomial for all `ε ≥ 0` when `K` is a convex body. Homogeneity, `V_0 = 1`, the lower-dimensional and surface-area results of §1.4, and the generalized Steiner formula all depend on it.
- **Hausdorff continuity of `V_j`** — define `IsHausdorffContinuous` on `ConvexBody` and prove continuity from that of the parallel volumes at the interpolation nodes. Groemer's extension and Hadwiger's theorem both assume it.
- **Invariant measures (Layer 4)** — this layer uses only the Layer 1 definitions, so the rotation probability, the Grassmannian measures, and the flat and motion measures can start now, in parallel with Layers 2 and 3.
- **Groemer's extension and the Euler characteristic** — the inclusion–exclusion extension to the convex ring (§2.2–2.3) waits on continuity.
- **Hadwiger's theorem** — the summit of Layer 3. It needs Layer 2 complete, the dimension independence of §1.3, and the zonoid representation of §3.1. That representation consumes the Funk–Hecke formula from SpecialFunctionsHigherSpheres.
