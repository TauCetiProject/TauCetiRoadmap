# Progress log: RandomWalkFluctuationTheory

An append-only record of what landed on the RandomWalkFluctuationTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f2c27de3197224739bd505749c194601987e3228","prs":[53016],"roadmap":"RandomWalkFluctuationTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## RandomWalkFluctuationTheory: 2026-12-04 to 2026-12-05 (`f2c27de` to `2b41f50`)

The first piece of the roadmap is in place: the step law of the simple random walk on the integers. The fair-sign law [`signLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw) puts mass one half at each of `+1` and `−1` (TauCeti#53016). It comes with the facts Layer 1 asks for: it is a probability measure, it is [the equally weighted sum of the two Dirac masses](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw_eq), it is [invariant under reflection in the origin](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw_map_neg), and [casting it to the reals gives Tau Ceti's Rademacher law](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw_map_intCast), which is the link section 1.1 calls for. The walk itself, the `IsSimpleRandomWalk` hypothesis and the binomial law of the position have not landed yet, so no fluctuation theorem is within reach so far.
