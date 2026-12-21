<!--tauceti-status:v1 {"roadmap":"RandomTessellations","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 tessellations and faces; the Voronoi tessellation theorem isTessellation_voronoiTess (local finiteness, face-to-face)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 Poisson flat processes; §4.3 associated zonoid and intersection densities γ_k = V_k(Π) (only zonoidSupport exists)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 Poisson–Voronoi tessellation and typical cell; §6.3 Blaschke–Petkantschin and vertex intensity; §6.4 planar and spatial values","state":"partial"}],"readme_sha":"62741ebf8340bfe834cb30405ae3483399654aa77858c4c5503b1abf982f9ed9","roadmap":"RandomTessellations","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: RandomTessellations

This file documents the status of the RandomTessellations roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One section is complete: the Poisson–Voronoi containment and inball probabilities of §6.2. The Poisson hyperplane process of §4.2 is also proved, with its segment-hit and avoidance formulas. Layers 1, 4 and 6 are partial. No tessellation exists yet in the formal sense, so Layers 2, 3 and 5 have not begun: typical faces, the zero cell, the mean-value relations and the Poisson hyperplane tessellation.

### Named results

- **Avoidance probabilities for Poisson hyperplanes** — a bounded convex set `K` is hit by no hyperplane with probability `exp(-γ ∫ w_K dφ)`. For a ball of radius `r` this is `exp(-2γr)` under every directional law, and under the uniform law it is `exp(-γ w(K))` with the mean width ([`poissonHyperplane_avoid`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.poissonHyperplane_avoid)).
- **Hits of a segment** — on average `γ ∫ |⟪u, v⟫| φ(dv)` hyperplanes cross the segment `[0, u]`, twice the support function of the associated zonoid ([`poissonHyperplane_hitSegment`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.poissonHyperplane_hitSegment)).
- **Poisson–Voronoi containment** — once the origin is added to the points, a set `K` lies in the cell of the origin with probability `exp(-γ μ(D(K)))`, where `D(K)` is its Voronoi flower. It is proved for any σ-finite intensity on a standard Borel normed group and any `K` whose flower has finite measure ([`poissonVoronoi_containment`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_containment)).
- **The Poisson–Voronoi inball** — in dimension `d`, with Lebesgue intensity `γ`, the ball `B(0, r)` lies in that cell with probability `exp(-γ κ_d (2r)^d)` ([`poissonVoronoi_inball`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_inball)).
- **The Voronoi flower of a ball** — the flower of the closed ball of radius `r` about the origin is the open ball of radius `2r` with the origin removed, in any real normed space ([`voronoiFlower_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower_closedBall)).

### Notable definitions and infrastructure

- **The hyperplane intensity measure** — `γ (φ ⊗ λ)` on the parameters `(u, τ)`, with `φ` a directional law on the unit sphere and a separate nondegeneracy condition. Every hyperplane formula of Layers 4 and 5 is an integral against it ([`hyperplaneIntensity`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.hyperplaneIntensity)).
- **Voronoi cells** — the points at least as close to `x` as to every point of `A`. The cells are convex, closed and cover the space, and their interiors are disjoint in strictly convex spaces. A cell is compact when its nucleus lies in the interior of the convex hull, and the compact cells are collected as `voronoiTess`. These are the inputs to the Voronoi tessellation theorem ([`voronoiCellSet`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Cell.html#TauCeti.voronoiCellSet)).
- **The Voronoi flower** — the union of the open balls `B°(x, ‖x‖)` over `x ∈ K`. A set lies in the cell of the origin exactly when the flower contains no other point, which turns containment into a void probability ([`voronoiFlower`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower)).

### Roadmap coverage

Three layers are partial:

- **Layer 1:** the definitions and cell geometry of §1.2 are in place. The §1.1 notions (tessellation, faces, face-to-face, normal) and the Voronoi tessellation theorem are not.
- **Layer 4:** §4.2 is done. Of §4.3, only the zonoid support function exists, without the zonoid itself or the intersection densities. §4.1 (Poisson flat processes) has not been started.
- **Layer 6:** §6.2 is done. §6.1 (the tessellation and its typical cell), §6.3 (vertex intensity through Blaschke–Petkantschin) and §6.4 (the planar and spatial values) have not been started.

Layers 2, 3 and 5 are untouched: the tree has no face measures, face intensities, zero-cell law, incidence numbers or hyperplane tessellation.

## The frontier

- **The Voronoi tessellation theorem** (Layer 1): define tessellations and their faces (§1.1), then show that a locally finite set whose convex hull is all of space has Voronoi cells forming a face-to-face tessellation. Compactness, covering and disjoint interiors are already proved; local finiteness of the cells and the face-to-face property remain. Layers 2, 3 and 6.1 all wait on this.
- **The associated zonoid and intersection densities** (§4.3): `zonoidSupport` exists. What remains is the zonoid `Π`, the intersection densities and `γ_k = V_k(Π)`. The route goes through the intrinsic volumes of zonoids (IntegralGeometryOfConvexBodies §5.4) and the multivariate Mecke equation.
- **Poisson flat processes** (§4.1): the flat intensity measure, the mean content `γ λ(B)` and general position. The flat parameters [`affineFlat`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/IntegralGeometry/Flat.html#TauCeti.affineFlat) and the Grassmannian measure are already in the tree.
- **Random tessellations and typical faces** (Layer 2): face counting measures, stationarity, face intensities and the zero cell. This needs §1.1. The compact-set σ-algebra it uses, [`compactsMeasurableSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/BorelSpace/NonemptyCompacts.html#TauCeti.compactsMeasurableSpace), exists.
- **The Poisson hyperplane tessellation** (§5.1): the cells of a nondegenerate stationary Poisson hyperplane process form a stationary random tessellation in general position. It needs §1.1, §2.1 and §4.2, and §4.2 is now done.
