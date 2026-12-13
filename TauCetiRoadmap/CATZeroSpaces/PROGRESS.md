# Progress log: CATZeroSpaces

An append-only record of what landed on the CATZeroSpaces roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"bcc686ba1b6b3512883ca021d335aa42b0c60cdb","prs":[54907],"roadmap":"CATZeroSpaces","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
## CATZeroSpaces: 2026-12-07 to 2026-12-07 (`bcc686b` to `361a4da`)

The first work on this roadmap proves [Reshetnyak's quadruple inequality](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero.html#TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le): in a CAT(0) space any four points satisfy d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2 d(x₁, x₂) d(x₃, x₄) (TauCeti#54907). Later steps of the roadmap rely on it: the Lipschitz bound for nearest points, the contraction bound for barycentres, flat rectangles, and the easy direction of the Berg–Nikolaev quadrilateral characterization.

The same pull request completes the geodesics layer. [Busemann convexity](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Geodesic.html#TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace) bounds the distance between two geodesic segments at time t by the weighted average (1 − t) d(x, x′) + t d(y, y′) of their endpoint distances. Its corollary, [uniqueness of geodesic segments](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Geodesic.html#TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace), says two segments with the same endpoints agree on [0, 1] in a metric space and are at distance zero in a pseudometric one. With these comes an [instance](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Contractible.html#TauCeti.IsCATZeroSpace.contractibleSpace) making every nonempty CAT(0) space contractible. The rest of Layer 1 is still open: the midpoint and comparison-triangle characterizations and the quadrilateral characterization itself.
