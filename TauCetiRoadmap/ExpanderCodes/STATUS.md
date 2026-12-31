<!--tauceti-status:v1 {"roadmap":"ExpanderCodes","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"01c6af592c991c86dbcc14130997b3e7b3cddcfd80d1de311220b0bff4628f47","roadmap":"ExpanderCodes","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: ExpanderCodes

This file documents the status of the ExpanderCodes roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The tree has the bipartite expander mixing lemma, both comparisons of `σ₂` with other spectral parameters, Tanner codes with their rate and distance bounds, the edge-set lemma, and the Tanner codes on the zig-zag family. The zig-zag theorem is conditional on a base graph with spectral parameter at most `1/4`, which neither this roadmap nor ExpanderConstructions constructs, so no explicit good family follows yet.

### Named results

- **The Tanner distance bound** — For a bijective port map with `σ₂ ≤ εD` and an inner code whose nonzero words have weight at least `δ₀D` (`δ₀ ≥ 0`), every nonzero Tanner codeword has weight at least `δ₀(δ₀ − ε)Dn` ([`TauCeti.mul_le_hammingNorm_of_mem_tannerCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner/Distance.html#TauCeti.mul_le_hammingNorm_of_mem_tannerCode)). Spielman's own form, relative distance at least `δ₀²/2` when `ε ≤ δ₀/2`, is [`Function.Bijective.sq_div_two_mul_le_hammingNorm_of_mem_tannerCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner/Distance.html#Function.Bijective.sq_div_two_mul_le_hammingNorm_of_mem_tannerCode).
- **Tanner codes on the zig-zag family** — Take an involutive base graph with `λ(H) ≤ 1/4` and a fixed inner code. On every double cover of the zig-zag family the Tanner code has rate at least `2r₀ − 1` and relative distance at least `δ₀(δ₀ − 1/2)`, uniformly in the level ([`TauCeti.tannerCode_zigZagFamily`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner/ZigZagFamily.html#TauCeti.tannerCode_zigZagFamily)). A [Reed–Solomon instance](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner/ReedSolomon.html#Function.Involutive.tannerCode_zigZagFamily_grsCode) covers odd `D = |Q|²` with inner dimension `(D + 1)/2`.
- **The bipartite expander mixing lemma** — The edge count between left vertices `S` and right vertices `T` satisfies `|e(S, T) − D|S||T|/n| ≤ σ₂√(|S||T|)` ([`TauCeti.abs_card_edges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.abs_card_edges_sub_le)).
- **The rate bound for Tanner codes** — An inner code of dimension `k₀` gives `2k₀n ≤ dim + Dn`, so the rate is at least `2r₀ − 1`. It is proved for injective port maps, which is weaker than the bijectivity the roadmap assumes ([`TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.two_mul_finrank_mul_card_le_finrank_tannerCode_add_card_mul_card)).
- **Spielman's edge-set lemma** — Suppose `σ₂ ≤ εD` with `ε ≤ δ₀/3`, and a set of edges touches at most `δ₀n/9` left vertices `S`. Then at most `(3/4)|S|` right vertices carry `δ₀D/2` of its edges. This is the combinatorial core of decoding; decoding itself is out of scope ([`TauCeti.card_filter_le_mul_card_image_fst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/EdgeSet.html#TauCeti.card_filter_le_mul_card_image_fst)).

### Notable definitions and infrastructure

- **The second singular value** ([`TauCeti.secondSingularValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Basic.html#TauCeti.secondSingularValue)) is the roadmap's measure of expansion. For simple bipartite graphs it is [the second adjacency eigenvalue](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/SimpleGraph.html#TauCeti.secondSingularValue_eq_adjEigenvalues), and for the double cover of a rotation map it is [`D` times the spectral parameter](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/DoubleCover.html#TauCeti.secondSingularValue_eq_card_mul_secondEigenvalue). The second comparison is what carries the zig-zag eigenvalue bound into the code bounds.
- **The Tanner code** ([`TauCeti.tannerCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Tanner.html#TauCeti.tannerCode)) consists of the words on the edges that lie in the inner code at every vertex. All three code theorems are stated for it.
- **The edge-count bound** — `e(S, T) ≤ D|S||T|/n + σ₂(|S| + |T|)/2`, the averaged form of the mixing lemma that Spielman uses ([`TauCeti.card_edges_le_add_secondSingularValue_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Bipartite/Mixing.html#TauCeti.card_edges_le_add_secondSingularValue_mul)). Both the distance bound and the edge-set lemma rest on it.

### Roadmap coverage

Every layer is done. Layer 1 has sections 1.1 to 1.4, Layer 2 has Tanner codes and the rate bound, Layer 3 has the distance bound (3.1) and the edge-set lemma (3.2), and Layer 4 has 4.1 together with its Reed–Solomon check. The product-code check of 3.1 is formalised as [the Tanner code on `K₃,₃`](https://taucetiproject.org/docs/TauCeti/Examples/InformationTheory/Coding/Tanner.html#TauCeti.Examples.hammingMinDist_tannerCode_prod_swap_singleParityCheckCode_fin_three), whose minimum distance four meets the bound exactly. A search of the tree finds no example for the double cover of `K₄` that 3.1 also lists.

## The frontier

- **The double cover of `K₄` example (3.1)** — This is the one example the README lists that the tree does not have. It would show the distance bound is not tight: the bound is `8/3` and the true least weight is `4`.
- **Base graphs for the zig-zag family** — 4.1 says nothing concrete until there is an involutive base graph with `|W| ≥ 2` and `λ ≤ 1/4`. The README puts this outside the scope of this roadmap and of ExpanderConstructions, so it is a target for some other roadmap, not a gap in this one.
