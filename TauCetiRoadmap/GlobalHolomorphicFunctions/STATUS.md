<!--tauceti-status:v1 {"roadmap":"GlobalHolomorphicFunctions","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Looman–Menchoff criterion and the packaged local Laurent decomposition headline","state":"partial"},{"id":"Layer 1","remaining":"the genus API of 1.3 and the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed disk of 1.1","state":"partial"},{"id":"Layer 2","remaining":"the derivative map H(U) → H(U) and its compact-open continuity (2.2)","state":"partial"},{"id":"Layer 3","remaining":"boundary noncontinuation exists_holomorphic_no_meromorphic_boundary_germ (3.2) and the whole-overlap zero-set construction (3.3)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 6","remaining":"reciprocal-Gamma and shifted-sine products, theta products (6.2), approximation examples (6.3), logarithmic-derivative examples (6.5)","state":"partial"},{"id":"Layer 7","remaining":"the coordinate worked examples of 7.3","state":"partial"}],"readme_sha":"8c06a86be2932d8174c7ff438525906bad94f41c2a74f4aac6854e811530faec","roadmap":"GlobalHolomorphicFunctions","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: GlobalHolomorphicFunctions

This file documents the status of the GlobalHolomorphicFunctions roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's three main theorem groups hold on an arbitrary open Ω ⊆ ℂ: Runge approximation, the placement of zeros and singularities, and global ∂̄ with Cousin I. Layer 4 is done. Every other layer is partial, and each lacks specific named targets: Looman–Menchoff, the genus API, continuity of differentiation on H(U), boundary noncontinuation, several product and worked examples.

### Named results

- **The Weierstrass theorem on open sets** — for any multiplicities supported on a set closed and discrete in Ω, [some holomorphic function on Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_with_zero_orders) vanishes to exactly those orders. As a consequence, [every meromorphic function is a quotient of holomorphic ones](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_quotient) off a discrete set.
- **The Mittag-Leffler theorem for isolated singularities** — on any Ω, open or not, singular germs prescribed at the points of a relatively closed discrete set, essential singularities included, [are realised by one function holomorphic on the complement](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/MittagLeffler.html#TauCeti.exists_holomorphic_prescribed_isolated_singularities).
- **Runge's theorem** — every function holomorphic near a compact K ⊆ Ω is a uniform limit on K of functions holomorphic on Ω [exactly when no component of Ω \ K is relatively compact in Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Approximation.html#TauCeti.isRungeCompactPair_iff_approximation). Zero-free, jet-interpolating and rational variants are also proved.
- **The additive Cousin theorem** — for an arbitrary open cover of an open plane set, [every holomorphic additive cocycle is a coboundary](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Cousin.html#TauCeti.exists_differentiableOn_sub_eq_of_cocycle).
- **The full-boundary Cauchy–Pompeiu formula** — a real C¹ function is recovered from its boundary Cauchy integral and the area integral of ∂̄f against the Cauchy kernel, [for cycles with winding number one on the region and zero off it](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pompeiu/Cycle.html#TauCeti.cauchyPompeiu), and in particular [on finitely connected Jordan regions](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pompeiu/Jordan.html#TauCeti.cauchyPompeiu_jordanBoundaryCycle).

### Notable definitions and infrastructure

- **Runge compact pairs** ([`IsRungeCompactPair`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/CompactPair.html#TauCeti.IsRungeCompactPair)) and the [finite-rank Runge operator](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Parameter.html#TauCeti.exists_finite_rank_runge_operator_with_param). The divisor and ∂̄ constructions patch along exhaustions by such pairs.
- **The comparison metric of compact convergence** ([`compactConvergenceDist`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Metric.html#CompactExhaustion.compactConvergenceDist)), Σ 2^(−n−1) sₙ/(1+sₙ) along a compact exhaustion. It generates exactly the compact-open uniformity and does not depend on the exhaustion up to uniform equivalence. On H(U) it gives [a complete metric](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Metric.html#TauCeti.HolomorphicFunctions.completeSpace_metricSpace), kept as a definition so the native topology stays canonical.
- **The algebra O(K)** ([`holomorphicRestrictions`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Germ/HolomorphicRestrictions/Basic.html#TauCeti.holomorphicRestrictions)) of restrictions to K of functions holomorphic near K. It turns Runge's theorem into a density statement.

### Roadmap coverage

- **Layer 4** is done.
- **Layer 7** is done except for the coordinate worked examples of 7.3.
- **Layer 2** is done except for the derivative map of 2.2. The hull theory of 2.1 includes the comparison with the polynomial hull: [a bounded K equals its holomorphic hull in ℂ exactly when it is polynomially convex](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Hull.html#Bornology.IsBounded.holomorphicHull_univ_eq_self_iff_isPolynomiallyConvex).
- **Layer 3** has the divisor realization of 3.1. Boundary noncontinuation (3.2) and the whole-overlap construction (3.3) are missing.
- **Layer 1** has more than earlier reports recorded. The primary-factor [derivative identity for every genus](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/ElementaryFactor.html#Complex.hasDerivAt_weierstrassFactor) and its logarithmic derivative are present. So is [locally uniform convergence of logarithmic derivatives](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LogDerivUniformlyOn.html#TendstoLocallyUniformlyOn.logDeriv) of convergent products, and the weighted genus-one products of 1.2. Two pieces are not found. One is the genus of a zero list (1.3). The other is the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed disk; only a linear global bound is present.
- **Layer 6** is partial. Present: the Cauchy–Pompeiu formula (6.4), and from 6.1 the cosine product, the cotangent convergence and the tangent expansion. Missing: the reciprocal-Gamma and shifted-sine products, and 6.2, 6.3 and 6.5.
- **Layer 0** is partial. Looman–Menchoff and the packaged Laurent headline are missing.

## The frontier

- **Continuity of differentiation on H(U) (Layer 2.2).** The map f ↦ f′ as a complex-linear endomorphism of H(U), continuous for the compact-open topology. Nothing blocks it.
- **Boundary noncontinuation (Layer 3.2).** A holomorphic function on Ω that has no meromorphic continuation through any boundary branch. The prescribed-zero theorem and the [boundary-accumulation lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/BoundaryAccumulation.html#TauCeti.frequently_mem_inter_connectedComponentIn_of_forall_exists_dist_lt) are in place. 3.3's whole-overlap construction follows the same route.
- **The genus API (Layer 1.3).** Still to prove: the least admissible constant genus, its invariance under permutation and finite insertion, and its equivalence with absolute locally uniform convergence. The closed-disk bound of 1.1 is a short addition beside it.
- **Layer 6 products and examples.** Still to prove: the reciprocal-Gamma and shifted-sine products, the theta-type products of 6.2, the approximation examples of 6.3 and the logarithmic-derivative examples of 6.5.
- **Looman–Menchoff, the Laurent headline and the coordinate examples (Layers 0 and 7.3).** Looman–Menchoff is independent of everything else; the Laurent decomposition needs only packaging; the monomial Wirtinger formulas and polar disk moments are routine.
