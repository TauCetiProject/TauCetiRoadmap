<!--tauceti-status:v1 {"roadmap":"PositiveOperatorsAndMuntzTheorems","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bounds of 1.1 for C(X, ℝ), Korovkin's theorem on a compact space, its interval and circle forms, and the quantitative estimate","state":"untouched"},{"id":"Layer 2","remaining":"bernsteinPoly, central moments and their recurrence, iterated derivatives, degrees and simultaneous approximation","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the full L² Müntz theorem 5.3","state":"partial"},{"id":"Layer 6","remaining":"the Müntz–Szász theorem 6.2, the Lᵖ Müntz theorem 6.3 and the Clarkson–Erdős theorem 6.4","state":"partial"}],"readme_sha":"794e3de60b3abcb67895acbb89f1b66ae8d55886e3e7f4f47b0810ebb7b7da90","roadmap":"PositiveOperatorsAndMuntzTheorems","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: PositiveOperatorsAndMuntzTheorems

This file documents the status of the PositiveOperatorsAndMuntzTheorems roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-dimensional groundwork of the Müntz theory is in place: Cauchy's determinant, the exact `L²` distance from a power to a span of powers and Golitschek's uniform estimate are all proved. None of the density theorems has been proved yet. So Layer 5 is done except for the full `L²` Müntz theorem, and Layer 6 has only its first milestone. Layers 1–4, on Korovkin's theorem and the Bernstein operators, have not begun.

### Named results

- **The exact `L²` distance from a power to a span of powers** — for `q > −1/2` and distinct `λₖ > −1/2`, the squared distance in `L²[0, 1]` from `x^q` to the span of the `x^λₖ` is `(2q + 1)⁻¹ ∏ₖ ((q − λₖ)/(q + λₖ + 1))²`. Every Müntz theorem in the roadmap goes through this formula ([`TauCeti.iInf_integral_sq_rpow_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Muntz/L2Distance.html#TauCeti.iInf_integral_sq_rpow_sub_sum)).
- **Golitschek's estimate** — for `q ≥ 0` and distinct exponents, some combination of the `x^λₖ` is within `∏ₖ |1 − q/λₖ|` of `x^q` uniformly on `[0, 1]` ([`TauCeti.exists_abs_rpow_sub_sum_le_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Muntz/Golitschek.html#TauCeti.exists_abs_rpow_sub_sum_le_prod)).
- **The Gram determinant and the distance to a span** — completing a family `u` by one vector `g` multiplies its Gram determinant by `dist(g, span u)²` ([`Matrix.det_gram_sumElim_eq_mul_infDist_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Projection.html#Matrix.det_gram_sumElim_eq_mul_infDist_sq)).
- **Cauchy's determinant** — over a field, if every `aᵢ + bⱼ ≠ 0`, then `det (1/(aᵢ + bⱼ)) = ∏_{i<j} (aⱼ − aᵢ)(bⱼ − bᵢ) / ∏_{i,j} (aᵢ + bⱼ)`. This makes the Gram matrix of powers computable ([`Matrix.det_cauchy`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy)).

### Notable definitions and infrastructure

- **The weighted power integral** `x^μ ∫ₓ¹ Q(t) t^(−1−μ) dt` drives Golitschek's recursion. The tree has its [closed form on powers](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Integrals/RpowWeight.html#TauCeti.rpow_mul_integral_rpow_mul_rpow) and its [uniform bound `M/μ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Integrals/RpowWeight.html#TauCeti.abs_rpow_mul_integral_le).
- **The modulus of continuity** `ω(f, δ)` ([`TauCeti.modulusOfContinuity`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/ModulusOfContinuity.html#TauCeti.modulusOfContinuity)) is the quantity in which §1.4 and §4.2 are stated.
- **The absolute-value bound for monotone additive maps** ([`TauCeti.abs_apply_le_apply_abs`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/Lattice.html#TauCeti.abs_apply_le_apply_abs)) is a lattice-group form of the first headline of 1.1. It has not been specialised to `C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)`.

### Roadmap coverage

Layer 5 is partial: 5.1 and 5.2 are done, and the full `L²` Müntz theorem 5.3 is open. Layer 6 is partial: Golitschek's estimate 6.1 is done, while the Müntz–Szász theorem 6.2, the `Lᵖ` Müntz theorem 6.3 and the Clarkson–Erdős theorem 6.4 are open. Layers 1–4 are untouched. The tree index has no Korovkin theorem, no `bernsteinPoly` or Bernstein central moments, and no shape-preservation, Voronovskaya or saturation results. Two related results are in the tree but are not this roadmap's milestones: Popoviciu's rate, which the README assigns to PolynomialInterpolationAndBestApproximation, and a first-derivative formula for Bernstein sums.

## The frontier

- **Full Müntz theorem in `L²[0, 1]` (5.3).** All of its finite-dimensional inputs are now proved. What remains is the analysis of `∏ₖ |m − λₖ|/(m + λₖ + 1) → 0`, split between exponents near `−1/2` and large ones, together with Weierstrass' theorem and density of continuous functions in `L²`. Layer 6 apart from 6.1 depends on it.
- **Müntz–Szász theorem in `C[0, 1]` (6.2).** This needs 5.3, then the substitution `x = t^(1/δ)` and the Cauchy–Schwarz comparison of uniform and `L²` errors.
- **Clarkson–Erdős theorem (6.4).** This uses 5.2 directly, not 5.3, through the lower bound `d(λₖ, Λₖ) ≥ (1 − ε)^λₖ` on the distances, so it can start now.
- **Korovkin's theorem (Layer 1).** The natural start is to specialise the lattice absolute-value bound to positive maps of `C(X, ℝ)` and derive `‖L f‖ ≤ ‖L 1‖ ‖f‖`, then the compact-space theorem of 1.2. Layer 1 is independent of the Müntz layers.
- **Bernstein polynomials (Layer 2).** First come the definitions `bernsteinPoly` and `bernsteinCentralMoment` and the moment recurrence. The tree's first-derivative formula for Bernstein sums is the `k = 1` case of the derivative headline of 2.2. Layers 3 and 4 wait on this layer.
