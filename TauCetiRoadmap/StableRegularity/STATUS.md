<!--tauceti-status:v1 {"roadmap":"StableRegularity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the exponential tail of §4.1 via bounded differences, and the splitting lemma §4.2 into equal (η + γ)-good blocks","state":"partial"},{"id":"Layer 5","remaining":"balanced redistribution §5.1, the stable regularity lemma §5.2 and the part bound §5.3; repeated extraction already gives step 1","state":"untouched"},{"id":"Layer 6","remaining":"uniform pairs are ε-regular (§6.1) and Conclusion 5.19 (§6.2)","state":"untouched"}],"readme_sha":"ca4975bb36c877541494371481ce2b7c8af4219195ef3c7cb95096c4f46bafba","roadmap":"StableRegularity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StableRegularity

This file documents the status of the StableRegularity roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 through 3 are done: the order property, special trees and the tree bound, the trace bound, good and excellent sets with the bridge between them, and prescribed-size extraction. Layer 4 is partial, with the conditioning step of the sampling estimate in place but neither its exponential tail nor the splitting lemma. The assembly and the regular form, and so the stable regularity lemma itself, have not begun.

### Named results

- **The tree bound** — a graph without the `k`-order property has no special tree of height `2^k − 1`, sharper than the roadmap's `2^(k+2) − 2`, because a tree of that height yields the `k`-order property ([`SimpleGraph.not_hasSpecialTree_of_not_hasOrderProperty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpecialTree.html#SimpleGraph.not_hasSpecialTree_of_not_hasOrderProperty)).
- **The trace bound (Malliaris-Shelah, Claim 2.6)** — without the `k`-order property a finite set `A` carries at most `∑ i < k, C(#A, i)` neighbourhood traces, realised by vertices of the whole graph; this is slightly sharper than the roadmap's `∑ i ≤ k` ([`SimpleGraph.card_neighborTraces_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#SimpleGraph.card_neighborTraces_le)).
- **The bridge from goodness to excellence** — on a nonempty vertex type every `η`-good set is `δ`-excellent once `η ≤ δ(1 − 2δ)`. This is how the repaired route reaches excellence without the false Claim 5.13(3) ([`SimpleGraph.IsGood.isExcellent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Excellent.html#SimpleGraph.IsGood.isExcellent)).
- **Extraction (Malliaris-Shelah, Claim 5.4, in goodness form)** — in a graph with no special tree of height `t` with leaves in the set, the tree argument produces `1/q`-good subsets of the prescribed sizes `q^j s`, `j < t` ([`SimpleGraph.exists_isGood_of_not_hasSpecialTreeIn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Extraction.html#SimpleGraph.exists_isGood_of_not_hasSpecialTreeIn)). Iterated, it partitions all but fewer than `q^(t−1) s` vertices into such parts, the first step of §5.2 ([`SimpleGraph.exists_finpartition_isGood_of_not_hasSpecialTreeIn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Extraction.html#SimpleGraph.exists_finpartition_isGood_of_not_hasSpecialTreeIn)).
- **Fixed-size sampling against Bernoulli sampling** — when `s` is a mode of the binomial law of `#P` trials at rate `p`, the number of `s`-subsets of `P` with a property is at most `(#P + 1) C(#P, s)` times its probability under independent sampling at rate `p`: the conditioning step of §4.1 ([`TauCeti.card_filter_powersetCard_le_mul_sum_pow_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/FixedSizeSampling.html#TauCeti.card_filter_powersetCard_le_mul_sum_pow_mul_pow)).

### Notable definitions and infrastructure

- **Special trees** — Definition 2.11, with leaves in a prescribed set and internal nodes anywhere. The recursive description, a root with two subtrees split by adjacency, is what drives the extraction argument ([`SimpleGraph.HasSpecialTreeIn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpecialTree.html#SimpleGraph.HasSpecialTreeIn)).
- **Good sets** — every vertex of the graph has a vote on the set at tolerance `η`. Excellence and uniform pairs are built on the same disagreement sets, and an excellent set forms a uniform pair with every good set, so pairwise uniformity of the final partition will come for free ([`SimpleGraph.IsGood`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Excellent.html#SimpleGraph.IsGood)).
- **The order property and the half-graph** — Definition 2.3 with repeated vertices allowed, and the half-graph on `Fin k ⊕ Fin k` that witnesses it ([`SimpleGraph.HasOrderProperty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#SimpleGraph.HasOrderProperty)).

### Roadmap coverage

Layers 0, 1, 2 and 3 are done, with the README's sanity checks for small heights and singletons included. Layer 4 is partial: §4.1 has the reduction from fixed-size to independent sampling but not the exponential bound `(n + 1) exp(−2γ²n/r²) C(n, s)`, and the splitting lemma of §4.2 is absent. Layers 5 and 6 are untouched: the tree index holds no balanced redistribution (§5.1), no stable regularity statement, and no passage from uniform pairs to Mathlib's `ε`-uniformity. The repeated extraction already supplies step 1 of §5.2's route.

## The frontier

- **The exponential sampling tail (§4.1)** — combine the fixed-size-to-Bernoulli reduction with Tau Ceti's bounded-differences inequality to bound the `s`-subsets meeting `E` in at least `(η + γ)s` points. Both ingredients are in the tree.
- **The splitting lemma (§4.2)** — split a large `η`-good set into `r` equal `(η + γ)`-good blocks by a union bound over the traces. The trace bound is ready; this waits on the §4.1 tail.
- **Uniform pairs are regular (§6.1)** — from `(u, u)`-uniformity with `u ≤ ε²/2` to Mathlib's `ε`-uniformity and the density dichotomy on large subsets. This needs only Layer 2 and can proceed now.
- **Balanced redistribution (§5.1)** — absorbing a small leftover set `L` into an `η`-good set `B` keeps it `(η + #L/#B)`-good. This needs only Layer 2, and the union lemma for disagreement sets is already there.
- **The stable regularity lemma (§§5.2–5.3)** — extraction, splitting, redistribution and the bridge, with the threshold `N(k, ε)` and the part count `2(8/ε)^t`. It waits on §4.2 and §5.1.
