<!--tauceti-status:v1 {"roadmap":"MarkovBranchingTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 countable/measurable-space API on shapes and the unary operation; all of §1.3 (addresses, prefix distance, sampleLaw, representative_iso)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"107d8be12d4a99eda9b14983d72c17c6cea37cedbc9a7be9d03b3ef37ae60caa","roadmap":"MarkovBranchingTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: MarkovBranchingTrees

This file documents the status of the MarkovBranchingTrees roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, finite unordered trees, is mostly done: §1.1 lacks only the measurable structure on shapes and the `unary` operation, and §1.2 on root splits is in place. §1.3 on addresses and uniform measures has not begun, and neither has anything in Layers 2–5: the branching law, leaf sampling, the four example families and the local limits.

### Named results

- **Characterisation of root splits** — the pairs of a size and a root split that occur for rooted trees are exactly the positive sizes together with their allowed splits, in both the vertex and the leaf convention ([`exists_rootSplit_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.exists_rootSplit_eq_iff)). Grafting trees whose sizes form an allowed split [gives a tree of the right size](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.size_node_of_allowed).
- **Root splits are partitions** — away from the terminal single leaf, the root split is a partition of the size, less the root in the vertex convention ([`exists_parts_eq_rootSplit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.exists_parts_eq_rootSplit)). In the leaf convention all parts are [strictly smaller than the size](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.Allowed.lt_of_mem_of_ne_singleton) except at the single part (n). This is where the geometric unary stems of §2.2 come from.
- **Balls separate shapes** — a finite rooted tree is determined by its truncations ([`eq_of_forall_trunc_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Height.html#TauCeti.ButcherTree.eq_of_forall_trunc_eq)), and a truncation fixes the tree [exactly when its radius reaches the height](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Height.html#TauCeti.ButcherTree.trunc_eq_self_iff). Truncations compose by taking the minimum radius ([`trunc_trunc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.trunc_trunc)).
- **Leaf count bounds** — every shape has [at least one leaf](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.one_le_leafCount) and [no more leaves than vertices](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.leafCount_le_order).

### Notable definitions and infrastructure

- **Root split and the two size functions** ([`rootSplit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.rootSplit), [`size`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.size), [`Allowed`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/RootSplit.html#TauCeti.ButcherTree.Allowed)). One definition serves both conventions, and these are the objects the splitting distributions of `Valid` and `IsFamily` will be stated in.
- **Forgetting plane order** ([`PlaneTree.forgetPlane`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForgetOrder.html#TauCeti.PlaneTree.forgetPlane)). It is onto, preserves order, leaves and height, and sends plane balls to unordered balls. This is the bridge for pulling the plane-tree local topology and the BienaymeGaltonWatsonTrees laws over to unordered shapes in Layers 4–5.
- **Truncation and height** ([`trunc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/LeafCount.html#TauCeti.ButcherTree.trunc), [`height`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Height.html#TauCeti.ButcherTree.height)). These supply the balls of §5.1.

### Roadmap coverage

Layer 1 is partial. In §1.1 the leaf count, truncation, height, separation by balls and `forgetPlane` with all its compatibilities are done. What is missing is the countable, discrete measurable-space API on shapes and the `unary` operation; neither appears in the index. Finiteness of shapes at each order, which countability needs, is already available as [`finite_order_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Finite.html#TauCeti.ButcherTree.finite_order_eq). §1.2 is done in substance. The multiplicity identities it asks for come from general partition lemmas, such as [`sum_mul_count_parts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Basic.html#Nat.Partition.sum_mul_count_parts) and the injectivity of the decreasing sort, rather than from split-specific statements. §1.3 is untouched: there are no vertex or leaf addresses on `OrderedTree` and no `sampleLaw`. Layers 2–5 are untouched. The index has no `graftLaw`, `IsFamily`, `SamplingConsistent`, `betaSplit`, `fordGrowth`, `cayleyCuts` or `infiniteLaw`.

## The frontier

- **Independent grafts (§2.1).** Remaining: `Valid`, `graftLaw` with its invariance under permuting the list, and the atom formula over distinct lists. It needs the discrete measurable structure on shapes first. With root splits now in place, this is the first probabilistic object and the gateway to existence and uniqueness of Markov branching families.
- **Measurable shapes and `unary` (§1.1).** Remaining: countability of shapes, deduced from the finiteness at each order that already exists, together with measurable singletons, measurability of all maps out of the space, and the single-child operation `unary`.
- **Addresses and the uniform measures (§1.3).** Remaining: vertex and leaf addresses on `OrderedTree`, their comparison with plane addresses, the prefix distance, `sampleLaw` and `representative_iso`. The rooted Gromov–Hausdorff–Prokhorov class also needs `toRootedGHPSpace` from GromovHausdorffProkhorov §5.3.
- **Geometric stems and uniqueness (§2.2).** `Valid.exists_family`, `IsFamily.unique`, `IsFamily.stem` and `no_sure_unary`. These follow §2.1, and the stem argument uses `unary`.
