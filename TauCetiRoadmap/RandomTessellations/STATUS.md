<!--tauceti-status:v1 {"roadmap":"RandomTessellations","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"6.2 containment and inball probabilities (need Poisson void probabilities); 6.1 typical cell, 6.3 vertex intensity, 6.4 planar and spatial values","state":"partial"}],"readme_sha":"62741ebf8340bfe834cb30405ae3483399654aa77858c4c5503b1abf982f9ed9","roadmap":"RandomTessellations","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: RandomTessellations

This file documents the status of the RandomTessellations roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. The one piece in place is the deterministic geometry behind the Poisson–Voronoi containment probabilities (§6.2): the Voronoi flower and its exact shape for a ball. No layer is complete. Nothing has landed for Layers 1–5, so there are still no tessellations, typical cells or hyperplane processes.

### Named results

- **The Voronoi flower of a ball** — the flower of the closed ball of radius `r` about the origin is the open ball of radius `2r` with the origin removed, for every real `r` and in any real normed space ([`voronoiFlower_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower_closedBall)).
- **The measure of a ball's flower** — for any measure that gives the origin no mass, the flower of the closed ball of radius `r` has the measure of the open ball of radius `2r`. This is the volume `κ_d (2r)^d` in the planned inball probability ([`measure_voronoiFlower_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.measure_voronoiFlower_closedBall)).

### Notable definitions and infrastructure

- **The Voronoi flower** — the union of the open balls `B°(x, ‖x‖)` over `x ∈ K`. A compact `K` lies in the Voronoi cell of the origin exactly when no other point falls in this region, which turns containment into a void probability. It comes with membership criteria, openness, monotonicity and compatibility with unions ([`voronoiFlower`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower), TauCeti#56015).

### Roadmap coverage

Layer 6 is partial. Of §6.2, the flower definition and the flower-of-a-ball headline are proved, but the containment and inball probabilities are not. §§6.1, 6.3 and 6.4 (the Poisson–Voronoi tessellation and its typical cell, the vertex intensity through a Blaschke–Petkantschin formula, and the Meijering and Miles values) have not been started. Layers 1–5 are untouched. That covers deterministic tessellations and the Voronoi tessellation theorem, random tessellations with typical faces, the zero cell and Palm inversion, the mean-value relations, flat and hyperplane processes, and Poisson hyperplane tessellations.

## The frontier

- **Poisson–Voronoi containment and inball probabilities** (§6.2): prove that `K` lies in the cell of the origin with probability `exp(-γ |D(K)|)`. The inball formula `exp(-γ κ_d (2r)^d)` then follows from the flower measure above. Both need the Poisson property and its void probabilities, as local copies from SpatialPointProcessFoundations §§5.1–5.2.
- **Tessellations and the Voronoi tessellation theorem** (Layer 1): define tessellations, their faces, face-to-face and normal tessellations, and show that a locally finite set whose convex hull is all of space has Voronoi cells forming a face-to-face tessellation. This depends only on Mathlib and is the base of Layers 2, 3 and 6.
- **Random tessellations, typical faces and the zero cell** (Layer 2, §§2.1–2.3): face intensities, window independence, and the volume bias of the zero cell. These need the compact-set σ-algebra of RandomClosedSetsAndBooleanModels and the stationary intensity measures of SpatialPointProcessFoundations §7.
- **Palm inversion over the Voronoi cell** (§2.4): the inversion formula and the mean cell volume `1/γ`. They rest on the Palm probability and the refined Campbell theorem of SpatialPointProcessFoundations §8.
- **Poisson hyperplane processes** (Layer 4): the parameter-space intensity measure, the segment-hit and avoidance formulas, and the associated zonoid. This lane is independent of Layers 1–3 and is needed before any of Layer 5.
