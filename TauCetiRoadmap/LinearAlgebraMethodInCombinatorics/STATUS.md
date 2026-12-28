<!--tauceti-status:v1 {"roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the extremal splittings of an (a+b)-set and the one-element separating pairs are not named declarations","state":"done"},{"id":"Layer 6","remaining":"the two-member family showing the strict inequality is needed is not a named declaration","state":"done"}],"readme_sha":"09488a65da94dd052920bd1a92c4798a2b0ef20266370606cfb6d8d1ccc61c4e","roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: LinearAlgebraMethodInCombinatorics

This file documents the status of the LinearAlgebraMethodInCombinatorics roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. Every theorem the roadmap names is proved: the Gram-matrix bounds, the Frankl–Wilson family, Blokhuis's two-distance bound, the Graham–Pollak theorem, both set-pairs theorems and the sunflower lemma. Most of the illustrative examples are now named theorems. Some remain unnamed, chiefly the set-pairs splittings and the two-member sunflower family.

### Named results

- **The nonuniform Frankl–Wilson inequality** — a family of subsets of an `n`-set whose pairwise intersection sizes lie in a set of `s` integers has at most `C(n, 0) + ⋯ + C(n, s)` members. The subsets of at most `s` elements [attain this bound](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SetFamily/FranklWilson.html#TauCeti.Examples.FranklWilson.card_le_sum_choose_of_isIntersectingOf_sharp). The Alon–Babai–Suzuki and Ray-Chaudhuri–Wilson refinements and the modular version, stated over any integral domain, sit beside it ([`Finset.card_le_sum_choose_of_isIntersectingOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_isIntersectingOf)).
- **Blokhuis's bound for two-distance sets** — a finite set of points in `n`-dimensional Euclidean space with only two distinct distances has at most `C(n + 2, 2)` points. An explicit set of [`C(n + 1, 2)` such points](https://taucetiproject.org/docs/TauCeti/Examples/Geometry/Euclidean/TwoDistanceSet.html#TauCeti.Examples.TwoDistanceSet.exists_card_eq_choose_dist_eq_or_eq) comes close to the bound ([`Finset.card_le_choose_of_dist_eq_or_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/TwoDistanceSet.html#Finset.card_le_choose_of_dist_eq_or_eq)).
- **The Graham–Pollak theorem** — if the edges of the complete graph on `n` vertices are split among `m` complete bipartite graphs, then `n ≤ m + 1`, and the stars show that this is sharp ([`TauCeti.card_le_of_isBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.card_le_of_isBicliqueDecomposition)).
- **Frankl's skew set-pairs theorem** — if `A i` is disjoint from `B i` and meets `B j` whenever `i < j`, there are at most `C(k + l, k)` pairs, where `k` and `l` bound the sizes of the `A i` and `B i`. It strengthens Bollobás's inequality, which is also proved and needs the condition for all `i ≠ j` ([`Finset.card_le_choose_of_skew`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Finset.card_le_choose_of_skew)).
- **The Erdős–Rado sunflower lemma** — more than `k! (p − 1)^k` sets of at most `k` elements always contain a sunflower with `p` members. The [transversals of `k` blocks](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SetFamily/Sunflower.html#TauCeti.Examples.Sunflower.not_exists_isSunflower_subset_transversals) give `(p − 1)^k` sets with no such sunflower ([`Finset.exists_isSunflower_of_lt_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Sunflower.html#Finset.exists_isSunflower_of_lt_card)).

### Notable definitions and infrastructure

- **A triangular independence criterion** — vectors are linearly independent if they can be ranked so that each one's linear form is nonzero on it and vanishes on every vector not ranked below it. Every Frankl–Wilson-type argument shares this step ([`LinearIndependent.of_dual_eq_zero_of_not_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearIndependent/Lemmas.html#LinearIndependent.of_dual_eq_zero_of_not_lt)).
- **Gram matrices with constant off-diagonal entries** — vectors whose Gram matrix is a nonnegative diagonal plus a nonnegative constant are linearly independent, under mild positivity conditions on the diagonal. This is the positive-definiteness step behind Fisher's inequality ([`TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/ConstantOffDiagonal.html#TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq)).
- **Biclique decompositions** — a decomposition is given by the two sides of each biclique, and every decomposition yields a partition of the complete graph into bicliques given as simple graphs. As a result, Graham–Pollak is available in both languages ([`TauCeti.IsBicliqueDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#TauCeti.IsBicliqueDecomposition)).

### Roadmap coverage

All six layers are done, theorems and examples alike, apart from the unnamed examples listed below.

- **Layer 1** has oddtown modulo a prime, eventown with a family attaining `2^⌊n/2⌋`, and the nonuniform Fisher inequality. Fisher's inequality is shown sharp by the [Fano plane](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SetFamily/Fisher.html#TauCeti.Examples.Fisher.exists_fanoLines), and a further example shows that its nonemptiness hypothesis is needed.
- **Layer 2** has all four sections and sharpness examples for the nonuniform and Alon–Babai–Suzuki bounds. The modular inequality appears under a more general name than the roadmap's `card_le_sum_choose_of_zmod`.
- **Layer 3** has Blokhuis's bound, the two-coordinate example and the regular pentagon.
- **Layer 4** has the Graham–Pollak theorem, the stars and the four-vertex double cover.
- **Layer 5** has Bollobás's inequality and the skew theorem, but its examples module still has no named declarations.
- **Layer 6** has the sunflower lemma and the transversal example.

## The frontier

- **Named set-pairs examples** — the splittings of an `(a + b)`-set, extremal for both set-pairs theorems, and the two one-element pairs that separate the symmetric condition from the skew one, are still not named declarations. The supporting facts about splittings exist, so what remains is to state the examples as theorems.
- **The remaining small examples** — the two-member family showing that the sunflower lemma needs its strict inequality is not named, and neither are the three collinear points that attain Blokhuis's bound for `n = 1` or the padded-`L` example for the Alon–Babai–Suzuki hypothesis.
- **Beyond this roadmap** — the README rules out several natural continuations: the uniform modular Frankl–Wilson theorem, q-analogues for subspaces, the improved sunflower bounds, and applications such as the Frankl–Wilson Ramsey graphs and the Kahn–Kalai counterexample to Borsuk's conjecture. Any of these would need a new roadmap.
