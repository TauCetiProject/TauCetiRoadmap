<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGamma","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"algebraic, cosine and sine-exponential Beta forms (2.1); Dirichlet's and Liouville's integrals (2.2-2.3)","state":"partial"},{"id":"Layer 3","remaining":"oscillatory integrals (3.2); the integrals for ψ and γ (3.3) beyond Gauss's; 3.4-3.5","state":"partial"},{"id":"Layer 4","remaining":"odd Pochhammer duplication (4.3); product form of Γ(½+iy)Γ(½−iy) (4.4); Gauss's digamma theorem (4.5); Kummer's series (4.6)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Γ(1+z) as an exponential series on |z| \u003c 2 and the odd series of ψ(1+z) (6.1)","state":"partial"},{"id":"Layer 7","remaining":"the Gamma-quotient bound in the right half-plane (7.4)","state":"partial"},{"id":"Layer 8","remaining":"Temme's integral (8.2); the Beta loop and Pochhammer contours in the pinned form (8.3)","state":"partial"},{"id":"Layer 9","remaining":"Barnes's Beta and modulus integrals (9.2), Ramanujan's integral (9.3), de Branges-Wilson (9.4)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"afe0e0bfacf85b30619d3cc3ce4484ad102a174ea7b067003382b96ee65f1d26","roadmap":"SpecialFunctionsGamma","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: SpecialFunctionsGamma

This file documents the status of the SpecialFunctionsGamma roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done, and Layer 7 lacks only one bound. Layers 2, 3, 4, 6, 8 and 9 are partial: each has some milestones proved, and Layers 3, 8 and 9 each have their first sub-layer complete. Layer 10, the Selberg-type integrals, has not begun.

### Named results

- **Gauss's series for ψ** — ψ(z) = −γ + Σₖ (1/(k + 1) − 1/(k + z)) at every z off the poles. ([`Complex.hasSum_gaussSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_gaussSeries)).
- **Wielandt's theorem** — a function that is holomorphic on Re z > 0, satisfies F(z + 1) = z F(z) and is bounded on 1 ≤ Re z < 2 equals F(1)Γ ([`Complex.eq_mul_Gamma_of_isBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Wielandt.html#Complex.eq_mul_Gamma_of_isBounded)).
- **Gautschi's and Kershaw's inequalities** — Γ(x + 1)/Γ(x + s) lies strictly between x^{1−s} and (x + 1)^{1−s}, and Kershaw sharpens both bounds to exponentials of ψ ([`Real.gautschi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.gautschi), [`Real.kershaw`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.kershaw)).
- **Hankel's loop integral** — 1/Γ(z) for every complex z, as a ray integral times sin πz/π plus a circle integral of radius ε ([`Complex.inv_Gamma_eq_hankel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/HankelLoop.html#Complex.inv_Gamma_eq_hankel)).
- **Cauchy's Beta integral along a vertical line** — (2π)⁻¹ ∫_ℝ (w + it)^{−a} (z − it)^{−b} dt = Γ(a + b − 1)(w + z)^{1−a−b}/(Γ(a)Γ(b)), for Re w, Re z > 0 and Re(a + b) > 1 ([`Complex.integral_vertical_beta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Beta/Vertical.html#Complex.integral_vertical_beta)).

### Notable definitions and infrastructure

- **The polygamma functions** — the iterated derivatives of ψ. Their series, recurrence, reflection and multiplication formulas carry Layer 1 from ψ over to ψ⁽ⁿ⁾ ([`Complex.polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.polygamma)).
- **The coefficients of 1/Γ** — c_k = (1/Γ)^{(k)}(0)/k!. The Maclaurin series of 1/Γ and its ζ-value recurrence are stated through them ([`Complex.invGammaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Taylor.html#Complex.invGammaCoeff)).
- **Termwise differentiation of series** — a locally uniformly convergent series of holomorphic functions may be differentiated term by term. This step takes Gauss's series to the polygamma series ([`HasSumLocallyUniformlyOn.deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocallyUniformLimit.html#HasSumLocallyUniformlyOn.deriv)).

### Roadmap coverage

- **Layers 1 and 5** are done. **Layer 7** is done except for 7.4, the Gamma-quotient bound in the right half-plane.
- **Layer 3** is partial. 3.1 is done: the scaled and two-sided Euler integrals, [Prym's decomposition](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/EulerIntegralForms.html#Complex.Gamma_eq_integral_Ioi_one_add_tsum) and the Cauchy–Saalschütz integral. Of 3.3, only Gauss's integral exists, as ψ(s) + γ = ∫_{x>1} (x⁻¹ − x^{−s})/(x − 1) dx ([`Complex.digamma_add_eulerMascheroniConstant_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.digamma_add_eulerMascheroniConstant_eq_integral)). That is the fourth item's (0, 1) form after t = 1/x. The oscillatory integrals (3.2), the rest of 3.3, and 3.4–3.5 were not found.
- **Layer 4** is partial. 4.1 and 4.2 are done, the latter now with the formula for ψ. In 4.3 the odd-index Pochhammer duplication is missing. In 4.4 the index has an exact formula for |Γ(½ + iy)|² ([`Complex.norm_Gamma_sq_of_re_eq_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/CriticalLine/Basic.html#Complex.norm_Gamma_sq_of_re_eq_one_half)), which earlier reports missed, but not the stated product Γ(½ + iy)Γ(½ − iy). Gauss's digamma theorem (4.5) and Kummer's series (4.6) are missing.
- **Layers 8 and 9** are partial. 8.1 and 9.1 are done. Temme's integral (8.2) was not found. For 8.3, the hypergeometric loop integrals evaluate Pochhammer's double loop in Beta values at zero argument ([`Complex.hypergeometricPochhammerLoop_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Loop/Pochhammer.html#Complex.hypergeometricPochhammerLoop_zero)), but the roadmap's pinned forms are absent. 9.2–9.4 are open.
- **Layer 6** is partial. 6.2 and the ψ(1 + z) series of 6.1 are done. **Layer 2** is partial: it has only the trigonometric and hyperbolic Beta forms. **Layer 10** is untouched.

## The frontier

- **Barnes's Beta integral (9.2)**: the Mellin–Barnes integral of (1 + z)^{−a} on the slit plane is already proved ([`Complex.integral_Gamma_mul_Gamma_sub_mul_cpow_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/Basic.html#Complex.integral_Gamma_mul_Gamma_sub_mul_cpow_neg)). The first formula should follow by the shift s ↦ s + a, and the modulus integral by specialising to z = e^{i(2b−π)}.
- **Temme's integral (8.2)**: 1/Γ(z) as an integral of e^{−zΦ(t)} over (−π, π). Its input, Hankel's integral, is now in place. What remains is the steepest-descent deformation.
- **The last closed forms of Layer 4**: the odd-index duplication (a)_{2n+1} = 2^{2n+1}(a/2)_{n+1}((a + 1)/2)ₙ, and Γ(½ + iy)Γ(½ − iy) = π/cosh πy stated from the existing modulus formula by conjugation. Gauss's digamma theorem (4.5) still needs the discrete Fourier expansion modulo q.
- **The rest of 6.1**: Γ(1 + z) as an exponential of a ζ(k) − 1 series on |z| < 2, and the odd series of ψ(1 + z). Both start from the ψ(1 + z) series that is already proved.
- **The remaining Beta forms and Dirichlet's integral (2.1–2.2)**: the algebraic, cosine and sine-exponential forms, and the simplex integrals. 8.3 in its stated form and Layer 10 wait on these.
