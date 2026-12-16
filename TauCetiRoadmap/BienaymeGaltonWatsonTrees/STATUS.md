<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"in 1.4: the ultrametric, continuity of rootDegree, generationSize and child, measurability of vertexCount, density of finite trees","state":"partial"},{"id":"Layer 2","remaining":"height-sequence characterisation (2.2); contour addresses, common ancestor, contour function, Dyck words (2.3); forest counts (2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"size-conditioned laws (4.2), the critical tilt (4.3), geometric offspring, n^(-3/2) asymptotics, fringe identity, occupation frequencies (4.4-4.7)","state":"partial"},{"id":"Layer 5","remaining":"kestenLaw (5.1), the grafting criterion of 5.2, Kesten's theorem (5.3), size-conditioned local limit (5.4), the ratio limit (5.5)","state":"partial"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorics of plane trees is well advanced. Layer 1 lacks only some topological facts, and Layer 2 has the Łukasiewicz coding, the cycle lemma, the Vervaat transform, Le Gall's height formula, the basic contour and the Catalan count of trees. The BGW law itself (Layer 3) has not begun, and it blocks most of Layers 4 and 5, which have only pieces that do not need it: simply generated laws, the tilted law, the truncation criterion, the survival ratio and the spine step law.

### Named results

- **The cycle lemma**: if the letters of a word add up to its length minus r, exactly r of its rotations, counted by index, are depth-first codes of forests of r trees ([`card_filter_isForestCode_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#List.card_filter_isForestCode_rotate)).
- **The discrete Vervaat transform**: when the letters add up to the length minus one, the only rotation that codes a tree is the one at the first minimum of the path ([`isForestCode_one_rotate_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Vervaat.html#List.isForestCode_one_rotate_iff)).
- **Le Gall's height formula**: the depth of the n-th vertex is the number of earlier indices at which the Łukasiewicz path reaches its minimum up to n, for trees and for forests ([`heights_getD_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/HeightFunction.html#TauCeti.PlaneTree.heights_getD_eq)).
- **The Catalan count of plane trees**: there are catalan(n − 1) plane trees with n vertices ([`card_planeTree_size`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Enumeration.html#TauCeti.PlaneTree.card_planeTree_size)).
- **Convergence in distribution through truncations**: probability measures on locally finite trees converge in distribution exactly when every truncation probability converges ([`tendsto_integral_iff_truncate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/WeakConvergence.html#TauCeti.tendsto_integral_iff_truncate)).

### Notable definitions and infrastructure

- **Locally finite trees and their truncations** ([`truncate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/LocallyFinite.html#TauCeti.LocallyFiniteTree.truncate)): the space is [Polish](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.polishSpace), and the truncation cylinders are a countable clopen base and a π-system. That is what the construction and uniqueness of the BGW law need.
- **Simply generated laws** ([`simplyGeneratedLaw`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/SimplyGenerated.html#TauCeti.PlaneTree.simplyGeneratedLaw)): they are invariant under tilting and mirroring, and Janson's word identity ([`mul_partitionFunction_eq_tsum_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Weight.html#TauCeti.PlaneTree.mul_partitionFunction_eq_tsum_prod)) links their partition functions to the Vervaat transform.
- **The spine step law of Kesten's tree** ([`spineStepLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SpineStep.html#MeasureTheory.Measure.spineStepLaw)): the number of children is size-biased and the position of the next spine vertex is uniform.

### Roadmap coverage

- **Layer 1** is partial. 1.1 and 1.3 are done, and so is the `OrderedTree` bridge of 1.2. The Kruskal bridge looks unnecessary, since the tree type is shared. The remaining part of 1.4 is the ultrametric, the continuity of the root degree, of generation sizes and of `child`, the measurability of the vertex count, and the density of the finite trees.
- **Layer 2** is partial. 2.1, 2.4 and 2.5 are done. 2.2 lacks only the characterisation of height sequences. 2.3 has the contour, its unit steps, its maximum and its reversal under mirroring, but not the address-valued walk, the common-ancestor minimum, the contour function or the Dyck-word equivalence. 2.6 has the count of trees but not the counts of forests.
- **Layer 3** is untouched: there is no `bgwLaw`.
- **Layer 4** is partial. 4.1 is done, and the tilted law of 4.3 is defined. The rest of 4.3 (the critical tilt and the size-conditioned identification), all of 4.2, and 4.4–4.7 have not begun.
- **Layer 5** is partial. It has the spine step law of 5.1, the truncation criterion of 5.2 and the survival ratio used in 5.3. Kesten's tree, the Abraham–Delmas grafting criterion, and the theorems of 5.3–5.5 are missing.

## The frontier

- **The BGW law (3.1)**: define `bgwLaw ν` as the image of the independent offspring field under `prune`, prove that `prune` is measurable, and prove the cylinder formula for truncations. This is the bottleneck: 3.2–3.5, 4.2 and Kesten's tree wait on it.
- **Forest enumeration (2.6)**: n times the number of forests of r trees with n vertices equals r·C(2n − r − 1, n − 1), by double counting through the cycle lemma. The [stars-and-bars count](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/StarsAndBars.html#List.card_length_sum_eq_choose) it needs is in place.
- **Height sequences and the rest of the contour (2.2, 2.3)**: the characterisation of height sequences, the address-valued walk with first visits at 2i − H_i, the common-ancestor minimum, the contour function and the equivalence with Dyck words. A padded forest contour elsewhere in the library already proves analogues of the first-visit identity and the deviation bound ([`abs_forestContour_sub_forestHeight_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForestContour.html#TauCeti.abs_forestContour_sub_forestHeight_le)).
- **The critical tilt (4.3)**: prove that a unique τ with Ψ(τ) = 1 exists under Janson's hypotheses. The existence does not need Layer 3, but the identification with size-conditioned trees needs 4.2.
- **Kesten's tree (5.1)**: build `kestenLaw` from the spine steps and the offspring field, and prove its size-biasing formula. The spine step law and the survival ratio are ready; the construction needs 3.1.
