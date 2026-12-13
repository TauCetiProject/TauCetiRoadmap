<!--tauceti-status:v1 {"roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the operator-norm identity 2.1, equally spaced bounds 2.2–2.3, Chebyshev endpoint value 2.4 and log lower bound 2.5","state":"untouched"},{"id":"Layer 3","remaining":"3.2: turn the (7/5)^n/(1352 n^2) node-polynomial bound into a lower bound on the equally spaced interpolation error, with equispacedNode","state":"partial"}],"readme_sha":"b86670958fc6b88ef7c8bab496188e85d4c577255c1e62e8cc7db68352d4d125","roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: RungePhenomenonAndLebesgueConstants

This file documents the status of the RungePhenomenonAndLebesgueConstants roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Rolle's theorem with multiplicities and the Hermite error, is done. In Layer 3, Runge's example, the Cauchy-kernel identity and the Chebyshev convergence half are proved, and the equally spaced divergence half is down to its last step. Layer 2, Lebesgue constants, has not begun.

### Named results

- **The Hermite error formula** — if a polynomial of degree below `N = ∑ mᵢ` matches `f` and its first `mᵢ` derivatives at distinct nodes of `[a, b]`, then `f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · ∏(x − xᵢ)^{mᵢ}` for some `ξ ∈ [a, b]` ([`exists_sub_eval_eq_hermite`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HermiteInterpolation.html#TauCeti.exists_sub_eval_eq_hermite)).
- **Rolle's theorem with multiplicities** — a function `N` times continuously differentiable on an interval, with zeros of total multiplicity `N + 1` at distinct points, has a zero of its `N`-th derivative there ([`exists_iteratedDerivWithin_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LocalExtr/Rolle.html#TauCeti.exists_iteratedDerivWithin_eq_zero); a variant assuming only continuity of the lower derivatives is [`exists_iteratedDerivWithin_eq_zero_of_continuousOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LocalExtr/Rolle.html#TauCeti.exists_iteratedDerivWithin_eq_zero_of_continuousOn)).
- **Convergence of Chebyshev interpolation for Runge's function** — on `[−1, 1]` the interpolant of `1/(1 + 25x²)` at `n + 1` Chebyshev points is within `1/sinh((n + 1) arsinh(1/5))`, for every `n` ([`abs_rungeFunction_sub_interpolate_chebyshevRoot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Chebyshev.html#TauCeti.abs_rungeFunction_sub_interpolate_chebyshevRoot_le)).
- **Interpolation of the Cauchy kernel** — over a field, with `z` not a node, the interpolant `p` of `1/(x − z)` satisfies `(X − z)p = 1 − ω/ω(z)`; this is the exact error identity behind both halves of Runge's example ([`X_sub_C_mul_interpolate_inv_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.X_sub_C_mul_interpolate_inv_sub)).
- **The equally spaced node-polynomial estimate** — for `n ≥ 1`, the node polynomial of the `n + 1` equally spaced points, evaluated at `1 − 1/n` and divided by `26` times its modulus at `i/5`, is at least `(7/5)ⁿ/(1352 n²)`. It is the quantitative core of Runge's divergence, but not yet stated as an interpolation error ([`pow_div_le_prod_abs_sub_div_sqrt_prod_equispaced`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Equispaced.html#TauCeti.pow_div_le_prod_abs_sub_div_sqrt_prod_equispaced)).

### Notable definitions and infrastructure

- **Runge's function and its exact error** — [`rungeFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Basic.html#TauCeti.rungeFunction) is `1/(1 + 25x²)`. [`rungeFunction_sub_eval_interpolate`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Basic.html#TauCeti.rungeFunction_sub_eval_interpolate) writes its interpolation error at any real nodes as `ω(x) Im((ω(i/5)(x − i/5))⁻¹)/5`. That formula serves both node families: [`abs_rungeFunction_sub_eval_interpolate_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Basic.html#TauCeti.abs_rungeFunction_sub_eval_interpolate_le) bounds the error above by `|ω(x)|/|ω(i/5)|`, and the equally spaced half needs the matching lower bound.
- **Chebyshev polynomials on the imaginary axis** — [`abs_sinh_mul_le_norm_T_complex_sinh_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ImaginaryAxis.html#Polynomial.Chebyshev.abs_sinh_mul_le_norm_T_complex_sinh_mul_I) gives `|sinh(ny)| ≤ ‖T n(i sinh y)‖`. This exponential growth is what makes Chebyshev interpolation converge.
- **Logarithmic integral for the denominator** — [`integral_log_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Integrals/Log/Interval.html#TauCeti.integral_log_sq_add_sq) evaluates `∫ log(c² + x²)`. It feeds [`prod_equispaced_sq_add_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Equispaced.html#TauCeti.prod_equispaced_sq_add_sq_le), which controls `|ω(i/5)|` at equally spaced points.

### Roadmap coverage

Layer 1 is done: both 1.1 and 1.2 are proved in the generality the roadmap asks for. Layer 3 is partial. 3.1 and 3.3 are proved, and for 3.2 the definition of Runge's function and the numerator and denominator estimates are in. The stated theorem `pow_div_le_abs_rungeFunction_sub_interpolate_equispaced` has not landed, and neither has the definition `equispacedNode`: the estimates are written with the points `−1 + 2j/n` directly. Layer 2 is untouched: nothing for 2.1–2.5 has landed, and this material does not show whether the copied definitions `lebesgueFunction` and `lebesgueConstant` exist yet.

## The frontier

- **Divergence at equally spaced points (3.2)** — use the symmetry of the nodes to show that `ω(i/5)` is real or purely imaginary. Then convert the existing `(7/5)ⁿ/(1352 n²)` ratio bound into a lower bound on `|f(1 − 1/n) − pₙ(1 − 1/n)|`, and introduce `equispacedNode` so that the statement matches Layer 2's convention.
- **The Lebesgue constant as the norm of interpolation (2.1)** — bring in the Lebesgue function and constant, then prove `‖p_f‖ ≤ Λ‖f‖` with equality attained, using Tietze extension of sign data at the nodes.
- **Equally spaced Lebesgue constants (2.2, 2.3)** — prove the bounds `2ⁿ/(4n²) < Λ ≤ 2ⁿ`. Both are elementary binomial-coefficient estimates once 2.1's definitions and `equispacedNode` exist.
- **Chebyshev Lebesgue function at the endpoint (2.4)** — prove `λ(1) = (1/n) ∑ cot((2i + 1)π/(4n))`. This needs the node polynomial of the Chebyshev points from PolynomialInterpolationAndBestApproximation.
- **Logarithmic lower bound for Chebyshev points (2.5)** — prove `Λ ≥ (2/π) log n`. It follows from 2.4 through a cotangent inequality and a telescoping logarithm sum.
