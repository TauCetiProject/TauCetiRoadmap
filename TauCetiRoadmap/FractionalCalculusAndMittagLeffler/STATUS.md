<!--tauceti-status:v1 {"roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1: integrability and the L¹ bound of I^μ f, and the semigroup law I^μ I^ν = I^(μ+ν) a.e. and everywhere","state":"partial"},{"id":"Layer 2","remaining":"§2.2: the left inverse D^α I^α f = f and the correction term in I^α D^α f","state":"partial"},{"id":"Layer 3","remaining":"caputoDeriv, its standard forms, power rule, inverse laws and Laplace rule","state":"untouched"},{"id":"Layer 4","remaining":"roots-of-unity sum (§4.1), order and type bounds (§4.2), Riemann–Liouville integral of t^(β−1)E_{α,β}(λt^α) (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"Caputo eigenfunction, Hille–Tamarkin resolvent, relaxation solution formula","state":"untouched"},{"id":"Layer 6","remaining":"Pollard's complete monotonicity of E_α(−x), the two-parameter case and the spectral density","state":"untouched"}],"readme_sha":"686eb87951406ca5d894b05c04fd766c53d8677ae404f8ef7f50eafb09d8d21a","roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: FractionalCalculusAndMittagLeffler

This file documents the status of the FractionalCalculusAndMittagLeffler roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Mittag-Leffler function now has its series theory (§4.1, apart from the sum over roots of unity) and its Laplace transform. Layers 1 and 2 are partial: the Riemann–Liouville integral has continuity, the elementary bound and the Laplace rule but not the semigroup law, and the Riemann–Liouville derivative has its definition, power rule and integer case but not its inverse laws. Nothing has landed for the Caputo derivative (Layer 3), relaxation (Layer 5) or complete monotonicity (Layer 6).

### Named results

- **Laplace transform of the Mittag-Leffler function** — for `α > 0`, `Re β > 0` and `Re s > |λ|^(1/α)`, `t^(β−1) E_{α,β}(λ t^α)` has Laplace transform `s^(α−β)/(s^α − λ)`, with absolute convergence. This is the half-plane the README corrects the printed sources to ([`hasLaplace_rpow_mul_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Laplace.html#TauCeti.hasLaplace_rpow_mul_mittagLeffler)).
- **The Laplace rule for the fractional integral** — `𝓛[I^α f] = s^(−α) 𝓛f` for `α > 0` and `Re s > 0`. This is the operator half of the Laplace calculus that Layer 3's Caputo rule will build on ([`hasLaplace_fractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/FractionalIntegral.html#TauCeti.hasLaplace_fractionalIntegral)).
- **Power rule for the Riemann–Liouville derivative** — `D^α t^β = Γ(β + 1)/Γ(β + 1 − α) x^(β−α)` for `β > −1` and `x > 0`, with `1/Γ = 0` at the poles ([`riemannLiouvilleDeriv_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/RiemannLiouvilleDeriv.html#TauCeti.riemannLiouvilleDeriv_rpow)).
- **Continuity and the elementary bound for `I^μ`** — for `f` continuous on `[0, T]`, `I^μ f` is continuous there, and `‖f‖ ≤ M` gives `‖I^μ f(x)‖ ≤ M x^μ/Γ(μ + 1)` ([`continuousOn_fractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/Continuity.html#TauCeti.continuousOn_fractionalIntegral), [`norm_fractionalIntegral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/Continuity.html#TauCeti.norm_fractionalIntegral_le)).
- **Entireness and the recurrences of `E_{α,β}`** — for `α > 0` the series `∑ z^k/Γ(αk + β)` is entire, with `E_{α,β}(z) = 1/Γ(β) + z E_{α,α+β}(z)` and the second recurrence involving `E'` ([`differentiable_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.differentiable_mittagLeffler), [`mittagLeffler_eq_inv_Gamma_add_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler_eq_inv_Gamma_add_mul)).

### Notable definitions and infrastructure

- **The Riemann–Liouville derivative** `D^α = D^m I^(m−α)` with `m = ⌊α⌋₊ + 1`. At integer order it is the iterated derivative, and it depends only on the values of the function on `(0, T)`. The Caputo derivative of Layer 3 will be defined through it ([`riemannLiouvilleDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/RiemannLiouvilleDeriv.html#TauCeti.riemannLiouvilleDeriv)).
- **The two-parameter Mittag-Leffler function** `E_{α,β}(z)`, the `tsum` of `z^k/Γ(αk + β)` with `1/Γ = 0` at the poles. It also carries the derivative rule for `t^(β−1) E_{α,β}(c t^α)` that Layer 5's eigenfunction argument needs ([`mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler), [`hasDerivAt_ofReal_cpow_mul_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.hasDerivAt_ofReal_cpow_mul_mittagLeffler)).
- **Gamma estimates along horizontal lines** — `Γ(x + Re z)/|Γ(x + z)| ≤ Γ(Re z)/|Γ(z)|` for `x ≥ 0`, together with the earlier factorial decay of `1/Γ`. These are the coefficient bounds behind summability, and the natural input for the order-and-type estimates ([`Gamma_add_re_div_norm_Gamma_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/ModulusProduct.html#TauCeti.Gamma_add_re_div_norm_Gamma_add_le)).

### Roadmap coverage

- **Layer 1 is partial.** §1.2 (continuity and bound) and §1.3 (the Laplace rule) are done. Nothing in the tree realises §1.1: there is no integrability or `L¹` bound and no semigroup law, either almost everywhere or everywhere.
- **Layer 2 is partial.** §2.1 is done: the definition, the integer case and the power rule. The left inverse `D^α I^α f = f` and the correction term in `I^α D^α f` (§2.2) are absent.
- **Layer 4 is partial.** §4.1 is done except the sum over roots of unity, and the Laplace transform of §4.3 is done. The order-and-type bounds of §4.2 and the Riemann–Liouville integral of `t^(β−1) E_{α,β}(λ t^α)` are absent, and with it the Volterra identity.
- **Layers 3, 5 and 6 are untouched.** The tree index has no Caputo derivative, no Abel–Volterra or relaxation result, and no complete-monotonicity statement about `E_α(−x)`.

## The frontier

- **The semigroup law and `L¹` bound** (§1.1): `I^μ I^ν f = I^(μ+ν) f`, almost everywhere and everywhere, by Fubini–Tonelli on the triangle and the Beta integral. This blocks the inverse laws of §2.2, Caputo's form in §3.1 and the uniqueness argument of §5.2.
- **The Riemann–Liouville integral of `t^(β−1) E_{α,β}(λ t^α)`** (§4.3): `x^(β+μ−1) E_{α,β+μ}(λ x^α)`, termwise from the complex power rule for `I^μ`. Combined with the first recurrence it gives the Volterra identity that Layer 5 uses.
- **The Caputo derivative** (§3.1): its definition and power rule. The form `I^(m−α) f^(m)` and the Laplace rule of §3.3 then need §1.1, together with the Laplace rule for `I^α` that is already in hand.
- **Order and type of `E_{α,β}`** (§4.2): the upper bound `C exp((1 + ε)‖z‖^(1/α))` and the matching lower bound on circles, from Stirling's formula and the Cauchy estimate.
- **The sum over roots of unity** (§4.1): `∑_h E_{α,β}(z e^(2πih/m)) = m E_{mα,β}(z^m)`. It is the last target of §4.1 and follows from orthogonality of roots of unity, applied termwise.
