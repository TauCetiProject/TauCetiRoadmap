<!--tauceti-status:v1 {"roadmap":"EquiangularLinesAndTwoGraphs","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"552f5f848a8eab5b8b78c46ae8a2760c4d63a3a27823183311a68bb308ea953b","roadmap":"EquiangularLinesAndTwoGraphs","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: EquiangularLinesAndTwoGraphs

This file documents the status of the EquiangularLinesAndTwoGraphs roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done: Seidel matrices and switching, two-graphs, the dictionary between equiangular lines and Seidel matrices, the absolute and relative bounds, and the equality and integrality theorems, Neumann's theorem among them. The only departure from the README is one of form. Equality in the relative bound, like 3.1, is proved as separate theorems rather than as one bundled statement.

### Named results

- **The absolute bound** — an equiangular family of unit vectors with angle `α < 1` in a real space of dimension `d` has [at most `d(d + 1)/2` members](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/AbsoluteBound.html#TauCeti.two_mul_card_le_of_isEquiangular), and [at most `d²`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/AbsoluteBound.html#TauCeti.card_le_sq_of_isEquiangular) in a complex space.
- **Equality in the absolute bound** — at `d(d + 1)/2` members with `d ≥ 2`, [`(d + 2)α² = 1`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/AbsoluteBound.html#TauCeti.IsEquiangular.add_two_mul_sq_eq_one). For `d ≥ 4`, [`d + 2` is the square of an odd integer](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Neumann.html#TauCeti.IsEquiangular.exists_odd_sq_eq_finrank_add_two).
- **The relative bound** — `n` unit vectors in dimension `d` whose inner products have absolute value at most `α`, with `dα² < 1`, number [at most `d(1 − α²)/(1 − dα²)`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/RelativeBound.html#TauCeti.card_le_relativeBound). The bound holds over `ℝ` and `ℂ`.
- **Equality in the relative bound** — for an equiangular family attaining it, the Seidel matrix satisfies [`(S − ρI)(S + α⁻¹I) = 0`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/RelativeBound.html#TauCeti.IsEquiangular.seidelMatrix_sub_smul_one_mul_eq_zero_of_card_mul_eq), with multiplicities `d` and `n − d`. When `d + 1 < n` and `n ≠ 2d`, [both eigenvalues are odd integers](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/RelativeBound.html#TauCeti.IsEquiangular.exists_odd_intCast_eq_of_card_mul_eq). The converse also holds: [two Seidel eigenvalues give equality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Basic.html#TauCeti.IsEquiangular.card_mul_eq_of_ncard_eigenvalues_seidelMatrix_eq_two).
- **Neumann's theorem** — if more than `2d` equiangular unit vectors lie in a real space of dimension `d`, then [`1/α` is an odd integer](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Neumann.html#TauCeti.IsEquiangular.exists_odd_mul_eq_one).

### Notable definitions and infrastructure

- **Equiangular families and the sign graph.** [`IsEquiangular`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Basic.html#TauCeti.IsEquiangular) works over `ℝ` or `ℂ`. The Gram matrix of a real family is [`I + α S`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Basic.html#TauCeti.IsEquiangular.gram_eq) for the Seidel matrix of the [sign graph](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Basic.html#TauCeti.signGraph). Negating vectors switches that graph, so the Seidel spectrum belongs to the lines.
- **The frame operator and tight frames.** The [frame operator](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Frame/Basic.html#TauCeti.frameOperator) `∑ ⟪vᵢ, ·⟫ vᵢ` [is a multiple of the identity exactly when the trace inequality `(∑ ‖xᵢ‖²)² ≤ d ∑ |⟪xᵢ, xⱼ⟫|²` is an equality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Frame/Tight.html#TauCeti.exists_frameOperator_eq_smul_id_iff). This turns equality in the relative bound into a statement about the Gram matrix.
- **Integral Seidel eigenvalues.** A rational Seidel eigenvalue of multiplicity at least two [is an odd integer](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/Integrality.html#SimpleGraph.exists_odd_intCast_eq_of_one_lt_finrank_eigenspace_seidelMatrix). With [rationality of eigenvalues whose eigenspace exceeds half the matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/IntegralEigenvalue.html#Matrix.mem_range_algebraMap_of_card_lt_two_mul_finrank_eigenspace), this lemma does the integrality step in both Neumann's theorem and 5.1.

### Roadmap coverage

All five layers are done.

- **Layer 1** has the Seidel matrix, switching and the [switching invariance of the characteristic polynomial](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/Basic.html#SimpleGraph.charpoly_seidelMatrix_switch).
- **Layer 2** has the [bijection between two-graphs and switching classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/Switching.html#SimpleGraph.oddTripleSet_eq_oddTripleSet_iff). It also has [regular two-graphs as exactly those with two Seidel eigenvalues](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/TwoGraph.html#SimpleGraph.exists_isRegularTwoGraph_oddTripleSet_iff).
- **Layer 3** has both directions of the dictionary. The converse direction is [the construction of lines from a positive semidefinite shift of a Seidel matrix](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/OfSeidelMatrix.html#SimpleGraph.exists_equiangular_of_posSemidef).
- **Layer 4** has 4.1, 4.2 and 4.3 under the README's names.
- **Layer 5** has 5.2 under the README's name, and 5.3. 5.1 is split into the annihilating polynomial, two multiplicity theorems and integrality. A search of the tree finds no bundled theorem under the README's name, `seidelMatrix_of_card_eq_relativeBound`.

The routes differ from the README's in two places. The absolute bounds go through the linear independence of the matrix of squared inner products. 5.2 replaces the spanning step for rank-one projections with a matrix-side lemma: at equality, [the squared norm is a combination of the `⟪xᵢ, ·⟫²`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/NormInnerSq.html#TauCeti.exists_sum_mul_inner_sq_eq_norm_sq_of_linearIndependent_norm_inner_sq).

## The frontier

- **A bundled form of 5.1** — every part of the README's `seidelMatrix_of_card_eq_relativeBound` is proved, but as four theorems. A wrapper under the README's name, combining them, would be bookkeeping, not new mathematics. The same goes for the bundled 3.1.
- **Beyond the roadmap's scope** — the README explicitly excludes several neighbouring topics. They include the descendants of a two-graph and their strong regularity, the classification of two-graphs with least Seidel eigenvalue at least `−3`, and constructions and asymptotics of large equiangular systems. A new roadmap would have to take these up. Nothing in this one remains open.
