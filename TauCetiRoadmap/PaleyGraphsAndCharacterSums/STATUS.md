<!--tauceti-status:v1 {"roadmap":"PaleyGraphsAndCharacterSums","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"characters as eigenvectors with the signed eigenvalue (2.1) and the sorted spectrum (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"the sqrt(q) clique/independence bound, equality for square q, and the edge-distribution bound","state":"untouched"},{"id":"Layer 4","remaining":"the Weil-bound pattern count 4.1, then existential closure, induced subgraphs and Paley tournaments","state":"untouched"}],"readme_sha":"54b96c550615b08d5e2c6355d5f7e6b4e95cdbaf5f0f91bf53f3c5bd1ac001ec","roadmap":"PaleyGraphsAndCharacterSums","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: PaleyGraphsAndCharacterSums

This file documents the status of the PaleyGraphsAndCharacterSums roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Paley graph is defined, and its strong regularity, self-complementarity and arc-transitivity are proved. The spectrum (Layer 2), the clique, independence and discrepancy bounds (Layer 3), and the character-pattern count with its extension properties (Layer 4) have not begun.

### Named results

- **Strong regularity of the Paley graph** — for a finite field with `q ≡ 1 (mod 4)` elements, the Paley graph is strongly regular with parameters `(q, (q − 1)/2, (q − 5)/4, (q − 1)/4)`. The common-neighbour count reduces to a Jacobi sum of the quadratic character. [`paleyGraph_isSRGWith`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph_isSRGWith)
- **Self-complementarity** — for `q ≡ 1 (mod 4)` and a non-square `c`, the map `x ↦ c x` is an isomorphism from the Paley graph onto its complement. [`exists_iso_compl_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.exists_iso_compl_mul)
- **Arc-transitivity** — for every finite field, some automorphism sends any ordered adjacent pair to any other. This is stronger than the edge-transitivity usually stated, and needs no hypothesis on `q`. [`exists_iso_apply_eq_apply_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.exists_iso_apply_eq_apply_eq)

### Notable definitions and infrastructure

- **The Paley graph** of a field, with decidable adjacency. It is symmetrised so that it is a graph with no hypothesis on `q`, and it is [complete](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph_eq_top) when `−1` is not a square. [`paleyGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph)
- **The affine automorphisms**: translations and multiplications by nonzero squares, packaged as graph isomorphisms. Arc-transitivity is assembled from these, and they are the natural tool for later symmetry arguments. [`paleyGraphAddRight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraphAddRight), [`paleyGraphMulLeft`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraphMulLeft)
- **Adjacency as a character value**: when `−1` is a square, `x ~ y` exactly when `η(x − y) = 1`. Together with the [indicator identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Basic.html#TauCeti.two_mul_ite_quadraticChar_eq_one) `2·[η(a) = 1] = 1 + η(a) − [a = 0]`, this turns graph counts into character sums, which is what Layers 2 and 4 need. [`paleyGraph_adj_iff_quadraticChar_eq_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Paley/Basic.html#TauCeti.paleyGraph_adj_iff_quadraticChar_eq_one)

### Roadmap coverage

Layer 1 is done. That covers the definition with its character and automorphism API (1.1), strong regularity (1.2), self-complementarity (1.3) and arc-transitivity (1.4), all stated in the README's form. No declaration from Layer 2 (characters as eigenvectors, the sorted spectrum), Layer 3 (the `√q` bound, equality for square `q`, edge distribution) or Layer 4 (the pattern count, existential closure, induced subgraphs, Paley tournaments) has landed. Those three layers are untouched.

## The frontier

- **Cliques for square orders (3.2, lower half)** — the subfield of order `m` inside a field of order `m²` is a clique, so `ω ≥ m`. This needs only Layer 1 and Mathlib's finite-field facts. The matching upper bound waits on 3.1.
- **Characters as eigenvectors (2.1)** — define `paleySign` and show that `x ↦ ψ(ax)` is an eigenvector with eigenvalue `(η(a) σ √q − 1)/2`. The sign comes from the quadratic Gauss sum evaluation `gauss_quadChar_eq` of CharacterSumsOverFiniteFields 3.3, together with that roadmap's `stdAddChar`.
- **The sorted spectrum (2.2)** — read the eigenvalues and multiplicities off strong regularity, which is now available. This needs the strongly-regular spectrum and multiplicity theorems of StronglyRegularAndMooreGraphs 1.2–1.3 and `adjEigenvalues` from SpectralGraphBounds 1.1.
- **The `√q` bound and edge distribution (3.1, 3.3)** — Hoffman's ratio bound combined with self-complementarity, and the expander mixing lemma, both from SpectralGraphBounds. They follow once 2.2 is in place.
- **Prescribed character patterns (4.1)** — the counting estimate behind existential closure, induced subgraphs and Paley tournaments (4.2–4.4). It rests on the Weil bound `weil_mulChar_sum_bound` of CharacterSumsOverFiniteFields 4.7.
