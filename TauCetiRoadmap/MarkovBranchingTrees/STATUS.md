<!--tauceti-status:v1 {"roadmap":"MarkovBranchingTrees","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 height, separation, countability/measurability and forgetPlane; all of §1.2 root splits and §1.3 addresses and uniform measures","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"107d8be12d4a99eda9b14983d72c17c6cea37cedbc9a7be9d03b3ef37ae60caa","roadmap":"MarkovBranchingTrees","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: MarkovBranchingTrees

This file documents the status of the MarkovBranchingTrees roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its very start. Part of §1.1 of Layer 1, finite unordered trees, has landed: leaf count and depth truncation on unordered shapes. Nothing of the branching law, leaf sampling, the four example families or the local limits (Layers 2–5) exists yet.

### Named results

There are no headline theorems yet. The landed statements are the basic identities §1.1 asks for:

- **Leaf count bounds** — every unordered rooted tree has [at least one leaf](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.one_le_leafCount) and [at most as many leaves as vertices](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.leafCount_le_order). The [node equation](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.leafCount_node) gives one leaf for the empty graft and the sum over the children otherwise.
- **Composition of truncations** — truncating at depth r after depth s is truncating at min(r, s) ([`trunc_trunc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.trunc_trunc)). This is the coherence relation that Layer 5 will use to describe locally finite trees by their balls.

### Notable definitions and infrastructure

- **Leaf count of an unordered shape** ([`leafCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.leafCount)). It is defined on ordered representatives and descends to shapes because it is [invariant under sibling swaps](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.OrderedTree.Swap.orderedLeaves_eq). It is the size function of the leaf convention, so it is needed for root splits and for every leaf-indexed family.
- **Truncation at depth r** ([`trunc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.trunc)). It replaces every vertex at depth r by a leaf, with a [recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.trunc_succ_node) through the children. It supplies the balls of §5.1.
- **Realising child multisets** ([`exists_eq_childMultiset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Basic.html#TauCeti.ButcherTree.exists_eq_childMultiset)). Every multiset of shapes is the child multiset of some ordered tree, which lets a statement about unordered grafts be checked on an ordered representative.

### Roadmap coverage

Layer 1 is partial. In §1.1 the leaf count with its equations and bounds, truncation and `trunc_trunc` are done. There is no height function on unordered shapes in the index, so "truncation fixes trees of height at most r" and "has height at most r" are open. Separation of shapes by truncations, countability and the measurable-space API, and the plane-tree projection `forgetPlane` are also open. §1.2 (root splits, `Allowed`) and §1.3 (addresses, distances, the two uniform measures) are untouched. Layers 2, 3, 4 and 5 are untouched: the index has no `graftLaw`, `IsFamily`, `labelLaw`, `SamplingConsistent`, `betaSplit`, `fordGrowth`, `cayleyCuts`, `Profile` or `infiniteLaw`. Some supplier pieces are already present, including the plane-tree comparison [`PlaneTree.equivOrderedTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/OrderedTree.html#TauCeti.PlaneTree.equivOrderedTree) and `LocallyFiniteTree.tendsto_nhds_iff_truncate`.

## The frontier

- **Finish §1.1.** Remaining: height on `ButcherTree` with the two height properties of truncation, separation of finite shapes by truncation, countability with the discrete measurable structure, and `forgetPlane` with its agreement with `equivOrderedTree` followed by `mk`. Countability needs the finiteness of shapes of each order promised by RungeKuttaOrderTheoryAndBSeries §2.3. That count does not appear under `treeCount` in the index, so it may need to be supplied first.
- **Root splits (§1.2).** `rootSplit` for both size conventions, the `Allowed` table, the identification of each fibre with `Nat.Partition`, and the converse that grafting trees of prescribed sizes gives that split. All the size functions it needs (`order`, `leafCount`) now exist.
- **Independent grafts (§2.1).** `graftLaw`, its invariance under permuting the list, and the atom formula over distinct lists. This is the first probabilistic object and the prerequisite for existence and uniqueness of Markov branching families in §2.2.
- **Addresses and the uniform measures (§1.3).** Vertex and leaf addresses on `OrderedTree`, the prefix distance, and `sampleLaw`. The rooted Gromov–Hausdorff–Prokhorov class additionally depends on `toRootedGHPSpace` from GromovHausdorffProkhorov §5.3.
