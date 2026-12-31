<!--tauceti-status:v1 {"roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"caputoDeriv, Caputo's form, the relation to D^α, power rule, inverse laws and the Laplace rule","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Caputo eigenfunction (§5.1), Hille–Tamarkin resolvent (§5.2), relaxation solution formula (§5.3)","state":"untouched"},{"id":"Layer 6","remaining":"§6.3: spectral density K_α of E_α(−t^α), its Stieltjes form, and the Laplace transform on all of Re s \u003e 0","state":"partial"}],"readme_sha":"686eb87951406ca5d894b05c04fd766c53d8677ae404f8ef7f50eafb09d8d21a","roadmap":"FractionalCalculusAndMittagLeffler","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: FractionalCalculusAndMittagLeffler

This file documents the status of the FractionalCalculusAndMittagLeffler roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the Riemann–Liouville integral (Layer 1), the Riemann–Liouville derivative (Layer 2) and the Mittag-Leffler function (Layer 4). Complete monotonicity (Layer 6) is done apart from the spectral density. Nothing has landed for the Caputo derivative (Layer 3) or for fractional relaxation and the Abel–Volterra equation (Layer 5).

### Named results

- **Pollard's theorem** — for `0 < α ≤ 1`, `E_α(−x)` is completely monotone on `[0, ∞)` and is the Laplace transform of a probability measure with `k`-th moment `k!/Γ(αk + 1)`. The two-parameter version holds for `β ≥ α` ([`isCompletelyMonotone_mittagLeffler_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/CompletelyMonotone.html#TauCeti.isCompletelyMonotone_mittagLeffler_neg), [`exists_isProbabilityMeasure_representsLaplace_mittagLeffler_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/CompletelyMonotone.html#TauCeti.exists_isProbabilityMeasure_representsLaplace_mittagLeffler_neg), [`isCompletelyMonotone_mittagLeffler_neg_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/CompletelyMonotone.html#TauCeti.isCompletelyMonotone_mittagLeffler_neg_of_le)).
- **The semigroup law of the Riemann–Liouville integral** — `I^μ I^ν f = I^(μ+ν) f` almost everywhere for `f` integrable on `(0, T]`. It holds at every point when `μ + ν ≥ 1` or `f` is continuous ([`fractionalIntegral_fractionalIntegral_ae`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/Semigroup.html#TauCeti.fractionalIntegral_fractionalIntegral_ae), [`fractionalIntegral_fractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/Semigroup.html#TauCeti.fractionalIntegral_fractionalIntegral)).
- **The inverse laws of the Riemann–Liouville derivative** — `D^α I^α f = f` almost everywhere, and for `0 < α < 1` the identity `I^α D^α f = f − g(0) x^(α−1)/Γ(α)`, stated for values in a space with the Radon–Nikodým property ([`riemannLiouvilleDeriv_fractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/InverseLaws.html#TauCeti.riemannLiouvilleDeriv_fractionalIntegral), [`fractionalIntegral_riemannLiouvilleDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/InverseLaws.html#TauCeti.fractionalIntegral_riemannLiouvilleDeriv)).
- **Order and type of the Mittag-Leffler function** — `‖E_{α,β}(z)‖ ≤ C exp((1 + ε)‖z‖^(1/α))`, with a matching lower bound `exp((1 − ε) r^(1/α))` attained on every large circle. Together these say that `E_{α,β}` has order `1/α` and type `1` ([`norm_mittagLeffler_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Growth.html#TauCeti.norm_mittagLeffler_le), [`exists_norm_mittagLeffler_ge`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Growth.html#TauCeti.exists_norm_mittagLeffler_ge)).
- **Laplace transform of the Mittag-Leffler function** — `t^(β−1) E_{α,β}(λ t^α)` has transform `s^(α−β)/(s^α − λ)` on the half-plane `Re s > |λ|^(1/α)`, where the integral converges absolutely ([`hasLaplace_rpow_mul_mittagLeffler`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/Laplace.html#TauCeti.hasLaplace_rpow_mul_mittagLeffler)).

### Notable definitions and infrastructure

- **The Riemann–Liouville derivative** `D^α = D^m I^(m−α)` with `m = ⌊α⌋₊ + 1`. It now has its power rule, integer case, inverse laws and composition law `D^μ D^ν = D^(μ+ν)` on the range of `I^(μ+ν)`. The Caputo derivative is meant to be defined through it ([`riemannLiouvilleDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/RiemannLiouvilleDeriv.html#TauCeti.riemannLiouvilleDeriv)).
- **The Volterra identity** `E_α(λ t^α) = 1 + λ I^α[E_α(λ s^α)]`. It follows from the Riemann–Liouville integral of `t^(β−1) E_{α,β}(λ t^α)` and is the input Layer 5 needs to solve the relaxation equation ([`mittagLeffler_eq_one_add_mul_fractionalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MittagLeffler/FractionalIntegral.html#TauCeti.mittagLeffler_eq_one_add_mul_fractionalIntegral)).
- **The `L¹` bound** `∫₀^T ‖I^μ f‖ ≤ T^μ/Γ(μ + 1) ∫₀^T ‖f‖`. It is the estimate that makes the Neumann series of the Hille–Tamarkin resolvent converge and gives uniqueness for the Abel–Volterra equation ([`integral_norm_fractionalIntegral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FractionalCalculus/Semigroup.html#TauCeti.integral_norm_fractionalIntegral_le)).

### Roadmap coverage

- **Layers 1, 2 and 4 are done**, including their prose targets: commutativity of fractional integrals, `I^α D^α f = f` on the range of `I^α`, the composition law, and the Volterra identity.
- **Layer 6 is partial.** §6.1 and §6.2 are done, together with the prose target that `t ↦ E_{α,β}(−c t^α)` is continuous and completely monotone on `(0, ∞)`, and the bounds `0 < E_{α,β}(−x) ≤ 1/Γ(β)`. The general mixture lemma from §6.1's prose does not appear in the index. The spectral representation `E_α(−t^α) = ∫₀^∞ e^(−rt) K_α(r) dr` of §6.3 and its two prose targets are absent.
- **Layers 3 and 5 are untouched.** The index has no Caputo derivative, no Hille–Tamarkin theorem and no relaxation solution formula.

## The frontier

- **Hille–Tamarkin** (§5.2): the resolvent `u = f + λ ∫ (t − τ)^(α−1) E_{α,α}(λ (t − τ)^α) f(τ) dτ` and uniqueness for `v = f + λ I^α v`. Its stated prerequisites, the semigroup law with the `L¹` bound and §4.1, are both in hand, so it is the nearest target.
- **The Caputo derivative** (§3.1): the definition with the Taylor subtraction, Caputo's form `I^(m−α) f^(m)`, the relation to `D^α`, and the power rule. Every Tau Ceti prerequisite (everywhere semigroup law, continuity, Riemann–Liouville power rule) now exists. The proof also needs Mathlib's Taylor formula with integral remainder.
- **Caputo inverse laws and Laplace rule** (§3.2–3.3): these wait on §3.1. The inputs from §2.2 and the Laplace rule for `I^α` are already proved.
- **The eigenfunction and the relaxation formula** (§5.1, §5.3): `D_*^α E_α(λ t^α) = λ E_α(λ x^α)` and the solution formula for `D_*^α u = λ u + q`. They need §3.1 and §5.2; the Volterra identity they use is done.
- **The spectral density** (§6.3): `E_α(−t^α)` as the Laplace transform of `K_α(r)`. The prose target extending its Laplace transform `s^(α−1)/(s^α + 1)` to all of `Re s > 0` looks within reach, since the bound `0 < E_α(−x) ≤ 1` and the half-plane formula of §4.3 are both proved.
