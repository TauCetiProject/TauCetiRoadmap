# Progress log: ExchangeablePartitions

An append-only record of what landed on the ExchangeablePartitions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8dbf762948a82a5a77ed442904bbd6296a7edb3d","prs":[64144],"roadmap":"ExchangeablePartitions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## ExchangeablePartitions: 2026-12-21 to 2026-12-21 (`8dbf762` to `02914fb`)

The roadmap's first contribution is the finite orbit classification of §1.1: two partitions of a finite label set have the same multiset of block sizes exactly when one is the pullback of the other by a permutation of the labels ([`Setoid.sizes_eq_iff`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.sizes_eq_iff), TauCeti#64144). This is the fact that later lets an exchangeable law be read off from its law on size multisets.

It comes with the two carriers the roadmap is written in. [`Setoid.blocks`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.blocks) turns an equivalence relation into a finite partition of all labels, and it determines the relation ([`Setoid.blocks_injective`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.blocks_injective)). [`Setoid.sizes`](https://taucetiproject.org/docs/TauCeti/Order/Setoid/Partition/Sizes.html#Setoid.sizes) is the multiset of block sizes, and relabelling preserves it. Several parts of §1.1 are still missing: the full bijection with `Finpartition`, the fact that every partition of n occurs as a size multiset, restriction along injections, and the compact topology and cylinder σ-algebra on partitions of ℕ. No probability has been built on top of this yet.
