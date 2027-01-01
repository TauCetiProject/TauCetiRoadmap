<!--tauceti-status:v1 {"roadmap":"ExchangeablePartitions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 EPPFs (IsEPPF, invariant_iff_eppf), the §1.4 size-law identity, and blocks under restriction along injections and dropLast","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"89b29e9930ba1cb0fc716aa2a2b82713906b0f1536e60fbbc42983165ae538ad","roadmap":"ExchangeablePartitions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: ExchangeablePartitions

This file documents the status of the ExchangeablePartitions roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly built. The finite identifications of §1.1, the compact space of partitions of ℕ with its cylinder σ-algebra, and the whole of §1.2 are in place. The extension theorem, the finite test for exchangeability and the agreement with Tau Ceti's relational laws are all proved. What Layer 1 still lacks is exchangeable partition probability functions (§1.3) and the size-law identity of §1.4. Layers 2 to 5, from paintboxes and Kingman's theorem onwards, have not begun.

### Named results

- **Extension of consistent finite weights** — a consistent family of weights on the partitions of the initial segments, with finite total weight, is the family of cylinder masses of a unique finite measure on partitions of ℕ ([`Setoid.existsUnique_extension`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Setoid/Extension.html#Setoid.existsUnique_extension)). This is the §1.2 theorem every later layer builds on.
- **Exchangeability is a finite test** — a finite measure on partitions of ℕ is exchangeable exactly when restriction along every injection $[k]\to[n]$ gives the same law as restriction to the first $k$ labels ([`isPartitionExchangeable_iff_forall_map_comap_val`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Setoid/Exchangeable.html#MeasureTheory.Measure.isPartitionExchangeable_iff_forall_map_comap_val)). Symmetric weights therefore extend to exchangeable measures ([`Setoid.isPartitionExchangeable_extensionMeasure_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Setoid/Exchangeable.html#Setoid.isPartitionExchangeable_extensionMeasure_iff)).
- **Agreement with the exchangeable relational law** — once a partition is coded by one binary symbol, Kolmogorov's extension of the coded finite laws is the image of the partition extension ([`exchangeableRelationalLawEquivInfinite_law_eq_map_extensionMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/RelationalLaw/Setoid.html#Setoid.exchangeableRelationalLawEquivInfinite_law_eq_map_extensionMeasure)). This is the bridge Kingman's theorem will use to reach de Finetti.
- **Orbit classification of finite partitions** — two partitions of a finite label set have the same block sizes exactly when a permutation of the labels carries one to the other ([`Setoid.sizes_eq_iff`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.sizes_eq_iff)).
- **Counting partitions with given block sizes** — exactly `Multiset.bell m` partitions of a finite type have block-size multiset $m$ ([`Setoid.card_sizes`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell/Setoid.html#Setoid.card_sizes)). This is the count $C(b)$ of §1.4.

### Notable definitions and infrastructure

- **The space of partitions** — [`Setoid.instTopologicalSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Setoid.html#Setoid.instTopologicalSpace) takes the topology from Boolean relation matrices. The space is compact and Hausdorff, and second countable on countable label sets. Its cylinders ([`Setoid.finCylinders`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Setoid.html#Setoid.finCylinders)) are nonempty clopen sets that form a countable basis and generate the Borel σ-algebra. Every uniqueness argument on the measure side runs through them.
- **Partition exchangeability** — [`MeasureTheory.Measure.IsPartitionExchangeable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Setoid/Exchangeable.html#MeasureTheory.Measure.IsPartitionExchangeable) means invariance under every finitely supported permutation. For finite measures on ℕ this is shown to be equivalent to invariance under all permutations, which Kingman's existence argument needs.
- **Finite partitions as equivalence relations** — [`Finpartition.equivSetoid`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Setoid.html#Finpartition.equivSetoid) gives the bijection between `Finpartition` and equivalence relations on a finite type, compatible with refinement. [`Setoid.sizesPartition_surjective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell/Setoid.html#Setoid.sizesPartition_surjective) shows that every partition of n occurs as a size multiset.

### Roadmap coverage

Layer 1 is partial. §1.1 is done apart from one detail: how blocks behave under restriction along injections (including `dropLast`) is not in the index, and of the relabelling results only the one for permutations, [`Setoid.blocks_comap_perm`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.blocks_comap_perm), is there. §1.2 is done, including the README's check that the two-pairs law on four labels is exchangeable but has no exchangeable extension. §1.3 has not begun: searching the index for `EPPF` and `predictive` finds nothing. §1.4 has its count but not the identity $\mathbb P(b(R_n)=b)=C(b)f(b)$, which needs §1.3. Layers 2, 3, 4 and 5 are untouched. The index has nothing for `paintbox`, `rankMass`, `HasFrequencies`, `ewens`, `restaurant`, `dislocation` or `erosion`. Its `Kingman` matches are the subadditive ergodic theorem, not the partition theorem.

## The frontier

- **EPPFs (§1.3)** — define `IsEPPF` by the addition rule and prove `existsUnique_of_eppf` and `invariant_iff_eppf`. §§1.1–1.2 and the orbit classification already supply every ingredient.
- **Size probabilities (§1.4)** — the count exists as `Multiset.bell`. What remains is to sum disjoint cylinders to get $\mathbb P(b(R_n)=b)=C(b)f(b)$, together with uniformity on the orbit. This waits on §1.3.
- **Blocks under restriction** — show that blocks pull back to their nonempty preimages along injections, and that `dropLast` drops a block left empty. Layer 5's deletion test needs this.
- **Ranking and the paintbox kernel (§2.1)** — `Mass`, `rankMass`, the measurable paintbox kernel, and the assignment formula `paintbox_cylinder`. These are the first step towards Kingman's representation.
- **Kingman's paintbox representation (§2.3)** — the roadmap's central theorem. Beyond Layer 1 it needs §§2.1–2.2 and Tau Ceti's de Finetti mixing law. The relational-law bridge it uses is already proved.
