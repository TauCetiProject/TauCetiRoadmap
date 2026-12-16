<!--tauceti-status:v1 {"roadmap":"StableRegularity","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"special trees and the tree bound: no special tree of height 2^(k+2) − 2 without the k-order property (§0.2)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"ca4975bb36c877541494371481ce2b7c8af4219195ef3c7cb95096c4f46bafba","roadmap":"StableRegularity","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: StableRegularity

This file documents the status of the StableRegularity roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are in place: the order property, half-graphs and the trace bound (Layer 1) are proved. Special trees and the tree bound, the remaining half of Layer 0, have not begun. Nothing has landed for goodness and excellence, extraction, splitting, assembly or the regular form, so the stable regularity lemma itself is still out of reach.

### Named results

- **The trace bound (Malliaris-Shelah, Claim 2.6)** — in a graph without the `k`-order property, a finite vertex set `A` has at most `∑ i < k, C(#A, i)` neighbourhood traces, counting traces realised by any vertex of the whole graph; this is slightly sharper than the roadmap's `∑ i ≤ k` ([`SimpleGraph.card_neighborTraces_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#SimpleGraph.card_neighborTraces_le)).
- **Stability bounds the VC dimension of traces** — without the `k`-order property, the neighbourhood traces on a finite set have VC dimension less than `k`, because a shattered set produces a half-graph ([`SimpleGraph.vcDim_neighborTraces_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#SimpleGraph.vcDim_neighborTraces_lt)).
- **The Sauer-Shelah lemma relative to a finite set** — a family of subsets of a finite set `A`, in any ambient type, shatters at most `∑ i ≤ vcDim, C(#A, i)` sets. This removes the need to pass to the subtype `↥A` ([`Finset.card_shatterer_le_sum_vcDim_of_forall_subset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/Shatter.html#Finset.card_shatterer_le_sum_vcDim_of_forall_subset)).

### Notable definitions and infrastructure

- **The order property** — Malliaris-Shelah's Definition 2.3, with repeated vertices allowed. It is antitone in `k` and passes from induced subgraphs and along embeddings, and the README's small cases check out: the `1`-order property means a vertex and the `2`-order property means an edge ([`SimpleGraph.HasOrderProperty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#SimpleGraph.HasOrderProperty)).
- **The half-graph** — the graph on `Fin k ⊕ Fin k` with `inl i ~ inr j` exactly when `i < j`, which has the `k`-order property. It is the obstruction that the whole roadmap is about ([`TauCeti.halfGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/OrderProperty.html#TauCeti.halfGraph)).
- **Neighbourhood traces** — the family of subsets `{a ∈ A | b ~ a}` of a finite set `A`, for `b` ranging over all of `V`. The splitting lemma of Layer 4 will union-bound over this family ([`SimpleGraph.neighborTraces`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Basic.html#SimpleGraph.neighborTraces)).

### Roadmap coverage

Layer 1 is done. Layer 0 is partial: §0.1 (the order property and half-graphs) is done, while §0.2 (special trees and the tree bound `2^(k+2) − 2`) has not begun, and the tree index holds no special-tree declarations. Layers 2 through 6 are untouched: the tree index holds no good, excellent or uniform sets, no extraction or sampling estimates, and no stable regularity statement.

## The frontier

- **Special trees and the tree bound (§0.2)** — define special trees with leaves in a given set and prove that a graph without the `k`-order property has no special tree of height `2^(k+2) − 2`, following the Notes' Fact 1.7(1) and Hodges' Lemma 6.7.9. This uses only §0.1, and Layer 3 and the part-count bounds depend on it.
- **Good, excellent and uniform sets (§§2.1–2.2)** — votes, the three definitions, the fact that excellent and good sets form uniform pairs, and the bridge from `η`-good to `δ`-excellent when `η ≤ δ(1 − 2δ)`. This needs only Mathlib's finsets and can proceed in parallel with §0.2.
- **Sampling without replacement (§4.1)** — the tail bound for uniform `s`-subsets, obtained by conditioning an independent sample and applying Tau Ceti's bounded-differences inequality. It is independent of the graph theory.
- **Prescribed-size extraction (§3.1)** — the tree argument giving `1/q`-good subsets of prescribed sizes. Its proof sketch is in `Suggested.lean`, but it waits on §0.2 and §2.1.
- **The splitting lemma (§4.2)** — this can now draw on the trace bound, but it still needs §§2.1–2.2 and §4.1.
