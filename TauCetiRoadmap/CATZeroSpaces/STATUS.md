<!--tauceti-status:v1 {"roadmap":"CATZeroSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Berg–Nikolaev quadrilateral characterization of CAT(0) (isCATZeroSpace_iff_quadrilateral), in particular Sato's converse","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.4: quadratic barycentres on complete non-proper CAT(0) spaces, and the Lipschitz bound for weighted finite minimizers","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the flat strip theorem (5.2)","state":"partial"},{"id":"Layer 6","remaining":"L² products, normed spaces via the parallelogram law, the positive definite cone","state":"untouched"}],"readme_sha":"1ea3340a304e3392a95ad7bba528761c5775fea9cec23ac2460ebd0a7fea0d41","roadmap":"CATZeroSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CATZeroSpaces

This file documents the status of the CATZeroSpaces roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached: the Bruhat–Tits fixed point theorem (Layer 4) is proved, and the geodesics layer (Layer 2) is done. Layers 1, 3 and 5 are each done except for one item: the quadrilateral characterization, barycentres on non-proper complete spaces and the flat strip theorem. Nothing has begun on the examples layer (Layer 6).

### Named results

- **The Bruhat–Tits fixed point theorem**: a group acting by isometries on a complete CAT(0) metric space with a bounded orbit fixes a point, namely the circumcentre of that orbit. [`exists_forall_smul_eq_of_isBounded_orbit`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Circumcenter.html#TauCeti.exists_forall_smul_eq_of_isBounded_orbit)
- **Existence and uniqueness of circumcentres**: in a complete CAT(0) metric space a nonempty bounded set has exactly one centre of a smallest enclosing ball. [`existsUnique_circumcenter`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Circumcenter.html#TauCeti.existsUnique_circumcenter)
- **Nearest-point projections**: in a CAT(0) metric space every point has exactly one nearest point in a nonempty complete geodesically convex set. That point is characterized by the Pythagoras inequality d(y, p)² + d(p, q)² ≤ d(y, q)², and projection is 1-Lipschitz. [`existsUnique_isMinOn_dist`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Projection.html#TauCeti.existsUnique_isMinOn_dist), [`isMinOn_dist_iff_forall_dist_sq_add_dist_sq_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Projection.html#TauCeti.isMinOn_dist_iff_forall_dist_sq_add_dist_sq_le)
- **The comparison-triangle characterization**: a geodesic space is CAT(0) exactly when points on two sides of a triangle are no farther apart than the corresponding points of its Euclidean comparison triangle. [`isCATZeroSpace_iff_comparison`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Comparison.html#TauCeti.isCATZeroSpace_iff_comparison)
- **Reshetnyak's quadruple inequality**: any four points satisfy d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2 d(x₁, x₂) d(x₃, x₄). It drives the Lipschitz bound for projections and the flat rectangle theorem. [`IsCATZeroSpace.dist_sq_add_dist_sq_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero.html#TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le)

### Notable definitions and infrastructure

- **Geodesically convex sets** are subsets of a metric space that contain every geodesic segment between their points. In strictly convex normed spaces they coincide with convex sets. They are where projections and minimizers live. [`IsGeodesicallyConvexSet`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/GeodesicallyConvex.html#TauCeti.IsGeodesicallyConvexSet)
- **The minimizer theorem**: on a nonempty complete geodesically convex set of a geodesic space, a lower semicontinuous, midpoint strongly convex function attains its minimum, and no lower bound needs to be assumed. Together with the [variance inequality](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/Minimizer.html#IsMinOn.add_mul_dist_sq_le), it is the single engine behind circumcentres and projections, and the intended route to barycentres. [`exists_isMinOn_of_midpoint`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/Minimizer.html#TauCeti.exists_isMinOn_of_midpoint)
- **Geodesics from midpoints**: a complete space in which any two points have a metric midpoint is geodesic, by dyadic limits. This gives the [three midpoint forms of CAT(0)](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/Midpoint.html#TauCeti.isCATZeroSpace_tfae), Bruhat and Tits's original CN condition among them. [`IsGeodesicSpace.of_exists_midpoint`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Length/Dyadic.html#TauCeti.IsGeodesicSpace.of_exists_midpoint)

### Roadmap coverage

**Done:**
- Layer 2 (Busemann convexity, uniqueness of geodesics, contractibility).
- Layer 4 (circumcentres and the fixed point theorem).

**Partial:**
- Layer 1: the midpoint (1.1) and comparison-triangle (1.2) characterizations and Reshetnyak's inequality are proved. The Berg–Nikolaev quadrilateral characterization is not in the index.
- Layer 3: geodesically convex sets (3.1), minimizers (3.2) and projections (3.3) are done. Section 3.4 is open. Tau Ceti has quadratic barycentres only on proper spaces, through [`exists_isFrechetBarycenter`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/Basic.html#TauCeti.exists_isFrechetBarycenter). The index has neither existence on complete non-proper CAT(0) spaces nor the Lipschitz bound for weighted finite minimizers.
- Layer 5: flat rectangles (5.1) are proved. The flat strip theorem (5.2) is not.

**Untouched:**
- Layer 6: the L² product, the normed-space characterization and the positive definite cone.

## The frontier

- **The flat strip theorem (5.2)**: every ingredient on the route is now in place, namely Busemann convexity, geodesically convex sets and the Pythagoras inequality for nearest points. The quadrilateral inequality it uses is Reshetnyak's inequality plus 2ab ≤ a² + b². What remains is the convex-bounded-function argument and the final squeeze.
- **Barycentres in complete spaces (3.4)**: apply the minimizer theorem to the quadratic Fréchet functional. Its strong convexity along geodesics is already in Tau Ceti as [`IsGeodesicSegment.frechetPower_two_add_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.html#TauCeti.IsGeodesicSegment.frechetPower_two_add_le). The finite Lipschitz bound follows from the variance inequality and Reshetnyak's inequality.
- **The quadrilateral characterization (1.3)**: the forward direction is immediate from Reshetnyak's inequality. The converse is Sato's midpoint argument and remains to be written.
- **Products and normed spaces (6.1, 6.2)**: these depend on nothing else in the roadmap.
- **The positive definite cone (6.3)**: the affine-invariant distance [`Matrix.riemDist`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/AffineInvariantDistance.html#Matrix.riemDist) exists with its symmetry and invariances. The index shows no triangle inequality, geodesic statement or semiparallelogram law for it, and these come from Layer 7 of OperatorMonotoneFunctionsAndMatrixMeans. They are the blocker.
