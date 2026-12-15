# Progress log: PerfectSamplingAndMixingTimes

An append-only record of what landed on the PerfectSamplingAndMixingTimes roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"60b0dcc3c9f139651db54fdf4418a56331199ab6","prs":[59558],"roadmap":"PerfectSamplingAndMixingTimes","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
## PerfectSamplingAndMixingTimes: 2026-12-14 to 2026-12-14 (`60b0dcc` to `36c3a6a`)

The roadmap's first result is the halting state criterion of Levin and Peres (Proposition 6.14), as [`sepDist_eq_of_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.sepDist_eq_of_haltingState) (TauCeti#59558). If a strong stationary time has a halting state, its tail equals the separation distance at every time, so no other strong stationary time of the chain has a smaller tail. The optimality half is also stated on its own, as [`measureReal_setOf_lt_le_of_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.measureReal_setOf_lt_le_of_haltingState), and needs only the halting state to carry positive finite mass.

The same file goes a little past the roadmap with a converse. On a finite space with a positive invariant measure, [`sepDist_eq_iff_exists_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.sepDist_eq_iff_exists_haltingState) shows that the separation bound is attained at a given time exactly when some state is a halting witness at that time. Underneath it is an exact accounting of how far the `t`-step law exceeds `P(τ ≤ t)·π`: the excess comes entirely from paths on which the stopping time has not yet occurred. The rest of Layer 1 is still to come: the existence of an optimal strong stationary time and the exact separation distances of the hypercube walk and the top-to-random shuffle.
