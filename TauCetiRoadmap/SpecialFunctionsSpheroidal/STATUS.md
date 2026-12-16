<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSpheroidal","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 metric coefficients and inverse map; 1.2 Helmholtz separation (prolate, oblate) and bounded product solutions","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"931ac01c746c824e8efd8a409378d3b7a4a61ea3c84a0ace05e9c2e8e5b8d93f","roadmap":"SpecialFunctionsSpheroidal","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: SpecialFunctionsSpheroidal

This file documents the status of the SpecialFunctionsSpheroidal roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first milestone has landed: the prolate and oblate spheroidal coordinates of Layer 1.1, with their bijectivity theorems. The separation of the Helmholtz equation (1.2) is not there yet. The spheroidal equation, its eigenvalues, the angular and radial functions, the integral equations and the order-zero theory (Layers 2–7) have not begun.

### Named results

- **Prolate spheroidal coordinates**: for `c ≠ 0`, `(ξ, η, φ) ↦ (c√((ξ² − 1)(1 − η²)) cos φ, c√((ξ² − 1)(1 − η²)) sin φ, cξη)` maps `(1, ∞) × (−1, 1) × [0, 2π)` bijectively onto space minus the `z`-axis. This is DLMF 30.13.2, as [`prolateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap_bijOn).
- **Oblate spheroidal coordinates**: the same with `ξ² + 1` in place of `ξ² − 1`, which maps `(0, ∞) × (−1, 1) × [0, 2π)` bijectively onto space minus the `z`-axis and the focal disk `z = 0`, `x² + y² ≤ c²`. This is DLMF 30.14.2, as [`oblateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.oblateMap_bijOn).

### Notable definitions and infrastructure

- **The coordinate maps** [`prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap) and [`oblateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.oblateMap) follow the roadmap's conventions, with values in `EuclideanSpace ℝ (Fin 3)`. They are what the Helmholtz separation of 1.2 will be stated in.
- **Polar coordinates on an arbitrary angular window**: polar form with the angle in any `[a, a + 2π)` ([`Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Angle.html#Real.exists_mem_Ico_sqrt_mul_cos_eq_and_sqrt_mul_sin_eq)), and injectivity of `(r, φ) ↦ (r cos φ, r sin φ)` on `(0, ∞) × [a, b)` when `b − a ≤ 2π` ([`Real.injOn_mul_cos_mul_sin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Angle.html#Real.injOn_mul_cos_mul_sin)). Both are general-purpose.

### Roadmap coverage

Layer 1 is partial. In 1.1 the bijectivity of both coordinate maps is proved. The index has no declaration for the explicit inverse `ξ = (r₊ + r₋)/(2c)`, `η = (r₋ − r₊)/(2c)`, the confocal coordinate surfaces, or the metric coefficients (DLMF 30.13.3–5, 30.14.3–5). Section 1.2 is untouched: the prolate and oblate separations and the bounded product solutions. Layers 2 through 7 are untouched. The tree index has no factor series, spectrum, eigenvalue, angular or radial function, Ferrers coefficient, finite Fourier integral equation, or time–band limiting operator.

## The frontier

- **Metric coefficients and the inverse map (1.1)**: the scale factors of DLMF 30.13.3–5 and 30.14.3–5, and the focal-distance inverse. The scale factors are what 1.2 uses to write the Laplacian in spheroidal coordinates.
- **Separation of the Helmholtz equation (1.2)**: `helmholtz_prolate_separated` and `helmholtz_oblate_separated`, through the Laplacian in orthogonal coordinates and the chain rule. The bounded product solutions of 1.2 also need 3.1 and 6.2, so they come later.
- **The factor equation and its power series (2.2)**: `factorSeries` with its four-term recurrence, convergence on the unit disc and joint holomorphy. Every later definition is built from it, so this is the main gate for Layers 3–7. It needs the ordinary-point theorem of AsymptoticExpansions §10.2.
- **Singular points and the solution regular at `1` (2.1, 2.4)**: the exponents at `±1` and the entire eigenvalue functions `F_j(λ, γ²)` built with Abel's identity. These rest on AsymptoticExpansions §10.3 and set up the simplicity argument of 3.1.
- **Existence and simplicity of the eigenvalues (3.1)**: this is the first of the roadmap's harder milestones. As stated it uses SpecialFunctionsMathieu's `nthLeast`, which the tree index does not contain.
