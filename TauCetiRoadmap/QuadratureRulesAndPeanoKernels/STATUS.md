<!--tauceti-status:v1 {"roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"mean value forms for the composite trapezoidal, midpoint and Simpson rules, and the step-halving identities","state":"untouched"},{"id":"Layer 3","remaining":"Newton–Cotes weights, their degree of exactness, and the explicit nine- and eleven-node weights","state":"untouched"},{"id":"Layer 4","remaining":"the Pólya–Steklov convergence criterion","state":"untouched"},{"id":"Layer 5","remaining":"trapezoidal bounds for smooth periodic (via Euler–Maclaurin) and analytic periodic integrands","state":"untouched"}],"readme_sha":"1f31226a31a8965f4a4312c0f4de5842fdae6019d2260d4597faee6d89d44c3b","roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: QuadratureRulesAndPeanoKernels

This file documents the status of the QuadratureRulesAndPeanoKernels roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Peano kernel theorem and its mean value form are proved in the generality the roadmap asks for. Layers 2–5 (composite rules, closed Newton–Cotes rules, the convergence criterion and periodic integrands) have not begun.

### Named results

- **The Peano kernel theorem** — if a rule with nodes in `[a, b]` integrates every polynomial of degree at most `m` exactly and `f` is `C^{m+1}` on `[a, b]`, its error equals `(1/m!) ∫_a^b K(t) f⁽ᵐ⁺¹⁾(t) dt`, where `K` is the Peano kernel ([`integral_sub_sum_eq_integral_peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.integral_sub_sum_eq_integral_peanoKernel)).
- **The Peano kernel theorem, mean value form** — if moreover `K` keeps one sign on `[a, b]`, the error is the rule's error on `x^{m+1}`, divided by `(m + 1)!`, times `f⁽ᵐ⁺¹⁾(ξ)` for some `ξ ∈ [a, b]` ([`exists_integral_sub_sum_eq_of_peanoKernel_sign`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.exists_integral_sub_sum_eq_of_peanoKernel_sign)).

### Notable definitions and infrastructure

- **The Peano kernel** — the error of the rule on the truncated power `(y − t)₊ᵐ`, with the convention that it vanishes for `y ≤ t`, the convention that makes the theorem true in order `0` ([`peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.peanoKernel)). Its closed form at points of `[a, b]` is also recorded.
- **Iterated derivatives on nested sets** — for a `C^n` function, iterated derivatives within a uniquely differentiable set and within a uniquely differentiable subset agree at points of the subset ([`ContDiffOn.iteratedDerivWithin_eq_of_subset`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/IteratedDeriv/Within.html#ContDiffOn.iteratedDerivWithin_eq_of_subset)). This is exactly the step the composite midpoint and Simpson rules need to pass from a panel back to `[a, b]`.

### Roadmap coverage

Layer 1 is done: both 1.1 and 1.2 are proved. Layers 2, 3, 4 and 5 are untouched; no definition of the midpoint or Simpson rule, of Newton–Cotes weights, or any of their theorems has landed. Layers 3, 4 and 5 do not depend on Layer 1, so none of them was waiting on it.

## The frontier

- **Composite midpoint and Simpson rules (2.2, 2.3)** — define `midpointRule` and `simpsonRule`, compute the one-sign Peano kernels on a single panel, apply the mean value form, and average over panels to get the `h²/24` and `−h⁴/180` constants. Layer 1 and the nested-derivative lemma are now in place.
- **Trapezoidal rule, mean value form (2.1)** — sharpen Mathlib's `C²` trapezoidal bound to an exact `(b − a) h²/12 · f''(ξ)` statement; the roadmap's route uses Mathlib only. Halving the step (2.4) is a purely combinatorial identity once the three rules are defined.
- **Newton–Cotes exactness and weights (3.1, 3.2)** — define the weights as integrals of Lagrange basis polynomials, prove exactness in degree `n` (and `n + 1` for even `n`), and compute the nine-node weights with their negative entries.
- **The Pólya–Steklov convergence criterion (4.1)** — convergence for all continuous integrands iff convergence on polynomials plus bounded absolute weight sums; needs Weierstrass approximation and Banach–Steinhaus, both cited from Mathlib by the roadmap.
- **Periodic integrands (5.1, 5.2)** — the matching-odd-derivatives bound depends on the Euler–Maclaurin formula of AsymptoticExpansions 13.1, whose status is not established here; the analytic strip bound `4πM/(e^{aN} − 1)` uses Mathlib's Fourier series and Cauchy's theorem on rectangles.
