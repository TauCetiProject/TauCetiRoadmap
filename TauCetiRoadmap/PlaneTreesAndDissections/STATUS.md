<!--tauceti-status:v1 {"roadmap":"PlaneTreesAndDissections","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.2: the leaf series v_S for S ⊆ {2,3,…}; §3.3 restated for sTrees {k} (only k = 2 exists)","state":"partial"},{"id":"Layer 4","remaining":"§4.2 S-dissections with multiplicities and their tree bijection; §4.3 triangulations ↔ binary trees","state":"partial"}],"readme_sha":"342e796ad38841fbc64a6bb43657f599fca620bcbbf618a5bb94dcac80779c6d","roadmap":"PlaneTreesAndDissections","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: PlaneTreesAndDissections

This file documents the status of the PlaneTreesAndDissections roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. The words of plane trees decode uniquely and circularly, and plane S-trees are encoded by words, paths and bracketings. Layer 3 now counts trees by vertices and by leaves together, but it lacks the series by leaves alone and the `sTrees {k}` form of the one-outdegree count. Layer 4 has the small Schröder count of all dissections and the bridge to binary trees. It does not yet have the bijection between dissections and trees, or the one between triangulations and binary trees.

### Named results

- **The small Schröder count of dissections** — for N ≥ 3, the convex N-gon has s_(N−1) = 1, 3, 11, 45, … sets of pairwise noncrossing diagonals: [`card_dissections`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Count.html#TauCeti.card_dissections). It was proved without the dissection-tree bijection of §4.2, which the README's route goes through.
- **Unique circular factorization of tree words** — the tree words freely generate the forest words, and a rotation of a product of tree words that is again such a product starts at a factor boundary. So the tree words are very pure: [`isVeryPure_treeWords`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/TreeWord.html#TauCeti.isVeryPure_treeWords).
- **The encodings of plane S-trees** — the plane S-trees with n vertices and m leaves correspond bijectively to their words, to step sequences, to lattice paths below the diagonal and to S-bracketings: [`bijOn_degrees_sTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Basic.html#TauCeti.PlaneTree.bijOn_degrees_sTrees), [`bijOn_treeCodeToDiagPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Path.html#TauCeti.PlaneTree.bijOn_treeCodeToDiagPath), [`bijOn_bracketing_sTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Bracketing.html#TauCeti.PlaneTree.bijOn_bracketing_sTrees).
- **The Lagrange count by vertices and leaves** — n times the number of plane S-trees with n vertices and m leaves is the number of words of length n with sum n − 1, exactly m zeros and every other letter in S: [`mul_card_sTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Series.html#TauCeti.PlaneTree.mul_card_sTrees). It sits beside the vertex-only count for prescribed outdegrees, [`mul_card_degreeForests`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/DegreeSeries.html#TauCeti.mul_card_degreeForests).
- **Binary trees as plane {2}-trees** — sending each empty subtree to a leaf is a bijection from binary trees with n internal nodes onto plane {2}-trees with 2n + 1 vertices and n + 1 leaves: [`BinaryTree.bijOn_toPlaneTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Binary.html#BinaryTree.bijOn_toPlaneTree).

### Notable definitions and infrastructure

- **The bivariate series of plane S-trees.** [`sTreeSeries`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Series.html#TauCeti.PlaneTree.sTreeSeries) marks vertices with x and leaves with t. It is identified with [the Lagrange solution for t + P_S](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Series.html#TauCeti.PlaneTree.sTreeSeries_eq_lagrangeSolution), which is the input FormalLagrangeInversion needs for the counts.
- **Very pure sets of words.** [`Language.IsVeryPure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/VeryPure.html#Language.IsVeryPure) is a set that freely generates its products and has unique circular factorization, over an arbitrary alphabet. It is the hypothesis under which TransferMatrixMethod counts rotations.
- **Regions of a dissection.** [`regionVertices`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Basic.html#TauCeti.Polygon.regionVertices) gives the region below a chord. It comes with the side count N + 2|D| and with the recursion step that §4.2's tree construction needs.

### Roadmap coverage

Layers 1 and 2 are done, with every target of §§1.1–1.3 and 2.1–2.3. Layer 3 is partial. §3.1 is done. In §3.2 the series u_S and its count are done, but the leaf series v_S for S ⊆ {2, 3, …} is not in the tree. §3.3 holds in substance through [the Fuss–Catalan count of s-ary plane trees](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/FussCatalan.html#TauCeti.PlaneTree.card_planeTree_count_degrees_eq_fussCatalan). In the `sTrees` form the roadmap names it exists only for k = 2, as [the Catalan count](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Binary.html#TauCeti.PlaneTree.ncard_sTrees_two). Layer 4 is partial. §§4.1 and 4.4 are done. The side count of §4.2 is in place, and so is the first half of §4.3, as [the characterisation of triangulations as dissections into triangles](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Basic.html#TauCeti.Polygon.isTriangulation_iff_card_regionVertices), though without the S-dissection packaging. S-dissections with multiplicities, the dissection-tree bijection and the triangulation–binary-tree correspondence are not begun.

## The frontier

- **The tree of a dissection (§4.2).** Define S-dissections with multiplicities μ for two-sided regions and their region count. Then prove that the dissection tree is a bijection onto plane S-trees with N − 1 leaves and r internal vertices. The region API and the side count are ready for it.
- **Triangulations and binary trees (§4.3).** The triangulations of the (n + 2)-gon should correspond to the binary trees with n internal nodes. The binary-tree half (§4.1) is now in place, so what remains depends only on the S = {2} case of §4.2.
- **Counting by leaves alone (§3.2).** What remains is the series v_S = t + P_S(v_S) for S ⊆ {2, 3, …}, with its uniqueness. §4.4 does not depend on it, since the dissection count was proved by another route.
- **One outdegree in `sTrees` form (§3.3).** Restate the existing Fuss–Catalan count of s-ary trees, with its vertex and leaf relations, as `card_sTrees_singleton` and `exists_of_sTrees_singleton_nonempty`. The k = 2 case already exists, and very little new mathematics is needed.
