<!--tauceti-status:v1 {"roadmap":"CommunicationComplexity","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the rank bound (2.2), fooling sets (2.3), and the exact values for equality and disjointness (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"547f4830b5821baed48e69e9c7b789f8c495fd0ea4ed578ad4d91312fe565149","roadmap":"CommunicationComplexity","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: CommunicationComplexity

This file documents the status of the CommunicationComplexity roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: deterministic protocols, transcripts, the communication complexity D(f), the trivial upper bound and the rectangle property are all in place. Layer 2 is partial, with the partition bound χ(f) ≤ 2^D(f) proved but the rank bound, fooling sets and the exact values for equality and disjointness not started. Layers 3 (discrepancy) and 4 (the inner product) are untouched.

### Named results

- **The partition bound** — the least number χ(f) of monochromatic rectangles partitioning X × Y is at most 2^D(f), so D(f) ≥ log₂ χ(f). [`partitionNumber_le_two_pow_commComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/PartitionNumber.html#TauCeti.CommunicationComplexity.partitionNumber_le_two_pow_commComplexity)
- **The rectangle property** — if (x, y) and (x′, y′) produce the same transcript, so does (x, y′); hence the inputs sharing a transcript form a combinatorial rectangle. [`transcript_eq_of_transcript_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Transcript.html#TauCeti.CommunicationComplexity.Protocol.transcript_eq_of_transcript_eq)
- **Leaves partition the inputs** — a Boolean-valued protocol of depth d splits X × Y into at most 2^d nonempty rectangles on which its output is constant. [`exists_finpartition_isMonoRectangle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Rectangle.html#TauCeti.CommunicationComplexity.Protocol.exists_finpartition_isMonoRectangle)
- **The trivial upper bound** — for finite X, Alice sends her input in ⌈log₂ |X|⌉ bits and Bob answers, so D(f) ≤ ⌈log₂ |X|⌉ + 1; the same holds with Bob's set in place of Alice's. [`commComplexity_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.commComplexity_le), [`commComplexity_le_right`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.commComplexity_le_right)

### Notable definitions and infrastructure

- **Protocols as trees** — [`Protocol`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.Protocol) is an inductive type of binary trees with Alice and Bob nodes, with evaluation, depth, transcripts and a role swap that preserves depth and complexity. Every later layer argues by induction on it.
- **Communication complexity** — [`commComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.commComplexity), the least depth of a protocol computing f, comes with the fact that some protocol attains it exactly. That is what lets lower bounds be read off a single optimal protocol.
- **The partition number** — [`partitionNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/PartitionNumber.html#TauCeti.CommunicationComplexity.partitionNumber), defined through Mathlib's finite partitions, is attained by some partition and is at most |X| · |Y|. It is the quantity that the rank and fooling-set bounds of Layer 2 will bound from below.

### Roadmap coverage

Layer 1 (1.1–1.3) is done as specified. In Layer 2, 2.1 is done; 2.2 (rank), 2.3 (fooling sets) and 2.4 (equality and disjointness) have not landed. Layer 3 (discrepancy, the distributional and public-coin bounds) and Layer 4 (the Hadamard sign matrix, Lindsey's lemma, the discrepancy of the inner product and D(IP_n) = n + 1) are untouched.

## The frontier

- **Fooling sets (2.3)** — define fooling sets and show one has at most χ(f) elements, plus one more when f also takes the opposite value. Needs only 2.1, which is in place.
- **Equality and disjointness (2.4)** — D = n + 1 for n ≥ 1. The upper bound is the trivial protocol already proved; the lower bound comes from the fooling sets of 2.3 and the partition bound.
- **The rank bound (2.2)** — over any field, the ranks of the 0–1 matrices of f and its negation add up to at most χ(f). The roadmap routes this through Mathlib's rank of outer products and of finite sums.
- **Discrepancy (3.1–3.3)** — define discrepancy and prove 1 − 2ε ≤ 2^d · disc_μ(f), first for one protocol and then for public-coin mixtures. It depends only on the leaf partition of Layer 1, so it can proceed in parallel with Layer 2.
- **The inner product (Layer 4)** — the Hadamard property of its sign matrix, Lindsey's lemma and D(IP_n) = n + 1. It waits on 2.2 and Layer 3.
