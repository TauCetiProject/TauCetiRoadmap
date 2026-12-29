# Progress log: DistinctDistances

An append-only record of what landed on the DistinctDistances roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1a735f8bd8ab0463cfac8a83e19dff5cdefab2ef","prs":[64233],"roadmap":"DistinctDistances","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## DistinctDistances: 2026-12-21 to 2026-12-21 (`1a735f8` to `02914fb`)

The distinct distances roadmap has its first result: the Cauchy–Schwarz inequality of Guth and Katz, [`sq_le_card_distinctDistances_mul_card_distanceQuadruples`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.sq_le_card_distinctDistances_mul_card_distanceQuadruples), which says that for a finite set of `N` points, `(N² − N)²` is at most the number of distinct distances times the number of distance quadruples (their Lemma 2.1, TauCeti#64233). This is how the roadmap turns an upper bound on quadruples into a lower bound on distances. The same pull request sets up the two objects it is about, for a finite subset of a metric space: the set of [distinct distances](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.distinctDistances), defined as the image of the off-diagonal under `dist`, and the [distance quadruples](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DistinctDistances.html#Finset.distanceQuadruples) `(p, q, r, s)` with `p ≠ q` and `dist p q = dist r s`. It also adds their membership lemmas.

The rest of Layer 1 is still to come. That means the elementary properties of the distance set, including invariance under isometries and Erdős's bound `N − 2 ≤ 2 · #D²`, and the upper bound for the square grid. Nothing has yet landed on the Elekes–Sharir reduction, on lines in three-space or on the theorem itself.
