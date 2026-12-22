<!--tauceti-status:v1 {"roadmap":"TangentialBordism","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"face-structured strata, corner rounding, non-compact relative transversality, relative neat embeddings; 2.2 structures and cycles; 2.3-2.7 not begun","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"8b3e8ff8a7f110a7e133617bfb4fbda0ebae6a895ab8179378e8f92dfa0d42ad","roadmap":"TangentialBordism","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TangentialBordism

This file documents the status of the TangentialBordism roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 2's differential topology, and subsection 2.1 is now mostly done. Sard's theorem, parametric and relative transversality all hold for boundaryless, half-space and quadrant sources. Neat embeddings and smooth doubles of collared manifolds exist. Section 2.2 has begun with the oriented-atlas criterion. Nothing yet defines a geometric cycle, a bordism relation or a bordism group, and Layers 3–10 have not begun.

### Named results

- **Relative transversality**: take a continuous map into a compact boundaryless manifold that is smooth near a closed set. It is homotopic rel that set to a smooth map transverse to a given embedding ([`ContinuousMap.exists_contMDiff_homotopyRel_transverse`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Relative/Homotopy.html#ContinuousMap.exists_contMDiff_homotopyRel_transverse)). Facewise versions hold for [half-space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Relative/Homotopy.html#ContinuousMap.exists_contMDiff_homotopyRel_transverse_halfSpace) and [quadrant](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Relative/Homotopy.html#ContinuousMap.exists_contMDiff_homotopyRel_transverse_quadrant) sources. This extends Lee, Theorem 6.36.
- **Facewise parametric transversality**: if a family `M × S → N` is transverse to an embedding on every stratum of `M`, then almost every slice is. This holds for boundaryless sources ([`ContMDiff.isNullSet_setOf_exists_not_transverse`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Basic.html#ContMDiff.isNullSet_setOf_exists_not_transverse)), half-space sources and [quadrant sources](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Transversality/Strata.html#ContMDiff.isNullSet_setOf_exists_not_transverse_quadrant).
- **Sard's theorem for manifolds with boundary and corners**: in unequal dimensions, the critical values are null for sources modelled on the [half-space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/HalfSpace.html#ContMDiff.isNullSet_image_criticalPoints_halfSpace) (Lee, Theorem 6.10) and on the [quadrant](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sard/Quadrant.html#ContMDiff.isNullSet_image_criticalPoints_quadrant).
- **Neat embeddings**: a compact collared manifold [embeds neatly](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Neat/Embedding.html#TauCeti.SmoothCollar.exists_isNeatEmbedding) in `ℝ^N × [0, ∞)`, and any embedding of its boundary [extends to such an embedding](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Neat/Embedding.html#TauCeti.SmoothCollar.exists_isNeatEmbedding_extend). After stabilization, two neat embeddings are joined by a [block-rotation isotopy through neat embeddings](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Neat/Isotopy.html#TauCeti.SmoothCollar.IsNeatEmbedding.neatIsotopy).
- **Relative Whitney smoothing**: take a continuous map from a σ-compact manifold with corners into a compact boundaryless manifold that is smooth near a closed set. It is [homotopic rel that set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothApprox/Basic.html#ContinuousMap.exists_contMDiff_homotopyRel) to a smooth map, inside a prescribed neighbourhood of the diagonal.

### Notable definitions and infrastructure

- **Depth strata**: on the quadrant model, the [depth-k stratum](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/Stratum.html#ModelWithCorners.depthStratum) is a [boundaryless (n−k)-manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Corners/Stratum.html#TauCeti.isManifold_depthStratum). This is how Sard and both transversality theorems reach cornered sources.
- **The smooth double**: with a collar `c` of the boundary, the [double](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Double.html#TauCeti.BoundaryDouble) of a half-space manifold is a [boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Double.html#TauCeti.SmoothCollar.isManifold_double), and both copies embed in it smoothly.
- **The oriented-atlas criterion with boundary and corners**: on half-space and quadrant models of dimension at least two, [orientability is equivalent to having an oriented atlas](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Orientation/Corners.html#TauCeti.orientable_iff_exists_atlas_halfSpace). The criterion [fails for a closed interval](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Orientation/Corners.html#TauCeti.not_isOrientedAtlas_Icc), which is why one-dimensional witnesses are compared through chart signs instead.

### Roadmap coverage

Layer 1 is done as far as this roadmap is concerned: it consumes GeometricTopology's finite Arf algebra, and the geometric Spin-surface refinement belongs to Layer 8. Layer 2 is partial.

In 2.1 the following are proved, on boundaryless, half-space and quadrant sources: Sard, parametric and relative transversality (the latter only for compact targets), relative smoothing, compact regular neighbourhoods, neat embeddings with their stabilized isotopy, and smooth doubles. Searches of the index find none of the following:

- depth strata for DifferentialGeometry 5.5b's face-structured corners, and with them Sard and transversality on those sources;
- corner rounding;
- relative transversality into non-compact targets;
- the relative neat embedding for bordisms with end and free faces;
- the restriction of orientation and Spin data to the double.

In 2.2 the oriented-atlas comparison for half-space and quadrant models is done, and Euclidean product charts have their associativity, block-permutation and unit laws up to diffeomorphism. The tangent, orientation and Spin comparisons under model transport, the structured cycles and the dimension-zero sign data have not been found. Subsections 2.3–2.7 have not begun. Layers 3–10 are untouched.

## The frontier

- **Relative transversality into non-compact targets**: the compact-target theorem and the smooth double are both in place. What remains is to double a compact regular neighbourhood of the image and keep the homotopy inside its interior, as the README describes.
- **Strata for face-structured corners**: build depth strata from DifferentialGeometry 5.5b's local quadrant charts rather than a global quadrant model. Sard and both transversality theorems then follow by the existing stratum route.
- **Corner rounding**: the library has only topological identifications, such as the [quadrant–half-plane homeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Corner.html#TauCeti.quadrantHomeomorphHalfPlane), and no smooth rounding of a product collar. The products and gluings of Layer 2.4's witnesses need it.
- **Relative neat embeddings and structured doubles**: two pieces remain. One is the neat embedding of bordisms with two end faces and a free face. The other is the restriction of tangent, orientation and Spin data to the double.
- **Geometric cycles and bordism groups**: the structured cycles of 2.2 and the relative cycles of 2.5 come before Layer 3's bordism quotient. None of them exists yet.
