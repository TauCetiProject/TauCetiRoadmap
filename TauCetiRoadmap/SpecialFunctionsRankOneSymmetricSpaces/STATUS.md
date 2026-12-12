<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsRankOneSymmetricSpaces","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"uniqueness and polynomial case (0.1), quadratic transformation (0.2), Harish-Chandra series and connection formula (0.3), Laplace and product formulas (0.4), zonal case (0.5)","state":"partial"},{"id":"Layer 1","remaining":"inversion, Plancherel and unitary extension (1.2); discrete terms, the Jacobi-analysis Abel transform and the Paley-Wiener theorem (1.3)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Weyl-integral form, inversion and bijection of the Abel transform (4.2); spherical transform (4.1), Helgason-Fourier transform (4.3), n = 2, 3 (4.4)","state":"partial"}],"readme_sha":"3771e2122d1a0f97032310c26c0baa318a66785ae513934189c855e8ed6e68ba","roadmap":"SpecialFunctionsRankOneSymmetricSpaces","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SpecialFunctionsRankOneSymmetricSpaces

This file documents the status of the SpecialFunctionsRankOneSymmetricSpaces roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Jacobi function now has its equation, its two bounds and its link to `SU(1,1)`. The Jacobi transform exists and diagonalizes the Jacobi operator. The connection formula has not started, and neither has anything that depends on it, such as inversion and Plancherel. Layers 0, 1 and 4 are partial, Layer 3 is untouched, and the record does not establish the state of Layer 2.

### Named results

- **The Jacobi equation** — `L φ_λ = −(λ² + ρ²) φ_λ` at every `t ≠ 0`, for all complex `α, β, λ` ([`Complex.jacobiOperator_jacobiFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Equation.html#Complex.jacobiOperator_jacobiFunction)).
- **The energy and exponential bounds** — for real `α ≥ −1/2` and `α + β + 1 ≥ 0`, `|φ_λ(t)| ≤ e^{|Im λ||t|}` for complex `λ` ([`Complex.norm_jacobiFunction_le_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Bounds.html#Complex.norm_jacobiFunction_le_exp)). This gives `|φ_λ| ≤ 1` on the real line ([`Complex.norm_jacobiFunction_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Bounds.html#Complex.norm_jacobiFunction_le_one)).
- **The Jacobi transform diagonalizes the Jacobi operator** — `𝒥(Lf)(λ) = −(λ² + ρ²) 𝒥f(λ)` for `α > −1` and compactly supported `C²` functions `f` with `f'(0) = 0` ([`TauCeti.jacobiTransform_jacobiOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Transform.html#TauCeti.jacobiTransform_jacobiOperator)).
- **The Paley–Wiener estimate** — `|𝒥f(λ)| ≤ C e^{R|Im λ|}` for continuous `f` supported in `[−R, R]` ([`TauCeti.exists_norm_jacobiTransform_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Transform.html#TauCeti.exists_norm_jacobiTransform_le)). Its hypotheses, `α ≥ −1/2` and `α + β + 1 ≥ 0`, are wider than the README's `α ≥ β ≥ −1/2`.
- **`SU(1,1)` matrix elements as Jacobi functions** — following Vilenkin–Klimyk §11.4.1, `𝔓^τ_{mn}(cosh t)` is an elementary factor times `φ^{(k, −(m+n))}_{i(2τ+1)}(t/2)` ([`TauCeti.SU11.boostMatrixElement_eq_jacobiFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/JacobiFunction.html#TauCeti.SU11.boostMatrixElement_eq_jacobiFunction)).

### Notable definitions and infrastructure

- [`TauCeti.jacobiTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Transform.html#TauCeti.jacobiTransform), with the weight [`TauCeti.jacobiWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Transform.html#TauCeti.jacobiWeight) `Δ(t) = (2 sinh t)^{2α+1} (2 cosh t)^{2β+1}`. Its integrability lemmas near `t = 0` are what inversion and Plancherel will reuse.
- [`TauCeti.cFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/CFunction.html#TauCeti.cFunction), Koornwinder's `c`-function. It is normalised by `c(−iρ) = 1`, and the Plancherel density grows at most polynomially. Nothing yet joins it to `φ_λ`.
- [`TauCeti.abelTransform`](https://taucetiproject.org/docs/TauCeti/Geometry/Hyperbolic/AbelTransform.html#TauCeti.abelTransform) on `ℍ^{m+1}` now has its general closed form, `ω_{m−1} 2^{m/2−1} ∫_{cosh s}^∞ (u − cosh s)^{m/2−1} F(arcosh u) du` for `m ≥ 1` ([`TauCeti.abelTransform_eq_integral_Ioi_cosh`](https://taucetiproject.org/docs/TauCeti/Geometry/Hyperbolic/AbelTransform.html#TauCeti.abelTransform_eq_integral_Ioi_cosh)), and a support bound. The [Weyl fractional integral](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral.html#TauCeti.weylFractionalIntegral), already shown injective and onto, supplies the inverse.

### Roadmap coverage

**Layer 0 is partial.** In 0.1, the following are proved: the value at the origin, evenness in `λ` and in `t`, holomorphy, the Jacobi equation, `φ_{±iρ} ≡ 1`, real analyticity and joint continuity. Uniqueness and the polynomial case are still open. In 0.2, the three elementary cases `(−1/2, −1/2)`, `(1/2, −1/2)` and `(1/2, 1/2)` are proved, but the quadratic transformation is not. In 0.3, only the `c`-function results are in place. The Harish-Chandra series, the connection formula and the asymptotics are not. In 0.4, the energy and exponential bounds are proved. The Laplace-type representation, the product formula and the boundedness criterion are not. In 0.5, the main identification is proved, but the zonal case is not.

**Layer 1 is partial.** All four results of 1.1 are proved. Nothing from 1.2 has landed. From 1.3, only the Weyl-integral tool is in place.

**Layer 2 is unassessed.** Nothing in the record builds the hyperboloid, `SO₀(n, 1)` or the hyperbolic measure.

**Layer 3 is untouched.**

**Layer 4 is partial.** Section 4.2 has the Abel transform with its evenness, its general and low-dimensional closed forms, and its support bound. Still missing are the Weyl-integral form, the inversion, the bijection, and the factorisation of the spherical transform. Sections 4.1, 4.3 and 4.4 are untouched.

## The frontier

- **The connection formula (0.3).** Define the Harish-Chandra series `Φ_λ`, show that it solves the now-proved Jacobi equation, and prove its leading behaviour and `φ_λ = c(λ) Φ_λ + c(−λ) Φ_{−λ}`. This is the gate to 1.2.
- **The Abel transform as a Weyl integral (4.2).** Restate the new closed form as `(2π)^{m/2} W^{m/2} G(cosh s)`. Then deduce the bijection on smooth even functions supported in `[−R, R]` from the `W^a` results already proved.
- **Uniqueness and the polynomial case (0.1), and the quadratic transformation (0.2).** Uniqueness for `Re α ≥ 0` is what Layer 3 uses to identify spherical functions on `ℍⁿ`.
- **Inversion and Plancherel (1.2).** With the equation, the bounds and 1.1 done, what remains is Koornwinder's contour shift. It needs the connection formula and the asymptotics of `Φ_λ`.
- **The geometry of `ℍⁿ` (Layer 2).** The hyperboloid, the Lorentz group, and the invariant volume in polar and horospherical coordinates. These are prerequisites for the spherical transform (4.1) and for the Fourier-Abel factorisation of 4.2.
