<!--tauceti-status:v1 {"roadmap":"BoundsOnCodes","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsPerfect and the sphere-packing bound with its equality case (1.2)","state":"partial"},{"id":"Layer 2","remaining":"Hamming codes and the perfection of the Hamming and Golay codes; needs 1.2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"distance distributions, Delsarte's inequalities and the linear-programming bound","state":"untouched"}],"readme_sha":"7cbc39970d5564d5416cbad0848571799eab4ca48bc644fde8f42ac6e37f0fce","roadmap":"BoundsOnCodes","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: BoundsOnCodes

This file documents the status of the BoundsOnCodes roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 3 and 4 are done: the Singleton, Plotkin and Griesmer bounds, MDS codes, Reed–Solomon codes with their duals, and the BCH bound are all proved. Layer 1 is done except for the sphere-packing bound and perfect codes. The perfect codes of Layer 2 and Delsarte's linear-programming bound in Layer 5 have not begun.

### Named results

- **The Gilbert–Varshamov bound** — for every radius `r` there is a code whose distinct words are at distance more than `r` with `q^n ≤ |C| · V_q(n, r)` ([`TauCeti.exists_card_mul_hammingBallVolume_ge`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_card_mul_hammingBallVolume_ge)). Over a finite field, the linear version gives a code of dimension `k` with every nonzero weight above `r` whenever `(q^k − 1) · V_q(n, r) < q^n` ([`TauCeti.exists_linearCode_finrank_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_linearCode_finrank_eq)).
- **The Singleton bound** — a code with at least two words and minimum distance `d` has at most `q^(n − d + 1)` words ([`Set.natCard_le_pow_card_sub_hammingMinDist_add_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#Set.natCard_le_pow_card_sub_hammingMinDist_add_one)), and a linear code over any field has `k + d ≤ n + 1` ([`TauCeti.finrank_add_hammingMinDist_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#TauCeti.finrank_add_hammingMinDist_le)).
- **The Griesmer bound** — a linear code of dimension `k` and minimum distance `d` over a division ring with `q` elements has length at least `∑_{i < k} ⌈d / q^i⌉`, proved by induction on the residual code ([`TauCeti.sum_ceil_div_pow_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Griesmer.html#TauCeti.sum_ceil_div_pow_le)).
- **Reed–Solomon codes are MDS** — with distinct points, nonzero multipliers and `1 ≤ k ≤ n`, the generalized Reed–Solomon code meets the Singleton bound, so its minimum distance is exactly `n − k + 1` ([`TauCeti.isMDS_grsCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.isMDS_grsCode)).
- **The BCH bound** — a nonzero word whose polynomial vanishes at `δ − 1` consecutive powers of a primitive `n`-th root of unity has weight at least `δ` ([`TauCeti.le_hammingNorm_of_isPrimitiveRoot`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/BCH.html#TauCeti.le_hammingNorm_of_isPrimitiveRoot)).

### Notable definitions and infrastructure

- **Hamming ball volume** — [`Nat.hammingBallVolume`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#Nat.hammingBallVolume), with the count [`TauCeti.card_hammingBall`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#TauCeti.card_hammingBall), supplies the volume that both Gilbert–Varshamov bounds use. It is also the only ingredient the sphere-packing bound needs.
- **MDS codes** — [`TauCeti.IsMDS`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/MDS.html#TauCeti.IsMDS) is equivalent to [every set of `k` coordinates being an information set](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/MDS.html#TauCeti.isMDS_iff_forall_isInformationSet) and is [preserved by Euclidean duality](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/MDS.html#TauCeti.IsMDS.euclideanDual) when `k < n`. These are the facts used for codes that attain the Singleton bound.
- **Generalized Reed–Solomon codes** — [`TauCeti.grsCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.grsCode) is the code of evaluations `(v i · p(a i))_i`. Its [dual is again such a code](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.euclideanDual_grsCode), on the same points with parameter `n − k` and explicit Lagrange multipliers. The BCH bound is derived from this duality.

### Roadmap coverage

Layers 3 and 4 are done: 3.1–3.3, plus `IsMDS` with its information-set characterization and its dual (4.1), dimension and MDS property of generalized Reed–Solomon codes (4.2), their duals (4.3) and the BCH bound (4.4). The Griesmer bound is proved over division rings, which is more general than the fields the roadmap asks for. Layer 1 is done except 1.2. The ball count (1.1) and both Gilbert–Varshamov bounds (1.3, 1.4) are proved, but there is no `IsPerfect` and no sphere-packing bound for codes. Layers 2 and 5 are untouched. Searches for Hamming codes, the perfection of the punctured Golay codes and distance distributions found nothing.

## The frontier

- **The sphere-packing bound and perfect codes (1.2)** — define `IsPerfect` for codes and prove `|C| · V_q(n, t) ≤ q^n` for codes with separation `2t`, with equality exactly for perfect codes. The association-scheme library already has a [sphere-packing identity for perfect sets](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/PerfectSet.html#TauCeti.IsPerfectSet.card_mul_sum_valency) and the [Hamming scheme](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel). Together they may give one direction of the equality case, but they supply neither the inequality nor the converse. This result unblocks all of Layer 2.
- **Perfection of the Golay codes (2.2, 2.3)** — once 1.2 is in place, the binary case is arithmetic on parameters that Tau Ceti already proves. The ternary case also needs the minimum distance `5` of the punctured code, and no such statement was found.
- **Hamming codes (2.1)** — `HammingPoint F r`, `hammingCode F r`, the dimension, minimum distance `3` for `r ≥ 2`, and perfection of radius `1`. All of it is absent, and the last part waits on 1.2.
- **Delsarte's inequalities (5.1)** — define the distance distribution and show that its Krawtchouk transforms are nonnegative, via an additive character of `ZMod q`. The Krawtchouk values and the MacWilliams identity are already in the coding library. This layer depends on no other layer.
- **The linear-programming bound (5.2)** — `|C| · f_0 ≤ f(0)` for admissible `f`. It follows directly once 5.1 is proved.
