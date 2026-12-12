<!--tauceti-status:v1 {"roadmap":"InteriorPointMethods","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"weighted sums (2.3), the self-concordant polyhedral barrier with its frontier blow-up (2.4), and the log-determinant along lines (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"47f3e935de3d2c29b7281a5f2938a387593e0d0153db0dd12e1259aa188b8eaa","roadmap":"InteriorPointMethods","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: InteriorPointMethods

This file documents the status of the InteriorPointMethods roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the barrier and the central points, using convexity alone) is done. Layer 2 (self-concordance) is partial: the definition, the basic examples and affine substitution are in, but weighted sums, the polyhedral barrier and the log-determinant are not. The local theory, the damped Newton method and the Newton-step count (Layers 3–5) have not begun.

### Named results

- **Central points are `m/t`-optimal** — [`centralPath_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le): if the objective and the `m` constraints are convex and `t > 0`, a strictly feasible minimizer `x` of `t f₀ + φ` satisfies `f₀(x) − m/t ≤ f₀(z)` for every feasible `z`, with no differentiability or constraint qualification; the stronger Lagrangian form, valid for every `z` in the domain, is [`centralPath_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_bound).
- **The centering gap** — [`centering_gap`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centering_gap): at such a central point, `μ t f₀ + φ` exceeds its value at any strictly feasible point by at most `m(μ − 1 − log μ)`. This is the lower bound Layer 5 will feed into the damped Newton analysis.
- **The outer-iteration bound** — [`centralPath_sub_le_of_log_div_log_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le_of_log_div_log_le): the central point for parameter `μᵏ t₀` is `ε`-optimal once `k ≥ log(m/(ε t₀))/log μ`. This is the roadmap's 1.4, which it calls `barrierCenters_sub_le`, stated here for a single central point rather than a sequence of them.
- **Self-concordance of `−log`** — [`selfConcordantOn_neg_log`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.selfConcordantOn_neg_log): `−log` is self-concordant on `(0, ∞)`, with equality in the defining inequality. It comes through the one-variable criterion `|f‴| ≤ 2 f″^(3/2)`, [`selfConcordantOn_iff_abs_deriv_deriv_deriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.selfConcordantOn_iff_abs_deriv_deriv_deriv_le).
- **Affine substitution** — [`SelfConcordantOn.comp_affine`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Affine.html#TauCeti.SelfConcordantOn.comp_affine): `y ↦ f(A y + b)` is self-concordant on the preimage of the domain of `f`, which is the invariance that makes self-concordance the right hypothesis for Newton's method.

### Notable definitions and infrastructure

- **The logarithmic barrier and the strictly feasible set** — [`logBarrier`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.logBarrier) and [`strictFeasibleSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.strictFeasibleSet) follow the roadmap's conventions. Every later layer is stated in terms of them.
- **Self-concordance** — [`SelfConcordantOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn): an open domain, `C³` and convex, with `|D³f(x)[v, v, v]| ≤ 2 (D²f(x)[v, v])^(3/2)`. As the roadmap asks, it does not include the barrier property.
- **Convexity and the second derivative** — [`ConvexOn.fderiv_fderiv_self_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Strong.html#ConvexOn.fderiv_fderiv_self_nonneg): a convex function has nonnegative second directional derivative at interior points. Positivity of the second derivative is needed for the local norm `|h|ₓ` of Layer 3 to make sense.

### Roadmap coverage

Layer 1 is done: 1.1 through 1.4 are all proved, and the centering gap is in fact stated for `t ≥ 0`. In Layer 2, 2.1 (the definition, with `−log`, affine functions and functions with vanishing third derivative as examples) and 2.2 (affine substitution) are done, while 2.3 (weighted sums), 2.4 (the polyhedral barrier) and 2.5 (the log-determinant) have not landed. Layers 3, 4 and 5 are untouched. The only third-derivative bound so far is the defining inequality in a single direction, [`abs_fderiv_fderiv_fderiv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn.abs_fderiv_fderiv_fderiv_le), not the three-direction bound of 3.1.

## The frontier

- **Weighted sums (2.3)** — prove that `∑ αᵢ fᵢ` with `αᵢ ≥ 1` is self-concordant on the intersection of the domains, using the superadditivity of `u ↦ u^(3/2)`. It is the next step, and both 2.4 and 2.5 need it.
- **The polyhedral barrier (2.4)** — once 2.3 is in, combine affine substitution with `−log`, and prove the barrier tends to infinity at every frontier point of the open polyhedron. This supplies the examples that Layers 3–5 assume.
- **The basic inequality (3.1)** — extend the single-direction bound to `|D³f(x)[h₁, h₂, h₃]| ≤ 2 |h₁|ₓ |h₂|ₓ |h₃|ₓ`, using the fact that a symmetric trilinear form attains its maximum at a diagonal triple. This opens Layer 3: Hessian comparison, the function bounds, the Dikin ellipsoid and the Newton decrement.
- **The log-determinant (2.5)** — self-concordance of `t ↦ −log det(X + t V)` along lines, via eigenvalues and 2.2–2.3. Nothing else in the roadmap depends on it.
- **The damped Newton method and centering (Layers 4–5)** — these need all of Layer 3, plus the Newton map copied from NewtonAndQuasiNewtonMethods 1.1. Once the two-phase theorem 4.3 is proved, Layer 5 is short, because its other input, the centering gap, is already in place.
