<!--tauceti-status:v1 {"roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Gauss error formula with interior ξ, Radau and Lobatto measures, nodes, exactness, positivity and errors","state":"untouched"},{"id":"Layer 2","remaining":"Steklov's theorem and its polynomial form; the near-best bound 2μ(ℝ)E₂ₙ₋₁(f) for the Gauss rule","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Richardson tableau with convergence orders; Romberg tableau and its error formula","state":"untouched"},{"id":"Layer 5","remaining":"Chebyshev integrals, Clenshaw–Curtis weights and convergence, analytic and bounded-variation rates","state":"untouched"}],"readme_sha":"b9286a8c14ff25f17f7efabea3663ba4cb2ec71add89a2785e2dedcdbf9d233a","roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: GaussQuadratureErrorsAndExtrapolation

This file documents the status of the GaussQuadratureErrorsAndExtrapolation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3, the Euler–Maclaurin expansion of the trapezoidal rule and its periodic case, is done. Nothing has landed for the other four layers: the Gauss, Radau and Lobatto errors, convergence of positive rules, Richardson–Romberg extrapolation, and the Clenshaw–Curtis and Gauss–Legendre rates on [−1, 1].

### Named results

- **The Euler–Maclaurin expansion of the composite trapezoidal rule** — for f of class C²ᵐ⁺² on [a, b] and h = (b − a)/N, the trapezoidal sum equals the integral plus the boundary terms B₂ₗ/(2l)! h²ˡ (f⁽²ˡ⁻¹⁾(b) − f⁽²ˡ⁻¹⁾(a)) for l ≤ m, plus B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ) with ξ in the open interval. The m = 0 case is sharper than the closed-interval form of the supplier roadmap. ([`exists_compositeTrapezoid_eulerMaclaurin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.exists_compositeTrapezoid_eulerMaclaurin), TauCeti#53883)
- **The trapezoidal rule for periodic integrands** — when f is (b − a)-periodic and C²ᵐ⁺² on ℝ, the boundary terms cancel and the error is the bare remainder B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ). This is the error model behind the very fast convergence of the trapezoidal rule on periodic functions. ([`trapezoidal_sub_integral_of_periodic`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.trapezoidal_sub_integral_of_periodic))

### Notable definitions and infrastructure

- **Mean value form of the Euler–Maclaurin remainder** — the kernel (B₂ₖ − B₂ₖ({x}))/(2k)! has constant sign on [0, N], so integrating a continuous g against it gives B₂ₖ/(2k)! · N · g(z) for some z in (0, N). This is what puts ξ in the open interval. It is a special argument for this kernel, not the general interior mean value theorem for measures with endpoint atoms that Layer 1 needs. ([`exists_integral_bernoulli_sub_bernoulliFun_fract_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/EulerMaclaurin.html#TauCeti.exists_integral_bernoulli_sub_bernoulliFun_fract_mul_eq))
- **Periodic Bernoulli functions** — Bₖ({x}) is interval integrable and, for k ≠ 0, integrates to zero over every interval of integer length. These are the inputs for applying the expansion cell by cell. ([`integral_bernoulliFun_fract_add_intCast_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/EulerMaclaurin.html#TauCeti.integral_bernoulliFun_fract_add_intCast_eq_zero))

### Roadmap coverage

Layer 3 is done: both headlines, 3.1 and 3.2, are proved as stated, including the interior point ξ ∈ (a, b). The unnamed corollary of 3.2, the explicit bound |B₂ₘ₊₂| (b − a) M h²ᵐ⁺²/(2m+2)!, is not stated separately, but it follows by inserting a bound at ξ. Layers 1, 2, 4 and 5 are untouched: none of their named targets (`exists_gauss_remainder`, `radau_lobatto_spec`, `tendsto_sum_iff_of_nonneg`, `richardsonTableau`, `romberg`, `ccWeight`, the Layer 5 rates) has landed.

## The frontier

- **Richardson tableau and its convergence orders (4.1)** — `richardsonTableau` with general increasing exponents and its column-k order h^{p_k}. This is pure algebra on sequences with Mathlib asymptotics and has no outside prerequisite.
- **Romberg error (4.2)** — the error formula for every entry `T_{i,k}` with k ≤ i. Layer 3 is now available. It still needs 4.1 and the Peano kernel sign form from QuadratureRulesAndPeanoKernels 1.1–1.2.
- **Gauss error formula (1.1)** — `exists_gauss_remainder` with ξ ∈ (a, b) for an arbitrary measure on [a, b], endpoint atoms allowed. It needs the OP General supplier definitions, the existence of the Hermite interpolant and the error of Hermite interpolation. The interior mean value step must be proved in general here: the Bernoulli-kernel argument from Layer 3 does not cover it.
- **Steklov's theorem (2.1)** — positive rules whose weight sums converge to the total mass converge on all of C([a, b]) once they converge on a dense set. Its polynomial form follows from Weierstrass, and Clenshaw–Curtis convergence (5.2) depends on it.
- **Radau and Lobatto rules (1.2–1.4)** — the measures, nodes, exactness, positivity and error formulas. They depend on 1.1 and on the kernel polynomials of OP General 6.1.
