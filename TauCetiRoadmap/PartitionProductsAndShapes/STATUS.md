<!--tauceti-status:v1 {"roadmap":"PartitionProductsAndShapes","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"multiplicities of the conjugate, conjugation equivalences, n(λ) (Prop. 1.8.3), and the products over part sizes of §1.2","state":"partial"},{"id":"Layer 2","remaining":"§2.1 partsCount, its recurrence and Euler's recurrence for p(n); the §2.2 staircase bijection","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"counts of addable cells and corners by distinct row lengths; the cover-pair bijection and its count p(0)+…+p(n)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e9f756774f00eed696b821e089a0f0e0cbae70cea75200b71d670a47ccbc3e68","roadmap":"PartitionProductsAndShapes","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: PartitionProductsAndShapes

This file documents the status of the PartitionProductsAndShapes roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Durfee square section (§2.3) is done: the fixed-side series with a length marker, its `a = 1` case and the two-variable Durfee identity are all proved. Layers 1, 2 and 4 are partial. Each has some milestones proved and others missing. Nothing has landed for the rectangle bridge of Layer 3 or for the unimodal sequences and V-partitions of Layer 5.

### Named results

- **The two-variable Durfee identity** — Stanley's Proposition 1.8.6(b): weighting each partition by `a` raised to its number of parts, the series of all partitions is `Σ_s a^s q^{s²}/((q; q)_s (aq; q)_s)`, over every commutative ring ([`partCountGenFun_eq_durfee`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DurfeeGenFun.html#Nat.Partition.partCountGenFun_eq_durfee)).
- **Partitions with a fixed Durfee square** — those whose Durfee square has side `s` have series `a^s q^{s²}` times the series of partitions with parts at most `s`, weighted by 1 and by `a` ([`durfeeGenFun_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DurfeeGenFun.html#Nat.Partition.durfeeGenFun_eq)). At `a = 1` this is `q^{s²}/(q; q)_s²` ([`durfeeGenFun_one_mul_qPochhammer_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DurfeeGenFun.html#Nat.Partition.durfeeGenFun_one_mul_qPochhammer_sq)).
- **Covers in Young's lattice** — `ν` covers `μ` exactly when `ν` is `μ` with one addable cell added ([`covBy_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Covers.html#YoungDiagram.covBy_iff)), or equivalently when `μ` is `ν` with one corner erased ([`covBy_iff_exists_isCorner`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Covers.html#YoungDiagram.covBy_iff_exists_isCorner)).
- **Conjugation exchanges length and largest part** — as many partitions of `n` have exactly `j` parts as have largest part `j` ([`card_filter_card_parts_eq_card_filter_sup_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Conjugate.html#Nat.Partition.card_filter_card_parts_eq_card_filter_sup_eq)).

### Notable definitions and infrastructure

- **The Durfee series** [`durfeeGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DurfeeGenFun.html#Nat.Partition.durfeeGenFun) is the length-weighted series of partitions with a given Durfee side. Cutting off the square ([`sum_filter_durfeeSize_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DurfeeGenFun.html#Nat.Partition.sum_filter_durfeeSize_eq)) reduces this series to bounded-part series, and any further statement sorted by Durfee size can start from it.
- **The graded structure of Young's lattice**, [`instGradeMinOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Covers.html#YoungDiagram.instGradeMinOrder), grades diagrams by their number of cells. The cover-pair count of Layer 4 is stated over it.
- **Multiplicity vectors**, [`sigmaPartitionEquivFinsupp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Multiplicity.html#TauCeti.sigmaPartitionEquivFinsupp), identify partitions with finitely supported multiplicity functions. The size of the partition with a given vector is already proved ([`fst_sigmaPartitionEquivFinsupp_symm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Multiplicity.html#TauCeti.fst_sigmaPartitionEquivFinsupp_symm)). This is the carrier for the products over part sizes.

### Roadmap coverage

- **Layer 2 is partial.** §2.3 is done.
  - In §2.1, the series of partitions with largest part `k` satisfies `f_k · (q; q)_k = q^k` ([`powerSeriesMk_card_filter_sup_eq_mul_qPochhammer`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/LargestPart.html#Nat.Partition.powerSeriesMk_card_filter_sup_eq_mul_qPochhammer)).
  - The rest of §2.1 was searched for and not found: the count `p_k(n)`, its recurrence and Euler's recurrence for `p(n)`.
  - The staircase bijection of §2.2 was not found either.
- **Layer 1 is partial.** The multiplicity-vector size and the counting form of "exactly `k` parts ↔ largest part `k`" are proved. The following were not found:
  - the multiplicities of the conjugate, `m_i(λ') = λ_i − λ_{i+1}`;
  - the conjugation bijections as equivalences;
  - the number of parts of a multiplicity vector;
  - `n(λ)` and Stanley's Proposition 1.8.3;
  - the products over part sizes of §1.2.
- **Layer 4 is partial.** The grading and both forms of the cover description are proved. The counts of addable cells and corners by distinct row lengths are missing, and so is the cover-pair bijection with its count `p(0) + ⋯ + p(n)`.
- **Layers 3 and 5 are untouched.**
  - Layer 3 has none of its targets: the order isomorphism between `L(k, j)` and the diagrams in a rectangle, transposition of a rectangle, and boundary words.
  - Layer 5 has no unimodality predicates, double partitions or V-partitions.

## The frontier

- **Partitions by number of parts (§2.1).** This needs `partsCount`, the recurrence `p_{k+1}(n+1) = p_k(n) + p_{k+1}(n − k)`, and the series identity for exactly `k` parts. The identity should follow from the largest-part series above and the conjugation count. Euler's recurrence remains too. For it, the inverse relation between the partition series and the Euler product is already in the tree ([`partCountGenFun_one_mul_pentagonalSeries`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/WeightedGenFun.html#Nat.Partition.partCountGenFun_one_mul_pentagonalSeries)).
- **The cover-pair count of Young's lattice (§4.1).** With the cover description done, what remains is counting `#addables` by distinct row lengths, and the bijection that deletes a row of length `d` and sends the pairs `(μ, addable cell)` onto the partitions of `0, …, n`.
- **Rows, columns and multiplicities (§1.1).** This needs the multiplicities of the conjugate, the bounded and exact conjugation equivalences, and `n(λ) = Σ_i i·rowLen i = Σ_j C(colLen j, 2)`.
- **Products over part sizes (§1.2).** Stanley's Proposition 1.8.1 in countably many variables, and Corollary 1.8.2 including factors with `0 ∉ S_i`, which Mathlib's `genFun` does not cover.
- **Rectangles and unimodal sequences (Layers 3 and 5).** Neither has begun. The related box shuffle is in the tree: its inversions are the cells of the diagram ([`boxShuffle_lt_boxShuffle_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxShuffle.html#YoungDiagram.boxShuffle_lt_boxShuffle_iff)). It is not the boundary word that §3.1 asks for.
