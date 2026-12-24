<!--tauceti-status:v1 {"roadmap":"GrowthFragmentations","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsCell, measurability of ages and daughter sizes in the path, enumeration on stopped/shifted paths, and the system law of §1.2","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0487c53ef4bb1288e9594360a88106da883136682bd97d9260b1e07139f14774","roadmap":"GrowthFragmentations","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: GrowthFragmentations

This file documents the status of the GrowthFragmentations roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step has been taken: the deterministic ranking of births on one càdlàg path, which is most of §1.1. The system law, physical-time branching, the cumulant, the branching random walk, the temporal many-to-one formula and the martingale and extinction results have not begun.

### Named results

- **Labelling the daughters** — when every time of positive loss has finitely many predecessors, the labels in use are in bijection with the times of positive loss, with larger losses getting smaller labels ([`bijOn_toNNReal_age`](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.bijOn_toNNReal_age)).
- **The sum formula for births** — under the same hypothesis, a sum over used labels of any test of age and initial size equals the matching sum over times of positive loss. It holds with values in any topological additive commutative monoid ([`tsum_daughter_eq_tsum_loss`](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.tsum_daughter_eq_tsum_loss)).
- **Finitely many large losses** — a path with a finite limit at infinity has only finitely many losses above each positive threshold, so every time of positive loss has finitely many predecessors ([`finite_precede_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.finite_precede_of_tendsto)). This rests on the general càdlàg fact that such a path has [only finitely many jumps](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Jumps.html#IsCadlag.finite_setOf_dist_leftLim_ge) of size at least ε.

### Notable definitions and infrastructure

- **Loss and ranking.** The [loss](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.loss) is the size of a downward jump strictly inside the lifetime, and is jointly Borel in path and time. The [ranking](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.precede) is the strict lexicographic order on (loss, time), which realises the order of [BBCK, §2.2].
- **Age and initial size of daughter j.** The [age](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.age) is the time with exactly j − 1 predecessors, or ∞ if there is none. The [initial size](https://taucetiproject.org/docs/TauCeti/Probability/GrowthFragmentation/Births.html#TauCeti.GrowthFragmentation.daughter) is the loss there, or 0. Both are defined on arbitrary paths. Label zero is never used and initial sizes decrease with the label. These are the data from which §1.2 grafts subtrees.

### Roadmap coverage

Layer 1 is partial. In §1.1 the combinatorics on a fixed path are done: the ranking, ages and sizes, the bijection and the sum formula on paths with a finite limit at infinity. Three things in §1.1 are not there: the cell predicate `IsCell`, measurability of ages and daughter sizes in the path (`measurable_birth`; only the loss is shown Borel), and the enumeration on stopped and shifted paths. The system law of §1.2 (`IsSystem`, `existsUnique_system`) has not begun. Layers 2 through 6 are untouched. A search of the tree index finds nothing for temporal branching, `total_le`, the cumulant, the change of clock power, the unit-cell coupling, `manyToOne`, the power-sum martingales, extinction, ranked paths or the triangulation example.

## The frontier

- **Measurability of births (§1.1).** Show that age and daughter size are Borel functions of the path. The roadmap's route enumerates the jump measure on bounded windows with jumps of size at least 1/n, counts predecessors by summing indicators, and takes a countable infimum per label. The pointwise characterisation it needs is in place.
- **The cell predicate (§1.1).** Define `IsCell` as an absorbed family in the sense of PositiveSelfSimilarMarkovProcesses §1.1, with regular paths tending to zero. The finite-limit hypothesis of the bijection then holds almost surely.
- **The system law (§1.2).** Construct the unique family on address-indexed path fields that grafts independent subtrees at the daughters' initial sizes, with independence at each generation. This waits on the two items above and on BranchingRandomWalks §1.1.
- **The excessive bound (§2.1).** `total_le`, the expected total value at a fixed time bounded by h(x), is the first result in physical time. It needs §1.2.
