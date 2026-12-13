<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAppell","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"convergence (1.2), the series as analytic functions (1.3), derivatives (1.4), Gauss expansions (1.5), contiguous relations (1.6), coupled series (1.7)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b8c9dda44b7b7856d1e63ff9e2992f178e3ef5a212141364f06ea0df095056ea","roadmap":"SpecialFunctionsAppell","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsAppell

This file documents the status of the SpecialFunctionsAppell roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the coefficient layer has begun. Milestone 1.1 is done: the regularized coefficients of all four Appell series, their classical forms and their recurrences. The double series themselves, their convergence, analytic continuation, and every layer about a particular function have not begun.

### Named results

- **The classical Appell coefficients** — when no bottom parameter lies in `{0, −1, −2, …}`, multiplying the regularized coefficient by the Gamma factors of the bottom parameters gives the coefficient of DLMF 16.13.1–16.13.4. For example, `Γ(γ)` times the coefficient of `𝐅₁` is `(α)_{m+n} (β)ₘ (β′)ₙ / ((γ)_{m+n} m! n!)` ([`gamma_mul_appellF1Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.gamma_mul_appellF1Coeff); likewise [`gamma_mul_gamma_mul_appellF2Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.gamma_mul_gamma_mul_appellF2Coeff), [`gamma_mul_appellF3Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.gamma_mul_appellF3Coeff), [`gamma_mul_gamma_mul_appellF4Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.gamma_mul_gamma_mul_appellF4Coeff)).
- **Horn's recurrences for the Appell coefficients** — for all complex parameters, including at the poles of Gamma, the coefficients satisfy recurrences of degree two in each index, such as `(m + 1)(γ + m + n) c_{m+1,n} = (α + m + n)(β + m) c_{m,n}` for `𝐅₁`. This makes each series hypergeometric in Horn's sense ([`appellF1Coeff_recurrence_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF1Coeff_recurrence_left), [`appellF4Coeff_recurrence_right`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF4Coeff_recurrence_right)).
- **The row decomposition into Gauss coefficients** — for fixed `n`, the coefficients in `m` are an explicit multiple of those of a regularized Gauss series. For `𝐅₁` that series is `𝐅(α + n, β; γ + n; ·)`. This is the coefficient-level form of the expansions in Gauss functions of 1.5 ([`appellF1Coeff_eq_mul_coeff_regularizedGaussHGFunSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF1Coeff_eq_mul_coeff_regularizedGaussHGFunSeries)).

### Notable definitions and infrastructure

- **The regularized coefficients** [`appellF1Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF1Coeff) through [`appellF4Coeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Appell/Basic.html#Complex.appellF4Coeff) use `Γ(γ + k)⁻¹` in place of `1/(γ)ₖ`, so they are defined for every parameter. They also come with the exchange symmetry of the two indices and with their values on the axes. These are the coefficient-level versions of the symmetries and axis values that 1.3 asks for at the level of functions.
- **A pole-safe recurrence for general regularized hypergeometric coefficients**, [`add_one_mul_prod_mul_regularizedHGFunCoeff_add_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.html#Complex.add_one_mul_prod_mul_regularizedHGFunCoeff_add_one), with its Gauss case. The row decompositions above rest on it.

### Roadmap coverage

Layer 1 is partial. Milestone 1.1 is done, and the coefficient groundwork for 1.3 and 1.5 is in place. Still missing are convergence (1.2), the series as functions with their analyticity, symmetries, conjugation and axis values (1.3), derivatives (1.4), the Gauss-function expansions as sums (1.5), contiguous relations (1.6) and the coupled series (1.7). Layers 2 through 7 are untouched: the principal domains and uniqueness, the principal branches and Euler integrals of `F₁`, `F₃` and `F₂`, the Burchnall–Chaundy expansion and connection formula of `F₄`, and Horn's `G₂` and `G₃`.

## The frontier

- **Convergence of the four double series (1.2)** — absolute summability of the coefficients on the bidisc, the simplex and `√‖x‖ + √‖y‖ < 1`, via polynomial bounds on the coefficients. Everything after Layer 1 depends on it.
- **The series and their basic properties (1.3–1.4)** — define the regularized series, prove analyticity and joint holomorphy in the parameters, and lift the coefficient symmetries and axis values to functions. Termwise differentiation then gives the derivative formulas.
- **Expansions in Gauss functions (1.5)** — turn the row decompositions into `HasSum` statements by summing over fibres. This needs the regularized Gauss function from SpecialFunctionsHypergeometric 1.3.
- **Contiguous relations (1.6)** — coefficient identities built on the recurrences now available. They include the relations that raise `γ − α` in every term, which the existence constructions of Layers 3–5 need.
- **The principal domains (Layer 2)** — openness and connectedness of `appellDomain1`, openness and star-shapedness of `appellDomain2`, and uniqueness of continuations. These are largely independent of Layer 1 and could start now.
