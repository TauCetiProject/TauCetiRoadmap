<!--tauceti-status:v1 {"roadmap":"RandomRecursiveTreesAndPreferentialAttachment","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 branch_weight and the restaurant law branches_law (waits on ExchangeablePartitions FollowsSeating); §2.3 branch limits with GEM and PD laws","state":"partial"},{"id":"Layer 3","remaining":"§§3.2–3.5: personal birth process, chronological labelling, embedding and the Yule comparison; only the race of §3.1 is done","state":"partial"},{"id":"Layer 4","remaining":"§4.2 reinforced degrees and the persistent leader; §4.3 constant-weight maximum degree","state":"partial"},{"id":"Layer 5","remaining":"§5.2 birth transform and speed equation; §5.3 height limit","state":"partial"}],"readme_sha":"53c7cfc0c094db95c382a2dc218bec7050c552b9aaca23c2b0930308564c5d49","roadmap":"RandomRecursiveTreesAndPreferentialAttachment","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: RandomRecursiveTreesAndPreferentialAttachment

This file documents the status of the RandomRecursiveTreesAndPreferentialAttachment roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: there are histories, their trees, and the unique growth law with its classical specializations. The first theorem of each of Layers 2, 4 and 5 is proved: uniform permutations whose cycles are the root branches, the out-degree limit in total variation, and the depth central limit theorems. The restaurant projection, the branch limits and the extreme-value results have not been reached. Layer 3 has nothing beyond the exponential race.

### Named results

- **Existence and uniqueness of the growth law** — for `0 ≤ α ≤ 1`, `θ ≥ -α` and `θ > -1` there is exactly one probability on histories with the prescribed attachment chances ([existsUnique_followsGrowth](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Growth.html#TauCeti.RandomRecursiveTree.History.existsUnique_followsGrowth)). At `(0, 1)` every stem has mass `1/n!` ([measureReal_stem_eq_inv_factorial](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Growth.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.measureReal_stem_eq_inv_factorial)).
- **The empirical out-degree distribution converges in total variation** — almost surely, for `0 ≤ α ≤ 1`, to the limiting frequencies. These are geometric at `α = 0` and the shifted Yule–Simon law of shape 2 at `α = 1/2` ([ae_tendsto_tsum_abs_childrenFrequency_sub](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/ChildrenFrequency.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.ae_tendsto_tsum_abs_childrenFrequency_sub)).
- **Uniform permutations with the root branches as cycles** — under uniform attachment, inserting each new label after its parent's label gives a uniformly distributed permutation ([hasLaw_cycleProcess](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Cycles.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.hasLaw_cycleProcess)). Its cycles, fixed points included, are exactly the root branches ([sameCycleSetoid_cycleProcess](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Cycles.html#TauCeti.RandomRecursiveTree.History.sameCycleSetoid_cycleProcess)).
- **The central limit theorem for depths** — for `α < 1`, the depth of the latest vertex, centred and scaled by `β log n`, is asymptotically Gaussian ([tendstoInDistribution_depth](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Depth/CentralLimit.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.tendstoInDistribution_depth)). The same holds for a uniformly sampled vertex ([tendstoInDistribution_depth_of_uniformOn](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Depth/CentralLimit.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.tendstoInDistribution_depth_of_uniformOn)). Both rest on the product formula for the depth generating function ([integral_pow_depth_succ](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/Depth/Basic.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.integral_pow_depth_succ)).
- **The exponential race** — restricted to the event that clock `i` rings first, independent exponential clocks give an explicit joint law for the winning time and the other clocks' residual times ([map_restrict_pi_expMeasure](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Exponential/Race.html#TauCeti.Probability.map_restrict_pi_expMeasure)).

### Notable definitions and infrastructure

- **Histories and their trees** ([History](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History), [isTree_tree](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/History.html#TauCeti.RandomRecursiveTree.History.isTree_tree)). Every finite observation is shown to depend only on a prefix and to be measurable. This is what the cylinder arguments of every later layer use.
- **A strong law for the growth process** ([ae_tendsto_sum_sub_sum_chance_mul_div](https://taucetiproject.org/docs/TauCeti/Probability/RandomRecursiveTree/StrongLaw.html#TauCeti.RandomRecursiveTree.History.FollowsGrowth.ae_tendsto_sum_sub_sum_chance_mul_div)). Bounded functions of the history, minus their conditional means, average to zero almost surely. It drove the out-degree theorem and is ready for other almost sure counts.
- **Insertion into permutations** ([insertAfterEquiv](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Cycle/Insert/After.html#Equiv.Perm.insertAfterEquiv)). This general bijection inserts a new label into a cycle or as a fixed point, and old cycles are preserved. It gives the bijection between prefixes and permutations required by §2.2.

### Roadmap coverage

Layer 1 is done, covering §1.1 and all of §1.2 including the affine-degree and plane-oriented specializations. The other four layers are partial:

- **Layer 2.** §2.2 is done. §2.1 has the branch partition and its identification with the components of the tree without its root. It lacks `branch_weight` and the restaurant law `branches_law`. §2.3 has not begun.
- **Layer 3.** Only the race of §3.1 is done. Nothing for §§3.2–3.5 appears in the tree index.
- **Layer 4.** §4.1 is done. §4.2 (reinforced degrees and the persistent leader) and §4.3 (constant-weight maxima) are untouched.
- **Layer 5.** §5.1 is done: the depth generating function and both central limit theorems. §5.2 (birth transform and speed equation) and §5.3 (height) are untouched.

## The frontier

- **The restaurant projection (§2.1)** — prove `branch_weight` (a block of size `m` has weight `m - α`) and deduce that the branches follow the two-parameter seating rule. My search of the tree index found no `FollowsSeating` or any other restaurant law, so this waits on ExchangeablePartitions §3.1.
- **The speed equation (§5.2)** — the unique `c > β` with `c log(c/β) = c + α` and its variational characterization. This is pure real calculus and can start now. The birth transform beside it needs the family law of §3.2.
- **The personal birth process (§3.2)** — the gap law with rates `b + αi`, its negative binomial counts, the random shift and the uniform tail. The Tau Ceti inputs it names (`renewalCountNat`, the negative binomial masses) are in the tree index. All of Layer 3, and with it §§4.2, 4.3 and 5.3, waits on this.
- **Branch limits (§2.3)** — ℓ¹ convergence of the branch proportions with GEM and Poisson–Dirichlet laws. It needs the restaurant projection and ExchangeablePartitions §§2.1–2.3 and §3.3.
- **Reinforced degrees and constant weights (§§4.2–4.3)** — the `n^α` limits with a persistent leader, and the `log n` maximum at `α = 0`. Both go through the continuous-time embedding of §§3.3–3.5.
