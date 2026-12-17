<!--tauceti-status:v1 {"roadmap":"NonintersectingPathsAndLGV","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the positivity criterion det_choose_pos_iff for binomial minors (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"latticePathCount and the flagged skew tableau determinant card_flaggedSkewTableaux (4.1)","state":"untouched"}],"readme_sha":"9c7f7dc3b3dbd652562135b424f05b8225cbaa6913e658ecb57b23dc549c0c1b","roadmap":"NonintersectingPathsAndLGV","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: NonintersectingPathsAndLGV

This file documents the status of the NonintersectingPathsAndLGV roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lindström–Gessel–Viennot lemma is proved, and so is the whole Catalan layer. The binomial layer is done except for the positivity criterion for binomial minors. The flagged skew tableau determinant of Layer 4 has not begun.

### Named results

- **The Lindström–Gessel–Viennot lemma** — when there are only finitely many paths from each source to each sink, the determinant of the path matrix is the signed sum, over permutations, of the total weight of the vertex-disjoint families of each type ([`TauCeti.Quiver.det_pathMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/LindstromGesselViennot.html#TauCeti.Quiver.det_pathMatrix)). Its [identity-type corollary](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/LindstromGesselViennot.html#TauCeti.Quiver.det_pathMatrix_eq_disjointWeight) is the form used in applications.
- **Total nonnegativity of the Pascal matrix** — every minor of `(C(i, j))` with strictly increasing rows and columns is nonnegative, because it counts nonintersecting lattice paths ([`TauCeti.isTotallyNonneg_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/Binomial.html#TauCeti.isTotallyNonneg_choose), via [`TauCeti.det_choose_eq_disjointWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/Binomial.html#TauCeti.det_choose_eq_disjointWeight)).
- **The Gessel–Viennot Catalan determinant** — `det (C_{αᵢ+j})` equals the Vandermonde product in the `αᵢ` times an explicit ratio of factorials, over a field of characteristic zero ([`TauCeti.det_catalan_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Determinant.html#TauCeti.det_catalan_add)).
- **The Catalan Hankel determinants** — `det (C_{i+j})` and `det (C_{i+j+1})` are `1` and `det (C_{i+j+2})` is `n + 1`, over every commutative ring ([`TauCeti.hankelDet_catalan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Hankel.html#TauCeti.hankelDet_catalan), [`TauCeti.hankelDet_catalan_add_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Hankel.html#TauCeti.hankelDet_catalan_add_two)). A closed product for an arbitrary shift `β` is [`TauCeti.hankelDet_catalan_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Hankel.html#TauCeti.hankelDet_catalan_add).
- **Krattenthaler's determinant lemma** — the determinant of the matrix whose entries are products of linear factors `x i + a m` and `x i + b k` is a Vandermonde product times `∏ (a m − b k)` ([`Matrix.det_prod_add_mul_prod_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/LinearFactors.html#Matrix.det_prod_add_mul_prod_add)). It is the step that Krattenthaler's Catalan paper quotes without proof.

### Notable definitions and infrastructure

- **Path matrix and vertex-disjoint weight** — [`TauCeti.Quiver.pathMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/Basic.html#TauCeti.Quiver.pathMatrix) and [`TauCeti.Quiver.disjointWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/Basic.html#TauCeti.Quiver.disjointWeight) are the two sides of the lemma. They come with the expected behaviour for repeated sources or sinks and for the empty family.
- **The lattice quiver** — [`TauCeti.LatticeQuiver`](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/Quiver.html#TauCeti.LatticeQuiver) makes the integer plane a quiver of east and north steps. In it, paths are [counted by binomial coefficients](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/Quiver.html#TauCeti.LatticeQuiver.card_path) and [crossing paths share a vertex](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/Quiver.html#TauCeti.LatticeQuiver.exists_mem_vertices_of_crossing). This is the crossing step that Layers 2 and 4 rely on, and it applies the lemma directly to lattice paths.
- **Simple paths in a finite path space** — [`Quiver.Path.vertices_nodup_of_finite`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/FinitePaths.html#Quiver.Path.vertices_nodup_of_finite) is what lets the lemma assume finiteness of path sets rather than acyclicity.

### Roadmap coverage

Layer 1 (1.1 and 1.2) is done. Layer 3 is done: the Catalan determinant 3.1 and all three Hankel evaluations of 3.2, stated for Tau Ceti's `hankelDet`. Layer 2 is partial. The crossing step and the total nonnegativity of 2.1 are proved, but the positivity criterion `det_choose_pos_iff` of 2.2 is not in the tree. Layer 4 is untouched: there is no `latticePathCount` and no flagged skew tableau count `card_flaggedSkewTableaux`.

## The frontier

- **When a binomial determinant is positive (2.2)**: prove that for strictly increasing rows and columns the minor is positive exactly when `bᵢ ≤ aᵢ` for every `i`. `det_choose_eq_disjointWeight` already identifies the minor with the number of vertex-disjoint families. What remains is the explicit hook family for one direction and the absence of any path for the other.
- **Flagged skew tableaux (4.1)**: define `latticePathCount` and prove `card_flaggedSkewTableaux`. This needs the bijection from tableau rows to lattice paths in the lattice quiver, and the level-range inequalities of the README's route that feed the crossing step. The lemma, the crossing step and the skew tableau carrier are all in place.
