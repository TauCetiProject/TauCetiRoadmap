<!--tauceti-status:v1 {"roadmap":"BrownianRayKnightTheorems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the martingale problem (§1.2), the squared Bessel equation (§1.3), squared norms of Brownian motion (§1.4) and additivity (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e207b09c5e93e09e180a3434724e8d5dffc5b44f083daecfcb3c42bcba99b347","roadmap":"BrownianRayKnightTheorems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: BrownianRayKnightTheorems

This file documents the status of the BrownianRayKnightTheorems roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the roadmap's first step is done: §1.1 of Layer 1, which defines the squared Bessel law and proves it is unique. The rest of Layer 1 is still open: the martingale problem, the link with the equation, squared norms of Brownian motion and additivity. Nothing has landed in Layer 2, which splits the path above and below a level, or in Layer 3, the Ray–Knight theorems themselves.

### Named results

- **Uniqueness of the squared Bessel law** — two processes with the squared Bessel law of the same dimension, start and horizon, possibly on different probability spaces, have the same finite-dimensional laws at every family of levels up to the horizon. This holds for every starting point, not only from `0` ([`IsBESQLaw.map_eq`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw.map_eq); also as [`IsBESQLaw.identDistrib`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw.identDistrib)).
- **The one-level Laplace transform** — `E e^{−λZ_h} = (1 + 2λh)^{−δ/2} exp(−λx/(1 + 2λh))` at every level up to the horizon. This is the source of the mean and variance checks used throughout the roadmap ([`IsBESQLaw.lintegral_exp_neg_mul`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw.lintegral_exp_neg_mul)).

### Notable definitions and infrastructure

- **The squared Bessel law** — a predicate on a process up to a horizon `T ∈ [0, ∞]`, stated through conditional Laplace transitions against measurable functionals of the past path. Indistinguishable processes share it, and it restricts to smaller horizons. Every Ray–Knight statement in the roadmap will conclude with this predicate ([`IsBESQLaw`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw)).
- **Laplace determinacy for nonnegative real vectors** — real random vectors with almost surely nonnegative coordinates are identically distributed exactly when their Laplace transforms agree at nonnegative integer exponents. This adapts the cited `[0, ∞]`-valued supplier to the form the uniqueness proof uses ([`identDistrib_iff_forall_lintegral_exp_neg_sum_eq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/LaplaceDeterminacy/Multivariate.html#TauCeti.Probability.identDistrib_iff_forall_lintegral_exp_neg_sum_eq_of_nonneg)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including both of its checks: the zero process is squared Bessel of dimension `0` from `0`, and of no positive dimension. The tree index has nothing for §1.2 (the martingale-problem characterization `isBESQLaw_of_martingaleProblem`), §1.3 (solutions of `dZ = 2√Z dβ + δ dt`), §1.4 (squared norms of Brownian motion, `isBESQLaw_sum_sq`) or §1.5 (additivity, `IsBESQLaw.add`). Layers 2 and 3 are untouched. The index has no glued paths above and below a level and no Ray–Knight statement.

## The frontier

- **Squared norms of Brownian motion (§1.4)** — prove that `Σ_i (x_i + W_i(h))²` has the squared Bessel law of dimension `d` from `|x|²`. It needs only §1.1, Mathlib's Gaussian laws and Tau Ceti's `IsBrownianVector`, which is in the tree. Ray's theorem (§3.2) will compare against it.
- **Additivity (§1.5)** — prove that independent squared Bessel processes add, with dimensions and starting points adding. It depends only on §1.1, so nothing blocks it.
- **The martingale problem (§1.2)** — prove that the two martingale identities imply the squared Bessel law. Both Ray–Knight theorems use it. It needs StochasticCalculus's null augmentation, brackets and Itô's formula for continuous martingales.
- **The squared Bessel equation (§1.3)** — prove that solutions of `dZ = 2√Z dβ + δ dt` with `δ, x ≥ 0` have the law. It follows from §1.2 and the stopped Itô integral.
- **Layers 2 and 3** — the independence of the two glued halves, orthogonality below a level, and the three Ray–Knight theorems. They are blocked on Brownian local time with its occupation and Tanaka formulas and on the Dambis–Dubins–Schwarz theorem, both promised by StochasticCalculus. A search of the tree index found neither.
