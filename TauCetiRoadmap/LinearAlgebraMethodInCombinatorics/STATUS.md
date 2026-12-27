<!--tauceti-status:v1 {"roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the extremal splittings of an (a+b)-set appear only as unnamed examples, so the documentation does not show them","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"09488a65da94dd052920bd1a92c4798a2b0ef20266370606cfb6d8d1ccc61c4e","roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LinearAlgebraMethodInCombinatorics

This file documents the status of the LinearAlgebraMethodInCombinatorics roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done: the Gram-matrix bounds, the Frankl–Wilson family, Blokhuis's two-distance bound, the Graham–Pollak theorem, both set-pairs theorems and the sunflower lemma. The illustrative examples are now essentially in place too. The one gap is that the set-pairs examples contain no named declarations, so the documentation does not show the extremal splittings directly.

### Named results

- **The nonuniform Frankl–Wilson inequality** — a family of subsets of an `n`-set whose pairwise intersection sizes lie in a set of `s` integers has at most `C(n, 0) + ⋯ + C(n, s)` members. The Alon–Babai–Suzuki and Ray-Chaudhuri–Wilson refinements and the modular version (over any integral domain) sit beside it ([`Finset.card_le_sum_choose_of_isIntersectingOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_isIntersectingOf)).
- **Blokhuis's bound for two-distance sets** — a finite set of points in `n`-dimensional Euclidean space with only two distinct distances has at most `C(n + 2, 2)` points ([`Finset.card_le_choose_of_dist_eq_or_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/TwoDistanceSet.html#Finset.card_le_choose_of_dist_eq_or_eq)).
- **The Graham–Pollak theorem** — if the edges of the complete graph on `n` vertices are split among `m` complete bipartite graphs, then `n ≤ m + 1`, and the stars show that this is sharp ([`TauCeti.card_le_of_isBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.card_le_of_isBicliqueDecomposition)).
- **Frankl's skew set-pairs theorem** — if `A i` is disjoint from `B i` and meets `B j` whenever `i < j`, there are at most `C(k + l, k)` pairs, where `k` and `l` bound the sizes of the `A i` and `B i`. It strengthens Bollobás's inequality, which is also proved and needs the condition for all `i ≠ j` ([`Finset.card_le_choose_of_skew`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Finset.card_le_choose_of_skew)).
- **The Erdős–Rado sunflower lemma** — more than `k! (p − 1)^k` sets of at most `k` elements always contain a sunflower with `p` members. The [transversals of `k` blocks of `p − 1` elements](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SetFamily/Sunflower.html#TauCeti.Examples.Sunflower.not_exists_isSunflower_subset_transversals), `(p − 1)^k` sets with no such sunflower, come within a factor `k!` of the bound ([`Finset.exists_isSunflower_of_lt_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Sunflower.html#Finset.exists_isSunflower_of_lt_card)).

### Notable definitions and infrastructure

- **A triangular independence criterion** — vectors are linearly independent if they can be ranked so that each one's linear form is nonzero on it and vanishes on every vector not ranked below it. Every Frankl–Wilson-type argument shares this step ([`LinearIndependent.of_dual_eq_zero_of_not_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearIndependent/Lemmas.html#LinearIndependent.of_dual_eq_zero_of_not_lt)).
- **Gram matrices with constant off-diagonal entries** — vectors whose Gram matrix is a nonnegative diagonal plus a nonnegative constant are linearly independent, under mild positivity conditions on the diagonal. This is the positive-definiteness step behind Fisher's inequality ([`TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/ConstantOffDiagonal.html#TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq)).
- **Biclique decompositions** — a decomposition is given by the two sides of each biclique, and every decomposition yields a partition of the complete graph into bicliques given as simple graphs. As a result, Graham–Pollak is available in both languages ([`TauCeti.IsBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.IsBicliqueDecomposition)).

### Roadmap coverage

All six layers are done.

- **Layer 1** has oddtown modulo a prime and the nonuniform Fisher inequality. It also has eventown, with a concrete family attaining the `2^⌊n/2⌋` bound.
- **Layer 2** has all four of its sections, though the modular inequality appears under a different name from the roadmap's `card_le_sum_choose_of_zmod` and is more general.
- **Layer 3** is Blokhuis's bound.
- **Layer 4** has the definition, the stars, the four-vertex double cover and the Graham–Pollak theorem.
- **Layer 5** has Bollobás's inequality and the skew theorem, the latter named `card_le_choose_of_skew` rather than `le_choose_of_skew`. Its examples module now imports both theorems and has the supporting facts about splittings of an `(a + b)`-set, such as [distinct equal-size subsets meeting each other's complement](https://taucetiproject.org/docs/TauCeti/Data/Finset/Powerset.html#Finset.inter_sdiff_nonempty_of_mem_powersetCard). The examples themselves are unnamed.
- **Layer 6** has sunflowers, the sunflower lemma and the transversal example.

## The frontier

- **Named set-pairs examples** — the splittings of an `(a + b)`-set, and the two one-element pairs that separate the symmetric condition from the skew one, are not visible as named declarations. Stating them as named theorems would make the extremal cases checkable from the documentation. The same holds for the two-member family showing that the sunflower lemma's strict inequality is needed.
- **Beyond this roadmap** — the README rules out several natural continuations: the uniform modular Frankl–Wilson theorem, q-analogues for subspaces, the improved sunflower bounds, and applications such as the Frankl–Wilson Ramsey graphs and the Kahn–Kalai counterexample to Borsuk's conjecture. Any of these would need a new roadmap.
