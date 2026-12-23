<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAppell","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"analyticity of the four series in (x, y) and joint holomorphy in the parameters (1.3); the coupled series (1.7)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"a named 𝐅₁ on appellDomain1 equal to Euler's integral (end of 3.1); joint holomorphy and properties (3.2); the system (3.3); 3.4–3.5","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Burchnall–Chaundy expansion and its cases (6.2), the Euler integral (6.3), the fibre sum and connection at infinity (6.4)","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"b8c9dda44b7b7856d1e63ff9e2992f178e3ef5a212141364f06ea0df095056ea","roadmap":"SpecialFunctionsAppell","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SpecialFunctionsAppell

This file documents the status of the SpecialFunctionsAppell roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 7 are done, and Layer 1 is done apart from the analyticity statements and the coupled series. Layer 3 has its main step: `𝐅₁` continues analytically to its principal domain, and its Euler integral is in place. Layer 6 has the system of `𝐅₄`. Layers 4 and 5, for the functions `F₃` and `F₂`, have not begun.

### Named results

- **Analytic continuation of `𝐅₁`**: for all complex parameters, the regularized `F₁` series continues analytically from the simplex to the domain where neither `1 − x` nor `1 − y` lies on `(−∞, 0]` ([`exists_isAppellContinuation_F1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Continuation.html#Complex.exists_isAppellContinuation_F1)). With [uniqueness of continuations](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation.eqOn), this gives `F₁` its principal branch.
- **Euler's integral for `F₁`**: for `0 < Re α < Re γ`, the integral is jointly holomorphic in parameters and variables on the principal domain, and it sums the Appell series on the bidisc ([`hasSum_appellF1EulerIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/EulerIntegral.html#Complex.hasSum_appellF1EulerIntegral)).
- **Expansions in Gauss functions**: each of the four regularized series is a convergent sum of Gauss functions of `x` with powers of `y`, for all parameters on its series domain (DLMF 16.13), as in [`hasSum_regularizedAppellF1Series_fiber`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/GaussExpansion.html#Complex.hasSum_regularizedAppellF1Series_fiber).
- **The systems of `𝐅₄`, `G₂` and `G₃`**: `𝐅₄` satisfies its pair of second-order equations (DLMF 16.14.4) for all parameters ([`regularizedAppellF4_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F4/System.html#Complex.regularizedAppellF4_pde_fst)). Horn's `G₂` and `G₃` satisfy theirs on their convergence domains ([`hornG3_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn/Systems.html#Complex.hornG3_pde_fst)).
- **Convergence of the four Appell series**: the series of `𝐅₁` and `𝐅₃` converge absolutely on the bidisc, the series of `𝐅₂` on the simplex, and the series of `𝐅₄` on `√‖x‖ + √‖y‖ < 1`, for all parameters ([`summable_norm_appellF4Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Convergence.html#Complex.summable_norm_appellF4Coeff)).

### Notable definitions and infrastructure

- **The regularized series and their calculus.** The series run from [`regularizedAppellF1Series`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF1Series) to [`regularizedAppellF4`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF4), with classical counterparts such as [`appellF1Series`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.appellF1Series). They now have their derivatives in both variables and their full set of contiguous relations. Among these are the relations that raise `γ − α`, `γ − β` and `γ − β − β′` in every term, which the existence constructions of Layers 3–5 need.
- **The principal domains and continuation.** [`appellDomain1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain1) and [`appellDomain2`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain2) are open, connected and star-shaped. Together with [`IsAppellContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation), they are where the principal branches live.
- **Double power series.** A series with a summable majorant [is analytic on the corresponding polydisc](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DoublePowerSeries.html#Complex.analyticOnNhd_tsum_mul_pow_mul_pow), and it can be [differentiated termwise](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DoublePowerSeries.html#Complex.hasDerivAt_tsum_mul_pow_mul_pow_left). A coefficient recurrence then becomes an Euler-operator identity, which is how the systems are proved.

### Roadmap coverage

- **Layers 2 and 7** are done.
- **Layer 1** is partial. Milestones 1.1–1.2 and 1.4–1.6 are done. In 1.3, the symmetries, conjugation and axis values are done. There is no stand-alone analyticity statement for the four series in `(x, y)`; for `𝐅₁` it follows on the bidisc from the continuation. Joint holomorphy in the parameters is also missing, and so is the coupled series of 1.7.
- **Layer 3** is partial. Of 3.1, the holomorphy of the Euler integral, its agreement with the series, and existence are done. Still missing are a named function `𝐅₁` on `appellDomain1` and its equality with the Euler integral there, as well as 3.2–3.5.
- **Layer 6** is partial: 6.1 is done, but none of 6.2–6.4.
- **Layers 4 and 5** are untouched, although the contiguous relations they need are in place.

## The frontier

- **The function `𝐅₁` on its principal domain (3.1–3.2)**: name the continuation, and prove that it equals the Euler integral on `appellDomain1` in the Euler region. Then prove joint holomorphy in all parameters and carry the contiguous relations, symmetries and derivatives over by the identity theorem. All the ingredients are present.
- **The system and transformations of `F₁` (3.3–3.5)**: the derivative and operator machinery is ready. The transformations need the Euler integral identification first.
- **`𝐅₃` and `𝐅₂` (Layers 4–5)**: Euler's integrals over the triangle and the square, and existence of continuation by the same shift argument as for `𝐅₁`.
- **Analyticity of the four series and the coupled series (1.3, 1.7)**: state analyticity in `(x, y)` and joint holomorphy in the parameters. Separately, group the double series by `m + n` to get `𝐅(α, β; γ; x + y)`.
- **The Burchnall–Chaundy expansion (6.2)**: it needs a coefficient identity, 3.2, and SpecialFunctionsHypergeometric 4.2 and 5.1, and it opens the way to 6.3. The fibre sum and connection at infinity (6.4) also remain.
