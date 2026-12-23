<!--tauceti-status:v1 {"roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"fd7df499de1f31f1d6492d1491cf9b3508624fd600884cf1e57ac4d7cc3fbdff","roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: CantorSetAndCompactMetricSpaces

This file documents the status of the CantorSetAndCompactMetricSpaces roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All nine theorems it owns are in the library: Brouwer's characterisation of Cantor space, the Alexandrov–Urysohn characterisation of Baire space, Sierpiński's characterisation of `ℚ`, and the universality theorems for Cantor and Baire space. What remains is some of the README's illustrative examples.

### Named results

- **Brouwer's theorem** — a space is homeomorphic to Cantor space `ℕ → Bool` exactly when it is nonempty, compact, metrizable, totally disconnected and has no isolated points ([`nonempty_homeomorph_cantor_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff)). For subsets of the real line, these conditions become nonempty, compact and perfect with empty interior ([`nonempty_homeomorph_cantor_iff_of_real`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff_of_real)).
- **The Alexandrov–Urysohn theorem** — a space is homeomorphic to Baire space `ℕ → ℕ` exactly when it is a nonempty zero-dimensional Polish space in which every compact set has empty interior ([`nonempty_homeomorph_baire_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/NatNat/Characterization.html#TauCeti.nonempty_homeomorph_baire_iff)).
- **The irrationals as Baire space** — the irrational numbers are homeomorphic to `ℕ → ℕ` ([`nonempty_homeomorph_irrational_baire`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Irrational.html#TauCeti.nonempty_homeomorph_irrational_baire)). So are the binary sequences with infinitely many `true` values ([`nonempty_homeomorph_frequently_true_baire`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/FrequentlyTrue.html#TauCeti.nonempty_homeomorph_frequently_true_baire)).
- **Sierpiński's theorem** — a space is homeomorphic to `ℚ` exactly when it is nonempty, countable, metrizable and has no isolated points ([`nonempty_homeomorph_rat_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Rat/Characterization.html#TauCeti.nonempty_homeomorph_rat_iff)).
- **Universality of Baire space** — a space has a closed embedding into `ℕ → ℕ` exactly when it is a zero-dimensional Polish space ([`exists_isClosedEmbedding_baire_iff`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Polish/ZeroDimensional.html#TauCeti.exists_isClosedEmbedding_baire_iff)). This is the counterpart of the criterion for embedding in Cantor space: T0, second countable and zero-dimensional ([`exists_isEmbedding_nat_bool_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Embedding/Cantor.html#TauCeti.exists_isEmbedding_nat_bool_iff)).

### Notable definitions and infrastructure

- **Clopen partitions of small mesh** — in a second countable zero-dimensional metric space, any `ε` gives a partition into countably many clopen pieces of diameter below `ε` ([`exists_continuous_nat_dist_lt`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Polish/ZeroDimensional.html#TauCeti.exists_continuous_nat_dist_lt)). A non-compact clopen set can be split into infinitely many nonempty such pieces ([`IsClopen.exists_nat_partition_of_not_isCompact`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Polish/ZeroDimensional.html#IsClopen.exists_nat_partition_of_not_isCompact)). These are the splitting steps behind the Baire-space schemes. The Fσ version used for Polish spaces is [`IsGδ.exists_pairwise_disjoint_partition_dist_lt`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/FsigmaPartition.html#IsGδ.exists_pairwise_disjoint_partition_dist_lt).
- **The lexicographic order on Cantor space as a topology** — pulling back the lexicographic order along a suitable dense embedding recovers the topology ([`orderTopology_of_isInducing_nat_bool`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Rat/Characterization.html#TauCeti.orderTopology_of_isInducing_nat_bool)). Sierpiński's theorem uses this in place of the README's binary expansion into `(0, 1)`.
- **Recognising Cantor sets** — compact perfect subsets of metrizable totally disconnected spaces are Cantor spaces ([`Perfect.nonempty_homeomorph_cantor`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Copies.html#Perfect.nonempty_homeomorph_cantor)). There is an exact criterion for countable products ([`nonempty_homeomorph_cantor_pi_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Copies.html#TauCeti.nonempty_homeomorph_cantor_pi_iff)), and the `p`-adic integers are an instance ([`PadicInt.nonempty_homeomorph_cantor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CantorSpace.html#PadicInt.nonempty_homeomorph_cantor)).

### Roadmap coverage

All four layers are done. Layer 1 has all three milestones: embeddings in Cantor space (1.1), closed embeddings in Baire space (1.2), and Polish spaces as continuous bijective images of closed subsets of Baire space (1.3, [`exists_continuous_bijective_of_isClosed_baire`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Polish/BaireImage.html#TauCeti.exists_continuous_bijective_of_isClosed_baire)). Layer 2 has Brouwer's theorem in its abstract and real-line forms, with the real-line form proved more generally for second countable, densely ordered, conditionally complete linear orders. Layer 3 has Alexandrov–Urysohn, the irrationals, and the sequences with infinitely many ones. Layer 4 has Sierpiński's theorem.

## The frontier

- **Baire-space examples** — the README lists `(ℕ → ℕ) × (ℕ → ℕ)`, `ℕ → ℕ → ℕ` and the irrationals in `(0, 1)` as homeomorphic to Baire space. A search of the documentation index found no named declaration for these. They should follow directly from the Alexandrov–Urysohn theorem.
- **Rational examples** — the README lists `ℚ × ℚ`, `ℚ ∩ [0, 1]` and the endpoints of the middle-thirds set as copies of `ℚ`, and says every countable metrizable space embeds in `ℚ`. No named declaration for these was found. Sierpiński's theorem gives each of them almost at once.
- **Fat Cantor sets** — a Cantor set of positive Lebesgue measure is homeomorphic to Cantor space. No named declaration was found; the real-line form of Brouwer's theorem reduces it to constructing the set.

The roadmap's examples file is not part of the documentation index, so some of these may already exist there as unnamed examples.
