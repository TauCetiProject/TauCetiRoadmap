<!--tauceti-status:v1 {"roadmap":"RandomRecursiveTreesAndPreferentialAttachment","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: the growth law FollowsGrowth with existence and uniqueness, uniform_stem and affine_degree","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§§3.2–3.5: personal birth process, chronological labelling, embedding and the Yule comparison; only the race of §3.1 is done","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"53c7cfc0c094db95c382a2dc218bec7050c552b9aaca23c2b0930308564c5d49","roadmap":"RandomRecursiveTreesAndPreferentialAttachment","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: RandomRecursiveTreesAndPreferentialAttachment

This file documents the status of the RandomRecursiveTreesAndPreferentialAttachment roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundation stones are in place. One is the deterministic theory of growth histories and their trees, §1.1. The other is the exponential race, §3.1. The probability law on histories has not landed, so every probabilistic layer is still to come: the branch projection, the birth-process embedding, degrees and depths.

### Named results

- **The tree property of a history** — for every growth history and every time `n`, the graph joining each positive label to its parent is a tree on `0, …, n` ([isTree_tree](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.isTree_tree)). Its degrees are the child counts plus one off the root ([degree_tree](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.degree_tree)).
- **Depth is distance to the root** — the depth counted by iterating the parent map equals graph distance to the root in the tree at any time ([dist_tree_zero](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.dist_tree_zero)).
- **Recovering the history from the tree** — two histories give the same tree at time `n` exactly when their first `n` entries agree ([tree_eq_tree_iff](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.tree_eq_tree_iff)).
- **The exponential race** — restricted to the event that clock `i` rings first, independent exponential clocks give an explicit law for the winning time jointly with the other clocks' residual times ([map_restrict_pi_expMeasure](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Exponential/Race.html#TauCeti.Probability.map_restrict_pi_expMeasure)). Consequences: clock `i` wins with probability `r i / ∑ j, r j` ([pi_expMeasure_setOf_forall_lt](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Exponential/Race.html#TauCeti.Probability.pi_expMeasure_setOf_forall_lt)), and ties almost surely do not occur.

### Notable definitions and infrastructure

- **Histories** ([History](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History)), the product of `{0, …, k}` over `k`. Each one carries its [tree](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.tree), child counts and depths. All of these are shown to depend only on a finite prefix and to be measurable. That is exactly what the cylinder arguments of §1.2 and §2.1 will need.
- **Distances in an arborescence** ([dist_parentGraph_root](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Arborescence.html#TauCeti.dist_parentGraph_root)): a function that vanishes at the root and increases by one along parent arcs is graph distance. This is a general tool, not specific to recursive trees.
- **Finitely dependent functions are measurable** ([DependsOn.measurable](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Cylinder/Events.html#DependsOn.measurable)) on countable products with measurable singletons. This supplies the measurability the roadmap's conventions demand for every map of histories.

### Roadmap coverage

Layer 1 is partial. §1.1 is complete. §1.2 has not begun: the growth law `FollowsGrowth` and its existence and uniqueness, the uniform `1/n!` stems, and the affine-degree specialization. Layer 3 is partial. The race of §3.1 is proved, but the personal birth process, the chronological labelling, the embedding and the Yule comparison (§§3.2–3.5) have not begun. Layers 2, 4 and 5 are untouched: the tree index holds no branch partition, cycle process, degree frequency, depth generating function or speed equation.

## The frontier

- **The growth law (§1.2)** — construct the unique probability on histories with attachment chances `w_i(n)/(n+θ)` after the forced first edge. Then specialize it to uniform stems and affine degree weights. Every later layer waits on this. The deterministic inputs of §1.1 are ready.
- **The depth generating function (§5.1)** — needs only §§1.1–1.2. Once the growth law exists, the weighted profile argument gives `depth_pgf`. With Tau Ceti's Lindeberg theorem it then gives the depth central limit theorem.
- **Branches of the root (§2.1)** — define the stopped-ancestor partition and identify its law with the two-parameter restaurant process from ExchangeablePartitions. The deterministic part, `branch_components` and `branch_weight`, could start now.
- **The personal birth process (§3.2)** — the gap law with rates `b + αi`, its negative binomial counts, random shift and uniform tail. It builds on the race and Tau Ceti's renewal counts, and is independent of §1.2.
- **Empirical out-degrees (§4.1)** — the `frequency` sequence and its probability property are purely deterministic and could land before the growth law. The almost sure convergence needs §1.2.
