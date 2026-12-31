<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGamma","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the algebraic, cosine and sine-exponential Beta forms of 2.1","state":"partial"},{"id":"Layer 3","remaining":"oscillatory integrals (3.2); integrals for ψ and γ beyond Gauss's (3.3); sector expansion of ψ⁽ⁿ⁾ (3.5)","state":"partial"},{"id":"Layer 4","remaining":"odd Pochhammer duplication (4.3); the product Γ(½+iy)Γ(½−iy) (4.4); Kummer's series (4.6)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the Gamma-quotient bound in the right half-plane (7.4)","state":"partial"},{"id":"Layer 8","remaining":"Temme's integral (8.2); the Beta loop and Pochhammer contours in the pinned form (8.3)","state":"partial"},{"id":"Layer 9","remaining":"Ramanujan's integral (9.3) and the de Branges-Wilson integral (9.4)","state":"partial"},{"id":"Layer 10","remaining":"Carlson and general Landau (10.1); Aomoto, complex and negative c (10.2-10.3); Dyson's integral (10.4)","state":"partial"}],"readme_sha":"afe0e0bfacf85b30619d3cc3ce4484ad102a174ea7b067003382b96ee65f1d26","roadmap":"SpecialFunctionsGamma","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpecialFunctionsGamma

This file documents the status of the SpecialFunctionsGamma roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 5 and 6 are done, and Layer 7 lacks only one bound. Layers 2, 3, 4, 8 and 9 are partial, each lacking a few named formulas. Layer 10 has Selberg's integral and its Laguerre and Mehta limits for real parameters with c ≥ 0, but nothing of its complex-parameter continuation.

### Named results

- **Gauss's series for ψ** — ψ(z) = −γ + Σₖ (1/(k + 1) − 1/(k + z)) at every z off the poles ([`Complex.hasSum_gaussSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_gaussSeries)).
- **Wielandt's theorem** — a function that is holomorphic on Re z > 0, satisfies F(z + 1) = z F(z) and is bounded on 1 ≤ Re z < 2 equals F(1)Γ ([`Complex.eq_mul_Gamma_of_isBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Wielandt.html#Complex.eq_mul_Gamma_of_isBounded)).
- **Gauss's digamma theorem** — for integers 0 < p ≤ q, ψ(p/q) = −γ − log q − (π/2) cot(πp/q) + ½ Σₖ cos(2πkp/q) log(2 − 2 cos(2πk/q)) ([`Real.digamma_natCast_div_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Digamma/Rational.html#Real.digamma_natCast_div_natCast)).
- **Dirichlet's integral** — over the simplex, ∫ (1 − Σ tₖ)^{zₙ−1} ∏_{k<n} tₖ^{zₖ−1} dt = ∏ Γ(zₖ)/Γ(Σ zₖ) for complex exponents with positive real parts. ([`TauCeti.integral_simplex_dirichlet`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Dirichlet/Simplex.html#TauCeti.integral_simplex_dirichlet)).
- **Barnes's Beta integral** — (2π)⁻¹ ∫_ℝ Γ(c + iy + a) Γ(b − c − iy) z^{−c−iy} dy = Γ(a + b) z^a (1 + z)^{−a−b} for −Re a < c < Re b and z in the slit plane ([`Complex.integral_Gamma_mul_Gamma_mul_cpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/BarnesBeta.html#Complex.integral_Gamma_mul_Gamma_mul_cpow)).

### Notable definitions and infrastructure

