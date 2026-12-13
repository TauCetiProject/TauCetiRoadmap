<!--tauceti-status:v1 {"roadmap":"EquiangularLinesAndTwoGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"IsTwoGraph, oddTriples, the bijection with switching classes, and regular two-graphs via S² and two Seidel eigenvalues","state":"untouched"},{"id":"Layer 3","remaining":"3.2: equiangular vectors in ℝ^(n − m) from a positive semidefinite shift S − θ I of a Seidel matrix","state":"partial"},{"id":"Layer 4","remaining":"the real and complex absolute bounds and the relative bound via rank-one projections","state":"untouched"},{"id":"Layer 5","remaining":"equality in the relative and absolute bounds, and Neumann's theorem","state":"untouched"}],"readme_sha":"552f5f848a8eab5b8b78c46ae8a2760c4d63a3a27823183311a68bb308ea953b","roadmap":"EquiangularLinesAndTwoGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: EquiangularLinesAndTwoGraphs

This file documents the status of the EquiangularLinesAndTwoGraphs roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, covering Seidel matrices and switching, is done. Layer 3 has its forward direction, from lines to Seidel matrices, but not the converse. Two-graphs, the absolute and relative bounds, and the equality and integrality results of Layer 5, including Neumann's theorem, have not been started.

### Named results

- **The Gram matrix of an equiangular system** — for unit vectors in a real inner product space with all mutual inner products `±α`, the Gram matrix is `I + α S` for the Seidel matrix `S` of the sign graph ([`IsEquiangular.gram_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.IsEquiangular.gram_eq)).
- **The Seidel eigenvalue lower bound** — with a positive angle, `S + α⁻¹ I` is positive semidefinite, so every Seidel eigenvalue is at least `−1/α` ([`IsEquiangular.posSemidef_seidelMatrix_add_inv_smul_one`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.IsEquiangular.posSemidef_seidelMatrix_add_inv_smul_one)).
- **The multiplicity of the least eigenvalue** — with a nonzero angle, `−1/α` has multiplicity `n − r`, where `r` is the dimension of the span of the `n` vectors; no finite-dimensionality is assumed ([`IsEquiangular.finrank_eigenspace_seidelMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.IsEquiangular.finrank_eigenspace_seidelMatrix)).
- **Switching invariance of the Seidel spectrum** — switching a graph conjugates its Seidel matrix by a `±1` diagonal matrix ([`seidelMatrix_switch`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.seidelMatrix_switch)), so switching equivalent graphs share a characteristic polynomial ([`charpoly_seidelMatrix_switch`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.charpoly_seidelMatrix_switch)).
- **Seidel eigenvalues of a regular graph** — an adjacency eigenvector with eigenvalue `θ` whose coordinates sum to zero is a Seidel eigenvector with eigenvalue `−1 − 2θ` ([`seidelMatrix_mulVec_eq_smul_of_adjMatrix_mulVec_eq_smul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.seidelMatrix_mulVec_eq_smul_of_adjMatrix_mulVec_eq_smul)). For a `k`-regular graph, the Seidel matrix [scales the constant vector by `n − 1 − 2k`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.IsRegularOfDegree.seidelMatrix_mulVec_const).

### Notable definitions and infrastructure

- **The Seidel matrix and switching.** The [Seidel matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.seidelMatrix) is defined over any ring and identified with `J − I − 2A`. [Switching](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix.html#SimpleGraph.switch) comes with its group-like laws: switching twice by the same set undoes it, and switching by `U` then `W` is switching by `U ∆ W`. Together they provide what Layer 2's bijection between switching classes and two-graphs will use.
- **Equiangular families and the sign graph.** The predicate [`IsEquiangular`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.IsEquiangular) works over `ℝ` or `ℂ`, as the complex absolute bound will need. The [sign graph](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.signGraph) is switched when some of the vectors are negated, which makes the Seidel spectrum an invariant of the lines.
- **Rank of a Gram matrix.** The [rank of a Gram matrix](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Rank.html#Matrix.rank_gram) is the dimension of the span of the vectors, and its kernel is the space of linear relations among them. This is what Layer 5's equality arguments will reuse.

### Roadmap coverage

Layer 1 is done: the basic theory of 1.1, including complements, the edgeless and complete graphs, and the regular-graph eigenvalue relations, and the switching theorem of 1.2 with its characteristic-polynomial corollary. Layer 3 is partial. Every part of 3.1 is proved, as three separate theorems rather than the single `gram_eq_and_finrank_eigenspace` the README names. The converse 3.2, which builds lines in `ℝ^(n − m)` from a positive semidefinite shift of a Seidel matrix, is absent. Layers 2, 4 and 5 are untouched.

## The frontier

- **The converse construction (3.2)** — from a graph whose Seidel matrix `S` has `S − θ I` positive semidefinite with `θ < 0`, build `n` equiangular unit vectors spanning `ℝ^(n − m)` with sign graph `G`. This uses only Mathlib's spectral theorem on top of Layer 1.
- **Two-graphs and switching classes (2.1–2.2)** — define `IsTwoGraph` and `oddTriples`, show that the odd triples form a two-graph, and prove the bijection with switching classes. The switching algebra this needs is already in place.
- **Regular two-graphs (2.3–2.4)** — characterise regularity by `S² = (n − 1) I + (n − 2 − 2a) S`, and then by the Seidel matrix having at most two eigenvalues.
- **The absolute and relative bounds (4.1–4.3)** — `n ≤ d(d + 1)/2` over `ℝ`, `n ≤ d²` over `ℂ`, and the relative bound, all through rank-one projections onto the lines. None of this depends on the layers already built.
- **Neumann's theorem (5.3)** — `1/α` is an odd integer when `n > 2d`. It needs only 3.1, which is done, plus the minimal-polynomial argument on the integer characteristic polynomial. It is therefore reachable before Layer 4.
