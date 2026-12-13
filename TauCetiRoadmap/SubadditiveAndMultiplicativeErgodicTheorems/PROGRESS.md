# Progress log: SubadditiveAndMultiplicativeErgodicTheorems

An append-only record of what landed on the SubadditiveAndMultiplicativeErgodicTheorems roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f1d20d569d465a11255a9f9e75cda9a8d2e9976d","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#10912"],"roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## SubadditiveAndMultiplicativeErgodicTheorems: 2026-12-04 to 2026-12-05 (`f1d20d5` to `2b41f50`)

A quiet window on the linear-algebra side of the roadmap, with no named theorem. Two elementary facts about the `k`-volume growth `‖⋀ᵏ B‖` of a continuous linear map landed together (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/10912): it is at most the `k`-th power of the operator norm, [`wedgeNorm_le_norm_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_le_norm_pow), and it vanishes once `k` exceeds the dimension of the source, because the exterior power is then zero ([`wedgeNorm_eq_zero_of_finrank_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_eq_zero_of_finrank_lt)). The first is the bound that lets integrability of `log⁺ ‖A‖` carry over to every exterior power of a cocycle. The four Layer 3 targets (degree one, top degree as `|det B|`, log-concavity in `k`, and positivity for invertible maps) are not among the declarations that landed.
