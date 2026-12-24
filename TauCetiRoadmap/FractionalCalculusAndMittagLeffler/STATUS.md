<!--tauceti-status:v1 {"roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"L¹ bound, semigroup law, continuity bound and Laplace rule for the Riemann–Liouville integral","state":"untouched"},{"id":"Layer 2","remaining":"riemannLiouvilleDeriv, its power rule, integer case and the two inverse laws","state":"untouched"},{"id":"Layer 3","remaining":"caputoDeriv, its standard forms, power rule, inverse laws and Laplace rule","state":"untouched"},{"id":"Layer 4","remaining":"roots-of-unity sum (§4.1), order and type bounds (§4.2), Laplace transform and Riemann–Liouville integral of t^(β−1)E_{α,β}(λt^α) (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"Caputo eigenfunction, Hille–Tamarkin resolvent, relaxation solution formula","state":"untouched"},{"id":"Layer 6","remaining":"Pollard's complete monotonicity of E_α(−x), the two-parameter case and the spectral density","state":"untouched"}],"readme_sha":"686eb87951406ca5d894b05c04fd766c53d8677ae404f8ef7f50eafb09d8d21a","roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: FractionalCalculusAndMittagLeffler

This file documents the status of the FractionalCalculusAndMittagLeffler roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The basic theory of the Mittag-Leffler function (§4.1) is in place: its definition, entireness, both recurrences in `β` and the derivative rule. The rest of Layer 4 is open: order and type, the Laplace transform and the fractional integral. Nothing has landed for the fractional operators (Layers 1–3), relaxation (Layer 5) or complete monotonicity (Layer 6).

### Named results

- **Entireness of the Mittag-Leffler function**: for `α > 0` and every complex `β`, the series `∑ z^k / Γ(αk + β)` converges absolutely at every `z` and `E_{α,β}` is entire ([`differentiable_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.differentiable_mittagLeffler), [`summable_norm_pow_div_Gamma_mul_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#Complex.summable_norm_pow_div_Gamma_mul_add)).
- **The first recurrence**: `E_{α,β}(z) = 1/Γ(β) + z E_{α,α+β}(z)`. This is the identity that combines with the fractional integral of §4.3 to give the Volterra identity ([`mittagLeffler_eq_inv_Gamma_add_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler_eq_inv_Gamma_add_mul)).
- **The second recurrence**: `E_{α,β}(z) = β E_{α,β+1}(z) + α z E'_{α,β+1}(z)` ([`mittagLeffler_eq_mul_add_mul_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler_eq_mul_add_mul_deriv)).
- **The derivative of the scaled function**: for `t > 0`, `d/dt [t^(β−1) E_{α,β}(c t^α)] = t^(β−2) E_{α,β−1}(c t^α)`. Layer 5's eigenfunction argument needs this ([`hasDerivAt_ofReal_cpow_mul_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.hasDerivAt_ofReal_cpow_mul_mittagLeffler)).

### Notable definitions and infrastructure

- **The two-parameter Mittag-Leffler function**: `E_{α,β}(z)` is the `tsum` of `z^k / Γ(αk + β)`, using the convention that `1/Γ` vanishes at the poles. It already reduces to `exp` at `α = β = 1` ([`mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler), [`mittagLeffler_one_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.mittagLeffler_one_one)).
- **Factorial decay of `1/Γ` along real shifts**: `‖1/Γ(x + β)‖ ⌊x⌋₊! ≤ C D^⌊x⌋₊` for real `x ≥ 0`. This coefficient bound gives convergence, and it is the kind of estimate the order-and-type bounds of §4.2 will build on ([`exists_norm_inv_Gamma_ofReal_add_mul_factorial_floor_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Basic.html#Complex.exists_norm_inv_Gamma_ofReal_add_mul_factorial_floor_le)).
- **Termwise derivative series**: `E'_{α,β}` is the sum of the differentiated series; the `E'` of the second recurrence is this derivative ([`hasSum_deriv_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Basic.html#TauCeti.hasSum_deriv_mittagLeffler)).

### Roadmap coverage

Layer 4 is partial. §4.1 is done except the sum over roots of unity `∑_h E_{α,β}(z e^(2πih/m)) = m E_{mα,β}(z^m)`. The upper and lower order-and-type bounds of §4.2 and the Laplace transform and Riemann–Liouville integral of §4.3 have no counterpart in the tree. Layers 1, 2, 3, 5 and 6 are untouched, and all of them were searched in the tree.

- **Layer 1.** Tau Ceti's Riemann–Liouville integral exists only with its pre-existing power rule, linearity and expansion lemmas. There is no integrability or `L¹` bound, no semigroup law, no continuity bound and no Laplace rule.
- **Layers 2, 3 and 5.** There is no Riemann–Liouville derivative, no Caputo derivative, and no Abel–Volterra or relaxation result.
- **Layer 6.** Tau Ceti has its complete-monotonicity predicate, but nothing in the tree applies it to `E_α(−x)`.

## The frontier

- **Order and type of `E_{α,β}`** (§4.2): the upper bound `‖E_{α,β}(z)‖ ≤ C exp((1 + ε)‖z‖^(1/α))` and the matching lower bound on circles. The new factorial-decay bound for `1/Γ` is a natural starting point. The README's route uses Stirling's formula and the Cauchy estimate.
- **Laplace transform of `t^(β−1) E_{α,β}(λ t^α)`** (§4.3): `s^(α−β)/(s^α − λ)` for `Re s > |λ|^(1/α)`. It follows termwise from Tau Ceti's complex Gamma–Laplace integral and the summability bound already in hand.
- **The sum over roots of unity**: the one remaining target of §4.1. It follows from the orthogonality of roots of unity, applied termwise to the series.
- **Layer 1, the Riemann–Liouville integral calculus**: the `L¹` bound, the semigroup law via Fubini and the Beta integral, continuity, and the Laplace rule. This blocks the fractional integral of §4.3 and every later operator layer.
- **The Riemann–Liouville and Caputo derivatives** (Layers 2–3): their definitions and power rules. These are needed for the eigenfunction and relaxation results of Layer 5.
