<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsRankOneSymmetricSpaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Jacobi equation and uniqueness, elementary cases, Harish-Chandra series and connection formula, bounds and product formula, SU(1,1) matrix elements","state":"partial"},{"id":"Layer 1","remaining":"the Jacobi transform itself; only the Weyl fractional integral needed for the Abel transform of 1.3 is in place","state":"untouched"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Abel transform as W^{m/2} and its bijection; spherical transform (4.1), Helgason-Fourier transform (4.3), low-dimensional cases (4.4)","state":"partial"}],"readme_sha":"3771e2122d1a0f97032310c26c0baa318a66785ae513934189c855e8ed6e68ba","roadmap":"SpecialFunctionsRankOneSymmetricSpaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsRankOneSymmetricSpaces

This file documents the status of the SpecialFunctionsRankOneSymmetricSpaces roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two analytic objects at the base of the roadmap now exist: the Jacobi function, and Koornwinder's `c`-function with its normalisation and growth bound. The Abel transform of `ℍⁿ` exists too, with its first closed form and the fractional-integral machinery for inverting it. Layer 0 and Layer 4 are partial. Nothing from Layers 1 and 3 has landed, and the supplied record does not establish the state of the hyperbolic geometry in Layer 2.

### Named results

- **Pfaff's transformation** — DLMF 15.8.1 for the normalised Euler integral at real arguments below the branch cut ([`Complex.eulerIntegral_pfaff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Pfaff.html#Complex.eulerIntegral_pfaff)), with versions for the regularised Gauss series and the Barnes continuation. It is the form in which the Jacobi function is evaluated at every real radius.
- **Normalisation of the `c`-function** — `c(−iρ) = 1` whenever `α + 1` and `ρ` avoid the Gamma poles ([`TauCeti.cFunction_neg_I_mul_rho`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/CFunction.html#TauCeti.cFunction_neg_I_mul_rho)).
- **Polynomial growth of the Plancherel density** — for real `α, β`, `|c(λ)|⁻² ≤ C(1 + |λ|)^{2α+1}` on the real line ([`TauCeti.exists_norm_cFunction_inv_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/CFunction.html#TauCeti.exists_norm_cFunction_inv_sq_le)). This is the estimate the inversion integral of Layer 1 will need. Explicit densities are also proved, such as `πλ tanh πλ` for the hyperbolic plane ([`TauCeti.norm_cFunction_zero_neg_one_div_two_inv_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/CFunction.html#TauCeti.norm_cFunction_zero_neg_one_div_two_inv_sq)).
- **The Abel transform of `ℍ³`** — `𝒜F(s) = 2π ∫_{cosh s}^∞ F(arcosh u) du` ([`TauCeti.abelTransform_two`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hyperbolic/AbelTransform.html#TauCeti.abelTransform_two)). The transform is also shown to be even in every dimension ([`TauCeti.abelTransform_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hyperbolic/AbelTransform.html#TauCeti.abelTransform_neg)).
- **Surjectivity of the Weyl fractional integral** — for `a > 0`, every smooth function on `[c₀, ∞)` that vanishes to the right of a point is `W^a g` for such a `g`, namely `g = (−d/dc)^k W^{k−a} h` ([`TauCeti.exists_weylFractionalIntegral_eqOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral.html#TauCeti.exists_weylFractionalIntegral_eqOn)). Together with the [semigroup law](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral.html#TauCeti.weylFractionalIntegral_weylFractionalIntegral) and [injectivity](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral.html#TauCeti.eqOn_of_eqOn_weylFractionalIntegral), this is the inversion step that the Abel-transform bijections of 1.3 and 4.2 rely on.

### Notable definitions and infrastructure

- [`Complex.jacobiFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Basic.html#Complex.jacobiFunction), `φ_λ^{(α,β)}(t)` for complex parameters. It takes the value `1` at the origin and matches the DLMF 15.9.11 form on the unit disc. Every later layer is phrased in terms of it.
- [`TauCeti.cFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/CFunction.html#TauCeti.cFunction), Koornwinder's `c`-function. Its zeros are characterised exactly, and it obeys a conjugation symmetry. Once the connection formula exists, this will carry the Plancherel measure.
- [`TauCeti.weylFractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral.html#TauCeti.weylFractionalIntegral), `W^a g(c) = Γ(a)⁻¹ ∫_c^∞ (w − c)^{a−1} g(w) dw`. It is proved to commute with differentiation and to preserve smoothness, and both Abel transforms of the roadmap reduce to it.

### Roadmap coverage

Layer 0 is partial. From 0.1, only the definition and `φ_λ(0) = 1` are in place. From 0.3, the `c`-function's normalisation, growth bound, lack of real zeros and conjugation symmetry are proved. The Jacobi equation, uniqueness, evenness, holomorphy, the polynomial case, the elementary cases of 0.2, the Harish-Chandra series and connection formula, the bounds and product formula of 0.4, and the `SU(1,1)` identification of 0.5 are all still open. Layer 1 has no milestone proved, though the fractional-integral tool its Abel transform (1.3) needs is in place. The supplied record does not establish the state of Layer 2. Layer 3 is untouched. Layer 4 is partial: 4.2 has the Abel transform, its evenness and the `ℍ³` closed form, but not the general closed form, the bijection, or the factorisation of the spherical transform. Sections 4.1, 4.3 and 4.4 are untouched.

## The frontier

- **The Jacobi equation and uniqueness (0.1).** Show `L φ_λ = −(λ² + ρ²) φ_λ`, then uniqueness for `Re α ≥ 0`, evenness and holomorphy in `λ`. These need the hypergeometric equation from SpecialFunctionsHypergeometric Layer 3.
- **The connection formula (0.3).** Define the Harish-Chandra series `Φ_λ`, prove its leading behaviour, and prove `φ_λ = c(λ) Φ_λ + c(−λ) Φ_{−λ}`. This joins the `c`-function to the Jacobi function. The route uses DLMF 15.8.2 followed by the Pfaff transformation that has already landed.
- **The Abel transform as a Weyl integral (4.2).** Prove the closed form `𝒜F(s) = (2π)^{m/2} W^{m/2} G(cosh s)` for `m ≥ 1`. The bijection on smooth even functions with support in `[−R, R]` should then follow from the `W^a` results already proved.
- **The energy and exponential bounds (0.4).** Prove `|φ_λ| ≤ 1` and `|φ_λ(t)| ≤ e^{|Im λ||t|}` by the Lyapunov argument. Both need the Jacobi equation first, and they feed the Paley–Wiener estimate of 1.1.
- **The Jacobi transform (1.1).** Define `jacobiTransform` and `jacobiWeight` and prove evenness, holomorphy and that the transform diagonalises `L`. This depends on the two items above.
