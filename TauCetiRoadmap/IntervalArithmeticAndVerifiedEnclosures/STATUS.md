<!--tauceti-status:v1 {"roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"7d634686df9d5edcd2985cd0a71bb4d462b910de8748441c64cca35397f178f9","roadmap":"IntervalArithmeticAndVerifiedEnclosures","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: IntervalArithmeticAndVerifiedEnclosures

This file documents the status of the IntervalArithmeticAndVerifiedEnclosures roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All seven layers are done. Every headline target has a proof in the tree: the endpoint rules, the fundamental theorem and its overestimation orders, outward rounding, verified linear systems, the interval Newton and Krawczyk tests, all four forms of Plum's theorem, and the projection constants. What remains is to combine results that are already proved, and the downstream applications.

### Named results

- **The fundamental theorem of interval arithmetic** — every value of an expression on a box lies in its natural extension ([`IntervalExpr.eval_mem_enclosure`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Expression.html#TauCeti.IntervalExpr.eval_mem_enclosure)), and the extension equals the range when no variable occurs twice.
- **Verified solution of interval linear systems** — if the interval residual `R(b − Ax̃) + (I − RA)X` lies in the interior of `X`, then every matrix of the family is nonsingular and every solution lies in `x̃` plus the residual ([`verified_linearSystem`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/VerifiedLinearSystem.html#TauCeti.verified_linearSystem)).
- **Krawczyk's test** — if the Krawczyk values `−R f(x̃) + (I − RM) y` lie in the interior of the box for every Jacobian `M` and every `y` in the box, then `f` has exactly one zero there ([`krawczyk`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Krawczyk.html#TauCeti.krawczyk)). Its [interval form](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Krawczyk.html#TauCeti.krawczyk_of_linearResidual) takes the hypothesis on the computed interval operator. It complements the [multivariate interval Newton test](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Newton/Multivariate.html#TauCeti.intervalNewton).
- **Plum's existence and enclosure theorem** — a residual bound `δ`, an inverse bound `K` and a derivative modulus `g` with `δ ≤ α/K − ∫₀^α g` prove a zero within `α`. This holds in the [dense-range case](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/PlumEnclosure.html#TauCeti.exists_zero_of_plum_denseRange) and in the [compact case](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/PlumEnclosure.html#TauCeti.exists_zero_of_plum_compact) `F = L₀ + N`, together with local uniqueness and a remainder form.
- **Interpolation is the `H¹₀`-projection** — on any mesh of `[a, b]`, the `H¹₀`-orthogonal projection onto the piecewise linear functions is the nodal interpolant ([`W1p0.coe_starProjection_toD1p0L_eq_gradient_pwLinearInterpolation`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Enclosure/InterpolationProjection.html#TauCeti.W1p0.coe_starProjection_toD1p0L_eq_gradient_pwLinearInterpolation)). Combined with [the constant `h/π`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Enclosure/ProjectionConstants.html#TauCeti.sum_integral_sq_deriv_sub_slope_le), this is what makes Plum's inverse bound computable for elliptic problems.

### Notable definitions and infrastructure

- **Boxes and interval matrices.** [`box`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Box.html#TauCeti.box), [`matrixBox`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Matrix.html#TauCeti.matrixBox) and [`intervalMulVec`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Matrix.html#TauCeti.intervalMulVec) let the verification theorems of Layers 5–6 be stated on sets of real points and matrices. Each interval computation then follows as a corollary. The README's `intervalMatrix` is `matrixBox` in the library.
- **The interior-inclusion spectral bound.** [`Matrix.spectralRadius_lt_one_of_mapsTo_interior`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/InteriorInclusion.html#Matrix.spectralRadius_lt_one_of_mapsTo_interior) says that an affine map sending a box into its interior has spectral radius below one. It is proved through a Collatz–Wielandt bound, and it supplies the nonsingularity step for both the linear solver and Krawczyk's test.
- **Compact nonlinear maps.** [`IsCompactMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/Nonlinear.html#TauCeti.IsCompactMap) describes continuous maps that send bounded sets to relatively compact ones. The theorem that [their derivatives are compact operators](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/Nonlinear.html#TauCeti.IsCompactMap.isCompactOperator_fderiv) feeds the Fredholm step of Plum's compact case. A [Schaefer fixed-point theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SchauderFixedPoint.html#TauCeti.schaeferFixedPoint) for these maps came with them.

### Roadmap coverage

- **Layers 1–5 are done:** interval operations, expressions and the fundamental theorem, both overestimation orders, outward rounding with both width bounds, and verified linear systems with point and interval data.
- **Layer 6 is done:**
  - the univariate test and the interval mean value theorem;
  - the interval Newton test, with its Newton set enclosed by the linear-system residual ([`intervalNewton_of_linearResidual`](https://taucetiproject.org/docs/TauCeti/Numerics/Interval/Newton/Enclosure.html#TauCeti.intervalNewton_of_linearResidual));
  - Krawczyk's test and its interval form.
- **Layer 7 is done:**
  - Plum's theorem in its dense-range, compact, uniqueness and remainder forms;
  - from 7.2: the Aubin–Nitsche bounds, Wirtinger's inequality, the constant `h/π`, and the identification of interpolation as the `H¹₀`-projection.

## The frontier

- **The assembled constant `C(h) = h/π`.** The README reads off `C = h/π` in the Aubin–Nitsche bound for `X = H¹₀(a, b)` from the projection identity together with the `h/π` bound. A search found no single theorem that states this instance. The `h/π` bound is stated cell by cell on a uniform partition, for functions with pointwise second derivatives, while the projection identity is stated for Sobolev classes. Joining them needs the `h/π` bound in the Sobolev setting.
- **Computer-assisted existence proofs for elliptic problems.** This is the README's downstream use of 7.1 with 7.2: apply Plum's compact case with a computed inverse bound. All the ingredients are now in place.
- **Verified zero search in floating point.** The Newton and Krawczyk tests are stated over the reals with interval hypotheses. Running them under the outward rounding of Layer 4, as a branch-and-bound search would, is a downstream consumer named by the README. It is not one of the roadmap's own targets.
