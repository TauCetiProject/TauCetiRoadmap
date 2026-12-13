# Progress log: RankOneConverse

An append-only record of what landed on the RankOneConverse roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"75c053243e693f7b4c2961fa9123d91f2f5ea31a","prs":[53036],"roadmap":"RankOneConverse","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## RankOneConverse: 2026-12-04 to 2026-12-05 (`75c0532` to `2b41f50`)

The first piece of the rank-one converse is in place, and it is the linear-algebra definition at the bottom of Layer 1 rather than a theorem. [The rank-one localization condition](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) says a linear map has a finite source of dimension one and is injective. It abstracts hypothesis B(e) of Skinner's Theorem B, where the source is the Bloch–Kato Selmer group over the quadratic field and the map is restriction to the local conditions at the two primes above p (TauCeti#53036). Two companion results cover the rest of the API that §1.1 of the roadmap asks for: [an equivalent form](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.isRankOneLocalization_iff_ker_eq_bot) with zero kernel in place of injectivity, and [invariance](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.isRankOneLocalization_congr) under transport along linear equivalences of source and target.

Only the abstract condition has landed. Its arithmetic instance, the actual Selmer group and restriction map, does not exist yet. Neither does anything arithmetic that would use it: deriving the condition from rank d and finite p-primary Sha, the semilocal image computation, and the collapse of the strict and one-sided kernels.
