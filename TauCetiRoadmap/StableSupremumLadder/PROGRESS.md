# Progress log: StableSupremumLadder

An append-only record of what landed on the StableSupremumLadder roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"dd77e6c28c133cd741cf8efcd024be9777170350","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16031"],"roadmap":"StableSupremumLadder","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
## StableSupremumLadder: 2026-12-12 to 2026-12-13 (`dd77e6c` to `5979d7e`)

The first piece of this roadmap is in: [the zero set of the drawdown is closed](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.isClosed_setOf_runningSup_eq). On a real càdlàg path with no negative jumps, the times where the path equals its running supremum form a closed set. This is the first claim of §1.3. The proof follows the README's route. The [running supremum](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.runningSup) is again a càdlàg path, and it moves at a time only when the path jumps above its earlier supremum. The drawdown can only increase across a downward jump, so it is [lower semicontinuous](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.lowerSemicontinuous_runningSup_sub) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16031).

The same work proves the pathwise core of the zero test: on such a path, a compact interval meets the zero set exactly when the [infimum of the drawdown over it vanishes](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.exists_runningSup_eq_iff_sInf_eq_zero). The rest of the work is basic API for the running supremum: it is monotone, idempotent, fixes nondecreasing paths and is bounded on initial segments. Two parts of §1.3 are still missing. One is the Borel test on the stopped prefix, which waits on a stopped-path operation that the tree does not yet have. The other is the almost-sure statement that the zero set is Lebesgue-null and that no jump starts from the supremum. Time reversal and the jump compensation formula have not been started.
