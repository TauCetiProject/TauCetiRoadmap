<!--tauceti-status:v1 {"roadmap":"CATZeroSpaces","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"1ea3340a304e3392a95ad7bba528761c5775fea9cec23ac2460ebd0a7fea0d41","roadmap":"CATZeroSpaces","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: CATZeroSpaces

This file documents the status of the CATZeroSpaces roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target of the roadmap is now proved. The three definitions of CAT(0) agree, projections and barycentres exist without compactness, the Bruhat–Tits fixed point theorem and the flat strip theorem hold, and the positive definite cone is a Hadamard space. All six layers are done.

### Named results

- **The Bruhat–Tits fixed point theorem**: a group acting by isometries on a complete CAT(0) metric space with a bounded orbit fixes a point, namely the circumcentre of that orbit. [`exists_forall_smul_eq_of_isBounded_orbit`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Circumcenter.html#TauCeti.exists_forall_smul_eq_of_isBounded_orbit)
- **The flat strip theorem**: two geodesic lines at bounded distance in a CAT(0) space, after a shift of parameter, sit at the distances of two parallel lines in the plane. The proof uses no angles. [`Isometry.exists_dist_sq_eq_of_bddAbove_of_isCATZeroSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/FlatStrip.html#Isometry.exists_dist_sq_eq_of_bddAbove_of_isCATZeroSpace)
- **The Berg–Nikolaev characterization**: a geodesic space is CAT(0) exactly when, for every four points, the squared diagonals sum to at most the sum of the squared sides. Together with the [comparison-triangle form](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Comparison.html#TauCeti.isCATZeroSpace_iff_comparison) and the midpoint forms, this completes the three definitions. [`isCATZeroSpace_iff_quadrilateral`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Quadrilateral.html#TauCeti.isCATZeroSpace_iff_quadrilateral)
- **Barycentres without compactness**: on a complete CAT(0) space that need not be proper, a finite measure with finite second moment has a quadratic barycentre satisfying the variance inequality. For finite weighted families, [minimizers are Lipschitz in the points](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Barycenter.html#IsMinOn.sum_mul_dist_le_of_isMinOn): (∑ wᵢ) d(b, b′) ≤ ∑ wᵢ d(xᵢ, x′ᵢ). [`exists_isFrechetBarycenter_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.html#TauCeti.exists_isFrechetBarycenter_two)
- **The positive definite cone is a Hadamard space**: the positive definite matrices carry a metric whose distance is the affine-invariant distance, and for it they form a complete CAT(0) space whose geodesics are the weighted geometric means. [`Matrix.exists_metricSpace_posDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance/PosDefCone.html#Matrix.exists_metricSpace_posDef)

### Notable definitions and infrastructure

- **The minimizer theorem**: on a nonempty complete geodesically convex set of a geodesic space, a lower semicontinuous, midpoint strongly convex function attains its minimum. This one result produces circumcentres, projections and barycentres. [`exists_isMinOn_of_midpoint`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/Minimizer.html#TauCeti.exists_isMinOn_of_midpoint)
- **Reshetnyak's quadruple inequality**: a four-point bound that drives the Lipschitz bounds for projections and barycentres, flat rectangles and the easy direction of the quadrilateral characterization. [`IsCATZeroSpace.dist_sq_add_dist_sq_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero.html#TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le)
- **The positive definite cone as a type**: the positive definite matrices over ℝ or ℂ, with the affine-invariant distance. It carries the metric, CAT(0) and [proper space](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance/PosDefCone.html#Matrix.PosDefCone.instProperSpace) instances, so every general theorem of the roadmap applies to it directly. [`Matrix.PosDefCone`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance/PosDefCone.html#Matrix.PosDefCone)

### Roadmap coverage

**All six layers are done.** Layer 1 has the midpoint, comparison-triangle and quadrilateral characterizations and Reshetnyak's inequality. Layer 2 has Busemann convexity, uniqueness of geodesics and contractibility. Layer 3 has the minimizer theorem, [nearest-point projections](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Projection.html#TauCeti.existsUnique_isMinOn_dist), barycentres of measures and the Lipschitz bound for weighted finite minimizers, which was the last item to land. Layer 4 has circumcentres and the fixed point theorem. For finite sums of Dirac masses, circumcentres are now identified with [Chebyshev centres](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.html#TauCeti.existsUnique_isChebyshevCenter_sum_dirac), which are unique on complete spaces. Layer 5 has flat rectangles and the flat strip theorem. Layer 6 has L² products, the [normed-space characterization](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/NormedSpace.html#TauCeti.isCATZeroSpace_iff_innerProductSpaceable) and the positive definite cone. The last report gave the cone as blocked on the affine-invariant distance's triangle inequality and semiparallelogram law. The index now holds [both](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance/NonpositiveCurvature.html#Matrix.PosDef.riemDist_wgm_sq_le), and the cone itself.

## The frontier

- **Fixed points of congruence actions**: the README's Layer 4 example, that a group of invertible matrices acting by congruence with a bounded orbit in the cone fixes a positive definite matrix, is not a target. The index has no statement of it. It needs only an isometric congruence action on `Matrix.PosDefCone`, after which the fixed point theorem applies.
- **Circumcentres in the closed convex hull**: the Bruhat–Tits fixed point theorem for buildings in ReductiveGroupsPartII also asks that the circumcentre lie in the closed convex hull of the orbit. Layer 4 does not state this, and the index does not appear to contain it.
