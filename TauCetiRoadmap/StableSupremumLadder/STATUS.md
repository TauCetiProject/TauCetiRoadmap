<!--tauceti-status:v1 {"roadmap":"StableSupremumLadder","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"map_reverseAt on path space (§1.1), the jump compensation formula (§1.2), the Borel stopped-prefix zero test, stopping surrogates and ae_supZeroSet (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"107f27d15f26e7f66db4efbb19e43362a5c1d1630c8a7264b28aae6d959a3ade","roadmap":"StableSupremumLadder","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: StableSupremumLadder

This file documents the status of the StableSupremumLadder roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Time reversal exists, with its finite-dimensional duality for Lévy processes, and so do the pathwise facts about the zero set of the drawdown. The jump compensation formula and the null zero set are still missing. Layers 2–4 have not begun: the local time by counting, the marked excursions, the ladder exponent and the duality with `N`.

### Named results

- **Duality of a Lévy process with its reversal** — take a random càdlàg path that is a Lévy process in law and reverse it at a time `t`. At finitely many times it has the joint law of the path stopped at `t`. This is step 2 of §1.1, and it stops short of the path-space statement `map_reverseAt` ([`identDistrib_reverseAt`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Reversal.html#TauCeti.IsLevyProcessInLaw.identDistrib_reverseAt)).
- **No fixed jump times** — at a deterministic time, almost every path of a Lévy process in law has left limit equal to its value, by continuity in probability ([`IsLevyProcessInLaw.ae_leftLim_eq`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcessInLaw.ae_leftLim_eq)).
- **Closedness of the zero set of the drawdown** — on a real càdlàg path without negative jumps, the times where the path equals its running supremum form a closed set. This is the first claim of §1.3 ([`isClosed_setOf_runningSup_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.isClosed_setOf_runningSup_eq)).
- **The pathwise zero test** — on such a path, a compact interval `[r, r']` meets the zero set exactly when the infimum of the drawdown over it is `0`. This is the deterministic core of §1.3's step 2, without its Borel, stopped-prefix form ([`exists_runningSup_eq_iff_sInf_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.exists_runningSup_eq_iff_sInf_eq_zero)).

### Notable definitions and infrastructure

- **Time reversal of a càdlàg path** — `reverseAt t x` is `s ↦ x_t − x_{(t−s)−}` before `t`, frozen at `x_t` from then on. It is [`Cadlag.reverseAt`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Reversal.html#TauCeti.Cadlag.reverseAt), and it is [jointly Borel in the time and the path](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Reversal.html#TauCeti.Cadlag.measurable_reverseAt₂), which is the form §4.3's Fubini argument needs.
- **The running supremum as a càdlàg path** — `S_t = sup_{s ≤ t} x_s` is again an element of `Cadlag ℝ`, and it moves only when the path jumps above its earlier supremum ([`Cadlag.runningSup`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.runningSup)).
- **Lower semicontinuity of the drawdown** — on paths without negative jumps, `S − x` is lower semicontinuous. Every zero test and stopping surrogate in §1.3 relies on this ([`lowerSemicontinuous_runningSup_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.lowerSemicontinuous_runningSup_sub)).

### Roadmap coverage

Layer 1 is partial. In §1.1, `reverseAt` and its joint measurability are done, and so is the finite-dimensional law. What remains is the upgrade to `map_reverseAt`, an equality of laws on `D`; a search of the tree index found no such statement. In §1.2, `jumpPointMeasure`, its measurability and `lintegral_jumpPointMeasure` are absent from the index, and so is `stopBefore`. In §1.3, the closedness of `Z` and the pathwise zero test are done. The Borel test on the stopped prefix, the stopping surrogates and `ae_supZeroSet` are not in the index. Layers 2, 3 and 4 are untouched: the index has none of `IsSupMarkovLocalTime`, `supGapCount`, `supInverse`, `IsSupExcursionMeasure`, `ladderExponent`, `IsSupLocalTime` or `recordJumpCount`.

## The frontier

- **The law of the reversed path (`map_reverseAt`)** — upgrade the finite-dimensional duality to an equality of laws on `D`. The ingredients are in the tree: [`Cadlag.measure_ext_of_eval`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Measurable.html#TauCeti.Cadlag.measure_ext_of_eval) (finite-dimensional laws determine a law), `Cadlag.measurable_stop` and the joint measurability of `reverseAt`. What remains is to put them together for the coordinate process under a law `Q`.
- **The Borel zero test on the stopped prefix** — turn the pathwise equivalence into `exists_measurableSet_stop_iff_exists_runningSup_eq`. The earlier blockers have cleared: `Cadlag.stop` and `Cadlag.measurable_eval₂` are now in the tree index.
- **The jump compensation formula (§1.2)** — `lintegral_jumpPointMeasure`, the statement that a Lévy path's jumps have compensator `ds ⊗ ν`, proved by grid sums and a monotone class argument. `Cadlag.finite_setOf_jumpSize_gt` and `Cadlag.maxJump` exist. A measurability lemma for `maxJump` and SpectrallyPositiveLevyProcesses' `stopBefore` were not found.
- **The zero set is null (`ae_supZeroSet`)** — this needs §§1.1–1.2 and SpectrallyPositiveLevyProcesses' `runningInf` and `IsSpectrallyPositive.regular`. The tree index has nothing under those names or under `IsStableSpectrallyPositive`, so that supplier is the main blocker for the rest of Layer 1 and for everything after it.
- **Layer 2's local time by counting** — this waits on Layer 1 and on the spectrally positive supplier contracts.
