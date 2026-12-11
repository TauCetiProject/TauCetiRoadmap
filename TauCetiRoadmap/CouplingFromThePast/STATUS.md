<!--tauceti-status:v1 {"roadmap":"CouplingFromThePast","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"backward and forward compositions, their composition laws, measurability, and the equality of their laws","state":"untouched"},{"id":"Layer 2","remaining":"coalescence times, submultiplicativity of their tails, backward/forward equality of laws, the d̄ lower bound, and the exactness theorem","state":"partial"},{"id":"Layer 3","remaining":"reduction to the extreme trajectories and the bounds P(T \u003e t) ≤ ℓ d̄(t) and P(T \u003e jt) ≤ ℓ(2ε)^j","state":"untouched"}],"readme_sha":"19fb8a2795174e80be698a01cda0b2fe845c9f2fbbb7831baf5a18dc5bb3b718","roadmap":"CouplingFromThePast","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: CouplingFromThePast

This file documents the status of the CouplingFromThePast roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No headline theorem has landed. The only work so far is the abstract tail argument behind almost-sure coalescence in Layer 2, proved for any random time with submultiplicative tails. The random maps of Layer 1, the coalescence times and exactness theorem of Layer 2, and the monotone theory of Layer 3 have not begun.

### Notable definitions and infrastructure

- **The geometric tail of a submultiplicative time** — if a random time satisfies `P(T > s + t) ≤ P(T > s) P(T > t)`, then `P(T > m t) ≤ P(T > t)^m` for every `m` ([`measureReal_natCast_mul_lt_le_pow_of_submultiplicative`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/GeometricTail.html#MeasureTheory.Measure.measureReal_natCast_mul_lt_le_pow_of_submultiplicative)). Once the backward coalescence time is defined and shown to be submultiplicative, this gives the roadmap's geometric decay of its tail directly.
- **The finiteness criterion** — such a time is almost surely finite exactly when it lies below some finite bound with positive probability ([`ae_lt_top_iff_of_submultiplicative_tail`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/GeometricTail.html#MeasureTheory.Measure.ae_lt_top_iff_of_submultiplicative_tail)). Applied to the coalescence time, this is the statement that coupling from the past terminates almost surely once some composition is constant with positive probability.

Both carry null-measurability hypotheses on the events `{T ≤ t}`, which the countable, measurable-singleton setting of Layer 2 is meant to supply.

### Roadmap coverage

Layers 1 and 3 are untouched: nothing in the evidence defines the backward or forward compositions, computes their laws, or treats monotone updates. Layer 2 is partial only in a narrow sense. The consequences of submultiplicativity in 2.1 exist in abstract form, but the coalescence times, the submultiplicativity of their tails, the equality of the backward and forward laws, the lower bound `d̄(t) ≤ P(T > t)`, and all of 2.2 (Propp and Wilson's exactness theorem and the invariance of the law of `F_T(x)`) remain to be done.

## The frontier

- **Backward and forward compositions (1.1)** — define `backwardMap` and `forwardMap`, prove the composition laws under shifted noise, show that `F_t` is `G_t` for reversed noise, and prove that both are measurable. Nothing else in the roadmap can start without them.
- **Laws of the compositions (1.2)** — show that `F_t` and `G_t` have the same law and that `F_t(x)` has law `κ^t(x, ·)`, using Tau Ceti's `hasLaw_randomizedChain` and the reversal of independent, identically distributed noise.
- **Coalescence times and their tails (2.1)** — define the two coalescence times and prove `P(T > s + t) ≤ P(T > s) P(T > t)` through independence of the two factors in `F_{s+t} = F_s ∘ F'_t`. The almost-sure finiteness and geometric tail then follow from the lemmas already in place. The lower bound by `d̄` also needs MarkovChainMixing's coupling characterization and `tvBetweenStarts`.
- **Propp and Wilson's exactness theorem (2.2)** — for a countable state space and almost surely finite `T`, show that `F_T(x)` has every invariant law and that its law is invariant. This needs 1.2 and 2.1.
- **Monotone updates (Layer 3)** — reduce coalescence to the meeting of the trajectories from the bottom and top elements, and prove `P(T > t) ≤ ℓ d̄(t)` and the mixing-time bound. This depends on Layers 1 and 2 and on MarkovChainMixing 1.2 and 1.3.
