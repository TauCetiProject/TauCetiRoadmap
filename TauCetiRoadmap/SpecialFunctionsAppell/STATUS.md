<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAppell","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"analyticity and joint holomorphy (1.3), derivatives (1.4), Gauss expansions as sums (1.5), contiguous relations (1.6), coupled series (1.7)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the systems of G₂ and G₃ (7.2)","state":"partial"}],"readme_sha":"b8c9dda44b7b7856d1e63ff9e2992f178e3ef5a212141364f06ea0df095056ea","roadmap":"SpecialFunctionsAppell","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SpecialFunctionsAppell

This file documents the status of the SpecialFunctionsAppell roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the principal domains and uniqueness of continuation, is done. Layer 1 has its coefficients, convergence, and the four series with their symmetries and axis values, but not their analyticity, derivatives, expansions or contiguous relations. Layer 7 has `G₂` and `G₃` with their convergence and analyticity, but not their systems. Layers 3–6, the four functions on their principal domains, have not begun.

### Named results

- **Convergence of the four Appell series** — for all parameters, the series of `𝐅₁` and `𝐅₃` converge absolutely on the bidisc, the series of `𝐅₂` on the simplex `‖x‖ + ‖y‖ < 1`, and the series of `𝐅₄` on `√‖x‖ + √‖y‖ < 1`, as in DLMF 16.13.1–16.13.4. The simplex is sharp for `𝐅₂` on the diagonal ([`summable_norm_appellF1Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Convergence.html#Complex.summable_norm_appellF1Coeff), [`summable_norm_appellF4Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Convergence.html#Complex.summable_norm_appellF4Coeff), [`summable_norm_appellF2Coeff_one_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Convergence.html#Complex.summable_norm_appellF2Coeff_one_iff)).
- **Uniqueness of Appell continuations** — two analytic continuations of the same series from the simplex to a preconnected set containing the origin agree there. In particular they agree on both principal domains ([`IsAppellContinuation.eqOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation.eqOn)).
- **Convergence and analyticity of Horn's `G₂` and `G₃`** — the series converge absolutely and are analytic, `G₂` on the bidisc and `G₃` on `‖x‖ + ‖y‖ < 1/4`, as in DLMF 16.14.5–16.14.6 ([`summable_hornG3`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn.html#Complex.summable_hornG3), [`analyticOnNhd_hornG2`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn.html#Complex.analyticOnNhd_hornG2)).
- **The classical Appell coefficients** — when no bottom parameter is a non-positive integer, the regularized coefficient times the Gamma factors of the bottom parameters is the coefficient of DLMF 16.13 ([`gamma_mul_appellF1Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.gamma_mul_appellF1Coeff)).
- **Horn's recurrences for the Appell coefficients** — for all parameters, including the poles of Gamma, the coefficients satisfy recurrences of degree two in each index, which makes each series hypergeometric in Horn's sense ([`appellF1Coeff_recurrence_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF1Coeff_recurrence_left)).

### Notable definitions and infrastructure

- **The regularized Appell series as functions**, from [`regularizedAppellF1Series`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF1Series) to [`regularizedAppellF4`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF4). They come with the exchange symmetries, conjugation, values on the axes as regularized Gauss series and the reductions at `β′ = 0`, which together are milestone 1.3 apart from analyticity.
- **The principal domains** [`appellDomain1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain1) and [`appellDomain2`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain2) are open, connected and star-shaped, and contain the simplex. With [`IsAppellContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation), they are the stage on which Layers 3–5 will build `𝐅₁`, `𝐅₃` and `𝐅₂`.
- **Analyticity of double power series**: a series `∑ c_{m,n} xᵐ yⁿ` with a summable majorant at radii `r₁, r₂` is analytic on that polydisc ([`analyticOnNhd_tsum_mul_pow_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DoublePowerSeries.html#Complex.analyticOnNhd_tsum_mul_pow_mul_pow)). It already gives the analyticity of `G₂` and `G₃`, and is the natural tool for the four Appell series.

### Roadmap coverage

- **Layer 1** is partial. The coefficients and recurrences (1.1) and convergence (1.2) are done. Of 1.3, the symmetries, conjugation and axis values are done, but analyticity and joint holomorphy in the parameters are not. Derivatives (1.4), the Gauss expansions as sums (1.5), contiguous relations (1.6) and the coupled series (1.7) are missing. Only the coefficient-level row decomposition for 1.5 is in place.
- **Layer 2** is done.
- **Layer 7** is partial: 7.1 is done, and the systems (7.2) remain.
- **Layers 3–6** are untouched. The definition of `F₄` exists, but none of 6.1–6.4.

## The frontier

- **Analyticity of the four series (1.3)**: apply the double-power-series lemma to the coefficient bounds to get analyticity of `𝐅₁`–`𝐅₄` on their domains, then joint holomorphy in the parameters. The rest of Layer 1 and all of Layers 3–6 wait on this.
- **Derivatives (1.4)**: termwise differentiation, giving `∂ₓ𝐅₁ = α β 𝐅₁(α + 1; β + 1, β′; γ + 1)` and its analogues. This needs analyticity first.
- **Contiguous relations (1.6)**: these are coefficient identities, so the relations of the first display could start now. The relations that raise `γ − α` in every term are the ones the existence constructions of 3.1, 4.1 and 5.1 need. The operator relations of `𝐅₁` need 1.4.
- **Gauss expansions and the coupled series (1.5, 1.7)**: turn the existing row decompositions into `HasSum` statements by summing fibrewise over the absolutely convergent double series. Group by `m + n` for 1.7.
- **The systems of `G₂` and `G₃` (7.2)**: the shift recurrence [`pochZ_add_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn.html#Complex.pochZ_add_one) gives the coefficient recurrences, so this needs only the derivative machinery of 1.4.
