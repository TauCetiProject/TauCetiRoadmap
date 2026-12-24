<!--tauceti-status:v1 {"roadmap":"CATZeroSpaces","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.4: the Lipschitz bound for weighted finite minimizers (sum_mul_dist_le_of_isMinOn)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3: the positive definite cone as a complete CAT(0) space under riemDist, blocked on OperatorMonotoneFunctionsAndMatrixMeans Layer 7","state":"partial"}],"readme_sha":"1ea3340a304e3392a95ad7bba528761c5775fea9cec23ac2460ebd0a7fea0d41","roadmap":"CATZeroSpaces","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: CATZeroSpaces

This file documents the status of the CATZeroSpaces roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem of the roadmap is now proved: all three definitions of CAT(0) agree, the Bruhat–Tits fixed point theorem holds, barycentres exist on complete spaces, and the flat strip theorem is proved. Layers 1, 2, 4 and 5 are done. Two items are left: the Lipschitz bound for weighted finite minimizers in Layer 3, and the positive definite cone in Layer 6.

### Named results

- **The Bruhat–Tits fixed point theorem**: a group acting by isometries on a complete CAT(0) metric space with a bounded orbit fixes a point, namely the circumcentre of that orbit. [`exists_forall_smul_eq_of_isBounded_orbit`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Circumcenter.html#TauCeti.exists_forall_smul_eq_of_isBounded_orbit)
- **The flat strip theorem**: two geodesic lines at bounded distance in a CAT(0) space, after a shift of parameter, sit at the distances of two parallel lines in the plane. The proof uses no angles. [`Isometry.exists_dist_sq_eq_of_bddAbove_of_isCATZeroSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/FlatStrip.html#Isometry.exists_dist_sq_eq_of_bddAbove_of_isCATZeroSpace)
- **The Berg–Nikolaev characterization**: a geodesic space is CAT(0) exactly when, for every four points, the squared diagonals sum to at most the sum of the squared sides. Together with the [comparison-triangle form](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Comparison.html#TauCeti.isCATZeroSpace_iff_comparison) and the midpoint forms, this completes the three definitions. [`isCATZeroSpace_iff_quadrilateral`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Quadrilateral.html#TauCeti.isCATZeroSpace_iff_quadrilateral)
- **Barycentres without compactness**: on a complete CAT(0) space that need not be proper, a finite measure with finite second moment has a quadratic barycentre, and that barycentre satisfies the [variance inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.html#TauCeti.IsFrechetBarycenter.frechetPower_two_add_mul_edist_sq_le). [`exists_isFrechetBarycenter_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.html#TauCeti.exists_isFrechetBarycenter_two)
- **Nearest-point projections**: in a CAT(0) metric space every point has exactly one nearest point in a nonempty complete geodesically convex set. That point is characterized by the Pythagoras inequality, and projection is 1-Lipschitz. [`existsUnique_isMinOn_dist`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Projection.html#TauCeti.existsUnique_isMinOn_dist)

### Notable definitions and infrastructure

- **The minimizer theorem**: on a nonempty complete geodesically convex set of a geodesic space, a lower semicontinuous, midpoint strongly convex function attains its minimum. This one result produces circumcentres, projections and barycentres. [`exists_isMinOn_of_midpoint`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/Minimizer.html#TauCeti.exists_isMinOn_of_midpoint)
- **Reshetnyak's quadruple inequality**: a four-point bound that drives the Lipschitz bound for projections, flat rectangles and the easy direction of the quadrilateral characterization. [`IsCATZeroSpace.dist_sq_add_dist_sq_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero.html#TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le)
- **Geodesically convex sets**: subsets that contain every geodesic segment between their points. Projections and minimizers live on them. [`IsGeodesicallyConvexSet`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/GeodesicallyConvex.html#TauCeti.IsGeodesicallyConvexSet)

### Roadmap coverage

**Done:** Layer 1 (midpoint, comparison-triangle and quadrilateral characterizations, Reshetnyak's inequality), Layer 2 (Busemann convexity, uniqueness of geodesics, contractibility), Layer 4 (circumcentres and the fixed point theorem) and Layer 5 (flat rectangles and the flat strip theorem). **Partial:** Layer 3 is done except for the Lipschitz bound for weighted finite minimizers in 3.4; the index has no statement of it. Layer 6 has L² products (6.1) and the [normed-space characterization](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/NormedSpace.html#TauCeti.isCATZeroSpace_iff_innerProductSpaceable) (6.2), but not the positive definite cone (6.3).

## The frontier

- **The Lipschitz bound for weighted finite minimizers (3.4)**: if b and b′ minimize ∑ wᵢ d(·, xᵢ)² and ∑ wᵢ d(·, x′ᵢ)², then (∑ wᵢ) d(b, b′) ≤ ∑ wᵢ d(xᵢ, x′ᵢ). Every ingredient is in place: the variance inequality from the minimizer theorem, and Reshetnyak's inequality. Only the short calculation remains.
- **The positive definite cone (6.3)**: the affine-invariant distance [`Matrix.riemDist`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance.html#Matrix.riemDist) exists, with its symmetry and its congruence and inversion invariances. The index has no triangle inequality, geodesic statement, semiparallelogram law or completeness statement for it. Those come from Layer 7 of OperatorMonotoneFunctionsAndMatrixMeans, and they are the blocker.
