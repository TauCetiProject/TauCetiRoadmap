<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAppell","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the coupled series summing to 𝐅(α, β; γ; x + y) (1.7)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"symmetry, conjugation, axis values and the γ relation of 𝐅₁ on appellDomain1 (3.2); the system (3.3); transformations and reduction (3.4–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Burchnall–Chaundy expansion and its cases (6.2), the Euler integral (6.3), the fibre sum and connection at infinity (6.4)","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"b8c9dda44b7b7856d1e63ff9e2992f178e3ef5a212141364f06ea0df095056ea","roadmap":"SpecialFunctionsAppell","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SpecialFunctionsAppell

This file documents the status of the SpecialFunctionsAppell roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 7 are done, and Layer 1 lacks only the coupled series. Layer 3 has its principal branch: `𝐅₁` is defined on its principal domain, equals Euler's integral there and is jointly holomorphic in all parameters, but its system, transformations and reduction have not begun. Layer 6 has only the system of `𝐅₄`, and Layers 4 and 5, for `F₃` and `F₂`, have not begun.

### Named results

- **The principal branch of `F₁` and its Euler integral** — the regularized function [`𝐅₁`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/PrincipalBranch.html#Complex.regularizedAppellF1) is the analytic continuation of the series from the simplex to the domain where neither `1 − x` nor `1 − y` lies on `(−∞, 0]`. It equals the series on the bidisc and [equals Euler's integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/PrincipalBranch.html#Complex.regularizedAppellF1_eq_eulerIntegral) on that whole domain when `0 < Re α < Re γ` (DLMF 16.15.1). Existence comes from [`exists_isAppellContinuation_F1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Continuation.html#Complex.exists_isAppellContinuation_F1).
- **Joint holomorphy of `𝐅₁`** — `𝐅₁` is [holomorphic in all four parameters and both variables](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F1/Joint.html#Complex.differentiableOn_regularizedAppellF1) on `ℂ⁴ × appellDomain1`. This lets identities proved on the bidisc or in the Euler region spread to all parameters.
- **Joint analyticity of the four Appell series** — each regularized series is analytic in its parameters and `(x, y)` together on its convergence domain: the bidisc for `𝐅₁` and `𝐅₃`, the simplex for `𝐅₂`, and `√‖x‖ + √‖y‖ < 1` for `𝐅₄` (DLMF 16.13, as in [`analyticOnNhd_uncurry_regularizedAppellF4`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Analytic.html#Complex.analyticOnNhd_uncurry_regularizedAppellF4)).
- **Expansions in Gauss functions** — each of the four series is a convergent sum of Gauss functions of `x` times powers of `y`, for all parameters, as in [`hasSum_regularizedAppellF1Series_fiber`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/GaussExpansion.html#Complex.hasSum_regularizedAppellF1Series_fiber).
- **The systems of `𝐅₄`, `G₂` and `G₃`** — `𝐅₄` satisfies its pair of second-order equations (DLMF 16.14.4) for all parameters ([`regularizedAppellF4_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/F4/System.html#Complex.regularizedAppellF4_pde_fst)), and Horn's `G₂` and `G₃` satisfy theirs on their convergence domains ([`hornG3_pde_fst`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Horn/Systems.html#Complex.hornG3_pde_fst)).

### Notable definitions and infrastructure

- **The regularized series and their calculus.** The series run from [`regularizedAppellF1Series`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Series.html#Complex.regularizedAppellF1Series) to `regularizedAppellF4`, and they come with their derivatives, symmetries and full set of contiguous relations. Among these are the relations raising `γ − α`, `γ − β` and `γ − β − β′` in every term, which the existence constructions of Layers 3–5 use.
- **Principal domains and continuation.** [`appellDomain1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/PrincipalDomains.html#Complex.appellDomain1) and `appellDomain2` are open, connected and star-shaped. With [`IsAppellContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Continuation.html#Complex.IsAppellContinuation) and its uniqueness theorem, they are where the principal branches live.
- **Parametrised double power series.** If the coefficients depend holomorphically on a parameter and have a summable majorant, the sum is [jointly analytic](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DoublePowerSeries.html#Complex.analyticOnNhd_tsum_mul_pow_mul_pow_of_norm_le). A uniform bound on `1/Γ(s + n)` provides the majorant for the Appell coefficients. Termwise differentiation turns coefficient recurrences into the systems.

### Roadmap coverage

- **Layers 2 and 7** are done.
- **Layer 1** is done except for 1.7, the coupled series summing to `𝐅(α, β; γ; x + y)`, for which the index holds nothing.
- **Layer 3** is partial. 3.1 is done. In 3.2, joint holomorphy, the derivatives, the contiguous relations raising `α` and `γ − α`, and the reduction at `β′ = 0` are done. The exchange symmetry, conjugation, the values on the axes and the relation in `γ` are not yet stated for `𝐅₁` on the domain. 3.3–3.5 are untouched.
- **Layer 6** is partial: 6.1 is done, 6.2–6.4 are not.
- **Layers 4 and 5** are untouched, apart from Layer 1 groundwork such as the series' contiguous relations and analyticity.

## The frontier

- **The rest of 3.2**: carry the exchange symmetry, conjugation, axis values and the relation in `γ` from the series to `𝐅₁` on `appellDomain1` by the identity theorem. Every ingredient is in place.
- **The system of `F₁` (3.3)**: the three equations on `appellDomain1`, including the mixed one. The derivatives on the domain and the Euler-operator machinery are ready.
- **Transformations and the reduction at `γ = β + β′` (3.4–3.5)**: these go through Euler's integral, which is now identified with `𝐅₁`, and joint holomorphy.
- **`𝐅₃` and `𝐅₂` (Layers 4–5)**: Euler's integrals over the triangle and the square, then existence by the shift argument used for `𝐅₁`.
- **The coupled series (1.7) and the Burchnall–Chaundy expansion (6.2)**: the first groups the double series by `m + n`. The second needs a coefficient identity and SpecialFunctionsHypergeometric 4.2 and 5.1, and it opens the way to 6.3–6.4.
