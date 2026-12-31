<!--tauceti-status:v1 {"roadmap":"StableRegularity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"ca4975bb36c877541494371481ce2b7c8af4219195ef3c7cb95096c4f46bafba","roadmap":"StableRegularity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: StableRegularity

This file documents the status of the StableRegularity roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit is reached. Malliaris and Shelah's stable regularity lemma (Theorem 5.18) and its regular form (Conclusion 5.19) are proved, with the polynomial part bounds the roadmap targeted, and every layer from the order property to the regular form is done. What the roadmap does not attempt remains open: an explicit size threshold, and the paper's §§3–4.

### Named results

- **The stable regularity lemma** — for every `k` and `0 < ε < 1/2` there is `M` such that, in every graph without the `k`-order property, every finite vertex set has an equipartition into at most `M` parts, each `ε`-excellent, with every pair of parts `ε`-uniform ([`SimpleGraph.exists_isEquipartition_isExcellent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Stable.html#SimpleGraph.exists_isEquipartition_isExcellent)). For sufficiently large sets containing the leaves of no special tree of height `t` and `ε ≤ 1/4`, the same construction gives fewer than `2(8/ε)^t` parts ([`SimpleGraph.exists_isEquipartition_isExcellent_card_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Stable.html#SimpleGraph.exists_isEquipartition_isExcellent_card_lt)).
- **The regular form (Conclusion 5.19)** — the parts can moreover be taken pairwise `ε`-regular in Mathlib's sense, with every pair of large subsets of two parts of density below `ε` or above `1 − ε` ([`SimpleGraph.exists_isEquipartition_isUniform`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Stable.html#SimpleGraph.exists_isEquipartition_isUniform)). For `ε ≤ 2/5` the bounded version has fewer than `2(4/ε)^(2t)` parts ([`SimpleGraph.exists_isEquipartition_isUniform_card_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Stable.html#SimpleGraph.exists_isEquipartition_isUniform_card_lt)).
- **The splitting lemma** — in a graph without the `k`-order property, a large `η`-good set with `r ∣ #P` splits into `r` equal blocks, each `(η + γ)`-good ([`SimpleGraph.exists_isEquipartition_isGood`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Splitting.html#SimpleGraph.exists_isEquipartition_isGood)). It replaces the paper's Claim 5.13(3), which is false as stated; a ten-vertex counterexample is checked in the examples.
- **Sampling without replacement** — at most `(n + 1) exp(−2γ²n/r²) C(n, s)` of the `s`-subsets of an `n`-set, `s = n/r`, meet a set of at most `ηn` points in `(η + γ)s` or more of them ([`TauCeti.card_filter_powersetCard_div_le_mul_exp_mul_choose`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/Concentration.html#TauCeti.card_filter_powersetCard_div_le_mul_exp_mul_choose)). This is the probabilistic step of the repaired route: conditioning an independent sample on its size, together with an `exp(−2t²/n)` tail for the independent count.
- **The bridge from goodness to excellence** — on a nonempty vertex type every `η`-good set is `δ`-excellent once `η ≤ δ(1 − 2δ)`, which lets the whole construction carry goodness and prove excellence once, on the finished parts ([`SimpleGraph.IsGood.isExcellent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Excellent.html#SimpleGraph.IsGood.isExcellent)).

### Notable definitions and infrastructure

- **Good sets** — every vertex of the graph has a vote on the set at tolerance `η`. Excellence and uniform pairs are built on the same disagreement sets, so pairwise uniformity of the final partition follows from excellence ([`SimpleGraph.IsGood`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/Excellent.html#SimpleGraph.IsGood)).
- **Special trees** — Definition 2.11, with leaves in a prescribed set and internal nodes anywhere. They drive extraction, and the tree bound shows that height `2^k − 1` is excluded without the `k`-order property ([`SimpleGraph.HasSpecialTreeIn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpecialTree.html#SimpleGraph.HasSpecialTreeIn)).
- **Independent sampling of a finite set** — the product of Bernoulli measures selecting each element with probability `p`, with its singleton masses and a concentration bound for the count. This is what the sampling estimate conditions on ([`Finset.bernoulliPi`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Bernoulli/Subset.html#Finset.bernoulliPi)).

### Roadmap coverage

All seven layers are done. Layers 0–3 supply the order property, special trees with a tree bound sharper than planned (height `2^k − 1` against `2^(k+2) − 2`), the trace bound, good and excellent sets with the bridge, and prescribed-size extraction. Layer 4 has both the exponential sampling tail of §4.1 and the splitting lemma of §4.2, with its excellent-block corollary. Layer 5 has balanced redistribution (§5.1), the stable regularity lemma for sets of every size (§5.2) and the part bound `2(8/ε)^t` (§5.3). Layer 6 has Claim 5.17, that uniform pairs are regular and satisfy the density dichotomy ([`SimpleGraph.IsUniformPair.isUniform`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Regularity/RegularPair.html#SimpleGraph.IsUniformPair.isUniform)), together with Conclusion 5.19 and its bound `2(4/ε)^(2t)`.

## The frontier

- **An explicit size threshold** — the bounded forms hold beyond an existential `N`, and the all-sizes forms take `M` to be the larger of the part bound and `N`. The README notes that the calculation gives no polynomial estimate for `N`, so this is an open quantitative question, not a roadmap target.
- **Bounds stated in `k`** — the part bounds are stated in the tree height `t`; the tree bound supplies `t = 2^k − 1`. The tree index holds no separate theorem giving the bound directly as a function of `k`.
- **Beyond §5** — the paper's §§3–4, on partitions whose number of parts grows with the graph and on the dependent case, are outside this roadmap's scope. No downstream consumer is listed, and the Regularity roadmap's Szemerédi-type results are related to this one but do not use it.
