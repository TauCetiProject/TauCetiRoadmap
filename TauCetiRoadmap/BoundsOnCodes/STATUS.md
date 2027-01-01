<!--tauceti-status:v1 {"roadmap":"BoundsOnCodes","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsPerfect and the sphere-packing bound with its equality case (1.2)","state":"partial"},{"id":"Layer 2","remaining":"Hamming codes and the perfection of the Hamming and Golay codes; needs 1.2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"7cbc39970d5564d5416cbad0848571799eab4ca48bc644fde8f42ac6e37f0fce","roadmap":"BoundsOnCodes","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: BoundsOnCodes

This file documents the status of the BoundsOnCodes roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 3, 4 and 5 are done: the Singleton, Plotkin and Griesmer bounds, MDS and Reed–Solomon codes with the BCH bound, and Delsarte's linear-programming bound are all proved. Layer 1 is done except for the sphere-packing bound and perfect codes. Layer 2, which needs them, has not begun.

### Named results

- **Delsarte's linear-programming bound** — in dual form: an admissible Krawtchouk expansion bounds the size of a code ([`Finset.card_nsmul_le_of_krawtchouk`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Delsarte.html#Finset.card_nsmul_le_of_krawtchouk)). It rests on [Delsarte's inequalities](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Delsarte.html#Finset.sum_distanceDistribution_mul_krawtchouk_nonneg), which say that every Krawtchouk transform of a code's distance distribution is nonnegative.
- **The Gilbert–Varshamov bound** — for every radius `r` there is a code whose distinct words are at distance more than `r` with `q^n ≤ |C| · V_q(n, r)` ([`TauCeti.exists_card_mul_hammingBallVolume_ge`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_card_mul_hammingBallVolume_ge)). A [linear version](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_linearCode_finrank_eq) holds over finite fields.
- **The Singleton bound** — a code with at least two words and minimum distance `d` has at most `q^(n − d + 1)` words ([`Set.natCard_le_pow_card_sub_hammingMinDist_add_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#Set.natCard_le_pow_card_sub_hammingMinDist_add_one)), and a linear code has `k + d ≤ n + 1` ([`TauCeti.finrank_add_hammingMinDist_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#TauCeti.finrank_add_hammingMinDist_le)).
- **The Griesmer bound** — a linear code of dimension `k` and minimum distance `d` over a division ring with `q` elements has length at least `∑_{i < k} ⌈d / q^i⌉` ([`TauCeti.sum_ceil_div_pow_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Griesmer.html#TauCeti.sum_ceil_div_pow_le)).
- **The BCH bound** — a nonzero word whose polynomial vanishes at `δ − 1` consecutive powers of a primitive `n`-th root of unity has weight at least `δ` ([`TauCeti.le_hammingNorm_of_isPrimitiveRoot`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/BCH.html#TauCeti.le_hammingNorm_of_isPrimitiveRoot)).

### Notable definitions and infrastructure

- **Hamming ball volume** — [`Nat.hammingBallVolume`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#Nat.hammingBallVolume), together with [the count of a ball](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#TauCeti.card_hammingBall), gives the volume used by both Gilbert–Varshamov bounds. It is also the only counting input the sphere-packing bound needs.
- **Distance distribution** — [`Finset.distanceDistribution`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/DistanceDistribution.html#Finset.distanceDistribution) counts the ordered pairs of codewords at each distance, and its total mass is `|C|^2`. Together with the [positive semidefiniteness of the Krawtchouk kernel](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Krawtchouk/Kernel.html#TauCeti.posSemidef_krawtchouk_hammingDist), this is the framework in which Delsarte's inequalities are stated and proved.
- **Generalized Reed–Solomon codes** — [`TauCeti.grsCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.grsCode) is [MDS](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.isMDS_grsCode) when its points are distinct and its multipliers nonzero, and [its dual is again such a code](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.euclideanDual_grsCode). The BCH bound is derived from this duality.

### Roadmap coverage

Three layers are done:

- **Layer 3:** 3.1–3.3. The Griesmer bound is proved over division rings, more generally than the roadmap requires.
- **Layer 4:** 4.1–4.4.
- **Layer 5:** the distance distribution with Delsarte's inequalities (5.1) and the linear-programming bound (5.2).

Layer 1 is done except 1.2. The ball count (1.1) and both Gilbert–Varshamov bounds (1.3, 1.4) are proved. The coding library has no `IsPerfect` for codes and no sphere-packing inequality `|C| · V_q(n, t) ≤ q^n`; the closest result there is the [sphere-covering bound](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#Finset.card_pow_card_le_card_mul_hammingBallVolume). Layer 2 is untouched. Searches found no Hamming codes and no perfection result for the punctured Golay codes.

## The frontier

- **The sphere-packing bound and perfect codes (1.2)** — define `IsPerfect` and prove `|C| · V_q(n, t) ≤ q^n` for codes with separation `2t`, with equality exactly for perfect codes. The association-scheme library gives partial help:
  - it identifies [perfect sets of the Hamming scheme with perfect codes of radius `t`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming/Basic.html#TauCeti.isPerfectSet_hammingRel_iff);
  - it has a [sphere-packing identity for perfect sets](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/PerfectSet.html#TauCeti.IsPerfectSet.card_mul_sum_valency).

  Together these may give the equality for perfect codes, but neither the inequality nor the converse. This result unblocks all of Layer 2.
- **Perfection of the Golay codes (2.2, 2.3)** — once 1.2 is in place, the binary case is arithmetic on parameters Tau Ceti already proves, namely [minimum distance `7` of the punctured code](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Punctured.html#TauCeti.BinaryGolay.hammingMinDist_punctureAt_code). The ternary case also needs the minimum distance `5` of the punctured code, and no such statement was found.
- **Hamming codes (2.1)** — `HammingPoint F r`, `hammingCode F r`, the dimension, minimum distance `3` for `r ≥ 2`, and perfection of radius `1`. The existing `toHammingCode` only transports a code to Mathlib's Hamming-space type and is not this construction. Perfection waits on 1.2.
