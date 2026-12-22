<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGamma","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"algebraic, cosine and sine-exponential Beta forms (2.1); Dirichlet's and Liouville's integrals (2.2-2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"ψ multiplication (4.2), odd Pochhammer duplication (4.3), Γ(½+iy)Γ(½−iy) (4.4), Gauss's digamma theorem (4.5), Kummer's series (4.6)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Γ(1+z) as an exponential series on |z| \u003c 2 and the odd series of ψ(1+z) (6.1)","state":"partial"},{"id":"Layer 7","remaining":"the Gamma-quotient bound in the right half-plane (7.4)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"afe0e0bfacf85b30619d3cc3ce4484ad102a174ea7b067003382b96ee65f1d26","roadmap":"SpecialFunctionsGamma","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: SpecialFunctionsGamma

This file documents the status of the SpecialFunctionsGamma roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Layers 4 and 7 are mostly done, and Layers 2 and 6 are partial. Layer 3 and the contour-integral Layers 8–10 have not begun.

### Named results

- **Gauss's series for ψ**: ψ(z) = −γ + Σₖ (1/(k + 1) − 1/(k + z)) holds at every z off the poles, not just on the right half-plane. Layers 1, 5 and 7 rest on it ([`Complex.hasSum_gaussSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_gaussSeries)).
- **Wielandt's theorem**: a function that is holomorphic on Re z > 0, satisfies F(z + 1) = z F(z) and is bounded on 1 ≤ Re z < 2 equals F(1)Γ. The limit characterization of Γ on the positive reals sits beside it ([`Complex.eq_mul_Gamma_of_isBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Wielandt.html#Complex.eq_mul_Gamma_of_isBounded), [`Real.eq_Gamma_of_tendsto_ratio`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Wielandt.html#Real.eq_Gamma_of_tendsto_ratio)).
- **Gautschi's and Kershaw's inequalities**: Γ(x + 1)/Γ(x + s) lies strictly between x^{1−s} and (x + 1)^{1−s}. Kershaw sharpens both bounds to exponentials of (1 − s)ψ at shifted points ([`Real.gautschi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.gautschi), [`Real.kershaw`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GautschiKershaw.html#Real.kershaw)).
- **The Maclaurin series of the reciprocal Gamma function**: 1/Γ(z) = Σ c_k z^k on all of ℂ, with c₂ = γ, and a recurrence that writes each c_k in terms of ζ values ([`Complex.hasSum_invGammaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Taylor.html#Complex.hasSum_invGammaCoeff), [`Complex.invGammaCoeff_recurrence`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Taylor.html#Complex.invGammaCoeff_recurrence)).
- **The bounds on vertical lines**: |Γ(x + iy)| ≤ |Γ(x)| for every real x off the poles, and |Γ(x + iy)| ≥ (sech πy)^{1/2} Γ(x) for x ≥ ½ ([`Complex.norm_Gamma_add_mul_I_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/Bounds.html#Complex.norm_Gamma_add_mul_I_le), [`Complex.norm_Gamma_add_mul_I_ge`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/Bounds.html#Complex.norm_Gamma_add_mul_I_ge)).

### Notable definitions and infrastructure

- **The polygamma functions**: defined as the iterated derivatives of digamma. They come with their series, recurrence, reflection and multiplication formulas, which carry everything Layer 1 says about ψ over to ψ⁽ⁿ⁾ ([`Complex.polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.polygamma)).
- **The coefficients of 1/Γ**: c_k = (1/Γ)^{(k)}(0)/k!, identified with the coefficients of the formal Taylor series ([`Complex.invGammaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Reciprocal/Taylor.html#Complex.invGammaCoeff)).
- **Termwise differentiation of series**: a locally uniformly convergent series of holomorphic functions may be differentiated term by term. This step takes Gauss's series to the polygamma series ([`HasSumLocallyUniformlyOn.deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocallyUniformLimit.html#HasSumLocallyUniformlyOn.deriv)).

### Roadmap coverage

- **Layers 1 and 5** are done. Layer 1 includes the [reflection](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma/Functional.html#Complex.polygamma_one_sub) and [multiplication](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma/Functional.html#Complex.polygamma_mul_nat) formulas for ψ⁽ⁿ⁾, which the previous snapshot listed as missing. Layer 5 is closed by the two series of trigamma values (5.3).
- **Layer 7** is done except for 7.4, the Gamma-quotient bound in the right half-plane.
- **Layer 4** is partial. 4.1 is done. Gauss's multiplication formula for Γ is in ([`Complex.prod_Gamma_add_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Multiplication.html#Complex.prod_Gamma_add_div)), but its form for ψ is not. 4.3 has the Lah expansions and the even-index Pochhammer duplication ([`TauCeti.ascPochhammer_eval_two_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.ascPochhammer_eval_two_mul)), but no odd-index form was found. 4.4 is done except for Γ(½ + iy)Γ(½ − iy) = π/cosh πy. Gauss's digamma theorem (4.5) and Kummer's series (4.6) are missing.
- **Layer 6** is partial. 6.2 is done. Of 6.1, the series of ψ(1 + z) on |z| < 1 exists ([`Complex.hasSum_digamma_one_add_add_eulerMascheroniConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Taylor/Series.html#Complex.hasSum_digamma_one_add_add_eulerMascheroniConstant)). The exponential form of Γ(1 + z) on |z| < 2 and the odd series of ψ(1 + z) do not.
- **Layer 2** is partial. Only the trigonometric and hyperbolic forms of the Beta integral exist. The algebraic, cosine and sine-exponential forms are missing, and so are Dirichlet's and Liouville's integrals.
- **Layers 3, 8, 9 and 10** are untouched. For Layer 3, the closest result is the case ν = 1 of the scaled Euler integral ([`Complex.integral_exp_neg_mul_rpow_Ioi_of_re_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.html#Complex.integral_exp_neg_mul_rpow_Ioi_of_re_pos)), and it is not the milestone.

## The frontier

- **The multiplication formula for ψ (4.2)**: ψ(nz) = (1/n) Σ ψ(z + k/n) + log n. This is the logarithmic derivative of Gauss's multiplication formula, which is already proved.
- **The last closed forms of 4.3–4.4**: the odd-index duplication (a)_{2n+1} = 2^{2n+1}(a/2)_{n+1}((a + 1)/2)ₙ, and Γ(½ + iy)Γ(½ − iy) = π/cosh πy. The latter is the reflection formula at ½ + iy, as for the ¼ case that is already done.
- **The rest of 6.1**: Γ(1 + z) as an exponential of a ζ(k) − 1 series on |z| < 2, and the odd series of ψ(1 + z). Both start from the ψ(1 + z) series that is already proved, and need the bound 0 < ζ(k) − 1 ≤ 3·2^{−k} and the identity theorem.
- **Gauss's digamma theorem (4.5)**: ψ(p/q) in closed form. Gauss's series off the poles is available. What remains is the discrete Fourier expansion modulo q and the logarithm series at roots of unity.
- **The remaining real forms of the Beta integral and Dirichlet's integral (2.1–2.2)**: Layers 8 and 10 wait on these. Only the real case of Dirichlet's integral exists, as a probability statement the README treats as an input.
