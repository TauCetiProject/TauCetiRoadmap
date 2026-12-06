# Progress log: SkorokhodSpace

An append-only record of what landed on the SkorokhodSpace roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"9ac4b66c0a37aff6342bb27730fdcb0d6f9281db","prs":[54233],"roadmap":"SkorokhodSpace","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## SkorokhodSpace: 2026-12-06 to 2026-12-06 (`9ac4b66` to `c84fe6f`)

The roadmap has begun with its carrier type. TauCeti#54233 introduced [`Cadlag`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag), the bundled càdlàg paths on the half-line `ℝ≥0` with values in a metric space, along with [constant paths](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.const) and the [jump size](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize) at a time, the distance from the left limit to the value there. The basic facts about jumps are in place: a path [has zero jump at `t` exactly when it is continuous there](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize_eq_zero_iff), and [no path jumps at time `0`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize_zero).

This is only part of item 1.1. Still missing are the junk-value constructor `Cadlag.ofFun`, the compactness of the closure of a path's range on `[0,T]`, Billingsley's partition lemma, and its consequence that the jump times are countable with only finitely many large jumps on each bounded interval. There is no topology on the space yet.
