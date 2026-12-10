<!--tauceti-status:v1 {"roadmap":"SymmetricChainDecompositions","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the upper bound D(n) ≤ 3^C(n, ⌊n/2⌋) of Hansel's theorem, via the complement property and the Boolean decomposition","state":"partial"}],"readme_sha":"c807f7ae45afff854fa6d16e48f245773af801a18f128af4fb7527ca7035bbae","roadmap":"SymmetricChainDecompositions","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SymmetricChainDecompositions

This file documents the status of the SymmetricChainDecompositions roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done: the abstract theory of symmetric chain decompositions, the de Bruijn–Tengbergen–Kruyswijk decomposition of products of chains with its Sperner consequences, and Sperner's theorem for divisors. Layer 4 is partial. Dedekind numbers, the lower half of Hansel's inequality and Hansel's complement property are in place, but the upper bound `D(n) ≤ 3^C(n, ⌊n/2⌋)` is not.

### Named results

- **The de Bruijn–Tengbergen–Kruyswijk theorem**: the explicit hook construction is a symmetric chain decomposition of every finite product of chains `{0,…,t₁} × ⋯ × {0,…,tₙ}` ([`isSymmetricChainDecomposition_deBruijnTengbergenKruyswijk`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/ProductOfChains.html#TauCeti.isSymmetricChainDecomposition_deBruijnTengbergenKruyswijk)). It is transported to arbitrary finite index types, and it gives the Sperner, symmetry, unimodality and strong Sperner properties for products (`card_le_of_isAntichain_piFin` and its neighbours).
- **The strong Sperner property**: in any finite graded order with a symmetric chain decomposition, a family with no chain of `k + 1` elements is no larger than the `k` largest rank levels ([`card_le_sum_of_forall_isChain`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Sperner.html#Finpartition.IsSymmetricChainDecomposition.card_le_sum_of_forall_isChain)).
- **Sperner's theorem for divisors**: a set of divisors of `m`, none dividing another, has at most as many elements as the divisors `d` with `Ω(d) = ⌊Ω(m)/2⌋`. It holds for every `m`, including `0` ([`IsAntichain.sperner_divisors`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Divisors.html#IsAntichain.sperner_divisors)).
- **Hansel's complement property**: for consecutive members `A ⊂ B ⊂ C` of a chain of the Boolean decomposition, `A ∪ (C \ B)` lies in a chain with two fewer elements ([`CovBy.card_part_booleanDecomposition_union_sdiff`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Hansel.html#CovBy.card_part_booleanDecomposition_union_sdiff)). As the roadmap points out, this is specific to this decomposition and does not hold for every symmetric chain decomposition.
- **The lower half of Hansel's inequality**: `2^C(n, ⌊n/2⌋) ≤ D(n)`, because every subset of the middle level is an antichain (`two_pow_choose_le_dedekind`).

### Notable definitions and infrastructure

- **Symmetric chain decompositions** ([`Finpartition.IsSymmetricChainDecomposition`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Basic.html#Finpartition.IsSymmetricChainDecomposition)): a finite partition into saturated chains whose ends have grades adding up to the total rank. Every Sperner-type statement in the roadmap is derived from this one hypothesis. A transport lemma moves decompositions along grade-preserving order isomorphisms.
- **The Boolean decomposition** ([`booleanDecomposition`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Boolean.html#TauCeti.booleanDecomposition)): a fixed decomposition of the subsets of `{0,…,n−1}`, not just the existence of one. Hansel's counting argument needs this, since it depends on the exact shape of the chains.
- **Dedekind numbers** (`dedekind`): the number of monotone Boolean functions of `n` variables. They come with bijections to antichains and to up-sets, the values for `n ≤ 4`, and a [recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Dedekind.html#TauCeti.dedekind_succ) through pairs `g ≤ h` of monotone functions in one fewer variable.

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 covers the definition, the basic API, symmetry, unimodality, the count of parts and the strong Sperner property. Layer 2 covers the grading of products, the hook decomposition, the de Bruijn–Tengbergen–Kruyswijk decomposition with its consequences, and the Boolean decomposition. Layer 3 covers Sperner's theorem for divisors. Layer 4 is partial: 4.1 and 4.2 are done, and only the lower bound of 4.3 is proved. Two items behind these layers are not visible as public declarations in the documentation: the general Sperner antichain bound of 1.2 for an arbitrary graded order (it is the case `k = 1` of the strong Sperner property, and the product version is stated) and the divisor order isomorphism of 3.1. They may be private.

## The frontier

- **Hansel's upper bound** `D(n) ≤ 3^C(n, ⌊n/2⌋)`: process the chains of the Boolean decomposition in order of increasing size, and use the complement property to show that each new chain allows at most three extensions of a monotone function. The count of chains, `C(n, ⌊n/2⌋)`, is already available ([`card_parts_booleanDecomposition`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Boolean.html#TauCeti.card_parts_booleanDecomposition)). This is the only remaining headline theorem of the roadmap.
- **Hansel's theorem as a single statement**: once the upper bound lands, combine it with the existing lower bound into the two-sided inequality the roadmap names.
- **Recovering Mathlib's Sperner theorem**: the check of 2.5, deriving `IsAntichain.sperner` from the product-of-chains bound through the Boolean decomposition, does not appear as a declaration in the documentation. It is a sanity check rather than a milestone.
