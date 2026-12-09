<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGamma","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reflection and multiplication formulas for polygamma (1.4)","state":"partial"},{"id":"Layer 2","remaining":"algebraic, cosine and sine-exponential Beta forms (2.1); Dirichlet's and Liouville's integrals (2.2-2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Pochhammer duplication (4.3); Wielandt, Gauss multiplication, vertical-line values, Gauss digamma theorem, Kummer series","state":"partial"},{"id":"Layer 5","remaining":"series of trigamma values (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"bounds on vertical lines (7.3) and the Gamma-quotient bound in the right half-plane (7.4)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"afe0e0bfacf85b30619d3cc3ce4484ad102a174ea7b067003382b96ee65f1d26","roadmap":"SpecialFunctionsGamma","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsGamma

This file documents the status of the SpecialFunctionsGamma roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the reflection and multiplication formulas for ψ⁽ⁿ⁾. Layers 5 and 7 are each more than half done: the series summed by ψ, the balanced products, and the inequalities of Gautschi, Kershaw and at x and 1/x are all proved. Layers 2 and 4 are only started, and Layers 3, 6 and 8–10 have not begun.

### Named results

- **Gauss's series for ψ** — ψ(z) = −γ + Σₖ (1/(k + 1) − 1/(k + z)) at every z off the poles, not just on the right half-plane. Most of Layers 5–7 is built on it ([`Complex.hasSum_gaussSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_gaussSeries)).
- **The series of the polygamma functions** — for n ≥ 1 and z off the poles, ψ⁽ⁿ⁾(z) = (−1)ⁿ⁺¹ n! Σₖ (k + z)⁻ⁿ⁻¹, absolutely convergent. The values ψ⁽ⁿ⁾(1) = (−1)ⁿ⁺¹ n! ζ(n + 1) follow from it ([`Complex.hasSum_polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.hasSum_polygamma)).
- **Gautschi's and Kershaw's inequalities** — Γ(x + 1)/Γ(x + s) lies strictly between x^{1−s} and (x + 1)^{1−s}, and more sharply between exp((1 − s)ψ(x + √s)) and exp((1 − s)ψ(x + (s + 1)/2)). ([`Real.gautschi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.gautschi), [`Real.kershaw`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.kershaw)).
- **The inequality at x and 1/x** — for x > 0, 1/Γ(x) + 1/Γ(1/x) ≤ 2, with equality at x = 1. Its squared form is also proved ([`Real.inv_Gamma_add_inv_Gamma_inv_le_two`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/SumInequality.html#Real.inv_Gamma_add_inv_Gamma_inv_le_two)).
- **Balanced infinite products** — when Σ aₖ = Σ bₖ, the product over j of ∏ₖ (aₖ + j)/(bₖ + j) converges to a quotient of Gamma values. The Wallis product is a special case ([`TauCeti.hasProd_balanced`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/BalancedProduct.html#TauCeti.hasProd_balanced)).

### Notable definitions and infrastructure

- **The polygamma functions** — defined as the iterated derivatives of digamma, with analyticity off the poles and the derivative relation. ([`Complex.polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.polygamma)).
- **Termwise differentiation of series** — a locally uniformly convergent series of holomorphic functions may be differentiated term by term. This is the step from Gauss's series to the polygamma series ([`HasSumLocallyUniformlyOn.deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocallyUniformLimit.html#HasSumLocallyUniformlyOn.deriv)).
- **Partial products as quotients of Gauss's sequence** — the finite balanced products are written exactly as quotients of `GammaSeq`, so Euler's limit gives their infinite limits. The product for Γ(x)²/|Γ(x + iy)|² is obtained the same way ([`TauCeti.prod_range_prod_div_eq_GammaSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/BalancedProduct.html#TauCeti.prod_range_prod_div_eq_GammaSeq)).

### Roadmap coverage

- **Layer 1** is partial. 1.1, 1.2, 1.3 and 1.5 are done. Of 1.4, only the recurrence of ψ⁽ⁿ⁾ has landed; the reflection and multiplication formulas have not.
- **Layer 2** is partial. Of 2.1, the trigonometric and hyperbolic forms of the Beta integral are done, plus a two-sided hyperbolic variant. The algebraic, cosine and sine-exponential forms are missing, and so are Dirichlet's and Liouville's integrals (2.2–2.3).
- **Layer 4** is partial. It has only the Lah numbers and the Lah expansions of 4.3; Pochhammer duplication and 4.1, 4.2 and 4.4–4.6 are missing.
- **Layer 5** is partial. 5.1, 5.2 and 5.4 are done, and the series of trigamma values (5.3) is not.
- **Layer 7** is partial. 7.1 and 7.2 are done, and the bounds on vertical lines (7.3) and the Gamma-quotient bound (7.4) are not.
- **Layers 3, 6, 8, 9 and 10** are untouched. The Taylor bounds for log Γ at 1 that were proved for 7.1 are inequalities, not the Maclaurin series of Layer 6.

## The frontier

- **Reflection and multiplication of ψ⁽ⁿ⁾ (1.4)** — reflection comes from differentiating Mathlib's reflection formula for ψ n times. Multiplication comes from splitting the polygamma series by residues mod m. Both would complete Layer 1.
- **The upper bound on vertical lines (7.3)** — every factor of the product for Γ(x)²/|Γ(x + iy)|² is at least 1, and that product is proved here ([`TauCeti.hasProd_Gamma_norm_quotient`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/ModulusProduct.html#TauCeti.hasProd_Gamma_norm_quotient)). So |Γ(x + iy)| ≤ |Γ(x)| is close. The lower bound needs the vertical-line values of 4.4.
- **Series of trigamma values (5.3)** — Σ (−1)ᵏ ψ′(k) = −π²/8 and Σ ψ′(k + 1)/k = ζ(3). Both need only the series of ψ′ and an exchange of summation.
- **The Maclaurin series of ψ(1 + z) and log Γ(1 + z) (Layer 6)** — these depend only on Layer 1. Expanding Gauss's series, now available off the poles, gives coefficients that are the ζ values already proved.
- **The rest of the Beta integral's real forms (2.1–2.2)** — the algebraic form by a Möbius substitution, the cosine and exponential forms by a contour on the half disk, and Dirichlet's integral by induction on dimension. Layers 8 and 10 wait on these.
