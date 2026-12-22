<!--tauceti-status:v1 {"roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Gauss error formula with interior ξ; Radau and Lobatto measures, nodes, exactness, positivity and error formulas","state":"untouched"},{"id":"Layer 2","remaining":"the near-best bound 2μ(ℝ)E₂ₙ₋₁(f) for the Gauss rule (abs_integral_sub_gauss_le)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Romberg tableau and its error formula exists_romberg_sub_integral_eq","state":"partial"},{"id":"Layer 5","remaining":"Chebyshev integrals, Clenshaw–Curtis weights, positivity and convergence, analytic and bounded-variation rates","state":"untouched"}],"readme_sha":"b9286a8c14ff25f17f7efabea3663ba4cb2ec71add89a2785e2dedcdbf9d233a","roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: GaussQuadratureErrorsAndExtrapolation

This file documents the status of the GaussQuadratureErrorsAndExtrapolation roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 (Euler–Maclaurin and its periodic case) is done. Layers 2 and 4 each have their first half. Steklov's theorem and its polynomial form are proved, and so is Richardson extrapolation with its convergence orders. Still missing there are the Gauss near-best bound and the Romberg error formula. Nothing has landed for the Gauss, Radau and Lobatto errors (Layer 1) or for the Clenshaw–Curtis and Gauss–Legendre rates on [−1, 1] (Layer 5).

### Named results

- **The Euler–Maclaurin expansion of the composite trapezoidal rule** — for f of class C²ᵐ⁺² on [a, b], the trapezoidal sum is the integral plus the Bernoulli boundary terms through h²ᵐ, plus a mean value remainder at an interior point ξ ∈ (a, b) ([`exists_compositeTrapezoid_eulerMaclaurin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.exists_compositeTrapezoid_eulerMaclaurin)).
- **The trapezoidal rule for periodic integrands** — for a (b − a)-periodic integrand the boundary terms cancel, leaving only the remainder B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ) ([`trapezoidal_sub_integral_of_periodic`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.trapezoidal_sub_integral_of_periodic)).
- **Repeated Richardson extrapolation** — if Aⱼ = A(qʲ) has the expansion a₀ + Σ cᵢ hⱼ^{pᵢ} through p_K, column k ≤ K of the tableau converges to a₀ with order h^{p_k} (Gautschi NA, Theorem 3.2.2). It needs only q > 0 and nonzero exponents, which is weaker than the roadmap's ordered positive exponents and q < 1 ([`richardsonTableau_sub_isBigO`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Extrapolation/Richardson.html#TauCeti.richardsonTableau_sub_isBigO)).
- **Steklov's theorem** — positive rules on a finite measure carried by [a, b] converge for every continuous function iff they converge on a dense set ([`tendsto_sum_iff_of_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Steklov.html#TauCeti.tendsto_sum_iff_of_nonneg)).
- **Convergence of positive rules exact on polynomials** — positive rules with nodes in [a, b] that are eventually exact on every polynomial converge for every continuous function. This is the form Clenshaw–Curtis convergence will use ([`tendsto_sum_of_nonneg_of_exact`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Steklov.html#TauCeti.tendsto_sum_of_nonneg_of_exact)).

### Notable definitions and infrastructure

- **The Richardson tableau** — `T_{j,0} = A_j` and `T_{j,k+1} = T_{j,k} + (T_{j,k} − T_{j−1,k})/(q^{−p_k} − 1)`, with general exponents. The Romberg tableau is meant to be this tableau applied to trapezoidal sums ([`richardsonTableau`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Extrapolation/Richardson.html#TauCeti.richardsonTableau)).
- **Approximation principle for quadrature** — rules with bounded Σ|wᵢ| whose nodes lie in a set carrying the measure converge on every function approximable there by integrable functions on which they converge. Both Steklov's theorem and its polynomial forms reduce to it ([`tendsto_sum_smul_of_forall_exists_approx`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Quadrature/Steklov.html#TauCeti.tendsto_sum_smul_of_forall_exists_approx)).
- **Mean value form of the Euler–Maclaurin remainder** — the constant-sign Bernoulli kernel gives an interior mean value point. This is specific to that kernel, not the general interior step for measures with endpoint atoms that Layer 1 needs ([`exists_integral_bernoulli_sub_bernoulliFun_fract_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/EulerMaclaurin.html#TauCeti.exists_integral_bernoulli_sub_bernoulliFun_fract_mul_eq)).

### Roadmap coverage

Layer 3 is done: 3.1 and 3.2 hold as stated, with ξ ∈ (a, b). Layers 2 and 4 are partial:
- In Layer 2, 2.1 (Steklov and its polynomial form) is proved, but the near-best bound `abs_integral_sub_gauss_le` of 2.2 is not in the tree.
- In Layer 4, 4.1 is proved, but `romberg` and `exists_romberg_sub_integral_eq` of 4.2 are not.

Layers 1 and 5 are untouched. A search finds no `exists_gauss_remainder`, Radau or Lobatto measures, nodes or errors, no `legendreMeasure` or `integral_chebyshevT`, no Clenshaw–Curtis nodes or weights, and none of the rates.

## The frontier

- **Romberg tableau and error (4.2)** — define `romberg` as the Richardson tableau of the trapezoidal sums with q = 1/2 and exponents 2k + 2, and prove the error formula for `T_{i,k}` with k ≤ i. Both 3.1 and 4.1 are now available. The remaining input is the constant-sign Peano kernel form from QuadratureRulesAndPeanoKernels 1.1–1.2.
- **Near-best bound for the Gauss rule (2.2)** — the error is at most 2μ(ℝ)E₂ₙ₋₁(f). The ingredients are in the tree: [`bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.bestApproxError) with attained best approximations, and Gauss exactness with positive Christoffel numbers summing to μ(ℝ) ([`gauss_quadrature`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gauss_quadrature)).
- **Gauss error formula (1.1)** — `exists_gauss_remainder` with ξ ∈ (a, b) for measures with endpoint atoms. The [error of Hermite interpolation](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HermiteInterpolation.html#TauCeti.exists_sub_eval_eq_hermite) and Gauss exactness are available. The interior mean value step for a general measure still has to be proved here.
- **Clenshaw–Curtis rule (5.1–5.2)** — `legendreMeasure`, the integrals of Tₖ, the nodes and weights, Imhof positivity and exactness. With these, convergence follows directly from the polynomial form of Steklov's theorem.
- **Radau and Lobatto rules (1.2–1.4)** — measures, nodes, exactness, positivity and errors. They depend on 1.1 and on the kernel polynomials of OP General 6.1.
