<!--tauceti-status:v1 {"roadmap":"WordAndPermutationStatistics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.4: descent sets under ψ_i, class size 2^ι(σ), one alternating per class, θ(Φ_n) = Ψ_n with uniqueness, and the bound β_n(S) ≤ E_n","state":"partial"}],"readme_sha":"0140529c8ecf6af5895f23f82396e3e6fe566c9a7ac41afbec27bfbf34a3331a","roadmap":"WordAndPermutationStatistics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: WordAndPermutationStatistics

This file documents the status of the WordAndPermutationStatistics roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done. They cover the statistics of words and permutations, the descent classes, Foata's bijection with MacMahon's theorems, and the Catalan avoiders. Layer 4 is done through §4.3, so increasing binary trees, increasing trees, (1,2)-trees and flips are all in place. The min-max trees and the cd-index of `S_n` (§4.4) have their foundations, but none of the section's main theorems is proved yet.

### Named results

- **Foata's theorem**: Foata's bijection of `S_n` turns the major index into the number of inversions and preserves inverse descent sets, so inv, maj and imaj are pairwise symmetrically distributed ([`Equiv.Perm.card_univ_inversions_foataBijection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#Equiv.Perm.card_univ_inversions_foataBijection), [`TauCeti.card_filter_inversions_maj_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Foata/Perm.html#TauCeti.card_filter_inversions_maj_comm)).
- **Catalan counts of the 321- and 132-avoiders**: lattice paths map the 321-avoiders bijectively onto Dyck words. The Lehmer code maps the 132-avoiders onto the partitions inside the staircase and carries inversions to partition size ([`TauCeti.card_avoids_321`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Avoids321.html#TauCeti.card_avoids_321), [`TauCeti.sum_avoids_132_pow_card_inversions`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/StaircasePartition.html#TauCeti.sum_avoids_132_pow_card_inversions)).
- **The generating function of periodic descent classes**: for every `k ≥ 1`, the exponential series of `β_(kn)({k, 2k, …})` is the inverse of `Σ (−1)^n x^(kn)/(kn)!` ([`TauCeti.egf_betaDescent_mul_egf_neg_one_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Periodic.html#TauCeti.egf_betaDescent_mul_egf_neg_one_pow)).
- **Permutations as trees**: `S_n` is in bijection with the increasing binary trees on `Fin n` and with the increasing trees on `0, …, n`. Tree statistics then give Eulerian numbers, Stirling numbers `c(n, k)` (root degree) and zigzag numbers (complete trees) ([`TauCeti.permEquivIncreasingBinaryTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Binary.html#TauCeti.permEquivIncreasingBinaryTrees), [`Nat.card_filter_increasingTrees_card_eq_zero_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Unordered.html#Nat.card_filter_increasingTrees_card_eq_zero_eq_stirlingFirst)).
- **Flip classes are counted by the Euler numbers** (Stanley, EC1 Prop. 1.6.2): forgetting left and right is a bijection from the flip classes of increasing binary trees onto increasing (1,2)-trees, and there are `E_n` of each ([`TauCeti.natCard_increasingFlipClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/ParentFunction.html#TauCeti.natCard_increasingFlipClass), [`TauCeti.card_increasingOneTwoTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/OneTwo.html#TauCeti.card_increasingOneTwoTrees)).

### Notable definitions and infrastructure

- **Compatible functions**: every function `Fin n → T` is compatible with exactly one permutation. This splits all functions into chain P-partitions and gives both of Stanley's generating functions ([`TauCeti.sigmaIsCompatibleEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/CompatibleFunction.html#TauCeti.sigmaIsCompatibleEquiv)).
- **Min-max trees and the operators `ψ_i`**: the [min-max tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/MinMaxTree.html#List.minMaxTree) determines its word and has no left child without a right one. The operators [`ψ_i`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/MinMaxTree/Shift.html#Equiv.Perm.minMaxShift) are commuting involutions that preserve its shape. This is the combinatorial half of the cd-index of `S_n`.
- **The ab-index of `S_n` and the cd-expansion**: the [ab-index](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/SymmetricGroup.html#TauCeti.permAbIndex) is `Σ_S β_n(S) u_S`. A cd-word of weight `n − 1` [expands](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Expansion.html#TauCeti.cdSubst_prod_map_ι) into the words `u_S` whose `d`-positions lie in Stanley's set `ω(S)`. This is the algebraic half, ready to be matched against the trees.

### Roadmap coverage

- **Layers 1–3 are done**, including MacMahon's identities for words of given content and the standardization bijection.
- **Layer 4, §§4.1–4.3, are done.** The two gaps the previous snapshot named are closed:
  - [complete trees are counted by `E_(2n+1)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncreasingTree/Children.html#TauCeti.ncard_increasingBinaryTrees_isComplete_eq_zigzag);
  - increasing trees are counted by root degree as `c(n, k)`.
- **§4.4 is partial.** Done: the definition of `M(x)`, the shape-preserving commuting involutions `ψ_i`, the descent at a two-child vertex, the cd-word of a tree, `Ψ_n = Σ β_n(S) u_S`, and the `ω(S)` expansion. Missing: everything from the class size `2^ι(σ)` onward.

## The frontier

- **Descent sets under `ψ_i`**: what remains is `descentSet(ψ_i σ) = descentSet σ ∆ {i − 1, i}` at a vertex with two children, and `∆ {i}` at one with only a right child. With these, `ψ_i` fixes `σ` exactly when the vertex has no right child ([`Equiv.Perm.minMaxShift_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/MinMaxTree/Shift.html#Equiv.Perm.minMaxShift_eq_self_iff)), which together with commutation should give `#[σ] = 2^ι(σ)`.
- **`θ(Φ_σ)` as a class sum**: what remains is to identify the descent sets in a class with the sets `S` whose `ω(S)` contains the `d`-positions of `Φ_σ`. Both ends exist: the [`ω`-containment for min-max trees](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/MinMaxTree.html#Function.Injective.dPositions_cdWord_minMaxTree_subset_omegaSet) and the cd-expansion.
- **One alternating permutation per class, and `θ(Φ_n) = Ψ_n`**: neither is stated yet. For uniqueness of `Φ_n`, the [injectivity of cd-substitution](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Substitution.html#TauCeti.cdSubst_injective) is already in the index.
- **Stanley's bounds on `β_n(S)`**: the strict monotonicity in `ω(S)` and `β_n(S) ≤ E_n` are not stated. For the equality case, [the sets with largest `ω`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CdIndex/Expansion.html#Nat.omegaSet_eq_Ioo_iff) and [the count `E_n` at the odd set](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Andre.html#TauCeti.betaDescent_filter_odd_eq_zigzag) are already available.
