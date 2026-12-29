<!--tauceti-status:v1 {"roadmap":"ExpanderCodes","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the distance bound 3.1: δ₀ (δ₀ − ε) D n ≤ hammingNorm x for nonzero Tanner codewords","state":"partial"},{"id":"Layer 4","remaining":"Tanner codes on the zig-zag family (4.1); needs only 3.1, since TauCeti.zigZagFamily and its spec are in the tree","state":"untouched"}],"readme_sha":"e5664059988f7d3790b1a90d48fb7a0e4e7a503a4970dee8728f317d43c83bb2","roadmap":"ExpanderCodes","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: ExpanderCodes

This file documents the status of the ExpanderCodes roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the bipartite expander mixing lemma, both comparisons of `σ₂` with other spectral parameters, Tanner codes and their rate bound. Layer 3 has the edge-set lemma but not the distance bound. Layer 4 has not begun, although the zig-zag family it needs is now in the tree.

### Named results

- **The bipartite expander mixing lemma** — Take a bijective port map with `D` ports and `n` left vertices. The edge count between left vertices `S` and right vertices `T` satisfies `|e(S, T) − D |S| |T| / n| ≤ σ₂ √(|S| |T|)` ([`TauCeti.abs_card_edges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.abs_card_edges_sub_le)).
- **The rate bound for Tanner codes** — An inner code of dimension `k₀` gives a Tanner code with `2 k₀ n ≤ dim + D n`, so the rate is at least `2r₀ − 1`. It is proved for injective port maps, a weaker hypothesis than the bijectivity the roadmap asked for ([`TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card)).
- **Spielman's edge-set lemma** — Suppose `σ₂ ≤ εD` with `ε ≤ δ₀/3`, and a set of edges touches at most `δ₀ n / 9` left vertices `S`. Then at most `(3/4)|S|` right vertices carry `δ₀ D / 2` of its edges. This is the combinatorial core of decoding, though decoding itself is out of scope ([`TauCeti.card_filter_le_mul_card_image_fst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/EdgeSet.html#TauCeti.card_filter_le_mul_card_image_fst)).
- **The second singular value of a simple bipartite graph** — Take a simple graph on `U ⊕ V` with no edges inside either side and at least two left vertices. Its second largest adjacency eigenvalue is `σ₂` ([`TauCeti.secondSingularValue_eq_adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/SimpleGraph.html#TauCeti.secondSingularValue_eq_adjEigenvalues)). The proof reads the sorted spectrum of the [Hermitian dilation](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HermitianDilation/Spectrum.html#LinearMap.eigenvalues_hermitianDilation) as the singular values, then zeros, then their negatives.
- **The double cover of a rotation map** — For an involutive rotation map, the second singular value of its double cover is `D` times its spectral parameter. This is how the eigenvalue bounds for zig-zag expanders will reach the code bounds ([`TauCeti.secondSingularValue_eq_card_mul_secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/DoubleCover.html#TauCeti.secondSingularValue_eq_card_mul_secondEigenvalue)).

### Notable definitions and infrastructure

- **The second singular value** ([`TauCeti.secondSingularValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.secondSingularValue)) is the roadmap's measure of expansion, and every bound is stated in terms of it. Layer 1 has now identified it with both the adjacency and the rotation-map parameters.
- **The Tanner code** ([`TauCeti.tannerCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.tannerCode)) consists of the words on the edges that lie in the inner code at every vertex. Its [membership criterion](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.mem_tannerCode) is what the distance bound will unfold.
- **The edge-count bound** — `e(S, T) ≤ D|S||T|/n + σ₂(|S| + |T|)/2`, which is the mixing lemma in the averaged form that Spielman uses ([`TauCeti.card_edges_le_add_secondSingularValue_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.card_edges_le_add_secondSingularValue_mul)). The edge-set lemma already rests on it, and it is the main step of the distance bound.

### Roadmap coverage

Layers 1 and 2 are done: sections 1.1 to 1.4, Tanner codes (2.1) and the rate bound (2.2). Layer 3 is partial. The edge-set lemma (3.2) is proved, but a search of the tree turns up no distance bound (3.1) for Tanner codewords. Layer 4 is untouched: there is no Tanner-code theorem for the zig-zag family.

## The frontier

- **The distance bound (3.1)** — Every nonzero Tanner codeword must be shown to have weight at least `δ₀ (δ₀ − ε) D n`. The edge-count bound and the membership criterion are in place, so what is left is Spielman's short counting argument.
- **Codes on the zig-zag family (4.1)** — The only missing prerequisite is 3.1. The [zig-zag family](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.zigZagFamily) is in the tree with its [specification](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.zigZagFamily_spec) and a [uniform eigenvalue bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.secondEigenvalue_zigZagFamily_le), under the `TauCeti` namespace rather than the name the README gives. Once 3.1 lands, 4.1 should combine 1.4, 2.2 and 3.1. Even then it stays conditional on a base graph with `λ ≤ 1/4`, and none is constructed.
