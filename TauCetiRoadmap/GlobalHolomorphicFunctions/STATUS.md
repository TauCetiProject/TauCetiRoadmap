<!--tauceti-status:v1 {"roadmap":"GlobalHolomorphicFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Looman–Menchoff criterion, the packaged exists_laurent_decomposition headline, and confirmation of the Cauchy–Green items","state":"partial"},{"id":"Layer 1","remaining":"derivative identities of the primary factors (1.1) and the genus criterion with logarithmic derivatives (1.3) are not established in the supplied material","state":"partial"},{"id":"Layer 2","remaining":"explicit comparison metric on the compact-open algebra H(U) and continuity of differentiation","state":"partial"},{"id":"Layer 3","remaining":"boundary noncontinuation exists_holomorphic_no_meromorphic_boundary_germ and the whole-overlap zero-set construction","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 6","remaining":"reciprocal-Gamma and shifted-sine products, theta products (6.2), approximation examples (6.3), logarithmic-derivative examples (6.5)","state":"partial"},{"id":"Layer 7","remaining":"the coordinate worked examples of 7.3","state":"partial"}],"readme_sha":"8c06a86be2932d8174c7ff438525906bad94f41c2a74f4aac6854e811530faec","roadmap":"GlobalHolomorphicFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GlobalHolomorphicFunctions

This file documents the status of the GlobalHolomorphicFunctions roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three of the roadmap's main theorem groups now hold on an arbitrary open Ω ⊆ ℂ: Runge approximation, the placement of zeros and singularities, and global ∂̄ with Cousin I. Layer 4 is done. Layers 2, 3, 6 and 7 are partial, each missing named targets: the H(U) metric, boundary noncontinuation, several worked examples, and Layer 7's coordinate examples. Layers 0 and 1 still lack Looman–Menchoff and some product-calculus items.

### Named results

- **The Weierstrass theorem on open sets** — for any multiplicities supported on a set closed and discrete in Ω, [some holomorphic function on Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_with_zero_orders) vanishes to exactly those orders. The integer version gives [a meromorphic function with any prescribed divisor](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_meromorphic_with_divisor), and hence [every meromorphic function is a quotient of holomorphic ones](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_quotient) off a discrete set.
- **The Mittag-Leffler theorem for isolated singularities** — on any Ω, open or not, singular germs prescribed at the points of a relatively closed discrete set, essential singularities included, [are realised by one function holomorphic on the complement](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/MittagLeffler.html#TauCeti.exists_holomorphic_prescribed_isolated_singularities).
- **Runge's theorem** — every function holomorphic near a compact K ⊆ Ω is a uniform limit on K of functions holomorphic on Ω [exactly when no component of Ω \ K is relatively compact in Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Approximation.html#TauCeti.isRungeCompactPair_iff_approximation). Zero-free, jet-interpolating and rational variants are also proved.
- **The additive Cousin theorem** — for an arbitrary open cover of an open plane set, [every holomorphic additive cocycle is a coboundary](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Cousin.html#TauCeti.exists_differentiableOn_sub_eq_of_cocycle).
- **The full-boundary Cauchy–Pompeiu formula** — a real C¹ function is recovered from its boundary Cauchy integral and the area integral of ∂̄f against the Cauchy kernel. It is proved [for cycles with winding number one on the region and zero off it](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pompeiu/Cycle.html#TauCeti.cauchyPompeiu), and in particular [on finitely connected Jordan regions](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pompeiu/Jordan.html#TauCeti.cauchyPompeiu_jordanBoundaryCycle).

### Notable definitions and infrastructure

- **Runge compact pairs** ([`IsRungeCompactPair`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/CompactPair.html#TauCeti.IsRungeCompactPair)) and the [finite-rank Runge operator](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Parameter.html#TauCeti.exists_finite_rank_runge_operator_with_param). Its approximants depend linearly on point values, so smooth dependence on parameters survives. The divisor and ∂̄ constructions patch along exhaustions by such pairs.
- **The algebra O(K)** ([`holomorphicRestrictions`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Germ/HolomorphicRestrictions/Basic.html#TauCeti.holomorphicRestrictions)) consists of the restrictions to K of functions holomorphic near K. It turns Runge's theorem into a density statement, and it is neither open nor closed in C(K).
- **The oriented boundary cycle of a Jordan region with holes** ([`jordanBoundaryCycle`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/Jordan.html#TauCeti.Contour.jordanBoundaryCycle)). Its trace and winding numbers are identified, so cycle theorems apply to concrete regions.

### Roadmap coverage

- **Layer 4** is done: the holomorphic-quotient corollary has joined both Mittag-Leffler theorems.
- **Layer 7** is done except for the coordinate worked examples of 7.3. Present: [global ∂̄ solvability on an arbitrary open set](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Wirtinger/DolbeaultLemma.html#IsOpen.exists_contDiffOn_conjWirtingerDeriv_apply_one_eq) for Cⁿ data, the affine solution space, closed completion, two-form exactness with [vanishing de Rham cohomology in degrees ≥ 2](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/OpenPlane.html#TauCeti.subsingleton_deRhamCohomology_opens_complex_of_two_le), and Cousin I.
- **Layer 3** has its divisor realization done (3.1). The boundary-noncontinuation theorem of 3.2 and the whole-overlap construction of 3.3 are missing.
- **Layer 2** is done except for 2.2: no explicit metric on H(U) and no continuity of differentiation.
- **Layer 6** is partial. Done: the Cauchy–Pompeiu formula (6.4), and from 6.1 the cosine product, the cotangent convergence and the tangent expansion. Missing: the reciprocal-Gamma and shifted-sine products, and 6.2, 6.3 and 6.5.
- **Layer 1** now has the weighted genus-one products of 1.2. The derivative identities of 1.1 and the genus criterion of 1.3 are not established in the supplied material.
- **Layer 0** is partial. Looman–Menchoff and the packaged Laurent headline are missing.

## The frontier

- **Boundary noncontinuation (Layer 3.2).** A holomorphic f on Ω with no meromorphic continuation through any boundary branch. The prescribed-zero theorem and the [boundary-accumulation lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/BoundaryAccumulation.html#TauCeti.frequently_mem_inter_connectedComponentIn_of_forall_exists_dist_lt) are in place. What remains is the zero-set construction and the identity-theorem argument; 3.3's dense-boundary variant follows the same route.
- **The comparison metric on H(U) (Layer 2.2).** What remains is the explicit exhaustion metric inducing the compact-open uniformity, and continuity of differentiation; it has no prerequisites.
- **Layer 6 products and examples.** Still to prove: the reciprocal-Gamma and shifted-sine products, the theta-type products of 6.2, the crescent and half-plane approximation examples of 6.3, and the logarithmic-derivative examples of 6.5.
- **Coordinate worked examples (Layer 7.3).** Explicit differentials, Wirtinger derivatives of monomials, and the disk moments by polar integration. The disk moments are so far [obtained via Stokes](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Complex/Pompeiu/DiskMoments.html#TauCeti.Examples.Pompeiu.integral_unitBall_pow_mul_conj_pow), which is Layer 6's cross-check, not Layer 7's target.
- **Looman–Menchoff and the Laurent headline (Layer 0).** The low-regularity Cauchy–Riemann criterion is independent and still open; the Laurent decomposition needs only packaging.
