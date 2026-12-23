<!--tauceti-status:v1 {"roadmap":"PaleyGraphsAndCharacterSums","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"existential closure 4.2, induced embeddings 4.3 and Paley tournaments 4.4, all from the proved pattern count 4.1","state":"partial"}],"readme_sha":"54b96c550615b08d5e2c6355d5f7e6b4e95cdbaf5f0f91bf53f3c5bd1ac001ec","roadmap":"PaleyGraphsAndCharacterSums","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: PaleyGraphsAndCharacterSums

This file documents the status of the PaleyGraphsAndCharacterSums roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done. The Paley graph is strongly regular, self-complementary and arc-transitive. Its spectrum is computed both by characters and by strong regularity. The square-root clique bound, its sharpness for square orders and the edge-distribution bound are all proved. Layer 4 is partial: the Weil-bound count of prescribed character patterns is proved, but existential closure, induced subgraphs and Paley tournaments have not begun.

### Named results

- **The spectrum of the Paley graph** — for `q ≡ 1 (mod 4)`, the sorted adjacency eigenvalues are `(q − 1)/2` once, then `(√q − 1)/2` and `−(√q + 1)/2` each `(q − 1)/2` times. [`adjEigenvalues_paleyGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Spectrum.html#TauCeti.adjEigenvalues_paleyGraph)
- **Characters as eigenvectors** — for `q = p^f ≡ 1 (mod 4)` and `a ≠ 0`, `x ↦ ψ(ax)` is an eigenvector of the complex adjacency matrix with eigenvalue `(η(a) σ √q − 1)/2`, where `σ` is the explicit sign of the quadratic Gauss sum. [`adjMatrix_mulVec_stdAddChar`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Eigenvectors.html#TauCeti.adjMatrix_mulVec_stdAddChar)
- **The square-root bound, sharp for square orders** — the clique and independence numbers are at most `√q`, and both equal `m` when `q = m²`, because the subfield of order `m` is a clique. [`indepNum_le_sqrt_and_cliqueNum_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Clique.html#TauCeti.indepNum_le_sqrt_and_cliqueNum_le_sqrt), [`indepNum_eq_and_cliqueNum_eq_of_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Clique.html#TauCeti.indepNum_eq_and_cliqueNum_eq_of_sq)
- **Edge distribution in the Paley graph** — the number of ordered adjacent pairs in `S × T` is within `(√q + 2)√(|S||T|)/2` of `|S||T|/2`. It is derived from the expander mixing lemma with the nontrivial spectral radius `(√q + 1)/2`. [`abs_card_interedges_paleyGraph_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/EdgeDistribution.html#TauCeti.abs_card_interedges_paleyGraph_sub_le)
- **Prescribed quadratic-character patterns** — in odd characteristic, it estimates how many points have prescribed values `±1` of the quadratic character at the points of a given set, with an error of order `√q`. This count drives all of Layer 4. [`abs_two_pow_mul_card_filter_quadraticChar_eq_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Patterns.html#TauCeti.abs_two_pow_mul_card_filter_quadraticChar_eq_sub_le)

### Notable definitions and infrastructure

- **Weil's bound for products of shifted characters**: `‖∑_x ∏_{a ∈ T} χ(x − a)‖ ≤ (|T| − 1)√q` for a nontrivial multiplicative character and distinct shifts. This is the form of Weil's bound that the pattern count consumes, with a separate [quadratic-character case](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Patterns.html#TauCeti.abs_sum_prod_quadraticChar_sub_le). [`MulChar.norm_sum_prod_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_prod_apply_sub_le)
- **The sorted spectrum of a strongly regular graph**: for a noncomplete strongly regular graph with `μ > 0`, the degree comes at index `0`, followed by the two other eigenvalues with their multiplicities. The Paley spectrum is read off this result, and it applies to any strongly regular family. [`IsSRGWith.adjEigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.adjEigenvalues_eq)
- **The expander mixing lemma in simplified form** for regular graphs, with the discrepancy bounded by `β√(|S||T|)` when all nontrivial eigenvalues have absolute value at most `β`. It applies to any regular graph whose nontrivial eigenvalues are controlled. [`abs_card_interedges_sub_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/ExpanderMixing.html#SimpleGraph.abs_card_interedges_sub_le_sqrt)

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 covers the definition, strong regularity, self-complementarity and arc-transitivity. Layer 2 covers characters as eigenvectors with the signed eigenvalue, and the sorted spectrum. Layer 3 covers the `√q` bound, equality for square orders and the edge-distribution bound 3.3. The worked examples include the pentagon and the `𝔽₉` rook's graph. Layer 4 is partial. The pattern count 4.1 is proved. The tree has no existential-closure theorem (4.2), no induced-embedding theorem (4.3), and no Paley tournament or tournament extension property (4.4).

## The frontier

- **Existential closure (4.2)** — once `q > n² 4^(n−1)`, a vertex outside `A ∪ B` is adjacent to all of `A` and to none of `B`. This should follow from the pattern count with signs `+1` on `A` and `−1` on `B`, plus the arithmetic on `√q` in the README's route. Nothing blocks it.
- **Induced subgraphs (4.3)** — every graph on at most `n + 1` vertices embeds as an induced subgraph, by placing one vertex at a time with 4.2. It waits only on 4.2.
- **Paley tournaments (4.4)** — define the tournament digraph and prove its extension property for every finite field. In odd characteristic this is the pattern count again, with sign `η(−1)` on `A`. In characteristic `2` only `q > n` is needed.
