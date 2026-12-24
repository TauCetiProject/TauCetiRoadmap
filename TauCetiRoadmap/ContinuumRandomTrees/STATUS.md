<!--tauceti-status:v1 {"roadmap":"ContinuumRandomTrees","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bridge with Λ-trees (1.4) and closedness of compact real trees under Gromov–Hausdorff limits (1.5)","state":"partial"},{"id":"Layer 2","remaining":"re-rooting (2.2), codedTreeClass with the 6‖g−h‖ rooted GHP bound, and measurability and scaling (2.4); needs RootedGHPSpace","state":"partial"},{"id":"Layer 3","remaining":"addressDist, scaledTree and the bound 2a + 1/n against the tree coded by the contour","state":"untouched"},{"id":"Layer 4","remaining":"the bridge's unique minimum, the identity with the discrete Vervaat transform, contourFunction_eq_interpolate, and the CRT class","state":"partial"},{"id":"Layer 5","remaining":"the conditioned invariance principles, Aldous's theorem and Vervaat's theorem","state":"untouched"}],"readme_sha":"254cb919b3a608ea73e603c545fe11ce476eac805f11fd717b7341435995ebea","roadmap":"ContinuumRandomTrees","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ContinuumRandomTrees

This file documents the status of the ContinuumRandomTrees roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The deterministic core is largely in place. Real trees, the four-point characterization and the theorem that coded trees are real trees are all proved, as is the Gromov–Hausdorff bound for the coding. Layers 1, 2 and 4 are partial. The rooted Gromov–Hausdorff–Prokhorov side, the bridge's unique minimum and the CRT are missing, and Layers 3 and 5 have not begun.

### Named results

- **The four-point characterization of real trees** — a nonempty geodesic space is a real tree exactly when `d(x, y) + d(z, w) ≤ max (d(x, z) + d(y, w)) (d(x, w) + d(y, z))` for all four points ([`isRealTree_iff_fourPointCondition`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/FourPoint.html#TauCeti.isRealTree_iff_fourPointCondition)).
- **Coded trees are real trees** — this is Le Gall's Theorem 2.2. The coded tree `T_g` is a real tree, and its ancestral order and most recent common ancestors are read off the minima of `g` ([`isRealTree_codedTree`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/CodedTree.html#TauCeti.isRealTree_codedTree), [`CodedTree.isAncestor_proj_iff`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/CodedTree.html#TauCeti.CodedTree.isAncestor_proj_iff)).
- **The Gromov–Hausdorff bound for coded trees** — this is Le Gall's Lemma 2.4. For any continuous `g, h` on `[0, 1]`, `d_GH(T_g, T_h) ≤ 2 ‖g − h‖∞` ([`ghDist_codedTree_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.ghDist_codedTree_le)).
- **Continuity of the Vervaat transform** — the transform, which removes the drift and shifts cyclically to the first minimum, is continuous at every loop whose minimum over `[0, 1)` is attained once. It is also Borel measurable everywhere ([`continuousAt_vervaat`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Vervaat.html#TauCeti.continuousAt_vervaat), [`measurable_vervaat`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Vervaat.html#TauCeti.measurable_vervaat)).
- **The bridge before time `a`** — for `a < 1`, the Brownian bridge stopped at `a` has density `p_{1−a}(B_a, 0)/p_1(0, 0)` with respect to Brownian motion stopped at `a`. This is the tool that transfers Brownian null events to the bridge ([`IsBrownianBridge.map_stopAt_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Bridge/Stopped.html#TauCeti.IsBrownianBridge.map_stopAt_eq_withDensity)).

### Notable definitions and infrastructure

- **Real trees and their genealogy** ([`IsRealTree`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/Basic.html#TauCeti.IsRealTree)) come with segments, subtrees, the ancestral order and [most recent common ancestors](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/Basic.html#TauCeti.IsRealTree.existsUnique_treeSegment_inter).
- **The coded tree and its mass measure** ([`CodedTree`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree), [`CodedTree.mass`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree.mass)) form a compact geodesic quotient of `[0, 1]` with a fully supported image of Lebesgue measure. These are the objects that the rooted measured class will package.
- **The normalized Brownian excursion** ([`IsNormalizedExcursion`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Excursion.html#TauCeti.IsNormalizedExcursion)) is characterized by its Itô–McKean marginal densities, and [its law is unique](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Excursion.html#TauCeti.IsNormalizedExcursion.map_eq).

### Roadmap coverage

- **Layer 1** is done through 1.3: real trees, segments, subtrees, the ancestral order, the four-point characterization, and the examples `ℝ` and closed intervals. It is partial overall. The tree index has no bridge with `Λ`-trees (1.4), although the `Λ`-tree supplier's segments are present, and no closedness under Gromov–Hausdorff limits (1.5).
- **Layer 2** is partial. 2.1 is done except for `codedTreeClass`. 2.2 is done except for re-rooting. Of 2.3 only the Gromov–Hausdorff bound is done, and 2.4 is missing. The index has no `RootedGHPSpace`, which the rooted class, the `6 ‖g − h‖∞` bound and the scaling identity all need.
- **Layer 4** is partial. 4.1 has interpolation, drift correction, the first minimum, the cyclic shift, and the transform with its positivity, continuity and measurability. It lacks `contourFunction_eq_interpolate`, the identity with the discrete transform and the Skorokhod comparison. 4.2 has the bridge's existence, its almost-everywhere measurability and its stopped density, but not its unique minimum. 4.3 is done. 4.4, the CRT, is missing.
- **Layers 3 and 5** are untouched. The index has no `addressDist`, `scaledTree`, conditioned invariance principle or Aldous theorem.

## The frontier

- **The bridge has a unique minimum (4.2).** The remaining results are `ae_existsUnique_argmin` and `ae_pos_vervaat`. The stopped density they rest on is now available. The route also needs Brownian motion's strong Markov property at fixed times and the reflection principle. A search of the index found neither under the roadmap's names `brownian_strongMarkov` and `brownian_reflection`.
- **Re-rooting coded trees (2.2).** What remains is to identify `T_g` re-rooted at `p_g(s₀)` with the tree of the shifted coding function, mass measure included.
- **Continuous meets discrete Vervaat (4.1).** What remains is `vervaat_interpolate_lukasiewiczPath`. The discrete `vervaatIndex` and Łukasiewicz paths are in the index, and so is `interpolate`. The contour identity `contourFunction_eq_interpolate` also waits, and no `contourFunction` appears in the index.
- **The rooted class and the Prokhorov bound (2.1, 2.3, 2.4).** What remains is `codedTreeClass`, the `6 ‖g − h‖∞` bound and the scaling identity. These are blocked on GromovHausdorffProkhorov's `RootedGHPSpace`, which the index does not contain. Layer 3 and the CRT wait on it too.
- **The rest of Layer 1 (1.4, 1.5).** What remains is the `Λ`-tree bridge `isRealTree_iff_lambdaTree_axioms`, which is reachable now that the four-point characterization exists, and closedness of compact real trees under Gromov–Hausdorff limits, for which `ghDist_eq_iInf_distortion` is available.
