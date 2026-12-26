<!--tauceti-status:v1 {"roadmap":"RandomTessellations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the translate of a cell (§1.1); the ℤ², unit-square and brick checks","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 mean content γλ(B) and general position of direction spaces; §4.3 associated zonoid and intersection densities γ_k = V_k(Π)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 Poisson–Voronoi tessellation and typical cell; §6.3 Blaschke–Petkantschin and vertex intensity; §6.4 planar and spatial values","state":"partial"}],"readme_sha":"62741ebf8340bfe834cb30405ae3483399654aa77858c4c5503b1abf982f9ed9","roadmap":"RandomTessellations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: RandomTessellations

This file documents the status of the RandomTessellations roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is essentially complete: tessellations, their faces and the Voronoi tessellation theorem are proved, and only the translate of a cell is missing. The Poisson hyperplane process (§4.2) and the Poisson–Voronoi containment probabilities (§6.2) are done, and Poisson flats (§4.1) have most of their general-position theorem. Random tessellations, the mean-value relations and the Poisson hyperplane tessellation (Layers 2, 3 and 5) have not begun.

### Named results

- **The Voronoi tessellation theorem** — in a proper real inner product space such as `ℝ^d`, the Voronoi cells of a closed discrete set whose convex hull is the whole space form a tessellation ([`isTessellation_voronoiTess`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Tessellation.html#TauCeti.isTessellation_voronoiTess)). The cells are face-to-face ([`isFaceToFace_voronoiTess`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Tessellation.html#TauCeti.isFaceToFace_voronoiTess)), and distinct points have distinct cells.
- **Avoidance probabilities for Poisson hyperplanes** — a bounded convex set `K` is hit by no hyperplane with probability `exp(-γ ∫ w_K dφ)`. For a ball of radius `r` this is `exp(-2γr)` under every directional law ([`poissonHyperplane_avoid`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.poissonHyperplane_avoid)). On average `γ ∫ |⟪u, v⟫| φ(dv)` hyperplanes cross `[0, u]` ([`poissonHyperplane_hitSegment`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.poissonHyperplane_hitSegment)).
- **Poisson–Voronoi containment** — once the origin is added to the points, a set `K` lies in the cell of the origin with probability `exp(-γ μ(D(K)))`, where `D(K)` is its Voronoi flower. It holds for any σ-finite intensity on a standard Borel normed group ([`poissonVoronoi_containment`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_containment)).
- **The Poisson–Voronoi inball** — with Lebesgue intensity `γ` in dimension `d`, the ball `B(0, r)` lies in the cell of the origin with probability `exp(-γ κ_d (2r)^d)` ([`poissonVoronoi_inball`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Voronoi.html#TauCeti.poissonVoronoi_inball)).
- **General position of Poisson flats** — almost surely, distinct flats of a stationary Poisson `k`-flat process are disjoint when `2k < d` ([`poissonFlat_disjoint`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Flat.html#TauCeti.poissonFlat_disjoint)). When the directional distribution has no atoms, no two are translates ([`poissonFlat_not_translate`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Flat.html#TauCeti.poissonFlat_not_translate)). These are two of the three clauses of Schneider–Weil, Theorem 4.4.5.

### Notable definitions and infrastructure

- **Tessellations and their faces** — a locally finite set of compact convex cells with nonempty interiors that cover the space and have disjoint interiors. It comes with `k`-faces, face-to-face and normal tessellations and incidence numbers, and its cells are polytopes. Every random tessellation of Layers 2–6 will take values in these ([`IsTessellation`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Tessellation/Basic.html#TauCeti.IsTessellation)).
- **The hyperplane intensity measure** — `γ (φ ⊗ λ)` on the parameters `(u, τ)`. Every hyperplane formula of Layers 4–5 integrates against it. Its flat analogue `γ (ρ ⊗ λ)` is now [`flatIntensity`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Flat.html#TauCeti.flatIntensity) ([`hyperplaneIntensity`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Hyperplane.html#TauCeti.hyperplaneIntensity)).
- **The Voronoi flower** — the union of the open balls `B°(x, ‖x‖)` over `x ∈ K`. A set lies in the cell of the origin exactly when the flower holds no other point, which turns containment into a void probability ([`voronoiFlower`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower)).

### Roadmap coverage

- **Layer 1** is partial in one small point. §1.1 has every definition except the translate of a cell, and it has the polytope lemma. §1.2 is done. Of the checks, the integer and strip examples are formalised; the `ℤ²` lattice, unit squares and bricks are not.
- **Layer 4** is partial. §4.2 is done. §4.1 has the intensity measure and two general-position clauses, but neither the mean content `γ λ(B)` nor the clause on direction spaces. §4.3 has only the zonoid support function.
- **Layer 6** is partial. §6.2 is done, while §6.1 (the tessellation and its typical cell), §6.3 (Blaschke–Petkantschin and the vertex intensity) and §6.4 (the planar and spatial values) have not started.
- **Layers 2, 3 and 5** are untouched. The tree has no face measures, face intensities, zero-cell law, mean incidence numbers or hyperplane tessellation.

## The frontier

- **Random tessellations and typical faces** (§2.1–2.2): face counting measures, random and stationary tessellations, face intensities and the zero cell. §1.1 is now in place, so this is unblocked, apart from the translate of a cell. The compact-set σ-algebra, [`compactsMeasurableSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/BorelSpace/NonemptyCompacts.html#TauCeti.compactsMeasurableSpace), exists.
- **The Poisson–Voronoi tessellation** (§6.1): show that a stationary Poisson process is almost surely closed, discrete and of full convex hull, so the Voronoi tessellation theorem applies, and define its typical cell. This needs §2.1.
- **The rest of §4.1**: the mean content `γ λ(B)` of a Poisson flat process in a convex window, and the general position of the direction spaces when the directional distribution is absolutely continuous.
- **The associated zonoid and intersection densities** (§4.3): the zonoid `Π`, the intersection densities and `γ_k = V_k(Π)`. The route is through intrinsic volumes of zonoids and the multivariate Mecke equation.
- **The Poisson hyperplane tessellation** (§5.1): the cells of a nondegenerate stationary Poisson hyperplane process form a random tessellation in general position. This needs §2.1; §1.1 and §4.2 are done.
