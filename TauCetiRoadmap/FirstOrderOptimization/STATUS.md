<!--tauceti-status:v1 {"roadmap":"FirstOrderOptimization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"proximal gradient descent (3.4): proxGradientStep, its O(1/k) rate and the strongly convex contraction","state":"partial"},{"id":"Layer 4","remaining":"the FISTA rate for the proximal-gradient step (4.2) and FISTA with constant momentum (4.3)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"0ab3ec48e4ef17f0e8b6ebbcfb16722976e0d57b0bf93fb74ad03423b824d202","roadmap":"FirstOrderOptimization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: FirstOrderOptimization

This file documents the status of the FirstOrderOptimization roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: smoothness and convexity inequalities, gradient descent, stochastic approximation and adaptive methods. Layers 3 and 4 are partial. Proximal gradient descent, FISTA with a proximal step and FISTA with constant momentum have not begun. Everything they need upstream is in place.

### Named results

- **The Robbins–Siegmund theorem** — Take nonnegative adapted processes with `E[V (n+1) | ℱ n] ≤ (1 + a n) V n + β n − ζ n`, where `a` and `β` may be random. Then on almost every path where `Σ a` and `Σ β` are finite, `V n` converges and `Σ ζ n` is finite ([`ae_tendsto_of_robbinsSiegmund`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RobbinsSiegmund.html#MeasureTheory.StronglyAdapted.ae_tendsto_of_robbinsSiegmund)).
- **Almost-sure convergence of stochastic gradient descent** — Take a convex `K`-smooth function with a minimizer in finite dimension and Robbins–Monro steps. Then SGD with an unbiased oracle of bounded conditional variance converges almost surely to a minimizer ([`sgd_convex_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StochasticGradientDescent/AlmostSure.html#TauCeti.sgd_convex_ae_tendsto)). The strongly convex case holds in any Hilbert space ([`sgd_strongConvex_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StochasticGradientDescent/AlmostSure.html#TauCeti.sgd_strongConvex_ae_tendsto)).
- **Convergence of gradient descent on convex smooth functions** — With `ηK ≤ 1` the objective gap is at most `‖x₀ − x⋆‖²/(2ηk)` ([`gradientDescent_convex_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/Convex.html#TauCeti.gradientDescent_convex_rate)). With `ηK < 2` the iterates converge to a minimizer in finite dimension ([`tendsto_gradientDescent_of_convex`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/Convergence.html#TauCeti.tendsto_gradientDescent_of_convex)), and weakly in a Hilbert space.
- **The `O(1/k²)` rate of Nesterov's accelerated gradient method** — FISTA's Lyapunov argument is proved for any step map satisfying a descent inequality ([`fista_rate_of_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/FISTA.html#TauCeti.fista_rate_of_descent)). So far it is instantiated only for the plain gradient step of a convex `K`-smooth function ([`fista_gradientStep_convex_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/FISTA.html#TauCeti.fista_gradientStep_convex_rate)).
- **The Reddi–Kale–Kumar counterexample** — On a three-periodic sequence of linear losses on `[−1, 1]`, Adam's regret against the minimizer `−1` is at least `(2C − 4)n` after `3n` rounds, so its average regret does not vanish ([`reddi_regret`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/AdamCounterexample.html#TauCeti.OnlineConvexOptimization.reddi_regret)).

### Notable definitions and infrastructure

- **`K`-smooth functions** ([`LipschitzSmoothWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LipschitzSmooth.html#TauCeti.LipschitzSmoothWith)) follow Mathlib PR #39574 and are to be swapped for it when it lands. A function is `K`-smooth exactly when it has a `K`-Lipschitz gradient ([`lipschitzSmoothWith_iff_lipschitzWith_gradient`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LipschitzSmooth.html#TauCeti.lipschitzSmoothWith_iff_lipschitzWith_gradient)). With sufficient decrease, this is the hypothesis every rate in Layers 2, 5 and 6 consumes.
- **The stochastic gradient oracle** ([`IsSGD`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StochasticGradientDescent.html#TauCeti.IsSGD)) packages unbiasedness and bounded conditional variance with the integrability that makes the conditional expectations meaningful. An additive independent-noise model and a Rademacher example show that it is inhabited.
- **The proximal map** ([`prox`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/ProximalMap/Basic.html#TauCeti.prox)) of a closed proper convex function has existence and uniqueness, the subdifferential characterization and firm nonexpansiveness. It agrees with the Moreau–Yosida resolvent, and the proximal map of an indicator is the metric projection. It is what proximal gradient descent and proximal FISTA will iterate.

### Roadmap coverage

**Layers 1, 2, 5 and 6 are done.** Every numbered target in them is proved, including:

- `μ ≤ K` and the `μK/(μ+K)` inequality (1.3);
- the `((κ−1)/(κ+1))^k` and `(1 − 1/κ)^k` rates (2.4);
- the decreasing-step SGD rate and the nonconvex almost-sure statements (5.3–5.4);
- the Adam and RMSProp update maps (6.3).

**Layer 3** is partial. Target 3.1 is done for the supplier's `metricProj` on complete convex sets: the variational inequality, firm nonexpansiveness, fixed points, idempotence and agreement with orthogonal projection, though no separate `convexProjection` is defined. Targets 3.2 and 3.3 are done. Proximal gradient descent (3.4) is absent. **Layer 4** is partial. The heavy-ball rate (4.1) is done. The FISTA rate (4.2) is proved for an abstract step map and for the gradient step, but not for the proximal-gradient step. FISTA with constant momentum (4.3) is untouched.

## The frontier

- **Proximal gradient descent (3.4).** Define `proxGradientStep` and prove monotonicity of `F`, the `‖x₀ − x⋆‖²/(2ηk)` rate and the strongly convex contraction. The ingredients are all present: the [proximal inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/ProximalMap/Basic.html#TauCeti.apply_prox_add_le), sufficient decrease, nonexpansiveness of `prox`, and the [Lipschitz gradient step](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/StrongConvex.html#StrongConvexOn.lipschitzWith_gradientStep) of a strongly convex function.
- **FISTA in proximal form (4.2).** The abstract rate is proved. What remains is to show that the proximal-gradient step satisfies its descent inequality for the `EReal`-valued `F = f + g`, which is the key lemma of 3.4.
- **FISTA with constant momentum (4.3).** Nothing has landed. It needs 3.4 and a strongly convex Lyapunov estimate; with `g = 0` it is Nesterov's constant-momentum scheme.
- **Remaining worked examples.** These are ISTA for the lasso, which waits on 3.4, and SGD on least squares with sampled rows. Examples for quadratic gradient descent, the Polyak–Łojasiewicz function `x² + 3 sin² x`, Adam on constant gradients and SGD with Rademacher noise are in place.
