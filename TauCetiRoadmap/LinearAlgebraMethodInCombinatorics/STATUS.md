<!--tauceti-status:v1 {"roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8","ts":"2026-12-10T06:51:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Examples section (splittings of an (a+b)-set) is not recorded in the supplied material","state":"done"},{"id":"Layer 6","remaining":"the Examples section (transversals of disjoint blocks) is not recorded in the supplied material","state":"done"}],"readme_sha":"09488a65da94dd052920bd1a92c4798a2b0ef20266370606cfb6d8d1ccc61c4e","roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8"}-->
# Status: LinearAlgebraMethodInCombinatorics

This file documents the status of the LinearAlgebraMethodInCombinatorics roadmap up until `6aee8e6` (2026-12-10T06:51:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. This includes the Gram-matrix bounds, the Frankl–Wilson family, Blokhuis's two-distance bound, the Graham–Pollak theorem, both set-pairs theorems and the sunflower lemma. What the supplied material does not settle is whether the illustrative examples for the set-pairs and sunflower layers exist.

### Named results

- **The nonuniform Frankl–Wilson inequality** — a family of subsets of an `n`-set whose pairwise intersection sizes lie in a set of `s` integers has at most `C(n, 0) + ⋯ + C(n, s)` members. The Alon–Babai–Suzuki and Ray-Chaudhuri–Wilson refinements and the modular version (over any integral domain) sit beside it ([`Finset.card_le_sum_choose_of_isIntersectingOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_isIntersectingOf)).
- **Blokhuis's bound for two-distance sets** — a finite set of points in `n`-dimensional Euclidean space with only two distinct distances has at most `C(n + 2, 2)` points ([`Finset.card_le_choose_of_dist_eq_or_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/TwoDistanceSet.html#Finset.card_le_choose_of_dist_eq_or_eq)).
- **The Graham–Pollak theorem** — splitting the edges of the complete graph on `n` vertices among `m` complete bipartite graphs forces `n ≤ m + 1`, and the stars show that this is sharp ([`TauCeti.card_le_of_isBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.card_le_of_isBicliqueDecomposition)).
- **Frankl's skew set-pairs theorem** — if `A i` is disjoint from `B i` and meets `B j` whenever `i < j`, there are at most `C(k + l, k)` pairs, where `k` and `l` bound the sizes of the `A i` and `B i`. This strengthens Bollobás's inequality, which is also proved and needs the condition for all `i ≠ j` ([`Finset.card_le_choose_of_skew`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Finset.card_le_choose_of_skew)).
- **The Erdős–Rado sunflower lemma** — more than `k! (p − 1)^k` sets of at most `k` elements always contain a sunflower with `p` members, that is, `p` sets whose pairwise intersections are all the same ([`Finset.exists_isSunflower_of_lt_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Sunflower.html#Finset.exists_isSunflower_of_lt_card)).

### Notable definitions and infrastructure

- **A triangular independence criterion** — vectors are linearly independent if they can be ranked so that each one's linear form is nonzero on it and vanishes on every vector not ranked below it. This is the step shared by all the Frankl–Wilson-type arguments ([`LinearIndependent.of_dual_eq_zero_of_not_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearIndependent/Lemmas.html#LinearIndependent.of_dual_eq_zero_of_not_lt)).
- **Gram matrices with constant off-diagonal entries** — vectors whose Gram matrix is a nonnegative diagonal plus a nonnegative constant, under mild positivity conditions on the diagonal, are linearly independent. This is the positive-definiteness step behind Fisher's inequality ([`TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/ConstantOffDiagonal.html#TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq)).
- **Biclique decompositions** — a decomposition is given by the two sides of each biclique, and every decomposition yields a partition of the complete graph into bicliques given as simple graphs. As a result, Graham–Pollak is available in both languages ([`TauCeti.IsBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.IsBicliqueDecomposition)).

### Roadmap coverage

All six layers are done. Layer 1 has oddtown modulo a prime, the nonuniform Fisher inequality, and eventown together with families that attain its `2^⌊n/2⌋` bound. Layer 2 has all four of its sections, though the modular inequality appears under a different name from the roadmap's `card_le_sum_choose_of_zmod` and is more general. Layer 3 is Blokhuis's bound. Layer 4 has the definition, the stars, the four-vertex double cover and the Graham–Pollak theorem, whose key step is a quadratic identity for the side sums of the bicliques. Layer 5 has Bollobás's inequality and the skew theorem, the latter under the name `card_le_choose_of_skew` rather than `le_choose_of_skew`. Layer 6 has sunflowers and the sunflower lemma.

## The frontier

- **Examples for set pairs and sunflowers** — the README asks for the splittings of a set of `a + b` elements, which are extremal for both set-pairs theorems, and for the transversals of disjoint blocks, which contain no sunflower with `p` members. The supplied material does not show whether either has been written.
- **Beyond this roadmap** — the README rules out several natural continuations: the uniform modular Frankl–Wilson theorem, q-analogues for subspaces, the improved sunflower bounds, and applications such as the Frankl–Wilson Ramsey graphs and the Kahn–Kalai counterexample to Borsuk's conjecture. Any of these would need a new roadmap.
