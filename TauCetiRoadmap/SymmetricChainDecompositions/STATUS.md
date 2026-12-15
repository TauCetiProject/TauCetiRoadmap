<!--tauceti-status:v1 {"roadmap":"SymmetricChainDecompositions","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"c807f7ae45afff854fa6d16e48f245773af801a18f128af4fb7527ca7035bbae","roadmap":"SymmetricChainDecompositions","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: SymmetricChainDecompositions

This file documents the status of the SymmetricChainDecompositions roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. That covers the abstract theory of symmetric chain decompositions, the de Bruijn–Tengbergen–Kruyswijk decomposition of products of chains, Sperner's theorem for divisors, and both bounds of Hansel's theorem on Dedekind numbers. What is left is small: a few statements the README describes that are not public declarations, chiefly the two halves of Hansel's inequality as one theorem.

### Named results

- **Hansel's theorem**: there are at most `3^C(n, ⌊n/2⌋)` monotone Boolean functions of `n` variables ([`dedekind_le_three_pow_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Dedekind.html#TauCeti.dedekind_le_three_pow_choose)), and at least `2^C(n, ⌊n/2⌋)` ([`two_pow_choose_le_dedekind`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Dedekind.html#TauCeti.two_pow_choose_le_dedekind)), because every subset of the middle level is an antichain.
- **The de Bruijn–Tengbergen–Kruyswijk theorem**: the explicit hook construction is a symmetric chain decomposition of every finite product of chains `{0,…,t₁} × ⋯ × {0,…,tₙ}` ([`isSymmetricChainDecomposition_deBruijnTengbergenKruyswijk`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/ProductOfChains.html#TauCeti.isSymmetricChainDecomposition_deBruijnTengbergenKruyswijk)). It gives the Sperner property, symmetry, unimodality and the strong Sperner property for products ([`card_le_of_isAntichain_piFin`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/ProductOfChains.html#TauCeti.card_le_of_isAntichain_piFin)).
- **The strong Sperner property**: in any finite graded order with a symmetric chain decomposition, a family with no chain of `k + 1` elements is no larger than the `k` largest rank levels ([`card_le_sum_of_forall_isChain`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Sperner.html#Finpartition.IsSymmetricChainDecomposition.card_le_sum_of_forall_isChain)).
- **Sperner's theorem for divisors**: a set of divisors of `m`, none dividing another, has at most as many elements as the divisors `d` with `Ω(d) = ⌊Ω(m)/2⌋`. This holds for every `m`, including `0` ([`IsAntichain.sperner_divisors`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Divisors.html#IsAntichain.sperner_divisors)).
- **Hansel's complement property**: if `A ⊂ B ⊂ C` are consecutive members of a chain of the Boolean decomposition, then `A ∪ (C \ B)` lies in a chain with two fewer elements ([`CovBy.card_part_booleanDecomposition_union_sdiff`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Hansel.html#CovBy.card_part_booleanDecomposition_union_sdiff)). The property is specific to this decomposition and fails for some others.

### Notable definitions and infrastructure

- **Symmetric chain decompositions** ([`Finpartition.IsSymmetricChainDecomposition`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Basic.html#Finpartition.IsSymmetricChainDecomposition)): every Sperner-type statement in the roadmap is derived from this one hypothesis. Decompositions can be moved along grade-preserving order isomorphisms.
- **The Boolean decomposition** ([`booleanDecomposition`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Boolean.html#TauCeti.booleanDecomposition)): one fixed decomposition of the subsets of an `n`-element set, not just a proof that one exists. Hansel's argument depends on the exact shape of its chains.
- **Hansel's counting argument in general form** ([`natCard_monotone_bool_le_three_pow_card_parts`](https://taucetiproject.org/docs/TauCeti/Order/SymmetricChainDecomposition/Hansel.html#Finpartition.natCard_monotone_bool_le_three_pow_card_parts)): for any partition of a finite order into chains in which every three consecutive elements of a chain have an element of a shorter chain between them, there are at most `3` to the power of the number of chains monotone Boolean functions. The upper bound for Dedekind numbers is this applied to the Boolean decomposition.

### Roadmap coverage

All four layers are done. Layer 1 covers the definition, its basic API, the count of parts, symmetry, unimodality and the strong Sperner property. Layer 2 covers the grading of products, the hook decomposition, the de Bruijn–Tengbergen–Kruyswijk decomposition with its consequences, and the Boolean decomposition. Layer 3 covers Sperner's theorem for divisors. Layer 4 covers Dedekind numbers with their antichain and up-set bijections, the values up to `D(4) = 168`, the complement property, and both bounds of Hansel's theorem. The index has no public declaration for three statements the README describes: the plain Sperner bound 1.2 for an arbitrary decomposition (the case `k = 1` of the strong Sperner property, which is stated for products), the divisor order isomorphism 3.1, and the two-sided form of 4.3. The first two may exist as private lemmas.

## The frontier

- **Hansel's theorem as one statement**: both inequalities are proved, but no declaration states `2^C(n, ⌊n/2⌋) ≤ D(n) ≤ 3^C(n, ⌊n/2⌋)` as a single result. This is a one-line combination.
- **The Sperner bound for an arbitrary decomposition**: a public corollary of the strong Sperner property at `k = 1`, matching the statement of 1.2 for any finite graded order with a symmetric chain decomposition.
- **Recovering Mathlib's Sperner theorem**: the check in 2.5, which derives `IsAntichain.sperner` from the product-of-chains bound through the Boolean decomposition, does not appear in the index. It is a sanity check rather than a milestone.
