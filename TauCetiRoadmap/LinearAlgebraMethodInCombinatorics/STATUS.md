<!--tauceti-status:v1 {"roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"define biclique decompositions and prove the Graham-Pollak theorem","state":"untouched"},{"id":"Layer 5","remaining":"the skew set-pairs theorem le_choose_of_skew, via exterior powers","state":"partial"},{"id":"Layer 6","remaining":"define sunflowers and prove the Erdos-Rado sunflower lemma","state":"untouched"}],"readme_sha":"09488a65da94dd052920bd1a92c4798a2b0ef20266370606cfb6d8d1ccc61c4e","roadmap":"LinearAlgebraMethodInCombinatorics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LinearAlgebraMethodInCombinatorics

This file documents the status of the LinearAlgebraMethodInCombinatorics roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the six layers are done: the Gram-matrix bounds (oddtown, eventown, Fisher), the Frankl–Wilson layer of multilinear-function bounds, and Blokhuis's two-distance bound. The set-pairs layer has Bollobás's inequality but not the skew theorem. Nothing has landed yet for the Graham–Pollak layer or the sunflower layer.

### Named results

- **The nonuniform Frankl–Wilson inequality** — a family of subsets of an `n`-set whose pairwise intersection sizes lie in a set of `s` integers has at most `C(n, 0) + ⋯ + C(n, s)` members ([`Finset.card_le_sum_choose_of_isIntersectingOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_isIntersectingOf)).
- **The Alon–Babai–Suzuki theorem** — when the member sizes also lie in a set of `r` values, each larger than `s − r`, the bound drops to `C(n, s) + ⋯ + C(n, s − r + 1)` ([`Finset.card_le_sum_choose_of_card_mem`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_card_mem)). Its uniform case, the Ray-Chaudhuri–Wilson bound `C(n, s)`, is stated separately ([`Finset.card_le_choose_of_card_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_choose_of_card_eq)).
- **The modular Frankl–Wilson inequality** — the same `C(n, 0) + ⋯ + C(n, s)` bound when sizes and intersections are prescribed only modulo a prime. It is proved over an arbitrary integral domain, which is more general than the roadmap's `ZMod p` statement ([`Finset.card_le_sum_choose_of_natCast_card_notMem`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FranklWilson.html#Finset.card_le_sum_choose_of_natCast_card_notMem)).
- **Blokhuis's bound for two-distance sets** — a finite set of points in `n`-dimensional Euclidean space with only two distinct distances has at most `C(n + 2, 2)` points ([`Finset.card_le_choose_of_dist_eq_or_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/TwoDistanceSet.html#Finset.card_le_choose_of_dist_eq_or_eq)).
- **Bollobás's set-pairs inequality** — if `A i` and `B i` are disjoint for each `i` and `A i` meets `B j` whenever `i ≠ j`, then the numbers `1 / C(#A i + #B i, #A i)` sum to at most `1` ([`Finset.sum_inv_choose_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Finset.sum_inv_choose_le_one)).

### Notable definitions and infrastructure

- **A triangular independence criterion** — a family of vectors is linearly independent if the indices can be ranked so that each vector's linear form is nonzero on that vector and vanishes on every other vector not ranked below it. This is the step shared by all the Frankl–Wilson-type arguments, where members are ordered by size ([`LinearIndependent.of_dual_eq_zero_of_not_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearIndependent/Lemmas.html#LinearIndependent.of_dual_eq_zero_of_not_lt)).
- **Gram matrices with constant off-diagonal entries** — a family of vectors whose Gram matrix is a nonnegative diagonal plus a nonnegative constant, with positive diagonal and at most one zero diagonal entry, is linearly independent. This is the positive-definiteness step behind Fisher's inequality ([`TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/ConstantOffDiagonal.html#TauCeti.linearIndependent_of_dotProduct_self_eq_add_of_dotProduct_eq)).

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 has oddtown modulo a prime, the nonuniform Fisher inequality, and eventown with a family that attains its bound. Layer 2 has all four of its sections; the modular inequality was landed under a different name from the roadmap's `card_le_sum_choose_of_zmod`, and in greater generality. Layer 3 is Blokhuis's bound. Layer 5 is partial. Bollobás's inequality (5.1) is proved, along with its uniform corollary `m ≤ C(a + b, a)` for sets of at most `a` and `b` elements, but that corollary still assumes the symmetric condition `i ≠ j`. The skew set-pairs theorem (5.2) is missing. Layers 4 (biclique decompositions and Graham–Pollak) and 6 (sunflowers) are untouched.

## The frontier

- **The skew set-pairs theorem** (`le_choose_of_skew`) — prove `m ≤ C(k + l, k)` when `A i` is only required to meet `B j` for `i < j`. The roadmap's route goes through exterior powers and vectors in general position on the moment curve, none of which has been set up here yet.
- **The Graham–Pollak theorem** — define biclique decompositions (4.1) and prove that the complete graph on `n` vertices needs at least `n − 1` bicliques (4.2), using the rank of a sum of rank-one matrices and a vector killed by both `A` and the all-ones form.
- **The sunflower lemma** — define sunflowers (6.1) and prove that more than `k! (p − 1)^k` sets of size at most `k` contain a sunflower with `p` members (6.2). The proof is an induction with the pigeonhole principle and needs no linear algebra.
