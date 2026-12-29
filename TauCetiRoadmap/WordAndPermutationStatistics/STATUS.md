<!--tauceti-status:v1 {"roadmap":"WordAndPermutationStatistics","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"trees by root degree as c(n,k); complete trees as E_(2n+1); (1,2)-trees and flips; min-max trees and the cd-index of S_n","state":"partial"}],"readme_sha":"0140529c8ecf6af5895f23f82396e3e6fe566c9a7ac41afbec27bfbf34a3331a","roadmap":"WordAndPermutationStatistics","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: WordAndPermutationStatistics

This file documents the status of the WordAndPermutationStatistics roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done: the statistics of words and permutations, the descent classes, Foata's bijection with MacMahon's theorems, compatible functions, periodic descent classes and the Catalan avoiders. Layer 4 has its first two sections except for two final counts. The (1,2)-trees with flips, the min-max trees and the cd-index of `S_n` have not begun.

### Named results

- **Foata's theorem** — Foata's bijection of `S_n` turns the major index into the number of inversions and preserves inverse descent sets. So inv, maj and imaj are pairwise symmetrically distributed ([`Equiv.Perm.card_univ_inversions_foataBijection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#Equiv.Perm.card_univ_inversions_foataBijection), [`TauCeti.card_filter_inversions_maj_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#TauCeti.card_filter_inversions_maj_comm)).
- **MacMahon's theorems for words with given letters** — over the words of content `M`, both `q^inv` and `q^maj` sum to the Gaussian multinomial coefficient of `M` ([`TauCeti.sum_wordsOfContent_pow_card_inversions`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WordsOfContent/MacMahon.html#TauCeti.sum_wordsOfContent_pow_card_inversions), [`TauCeti.sum_wordsOfContent_pow_maj_descentSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WordsOfContent/MacMahon.html#TauCeti.sum_wordsOfContent_pow_maj_descentSet)).
- **Catalan counts of the 321- and 132-avoiders** — lattice paths map the 321-avoiders bijectively onto Dyck words. The Lehmer code maps the 132-avoiders onto the partitions inside the staircase and carries inversions to partition size ([`TauCeti.card_avoids_321`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Avoids321.html#TauCeti.card_avoids_321), [`TauCeti.sum_avoids_132_pow_card_inversions`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/StaircasePartition.html#TauCeti.sum_avoids_132_pow_card_inversions)).
- **The generating function of periodic descent classes** — for every `k ≥ 1`, the exponential series of `β_(kn)({k, 2k, …})` is the inverse of `Σ (−1)^n x^(kn)/(kn)!` ([`TauCeti.egf_betaDescent_mul_egf_neg_one_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Periodic.html#TauCeti.egf_betaDescent_mul_egf_neg_one_pow)).
- **Permutations as trees** — `S_n` is in bijection with the increasing binary trees on `Fin n` and with the increasing trees on `0, …, n`. In each model the Eulerian numbers count a tree statistic: vertices with a left child in the first, endpoints in the second ([`TauCeti.permEquivIncreasingBinaryTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Binary.html#TauCeti.permEquivIncreasingBinaryTrees), [`TauCeti.card_filter_increasingTrees_card_eq_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Unordered.html#TauCeti.card_filter_increasingTrees_card_eq_eulerianNumber)).

### Notable definitions and infrastructure

- **The Rothe diagram** — it records the inversions of a permutation as cells. Its rows give the code, its columns the inversion table, and it determines the permutation. This is what makes the 132-avoiders a matter of partition shapes ([`Equiv.Perm.rotheDiagram`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RotheDiagram.html#Equiv.Perm.rotheDiagram)).
- **Compatible functions** — every function `Fin n → T` is compatible with exactly one permutation, its descending stable sort. This splits all functions into chain P-partitions, which gives both of Stanley's generating functions and the decomposition of a poset's P-partitions over its linear extensions ([`TauCeti.sigmaIsCompatibleEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/CompatibleFunction.html#TauCeti.sigmaIsCompatibleEquiv)).
- **Descent classes of words with repeated letters** — `α_M`, `β_M` and the multiset Eulerian polynomial come with inclusion–exclusion. Standardization reduces each to permutations whose inverse descents lie where the sorted word goes up, which is the form LabelledPosetsAndRankSelection consumes ([`Multiset.betaDescent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WordsOfContent/DescentClass.html#Multiset.betaDescent)).

### Roadmap coverage

- **Layers 1–3 are done.** The two items the previous snapshot listed as missing from §1.3, MacMahon's identity as a Gaussian multinomial and the standardization bijection onto permutations with inverse descents in `B_M`, are in the index ([`TauCeti.bijOn_standardize_wordsOfContent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WordsOfContent/Standardize.html#TauCeti.bijOn_standardize_wordsOfContent)), as is §2.3's multiset form for maj.
- **Layer 4 is partial.**
  - §4.1 is done except for one step: complete trees are counted as alternating permutations, not yet as `E_(2n+1)`.
  - §4.2 is done except for the count of trees by root degree as `c(n, k)`.
  - §§4.3–4.4 are untouched.

## The frontier

- **Increasing trees by root degree (§4.2)** — the root's children are exactly the left-to-right minima ([`Equiv.Perm.card_filter_increasingTree_eq_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Unordered.html#Equiv.Perm.card_filter_increasingTree_eq_zero)), and [left-to-right minima are counted by `c(n, k)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Records.html#Nat.card_filter_card_ltrMinima_eq_stirlingFirst). Only the transport along the tree bijection remains.
- **Complete trees and the Euler numbers (§4.1)** — the count of complete trees in `I_(2n+1)` as the number of alternating permutations exists. What remains is to equate that number with the zigzag number `E_(2n+1)`, using ClassicalArithmeticCompletion 2.29. I did not find that supplier theorem by searching the index.
- **Increasing (1,2)-trees and flips (§4.3)** — nothing yet. This needs the recurrence `2 f(n+1) = 2 f(n) + Σ C(n, k) f(k) f(n − k)`, `f(n) = E_n`, and the bijection from flip classes of `I_n` to (1,2)-trees. It depends on the same Euler-number supplier.
- **Min-max trees and the cd-index of `S_n` (§4.4)** — nothing yet. This means the trees `M(x)`, the commuting involutions `ψ_i` and `θ(Φ_n) = Ψ_n`, ending in the bound `β_n(S) ≤ E_n`. The ab-word machinery of EulerianPosetsAndCdIndex is available ([`TauCeti.abWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/AbIndex.html#TauCeti.abWord)). Uniqueness should come from that roadmap's §3.2.
