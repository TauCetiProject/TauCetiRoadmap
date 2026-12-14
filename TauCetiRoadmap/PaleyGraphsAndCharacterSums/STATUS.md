<!--tauceti-status:v1 {"roadmap":"PaleyGraphsAndCharacterSums","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the edge-distribution bound 3.3, which waits on an expander mixing lemma for regular graphs","state":"partial"},{"id":"Layer 4","remaining":"the pattern count 4.1 from the Weil bound, then existential closure, induced subgraphs and Paley tournaments","state":"untouched"}],"readme_sha":"54b96c550615b08d5e2c6355d5f7e6b4e95cdbaf5f0f91bf53f3c5bd1ac001ec","roadmap":"PaleyGraphsAndCharacterSums","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: PaleyGraphsAndCharacterSums

This file documents the status of the PaleyGraphsAndCharacterSums roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The structural layer and the spectral layer are both done: the Paley graph is strongly regular, self-complementary and arc-transitive, and its spectrum is computed both by characters and by strong regularity. The `√q` clique bound and its sharpness for square orders are proved. The edge-distribution bound is still open, and so is everything in Layer 4: the Weil-bound pattern count, existential closure, induced subgraphs and Paley tournaments.

### Named results

- **The spectrum of the Paley graph** — for `q ≡ 1 (mod 4)`, the sorted adjacency eigenvalues are `(q − 1)/2` once, then `(√q − 1)/2` and `−(√q + 1)/2` each `(q − 1)/2` times. [`adjEigenvalues_paleyGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Spectrum.html#TauCeti.adjEigenvalues_paleyGraph)
- **Characters as eigenvectors** — for `q = p^f ≡ 1 (mod 4)` and `a ≠ 0`, `x ↦ ψ(ax)` is an eigenvector of the complex adjacency matrix with eigenvalue `(η(a) σ √q − 1)/2`, where `σ` is the explicit sign of the quadratic Gauss sum. [`adjMatrix_mulVec_stdAddChar`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Eigenvectors.html#TauCeti.adjMatrix_mulVec_stdAddChar)
- **The square-root bound, sharp for square orders** — the clique and independence numbers are at most `√q`, and both equal `m` when `q = m²`, where the subfield of order `m` is a clique. [`indepNum_le_sqrt_and_cliqueNum_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Clique.html#TauCeti.indepNum_le_sqrt_and_cliqueNum_le_sqrt), [`indepNum_eq_and_cliqueNum_eq_of_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Clique.html#TauCeti.indepNum_eq_and_cliqueNum_eq_of_sq)
- **Strong regularity of the Paley graph** — the parameters are `(q, (q − 1)/2, (q − 5)/4, (q − 1)/4)`, with the common-neighbour count reduced to a Jacobi sum. [`paleyGraph_isSRGWith`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph_isSRGWith)
- **Self-complementarity** — multiplication by a non-square is an isomorphism onto the complement, so the clique and independence numbers [coincide](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Clique.html#TauCeti.cliqueNum_paleyGraph_eq_indepNum). [`exists_iso_compl_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.exists_iso_compl_mul)

### Notable definitions and infrastructure

- **The sorted spectrum of a strongly regular graph**: for a noncomplete strongly regular graph with `μ > 0`, the degree comes at index `0`, followed by the two restricted eigenvalues in their multiplicities. This is the general result that the Paley spectrum is read from, and it applies to any strongly regular family. [`IsSRGWith.adjEigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.adjEigenvalues_eq)
- **The sign of the quadratic Gauss sum**, `g = σ √q`, with `σ` given explicitly in `p` and `f`. Through the [quadratic Gauss period](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/GaussSum.html#TauCeti.two_mul_sum_filter_quadraticChar_eq_one_addChar) identity, this is what turns character eigenvalues into explicit real numbers. [`gauss_quadraticChar_eq_paleySign_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Eigenvectors.html#TauCeti.gauss_quadraticChar_eq_paleySign_mul_sqrt)
- **The Paley graph** with its affine automorphisms. When `−1` is a square, adjacency is read off the quadratic character, which converts every graph count into a character sum. [`paleyGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph)

### Roadmap coverage

Layers 1 and 2 are done. Layer 1 covers the definition (1.1), strong regularity (1.2), self-complementarity (1.3) and arc-transitivity (1.4). Layer 2 covers characters as eigenvectors with the signed eigenvalue (2.1) and the sorted spectrum (2.2), both in the README's form. Layer 3 is partial: the `√q` bound (3.1) and equality for square orders (3.2) are proved, but the tree has no edge-distribution bound `abs_card_interedges_paleyGraph_sub_le` (3.3). Layer 4 is untouched. The tree has no pattern count (4.1), existential-closure theorem (4.2), induced-embedding theorem (4.3) or Paley tournament (4.4).

## The frontier

- **Prescribed character patterns (4.1)** — the estimate `|2ⁿ N − q| ≤ (n 2ⁿ/2 − 2ⁿ + 1) √q + n 2ⁿ/2` for the number of points with a given quadratic-character pattern at `n` points. The Weil bound it rests on appears to be in the tree as [`MulChar.norm_sum_apply_eval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_eval_le), so this target seems unblocked; whether its hypotheses match the README's `weil_mulChar_sum_bound` contract has not been checked here.
- **Existential closure and induced subgraphs (4.2, 4.3)** — these follow directly from 4.1 by the README's routes: a correctly joined vertex exists once `q > n² 4^(n−1)`, and then graphs on `n + 1` vertices embed one vertex at a time.
- **Paley tournaments (4.4)** — define the tournament digraph and prove its extension property for every finite field. In odd characteristic this is 4.1 again, with signs `η(−1)` on one side.
- **Edge distribution (3.3)** — the discrepancy bound `(√q + 2)√(|S||T|)/2`. The spectral input (2.2) is in place, but the tree has no expander mixing lemma for regular graphs (SpectralGraphBounds 4.1); only a bipartite version exists. That lemma is the blocker.
