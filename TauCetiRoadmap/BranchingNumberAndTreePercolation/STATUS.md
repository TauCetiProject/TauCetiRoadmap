<!--tauceti-status:v1 {"roadmap":"BranchingNumberAndTreePercolation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"lowerGrowth and br ≤ gr (§2.2), spherically symmetric br = gr (§2.4), br as max over root subtrees (§2.5), the comb (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"percolation on trees, monotonicity, first- and second-moment bounds, and Lyons's theorem p_c = 1/br","state":"untouched"}],"readme_sha":"4c0a63b9fd486268eb00b12cb59eeb1397555fdda8d4ff927b9f3d7e78928e19","roadmap":"BranchingNumberAndTreePercolation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: BranchingNumberAndTreePercolation

This file documents the status of the BranchingNumberAndTreePercolation roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: rays, cutsets and flows on locally finite trees, through max-flow min-cut to infinity. Layer 2 is partial. The library has the branching number, with its basic bounds and its flow characterization, but no growth rate, none of the spherically symmetric or subtree results, and no comb. Layer 3, percolation on trees and Lyons's theorem, has not begun.

### Named results

- **Max-flow min-cut to infinity**: for nonnegative capacities on the non-root vertices, a flow of largest strength respecting them exists, and its strength is the infimum over cutsets of the total capacity ([`isGreatest_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.isGreatest_strength)).
- **The flow characterization of the branching number**: `br T` is the supremum of the `t` admitting a flow of positive strength bounded by `t^(−|x|)`, as in Lyons–Peres (3.4) ([`branchingNumber_eq_sSup_flow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber_eq_sSup_flow)).
- **König's lemma**: a locally finite tree has a ray exactly when it is infinite ([`exists_isRay_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.exists_isRay_iff)).
- **A cutset cuts off a whole generation**: every cutset contains every vertex of some depth or one of its prefixes, so every cutset contains a finite one ([`IsCutset.exists_level`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.IsCutset.exists_level)).
- **Infinite trees branch at least once**: an infinite locally finite tree has `br T ≥ 1`, and `br T = 0` exactly for finite trees ([`one_le_branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.one_le_branchingNumber), [`branchingNumber_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber_eq_zero_iff)).

### Notable definitions and infrastructure

- **Flows and their strength** ([`IsFlow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow)): the level-conservation law, which says a flow sends its full strength through every generation, is what the second-moment estimate of §3.3 will read its probability vector from.
- **The branching number** ([`branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber)), valued in `[0, ∞]` and defined through cutset sums for finite and infinite trees alike, as in the roadmap's conventions.
- **An energy bound for flows** ([`IsFlow.tsum_sq_div_le_tsum_mul_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.tsum_sq_div_le_tsum_mul_strength)): for a flow dominated by a summable profile, it bounds the sum of squared flow divided by the profile (Lyons–Peres Proposition 3.4, with an explicit constant). It looks like the deterministic half of the weighted second moment.

### Roadmap coverage

Layer 1 (§§1.1–1.3) is done. In Layer 2, §2.1 (the branching number and `br T ≥ 1`) and §2.3 (the flow characterization) are done. Four parts are missing from the index: §2.2 (`lowerGrowth` and `br T ≤ gr T`), §2.4 (spherically symmetric trees), §2.5 (the branching number as the maximum over the subtrees at the root) and §2.6 (the comb). Layer 3 is untouched. The index has percolation probability and critical probability only for bond percolation on `ℤ^d`, with nothing on trees.

## The frontier

- **Branching number and lower growth (§2.2)**: define `lowerGrowth` and prove `br T ≤ gr T`. The proof is already in `Suggested.lean`. It needs only that the generations are cutsets, which [`isCutset_setOf_isVertex_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.isCutset_setOf_isVertex_length) provides, and it unblocks §§2.4 and 2.6.
- **Percolation on a tree (§§3.1–3.2)**: define `percolationLaw`, `rootCluster` and `percolationProb` on trees, then prove monotonicity and the first-moment cutset bound. Both proofs are in `Suggested.lean`, and every Layer 1 input they use is now in the library.
- **The weighted second moment (§3.3)**: prove `le_percolationProb_of_flow`. It needs §3.1. The flow-side inputs (level conservation and the energy bound) are present.
- **Lyons's theorem (§3.4)**: `p_c(T) = 1 / br T` on infinite trees. It follows from §§3.2–3.3 together with the flow characterization, which is already done.
- **Spherically symmetric trees, subtrees and the comb (§§2.4–2.6)**: `br = gr` under spherical symmetry, `br T` as the maximum over the subtrees at the root, and the comb with `br = 1 < √2 = gr`. §§2.4 and 2.6 wait on §2.2.
