<!--tauceti-status:v1 {"roadmap":"SphericalCodesAndKissingNumbers","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the linear programming bound 2.1 and its equality case 2.2, via the reproducing property from SpecialFunctionsHigherSpheres","state":"untouched"},{"id":"Layer 3","remaining":"kissing numbers 6, 240, 196560; lower bounds for 8 and 24 follow from Layer 1.2, upper bounds need 2.1","state":"untouched"},{"id":"Layer 4","remaining":"inner-product values and counts for codes of 240 points in R^8 and 196560 in R^24, from 2.2","state":"untouched"}],"readme_sha":"5d9be04685166ac45367e41e3677ae15d5bfd8088b85f2da2d9a41624466e782","roadmap":"SphericalCodesAndKissingNumbers","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SphericalCodesAndKissingNumbers

This file documents the status of the SphericalCodesAndKissingNumbers roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: spherical codes, kissing configurations, and the passage from lattice minimal vectors to codes. The linear programming bound (Layer 2), the kissing numbers of `ℝ²`, `ℝ⁸` and `ℝ²⁴` (Layer 3), and the inner-product rigidity of the optimal codes (Layer 4) have not begun.

### Named results

- **The minimal vectors of a lattice form a spherical code**: for a positive definite integral lattice of rank `n`, the nonzero minimal vectors, realised in `ℝⁿ` and scaled to unit length, form a spherical code with bound `1/2` whose size is the lattice kissing number ([`exists_isSphericalCode_card_eq_kissingNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/MinimalVectors.html#TauCeti.IntegralLattice.exists_isSphericalCode_card_eq_kissingNumber)). It is the source of the lower bounds `240` and `196560` in Layer 3.
- **Kissing configurations are halved spherical codes**: a finite set is a kissing configuration exactly when its points divided by two form a spherical code with bound `1/2` ([`isKissingConfiguration_iff_isSphericalCode_image`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.isKissingConfiguration_iff_isSphericalCode_image)). The README had planned to leave this as an inline computation. Because it is stated, each Layer 3 upper bound reduces directly to a code bound.
- **Minimal vectors are at least sixty degrees apart**: two distinct vectors of minimal norm in a positive semidefinite lattice satisfy `2B(x, y) ≤ min L`, because their difference is a nonzero lattice vector ([`two_mul_form_le_minimum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/Minimum.html#TauCeti.IntegralLattice.IsPosSemidef.two_mul_form_le_minimum)).

### Notable definitions and infrastructure

- **Spherical codes** ([`IsSphericalCode`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsSphericalCode)): finite sets of unit vectors in `ℝⁿ` whose distinct points have inner product at most `s`, for any real `s`. They cover the degenerate cases the README requires, namely the empty code and codes of at most one point when `s < −1`. Every statement in Layers 2 and 4 is phrased in terms of this definition.
- **Kissing configurations** ([`IsKissingConfiguration`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsKissingConfiguration)): sets of points of norm `2` that are pairwise at distance at least `2`. These are the objects whose largest size Layer 3 determines.

### Roadmap coverage

Layer 1 is done: both of its milestones, 1.1 (the definitions) and 1.2 (minimal vectors to codes), are proved, and the halving correspondence is stated as well. Layers 2, 3 and 4 are untouched. No linear programming bound, equality case, kissing number of `ℝⁿ` or inner-product count has landed.

## The frontier

- **The linear programming bound (2.1).** Prove that a spherical code in `ℝⁿ`, `n ≥ 2`, has at most `h(1)/c_0` points when `h` has nonnegative zonal coefficients, `c_0 > 0`, and `h ≤ 0` on `[−1, s]`. The proof rests on the zonal polynomials, the zonal harmonics and their reproducing property on the sphere, which are owned by SpecialFunctionsHigherSpheres. Everything in Layers 3 and 4 depends on this bound.
- **Lower bounds in dimensions 8 and 24.** These halves of 3.2 and 3.3 are now within reach without Layer 2. Applying the minimal-vectors theorem to Tau Ceti's `E₈` and Leech lattices, whose kissing numbers and positive definiteness are already in the library, and doubling, gives kissing configurations of sizes `240` and `196560`.
- **The kissing number of the plane (3.1).** The hexagon gives `6`. The upper bound is 2.1 applied with `h(t) = (t + 1)(t + 1/2)²(t − 1/2)`, whose Chebyshev expansion is printed in the README.
- **The equality case (2.2).** A code that attains `h(1)/c_0` has `h(⟨x, y⟩) = 0` for distinct points, and its zonal sums vanish. This uses the same positivity argument as 2.1 and is the prerequisite for Layer 4.
- **Upper bounds `240` and `196560`, and rigidity (3.2, 3.3, Layer 4).** These are 2.1 and 2.2 applied with the explicit polynomials and the exact zonal coefficients given in the README. Nothing beyond Layer 2 blocks them.
