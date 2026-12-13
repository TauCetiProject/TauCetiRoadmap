<!--tauceti-status:v1 {"roadmap":"BoundsOnCodes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsPerfect and the sphere-packing bound with its equality case (1.2)","state":"partial"},{"id":"Layer 2","remaining":"Hamming codes and the perfection of the Hamming and Golay codes; needs 1.2","state":"untouched"},{"id":"Layer 3","remaining":"the Griesmer bound (3.3)","state":"partial"},{"id":"Layer 4","remaining":"IsMDS, its information-set characterization and dual (4.1), and isMDS_grsCode","state":"partial"},{"id":"Layer 5","remaining":"distance distributions, Delsarte's inequalities and the linear-programming bound","state":"untouched"}],"readme_sha":"7cbc39970d5564d5416cbad0848571799eab4ca48bc644fde8f42ac6e37f0fce","roadmap":"BoundsOnCodes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: BoundsOnCodes

This file documents the status of the BoundsOnCodes roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two Gilbert–Varshamov bounds, the Singleton and Plotkin bounds, the duality of generalized Reed–Solomon codes and the BCH bound are proved. Layers 1, 3 and 4 are each partial: the sphere-packing bound, the Griesmer bound and MDS codes are still missing. The perfect codes of Layer 2 and Delsarte's bound in Layer 5 have not begun.

### Named results

- **The Gilbert–Varshamov bound** — for every radius `r` there is a code whose distinct words are at distance more than `r` with `q^n ≤ |C| · V_q(n, r)` ([`TauCeti.exists_card_mul_hammingBallVolume_ge`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_card_mul_hammingBallVolume_ge)), and over a finite field the linear version gives a code of dimension `k` with every nonzero weight above `r` whenever `(q^k − 1) · V_q(n, r) < q^n` ([`TauCeti.exists_linearCode_finrank_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/GilbertVarshamov.html#TauCeti.exists_linearCode_finrank_eq)).
- **The Singleton bound** — a code with at least two words and minimum distance `d` has at most `q^(n − d + 1)` words ([`Set.natCard_le_pow_card_sub_hammingMinDist_add_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#Set.natCard_le_pow_card_sub_hammingMinDist_add_one)), and a linear code over any field has `k + d ≤ n + 1` ([`TauCeti.finrank_add_hammingMinDist_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Singleton.html#TauCeti.finrank_add_hammingMinDist_le)).
- **The Plotkin bound** — if distinct words are at distance at least `d` and `(q − 1) n < q d`, then `|C| ≤ q d / (q d − (q − 1) n)` ([`Finset.card_le_plotkin`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/Plotkin.html#Finset.card_le_plotkin)).
- **Duality of generalized Reed–Solomon codes** — the Euclidean dual of the code with distinct points, nonzero multipliers and parameter `k` is the code on the same points with parameter `n − k` and multipliers `(v i ∏_{j ≠ i} (a i − a j))⁻¹` ([`TauCeti.euclideanDual_grsCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.euclideanDual_grsCode)).
- **The BCH bound** — a nonzero word whose polynomial vanishes at `δ − 1` consecutive powers of a primitive `n`-th root of unity has weight at least `δ` ([`TauCeti.le_hammingNorm_of_isPrimitiveRoot`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Bounds/BCH.html#TauCeti.le_hammingNorm_of_isPrimitiveRoot)).

### Notable definitions and infrastructure

- **Hamming ball volume** — [`Nat.hammingBallVolume`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#Nat.hammingBallVolume) together with the count [`TauCeti.card_hammingBall`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Ball.html#TauCeti.card_hammingBall) supplies the volume that the Gilbert–Varshamov bounds use. It is also all that the still-missing sphere-packing bound needs.
- **Generalized Reed–Solomon codes** — [`TauCeti.grsCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.grsCode), the evaluations `(v i · p(a i))_i` of polynomials of degree less than `k`, comes with its dimension `k` for `k ≤ n` and the lower bound [`n − k + 1` on its minimum distance](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/ReedSolomon.html#TauCeti.le_hammingMinDist_grsCode). With the Singleton bound, that lower bound already pins the distance down exactly.
- **Duality as an order isomorphism** — [`Submodule.euclideanDualOrderIso`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/EuclideanDual.html#Submodule.euclideanDualOrderIso) makes Euclidean duality an inclusion-reversing involution of the lattice of codes. Galois duality has the analogous statement. The dual of an MDS code will need this.

### Roadmap coverage

Layer 1 is done except 1.2: the ball count (1.1) and both Gilbert–Varshamov bounds (1.3, 1.4) are proved, but `IsPerfect` and the sphere-packing bound with its equality case are not. The sphere-covering bound used inside Gilbert–Varshamov is not a substitute. Layer 3 has the Singleton (3.1) and Plotkin (3.2) bounds but not the Griesmer bound (3.3). Layer 4 has 4.3 and 4.4 in full and 4.2 up to its final form: `IsMDS`, the information-set characterization and the duality of MDS codes (4.1) are absent, so `isMDS_grsCode` is not stated. Layers 2 and 5 are untouched.

## The frontier

- **The sphere-packing bound and perfect codes (1.2)** — define `IsPerfect` and prove `|C| · V_q(n, t) ≤ q^n` with equality exactly for perfect codes. The ball count is already in place, and this result unblocks all of Layer 2.
- **MDS codes (4.1)** — define `IsMDS`, characterize it by information sets, and show that the dual of an MDS code of dimension `k < n` is MDS. After that, `isMDS_grsCode` follows directly from the proved Reed–Solomon distance bound and the Singleton bound.
- **Perfection of the Hamming and Golay codes (Layer 2)** — the Hamming codes `hammingCode F r` and their parameters, and perfection of the punctured binary and ternary Golay codes. All of this waits on 1.2; the Golay parameters are already in Tau Ceti's coding library.
- **The Griesmer bound (3.3)** — `∑_{i < k} ⌈d / q^i⌉ ≤ n` by induction on the residual code. No prerequisite is missing.
- **Delsarte's inequalities and the linear-programming bound (Layer 5)** — distance distributions, nonnegativity of their Krawtchouk transforms via additive characters, then the bound `|C| · f_0 ≤ f(0)`. This layer depends on no other layer.
