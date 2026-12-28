<!--tauceti-status:v1 {"roadmap":"GlobalHolomorphicFunctions","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Looman–Menchoff theorem (balanced-rectangle estimate and density step) and the packaged local Laurent decomposition headline","state":"partial"},{"id":"Layer 1","remaining":"the genus API of 1.3 and the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed disk of 1.1","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"boundary noncontinuation exists_holomorphic_no_meromorphic_boundary_germ (3.2) and the whole-overlap zero-set construction (3.3)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 6","remaining":"reciprocal-Gamma and shifted-sine products, theta products (6.2), approximation examples (6.3), logarithmic-derivative examples (6.5)","state":"partial"},{"id":"Layer 7","remaining":"the coordinate worked examples of 7.3","state":"partial"}],"readme_sha":"8c06a86be2932d8174c7ff438525906bad94f41c2a74f4aac6854e811530faec","roadmap":"GlobalHolomorphicFunctions","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: GlobalHolomorphicFunctions

This file documents the status of the GlobalHolomorphicFunctions roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's three main theorem groups hold on an arbitrary open Ω ⊆ ℂ: Runge approximation, the placement of zeros and singularities, and global ∂̄ with Cousin I. Layers 2 and 4 are done. Every other layer is partial, each missing specific targets: the Looman–Menchoff theorem, the genus API, boundary noncontinuation, and several product and worked examples.

### Named results

- **Runge's theorem** — every function holomorphic near a compact K ⊆ Ω is a uniform limit on K of functions holomorphic on Ω [exactly when no component of Ω \ K is relatively compact in Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Approximation.html#TauCeti.isRungeCompactPair_iff_approximation). Zero-free, jet-interpolating and rational variants are also proved.
- **The Weierstrass theorem on open sets** — for any multiplicities supported on a set closed and discrete in Ω, [some holomorphic function on Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_with_zero_orders) vanishes to exactly those orders. As a consequence, [every meromorphic function is a quotient of holomorphic ones](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_quotient) off a discrete set.
- **The Mittag-Leffler theorem for isolated singularities** — on any Ω, open or not, singular germs prescribed at the points of a relatively closed discrete set, essential singularities included, [are realised by one function holomorphic on the complement](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/MittagLeffler.html#TauCeti.exists_holomorphic_prescribed_isolated_singularities).
- **The additive Cousin theorem** — for an arbitrary open cover of an open plane set, [every holomorphic additive cocycle is a coboundary](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Cousin.html#TauCeti.exists_differentiableOn_sub_eq_of_cocycle).
- **The full-boundary Cauchy–Pompeiu formula** — a real C¹ function is recovered from its boundary Cauchy integral and the area integral of ∂̄f against the Cauchy kernel, [for cycles with winding number one on the region and zero off it](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pompeiu/Cycle.html#TauCeti.cauchyPompeiu).

### Notable definitions and infrastructure

- **Runge compact pairs** ([`IsRungeCompactPair`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/CompactPair.html#TauCeti.IsRungeCompactPair)). The divisor and ∂̄ constructions are patched together along exhaustions by such pairs.
- **The function space H(U) with its metric and derivative.** The [comparison metric of compact convergence](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Metric.html#CompactExhaustion.compactConvergenceDist) gives H(U) [a complete metric](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Metric.html#TauCeti.HolomorphicFunctions.completeSpace_metricSpace) inducing its native uniformity. [Differentiation](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Deriv.html#TauCeti.HolomorphicFunctions.derivCLM) is a continuous linear endomorphism of H(U), with the Leibniz and chain rules, so finite jets are continuous.
- **The algebra O(K)** ([`holomorphicRestrictions`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Germ/HolomorphicRestrictions/Basic.html#TauCeti.holomorphicRestrictions)) of restrictions to K of functions holomorphic near K. It turns Runge's theorem into a density statement.

### Roadmap coverage

- **Layers 2 and 4** are done. Layer 2 was completed by the derivative map of 2.2.
- **Layer 7** is done except for the coordinate worked examples of 7.3.
- **Layer 3** has the divisor realization of 3.1. Boundary noncontinuation (3.2) and the whole-overlap construction (3.3) are not found in the tree.
- **Layer 1** has the primary-factor derivative and logarithmic-derivative identities and the locally uniform convergence of logarithmic derivatives of products. It also has the weighted genus-one products of 1.2. Two pieces are not found. One is the genus of a zero list (1.3). The other is the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed disk; only a linear global bound is present.
- **Layer 6** is partial. Present: the Cauchy–Pompeiu formula (6.4), and from 6.1 the cosine product, the cotangent convergence and the tangent expansion. Missing: the reciprocal-Gamma and shifted-sine products, and 6.2, 6.3 and 6.5.
- **Layer 0** is partial. The Looman–Menchoff theorem is not proved. Its Baire step is in place: a function that fails to be holomorphic has [a nonzero rectangle integral](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LoomanMenchoff.html#IsOpen.exists_rectangle_wedgeIntegral_add_ne_zero_of_not_differentiableOn) inside a box with uniform increment bounds. The packaged Laurent decomposition headline is also not found.

## The frontier

- **The Looman–Menchoff theorem (Layer 0.2).** Two steps remain. One is the balanced-rectangle estimate, proved through Lipschitz interpolation on closed slices. The other is the density argument that forces the nonzero rectangle integral already obtained to vanish. These steps would give holomorphy from continuity plus the Cauchy–Riemann equations for the coordinate partials.
- **Boundary noncontinuation (Layer 3.2).** A holomorphic function on Ω that has no meromorphic continuation through any boundary branch. The prescribed-zero theorem and the [boundary-accumulation lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/BoundaryAccumulation.html#TauCeti.frequently_mem_inter_connectedComponentIn_of_forall_exists_dist_lt) are in place. 3.3's whole-overlap construction follows the same route.
- **The genus API (Layer 1.3).** Still to prove: the least admissible constant genus, its invariance under permutation and finite insertion, and its equivalence with absolute locally uniform convergence. The closed-disk bound of 1.1 is a short addition beside it.
- **Layer 6 products and examples.** Still to prove: the reciprocal-Gamma and shifted-sine products, the theta-type products of 6.2, the approximation examples of 6.3 and the logarithmic-derivative examples of 6.5.
- **The Laurent headline and the coordinate examples (Layers 0.4 and 7.3).** The Laurent decomposition needs only packaging. The monomial Wirtinger formulas and polar disk moments are routine.
