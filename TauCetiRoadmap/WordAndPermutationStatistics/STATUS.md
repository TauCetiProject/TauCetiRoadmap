<!--tauceti-status:v1 {"roadmap":"WordAndPermutationStatistics","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rothe diagram; MacMahon's identity as a qMultinomial and the B_M standardization bijection; c(n,k) counts of inversion tables by zeros and of records","state":"partial"},{"id":"Layer 2","remaining":"multiset classes α_M, β_M and Eulerian polynomial; Σ q^maj over words of given content; compatible functions beyond chain P-partitions; periodic descent classes","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"peak/valley children and complete trees by E_(2n+1) in §4.1; recursive trees, (1,2)-trees and flips, min-max trees and the cd-index of S_n","state":"partial"}],"readme_sha":"0140529c8ecf6af5895f23f82396e3e6fe566c9a7ac41afbec27bfbf34a3331a","roadmap":"WordAndPermutationStatistics","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: WordAndPermutationStatistics

This file documents the status of the WordAndPermutationStatistics roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core statistics of `S_n` are in place: descents, inversions, the code, excedances, the major index, Foata's bijection and the descent classes `α_n(S)`, `β_n(S)`. Layers 1 and 2 still lack their multiset versions, the Rothe diagram and several smaller counts. Layer 4 has its first section only in part, and Layer 3 has not begun.

### Named results

- **Foata's theorem** — Foata's bijection of `S_n` sends the major index of a permutation to the number of inversions of its image. It preserves inverse descent sets, so inv, maj and imaj are pairwise symmetrically distributed ([`Equiv.Perm.card_univ_inversions_foataBijection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#Equiv.Perm.card_univ_inversions_foataBijection), [`TauCeti.card_filter_inversions_maj_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#TauCeti.card_filter_inversions_maj_comm)).
- **MacMahon's theorem on the major index** — summed over `S_n`, `q^maj` gives the q-factorial `[n]_q!` ([`TauCeti.sum_pow_maj_descentSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#TauCeti.sum_pow_maj_descentSet)).
- **The multinomial formula for descent classes** — the permutations with descents among the interior boundaries of a composition of `n` are counted by its multinomial coefficient ([`Composition.alphaDescent_eq_multinomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Class.html#Composition.alphaDescent_eq_multinomial)).
- **Excedances are Eulerian** — the permutations of `Fin n` with `k` excedances number `A(n, k)`. The proof reads weak excedances off the descents of the word produced by the [fundamental bijection](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/FundamentalBijection.html#Equiv.Perm.fundamentalBijection) ([`TauCeti.card_excedanceCount_eq_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Excedance.html#TauCeti.card_excedanceCount_eq_eulerianNumber)).
- **Permutations are increasing binary trees** — `σ ↦ T(σ)` is a bijection from `S_n` onto the increasing binary trees on `Fin n`, and the vertices with a left child count descents, so Eulerian numbers count these trees by left children ([`TauCeti.permEquivIncreasingBinaryTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Binary.html#TauCeti.permEquivIncreasingBinaryTrees)).

### Notable definitions and infrastructure

- **The Lehmer code and the inversion table as equivalences** — each identifies `S_n` with the sequences `a_i ≤ n − 1 − i`, and the inversion number is their sum. The Rothe diagram and Layer 3's `0 2 1` bijection build on this ([`Equiv.Perm.lehmerCodeEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LehmerCode.html#Equiv.Perm.lehmerCodeEquiv)).
- **The Gaussian multinomial coefficient** — defined on lists, multisets and finsupps, invariant under reordering, with the factorial form and the specialisation at `q = 1`. Every multiset q-count still to come lands here ([`List.qMultinomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Multinomial.html#List.qMultinomial)).
- **The Foata map on words** — defined on arbitrary lists. It already permutes the rearrangements of a word and turns maj into inv, so §2.3's multiset forms need no new bijection ([`List.foata`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Basic.html#List.foata)).

### Roadmap coverage

- **Layer 1** is partial.
  - §§1.1–1.2 are done.
  - §1.3 has the full qMultinomial API. Two things are missing: the standardization bijection onto permutations with inverse descents in `B_M`, and MacMahon's identity stated as a qMultinomial. Both ingredients for the latter exist: [`TauCeti.sum_pow_card_inversions_comp`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Rearrangement.html#TauCeti.sum_pow_card_inversions_comp) and [`TauCeti.prod_gaussianBinomial_eq_qMultinomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Multinomial.html#TauCeti.prod_gaussianBinomial_eq_qMultinomial).
  - §1.4, the Rothe diagram, has not begun.
  - §1.5 is done except for the two counts by `c(n, k)`: inversion tables by zero entries, and permutations by records.
- **Layer 2** is partial.
  - §2.1 is done for `S_n`. The multiset classes `α_M`, `β_M` and the multiset Eulerian polynomial are absent.
  - §2.2 is done, including the Eulerian exponential generating function with the denominator cleared.
  - §2.3 is done except for `Σ q^maj` over the words of a given content.
  - §2.4 exists only as the count of P-partitions of a labelled chain ([`TauCeti.natCard_isPPartition_eq_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/Chain.html#TauCeti.natCard_isPPartition_eq_choose)), with no compatible-function statements.
  - §2.5, periodic descent classes, has not begun.
- **Layer 3** is untouched. The Catalan count of `132`-avoiders ([`TauCeti.card_avoids_132`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/PatternAvoidance.html#TauCeti.card_avoids_132)) exists, but neither the Dyck-path bijection nor the code bijection does.
- **Layer 4** is partial.
  - §4.1 has the bijection, `#I_n = n!` and the Eulerian count by left children. It lacks the peak/valley description of children and the count of complete trees by `E_(2n+1)`.
  - §§4.2–4.4 have not begun: recursive trees, (1,2)-trees and flips, min-max trees and the cd-index of `S_n`.

## The frontier

- **Records counted by Stirling numbers (§1.5)** — combine the vanishing criterion for inversion-table entries with [`Nat.card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst) and the records-to-cycles correspondence. This counts tables by zeros and permutations by records as `c(n, k)`.
- **MacMahon's identity in qMultinomial form (§§1.3, 2.3)** — state `Σ q^inv = Finsupp.qMultinomial q M.toFinsupp` over the words of content `M` from the two existing ingredients. Transport it along the Foata map to get the same sum for maj.
- **The Rothe diagram (§1.4)** — define it from the inversions and prove that its row and column counts are the code and the inversion table. Layer 3's `0 2 1` bijection waits on this.
- **Periodic descent classes (§2.5)** — the multinomial formula and subset inversion for `β_n` are both in, so only the power-series bookkeeping remains.
- **The rest of §4.1** — classify the children of each vertex of `T(σ)` by double rises, double falls, peaks and valleys, then count complete trees by `E_(2n+1)`. Recursive trees (§4.2) can start in parallel.
