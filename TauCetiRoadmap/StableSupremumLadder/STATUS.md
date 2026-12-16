<!--tauceti-status:v1 {"roadmap":"StableSupremumLadder","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"time reversal (§1.1), the jump compensation formula (§1.2), the Borel stopped-prefix zero test and ae_supZeroSet (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"107f27d15f26e7f66db4efbb19e43362a5c1d1630c8a7264b28aae6d959a3ade","roadmap":"StableSupremumLadder","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: StableSupremumLadder

This file documents the status of the StableSupremumLadder roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the deterministic, pathwise start of Layer 1 exists. There is a running supremum on càdlàg paths, and the zero set of the drawdown is closed when the path has no negative jumps. Nothing probabilistic has landed: not time reversal, not the jump compensation formula, not the null zero set. Layers 2–4 have not begun. That leaves out the local time by counting, the marked excursions, the ladder exponent and the duality with `N`.

### Named results

- **Closedness of the zero set of the drawdown** — on a real càdlàg path without negative jumps, the set of times where the path equals its running supremum is closed. This is the first claim of §1.3 ([`isClosed_setOf_runningSup_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.isClosed_setOf_runningSup_eq)).
- **The pathwise zero test** — on such a path, a compact interval `[r, r']` meets the zero set exactly when the infimum of the drawdown over it is `0`, because lower semicontinuity makes that infimum attained. This is the deterministic heart of §1.3's step 2, without its Borel, stopped-prefix form ([`exists_runningSup_eq_iff_sInf_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.exists_runningSup_eq_iff_sInf_eq_zero)).

### Notable definitions and infrastructure

- **The running supremum as a càdlàg path** — `S_t = sup_{s ≤ t} x_s` is again an element of `Cadlag ℝ`, nondecreasing and right-continuous. This is the `S` of the roadmap's conventions, which the README expected from SkorokhodSpace §3.1 ([`Cadlag.runningSup`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.runningSup)). Its jump description, that `S` moves at `t` only when the path jumps above its earlier supremum, is [`runningSup_eq_max_leftLim`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.runningSup_eq_max_leftLim).
- **Lower semicontinuity of the drawdown** — on paths without negative jumps, `S − x` is lower semicontinuous, because its left limit always dominates its value ([`lowerSemicontinuous_runningSup_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.lowerSemicontinuous_runningSup_sub)). Every zero test and stopping surrogate in §1.3 relies on this.

### Roadmap coverage

Layer 1 is partial. In §1.3, the closedness of `Z` is proved, and so is the pathwise equivalence underlying the zero test. Three things in §1.3 remain. One is the Borel stopped-prefix test `exists_measurableSet_stop_iff_exists_runningSup_eq`. Another is the stopping surrogates. The third is `ae_supZeroSet`: `Z` is Lebesgue-null, and no jump starts from the supremum. §1.1 (`reverseAt`, `measurable_reverseAt`, `map_reverseAt`) and §1.2 (`jumpPointMeasure` and its compensation formula) are untouched. I searched the tree index and found no declaration named in the README for those items. Layers 2, 3 and 4 are untouched: the index has none of `IsSupMarkovLocalTime`, `supGapCount`, `IsSupExcursionMeasure`, `ladderExponent`, `IsSupLocalTime` or `recordJumpCount`.

## The frontier

- **The Borel zero test on the stopped prefix** — turn the pathwise equivalence into `exists_measurableSet_stop_iff_exists_runningSup_eq`, with one Borel `B` that works for `Cadlag.stop r' x`. This needs SkorokhodSpace's `Cadlag.stop` and the evaluation measurability `Cadlag.measurable_eval₂`. A search of the tree index found neither.
- **Time reversal (§1.1)** — define `reverseAt`, prove it is jointly Borel, and prove it maps the law of a Lévy process to the law of the path stopped at `t`. `IsLevyProcess` is available. The joint evaluation measurability and `Cadlag.measure_ext_of_eval` are not in the tree index.
- **The jump compensation formula (§1.2)** — `lintegral_jumpPointMeasure`, the statement that a Lévy path's jumps have compensator `ds ⊗ ν`, proved by grid sums and a monotone class argument. `Cadlag.finite_setOf_jumpSize_gt` exists. `Cadlag.maxJump`, its measurability and `stopBefore` were not found.
- **The zero set is null (`ae_supZeroSet`)** — this needs §§1.1–1.2. It also needs SpectrallyPositiveLevyProcesses' `runningInf` and `IsSpectrallyPositive.regular`, and a search of the tree index found nothing under those names or under `IsStableSpectrallyPositive`.
- **Layer 2's local time by counting** — this is blocked until Layer 1 is complete and the spectrally positive and Poisson-random-measure supplier contracts are in place. `IsPoissonRandomMeasure` already exists in the tree.
