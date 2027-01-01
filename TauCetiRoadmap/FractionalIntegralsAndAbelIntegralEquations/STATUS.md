<!--tauceti-status:v1 {"roadmap":"FractionalIntegralsAndAbelIntegralEquations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"fractional integration by parts against I^α_+ (4.2), which needs the complex Riemann–Liouville integral of Layer 1","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the Weyl form A = √π I^{1/2}_{−,2} (7.1), which needs the quadratic Weyl integral of Layer 6","state":"partial"}],"readme_sha":"eb496243353468ea45ca5aaf35cb337348f2b3facde66b42808efb8c17e9c9bc","roadmap":"FractionalIntegralsAndAbelIntegralEquations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: FractionalIntegralsAndAbelIntegralEquations

This file documents the status of the FractionalIntegralsAndAbelIntegralEquations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two half-line ends of the roadmap are in place. Abel inversion for radial profiles is proved in both of its forms, and the complex-order Weyl integral has its convergence theorem, semigroup law and pairs. Nothing has begun on the interval theory of Layers 1–3, on the Mellin multipliers or on the Erdélyi–Kober operators. The two partial layers each wait on one of those missing operators.

### Named results

- **Inversion of the Euclidean Abel transform**: if `r f(r)` is integrable on `(0, ∞)`, then almost everywhere `d/dr ∫_r^∞ x (x² − r²)^{−1/2} 𝒜f(x) dx = −π r f(r)` ([`ae_hasDerivAt_euclideanAbelTransform_inversion`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Inversion.html#TauCeti.ae_hasDerivAt_euclideanAbelTransform_inversion)).
- **The derivative form of Abel inversion**: a `C¹` profile of compact support is `f(r) = −π⁻¹ ∫_r^∞ (𝒜f)′(x) (x² − r²)^{−1/2} dx` for every `r ≥ 0` ([`euclideanAbelTransform_inversion_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Inversion.html#TauCeti.euclideanAbelTransform_inversion_deriv)).
- **The semigroup law of the Weyl integral**: `I^α_− I^β_− f(x) = I^{α+β}_− f(x)` for `Re α, Re β > 0` whenever `∫_0^∞ t^{Re α + Re β − 1} ‖f(x + t)‖ dt` is finite ([`weylIntegral_weylIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.weylIntegral_weylIntegral)).
- **Convergence of the Weyl integral**: if `∫_a^∞ ‖f(y)‖ y^{Re α − 1} dy` is finite, then `I^α_− f(x)` converges absolutely for almost every `x > a`. This is proved for `a ≥ 0`, slightly more than the roadmap asks ([`ae_integrableOn_weylIntegrand`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.ae_integrableOn_weylIntegrand)).
- **The power pair**: `I^α_− y^{−μ} = Γ(μ − α)/Γ(μ) x^{α−μ}` for `0 < Re α < Re μ` ([`weylIntegral_cpow_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.weylIntegral_cpow_neg)). The [exponential pair](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.weylIntegral_cexp_neg_mul) `I^α_− e^{−a y} = a^{−α} e^{−a x}` is also proved.

### Notable definitions and infrastructure

- **The Weyl integral of complex order** ([`weylIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.weylIntegral)). A [bridge](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/WeylFractionalIntegral/ComplexOrder.html#TauCeti.weylIntegral_ofReal_eq_weylFractionalIntegral) identifies it at real order with Tau Ceti's real-order Weyl integral. That brings in the real-order injectivity, surjectivity and differentiation theorems for continuous data of bounded support. This is the operator that Layers 5–7 are built on.
- **The Abel transform of radial profiles** ([`euclideanAbelTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Basic.html#TauCeti.euclideanAbelTransform)). It comes with the [line-integral form](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Basic.html#TauCeti.euclideanAbelTransform_eq_integral_sqrt) `𝒜f(x) = 2 ∫_0^∞ f(√(s² + x²)) ds`. That form gives the [Gaussian pair](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Basic.html#TauCeti.euclideanAbelTransform_gaussian), the [disc pair](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Basic.html#TauCeti.euclideanAbelTransform_indicator) and the pair for `(a² + r²)⁻¹`.
- **The Abel kernel integral** `∫_r^s x (x² − r²)^{−1/2} (s² − x²)^{−1/2} dx = π/2` ([`integral_Ioo_div_sqrt_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/EuclideanAbelTransform/Inversion.html#TauCeti.integral_Ioo_div_sqrt_mul_sqrt)). Both inversion formulas rest on this identity.

### Roadmap coverage

- **Layers 1, 2, 3, 5 and 6 are untouched.** A search of the tree finds no complex-order Riemann–Liouville integral, derivative from a base point, Abel solution, Mellin multiplier, Erdélyi–Kober integral or quadratic operator. The real-order, base-`0` operators that exist belong to FractionalCalculusAndMittagLeffler.
- **Layer 4 is partial.** All of 4.1's headlines are done: the definition, the bridge, convergence and the semigroup law. In 4.2, the power pair and the exponential pair are done. Fractional integration by parts against `I^α_+` remains.
- **Layer 7 is partial.** 7.2 is done. 7.1 has the definition, the Gaussian and disc pairs and the pair for `(a² + r²)⁻¹`. It lacks the Weyl form `𝒜 = √π I^{1/2}_{−,2}`.

## The frontier

- **Riemann–Liouville integrals of complex order (1.1–1.2)**: the left and right operators on an interval with base point `a`, the bridge to `TauCeti.fractionalIntegral`, Young's `Lᵖ` bound, the power rule and both semigroup laws. Nothing is there yet, and Layers 2, 3 and 5 and the rest of Layer 4 all depend on it.
- **The right Mellin multiplier (5.1)**: `mellin (I^α_− f) s = Γ(s)/Γ(s + α) · mellin f (s + α)`. This half of Layer 5 needs only the Weyl integral, which now exists, together with Tau Ceti's Mellin convolution theorem ([`hasMellin_mellinConv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Convolution.html#TauCeti.hasMellin_mellinConv)). The left multiplier needs Layer 1.
- **Quadratic operators and Erdélyi–Kober integrals (6.1)**: the definitions, the substitution `I^α_{−,2} f(t) = I^α_− (f ∘ √·)(t²)`, the power pair and the composition law. The right substitution needs only Layer 4. Once it exists, the Abel transform's Weyl form is one line.
- **Fractional integration by parts (4.2)**: `∫_0^∞ f I^α_+ φ = ∫_0^∞ φ I^α_− f`. This is Fubini's theorem, but it is blocked on the left operator of Layer 1.
- **Abel's equation (Layers 2–3)**: the derivative of complex order, its left-inverse and injectivity theorems, and the solvability criterion with its explicit solution. All of these wait on Layer 1.
