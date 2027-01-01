<!--tauceti-status:v1 {"roadmap":"DimensionOfBrownianPaths","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"39ad8e4552d133e63c966c2bd454e4002a407b07009dfb9398d076b397bf1a8a","roadmap":"DimensionOfBrownianPaths","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: DimensionOfBrownianPaths

This file documents the status of the DimensionOfBrownianPaths roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The range, McKean's dimension doubling, the graph of linear Brownian motion, and the level-set and record-time bounds are all proved as the roadmap states them, and in two places in more generality. What remains is work the README sets outside its scope, most notably the lower bound `1/2` for the zero set.

### Named results

- **McKean's dimension doubling theorem** — if a set of times `A ⊆ ℝ≥0` is σ-compact (for instance closed) and `2 dimH A` is at most the dimension of `E`, then almost surely the Brownian image of `A` has Hausdorff dimension exactly `2 dimH A`. A companion [`IsBrownian.ae_dimH_image_eq_min`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_dimH_image_eq_min) drops the dimension condition and gives `min (2 dimH A, d)` ([`IsBrownian.ae_dimH_image_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_dimH_image_eq_two_mul)).
- **The Brownian range has dimension two** — in dimension at least two, almost surely the image of every time set with nonempty interior, bounded or not, has Hausdorff dimension `2`, and one null set serves all of them ([`IsBrownian.ae_forall_dimH_image_eq_two`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_forall_dimH_image_eq_two)). Its upper half is [the uniform bound](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_forall_dimH_image_le) `dimH X(A) ≤ 2 dimH A` for all `A` at once.
- **The dimension of the Brownian graph** — almost surely the graph of linear Brownian motion has Hausdorff dimension `3/2` over every time set with nonempty interior, and both box-counting dimensions `3/2` over every bounded such set ([`IsBrownianReal.ae_dimH_graph_eq`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/GraphDimension.html#ProbabilityTheory.IsBrownianReal.ae_dimH_graph_eq)).
- **Zeros in a window** — for `a ≠ 0`, Brownian motion vanishes somewhere in `[a, a + ε]` with probability `(2/π) arctan √(ε/a)`. Record times fall in the same window with the same probability ([`IsBrownianReal.measure_exists_mem_Icc_eq_zero_eq`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Level/Window.html#ProbabilityTheory.IsBrownianReal.measure_exists_mem_Icc_eq_zero_eq)).
- **Level sets and record times** — for each level `c`, almost surely `{t | B t = c}` has Hausdorff dimension at most `1/2` ([`IsBrownianReal.ae_dimH_levelSet_le`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Level/Dimension.html#ProbabilityTheory.IsBrownianReal.ae_dimH_levelSet_le)), and its upper box dimension on bounded time sets is bounded the same way. Almost surely, for every horizon `T > 0`, the record times up to `T` have dimension at least `1/2` ([`IsBrownianReal.ae_le_dimH_recordTimes`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/RecordTimes.html#ProbabilityTheory.IsBrownianReal.ae_le_dimH_recordTimes)).

### Notable definitions and infrastructure

- **The energy method for random images** — if the mean Riesz kernel between the random images of two times is controlled by a power of their distance, then images of sets of positive capacity have dimension bounded below almost surely. Both the McKean lower bound and the graph lower bound rest on this ([`ae_le_dimH_image_of_capacity_ne_zero`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/RandomImage.html#TauCeti.ae_le_dimH_image_of_capacity_ne_zero)).
- **Box dimension of Hölder graphs** — the graph of a `γ`-Hölder map over `A` has upper box dimension at most `upperBoxDim A + finrank E · (1 − γ)`. This bound is deterministic and reusable ([`HolderOnWith.upperBoxDim_graphOn_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/HolderGraph.html#HolderOnWith.upperBoxDim_graphOn_le)).
- **A first-moment criterion for box dimension** — the upper box dimension of a random set is bounded through expected covering counts along a geometric sequence of radii. The level-set bound uses it, and it applies equally to other random sets ([`ae_upperBoxDim_le_of_lintegral_le_mul`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.ae_upperBoxDim_le_of_lintegral_le_mul)).

### Roadmap coverage

All four layers are done. Layer 1's carriers exist. Layer 2 holds 2.1 to 2.3, with McKean's theorem proved for σ-compact rather than only closed time sets. Layer 3 holds 3.1 in full. Layer 4 holds 4.1 to 4.4: the zero-window formula, the window bound at every level, the level-set upper bounds, and the record-time lower bound. Several results go beyond the roadmap: recurrence of every level, unbounded level sets with infinite box dimension, and the law of the drawdown at a fixed time.

## The frontier

- **The zero set has dimension exactly one half** — the lower bound `dimH {t | B t = 0} ≥ 1/2` is not in the tree. The README routes it through Lévy's identity in law of `M − B` and `|B|` as processes. Only the fixed-time marginal is proved ([`IsBrownianReal.hasLaw_iSup_Iic_sub_eval_map_abs`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Drawdown.html#ProbabilityTheory.IsBrownianReal.hasLaw_iSup_Iic_sub_eval_map_abs)). The transfer also needs a measurable event of paths that carries the dimension statement.
- **McKean's theorem for Borel or analytic time sets** — σ-compact sets are done. Going further needs Frostman's lemma beyond compact sets, and the README notes that no roadmap states it.
- **Kaufman's uniform dimension doubling for `d ≥ 2`** — a single null set for all time sets, not only those with nonempty interior. Searching the tree found nothing that realises it. The README places it outside scope.
- **Finer structure of the zero set** — its perfectness and uncountability, an upper bound for record times, and level-set dimension bounds uniform in the level. None was found in the tree, and all are outside the roadmap's scope.
