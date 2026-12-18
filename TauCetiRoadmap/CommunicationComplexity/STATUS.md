<!--tauceti-status:v1 {"roadmap":"CommunicationComplexity","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the rank bound 2.2: rank of the 0–1 matrix of f plus that of its negation is at most χ(f)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the discrepancy bound 2^(−n/2) and public-coin bound for the inner product (4.3), and D(IP_n) = n + 1 (4.4)","state":"partial"}],"readme_sha":"547f4830b5821baed48e69e9c7b789f8c495fd0ea4ed578ad4d91312fe565149","roadmap":"CommunicationComplexity","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: CommunicationComplexity

This file documents the status of the CommunicationComplexity roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, and Layer 2 is done except for the rank bound: the partition and fooling-set bounds and the exact values n + 1 for equality and disjointness are proved. Layer 4 is partial, with the Hadamard sign matrix and Lindsey's lemma in place but neither the discrepancy of the inner product nor its exact complexity. Layer 3, discrepancy, has not begun.

### Named results

- **Exact complexity of equality and disjointness** — for n ≥ 1, both functions of two n-bit strings have communication complexity exactly n + 1, so the trivial protocol is optimal. [`commComplexity_equality`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Equality.html#TauCeti.CommunicationComplexity.commComplexity_equality), [`commComplexity_disjointness`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Disjointness.html#TauCeti.CommunicationComplexity.commComplexity_disjointness)
- **Lindsey's lemma** — over any rectangle A × B of n-bit strings, the signs (−1)^⟨x, y⟩ sum to at most √(|A| · |B| · 2^n) in absolute value. It is derived from a version for every Hadamard matrix over ℝ or ℂ. [`abs_sum_boolSign_innerProduct_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/InnerProduct.html#TauCeti.CommunicationComplexity.abs_sum_boolSign_innerProduct_le), [`Matrix.IsHadamard.norm_sum_sum_le_sqrt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/HadamardMatrix.html#Matrix.IsHadamard.norm_sum_sum_le_sqrt)
- **The fooling-set bound** — a fooling set of f has at most χ(f) pairs, and at most χ(f) − 1 when f also takes the opposite value; hence D(f) > log₂ |S|. [`card_le_partitionNumber_of_isFoolingSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/FoolingSet.html#TauCeti.CommunicationComplexity.card_le_partitionNumber_of_isFoolingSet)
- **The partition bound** — the least number χ(f) of monochromatic rectangles partitioning X × Y is at most 2^D(f). [`partitionNumber_le_two_pow_commComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/PartitionNumber.html#TauCeti.CommunicationComplexity.partitionNumber_le_two_pow_commComplexity)
- **The rectangle property** — if (x, y) and (x′, y′) produce the same transcript, so does (x, y′). As a result, the leaves of a protocol of depth d partition the inputs into at most 2^d monochromatic rectangles. [`transcript_eq_of_transcript_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Transcript.html#TauCeti.CommunicationComplexity.Protocol.transcript_eq_of_transcript_eq), [`exists_finpartition_isMonoRectangle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Rectangle.html#TauCeti.CommunicationComplexity.Protocol.exists_finpartition_isMonoRectangle)

### Notable definitions and infrastructure

- **Protocols and communication complexity** — [`Protocol`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.Protocol) is an inductive type of binary trees with Alice and Bob nodes, and [`commComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/Basic.html#TauCeti.CommunicationComplexity.commComplexity) is the least depth of a protocol computing f, attained by some protocol. Every bound in the roadmap is read off one optimal tree.
- **Fooling sets with an exactness criterion** — [`commComplexity_eq_add_one_of_isFoolingSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/FoolingSet.html#TauCeti.CommunicationComplexity.commComplexity_eq_add_one_of_isFoolingSet) turns a fooling set of 2^n pairs on an input set of at most 2^n elements into D(f) = n + 1, matching the trivial protocol. This is how equality and disjointness were settled without the rank bound.
- **The Hadamard sign matrix** — [`isHadamard_innerProduct`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CommunicationComplexity/InnerProduct.html#TauCeti.CommunicationComplexity.isHadamard_innerProduct) shows that the ±1 matrix of the inner product modulo 2 is Hadamard. Its sign convention comes from [`boolSign`](https://taucetiproject.org/docs/TauCeti/Data/Bool/Sign.html#TauCeti.boolSign), which the discrepancy layer will also need. The same matrix is what 4.4 needs for full rank.

### Roadmap coverage

Layer 1 (1.1–1.3) is done. Layer 2 is done except for 2.2: there is no 0–1 communication matrix and no bound rank M_f + rank M_¬f ≤ χ(f). The partition bound (2.1), fooling sets (2.3) and both exact values (2.4) are proved, the last through fooling sets. Layer 3 (3.1–3.3) is untouched: the tree holds no discrepancy for communication problems. Layer 4 is partial. The Hadamard property (4.1) and Lindsey's lemma (4.2) are done. The discrepancy bound 2^(−n/2) and the public-coin bound (4.3) are missing, and so is D(IP_n) = n + 1 (4.4).

## The frontier

- **The rank bound (2.2)** — define the 0–1 matrix of f over a field and prove that its rank plus that of its negation is at most χ(f). This closes Layer 2 and only needs 2.1, which is in place.
- **Discrepancy and the distributional bound (3.1–3.2)** — define discrepancy with `boolSign` and prove 1 − 2ε ≤ 2^depth · disc_μ(f) by summing over the leaf partition of Layer 1. Nothing in Layer 2 is required.
- **Public-coin protocols (3.3)** — average 3.2 over a probability distribution on protocols of depth at most d. Blocked only on 3.2.
- **The discrepancy of the inner product (4.3)** — Lindsey's lemma already gives every rectangle sum the needed bound. What remains is to state it as discrepancy at most 2^(−n/2) under the uniform distribution and to combine that with 3.3. Waits on Layer 3.
- **D(IP_n) = n + 1 (4.4)** — the upper bound follows from the trivial protocol already proved. The lower bound needs the rank bound 2.2 together with the full rank of the Hadamard sign matrix from 4.1.
