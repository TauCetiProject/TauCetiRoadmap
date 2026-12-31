<!--tauceti-status:v1 {"roadmap":"GlobalHolomorphicFunctions","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Looman–Menchoff theorem: Cauchy–Riemann cell bound, subdivision, rectangle content and density step, and the headline","state":"partial"},{"id":"Layer 1","remaining":"the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed unit disk (1.1)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the alternative dense-boundary construction of 3.3, whose consequences appear to follow from 3.2","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 6","remaining":"reciprocal-Gamma and shifted-sine products, theta-type products (6.2), approximation examples (6.3), logarithmic-derivative examples (6.5)","state":"partial"},{"id":"Layer 7","remaining":"the coordinate worked examples of 7.3","state":"partial"}],"readme_sha":"8c06a86be2932d8174c7ff438525906bad94f41c2a74f4aac6854e811530faec","roadmap":"GlobalHolomorphicFunctions","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: GlobalHolomorphicFunctions

This file documents the status of the GlobalHolomorphicFunctions roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's main theorems hold on an arbitrary open Ω ⊆ ℂ: Runge approximation, prescribed zeros and singularities, natural boundaries, and global ∂̄ with Cousin I. Layers 2 and 4 are done. The other layers each lack specific named targets. The largest is the Looman–Menchoff theorem; the others are one estimate on primary factors, several product and worked examples, and an alternative zero-set construction.

### Named results

- **Runge's theorem** — every function holomorphic near a compact K ⊆ Ω is a uniform limit on K of functions holomorphic on Ω [exactly when no component of Ω \ K is relatively compact in Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/Approximation.html#TauCeti.isRungeCompactPair_iff_approximation). Zero-free, jet-interpolating and rational variants are also proved.
- **The Weierstrass theorem on open sets** — for any multiplicities supported on a set closed and discrete in Ω, [some holomorphic function on Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PrescribedZeros.html#TauCeti.exists_holomorphic_with_zero_orders) vanishes to exactly those orders. As a consequence, every meromorphic function is a quotient of holomorphic ones off a discrete set.
- **The Mittag-Leffler theorem for isolated singularities** — on any Ω, open or not, singular germs prescribed at the points of a relatively closed discrete set, essential singularities included, [are realised by one function holomorphic on the complement](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/MittagLeffler.html#TauCeti.exists_holomorphic_prescribed_isolated_singularities).
- **Every open set is a domain of holomorphy, branchwise** — on every open Ω some holomorphic function [has no meromorphic continuation through any boundary germ](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/NaturalBoundary.html#TauCeti.exists_holomorphic_no_meromorphic_boundary_germ), along any local branch of Ω at any point outside it.
- **The additive Cousin theorem** — for an arbitrary open cover of an open plane set, [every holomorphic additive cocycle is a coboundary](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Cousin.html#TauCeti.exists_differentiableOn_sub_eq_of_cocycle).

### Notable definitions and infrastructure

- **Runge compact pairs** ([`IsRungeCompactPair`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Runge/CompactPair.html#TauCeti.IsRungeCompactPair)). The divisor, natural-boundary and ∂̄ constructions are patched together along exhaustions by such pairs.
- **The function space H(U) with its metric and derivative.** H(U) has [a complete metric](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Metric.html#TauCeti.HolomorphicFunctions.completeSpace_metricSpace) inducing its native uniformity, and [differentiation](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Deriv.html#TauCeti.HolomorphicFunctions.derivCLM) is a continuous linear endomorphism of it, so finite jets are continuous.
- **The genus of a zero list** ([`canonicalProductGenus`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/Genus.html#Complex.canonicalProductGenus)), the least p with Σ‖aᵢ‖^−(p+1) finite. It is [equivalent to locally uniform convergence of the primary products](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/Genus.html#Complex.summable_norm_pow_inv_iff_summableLocallyUniformly), so canonical products can be taken at their natural genus.

### Roadmap coverage

- **Layers 2 and 4** are done.
- **Layer 7** is done except for the coordinate worked examples of 7.3.
- **Layer 3** has the divisor realization of 3.1 and the boundary-noncontinuation theorem of 3.2. Layer 3.3's alternative dense-boundary construction is not in the tree. Its two consequences, no continuation to a ball about a boundary point or to a connected larger domain, appear to follow from the [preconnected-domain form](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/NaturalBoundary.html#TauCeti.HasNaturalBoundary.not_eventuallyEq_of_isPreconnected) of 3.2.
- **Layer 1** is done except for the quadratic bound log‖E₁(w)‖ ≤ ‖w‖² on the closed unit disk in 1.1. The genus API of 1.3 is now present. The tree has only [a linear global bound](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/ElementaryFactor.html#Complex.log_norm_weierstrassFactor_one_le).
- **Layer 0** is done except for the Looman–Menchoff theorem of 0.2. The [Laurent decomposition on an annulus](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Laurent/Decomposition.html#DifferentiableOn.exists_laurent_decomposition) completes 0.4: the splitting is unique, and the pole order is read off the coefficients.
- **Layer 6** is partial. It has the Cauchy–Pompeiu formula of 6.4, plus the cosine product, cotangent convergence and tangent expansion from 6.1. A search found no reciprocal-Gamma or shifted-sine product, and nothing from 6.2, 6.3 or 6.5.

## The frontier

- **The Looman–Menchoff theorem (Layer 0.2).** In place: the Baire step, which finds [a nonzero rectangle integral](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LoomanMenchoff.html#IsOpen.exists_rectangle_wedgeIntegral_add_ne_zero_of_not_differentiableOn) when holomorphy fails, and the scalar slice estimates built on [gap interpolation](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Lipschitz/GapInterpolation.html#Set.gapInterpolate). Still to come: the Cauchy–Riemann cell bound |λ(R)| ≤ 20N·m(R \ E), the subdivision to arbitrary rectangles, the rectangle content with its Radon–Nikodym and density step, and the headline.
- **The closed-disk bound on E₁ (Layer 1.1).** log‖E₁(w)‖ ≤ ‖w‖² for ‖w‖ ≤ 1 follows from the sharp estimate already consumed and log(1+t) ≤ t, so it is a short addition.
- **Layer 6 products and examples.** Still to prove: the reciprocal-Gamma and shifted-sine products of 6.1, the theta, hyperbolic-sine and ratio products of 6.2, the crescent and other approximation examples of 6.3, and the logarithmic-derivative examples of 6.5.
- **The coordinate examples (Layer 7.3).** Still to prove: the exterior derivatives of i z², |z|², |z|⁴ and (log|z|)², the Wirtinger derivatives of the monomials zᵐz̄ⁿ, and the polar moments on the unit disk. All are routine.
- **The dense-boundary construction (Layer 3.3).** If the preconnected-domain theorem of 3.2 covers its consequences, as it appears to, this target only asks for a second proof and is largely superseded.
