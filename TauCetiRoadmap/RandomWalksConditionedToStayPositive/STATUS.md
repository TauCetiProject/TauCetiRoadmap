<!--tauceti-status:v1 {"roadmap":"RandomWalksConditionedToStayPositive","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: tie relation U_weak = U_strict/(1−ζ), ascending measure U⁺, 0 \u003c m \u003c ∞, ma = σ²/2, R(x)/x → 1/m and linear bounds on R","state":"partial"},{"id":"Layer 2","remaining":"the Doob transform (§2.2) and the convolution identity for the killed endpoint (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d587f6595630050407a7955df2cd12ab4e3168f14781da32376472e3d3801ff3","roadmap":"RandomWalksConditionedToStayPositive","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: RandomWalksConditionedToStayPositive

This file documents the status of the RandomWalksConditionedToStayPositive roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The killed walk (§1.1) and the successive ladder epochs (§1.2) are complete, and so is harmonicity of the renewal function `R` (§2.1). §1.3 is partial: the record measure and `R` are in place, but the mean ladder depth `m`, the identity `ma = σ²/2` and the growth of `R` are not. The Doob transform, the convolution identity and all of Layers 3 and 4 have not begun.

### Named results

- **Harmonicity of the renewal function** — for centred increments of finite positive variance, either survival test, every `x ≥ 0` and every `n`, `∫ R(y) Kₙ(x,dy) = R(x)` with integrability ([`integral_ladderRenewal_killedWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HarmonicRenewal.html#MeasureTheory.Measure.CenteredFiniteVariance.integral_ladderRenewal_killedWalk)). Equivalently `R(Yₙ) 1_{Cₙ}` is a martingale ([`martingale_ladderRenewal`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HarmonicRenewal.html#MeasureTheory.Measure.CenteredFiniteVariance.martingale_ladderRenewal)).
- **The record measure is a renewal measure** — under (F), the descending record measure `U` equals `∑ₖ F^{∗k}` for the law `F` of the first ladder depth ([`recordMeasure_eq_renewalMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Record.html#MeasureTheory.Measure.CenteredFiniteVariance.recordMeasure_eq_renewalMeasure)). The reversal behind it, which holds for any law, writes `U` as a sum of killed endpoint measures of the reflected walk ([`recordMeasure_eq_sum_killedWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Record.html#MeasureTheory.Measure.recordMeasure_eq_sum_killedWalk)).
- **Independence of ladder increments** — once the first epoch is almost surely finite, the successive pairs of time and depth increments are mutually independent, each with the law of the first pair ([`iIndepFun_ladderIncrement`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#TauCeti.Probability.RandomWalk.iIndepFun_ladderIncrement)). This rests on a general restart theorem for i.i.d. sequences at stopping times ([`hasLaw_stoppedValue_shift_iterate`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Restart.html#MeasureTheory.IsStoppingTime.hasLaw_stoppedValue_shift_iterate)).
- **Oscillation of a centred walk** — under (F) the walk is almost surely unbounded above and below ([`ae_not_bddAbove_range_position`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Oscillation.html#MeasureTheory.Measure.CenteredFiniteVariance.ae_not_bddAbove_range_position)), so all ladder epochs, strict and weak, are almost surely finite ([`ae_forall_ladderTime_ne_top`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#MeasureTheory.Measure.CenteredFiniteVariance.ae_forall_ladderTime_ne_top)).
- **The Chapman–Kolmogorov equation for the killed walk** — `Kₘ₊ₙ(x,A) = ∫ Kₙ(y,A) Kₘ(x,dy)` ([`killedWalk_add_apply`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk_add_apply)), together with the first-step decomposition ([`killedWalk_succ_apply`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk_succ_apply)).

### Notable definitions and infrastructure

- **The killed endpoint measures** [`killedWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Killed.html#MeasureTheory.Measure.killedWalk) are the `Kₙ(x,·)`. Harmonicity, the coming Doob transform and every barrier estimate are stated against them.
- **Ladder epochs and depths** [`ladderTime`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#TauCeti.Probability.RandomWalk.ladderTime) and [`ladderDepth`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#TauCeti.Probability.RandomWalk.ladderDepth) take values in `WithTop ℕ` and `ℝ≥0`, for either kind of descent. They are stopping times, and the `k`-th depth has the law of the `k`-th convolution power of the first ([`hasLaw_ladderDepth`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#TauCeti.Probability.RandomWalk.hasLaw_ladderDepth)).
- **The renewal function `R`** [`ladderRenewal`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HarmonicRenewal.html#MeasureTheory.Measure.ladderRenewal) follows the roadmap's conventions at zero and at the open or closed endpoint. It is measurable and monotone, finite under (F), and at least one on `[0,∞)`. It is the weight of the Doob transform and the constant in every survival asymptotic.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 and §1.2 are done. §1.3 has:
  - the record measure by reversal and its identification with a renewal measure;
  - `F{0} < 1` ([`map_ladderDepth_one_singleton_zero_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ladder.html#TauCeti.Probability.RandomWalk.map_ladderDepth_one_singleton_zero_lt_one));
  - `R` with its finiteness, measurability, monotonicity and lower bound one.

  Searches of the tree found nothing for the rest of §1.3: the tie probability `ζ` and `U_weak = U_strict/(1−ζ)`, the ascending measure `U⁺`, `0 < m < ∞`, `ma = σ²/2`, `R(x)/x → 1/m` and the two-sided linear bounds on `R`.
- **Layer 2 is partial.** §2.1 is done. Nothing exists for the Doob transform of §2.2 or the convolution identity of §2.3.
- **Layers 3 and 4 are untouched.**

## The frontier

- **The mean ladder depth (§1.3.2).** Prove `0 < m = E H₁ < ∞` by splitting at the last step against the ascending record measure `U⁺`, which must first be defined.
- **Growth of `R` (§1.3.4).** Prove `R(x)/x → 1/m` and `c(1+x) ≤ R(x) ≤ C(1+x)`. The elementary renewal theorem [`tendsto_renewalFunction_div`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/ElementaryTheorem.html#MeasureTheory.Measure.tendsto_renewalFunction_div) is available, and the record measure is already identified with a renewal measure. What blocks this is finiteness of `m`.
- **The Doob transform (§2.2).** Harmonicity and `R ≥ 1` are in place, so the kernel `Q(x,dy) = R(y) K₁(x,dy)/R(x)` and its path law can now be built from Tau Ceti's Markov path law and prefix recursion.
- **The convolution identity (§2.3).** Its first half, `n Dₙ = ∑ D_{n−k} ∗ (Gₖ|_B)`, needs no moment hypothesis and depends on nothing that is still open. Its second half, the expected maximum, feeds the survival asymptotic of §3.1.
- **The Wiener–Hopf identity `ma = σ²/2` and the weak–strict tie relation (§1.3.1, §1.3.3).** Both are needed for the constant `θ` of Layer 3. The factorisation route runs through characteristic functions and the two record series.
