<!--tauceti-status:v1 {"roadmap":"StableLevyTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"stableTreeClass, exists_isLevelOccupation and §§1.3–1.7; waits on StableHeightProcess's excursion height and level local times","state":"partial"},{"id":"Layer 2","remaining":"§2.2 extinction asymptotics, §2.3 weak records, and §2.4 steps 2, 3(c)–(d) and 5 of the invariance principle","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a58d85f11595d2443c3cc0b06d8283b77125e1a72f6d0e3b243df7408d59b103","roadmap":"StableLevyTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: StableLevyTrees

This file documents the status of the StableLevyTrees roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's discrete groundwork is done: the forest walk, height and padded contour; the deterministic contour–height bounds; and the regeneration of the height at stopping times. Layer 1 has only the uniqueness half of its level-occupation item. None of the four headline theorems has begun: the stable tree and its dimension, the forest invariance principle, the size-conditioned limits and Duquesne's theorem. Layers 3 and 4 are untouched.

### Named results

- **Regeneration of the forest height (Duquesne–Le Gall, Lemma 2.3.5).** Take an almost surely finite stopping time of the Łukasiewicz walk. Past it, the height above its running minimum is independent of the walk's history and has the law of the original height path. This is step 3(b) of §2.4. See [`indep_restartedForestHeight`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Regeneration.html#MeasureTheory.IsStoppingTime.indep_restartedForestHeight) and [`hasLaw_restrict_restartedForestHeight`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Regeneration.html#MeasureTheory.IsStoppingTime.hasLaw_restrict_restartedForestHeight).
- **Minimum height as an ancestor count.** The minimum height between two times counts the ancestors of the later vertex that precede the earlier time. This is why the restarted height is the height path of the offspring sequence read from the cut. See [`inf'_forestHeight_eq_card_ancestorsBefore`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Regeneration.html#TauCeti.inf'_forestHeight_eq_card_ancestorsBefore).
- **The padded contour agrees with the forest's contours.** An offspring sequence that begins with the depth-first degrees of a plane forest has, on the padded clock, the concatenated tree contours as its contour, each followed by one zero. See [`forestContourSeq_eq_paddedForestContour`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.forestContourSeq_eq_paddedForestContour).
- **The contour–height comparison (Duquesne–Le Gall (2.34)–(2.35)).** Between first visits, the contour stays within the height increment plus one of the height, and the inverse clock stays within half the height plus one of half the time. See [`abs_forestContour_sub_forestHeight_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.abs_forestContour_sub_forestHeight_le).
- **Uniqueness of level occupation measures at almost every level.** Two families of measures carried by the level sets of a map that disintegrate the same σ-finite measure agree at almost every level, on a countably generated space. See [`IsLevelOccupation.ae_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Disintegration/LevelOccupation.html#TauCeti.IsLevelOccupation.ae_eq).

### Notable definitions and infrastructure

- **The forest walk and height of an infinite offspring sequence**, [`forestWalk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#TauCeti.forestWalk) and [`forestHeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#TauCeti.forestHeight). The height is identified with a backward weak-record count. These are now adapted to the walk's own filtration, which is identified with the filtration of past offspring draws.
- **The restarted height**, [`restartedForestHeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Regeneration.html#TauCeti.restartedForestHeight): the height above the running minimum since a cut.
- **Level occupation families**, [`IsLevelOccupation`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Disintegration/LevelOccupation.html#TauCeti.IsLevelOccupation). This is a general form of §1.2's definition, for any map disintegrating a measure over a measure of levels. It has the occupation and disintegration formulas, so it is ready for the ball-mass computations of §1.5 once a family exists.

### Roadmap coverage

**Layer 2** is partial. §2.1 is done. Of §2.4, steps 3(a), 3(b) and 4 are done; these are the one-generation upward bound, regeneration, and the contour bounds. Still missing are §2.2 (no `tendsto_mul_one_sub_pgf_iterate` in the tree index), §2.3 (no `recordCount`), and steps 2, 3(c)–(d) and 5 of the invariance principle itself.

**Layer 1** is partial. The definition and uniqueness clause of §1.2 are in the tree. Missing are `stableTreeClass` (§1.1), `exists_isLevelOccupation`, the graft decomposition and Poisson law (§§1.3–1.4), and the ball masses and dimension (§§1.5–1.7). A search of the tree index finds none of these.

**Layers 3 and 4** are untouched. The tree index has no forest-survival or prefix-ratio limits, no Łukasiewicz bridge and no size-conditioned convergence.

## The frontier

- **Extinction at the time scale `n/Bₙ` (§2.2).** `tendsto_mul_one_sub_pgf_iterate` is still needed. It is an analytic estimate on iterates of the generating function in the stable domain of attraction, and it depends on nothing else in this roadmap.
- **The rest of the tightness argument (§2.4, steps 3(c)–(d)).** With regeneration in hand, two pieces are needed. One is the union bound over successive rises, DLG Lemma 2.3.3. The other is the first-time estimate, DLG Lemma 2.3.4, which needs §2.2 and the walk's J1 limit.
- **Coupled weak records (§2.3).** `recordCount` and its convergence in probability to the supremum local time are needed. The prerequisite is StableSupremumLadder's `IsSupLocalTime`, which the tree index does not hold.
- **Existence of level occupation measures (§1.2).** The definition and uniqueness are ready. `exists_isLevelOccupation` waits on StableHeightProcess's `IsLevelLocalTime` and `IsExcursionHeight`, neither of which is in the tree index.
- **The stable tree (§1.1) and Layers 3–4.** `stableTreeClass` also waits on `IsExcursionHeight` and on ContinuumRandomTrees' `codedTreeClass`, which are not in the tree index. Layers 3–4 wait on Layer 2 and on StableLocalLimitTheorems' lattice local limit theorem.
