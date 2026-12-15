<!--tauceti-status:v1 {"roadmap":"SteinFunctionAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the compact-hull criterion (Lemma 0.2), the Stein API of Proposition 0.4, and the C^* annulus check","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"b6118c8c3d201d44d01aaebb5e248d7a6ac3bd4b01e313de0e8b424390997ae7","roadmap":"SteinFunctionAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SteinFunctionAlgebras

This file documents the status of the SteinFunctionAlgebras roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the first report on this roadmap. The only work it records is a set of explicit holomorphic-hull computations in Layer 0 (SF0). These cover the roadmap's ball, sphere, polydisc and point checks. The reports so far do not establish SF0's general statements, nor any of the embedding, character, automatic-holomorphy, Cousin II or reconstruction layers (SF1–SF5).

### Named results

- **The convex-hull bound for holomorphic hulls**: in a complex normed space, the holomorphic hull of any set lies in its closed real convex hull, so every closed convex set equals its own hull ([`TauCeti.mholomorphicHull_subset_closedConvexHull`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.mholomorphicHull_subset_closedConvexHull), [`Convex.mholomorphicHull_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#Convex.mholomorphicHull_eq)).
- **The hull of a sphere**: in a nontrivial complex normed space, the hull of a sphere is the closed ball it bounds. This is the maximum-principle check of SF0 ([`TauCeti.mholomorphicHull_sphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.mholomorphicHull_sphere)).
- **Hulls of balls and polydiscs**: a closed ball is its own hull, and so is a finite product of closed balls, in particular a closed polydisc in `ι → ℂ` ([`TauCeti.mholomorphicHull_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.mholomorphicHull_closedBall), [`TauCeti.mholomorphicHull_pi_closedBall`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.mholomorphicHull_pi_closedBall)).
- **Points are hull-convex on Stein manifolds**: on any Stein manifold, the hull of a singleton is that singleton ([`TauCeti.mholomorphicHull_singleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.mholomorphicHull_singleton)).
- **Hulls relative to a planar domain**: for an open `Ω ⊆ ℂ`, the `Ω`-hull of a closed convex set is its intersection with `Ω`, and the real axis is its own hull under entire functions ([`Convex.holomorphicHull_eq_inter`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#Convex.holomorphicHull_eq_inter), [`TauCeti.holomorphicHull_univ_range_ofReal`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Stein/Hull.html#TauCeti.holomorphicHull_univ_range_ofReal)).

### Roadmap coverage

SF0 is partial. Its hull checks for balls, spheres, polydiscs and points have landed (TauCeti#55029). The compact-hull criterion (Lemma 0.2) and the basic Stein API of Proposition 0.4 are not established in the reports so far. These cover Hausdorffness, Stein-ness of normed spaces and of zero-dimensional manifolds, and finiteness of compact Stein manifolds. The `ℂ^*` annulus check is also not established. SF1 through SF5 are unassessed: no work on them appears in the material available to this report. That material covers the Remmert–Narasimhan embedding, Hadamard division and the character theorem, automatic holomorphy, the Cousin II criterion and Gelfand reconstruction.

## The frontier

- **The compact-hull criterion (Lemma 0.2)**: for nonempty compact `K`, membership in the hull is the sup-norm inequality. Closedness, monotonicity and idempotence of the hull complete SF0.1. This is elementary, and nothing blocks it.
- **The basic Stein API (Proposition 0.4)**: Hausdorffness from the Stein predicate, the zero-dimensional case, and finiteness of compact Stein manifolds through the maximum modulus principle. The `ℂ^*` annulus check sits alongside it.
- **Hadamard division and characters of `O(ℂ^N)` (Lemmas 2.0–2.1)**: these depend only on Mathlib's calculus and Tau Ceti's structure sheaf, not on the embedding theorem. They could therefore start before SF1.
- **The Remmert–Narasimhan embedding (Theorem 1.1)**: the main analytic input for SF2, SF3 and SF5. It needs RealAnalyticGeometry R3.1's plurisubharmonic exhaustion, Oka–Weil approximation and jet interpolation on a general Stein manifold. It also generalizes the §4.1 tube construction.
- **The Cousin II criterion (Theorem 4.4)**: independent of SF1–SF3, but stated against ComplexKahlerGeometry K4.P's exponential sequence and first Chern class and Cartan's theorem B. It waits on those suppliers.
