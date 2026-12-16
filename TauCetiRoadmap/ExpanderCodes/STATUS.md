<!--tauceti-status:v1 {"roadmap":"ExpanderCodes","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 (σ₂ as the second adjacency eigenvalue of a simple bipartite graph) and 1.4 (σ₂ = D·λ for double covers of rotation maps)","state":"partial"},{"id":"Layer 2","remaining":"define tannerCode and prove the rate bound 2 k₀ n ≤ dim + D n","state":"untouched"},{"id":"Layer 3","remaining":"the distance bound 3.1 and the edge-set lemma 3.2; both can now use the mixing lemma","state":"untouched"},{"id":"Layer 4","remaining":"Tanner codes on the zig-zag family; needs 1.4, 2.2 and 3.1","state":"untouched"}],"readme_sha":"e5664059988f7d3790b1a90d48fb7a0e4e7a503a4970dee8728f317d43c83bb2","roadmap":"ExpanderCodes","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: ExpanderCodes

This file documents the status of the ExpanderCodes roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral foundation is in place: the second singular value of a regular bipartite multigraph and the bipartite expander mixing lemma. Layer 1 is partial because its two comparisons with other spectral parameters are missing. Nothing has landed yet for Tanner codes, the rate and distance bounds, the edge-set lemma or the zig-zag codes.

### Named results

- **The bipartite expander mixing lemma** — For a bijective port map with `D` ports, `n` left vertices and second singular value `σ₂`, the edge count between left vertices `S` and right vertices `T` satisfies `|e(S, T) − D |S| |T| / n| ≤ σ₂ √(|S| |T|)`. This is the input that both the distance bound and the edge-set lemma rely on ([`TauCeti.abs_card_edges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.abs_card_edges_sub_le)).
- **The top of the bipartite spectrum** — For a bijective port map with a nonempty left side, the largest singular value of the biadjacency matrix is the degree `D`, and the constant vectors attain it ([`TauCeti.singularValues_toEuclideanLin_biadjMatrix_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.singularValues_toEuclideanLin_biadjMatrix_zero)).
- **The finite Schur test** — A matrix stretches every Euclidean vector by at most the geometric mean of any bounds on its absolute row and column sums ([`Matrix.norm_toEuclideanLin_apply_le_sqrt_mul_of_row_col_sum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EntrywiseOpNorm.html#Matrix.norm_toEuclideanLin_apply_le_sqrt_mul_of_row_col_sum_le)).

### Notable definitions and infrastructure

- **The biadjacency matrix and the second singular value** ([`TauCeti.biadjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.biadjMatrix), [`TauCeti.secondSingularValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.secondSingularValue)) fix the roadmap's measure of expansion. Every later bound is stated in terms of them.
- **The bound off the constants** — The transposed biadjacency matrix stretches every vector of coordinate sum zero by at most `σ₂` ([`TauCeti.norm_toEuclideanLin_transpose_biadjMatrix_apply_le_secondSingularValue_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.norm_toEuclideanLin_transpose_biadjMatrix_apply_le_secondSingularValue_mul)). This is the analytic step of the mixing lemma.
- **The second singular value off a top singular vector** — For a general linear map, vectors orthogonal to a top singular vector are stretched by at most the second singular value ([`LinearMap.norm_apply_le_singularValues_one_mul_norm_of_inner_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularValues/Second.html#LinearMap.norm_apply_le_singularValues_one_mul_norm_of_inner_eq_zero)). This lemma does not depend on graphs.

### Roadmap coverage

Layer 1 is partial. Section 1.1 (the matrix, its row and column sums, the top singular value and the bound off the constants) and section 1.2 (the mixing lemma) are proved. Section 1.3 (σ₂ as the second adjacency eigenvalue of a simple bipartite graph) and section 1.4 (σ₂ = D λ for double covers of rotation maps) have not landed. Layers 2, 3 and 4 are untouched: no Tanner code, rate bound, distance bound, edge-set lemma or zig-zag code has appeared.

## The frontier

- **The edge-set lemma (3.2)** — If a set of edges touches few left vertices, then at most `(3/4)|S|` right vertices carry many of its edges. It needs only the mixing lemma, which has landed, so it can start now.
- **Tanner codes and the rate bound (2.1, 2.2)** — What remains is to define `tannerCode` and prove `2 k₀ n ≤ dim + D n` by stacking parity-check matrices. This work is independent of Layer 1 and uses the existing linear-code library.
- **The distance bound (3.1)** — Every nonzero Tanner codeword has weight at least `δ₀ (δ₀ − ε) D n`. It is Spielman's argument from the mixing lemma and needs only the definition from 2.1.
- **Comparisons of σ₂ (1.3, 1.4)** — These identify σ₂ with the second adjacency eigenvalue of a simple bipartite graph, and with `D λ(R)` for double covers of rotation maps. Both need definitions copied from SpectralGraphBounds and ExpanderConstructions. Section 1.4 is a prerequisite for Layer 4.
- **Codes on the zig-zag family (4.1)** — This assembles 1.4, 2.2 and 3.1 over ExpanderConstructions' zig-zag family. The result is conditional on a base graph with `λ ≤ 1/4`, and none is constructed.
