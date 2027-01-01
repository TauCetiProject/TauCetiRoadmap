<!--tauceti-status:v1 {"roadmap":"BrownianSnake","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the uniform-convergence criterion for path families in §1.1; the code space and label descent (§1.2); reconstruction of histories (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a6e34d8739f8a3d3be005487bfb91dfdcccfc4f672bfdf0d225209e8d7b037fb","roadmap":"BrownianSnake","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: BrownianSnake

This file documents the status of the BrownianSnake roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the stopped-path space of §1.1 has been built: it has a complete metric and is Polish. The rest of Layer 1, which covers the compatible codes and the reconstruction of histories, has not begun. Neither has the Gaussian label kernel, the normalized snake, the discrete invariance principle or the map distances of Layers 2–6.

### Named results

**Moore paths form a Polish space** — Moore paths in a Polish space, with their existing topology, form a Polish space. This is the measurable setting in which the snake's law will live ([`TauCeti.MoorePath.instPolishSpace`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/Metric.html#TauCeti.MoorePath.instPolishSpace)).

**The closed embedding of stopped paths** — for a Hausdorff target, sending a Moore path to its length and its path on `[0, ∞)` is a closed embedding, and its image is the set of pairs whose path is stopped at the length ([`TauCeti.MoorePath.isClosedEmbedding_length_toContinuousMap`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore.html#TauCeti.MoorePath.isClosedEmbedding_length_toContinuousMap), [`TauCeti.MoorePath.range_length_toContinuousMap`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore.html#TauCeti.MoorePath.range_length_toContinuousMap)).

### Notable definitions and infrastructure

**The stopped-path metric** — the difference of the lengths plus the uniform distance on `[0, ∞)` ([`TauCeti.MoorePath.dist_eq`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/Metric.html#TauCeti.MoorePath.dist_eq)). It is a metric on Moore paths in any metric space, it induces their topology, and it is [complete](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/Metric.html#TauCeti.MoorePath.instCompleteSpace) when the target is. This is the distance $d_{\mathcal W}$ that the roadmap uses for uniform convergence of snake histories.

**Moore paths as bounded continuous functions** — each Moore path, viewed as a [bounded continuous function](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/Metric.html#TauCeti.MoorePath.toBoundedContinuousFunction) on `[0, ∞)`, depends continuously on the path. Together with the length, this map is a closed embedding for the uniform topology. That reduces questions about stopped paths to uniform convergence.

### Roadmap coverage

Layer 1 is partial. In §1.1 the metric, its completeness, the closed embedding and Polishness are proved, in greater generality than the real-valued case the roadmap asks for. The §1.1 criterion that continuous families $I\to\mathcal W$ converge exactly when they converge uniformly in the stopped-path distance is not in the tree. Nothing from §1.2 (the `SnakeCode` space and the descent of compatible labels to the coded tree) or §1.3 (the homeomorphism between codes and histories) is in the tree. Layers 2–6 are untouched. Supplier material from other roadmaps is present, notably labelled trees and the CVS opening of planar quadrangulations, but nothing specific to the snake.

## The frontier

- **Uniform convergence of path families** — prove `tendsto_iff_uniform_stoppedDist` for continuous families $I\to\mathcal W$, using the new metric and compactness of $I$. This closes §1.1.
- **Compatible codes** — define `GoodContour`, `Compatible` and `SnakeCode`, factor compatible labels through the coded tree, and prove that the code space is a $G_\delta$ and hence Polish (§1.2). Needs ContinuumRandomTrees §2.1.
- **Reconstructing histories** — the last-visit map and the homeomorphism from codes to histories (§1.3), which depends on §§1.1–1.2.
- **The covariance is positive semidefinite** — `codingMin_posSemidef` for every nonnegative continuous contour (§2.1). It depends only on §1.2 and is the entry point to the Gaussian label kernel of Layer 2.
