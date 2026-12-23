<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"in 1.4: the ultrametric, continuity of rootDegree, truncate, generationSize and child, measurability of vertexCount, density of finite trees","state":"partial"},{"id":"Layer 2","remaining":"2.3: contour addresses, common-ancestor minimum, contour-height bound, contour function, Dyck-word equivalence","state":"partial"},{"id":"Layer 3","remaining":"branching property and uniqueness (3.2), BGW-process bridge (3.3), first-passage word (3.4), Kemperman and Dwass formulas (3.5)","state":"partial"},{"id":"Layer 4","remaining":"4.2 identification with conditioned bgwLaw and support; critical tilt (4.3); n^(-3/2) asymptotics, fringe identity, occupation frequencies (4.5-4.7)","state":"partial"},{"id":"Layer 5","remaining":"kestenLaw (5.1), the grafting criterion of 5.2, Kesten's theorem (5.3), size-conditioned local limit (5.4), the ratio limit (5.5)","state":"partial"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorics of plane trees is nearly complete, short of the finer contour statements and some topology. The BGW law exists with its cylinder formula, but the branching property and the rest of Layer 3 have not begun. Layers 4 and 5 are partial: they have size-conditioned and tilted laws, the truncation criterion and the spine step of Kesten's tree, but none of their limit theorems.

### Named results

- **The cylinder formula for the BGW tree**: the truncation of the tree at height h is a given finite tree t with probability ∏ ν{k_u(t)}, over the vertices of t of depth less than h ([`bgwLaw_truncate`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw_truncate)).
- **The cycle lemma**: if the letters of a word add up to its length minus r, exactly r of its rotations, counted by index, are depth-first codes of forests of r trees ([`card_filter_isForestCode_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#List.card_filter_isForestCode_rotate)).
- **Le Gall's height formula**: the depth of the n-th vertex is the number of earlier indices at which the Łukasiewicz path reaches its minimum up to n, for trees and for forests ([`heights_getD_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/HeightFunction.html#TauCeti.PlaneTree.heights_getD_eq)).
- **The enumeration of plane forests**: n times the number of forests of r trees with n vertices is r·C(2n − r − 1, n − 1), which gives the Catalan count of trees when r = 1 ([`mul_card_planeForest_size`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Enumeration.html#TauCeti.PlaneForest.mul_card_planeForest_size)).
- **Convergence in distribution through truncations**: probability measures on locally finite trees converge in distribution exactly when every truncation probability converges ([`tendsto_integral_iff_truncate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/WeakConvergence.html#TauCeti.tendsto_integral_iff_truncate)).

### Notable definitions and infrastructure

- **The BGW law** ([`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw)) is the image of an independent offspring field under the measurable map `prune`. Its truncation cylinders form a countable clopen base, which the uniqueness argument of 3.2 needs.
- **Size-conditioned laws** ([`sizeConditionedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ConditionedTree.html#MeasureTheory.Measure.sizeConditionedLaw)) are the simply generated laws of the weights ν{k}. Every tilted law conditions to the simply generated trees of its weights ([`sizeConditionedLaw_tiltedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ConditionedTree.html#TauCeti.Probability.sizeConditionedLaw_tiltedLaw)), and geometric offspring conditions to uniform trees.
- **The spine step law of Kesten's tree** ([`spineStepLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SpineStep.html#MeasureTheory.Measure.spineStepLaw)): the number of children is size-biased and the position of the next spine vertex is uniform.

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.3 are done (the Kruskal bridge of 1.2 looks unnecessary, since the tree type is shared). 1.4 lacks the ultrametric, the continuity of the root degree, truncations, generation sizes and `child`, the measurability of the vertex count, and the density of the finite trees.
- **Layer 2** is partial. 2.1, 2.2 (now including the [height-function coding of forests](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/HeightFunction.html#List.isForestHeights_iff_existsUnique)), 2.4, 2.5 and 2.6 (now including the forest counts and the [count by type](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Enumeration.html#Finsupp.mul_card_planeForest_count_degrees)) are done. 2.3 has the contour's basic shape and its reversal under mirroring, but not the address-valued walk, the common-ancestor minimum, the contour–height deviation bound, the contour function and the equivalence with Dyck words.
- **Layer 3** is partial. 3.1 is done, and 3.4 has the probability of a finite tree ([`bgwLaw_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw_singleton)) but not the first-passage word. The branching property and uniqueness (3.2), the bridge with the generation-size process (3.3) and Kemperman's and Dwass's formulas (3.5) are missing.
- **Layer 4** is partial. 4.1 and 4.4 are done. 4.2 has the size-conditioned law and the offspring span, but not the identification with the conditioned BGW law, the support statement n ≡ 1 (mod d) or the Vervaat representation. 4.3 lacks the critical tilt. Nothing of 4.5–4.7 has landed.
- **Layer 5** is partial: it has the spine step law of 5.1, the truncation criterion of 5.2 and the survival ratio used in 5.3. Kesten's tree, the Abraham–Delmas grafting criterion and the theorems of 5.3–5.5 are missing.

## The frontier

- **The branching property and uniqueness (3.2)**: define `IsBGW` and prove that it characterises `bgwLaw ν`, in the root form and the generation form. 3.3, 3.5 and Kesten's tree wait on it.
- **Size conditioning (4.2)**: identify the size-conditioned law with the BGW law conditioned on {vertexCount = n}, which the finite-tree formula of 3.4 now makes possible. Then prove the support statement n ≡ 1 (mod d) with the new [offspring span](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Kernel.html#MeasureTheory.Measure.offspringSpan). Its route goes through Kemperman's formula (3.5).
- **Kesten's tree (5.1)**: build `kestenLaw` from the spine steps and the offspring field, and prove its size-biasing formula. The spine step law, the survival ratio and the BGW law it is built from are ready.
- **The rest of the contour (2.3)**: the address-valued walk with first visits at 2i − H_i, the common-ancestor minimum, the contour function and the bijection with Dyck words.
- **The critical tilt (4.3)**: prove that, under Janson's hypotheses, a unique τ with Ψ(τ) = 1 exists.
