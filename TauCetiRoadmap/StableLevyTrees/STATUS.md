<!--tauceti-status:v1 {"roadmap":"StableLevyTrees","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"everything, starting with stableTreeClass; waits on StableHeightProcess's excursion heights and the rooted GHP class","state":"untouched"},{"id":"Layer 2","remaining":"§2.2 extinction asymptotics, §2.3 weak-record convergence, and the §2.4 invariance principle (only §2.1 and the deterministic contour bounds are done)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a58d85f11595d2443c3cc0b06d8283b77125e1a72f6d0e3b243df7408d59b103","roadmap":"StableLevyTrees","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: StableLevyTrees

This file documents the status of the StableLevyTrees roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the combinatorial base of Layer 2 is done: the walk, the height and the padded contour of a forest, together with the deterministic bounds comparing contour and height. None of the four headline theorems has begun: the stable tree and its dimension, the forest invariance principle, the size-conditioned limits and Duquesne's theorem.

### Named results

- **The padded contour agrees with the forest's contours.** If an offspring sequence begins with the depth-first degrees of a plane forest, its contour on the padded clock matches the forest's tree contours, each followed by one zero, regardless of the later letters. This is [`forestContourSeq_eq_paddedForestContour`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.forestContourSeq_eq_paddedForestContour).
- **The height as a weak-record count.** The forest height at vertex `k` is the number of backward weak records of the Łukasiewicz path up to `k`, the identity that §2.3's record-counting argument will rely on. This is [`forestHeight_eq_card_filter_lukasiewiczPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#TauCeti.forestHeight_eq_card_filter_lukasiewiczPath).
- **The contour–height comparison (Duquesne–Le Gall (2.34)–(2.35)).** Between first visits the interpolated contour is within the height increment plus one of the height, and the inverse clock is within half the height plus one of half the time. These are [`abs_forestContour_sub_forestHeight_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.abs_forestContour_sub_forestHeight_le) and [`abs_sub_half_le_of_firstVisit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.abs_sub_half_le_of_firstVisit), the deterministic content of step 4 of §2.4.

### Notable definitions and infrastructure

- **The forest walk and height of an infinite offspring sequence**, [`forestWalk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#TauCeti.forestWalk) and [`forestHeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#TauCeti.forestHeight). These are the processes the invariance principle rescales. The one-step bound that the height rises by at most one generation, step 3(a) of §2.4, is already proved.
- **The padded clock**: [`firstVisit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.firstVisit), [`forestContourSeq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.forestContourSeq) and its interpolation [`forestContour`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.forestContour), with [`paddedForestContour`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Contour.html#TauCeti.paddedForestContour) on the plane-forest side. With this clock a forest's contour has the same scaling limit as its height.

### Roadmap coverage

Layer 2 is partial: §2.1 is done, along with the deterministic parts of §2.4 (steps 3(a) and 4). §2.2 (extinction at time scale `n/Bₙ`), §2.3 (coupled weak records) and the invariance principle of §2.4 are not in the tree. The tree index does hold Kolmogorov's finite-variance estimate for critical Galton–Watson processes, but not the stable-domain asymptotic `Bₙ s_{kₙ} → ((α − 1)δ)^{−1/(α−1)}`. Layers 1, 3 and 4 are untouched: the tree index has none of their targets (no `stableTreeClass`, ball-mass or dimension statements, forest-survival or prefix-ratio limits, Łukasiewicz bridge, or size-conditioned convergence).

## The frontier

- **Extinction at the time scale `n/Bₙ` (§2.2).** `tendsto_mul_one_sub_pgf_iterate` is needed. It is an analytic statement about iterates of the generating function under the domain-of-attraction hypothesis, and it depends on nothing else in this roadmap.
- **Coupled weak records (§2.3).** `recordCount` and its convergence in probability to the supremum local time are needed. The weak-record identity for the height is already in place. The prerequisite is StableSupremumLadder's local time at the supremum.
- **The forest invariance principle (§2.4).** This needs the height at fixed times (step 2), the tightness argument (steps 3(b)–(d)) and the joint J1 limit (step 5). It is blocked on §§2.2–2.3 and on StableHeightProcess's `IsHeightProcess`, which a search of the tree index does not find.
- **The stable tree (§1.1).** `stableTreeClass` and its scaling under `N^{(a)}` are needed. Coded trees exist (`TauCeti.CodedTree`), but the excursion height `IsExcursionHeight` and the rooted GHP class `codedTreeClass` from the supplier roadmaps were not found in the tree index, so Layer 1 waits on them.
- **Layers 3–4.** These wait on Layer 2 and on StableLocalLimitTheorems' lattice local limit theorem.
