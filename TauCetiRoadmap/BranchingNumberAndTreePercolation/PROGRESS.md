# Progress log: BranchingNumberAndTreePercolation

An append-only record of what landed on the BranchingNumberAndTreePercolation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e72422643598825d7a926d25a5f5ebe26d178046","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#17732"],"roadmap":"BranchingNumberAndTreePercolation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## BranchingNumberAndTreePercolation: 2026-12-20 to 2026-12-21 (`e724226` to `02914fb`)

The first layer of the roadmap landed in one pull request (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17732): rays, cutsets and flows on locally finite plane trees, ending in [max-flow min-cut to infinity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.isGreatest_strength). For nonnegative capacities on the non-root vertices, the strengths of the flows that respect them have a largest element, and it equals the infimum over cutsets of the total capacity. Its two halves are [weak duality](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.strength_le_tsum) and an attainment argument that works directly on the tree, without passing through finite networks.

The groundwork came with it. [König's lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.exists_isRay_iff) says a locally finite tree has a ray exactly when it is infinite. The compactness statement that [every cutset cuts off a whole generation](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.IsCutset.exists_level) gives finite cutsets inside every cutset. A flow [sends its full strength through every generation](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.tsum_setOf_isVertex_length_eq_strength), and a tree carrying a flow of positive strength is infinite. A small lemma splits sums over a generation along the children of the root.
