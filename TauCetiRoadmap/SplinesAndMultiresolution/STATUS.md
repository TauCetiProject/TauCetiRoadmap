<!--tauceti-status:v1 {"roadmap":"SplinesAndMultiresolution","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: divided differences of polynomials, the mean value theorem, continuity in the nodes, Leibniz's rule","state":"partial"},{"id":"Layer 2","remaining":"smoothness at multiple knots, divided-difference form, derivative, Peano kernel, Marsden's identity, de Boor–Fix functionals","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"42d8d683a7fc33610616b08ec4e96114e5d73406e17e7f3905ee13fb69d90eea","roadmap":"SplinesAndMultiresolution","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: SplinesAndMultiresolution

This file documents the status of the SplinesAndMultiresolution roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started. Layer 1 (divided differences) has its definition and its distinct-node formulas. Layer 2 (B-splines) has the Cox–de Boor recurrence, the polynomial pieces, support, positivity and the partition of unity. Nothing has landed for spline spaces, cubic splines, multiresolution analysis, Daubechies wavelets or n-term approximation.

### Named results

- **Partition of unity for B-splines** — for a nondecreasing knot sequence and `x ∈ [t k, t n)`, the B-splines of degree `k` with indices `0, …, n − 1` sum to one at `x` ([`sum_bSpline_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.sum_bSpline_eq_one)).
- **Positivity of B-splines** — a B-spline with nondecreasing knots is positive on the open interval between its first and last knots ([`bSpline_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline_pos)). It is also nonnegative everywhere and vanishes outside `[t i, t (i + k + 1))`. The roadmap's combined support headline is stated as two lemmas, [`bSpline_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline_nonneg) and [`bSpline_eq_zero_of_notMem`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline_eq_zero_of_notMem).
- **The explicit formula for divided differences** — on distinct nodes, `[x₀, …, xₙ] f = ∑ᵢ f(xᵢ) ∏_{j ≠ i} (xᵢ − xⱼ)⁻¹`, with only injectivity assumed ([`dividedDifference_eq_sum_nodalWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference_eq_sum_nodalWeight)).
- **The divided difference as a leading coefficient** — on distinct nodes the `n`-th divided difference is the coefficient of `Xⁿ` of the Lagrange interpolant ([`dividedDifference_eq_coeff_interpolate`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference_eq_coeff_interpolate)).

### Notable definitions and infrastructure

- **The divided difference with repeated nodes** ([`dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference)) is total and recursive, taking the normalised derivative `f⁽ⁿ⁾(x₀)/n!` when the first and last nodes agree. Its two-node case is Mathlib's `dslope`. This is the object that the B-spline-as-divided-difference and Peano-kernel theorems of §2.3 need.
- **The B-spline** ([`bSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline)) is defined by the Cox–de Boor recurrence with the `x / 0 = 0` convention at repeated knots.
- **The polynomial pieces** ([`bSplinePoly`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSplinePoly)) run the same recurrence with polynomial coefficients. They have degree at most `k` and [agree with the B-spline](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSpline_eq_eval_bSplinePoly) on each knot interval. This is the bridge Layer 3 needs to treat splines as tuples of polynomial pieces.

### Roadmap coverage

- **Layer 1** is partial. §§1.1–1.2 are done. All of §1.3 is open: the polynomial case, the mean value theorem, continuity in the nodes and Leibniz's rule.
- **Layer 2** is partial. §2.1 is done. In §2.2, support and positivity are done but smoothness at multiple knots is open. §2.3 is untouched: the divided-difference form, the derivative and the Peano kernel. In §2.4 the partition of unity is done, while Marsden's identity and the de Boor–Fix functionals are open.
- **Layers 3–7** are untouched: spline spaces and Curry–Schoenberg, cubic splines, multiresolution analysis, Daubechies wavelets, and n-term approximation.

## The frontier

- **Divided differences of polynomials and the mean value theorem (§1.3)** — the polynomial case should follow from the leading-coefficient theorem on distinct nodes. The mean value theorem needs Rolle's theorem with multiplicities from RungePhenomenonAndLebesgueConstants §1.1, and continuity in the nodes for the repeated-node case.
- **Smoothness at multiple knots (§2.2)** — `C^{k−μ}` at a knot of multiplicity `μ ≤ k`. The polynomial pieces are in place, so what remains is matching derivatives of adjacent pieces.
- **Marsden's identity and the de Boor–Fix functionals (§2.4)** — these sit directly on the partition of unity and the polynomial pieces. They are the input to the Curry–Schoenberg basis theorem of Layer 3.
- **B-splines as divided differences, derivative, Peano kernel (§2.3)** — these need continuity of divided differences in the nodes from §1.3 to pass from distinct to repeated knots.
- **Layer 7 setting** — independent of Layers 1–6. It can start now from Mathlib's unconditional bases and the discrete Hardy inequalities of ApproximationSpaces.
