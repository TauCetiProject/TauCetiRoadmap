<!--tauceti-status:v1 {"roadmap":"ExpanderCodes","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: σ₂ equals the second adjacency eigenvalue of a simple bipartite graph for n ≥ 2","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the distance bound 3.1: δ₀ (δ₀ − ε) D n ≤ hammingNorm x for nonzero Tanner codewords","state":"partial"},{"id":"Layer 4","remaining":"Tanner codes on the zig-zag family; needs 3.1 and ExpanderConstructions' zigZagFamily, which is not in the tree","state":"untouched"}],"readme_sha":"e5664059988f7d3790b1a90d48fb7a0e4e7a503a4970dee8728f317d43c83bb2","roadmap":"ExpanderCodes","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: ExpanderCodes

This file documents the status of the ExpanderCodes roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The bipartite expander mixing lemma, Tanner codes with their rate bound, and the edge-set lemma are proved, and so is the identity `σ₂ = Dλ` for double covers. Layer 1 lacks only the comparison with simple bipartite graphs, and Layer 3 lacks the distance bound. Nothing has landed for the codes on the zig-zag family.

### Named results

- **The bipartite expander mixing lemma** — For a bijective port map with `D` ports and `n` left vertices, the edge count between left vertices `S` and right vertices `T` satisfies `|e(S, T) − D |S| |T| / n| ≤ σ₂ √(|S| |T|)` ([`TauCeti.abs_card_edges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.abs_card_edges_sub_le)).
- **The rate bound for Tanner codes** — An inner code of dimension `k₀` gives a Tanner code with `2 k₀ n ≤ dim + D n`, so the rate is at least `2r₀ − 1`. It is proved for injective rather than bijective port maps ([`TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card)).
- **Spielman's edge-set lemma** — Suppose `σ₂ ≤ εD` with `ε ≤ δ₀/3`, and a set of edges touches at most `δ₀ n / 9` left vertices `S`. Then at most `(3/4)|S|` right vertices carry `δ₀ D / 2` of its edges. This is the combinatorial core of decoding, although decoding itself is out of scope ([`TauCeti.card_filter_le_mul_card_image_fst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/EdgeSet.html#TauCeti.card_filter_le_mul_card_image_fst)).
- **The double cover of a rotation map** — For an involutive rotation map, the second singular value of its double cover is `D` times its spectral parameter. This lets the eigenvalue bounds for zig-zag expanders feed the code bounds ([`TauCeti.secondSingularValue_eq_card_mul_secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/DoubleCover.html#TauCeti.secondSingularValue_eq_card_mul_secondEigenvalue)).
- **The top of the bipartite spectrum** — For a bijective port map, the largest singular value of the biadjacency matrix is the degree `D`, and the constant vectors attain it ([`TauCeti.singularValues_toEuclideanLin_biadjMatrix_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.singularValues_toEuclideanLin_biadjMatrix_zero)).

### Notable definitions and infrastructure

- **The second singular value** ([`TauCeti.secondSingularValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.secondSingularValue)) fixes the roadmap's measure of expansion. Every bound is stated in terms of it.
- **The Tanner code** ([`TauCeti.tannerCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.tannerCode)) is the code of words on the edges that lie in the inner code at every vertex. It is defined as a subspace, and its [membership criterion](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.mem_tannerCode) is what the distance bound will unfold.
- **The edge-count bound** — `e(S, T) ≤ D|S||T|/n + σ₂(|S| + |T|)/2`, the mixing lemma in the averaged form that Spielman uses ([`TauCeti.card_edges_le_add_secondSingularValue_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.card_edges_le_add_secondSingularValue_mul)). The edge-set lemma already uses it, and it is the main step of the distance bound.

### Roadmap coverage

Layer 2 is done: Tanner codes (2.1) and the rate bound (2.2). Layer 1 is partial. Sections 1.1, 1.2 and 1.4 are proved, and section 1.3, which identifies `σ₂` with the second adjacency eigenvalue of a simple bipartite graph, has not landed. Layer 3 is partial. The edge-set lemma (3.2) is proved, but the distance bound (3.1) is not in the tree. Layer 4 is untouched, and the zig-zag family it uses is not in the tree either.

## The frontier

- **The distance bound (3.1)** — What remains is that every nonzero Tanner codeword has weight at least `δ₀ (δ₀ − ε) D n`. The edge-count bound and the membership criterion are both in place, so what is left is Spielman's short counting argument.
- **Simple bipartite graphs (1.3)** — What remains is to show that `σ₂` is the adjacency eigenvalue at index `1` when `n ≥ 2`. [`SimpleGraph.adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.adjEigenvalues) is available, and the [Hermitian dilation](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HermitianDilation/Basic.html#LinearMap.hermitianDilation) already has `±σᵢ` [as eigenvalues](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HermitianDilation/Spectrum.html#LinearMap.hasEigenvalue_hermitianDilation_singularValues). What is missing is the sorted-order identification.
- **Codes on the zig-zag family (4.1)** — This needs 3.1 and ExpanderConstructions' `zigZagFamily` with its specification. The [zig-zag theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le) is present, but the family itself is not in the tree. Even when it lands, the result stays conditional on a base graph with `λ ≤ 1/4`, and none is constructed.
