# Progress log: BranchingProcessesAndRandomGraphs

An append-only record of what landed on the BranchingProcessesAndRandomGraphs roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b3413781812fc8378730aca338423a9b537db088","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#12883"],"roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
## BranchingProcessesAndRandomGraphs: 2026-12-06 to 2026-12-06 (`b341378` to `938c607`)

The roadmap's first milestone is in: [the hitting-time theorem](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.natCast_mul_measure_firstHit_eq) (van der Hofstad, Theorem 3.14) says that a walk with independent, identically distributed steps of size at least −1, started at `k`, first hits `0` at time `t` with `t` times that probability equal to `k` times the probability of being at `0` at time `t`. It comes with [a version for exchangeable steps](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.ExchangeableAt.natCast_mul_measure_firstHit_eq), after Kemperman, which goes beyond the independent case the roadmap asks for (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12883).

Alongside it came the classical combinatorial tool for such walks, [the Dvoretzky–Motzkin cycle lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CycleLemma.html#TauCeti.card_filter_forall_pos_rotate_eq), which counts the cyclic rotations of a walk with steps at least −1 whose partial sums all stay positive, together with the fact that rotating a finite sequence cyclically does not change its [sum](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/Periodic.html#Finset.sum_range_add_mod) or [product](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/Periodic.html#Finset.prod_range_add_mod). The rest of Layer 1 has not started: the law of the total progeny (1.2), which is the next consumer of the hitting-time theorem, and the duality principle (1.3) are still open, as is everything from Layer 2 onward.
