<!--tauceti-status:v1 {"roadmap":"FirstOrderOptimization","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 K-smooth functions and sufficient decrease, 1.2 cocoercivity and Baillon-Haddad, and the smooth parts of 1.3 (mu at most K, the muK/(mu+K) bound)","state":"partial"},{"id":"Layer 2","remaining":"gradient descent and its nonconvex, convex, PL and strongly convex rates; needs 1.1 and 1.2","state":"untouched"},{"id":"Layer 3","remaining":"projection onto a closed convex set, the proximal map, and proximal gradient descent","state":"partial"},{"id":"Layer 4","remaining":"heavy ball on quadratics, FISTA, and FISTA with constant momentum","state":"untouched"},{"id":"Layer 5","remaining":"the general Robbins-Siegmund theorem with random a and beta, then SGD one-step bounds, expected rates and almost-sure convergence","state":"partial"},{"id":"Layer 6","remaining":"preconditioned descent, AdaGrad-Norm, the Adam and RMSProp update maps, and the Reddi-Kale-Kumar counterexample","state":"partial"}],"readme_sha":"0ab3ec48e4ef17f0e8b6ebbcfb16722976e0d57b0bf93fb74ad03423b824d202","roadmap":"FirstOrderOptimization","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: FirstOrderOptimization

This file documents the status of the FirstOrderOptimization roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished yet. Layer 1 has its strongly convex and Polyak–Łojasiewicz parts but not its smooth-function core. Layers 3, 5 and 6 each have one target in hand: the subgradient method, the integrable form of the Robbins–Siegmund theorem, and Adam's moments with their step bound. Gradient descent (Layer 2) and momentum (Layer 4) have not begun.

### Named results

- **The Robbins–Siegmund theorem, integrable form** — If nonnegative adapted processes satisfy `E[V (n+1) | ℱ n] ≤ (1 + a n) V n + β n − ζ n` with `a` deterministic and summable and `V n`, `β n` integrable, then `V n` converges almost surely to a real limit and `Σ ζ n` is almost surely finite ([`robbinsSiegmund_integrable`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RobbinsSiegmund.html#TauCeti.robbinsSiegmund_integrable)).
- **The rate of the subgradient method** — For bounded subgradients and any positive step schedule, the objective gap is bounded as in Nesterov's Section 3.2.3. With the constant step `R/(G√(k+1))` this becomes `RG/√(k+1)` ([`subgradientMethod_rate`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SubgradientMethod.html#TauCeti.subgradientMethod_rate), [`subgradientMethod_rate_mul_div_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SubgradientMethod.html#TauCeti.subgradientMethod_rate_mul_div_sqrt)).
- **The step bound of Adam** — If `β₁² < β₂`, each coordinate of Adam's bias-corrected first moment is at most an explicit constant times the square root of its bias-corrected second moment, so each step is at most a fixed multiple of the learning rate ([`adam_step_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Adam.html#TauCeti.adam_step_le)).
- **The Polyak–Łojasiewicz inequality for least squares** — For a linear map of any rank, `‖Ax − b‖²/2` satisfies gradient domination with modulus `σ²` exactly when `σ²` is at most every nonzero squared singular value of `A` ([`LinearMap.polyakLojasiewicz_leastSquares_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/LeastSquares.html#LinearMap.polyakLojasiewicz_leastSquares_iff)).
- **Unique minimizers of strongly convex functions** — A lower semicontinuous strongly convex function with positive modulus on a nonempty complete set has exactly one minimizer there, which is more general than the README's continuous, unconstrained form ([`StrongConvexOn.existsUnique_isMinOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Function/Minimizer.html#StrongConvexOn.existsUnique_isMinOn)).

### Notable definitions and infrastructure

- **The Polyak–Łojasiewicz condition** ([`PolyakLojasiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.html#TauCeti.PolyakLojasiewicz)) is the hypothesis of gradient descent's linear rate in 2.3. [Strong convexity implies it](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.html#StrongConvexOn.polyakLojasiewicz) with the same modulus.
- **Convexity along a curve** ([`ConvexAlong`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Along.html#TauCeti.ConvexAlong)) drives the Cauchy-minimizing-sequence argument behind unique minimizers and quadratic growth. The gradient-flow library's Moreau–Yosida resolvent uses it too.
- **Almost-everywhere summation of integrable series** ([`ae_summable_norm_of_summable_integral_norm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/InfiniteSum.html#MeasureTheory.ae_summable_norm_of_summable_integral_norm)): if the `L¹` norms are summable, the pointwise series converges almost everywhere. This is how expected bounds become almost-sure ones in Robbins–Siegmund, and 5.4 will need the same step.

### Roadmap coverage

- **Layer 1** is partial. In 1.3 it has strong monotonicity, the unique minimizer, quadratic growth and `2μ(f x − f⋆) ≤ ‖∇f x‖²`, but not `μ ≤ K` or the `μK/(μ+K)` inequality. The Polyak–Łojasiewicz target 1.4 is done. Nothing has landed for 1.1 (smooth functions, sufficient decrease) or 1.2 (cocoercivity, Baillon–Haddad).
- **Layer 3** is partial. The subgradient method (3.3) is done. Projection (3.1), the proximal map (3.2) and proximal gradient descent (3.4) are untouched.
- **Layer 5** is partial. Target 5.1 has its integrable form, but not the general theorem with random `a` and `β`. Targets 5.2–5.4, on stochastic gradient descent, are untouched.
- **Layer 6** is partial. Target 6.3 has the moments and the step bound, but not the Adam and RMSProp update maps. Targets 6.1, 6.2 and 6.4 are untouched.
- **Layers 2 and 4** are untouched.

## The frontier

- **The general Robbins–Siegmund theorem (5.1).** Still to do: `ae_tendsto_of_robbinsSiegmund` and `ae_summable_of_robbinsSiegmund`, with random `a` and `β` summable along almost every path. The README derives them from the integrable form by dividing by `Π (1 + a i)` and stopping when `Σ β` first exceeds `K`. Nothing else is needed.
- **Smooth functions (1.1–1.2).** Still to do: `LipschitzSmoothWith` with the gradient quadratic bounds, sufficient decrease, cocoercivity and Lipschitz gradients. These depend on SpectralSteepestDescent 5.1, and they will be replaced by Mathlib's versions if Mathlib PR #39574 lands. Almost every remaining target needs this layer, including the rest of 1.3 and all of stochastic gradient descent (5.2–5.4).
- **The Polyak–Łojasiewicz rate of gradient descent (2.3).** Once 1.1 is in, all that remains is the iteration and the rate `(1 − μ/K)^k`. The PL condition and its least-squares instance already exist.
- **The Reddi–Kale–Kumar counterexample (6.4) and the Adam/RMSProp update maps (6.3).** Neither depends on Layer 1. The counterexample is an exact computation on `[−1, 1]`.
- **Projection and the proximal map (3.1–3.2).** Still to do: the variational inequality, firm nonexpansiveness, and `prox` identified with Tau Ceti's Moreau–Yosida resolvent. These lead to proximal gradient descent (3.4) and FISTA (4.2–4.3).
