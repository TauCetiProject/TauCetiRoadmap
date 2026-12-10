# Progress log: RandomTessellations

An append-only record of what landed on the RandomTessellations roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1285552500b68d270f12fc412c00fabbc12a831e","prs":[56015],"roadmap":"RandomTessellations","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
## RandomTessellations: 2026-12-09 to 2026-12-09 (`1285552` to `03c4c88`)

The first work on this roadmap is the geometric half of the Poisson–Voronoi containment probabilities (§6.2). The [Voronoi flower](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower) of a set `K` is the union of the open balls `B°(x, ‖x‖)` over `x ∈ K`, the region that must be free of Poisson points for `K` to lie in the cell of the origin. The headline is [the flower of a ball](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.voronoiFlower_closedBall): the flower of the closed ball of radius `r` about the origin is the open ball of radius `2r` with the origin removed, for every real `r` and in any real normed space, not only in `ℝ^d`. A companion result gives the [measure of that flower](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Flower.html#TauCeti.measure_voronoiFlower_closedBall) as the measure of the ball of radius `2r`, for any measure that gives the origin no mass (TauCeti#56015). The rest of the work is basic API: membership criteria, openness, monotonicity, and the flower of a point, of the empty set and of a union.

The probabilistic statements of §6.2 have not landed yet: neither the containment probability `exp(-γ |D(K)|)` nor the inball probability `exp(-γ κ_d (2r)^d)`. Both still need the Poisson void probabilities. Nothing has landed yet for Layers 1–5 or for the rest of Layer 6.
