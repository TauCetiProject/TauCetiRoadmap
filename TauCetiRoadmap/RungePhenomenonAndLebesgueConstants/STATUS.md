<!--tauceti-status:v1 {"roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"worked examples: Lebesgue constants of up to seven Chebyshev points","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"b86670958fc6b88ef7c8bab496188e85d4c577255c1e62e8cc7db68352d4d125","roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: RungePhenomenonAndLebesgueConstants

This file documents the status of the RungePhenomenonAndLebesgueConstants roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered target of the roadmap is proved. That covers the Hermite error formula (Layer 1), both sides of the equally spaced Lebesgue constant and the logarithmic lower bound for Chebyshev points (Layer 2), and both halves of Runge's example (Layer 3). The one item from the README still missing is a set of worked numerical examples: Lebesgue constants for up to seven Chebyshev points.

### Named results

- **Runge's phenomenon at equally spaced points** — for `n ≥ 1`, the interpolant of `1/(1 + 25x²)` at the `n + 1` equally spaced points of `[−1, 1]` misses the function at `1 − 1/n` by at least `(7/5)ⁿ/(1352 n²)`, which tends to infinity ([`pow_div_le_abs_rungeFunction_sub_interpolate_equispaced`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Equispaced.html#TauCeti.pow_div_le_abs_rungeFunction_sub_interpolate_equispaced)).
- **Convergence of Chebyshev interpolation for Runge's function** — on `[−1, 1]`, the interpolant at `n + 1` Chebyshev points is within `1/sinh((n + 1) arsinh(1/5))` of the function, so the error decays geometrically ([`abs_rungeFunction_sub_interpolate_chebyshevRoot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Chebyshev.html#TauCeti.abs_rungeFunction_sub_interpolate_chebyshevRoot_le)).
- **The Hermite error formula** — if a polynomial of degree below `N = ∑ mᵢ` matches `f` and its first `mᵢ` derivatives at distinct nodes of `[a, b]`, then `f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · ∏(x − xᵢ)^{mᵢ}` for some `ξ ∈ [a, b]`. The proof goes through Rolle's theorem with multiplicities ([`exists_sub_eval_eq_hermite`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HermiteInterpolation.html#TauCeti.exists_sub_eval_eq_hermite)).
- **Exponential growth of equally spaced Lebesgue constants** — for `n ≥ 1`, the Lebesgue constant of the `n + 1` equally spaced points of `[−1, 1]` satisfies `2ⁿ/(4n²) < Λ`, the lower half of Trefethen and Weideman's Theorem 2 ([`lt_lebesgueConstant_equispacedNode`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant/Equispaced.html#TauCeti.lt_lebesgueConstant_equispacedNode)). The matching bound `Λ ≤ 2ⁿ` is [`lebesgueConstant_equispacedNode_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant/Equispaced.html#TauCeti.lebesgueConstant_equispacedNode_le).
- **Logarithmic growth of Chebyshev Lebesgue constants** — the Lebesgue constant of the `n` Chebyshev points is at least `(2/π) log n`. Together with the upper bound from PolynomialInterpolationAndBestApproximation, this pins it between `(2/π) log n` and `(2/π) log n + 3` ([`two_div_pi_mul_log_le_lebesgueConstant_chebyshevRoot`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant/Chebyshev.html#TauCeti.two_div_pi_mul_log_le_lebesgueConstant_chebyshevRoot)).

### Notable definitions and infrastructure

- **The Lebesgue constant as an operator norm** — [`norm_interpolate_le_and_exists_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.norm_interpolate_le_and_exists_eq) shows that interpolation on `C([a, b], ℝ)` multiplies sup norms by at most `Λ`, and that the bound is attained. This is what makes the bounds on `Λ` statements about interpolation itself.
- **Interpolation of the Cauchy kernel** — over a field, with `z` not a node, the interpolant `p` of `1/(x − z)` satisfies `(X − z)p = 1 − ω/ω(z)` ([`X_sub_C_mul_interpolate_inv_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.X_sub_C_mul_interpolate_inv_sub)). This exact error identity, taken over ℂ at `z = i/5`, drives both halves of Runge's example.
- **The Lebesgue function of the Chebyshev points at `1`** — [`lebesgueFunction_chebyshevRoot_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant/Chebyshev.html#TauCeti.lebesgueFunction_chebyshevRoot_one) gives its value as `(1/n) ∑ cot((2i + 1)π/(4n))`. It is derived from closed forms for the [nodal weights](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/LagrangeBasis.html#TauCeti.nodalWeight_range_chebyshevRoot) of the Chebyshev points. With the estimate `cot u ≥ 1/u − u/2`, this endpoint value gives the logarithmic bound.

### Roadmap coverage

Layers 1 and 3 are done, with their worked examples: the cubic Hermite interpolant with its `M(b − a)⁴/384` bound, and Runge's function at 9 and 17 points of each family. Layer 2 is done: 2.1 through 2.5 are all proved as statements about `Λ`. Its equally spaced examples are in place: `Λ = 5/4` for three nodes, explicit brackets for two through nine nodes and for eleven, and [`Λ > 24.66` for eleven nodes](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Polynomial/LebesgueConstant/Equispaced.html#TauCeti.Examples.Equispaced.lt_lebesgueConstant_equispacedNode_ten). A search of the tree found no Chebyshev Lebesgue-constant examples, such as `√2` for two points or `5/3` for three.

## The frontier

- **Chebyshev Lebesgue-constant examples** — the README asks for Lebesgue constants of up to seven Chebyshev points, and none are in the tree. The endpoint formula already gives `λ(1)`, a lower bound for `Λ`: for example `√2` at `n = 2` and `5/3` at `n = 3`. What remains is to compute or bracket `Λ` for each small case.
- **Beyond the roadmap's scope** — the README explicitly sets aside several natural continuations: locating the maximum of the Chebyshev Lebesgue function, the sharper bound `(2/π) log n + 1`, lower bounds for arbitrary nodes, and Faber's theorem. With the numbered targets proved, these are where further work on this subject would go.
