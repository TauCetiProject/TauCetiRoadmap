# Progress log: TransienceOfInfiniteNetworksAndTrees

An append-only record of what landed on the TransienceOfInfiniteNetworksAndTrees roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b6ce1d9f67e7b085f515c57c97ccb01ac0ab27da","prs":[64176],"roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## TransienceOfInfiniteNetworksAndTrees: 2026-12-21 to 2026-12-21 (`b6ce1d9` to `02914fb`)

The energy bound for tree flows dominated by a summable profile, Lyons–Peres Proposition 3.4, is now in the library as [`IsFlow.tsum_sq_div_le_tsum_mul_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.tsum_sq_div_le_tsum_mul_strength). If a flow θ satisfies θ(x) ≤ w_{|x|} c(x) at every non-root vertex, its energy ∑ θ(x)²/c(x) is at most (∑ w_n) times its strength. The constant comes from the book's proof; the book itself states only finiteness (TauCeti#64176). This is §3.1 of the roadmap, which until now was proved only in the roadmap's own file.

The same pull request brings the branching number into Tau Ceti. [`branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber) is the supremum of the t for which the cutset sums ∑_{x ∈ C} t^(−|x|) have a positive infimum. The flow characterization [`branchingNumber_eq_sSup_flow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber_eq_sSup_flow), Lyons–Peres (3.4), shows that it is also the supremum of the t admitting a flow of positive strength bounded by t^(−|x|). Its half that [produces such a flow below br T](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.exists_isFlow_of_lt_branchingNumber) is exactly the input the route to transience below the branching number needs. Alongside it come the facts that br T is 0 exactly on finite trees and is at least 1 on infinite ones.

Nothing of the infinite-network theory has landed yet. The resistance to infinity, wired networks, the Nash-Williams criterion at infinity, the Green function formula and both halves of Lyons's theorem (§§3.2–3.3) are all still to come.
