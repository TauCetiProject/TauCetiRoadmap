<!--tauceti-status:v1 {"roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Radau and Lobatto error formulas exists_radau_remainder and exists_lobatto_remainder","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Romberg error formula exists_romberg_sub_integral_eq for general f of class C^(2k+2); only the constant-derivative case is proved","state":"partial"},{"id":"Layer 5","remaining":"the analytic (Bernstein ellipse) and bounded-variation error rates of Clenshaw–Curtis and Gauss–Legendre (5.3, 5.4)","state":"partial"}],"readme_sha":"b9286a8c14ff25f17f7efabea3663ba4cb2ec71add89a2785e2dedcdbf9d233a","roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: GaussQuadratureErrorsAndExtrapolation

This file documents the status of the GaussQuadratureErrorsAndExtrapolation roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: convergence of positive rules (Layer 2, including the Gauss near-best bound) and Euler–Maclaurin (Layer 3). Three are partial. For the Gauss rule the error formula is proved, but Radau and Lobatto have only exactness, positivity and convergence. For Romberg the tableau and its exactness are in place but not the general error formula. On [−1, 1] the Clenshaw–Curtis rule is in place but neither family of error rates.

### Named results

- **The Gauss error formula** — for an orthogonality measure carried by [a, b], with atoms at the endpoints allowed, and f of class C²ⁿ on [a, b], the error of the n-point Gauss rule is f⁽²ⁿ⁾(ξ)/(2n)! · ∫ πₙ² dμ for some ξ ∈ (a, b) ([`exists_gauss_remainder`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Gauss/Remainder.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure.exists_gauss_remainder)).
- **The Gauss rule is near-best** — on a continuous f the n-point Gauss error is at most 2μ(ℝ)E₂ₙ₋₁(f). It comes with a general bound for any rule exact to degree m ([`abs_integral_sub_gauss_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Gauss/NearBest.html#TauCeti.OrthogonalPolynomials.IsOrthogonalityMeasure.abs_integral_sub_gauss_le)).
- **The Euler–Maclaurin expansion of the composite trapezoidal rule** — the trapezoidal sum is the integral plus Bernoulli boundary terms through h²ᵐ, plus a mean value remainder at an interior point. In the periodic case the boundary terms cancel ([`exists_compositeTrapezoid_eulerMaclaurin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.exists_compositeTrapezoid_eulerMaclaurin)).
- **Imhof's theorem and the convergence of Clenshaw–Curtis quadrature** — the Clenshaw–Curtis weights are positive ([`ccWeight_pos`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/ClenshawCurtis.html#TauCeti.ccWeight_pos)), so by Steklov's theorem the rules converge for every continuous integrand on [−1, 1] ([`tendsto_clenshawCurtis`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/ClenshawCurtis.html#TauCeti.tendsto_clenshawCurtis)).
- **Repeated Richardson extrapolation** — if Aⱼ has an expansion in powers h^{pᵢ} through p_K, column k ≤ K converges with order h^{p_k}. The hypotheses are lighter than the roadmap's ([`richardsonTableau_sub_isBigO`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Extrapolation/Richardson.html#TauCeti.richardsonTableau_sub_isBigO)).

### Notable definitions and infrastructure

- **The Radau and Lobatto rules** — the measures |t − a| dμ and |t − a||t − b| dμ give nodes with one or both endpoints fixed. [The Lobatto rule](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/RadauLobatto.html#TauCeti.OrthogonalPolynomials.lobatto_exact) is exact to degree 2n + 1 with positive weights, and the Radau rule is exact to degree 2n. This is what the Radau and Lobatto error formulas will build on.
- **Interpolatory weights and Jacobi's theorem** — the interpolatory rule at m distinct nodes is exact to degree m + k − 1 iff the node polynomial is orthogonal to degree below k. Every rule here is set up through it ([`forall_integral_eval_eq_sum_interpWeight_mul_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Interpolatory.html#TauCeti.forall_integral_eval_eq_sum_interpWeight_mul_iff)).
- **The Romberg tableau** — the Richardson tableau of the trapezoidal sums on 2ⁱ subintervals ([`romberg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Romberg.html#TauCeti.romberg)). It is identified with evaluating an interpolant of the trapezoidal sums at squared step zero, and column k is exact through degree 2k + 1.

### Roadmap coverage

Layers 2 and 3 are done. Layer 2 has Steklov's theorem with its polynomial form, and the near-best bound of 2.2. Layer 3 has the uniform-mesh expansion of 3.1 and the periodic case of 3.2.

Layer 1 is partial. Done are 1.1, all of 1.2, and the exactness and positivity halves of 1.3 and 1.4. A search finds no `exists_radau_remainder` or `exists_lobatto_remainder`.

Layer 4 is partial. 4.1 is proved, and 4.2 has its tableau, its exactness and an error formula for functions whose derivative of order 2k + 2 is constant. There is no `exists_romberg_sub_integral_eq` for general f of class C²ᵏ⁺².

Layer 5 is partial. 5.1 and 5.2 are done: the integrals of Tₖ, the nodes and weights, positivity, symmetry, exactness and convergence. Neither rate theorem of 5.3 or 5.4 is in the tree.

## The frontier

- **Radau and Lobatto error formulas (1.3, 1.4)** — prove `exists_radau_remainder` and `exists_lobatto_remainder`, with γ = ∫ πₙ² against the Radau or Lobatto measure. The route copies the Gauss remainder, and every ingredient it used is now in the tree, as are the Radau and Lobatto exactness results.
- **Romberg error (4.2)** — extend the constant-derivative case to `exists_romberg_sub_integral_eq` for every f of class C²ᵏ⁺² on [a, b], with ξ ∈ [a, b]. The constant-sign Peano kernel form it needs is available as [`exists_integral_sub_sum_eq_of_peanoKernel_sign`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.exists_integral_sub_sum_eq_of_peanoKernel_sign). What remains is the sign of the Romberg kernel.
- **Analytic rates on [−1, 1] (5.3)** — the geometric bounds for Clenshaw–Curtis and Gauss–Legendre on a Bernstein ellipse. The supplier inputs appear to be in the tree: the [Chebyshev coefficient bound for analytic functions](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/Chebyshev/Coeff.html#TauCeti.norm_chebyshevCoeff_le_of_differentiableOn_bernsteinEllipse), summability, and [aliasing at the Chebyshev points](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ExtremaInterpolation.html#TauCeti.eval_T_node_eq_eval_T_chebyshevAlias_node).
- **Bounded-variation rates (5.4)** — the algebraic bounds for integrands whose ν-th derivative has finite variation. A search did not find the bounded-variation Chebyshev coefficient bound (ChebyshevSeriesAndRationalApproximation 3.4), which this target needs.
