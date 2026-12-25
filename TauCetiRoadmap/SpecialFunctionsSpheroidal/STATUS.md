<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSpheroidal","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 explicit inverse via focal distances and coordinate surfaces; 1.2 Helmholtz separation (prolate, oblate) and bounded product solutions","state":"partial"},{"id":"Layer 2","remaining":"2.1 singular points; 2.2 factorSeries; 2.3 spherical Bessel limit; 2.4 solution regular at 1 and eigenvalue functions F_j","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"931ac01c746c824e8efd8a409378d3b7a4a61ea3c84a0ace05e9c2e8e5b8d93f","roadmap":"SpecialFunctionsSpheroidal","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SpecialFunctionsSpheroidal

This file documents the status of the SpecialFunctionsSpheroidal roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two things are in place. The spheroidal coordinates of §1.1 have their bijectivity theorems and metric coefficients, and the special forms of the spheroidal equation in §2.3 are mostly proved. The Helmholtz separation (§1.2) has not started. In Layer 2, the factor series, singular-point analysis and eigenvalue functions are absent, and Layers 3–7 have not begun.

### Named results

- **Prolate spheroidal coordinates**: for `c ≠ 0`, the map sends `(1, ∞) × (−1, 1) × [0, 2π)` bijectively onto space minus the `z`-axis (DLMF 30.13.2), as [`prolateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap_bijOn). The oblate counterpart, onto space minus the `z`-axis and the focal disk, is [`oblateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.oblateMap_bijOn).
- **The spheroidal metric**: the derivative of the prolate map satisfies the inner-product identities of DLMF 30.13.3–5, for either sign of `c`, as [`inner_fderiv_prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Metric.html#TauCeti.inner_fderiv_prolateMap). The oblate metric 30.14.3–5, extended smoothly across `ξ = 0`, is [`inner_fderiv_oblateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Metric.html#TauCeti.inner_fderiv_oblateMap).
- **The Liouville form**: with `g = (sin t)^{1/2} w(cos t)`, the spheroidal equation becomes `g″ + (λ + 1/4 + γ² sin² t + (1/4 − μ²)/sin² t) g = 0`, with the left side of 30.2.1 appearing as an explicit residual (DLMF 30.2.2–3), as [`spheroidal_liouville_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/EquationForms.html#TauCeti.spheroidal_liouville_form).
- **Reduction to Mathieu's equation**: at `μ² = 1/4` the Liouville form is `g″ + (a − 2q cos 2t) g = 0` with `a = λ + 1/4 + γ²/2`, `q = γ²/4`, as [`spheroidal_mathieu_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/EquationForms.html#TauCeti.spheroidal_mathieu_form).
- **Reduction to Legendre's equation**: at `γ = 0` and `λ = ν(ν + 1)` the spheroidal equation is the associated Legendre equation, as [`spheroidal_legendre_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/EquationForms.html#TauCeti.spheroidal_legendre_form).

### Notable definitions and infrastructure

- **The coordinate maps** [`prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap) and [`oblateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.oblateMap) take values in `EuclideanSpace ℝ (Fin 3)`, and their smoothness ([`contDiffAt_prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Metric.html#TauCeti.contDiffAt_prolateMap)) is proved off the degenerate set. Together with the metric, they are what the chain-rule computation of the Laplacian in §1.2 will start from.
- **The `ζ = γz` form** [`spheroidal_zeta_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/EquationForms.html#TauCeti.spheroidal_zeta_form) (DLMF 30.2.4) is the form in which the radial functions of Layer 6 are compared with spherical Bessel functions.
- **Windowed polar coordinates** ([`Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Angle.html#Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq)) give a polar form with the angle in any `[a, a + 2π)`. They are general-purpose.

### Roadmap coverage

Layer 1 is partial. In §1.1, bijectivity and the metric coefficients are proved for both systems. The index has no declaration for the explicit inverse `ξ = (r₊ + r₋)/(2c)`, `η = (r₋ − r₊)/(2c)` or for the confocal coordinate surfaces. §1.2 is untouched: the prolate and oblate separations and the bounded product solutions. Layer 2 is partial. In §2.3, the Liouville, `ζ = γz`, Legendre and Mathieu forms are proved; the spherical Bessel limit `γ → 0` is not, and the confluent Heun form belongs to SpecialFunctionsHeun. §§2.1, 2.2 and 2.4 are untouched: the singular points, `factorSeries`, the solution regular at `1` and the eigenvalue functions `F_j`. Layers 3 through 7 are untouched. The index has no spectrum, eigenvalue, angular or radial function, Ferrers coefficient, finite Fourier integral equation or time–band limiting operator for this roadmap.

## The frontier

- **Separation of the Helmholtz equation (§1.2)**: `helmholtz_prolate_separated` and `helmholtz_oblate_separated`. The metric is now in place, so what remains is the Laplacian in orthogonal coordinates through the chain rule and the algebraic identity combining the two separated equations. The bounded product solutions also need §3.1 and §6.2.
- **The inverse map and coordinate surfaces (§1.1)**: the focal-distance formulas for `ξ`, `η`, and the confocal spheroids and hyperboloids. This is all that keeps §1.1 open.
- **The factor equation and its power series (§2.2)**: `factorSeries` with its recurrence, convergence on the unit disc and joint holomorphy in `(λ, γ², z)`. Every later definition is built from it, which makes it the main gate to Layers 3–7. It needs the ordinary-point theorem of AsymptoticExpansions §10.2.
- **Singular points and the solution regular at `1` (§§2.1, 2.4)**: the exponents at `±1`, and the entire functions `F_j(λ, γ²)` built with Abel's identity. These rest on AsymptoticExpansions §10.3.
- **The spherical Bessel limit (§2.3)**: the `γ → 0` limit of the `ζ = γz` form to `ζ² f″ + 2ζ f′ + (ζ² − λ) f = 0`. This is the last open item of §2.3.
