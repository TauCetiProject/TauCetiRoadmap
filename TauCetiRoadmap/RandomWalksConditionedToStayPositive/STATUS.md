<!--tauceti-status:v1 {"roadmap":"RandomWalksConditionedToStayPositive","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 ladder epochs and §1.3 record measures, m, the identity ma = σ²/2, and the renewal function R","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d587f6595630050407a7955df2cd12ab4e3168f14781da32376472e3d3801ff3","roadmap":"RandomWalksConditionedToStayPositive","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: RandomWalksConditionedToStayPositive

This file documents the status of the RandomWalksConditionedToStayPositive roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The killed walk of §1.1, its basic path events and its semigroup structure are in place. The rest of Layer 1 has not begun: ladder epochs, record measures and the renewal function `R` are all missing. With them missing, so are the conditioned chain, the survival and local limits, and the barrier estimates of Layers 2–4.

### Named results

- **The Chapman–Kolmogorov equation for the killed walk** — the killed kernels compose, `Kₘ₊ₙ(x,A) = ∫ Kₙ(y,A) Kₘ(x,dy)`. The equation is proved for Borel sets as [`killedWalk_add_apply`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk_add_apply) and for nonnegative integrands as [`lintegral_killedWalk_add`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.lintegral_killedWalk_add).
- **The first-step decomposition** — surviving `n + 1` steps and ending in `A` means taking an allowed first step and then surviving `n` steps from the new position, with the first increment independent of the rest ([`killedWalk_succ_apply`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk_succ_apply)).
- **Positive survival at every finite horizon** — from any `x ≥ 0`, under either survival test, the walk survives `n` steps with positive probability whenever positive increments have positive probability ([`survivalProb_pos`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.survivalProb_pos)).

### Notable definitions and infrastructure

- **The killed endpoint measures** [`killedWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk), realised as powers of the [one-step killed kernel](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedStep). They are the `Kₙ(x,·)` on which harmonicity, the Doob transform and every barrier estimate are stated. [`infinitePi_map_position`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.infinitePi_map_position) identifies the positions with the additive Markov chain, so results transfer to any i.i.d. increments.
- **The split-window event** [`splitWindow`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#TauCeti.Probability.RandomWalk.splitWindow) is closed survival with a raised barrier after time `λn` and a prescribed final interval. Both barrier estimates of Layer 4 use it, and its joint measurability is already proved.
- **Prefix reversal and the standing hypothesis (F).** [`measurePreserving_reversePrefix`](https://taucetiproject.org/docs/TauCeti/Probability/ProductMeasure.html#TauCeti.measurePreserving_reversePrefix) shows that reversing the first `n` increments preserves the i.i.d. law; this is the reversal step behind the record and maximum arguments. [`CenteredFiniteVariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CenteredFiniteVariance.html#MeasureTheory.Measure.CenteredFiniteVariance) packages (F), which is stable under reflection and holds for fair signs.

### Roadmap coverage

Layer 1 is partial. §1.1 is essentially complete:

- path measurability, killing, the kernel identities, positivity of `qₙ(x)`, reflection, and (F) with its fair-sign instance;
- prefix reversal, with independence of prefix and shifted events available in general form as [`infinitePi_inter_preimage_shift_eq_mul`](https://taucetiproject.org/docs/TauCeti/Probability/ProductMeasure.html#TauCeti.infinitePi_inter_preimage_shift_eq_mul).

A fair-sign example of the first-step decomposition exists, but the numerical check `q₂ = 1/2` versus `1/4` does not appear as a stated result. §1.2, the successive ladder epochs, and §1.3, the record measures, `m`, the identity `ma = σ²/2` and the renewal function `R`, have nothing in the tree. Layers 2, 3 and 4 are untouched: searches for ladder, record, Doob-transform, Rayleigh-limit and Green-measure declarations in this setting found none.

## The frontier

- **Successive ladder epochs (§1.2).** Define the epochs `Tₖ` and depths `Hₖ` in `WithTop ℕ`. Prove they are stopping times and almost surely finite under (F). Prove the post-epoch increments are i.i.d. with the original law. The killed-walk layer supplies the path machinery; the roadmap points to Tau Ceti's stopped-value independence for the rest.
- **Record measures and the renewal function (§1.3).** Prove the reversal identity for records and identify `U` with the renewal measure of `H₁`. Then prove `0 < m < ∞` and `ma = σ²/2`, and that `R` grows linearly. This needs §1.2 and the renewal API of MarkovChainsAndRenewal.
- **The convolution identity (§2.3).** It needs only §§1.1–1.3, and its first half, `n Dₙ = ∑ D_{n−k} ∗ (Gₖ|_B)`, holds for any increment law. It could therefore start beside §1.3 rather than after it.
- **Harmonicity of `R` and the Doob transform (§§2.1–2.2).** Both wait on `R`. The kernel side, `∫ R(y) Kₙ(x,dy)`, can already be stated against `killedWalk`.
