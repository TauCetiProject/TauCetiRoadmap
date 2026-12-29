<!--tauceti-status:v1 {"roadmap":"PlaneTreesAndDissections","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.2: the series u_S by vertices and leaves, v_S by leaves, and mul_card_sTrees; §3.3 restated for sTrees {k}","state":"partial"},{"id":"Layer 4","remaining":"§4.1 binary trees to plane {2}-trees; §4.2 S-dissections with multiplicities and their tree bijection; §4.3 triangulations ↔ binary trees","state":"partial"}],"readme_sha":"76b16343d8278981e6930b5aa3f0de5a7e906e578c6d93e1e8a4ba15964e83a3","roadmap":"PlaneTreesAndDissections","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: PlaneTreesAndDissections

This file documents the status of the PlaneTreesAndDissections roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the words of plane trees decode uniquely and circularly, and plane S-trees are encoded by words, paths and bracketings. Layer 3 has its vertex-count theory but not yet the count by leaves. Layer 4 has the small Schröder count of all dissections and the basic geometry of regions. It does not yet have the bijection between dissections and trees, or the bridge to binary trees.

### Named results

- **The small Schröder count of dissections.** For N ≥ 3, the convex N-gon has s_(N−1) = 1, 3, 11, 45, … sets of pairwise noncrossing diagonals: [`card_dissections`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Count.html#TauCeti.card_dissections). It was proved before the dissection-tree bijection of §4.2, which the README's route goes through.
- **Unique circular factorization of tree words.** The tree words freely generate the forest words, and a rotation of a product of tree words that is again such a product starts at a factor boundary. So the tree words are very pure, over the natural numbers and over every finite alphabet: [`isVeryPure_treeWords`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/TreeWord.html#TauCeti.isVeryPure_treeWords), [`isVeryPure_comap_val_treeWords`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/TreeWord.html#TauCeti.isVeryPure_comap_val_treeWords).
- **The rotation criterion.** A nonempty word of natural numbers has a rotation that is the word of a plane forest exactly when its height ∑ (a − 1) is negative: [`exists_rotate_mem_kstar_treeWords_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/TreeWord.html#TauCeti.exists_rotate_mem_kstar_treeWords_iff).
- **The encodings of plane S-trees.** The plane S-trees with n vertices and m leaves correspond bijectively to their depth-first words, to step sequences, to lattice paths below the diagonal and to S-bracketings: [`bijOn_degrees_sTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Basic.html#TauCeti.PlaneTree.bijOn_degrees_sTrees), [`bijOn_treeCodeToDiagPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Path.html#TauCeti.PlaneTree.bijOn_treeCodeToDiagPath), [`bijOn_bracketing_sTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/STree/Bracketing.html#TauCeti.PlaneTree.bijOn_bracketing_sTrees).
- **The Lagrange count for prescribed outdegrees.** n times the number of plane forests of k trees with n vertices and all outdegrees in D is k times the number of words of length n over D whose sum plus k is n: [`mul_card_degreeForests`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/DegreeSeries.html#TauCeti.mul_card_degreeForests).

### Notable definitions and infrastructure

- **Very pure sets of words.** [`Language.IsVeryPure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/VeryPure.html#Language.IsVeryPure) is a set that freely generates its products and has unique circular factorization. It is stated for an arbitrary alphabet and is stable under preimages along maps of alphabets. This is the hypothesis under which TransferMatrixMethod counts rotations.
- **The vertex series of trees with prescribed outdegrees.** [`degreeTreeSeries`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/DegreeSeries.html#TauCeti.degreeTreeSeries) is identified with the Lagrange solution of f = x φ_D(f) and characterised as the unique such series without constant term. Its powers count forests.
- **Regions of a dissection.** [`regionVertices`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Basic.html#TauCeti.Polygon.regionVertices) gives the region below a chord. It comes with the side count N + 2|D| and with the [second vertex of a region](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Basic.html#TauCeti.Polygon.exists_mem_regionVertices_left), which is the recursion step that §4.2's tree construction needs.

### Roadmap coverage

Layers 1 and 2 are done, every target of §§1.1–1.3 and 2.1–2.3 included. Layer 3 is partial. §3.1 is done. §3.2 (the series u_S by vertices and leaves, v_S by leaves, and `mul_card_sTrees`) has nothing in the tree. §3.3 holds in substance through [`card_planeTree_count_degrees_eq_fussCatalan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/FussCatalan.html#TauCeti.PlaneTree.card_planeTree_count_degrees_eq_fussCatalan), the Fuss–Catalan count of s-ary plane trees from a neighbouring development, but not in the `sTrees {k}` form the roadmap names. Layer 4 is partial. §4.4 is done. The first half of §4.3 is done as [the characterisation of triangulations as dissections into triangles](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Dissection/Basic.html#TauCeti.Polygon.isTriangulation_iff_card_regionVertices), without the S-dissection packaging. The side count of §4.2 is in place. §4.1, the dissection-tree bijection of §4.2 and the triangulation–binary-tree correspondence of §4.3 are not begun.

## The frontier

- **The tree of a dissection (§4.2).** Define S-dissections with multiplicities μ for two-sided regions and their region count. Then prove that the dissection tree is a bijection onto plane S-trees with N − 1 leaves and r internal vertices. The region API and side count are ready for it.
- **Binary trees as plane {2}-trees (§4.1).** The map from Mathlib's `BinaryTree Unit` to plane trees, and its bijection onto `sTrees {2} (2n + 1) (n + 1)`, are not present. Nothing blocks it: the route is an induction on the tree.
- **Triangulations and binary trees (§4.3).** Triangulations of the (n + 2)-gon correspond to binary trees with n internal nodes. This needs §4.1 and the S = {2} case of §4.2.
- **Counting by leaves (§3.2).** The bivariate series u_S = t x + x P_S(u_S), the leaf series v_S for S ⊆ {2, 3, …}, and the count `mul_card_sTrees` are all open. §4.4 no longer depends on them, since the dissection count was proved without them.
- **One outdegree in `sTrees` form (§3.3).** What remains is to restate the existing Fuss–Catalan count of s-ary trees, and its vertex and leaf relations, as `card_sTrees_singleton` and `exists_of_sTrees_singleton_nonempty`. Very little new mathematics is needed.
