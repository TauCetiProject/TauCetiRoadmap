<!--tauceti-status:v1 {"roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the mean value form of the composite trapezoidal error (2.1) and the step-halving identities (2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the analytic strip bound 4πM/(e^{aN} − 1) for holomorphic periodic integrands (5.2)","state":"partial"}],"readme_sha":"1f31226a31a8965f4a4312c0f4de5842fdae6019d2260d4597faee6d89d44c3b","roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: QuadratureRulesAndPeanoKernels

This file documents the status of the QuadratureRulesAndPeanoKernels roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 4 are done: the Peano kernel theorem, the closed Newton–Cotes rules and the Pólya–Steklov convergence criterion. Layers 2 and 5 are partial. The midpoint and Simpson errors and the trapezoidal bound for smooth periodic integrands are proved. Still open are the mean value form of the trapezoidal error, the step-halving identities and the analytic strip bound.

### Named results

- **The Peano kernel theorem** — for a rule exact in degree `m` with nodes in `[a, b]` and `f` of class `C^{m+1}`, the error is `(1/m!) ∫_a^b K(t) f⁽ᵐ⁺¹⁾(t) dt` ([`integral_sub_sum_eq_integral_peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.integral_sub_sum_eq_integral_peanoKernel)). When `K` keeps one sign, a [mean value form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.exists_integral_sub_sum_eq_of_peanoKernel_sign) follows.
- **The composite Simpson error** — for `f` of class `C⁴` and `n ≥ 1` panels, `∫_a^b f − S_n(f) = −(b − a) h⁴/180 · f⁽⁴⁾(ξ)` for some `ξ ∈ [a, b]` ([`exists_integral_sub_simpsonRule_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/SimpsonRule.html#TauCeti.exists_integral_sub_simpsonRule_eq)).
- **The nine-node Newton–Cotes weights** — the closed rule with nine equally spaced nodes on `[0, 1]` has the weights `(989, 5888, −928, 10496, −4540, 10496, −928, 5888, 989)/28350`, so it has negative weights ([`newtonCotesWeight_eight`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.newtonCotesWeight_eight)).
- **The Pólya–Steklov criterion** — a sequence of rules, each with distinct nodes in `[a, b]`, converges for every continuous integrand if and only if it converges on polynomials and the sums `∑ |wᵢ|` are bounded ([`tendsto_sum_mul_integral_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/QuadratureConvergence.html#TauCeti.tendsto_sum_mul_integral_iff)).
- **The trapezoidal bound for matching odd derivatives** — if the odd derivatives of `f` up to order `2m − 1` agree at `a` and `b`, then `|T_N(f) − ∫_a^b f| ≤ |B_{2m}|/(2m)! · h^{2m} ∫_a^b |f⁽²ᵐ⁾|`. This covers one period of a smooth periodic function ([`abs_trapezoidal_error_le_of_odd_deriv_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.abs_trapezoidal_error_le_of_odd_deriv_eq), [periodic form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.abs_trapezoidal_error_le_of_periodic)).

### Notable definitions and infrastructure

- **The Peano kernel** — the rule's error on the truncated power `(y − t)₊ᵐ`, taken to vanish for `y ≤ t` ([`peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.peanoKernel)). This is the object through which the midpoint and Simpson constants are obtained panel by panel.
- **Newton–Cotes weights** — the integrals over `[0, 1]` of the Lagrange basis polynomials at the nodes `i/n` ([`newtonCotesWeight`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.newtonCotesWeight)). They are characterised as the unique solution of the moment equations ([`eq_newtonCotesWeight_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.eq_newtonCotesWeight_iff)), which turns each explicit weight table into a finite linear-algebra check.
- **Point evaluations as functionals** — on bounded continuous functions, a weighted sum of evaluations at distinct points has norm `∑ |wᵢ|` ([`norm_sum_smul_evalCLM`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Bounded/EvalCLM.html#BoundedContinuousFunction.norm_sum_smul_evalCLM)). This is the bridge from Banach–Steinhaus to the necessity half of the convergence criterion.

### Roadmap coverage

Layer 1 (1.1, 1.2) is done. Layer 3 is done: 3.1 is proved in both parts, exactness in degree `n` and in degree `n + 1` for even `n`. 3.2 is proved with explicit weights for one to eleven nodes, including the eleven-node table, and positivity for the listed cases. Layer 4 (4.1) is done. Layer 2 is partial. The midpoint rule (2.2), with the [`(b − a) h²/24` error](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/MidpointRule.html#TauCeti.exists_integral_sub_midpointRule_eq), and Simpson's rule (2.3) are done. The mean value form of the trapezoidal error (2.1) and the step-halving identities (2.4) have not landed. Layer 5 is partial: 5.1 is done and 5.2 has not begun.

## The frontier

- **Step halving (2.4)** — prove `T_{2n} = (T_n + M_n)/2` and `(4T_{2n} − T_n)/3 = S_n`. Both [`midpointRule`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/MidpointRule.html#TauCeti.midpointRule) and [`simpsonRule`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/SimpsonRule.html#TauCeti.simpsonRule) now exist, so what remains is a reindexing of finite sums by parity.
- **Trapezoidal rule, mean value form (2.1)** — sharpen Mathlib's `C²` trapezoidal bound to `T_N(f) − ∫ f = (b − a) h²/12 · f''(ξ)`. The roadmap's route uses only Mathlib plus an intermediate-value argument. The panel-by-panel route through the mean value form of the Peano kernel theorem is also available now.
- **Analytic periodic integrands (5.2)** — the bound `4πM/(e^{aN} − 1)` for `2π`-periodic `f` holomorphic and bounded by `M` on the strip `|Im z| < a`. It needs the Fourier coefficient decay obtained by shifting contours with Cauchy's theorem on rectangles, and the aliasing identity for roots of unity. Nothing for it has landed.
