<!--tauceti-status:v1 {"roadmap":"PositiveOperatorsAndMuntzTheorems","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.2 (Gram-determinant distance formula and exact L² distance from a power to a span of powers) and the full L² Müntz theorem 5.3","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"794e3de60b3abcb67895acbb89f1b66ae8d55886e3e7f4f47b0810ebb7b7da90","roadmap":"PositiveOperatorsAndMuntzTheorems","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: PositiveOperatorsAndMuntzTheorems

This file documents the status of the PositiveOperatorsAndMuntzTheorems roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Cauchy's determinant, the first milestone of Layer 5, is proved. None of the roadmap's other headlines appear in the tree. Korovkin's theorem, the Bernstein-polynomial calculus, shape preservation, Voronovskaya's theorem and the Müntz theorems have not begun. Layer 5 is partial; Layers 1–4 and 6 are untouched.

### Named results

- **Cauchy's determinant** — over a field, if every `aᵢ + bⱼ ≠ 0`, then `det (1/(aᵢ + bⱼ)) = ∏_{i<j} (aⱼ − aᵢ)(bⱼ − bᵢ) / ∏_{i,j} (aᵢ + bⱼ)`. Corollaries say that the determinant vanishes exactly when two `aᵢ` or two `bⱼ` coincide ([`Matrix.det_cauchy`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy), [`Matrix.det_cauchy_ne_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy_ne_zero_iff)).

### Notable definitions and infrastructure

- **The modulus of continuity** `ω(f, δ)` exists in the tree as [`TauCeti.modulusOfContinuity`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/ModulusOfContinuity.html#TauCeti.modulusOfContinuity). The quantitative statements of §1.4 and §4.2 are phrased in terms of it.
- **The Gram determinant of a family completed by further vectors**, [`Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Projection.html#Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection), is the supplier that `Suggested.lean` uses to prove the first headline of 5.2.
- **Automatic continuity of monotone maps into order-unit-normed spaces** ([`TauCeti.IsOrderUnitNorm.continuous_of_monotone`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/OrderUnit.html#TauCeti.IsOrderUnitNorm.continuous_of_monotone)) may give the continuity statement of §1.1. Whether it applies directly to `C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)` has not been established.

### Roadmap coverage

Layer 5 is partial: 5.1 is done. Two parts of 5.2 remain open: the Gram-determinant formula for the distance to a span and the exact `L²` distance from `x^q` to a span of powers. The full `L²` Müntz theorem (5.3) is also open. Layers 1, 2, 3, 4 and 6 are untouched. The tree index has no Korovkin theorem, no `bernsteinPoly` or central moments, and no shape-preservation, Voronovskaya or saturation results. It also has no Golitschek estimate, no Müntz–Szász or `Lᵖ` Müntz theorem and no Clarkson–Erdős theorem. Popoviciu's rate for Bernstein approximation is in the tree, but the README assigns it to PolynomialInterpolationAndBestApproximation, not to this roadmap.

## The frontier

- **Gram determinant and distance (5.2, first headline).** This is the one-vector case of the Tau Ceti Gram projection formula. `Suggested.lean` already gives the proof, which only needs to be moved into the library.
- **Exact `L²` distance from a power to a span of powers (5.2).** The squared distance is `(2q + 1)⁻¹ ∏ₖ ((q − λₖ)/(q + λₖ + 1))²`. With Cauchy's determinant in place, this needs the Gram-distance formula above and the computation of `⟨x^α, x^β⟩ = 1/(α + β + 1)` from `integral_rpow`.
- **Full Müntz theorem in `L²[0, 1]` (5.3).** This follows from the exact distance through the infinite-product analysis of Borwein–Erdélyi. Everything in Layer 6 except Golitschek's estimate depends on it.
- **Korovkin's theorem (Layer 1).** Nothing has landed. The natural start is the bounds `|L f| ≤ L |f|` and `‖L f‖ ≤ ‖L 1‖ ‖f‖` of 1.1, then the compact-space theorem of 1.2. Layer 1 is independent of Layers 2–6.
- **Bernstein polynomials (Layer 2).** The definitions `bernsteinPoly` and `bernsteinCentralMoment` and the moment recurrence come first. Layers 3 and 4 depend on them, and Golitschek's estimate (6.1) needs only Mathlib, so either can start now.
