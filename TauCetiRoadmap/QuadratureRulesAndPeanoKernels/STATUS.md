<!--tauceti-status:v1 {"roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the step-halving identities T_{2n} = (T_n + M_n)/2 and (4T_{2n} − T_n)/3 = S_n (2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"1f31226a31a8965f4a4312c0f4de5842fdae6019d2260d4597faee6d89d44c3b","roadmap":"QuadratureRulesAndPeanoKernels","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: QuadratureRulesAndPeanoKernels

This file documents the status of the QuadratureRulesAndPeanoKernels roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: the Peano kernel theorem, the closed Newton–Cotes rules, the Pólya–Steklov convergence criterion and both error bounds for the periodic trapezoidal rule. Layer 2 has all three composite mean value errors, for the trapezoidal, midpoint and Simpson rules. Only the step-halving identities (2.4) are still missing.

### Named results

- **The Peano kernel theorem**: for a rule that is exact in degree `m` and has its nodes in `[a, b]`, and for `f` of class `C^{m+1}`, the error is `(1/m!) ∫_a^b K(t) f⁽ᵐ⁺¹⁾(t) dt` ([`integral_sub_sum_eq_integral_peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.integral_sub_sum_eq_integral_peanoKernel)). When `K` keeps one sign, a [mean value form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.exists_integral_sub_sum_eq_of_peanoKernel_sign) follows.
- **The analytic strip bound for the periodic trapezoidal rule**: if `f` is holomorphic and bounded by `M` on `|Im z| < a`, and `2π`-periodic on `ℝ`, the `N`-point rule on `[0, 2π]` has error at most `4πM/(e^{aN} − 1)` ([`norm_trapezoid_sub_integral_le_of_strip`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/Strip.html#TauCeti.norm_trapezoid_sub_integral_le_of_strip)). Periodicity is assumed only on the real line, which is weaker than the roadmap's hypothesis.
- **The composite Simpson error**: for `f` of class `C⁴` and `n ≥ 1` panels, `∫_a^b f − S_n(f) = −(b − a) h⁴/180 · f⁽⁴⁾(ξ)` for some `ξ ∈ [a, b]` ([`exists_integral_sub_simpsonRule_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/SimpsonRule.html#TauCeti.exists_integral_sub_simpsonRule_eq)). The trapezoidal and midpoint errors have the matching forms `(b − a) h²/12 · f''(ξ)` ([trapezoidal](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/Basic.html#TauCeti.exists_trapezoidal_error_eq)) and `(b − a) h²/24 · f''(ξ)` ([midpoint](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/MidpointRule.html#TauCeti.exists_integral_sub_midpointRule_eq)).
- **The Pólya–Steklov criterion**: a sequence of rules, each with distinct nodes in `[a, b]`, converges for every continuous integrand if and only if it converges on polynomials and the sums `∑ |wᵢ|` stay bounded ([`tendsto_sum_mul_integral_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/QuadratureConvergence.html#TauCeti.tendsto_sum_mul_integral_iff)).
- **The nine-node Newton–Cotes weights**: the closed rule with nine equally spaced nodes on `[0, 1]` has the weights `(989, 5888, −928, 10496, −4540, 10496, −928, 5888, 989)/28350`, so some of its weights are negative ([`newtonCotesWeight_eight`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.newtonCotesWeight_eight)).

### Notable definitions and infrastructure

- **The Peano kernel**: the rule's error on the truncated power `(y − t)₊ᵐ` ([`peanoKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/PeanoKernel.html#TauCeti.peanoKernel)). The composite midpoint and Simpson constants come from applying it panel by panel.
- **Newton–Cotes weights**: the integrals of the Lagrange basis polynomials at the nodes `i/n` ([`newtonCotesWeight`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.newtonCotesWeight)). They are characterised as the unique solution of the moment equations ([`eq_newtonCotesWeight_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/NewtonCotes.html#TauCeti.eq_newtonCotesWeight_iff)), so each explicit weight table reduces to a finite linear-algebra check.
- **Point evaluations as functionals**: on bounded continuous functions, a weighted sum of evaluations at distinct points has norm `∑ |wᵢ|` ([`norm_sum_smul_evalCLM`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Bounded/EvalCLM.html#BoundedContinuousFunction.norm_sum_smul_evalCLM)). This connects Banach–Steinhaus to the necessity half of the convergence criterion.

### Roadmap coverage

Layers 1, 3, 4 and 5 are done. In Layer 3, the Newton–Cotes rules are exact in degree `n`, and in degree `n + 1` for even `n`, and their weights are tabulated for up to eleven nodes. In Layer 5, both the [matching-odd-derivatives bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.abs_trapezoidal_error_le_of_odd_deriv_eq) (5.1) and the analytic strip bound (5.2) are proved. Layer 2 is partial. The mean value forms of the trapezoidal (2.1), midpoint (2.2) and Simpson (2.3) errors are proved. Earlier reports listed 2.1 as open, but the tree index holds it. A search of the tree index found nothing for the step-halving identities (2.4).

## The frontier

- **Step halving (2.4)**: prove `T_{2n} = (T_n + M_n)/2` and `(4T_{2n} − T_n)/3 = S_n`. Mathlib's trapezoidal rule, [`midpointRule`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/MidpointRule.html#TauCeti.midpointRule) and [`simpsonRule`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/SimpsonRule.html#TauCeti.simpsonRule) are all available. What remains is to reindex finite sums by parity. This is the last open target on the roadmap.
