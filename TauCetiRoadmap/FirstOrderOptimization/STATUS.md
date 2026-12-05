<!--tauceti-status:v1 {"roadmap":"FirstOrderOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 K-smooth functions and sufficient decrease, 1.2 cocoercivity and Baillon-Haddad, and the smooth parts of 1.3 (mu at most K, the combined muK/(mu+K) bound)","state":"partial"},{"id":"Layer 2","remaining":"gradient descent and its nonconvex, convex, PL and strongly convex rates; needs 1.1 and 1.2","state":"untouched"},{"id":"Layer 3","remaining":"projection onto a closed convex set, the proximal map, and proximal gradient descent","state":"partial"},{"id":"Layer 4","remaining":"heavy ball on quadratics, FISTA, and FISTA with constant momentum","state":"untouched"},{"id":"Layer 5","remaining":"the Robbins-Siegmund theorem, then SGD one-step bounds, expected rates and almost-sure convergence","state":"untouched"},{"id":"Layer 6","remaining":"preconditioned descent, AdaGrad-Norm, the Adam and RMSProp update maps, and the Reddi-Kale-Kumar counterexample","state":"partial"}],"readme_sha":"f94b66187696c9743ec44be4de792875b924bed537c336fc9967ab1a692d0bff","roadmap":"FirstOrderOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FirstOrderOptimization

This file documents the status of the FirstOrderOptimization roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished yet. Layer 1 is partial: its strongly convex and Polyak–Łojasiewicz parts are largely in, but its smooth-function core is not. Layers 3 and 6 each have one target essentially done: the subgradient method, and the moments and step bound of Adam. Gradient descent (Layer 2), momentum (Layer 4) and stochastic approximation (Layer 5) have not begun.

### Named results

- **The rate of the subgradient method** — For bounded subgradients and any positive step schedule, the objective gap of the subgradient method is bounded as in Nesterov's Section 3.2.3. With the constant step `R/(G√(k+1))` the bound becomes `RG/√(k+1)`. The subgradient inequality is needed only at the comparator point ([`subgradientMethod_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SubgradientMethod.html#TauCeti.subgradientMethod_rate), [`subgradientMethod_rate_mul_div_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SubgradientMethod.html#TauCeti.subgradientMethod_rate_mul_div_sqrt)).
- **The step bound of Adam** — If `β₁² < β₂`, each coordinate of Adam's bias-corrected first moment is at most an explicit constant times the square root of its bias-corrected second moment, so each step is at most a fixed multiple of the learning rate ([`adam_step_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Adam.html#TauCeti.adam_step_le)).
- **The Polyak–Łojasiewicz inequality for least squares** — For a linear map of any rank, `‖Ax − b‖²/2` satisfies gradient domination with modulus `σ²` exactly when `σ²` is at most every nonzero squared singular value of `A` ([`LinearMap.polyakLojasiewicz_leastSquares_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/LeastSquares.html#LinearMap.polyakLojasiewicz_leastSquares_iff)).
- **Strong convexity implies Polyak–Łojasiewicz** — A differentiable `μ`-strongly convex function satisfies gradient domination with the same modulus ([`StrongConvexOn.polyakLojasiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.html#StrongConvexOn.polyakLojasiewicz)).
- **Unique minimizers of strongly convex functions** — A lower semicontinuous strongly convex function with positive modulus on a nonempty complete set has exactly one minimizer there ([`StrongConvexOn.existsUnique_isMinOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Function/Minimizer.html#StrongConvexOn.existsUnique_isMinOn)). This is more general than the continuous, unconstrained form the README asks for.

### Notable definitions and infrastructure

- **The Polyak–Łojasiewicz condition** ([`PolyakLojasiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.html#TauCeti.PolyakLojasiewicz)) is the structure the README specifies. It is the hypothesis of the linear rate of gradient descent in 2.3, and under a positive modulus critical points are global minima.
- **Convexity along a curve** ([`ConvexAlong`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Along.html#TauCeti.ConvexAlong)) is `m`-convexity of an extended-real energy along a curve in a metric space. It drives the Cauchy-minimizing-sequence argument behind unique minimizers and quadratic growth, and it is shared with the gradient-flow library's Moreau–Yosida resolvent.
- **Adam's moment sequences** ([`adamFirstMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Adam.html#TauCeti.adamFirstMoment), [`adamSecondMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Adam.html#TauCeti.adamSecondMoment)) are defined with closed-form sums. Both bias-corrected moments are shown to be convex combinations of the gradients or of their squares.

### Roadmap coverage

- **Layer 1** is partial. Its strongly convex part (1.3) has strong monotonicity, existence and uniqueness of the minimizer, quadratic growth and `2μ(f x − f⋆) ≤ ‖∇f x‖²`. What 1.3 still lacks are `μ ≤ K` and the combined `μK/(μ+K)` inequality, both of which need smoothness. The Polyak–Łojasiewicz target (1.4) is done.
- Nothing has landed for 1.1 (`K`-smooth functions, the gradient quadratic bounds, sufficient decrease) or for 1.2 (cocoercivity, Baillon–Haddad).
- **Layer 3** is partial: the subgradient method (3.3) is done, while projection theory (3.1), the proximal map (3.2) and proximal gradient descent (3.4) are untouched.
- **Layer 6** is partial: 6.3 has its moments, the convex-combination facts and the step bound, but not the Adam and RMSProp update maps. Preconditioned descent (6.1), AdaGrad-Norm (6.2) and the Reddi–Kale–Kumar counterexample (6.4) are untouched.
- **Layers 2, 4 and 5** are untouched.

## The frontier

- **Smooth functions (1.1–1.2).** Still to do: `LipschitzSmoothWith` with the gradient quadratic bounds, sufficient decrease, the gradient bound at a lower bound, cocoercivity and Lipschitz gradients. These depend on the descent lemma from SpectralSteepestDescent 5.1, and are to be replaced by Mathlib's versions if Mathlib PR #39574 lands. Almost every remaining target needs this layer, including the rest of 1.3.
- **The Polyak–Łojasiewicz rate of gradient descent (2.3).** Once 1.1 is in, the remaining work is the gradient-descent iteration and the linear rate `(1 − μ/K)^k`, because the PL condition and its least-squares instance already exist. The other rates in Layer 2 need 1.2 as well.
- **The Robbins–Siegmund theorem (5.1).** This depends on none of the work above, only on Mathlib's martingale convergence. It is the gateway to the rest of Layer 5.
- **The Reddi–Kale–Kumar counterexample (6.4) and the Adam/RMSProp update maps (6.3).** Neither depends on Layer 1. The counterexample is an exact computation on `[−1, 1]`, including the explicit first block that the README spells out.
- **Projection and the proximal map (3.1–3.2).** Still to do: the variational inequality, firm nonexpansiveness, and `prox` with its identification with Tau Ceti's Moreau–Yosida resolvent. These open up proximal gradient descent (3.4) and FISTA (4.2–4.3).
