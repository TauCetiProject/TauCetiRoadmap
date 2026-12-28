# Progress log: LevyItoDecomposition

An append-only record of what landed on the LevyItoDecomposition roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"998e4b4e625f0c7e348ce6ad378b31dd34c7acb6","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#19035"],"roadmap":"LevyItoDecomposition","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
## LevyItoDecomposition: 2026-12-22 to 2026-12-22 (`998e4b4` to `205ff03`)

The roadmap's first theorem has landed: [counting processes with unit jumps are Poisson](https://taucetiproject.org/docs/TauCeti/Probability/Process/Poisson/UnitJump.html#ProbabilityTheory.HasIndepIncrements.exists_hasLaw_sub_poissonMeasure_of_jump_le_one). Take an ℕ-valued process with independent and stationary increments whose paths are almost surely nondecreasing and right-continuous, with jumps of size at most one. Then there is a rate `r ≥ 0` such that every increment `Y_t − Y_s` is Poisson of mean `r(t − s)` (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/19035). This is Layer 2's §2.1. The proof follows the roadmap's binomial approximation and avoids the strong Markov property, unlike Schilling's argument. It differs from the library's existing small-time-rate characterisation of Poisson processes, because its hypothesis is about the size of the jumps.

Two small facts support it. One is that [stationary increments force `X_0 = 0`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Process/HasIndepIncrements.html#ProbabilityTheory.eval_zero_ae_eq_zero_of_identDistrib_sub) almost surely. The other is that a simple counting path on `[0, T]` [has jumps separated by some uniform gap](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleCountingPath.html#TauCeti.Probability.IsSimpleCountingPath.exists_pos_forall_le_add_one), which is what makes the binomial count equal the true count on fine grids. Nothing else in the roadmap has started yet: the jump measure of a process, the splitting-off of jumps away from zero, the Poisson random measure of jumps and the decomposition itself.