- **The polygamma functions** — the iterated derivatives of ψ. Their series, recurrence, reflection and multiplication formulas carry Layer 1 over from ψ to ψ⁽ⁿ⁾ ([`Complex.polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.polygamma)).
- **The coefficients of 1/Γ** — c_k = (1/Γ)^{(k)}(0)/k!. The Maclaurin series of 1/Γ and its recurrence in ζ values are stated through them ([`Complex.invGammaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Taylor.html#Complex.invGammaCoeff)).
- **Extending a local power series** — a power series of a holomorphic function at a point remains valid on every disc of holomorphy about it. This takes the Taylor identities of 6.1 from |z| < 1 out to |z| < 2 ([`HasFPowerSeriesAt.hasFPowerSeriesOnBall_of_differentiableOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/Basic.html#HasFPowerSeriesAt.hasFPowerSeriesOnBall_of_differentiableOn)).

### Roadmap coverage

- **Layers 1, 5 and 6** are done. **Layer 7** is done except for 7.4, the Gamma-quotient bound in the right half-plane.
- **Layer 2** is partial. 2.2 and 2.3 are done. Of 2.1, only the trigonometric and hyperbolic forms exist; the algebraic, cosine and sine-exponential forms were not found.
- **Layer 3** is partial. 3.1 and 3.4 are done. Of 3.3, only Gauss's integral exists. The oscillatory integrals (3.2) and the sector expansion of ψ⁽ⁿ⁾ (3.5) were not found. On the positive real axis, [Alzer's brackets](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Polygamma.html#TauCeti.neg_one_pow_mul_iteratedDeriv_digamma_lt_polygammaStirlingSum) bound ψ⁽ⁿ⁾ by its Stirling partial sums.
- **Layer 4** is partial. 4.1, 4.2 and 4.5 are done. 4.3 has the Lah expansions and the [even duplication](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.ascPochhammer_eval_two_mul) but not the odd one. 4.4 has |Γ(½ + iy)|² but not the product Γ(½ + iy)Γ(½ − iy) as stated. Kummer's series (4.6) is missing.
- **Layers 8 and 9** are partial. 8.1, 9.1 and 9.2 are done. Temme's integral (8.2), the pinned Beta loops of 8.3, Ramanujan's integral (9.3) and the de Branges–Wilson integral (9.4) were not found.
- **Layer 10** is partial. Earlier reports called it untouched. [Selberg's integral](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Selberg/Basic.html#TauCeti.integral_selberg), its [Laguerre form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Selberg/Exponential.html#TauCeti.integral_laguerre_selberg) and [Mehta's integral](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Selberg/Exponential.html#TauCeti.integral_mehta) all exist for real a, b > 0 and c ≥ 0, at m = 0. Not found: Carlson's theorem, Landau's theorem on a general measure space, Aomoto's extension, complex and negative c, and Dyson's integral.

## The frontier

- **The remaining Beta forms (2.1)**: the algebraic form on the slit plane, and the cosine and sine-exponential forms for every b. Ramanujan's integral (9.3) is built on the exponential form.
- **Selberg's integral on its full range (10.2–10.3)**: Aomoto's factor t₁ ⋯ t_m, complex parameters, and Re c down to −min(1/n, Re a/(n − 1), Re b/(n − 1)). This needs 10.1. Only the [Laplace-transform form of Landau's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Landau.html#TauCeti.hasLaplace_ofReal_of_ae_nonneg_of_mem_ball) is available, and the general Carlson theorem that Dyson's integral (10.4) needs was not found.
- **Temme's integral (8.2)**: 1/Γ(z) as an integral of e^{−zΦ(t)} over (−π, π). [Hankel's integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/HankelLoop.html#Complex.inv_Gamma_eq_hankel) is in place, so what remains is the steepest-descent deformation.
- **The last closed forms of Layer 4**: the odd duplication (a)_{2n+1} = 2^{2n+1}(a/2)_{n+1}((a + 1)/2)ₙ; the product Γ(½ + iy)Γ(½ − iy) = π/cosh πy, which follows from the modulus formula by conjugation; and Kummer's Fourier series, which first needs the local convergence test for Fourier series.
- **The rest of Layer 3**: the oscillatory integrals, the other integrals for ψ and γ, and the sector expansion of ψ⁽ⁿ⁾ through Watson's lemma.
