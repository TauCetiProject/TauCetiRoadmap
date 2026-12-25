<!--tauceti-status:v1 {"roadmap":"FirstOrderOptimization","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"proximal gradient descent (3.4): proxGradientStep, monotonicity of F, the O(1/k) rate and the strongly convex contraction","state":"partial"},{"id":"Layer 4","remaining":"FISTA (4.2) and FISTA with constant momentum (4.3) for the proximal-gradient step on F = f + g; both abstract rates are proved","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"0ab3ec48e4ef17f0e8b6ebbcfb16722976e0d57b0bf93fb74ad03423b824d202","roadmap":"FirstOrderOptimization","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: FirstOrderOptimization

This file documents the status of the FirstOrderOptimization roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: smoothness and convexity inequalities, gradient descent, stochastic approximation and adaptive methods. Layers 3 and 4 are partial, and both gaps come from one missing piece, proximal gradient descent. Both of Nesterov's accelerated rates are proved for an abstract step map and for the gradient step, but not yet for the proximal-gradient step.

### Named results

- **The Robbins–Siegmund theorem** — Take nonnegative adapted processes with `E[V (n+1) | ℱ n] ≤ (1 + a n) V n + β n − ζ n`, where `a` and `β` may be random. Then on almost every path where `Σ a` and `Σ β` are finite, `V n` converges and `Σ ζ n` is finite ([`ae_tendsto_of_robbinsSiegmund`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RobbinsSiegmund.html#MeasureTheory.StronglyAdapted.ae_tendsto_of_robbinsSiegmund)).
- **Almost-sure convergence of stochastic gradient descent** — Take a convex `K`-smooth function with a minimizer in finite dimension, and steps satisfying the Robbins–Monro conditions. Then SGD with an unbiased oracle of bounded conditional variance converges almost surely to a minimizer ([`sgd_convex_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StochasticGradientDescent/AlmostSure.html#TauCeti.sgd_convex_ae_tendsto)). The strongly convex case holds in any Hilbert space.
- **Convergence of gradient descent on convex smooth functions** — With `ηK ≤ 1` the objective gap is at most `‖x₀ − x⋆‖²/(2ηk)` ([`gradientDescent_convex_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/Convex.html#TauCeti.gradientDescent_convex_rate)). In finite dimension the iterates converge to a minimizer ([`tendsto_gradientDescent_of_convex`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/Convergence.html#TauCeti.tendsto_gradientDescent_of_convex)).
- **Nesterov acceleration, sublinear and linear** — The FISTA momentum gives the `O(1/k²)` rate for any step map satisfying a descent inequality ([`fista_rate_of_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/FISTA/Basic.html#TauCeti.fista_rate_of_descent)). Under strong convexity, constant momentum gives the linear factor `1 − √(ημ)`, which is `1 − 1/√κ` at `η = 1/K` ([`fistaConstantMomentum_gradientStep_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/FISTA/ConstantMomentum.html#StrongConvexOn.fistaConstantMomentum_gradientStep_rate)).
- **The Reddi–Kale–Kumar counterexample** — On a three-periodic sequence of linear losses on `[−1, 1]`, Adam's regret against the minimizer `−1` is at least `(2C − 4)n` after `3n` rounds. So its average regret does not vanish ([`reddi_regret`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/AdamCounterexample.html#TauCeti.OnlineConvexOptimization.reddi_regret)).

### Notable definitions and infrastructure

- **`K`-smooth functions** ([`LipschitzSmoothWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LipschitzSmooth.html#TauCeti.LipschitzSmoothWith)) follow Mathlib PR #39574 and are to be swapped for it when it lands. Together with sufficient decrease, this is the hypothesis behind every rate in Layers 2, 5 and 6.
- **The stochastic gradient oracle** ([`IsSGD`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StochasticGradientDescent.html#TauCeti.IsSGD)) packages unbiasedness and bounded conditional variance with the integrability that makes the conditional expectations meaningful. Deterministic gradient descent is an instance of it, and so are additive independent noise and Rademacher noise.
- **The proximal map** ([`prox`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/ProximalMap/Basic.html#TauCeti.prox)) of a closed proper convex function comes with existence and uniqueness, the subdifferential characterization and firm nonexpansiveness. It is also identified with the Moreau–Yosida resolvent and with soft thresholding for the `ℓ¹` norm. It is the step that proximal gradient descent and proximal FISTA will iterate.

### Roadmap coverage

**Layers 1, 2, 5 and 6 are done.** Every numbered target in them is proved. **Layer 3** is partial:

- Target 3.1 is done for the supplier's `metricProj` on complete convex sets, though no separate `convexProjection` is defined.
- Target 3.2 is done.
- Target 3.3 is done, now including the limit under Robbins–Monro steps and the absolute-value checks.
- Proximal gradient descent (3.4) is absent: the tree index holds no `proxGradientStep` or rate for it.

**Layer 4** is partial:

- The heavy-ball rate (4.1) is done, with its `diag(1, 100)` and `diag(1, 4)` checks.
- FISTA (4.2) is proved for an abstract step map and for the gradient step.
- FISTA with constant momentum (4.3) is likewise proved for an abstract step map and for the gradient step.
- Neither 4.2 nor 4.3 is proved for the proximal-gradient step on `F = f + g`.

## The frontier

- **Proximal gradient descent (3.4).** Define `proxGradientStep`, then prove monotonicity of `F`, the `‖x₀ − x⋆‖²/(2ηk)` rate and the strongly convex contraction. The ingredients are present: the [proximal inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/ProximalMap/Basic.html#TauCeti.apply_prox_add_le), sufficient decrease, nonexpansiveness of `prox`, and the [Lipschitz gradient step](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/StrongConvex.html#StrongConvexOn.lipschitzWith_gradientStep) of a strongly convex function.
- **Proximal forms of FISTA (4.2 and 4.3).** Both abstract rates are proved. What remains is to show that the proximal-gradient step satisfies the two descent inequalities they consume, the plain one and the strongly convex one, for the `EReal`-valued `F = f + g`. This is the key lemma of 3.4.
- **Remaining worked examples.** These are ISTA and FISTA on the lasso, which wait on 3.4, and SGD on least squares with sampled rows, which the tree index does not contain.
