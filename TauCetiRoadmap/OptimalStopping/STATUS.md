<!--tauceti-status:v1 {"roadmap":"OptimalStopping","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the first meeting time and its optimality (1.3), the value of the problem (1.4), and a standalone conditional optional-sampling theorem (1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"c8a9bcd71f71ec976cadf01ca76da669a6076560a5748687526c57dead75ebd2","roadmap":"OptimalStopping","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: OptimalStopping

This file documents the status of the OptimalStopping roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-horizon Snell envelope exists, and its characterisation as the least supermartingale dominating the reward is proved, along with the upper bound of the optimality theorem. Layer 1 still lacks the first meeting time, which attains that bound, and the value of the problem. The secretary problem (Layer 2) and the prophet inequality (Layer 3) have not begun.

### Named results

- **The Snell envelope is a supermartingale** — if the reward is adapted and integrable up to the horizon, the envelope is a supermartingale on all of ℕ, extended past the horizon by the reward at the horizon ([`supermartingale_snellEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.supermartingale_snellEnvelope)).
- **Minimality of the Snell envelope** — if the reward is integrable up to the horizon, every supermartingale that dominates it almost surely up to the horizon also dominates the envelope; adaptedness of the reward is not needed ([`snellEnvelope_le_of_supermartingale`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.snellEnvelope_le_of_supermartingale)).
- **The envelope bounds every stopping rule** — for a stopping time almost surely between `n` and the horizon, the conditional expected reward at that time, given the information at `n`, is at most the envelope at `n` ([`condExp_stoppedValue_le_snellEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.condExp_stoppedValue_le_snellEnvelope)).

### Notable definitions and infrastructure

- **The Snell envelope** — defined by backward induction as the reward at and after the horizon, and before it as the maximum of the reward and the conditional expectation of the next value ([`snellEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.snellEnvelope)). Lemmas on the recursion, adaptedness and integrability let the remaining Layer 1 targets work with it directly.
- **One-step martingale criteria on ℕ** — an adapted, integrable process is a supermartingale (or a submartingale) as soon as the one-step conditional inequality holds ([`supermartingale_nat_of_condExp_succ_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Basic.html#MeasureTheory.supermartingale_nat_of_condExp_succ_le), [`submartingale_nat_of_le_condExp_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Basic.html#MeasureTheory.submartingale_nat_of_le_condExp_succ)). The supermartingale proof for the envelope goes through these.
- **Integrability of stopped values** — the reward at a stopping time that is almost surely bounded by `N` is integrable when the process is integrable up to `N` ([`integrable_stoppedValue_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OptionalSampling.html#MeasureTheory.IsStoppingTime.integrable_stoppedValue_of_ae_le)).

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done. For 1.2, the conditional optional-sampling inequality for supermartingales does not appear as a public theorem of its own, so it is unclear whether the target is met in its stated form. In 1.3 the upper bound is proved, but the first meeting time `optimalStoppingTime` is not defined and the equality it should attain is not proved. Section 1.4, the value of the problem, is not proved. Layers 2 and 3 are untouched: there are no relative ranks, threshold rules or `1/e` limits yet, and no prophet inequality or sharpness example.

## The frontier

- **Optimality of the first meeting time (1.3)** — define the first time from `n` on at which the envelope meets the reward, as a `hittingBtwn` time. Then show that it is a stopping time and that its conditional expected reward equals the envelope, by backward induction with the tower property. The supermartingale property and the upper bound are already in place.
- **The value of the problem (1.4)** — show that the mean of the envelope at time zero is the greatest expected reward over stopping times bounded by the horizon. This follows by integrating the two halves of 1.3 at `n = 0`, so it needs only the first meeting time.
- **Conditional optional sampling for supermartingales (1.2)** — the roadmap states this as a standalone target. If the upper bound in 1.3 proved it internally, exposing it as a named theorem would close 1.2.
- **The prophet inequality (3.1, 3.2)** — this layer is independent of the rest, so it can start now: prove the single-threshold rule at half the expected maximum for independent integrable rewards with the last one nonnegative, and give the two-point example showing that the constant 2 cannot be lowered.
- **Relative ranks and threshold rules (2.1, 2.2)** — develop the inversion-table bijection, the independence and uniformity of relative ranks, and the winning probability of a threshold rule. The optimality of the best threshold (2.3) waits on 1.3 and 1.4.
