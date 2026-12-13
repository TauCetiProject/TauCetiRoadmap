<!--tauceti-status:v1 {"roadmap":"TangentialBordism","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288","ts":"2026-12-12T15:57:41Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"relative transversality, face-structured depth strata with Sard and transversality, neat embeddings, corner rounding, doubles; 2.2-2.7 not begun","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"c671d490c14670d7b1999c2858678c2d7ef1efad583c4120af9fe156fc98d35a","roadmap":"TangentialBordism","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288"}-->
# Status: TangentialBordism

This file documents the status of the TangentialBordism roadmap up until `1bfa714` (2026-12-12T15:57:41Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in the differential-topology foundations of Layer 2, subsection 2.1. Sard's theorem covers sources with boundary, and parametric transversality now covers boundaryless, half-space and quadrant sources. Relative smoothing and compact regular neighbourhoods are available. Layer 1's finite Arf algebra comes from its supplier. No bordism group, cycle or witness exists yet, and Layers 3–10 have not begun.

### Named results

- **Sard's theorem in unequal dimensions**: for a `C^k` map from a boundaryless Lindelöf manifold, with `k` large enough relative to the two dimensions, the image of the critical set is [null](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Basic.html#ContMDiff.isNullSet_image_criticalPoints). This is the input the roadmap takes from DifferentialGeometry 10.2.
- **Sard's theorem for manifolds with boundary**: the same conclusion holds for sources modelled on the half-space ([null critical values](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/HalfSpace.html#ContMDiff.isNullSet_image_criticalPoints_halfSpace), [dense regular values](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/HalfSpace.html#ContMDiff.dense_isRegularValue_halfSpace)). This is Lee, Theorem 6.10.
- **Facewise parametric transversality**: let `F : M × S → N` be a family that is transverse, on every stratum of `M`, to an embedding `Z → N`. Then almost every slice is transverse on every stratum. This is proved for boundaryless sources ([`ContMDiff.isNullSet_setOf_exists_not_transverse`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Basic.html#ContMDiff.isNullSet_setOf_exists_not_transverse)), for half-space sources ([`…_halfSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Strata.html#ContMDiff.isNullSet_setOf_exists_not_transverse_halfSpace)) and for quadrant sources through their depth strata ([`…_quadrant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Strata.html#ContMDiff.isNullSet_setOf_exists_not_transverse_quadrant)).
- **Relative Whitney smoothing**: take a continuous map from a σ-compact manifold with corners into a compact boundaryless manifold, already smooth near a closed set. It is [homotopic rel that set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothApprox/Basic.html#ContinuousMap.exists_contMDiff_homotopyRel) to a smooth map, by a homotopy that stays inside a prescribed neighbourhood of the diagonal.
- **Compact regular neighbourhoods**: every compact subset of a boundaryless σ-compact manifold lies in the interior of a [compact regular sublevel](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/RegularValue/Scalar/RegularDomain.html#IsCompact.exists_isRegularValue_isCompact_setOfPred_le) of a smooth function. Such a sublevel is a compact manifold with boundary.

### Notable definitions and infrastructure

- **Depth strata**: the [depth-k stratum](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/Stratum.html#ModelWithCorners.depthStratum) of a manifold with corners. On the quadrant model it is a [boundaryless (n−k)-manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/Stratum.html#TauCeti.isManifold_depthStratum), and its inclusion is a smooth embedding. This is how transversality has just reached cornered sources, and how Sard and relative transversality are meant to reach them too.

### Roadmap coverage

Layer 1 is done as far as this roadmap is concerned: it consumes GeometricTopology's finite Arf algebra, and the geometric Spin-surface refinement belongs to Layer 8. Layer 2 is partial. In 2.1 the following are proved: Sard for half-space sources, parametric transversality for boundaryless, half-space and quadrant sources, relative smoothing with diagonal control, compact regular neighbourhoods, and depth strata for the quadrant model. Still missing from 2.1 are relative transversality, depth strata for face-structured corners (and with them Sard and transversality on those sources, and Sard even on quadrant sources), neat embeddings, corner rounding and doubles. Subsections 2.2–2.7 have not begun: model transport, quotient adapters, collared witnesses, relative cycles, small representatives and the quartic example. Layers 3–10 are untouched. A search of the library finds no geometric bordism group, Stiefel–Whitney numbers, Adams tower or Cayley-plane construction belonging to these layers. Some supplier material is present, such as framed Pontryagin–Thom.

## The frontier

- **Relative transversality**: a continuous map, smooth near a closed set, should be homotopic rel that set, inside a neighbourhood of the diagonal, to a map transverse to `Z` on every stratum. Smoothing and the facewise parametric theorem for half-space and quadrant sources are both in place. What remains is the cutoff-perturbation argument through a tubular retraction, and the doubling trick for non-compact targets.
- **Strata for face-structured corners**: build depth strata from DifferentialGeometry 5.5b's local quadrant charts rather than from a global quadrant model. Then deduce Sard and the parametric theorem for these sources. Sard is not yet stated even for quadrant sources.
- **Neat embeddings, corner rounding and doubles**: the Layer 2.4 bordism witnesses are glued from these collar constructions. They consume GeometricTopology Layer 1's collars and gluing.
- **Geometric cycles and bordism groups**: Layer 2.5's relative cycles and Layer 3's bordism quotient are the first step towards the homology theory. Nothing exists here yet.
