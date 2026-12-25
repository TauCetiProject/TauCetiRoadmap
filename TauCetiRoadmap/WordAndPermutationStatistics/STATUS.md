<!--tauceti-status:v1 {"roadmap":"WordAndPermutationStatistics","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"code and inversion table, q-multinomial coefficients, Rothe diagram; weak excedances of the fundamental word and Stirling counts of records","state":"partial"},{"id":"Layer 2","remaining":"descent classes α_n(S), β_n(S), excedances and the Eulerian EGF, Foata's bijection, periodic descent classes; §2.4 exists only as chain P-partition counts","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"0140529c8ecf6af5895f23f82396e3e6fe566c9a7ac41afbec27bfbf34a3331a","roadmap":"WordAndPermutationStatistics","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: WordAndPermutationStatistics

This file documents the status of the WordAndPermutationStatistics roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partly built. The descent statistics of words (§1.1) are complete, and the fundamental bijection with its records-to-cycles correspondence (§1.5) is in, but the code and inversion table, the q-multinomial coefficient and the Rothe diagram are not. Layers 2–4 have barely begun: the only thing present is a count of P-partitions of a labelled chain, from neighbouring work, which covers the counting part of §2.4.

### Named results

- **The fundamental bijection** — writing each cycle from its largest element, ordering the cycles by those elements and erasing parentheses is a bijection of `S_n`, whose inverse cuts a word before each record ([`Equiv.Perm.fundamentalBijection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/FundamentalBijection.html#Equiv.Perm.fundamentalBijection)).
- **Cycles are records of the fundamental word** — the number of left-to-right maxima of `σ̂` is the number of cycles of `σ`, fixed points included ([`Equiv.Perm.card_ltrMaxima_fundamentalWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/FundamentalBijection.html#Equiv.Perm.card_ltrMaxima_fundamentalWord)).
- **Standardization preserves descents** — a word and its standardization have the same descent set, so descent statistics of words with repeated letters reduce to permutations ([`TauCeti.descentSet_standardize`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent.html#TauCeti.descentSet_standardize)).
- **Complement and reversal of descents** — reading an injective word backwards sends its non-descents `j` to the descents `n − 2 − j`, and complementing the letters replaces the major index `m` by `C(n, 2) − m` ([`TauCeti.descentSet_comp_rev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent.html#TauCeti.descentSet_comp_rev), [`TauCeti.maj_descentSet_toDual_comp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent.html#TauCeti.maj_descentSet_toDual_comp)).
- **MacMahon's theorem on inversions of rearrangements** — already in Tau Ceti, outside this roadmap's files: it computes `Σ q^inv` over the rearrangements of a word, in a q-factorial form, but not as the roadmap's `qMultinomial` ([`TauCeti.sum_pow_card_inversions_comp`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Rearrangement.html#TauCeti.sum_pow_card_inversions_comp)).

### Notable definitions and infrastructure

- **The descent subset** — Stanley's one-indexed descent set `D(w) ⊆ {1, …, n − 1}`. All of Layer 2's descent classes `α_n(S)`, `β_n(S)` and the cd-index monomials `u_S` are to be stated in terms of it ([`TauCeti.descentSubset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent.html#TauCeti.descentSubset)).
- **Records of words** — left-to-right maxima and minima, invariant under strictly monotone relabelling. The minima are what §4.2 needs to read the children of the root of an increasing tree ([`TauCeti.ltrMaxima`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Records.html#TauCeti.ltrMaxima)).
- **Standardization** — the permutation ranking `(w j, j)` lexicographically, together with its invariance under strictly monotone relabelling ([`Tuple.standardize`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Standardize.html#Tuple.standardize)).

### Roadmap coverage

- **Layer 1** is partial.
  - §1.1 is done.
  - §1.5 is done except for the weak-excedance identity `n − des(σ̂) = wexc(σ)`, the count of inversion tables by zero entries, and the count of permutations by records. That count is one step away by way of [`Nat.card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst).
  - §§1.2–1.4 have not begun: the index shows no Lehmer code, no inversion table, no `qMultinomial` and no Rothe diagram.
- **Layer 2** is partial only in a weak sense. The number of P-partitions of a labelled chain with `d` descents ([`TauCeti.natCard_isPPartition_eq_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/Chain.html#TauCeti.natCard_isPPartition_eq_choose)) is the compatible-function count of §2.4 in P-partition language. Nothing else is there: no `α_n(S)` or `β_n(S)`, no excedances, no Foata map, no periodic descent classes.
- **Layer 3** is untouched. The supplier's count of the `132`-avoiders by Catalan numbers ([`TauCeti.card_avoids_132`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/PatternAvoidance.html#TauCeti.card_avoids_132)) exists, but neither the Dyck-path bijection for `2 1 0` nor the code bijection for `0 2 1` does.
- **Layer 4** is untouched: there are no increasing trees, min-max trees or cd-index of `S_n`.

## The frontier

- **Excedances via the fundamental word** — prove `n − des(σ̂) = wexc(σ)`. Together with the existing Eulerian numbers this gives §2.2's excedance counts directly.
- **Records counted by Stirling numbers** — transport [`Nat.card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst) along the fundamental bijection to count permutations with `k` records as `c(n, k)`.
- **Code and inversion table (§1.2)** — define `lehmerCode` and `inversionTable`, and prove the equivalence `S_n ≃ Π i, Fin (n − i)` with `inv` as the sum of the table. The Rothe diagram (§1.4) and Layer 3's `0 2 1` bijection both wait on this.
- **The q-multinomial coefficient (§1.3)** — define `qMultinomial` on lists, multisets and finsupps, and derive MacMahon's identity in that form. The rearrangement theorem already in Tau Ceti should give most of the content.
- **Descent classes (§2.1)** — define `α_n(S)` and `β_n(S)` on the descent subset and prove the multinomial formula for `α_n(S)`. Periodic descent classes (§2.5) and the cd-index (§4.4) both start here.
