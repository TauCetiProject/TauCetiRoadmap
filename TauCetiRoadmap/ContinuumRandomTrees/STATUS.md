<!--tauceti-status:v1 {"roadmap":"ContinuumRandomTrees","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsRealTree, segments, ancestral order, the four-point characterisation, the Λ-tree bridge and Gromov-Hausdorff closedness","state":"untouched"},{"id":"Layer 2","remaining":"coded trees are real trees (2.2), codedTreeClass with the 6‖g−h‖ rooted GHP bound, and measurability and scaling of the coding (2.4)","state":"partial"},{"id":"Layer 3","remaining":"rescaled plane trees scaledTree and the bound 2a + 1/n against the tree coded by the contour","state":"untouched"},{"id":"Layer 4","remaining":"the continuous Vervaat transform, the Brownian bridge and its unique minimum, the normalized excursion and the CRT","state":"untouched"},{"id":"Layer 5","remaining":"the conditioned invariance principles, Aldous's theorem and Vervaat's theorem","state":"untouched"}],"readme_sha":"254cb919b3a608ea73e603c545fe11ce476eac805f11fd717b7341435995ebea","roadmap":"ContinuumRandomTrees","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: ContinuumRandomTrees

This file documents the status of the ContinuumRandomTrees roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 2 has begun. Its foundational target, the coded tree `T_g` with its root and mass measure, is in place, and so is the Gromov-Hausdorff half of the Lipschitz bounds. Real trees (Layer 1), rescaled plane trees (Layer 3), the Vervaat transform and the CRT (Layer 4), and the invariance principles and Aldous's theorem (Layer 5) have not begun.

### Named results

- **The Gromov-Hausdorff bound for coded trees.** The trees coded by two continuous functions on `[0, 1]` are within Gromov-Hausdorff distance `2 ‖g − h‖∞`. This is Le Gall's Lemma 2.4, and it holds with no sign or boundary hypothesis on `g, h` ([`ghDist_codedTree_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.ghDist_codedTree_le)).
- **The triangle inequality for the coding pseudometric.** `d_g(s, t) = g(s) + g(t) − 2 m_g(s, t)` is a pseudometric for every continuous `g`. The proof rests on the inequality `m_g(s, t) + m_g(t, u) ≤ m_g(s, u) + g(t)` ([`codingDist_triangle`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.codingDist_triangle)).

### Notable definitions and infrastructure

- **The coded tree** ([`CodedTree`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree)) is the separation quotient of `[0, 1]` for `d_g`. It comes with its projection `p_g`, which is continuous and surjective, its root `p_g(0)`, and the descent of functions that respect `d_g`. It is compact. Every later layer reads trees through this object.
- **The mass measure** ([`CodedTree.mass`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree.mass)) is the image of Lebesgue measure under `p_g`, and it charges every nonempty open set, so its support is all of `T_g`. This is the measure that the rooted Gromov-Hausdorff-Prokhorov statements of Layers 2–5 carry.
- **Uniform control of the coding** ([`abs_codingDist_sub_codingDist_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.abs_codingDist_sub_codingDist_le)): `d_g(s, t)` is `4`-Lipschitz in `g` for the uniform norm. This drives the Gromov-Hausdorff bound and is exactly the distortion estimate the Prokhorov bound will need.

### Roadmap coverage

Layer 2 is partial. Target 2.1 is done except for the rooted class `codedTreeClass`. Of 2.3, only the Gromov-Hausdorff bound is done. The tree index has no declaration that `T_g` is a real tree, no ancestral or re-rooting description (2.2), no rooted Gromov-Hausdorff-Prokhorov bound `6 ‖g − h‖∞`, and no measurability or scaling of the coding (2.4). Layers 1, 3, 4 and 5 are untouched. The index contains no real-tree predicate, four-point condition, rescaled plane tree, continuous Vervaat transform, Brownian bridge or excursion, CRT class, or conditioned invariance principle. The suppliers' discrete objects are present, among them plane-tree contour sequences and the discrete Vervaat rotation.

## The frontier

- **Real trees and the four-point condition (Layer 1).** All of Layer 1 remains: the predicate `IsRealTree` with `treeSegment`, the ancestral order and most recent common ancestor, and the characterisation of geodesic real trees by the four-point condition. Targets 2.2 and 1.5 wait on these.
- **Coded trees are real trees (2.2).** What remains is to prove that `T_g` is a compact real tree for `g ≥ 0` with `g(0) = g(1) = 0`, together with `d(ρ, p_g(s)) = g(s)`, the ancestor criterion and re-rooting. The roadmap's route goes through the four-point condition of 1.3.
- **The rooted class and the Prokhorov bound (2.1, 2.3).** Still to do are defining `codedTreeClass` and proving `dist (codedTreeClass g) (codedTreeClass h) ≤ 6 ‖g − h‖∞`. Both need GromovHausdorffProkhorov's `RootedGHPSpace` and its dense-range estimate, and the tree index has neither yet. The distortion half is already available through the `4 ‖g − h‖∞` bound on `d_g`.
- **Measurability and scaling of the coding (2.4).** The coding must be shown `6`-Lipschitz and Borel, and `codedTreeClass (a • g)` must be shown to be the rescaled class. This follows once the Prokhorov bound and `RootedGHPSpace.scale` exist.
- **Rescaled plane trees (3.1).** What remains is to build `scaledTree` from plane trees with the uniform vertex measure and to compare it with the tree coded by its contour (3.2). The plane-tree contour sequence from BienaymeGaltonWatsonTrees is available. The comparison also needs the rooted class space.
