# Progress log: DimensionOfBrownianPaths

An append-only record of what landed on the DimensionOfBrownianPaths roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"9202dde7d1d113a2db2a1fb43880e854071ae5d5","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#17479"],"roadmap":"DimensionOfBrownianPaths","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
## DimensionOfBrownianPaths: 2026-12-19 to 2026-12-21 (`9202dde` to `08f33bc`)

The roadmap's first theorem is in: the upper half of McKean's dimension doubling. [The uniform dimension bound for Brownian images](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_forall_dimH_image_le) says that, for a Brownian motion in a finite-dimensional real inner-product space, almost surely every set of times `A` has an image of Hausdorff dimension at most `2 dimH A`, with one exceptional null set for all `A` at once (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17479).

Two supporting results came with it. [Hölder regularity of Brownian paths in `E`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/Regularity.html#TauCeti.Probability.IsBrownian.ae_exists_holderOnWith) lifts the scalar Hölder theorem to vector-valued paths, for every exponent below `1/2` and every horizon. A [general Hölder image bound](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/HausdorffDimension.html#TauCeti.dimH_image_le_of_locally_holder_on_of_lt) gives `dimH f(s) ≤ dimH s / r` for maps that are locally Hölder of every exponent below `r`. The matching lower bound for closed time sets, the dimension-two range, the graph and the level sets have not started.
