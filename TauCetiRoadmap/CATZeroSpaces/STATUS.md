<!--tauceti-status:v1 {"roadmap":"CATZeroSpaces","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the midpoint (1.1), comparison-triangle (1.2) and Berg–Nikolaev quadrilateral (1.3) characterizations of CAT(0)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"geodesically convex sets, the minimizer theorem, nearest-point projections, barycentres on complete spaces","state":"untouched"},{"id":"Layer 4","remaining":"existence and uniqueness of circumcentres, then the Bruhat–Tits fixed point theorem","state":"untouched"},{"id":"Layer 5","remaining":"flat rectangles (needs only Reshetnyak) and the flat strip theorem","state":"untouched"},{"id":"Layer 6","remaining":"L² products, normed spaces via the parallelogram law, the positive definite cone","state":"untouched"}],"readme_sha":"1ea3340a304e3392a95ad7bba528761c5775fea9cec23ac2460ebd0a7fea0d41","roadmap":"CATZeroSpaces","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: CATZeroSpaces

This file documents the status of the CATZeroSpaces roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, on geodesics, is done. Layer 1 is partial: Reshetnyak's quadruple inequality is proved, but none of the three characterizations of CAT(0) is. Nothing has yet landed for convex sets and barycentres, the Bruhat–Tits fixed point theorem, flatness or the examples (Layers 3–6).

### Named results

- **Reshetnyak's quadruple inequality**: in a CAT(0) pseudometric space any four points satisfy d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2 d(x₁, x₂) d(x₃, x₄). Projections, barycentres and both flatness theorems later in the roadmap depend on it. [`IsCATZeroSpace.dist_sq_add_dist_sq_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero.html#TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le)
- **Busemann convexity**: for geodesic segments γ from x to y and σ from x′ to y′, d(γ t, σ t) ≤ (1 − t) d(x, x′) + t d(y, y′) for t ∈ [0, 1]. [`IsGeodesicSegment.dist_le_of_isCATZeroSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Geodesic.html#TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace)
- **Uniqueness of geodesics**: in a CAT(0) metric space, two geodesic segments with the same endpoints agree on [0, 1]. In a pseudometric space they are at distance zero at each time. [`IsGeodesicSegment.eqOn_of_isCATZeroSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Geodesic.html#TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace)
- **Contractibility**: every nonempty CAT(0) space is contractible. This is stated as an instance. [`IsCATZeroSpace.contractibleSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Contractible.html#TauCeti.IsCATZeroSpace.contractibleSpace)

### Roadmap coverage

Layer 2 is done: both Busemann convexity (2.1), with its uniqueness corollary, and contractibility (2.2) are proved. Layer 1 is partial. Reshetnyak's inequality from 1.3 is proved, but these remain open: the equivalence of the midpoint conditions on complete spaces (1.1), the comparison-triangle characterization (1.2) and the Berg–Nikolaev quadrilateral characterization (also 1.3). Layers 3 through 6 are untouched. In Layer 3 that means geodesically convex sets, minimizers of strongly convex functions, nearest-point projections and barycentres on non-proper spaces. Layer 4 is circumcentres and the fixed point theorem, Layer 5 is flat rectangles and the flat strip theorem, and Layer 6 is products, normed spaces and the positive definite cone.

## The frontier

- **The quadrilateral characterization (1.3)**: the forward direction is now one step from Reshetnyak's inequality together with 2ab ≤ a² + b². The converse is Sato's midpoint argument and remains to be written.
- **Geodesically convex sets and the minimizer theorem (3.1, 3.2)**: the definition, the variance inequality and existence of minimizers for midpoint strongly convex functions. This is the gate for projections (3.3), barycentres (3.4) and circumcentres (4.1), so it unlocks the Bruhat–Tits fixed point theorem.
- **Flat rectangles (5.1)**: needs only Reshetnyak's inequality and the strong convexity of the squared distance, which are both now available.
- **The midpoint and comparison-triangle characterizations (1.1, 1.2)**: 1.1 builds geodesics from CN midpoints by dyadic limits. 1.2 needs Stewart's and Apollonius's identities in the plane.
- **Products and normed spaces (6.1, 6.2)**: these depend on nothing else in the roadmap. The positive definite cone (6.3) rests on Layer 7 of OperatorMonotoneFunctionsAndMatrixMeans. Whether that layer has landed is not established here.
