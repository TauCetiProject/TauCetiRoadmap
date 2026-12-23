<!--tauceti-status:v1 {"roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2–2.3 as bounds on lebesgueConstant (Lebesgue-function bounds are proved); 2.4 Chebyshev endpoint value; 2.5 (2/π) log n lower bound","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"b86670958fc6b88ef7c8bab496188e85d4c577255c1e62e8cc7db68352d4d125","roadmap":"RungePhenomenonAndLebesgueConstants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: RungePhenomenonAndLebesgueConstants

This file documents the status of the RungePhenomenonAndLebesgueConstants roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done: the Hermite error formula, and both halves of Runge's example. Layer 2, on Lebesgue constants, is partial. The operator-norm identity is proved. The two equally spaced bounds are proved for the Lebesgue function but not yet stated for `Λ`. The Chebyshev endpoint value and the logarithmic lower bound have not begun.

### Named results

- **Runge's phenomenon at equally spaced points** — for `n ≥ 1`, the interpolant of `1/(1 + 25x²)` at the `n + 1` equally spaced points of `[−1, 1]` misses the function at `1 − 1/n` by at least `(7/5)ⁿ/(1352 n²)`, which tends to infinity ([`pow_div_le_abs_rungeFunction_sub_interpolate_equispaced`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Equispaced.html#TauCeti.pow_div_le_abs_rungeFunction_sub_interpolate_equispaced)).
- **Convergence of Chebyshev interpolation for Runge's function** — on `[−1, 1]`, the interpolant at `n + 1` Chebyshev points is within `1/sinh((n + 1) arsinh(1/5))` of the function, so the error decays geometrically ([`abs_rungeFunction_sub_interpolate_chebyshevRoot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Chebyshev.html#TauCeti.abs_rungeFunction_sub_interpolate_chebyshevRoot_le)).
- **The Hermite error formula** — if a polynomial of degree below `N = ∑ mᵢ` matches `f` and its first `mᵢ` derivatives at distinct nodes of `[a, b]`, then `f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · ∏(x − xᵢ)^{mᵢ}` for some `ξ ∈ [a, b]`. It rests on Rolle's theorem with multiplicities ([`exists_sub_eval_eq_hermite`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HermiteInterpolation.html#TauCeti.exists_sub_eval_eq_hermite), [`exists_iteratedDerivWithin_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LocalExtr/Rolle.html#TauCeti.exists_iteratedDerivWithin_eq_zero)).
- **The Lebesgue constant is the norm of interpolation** — on `C([a, b], ℝ)`, interpolation multiplies sup norms by at most `Λ`, and some `f` with `‖f‖ ≤ 1` attains the bound ([`norm_interpolate_le_and_exists_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.norm_interpolate_le_and_exists_eq)).
- **Interpolation of the Cauchy kernel** — over a field, with `z` not a node, the interpolant `p` of `1/(x − z)` satisfies `(X − z)p = 1 − ω/ω(z)`. This exact error identity drives both halves of Runge's example ([`X_sub_C_mul_interpolate_inv_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.X_sub_C_mul_interpolate_inv_sub)).

### Notable definitions and infrastructure

- **Equally spaced points** — [`equispacedNode`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/EquispacedNode.html#TauCeti.equispacedNode) gives the points `−1 + 2j/n`. It is the shared convention of Layers 2 and 3.
- **Lagrange basis at equally spaced points** — [`abs_eval_basis_equispacedNode`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/EquispacedNode/Lebesgue.html#TauCeti.abs_eval_basis_equispacedNode) writes `|ℓⱼ(x)|` as `C(n, j)/n!` times a product of `|t − k|`, with `t = n(x + 1)/2`. Both equally spaced Lebesgue bounds follow from this formula.
- **Runge's function and its exact error** — [`rungeFunction_sub_eval_interpolate`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Runge/Basic.html#TauCeti.rungeFunction_sub_eval_interpolate) writes the interpolation error at any real nodes as `ω(x) Im((ω(i/5)(x − i/5))⁻¹)/5`. A [parity lemma for symmetric node polynomials](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange.html#Lagrange.eval_nodal_range_at_neg_of_symm) turns this formula into the lower bound at equally spaced points.

### Roadmap coverage

Layer 1 is done, including its worked example: the [cubic Hermite interpolant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/HermiteInterpolation.html#Polynomial.hermiteCubic) with the uniform error bound `M(b − a)⁴/384`. Layer 3 is done. 3.1, 3.2 and 3.3 are all proved, and the examples at 9 and 17 points of each family are in. Layer 2 is partial. 2.1 is proved. For 2.2 and 2.3, the Lebesgue function of the equally spaced points is shown to be [at most `2ⁿ`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/EquispacedNode/Lebesgue.html#TauCeti.sum_abs_eval_basis_equispacedNode_le) on `[−1, 1]`. It is also shown to [exceed `2ⁿ/(4n²)`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/EquispacedNode/Lebesgue.html#TauCeti.two_pow_div_lt_sum_abs_eval_basis_equispacedNode) at `−1 + 1/n`. However, the statements `lt_lebesgueConstant_equispacedNode` and `lebesgueConstant_equispacedNode_le` about `Λ` are not in the tree. 2.4 and 2.5 are untouched, and the tree holds nothing on the Chebyshev Lebesgue function at `1` or a `(2/π) log n` bound.

## The frontier

- **Equally spaced Lebesgue constants (2.2, 2.3)** — restate the existing Lebesgue-function bounds as `2ⁿ/(4n²) < Λ ≤ 2ⁿ`. This takes [`lebesgueFunction_le_lebesgueConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.lebesgueFunction_le_lebesgueConstant) and [`lebesgueConstant_le_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.lebesgueConstant_le_iff). The mathematics is done.
- **Chebyshev Lebesgue function at the endpoint (2.4)** — prove `λ(1) = (1/n) ∑ cot((2i + 1)π/(4n))`. The needed node polynomial, [`nodal_range_chebyshevRoot`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Nodal.html#TauCeti.nodal_range_chebyshevRoot), `ω = T n/2ⁿ⁻¹`, is already available.
- **Logarithmic lower bound for Chebyshev points (2.5)** — prove `Λ ≥ (2/π) log n` from 2.4, using the inequality `cot u ≥ 1/u − u/2` and a telescoping logarithm sum. It is blocked only on 2.4.
