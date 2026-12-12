<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the J1 metric and Polishness (1.2); the unit interval and restrictions (1.3); the Borel structure (1.4); shift, stop and concat (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"ba249b7c1c16c68de9e3677b7c142a9283390aa98b694a9f19e294eba0e450c5","roadmap":"SkorokhodSpace","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Item 1.1 is done. The carrier `D([0,∞);E)` of càdlàg paths exists, with its jump sizes, the junk-value constructor and the structural lemmas about partitions, jumps and compactness. Nothing else has begun: there is no J1 topology, no Borel structure, no weak-convergence or tightness theory, no continuity of functionals and no functional limit theorem.

### Named results

- **Billingsley's partition lemma** — for every `ε > 0` and horizon `T`, a càdlàg path has a finite partition of `[0,T]` on whose half-open cells any two of its values are less than `ε` apart ([`IsCadlag.exists_partition_dist_lt`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Jumps.html#IsCadlag.exists_partition_dist_lt)).
- **Countability of jump times** — a càdlàg path jumps at only countably many times ([`Cadlag.countable_setOf_jumpSize_pos`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.countable_setOf_jumpSize_pos)). Before any time `T` only finitely many of these jumps exceed a given `ε`, and the values on `[0,T]` have compact closure ([`Cadlag.finite_setOf_jumpSize_gt`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.finite_setOf_jumpSize_gt)). This is the input that the J1 metric's separation axiom needs.
- **Bolzano–Weierstrass for càdlàg functions** — along any sequence of times in a compact set, the values have a subsequence converging to a value or to a left limit at some time in the set ([`IsCadlag.tendsto_subseq`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Jumps.html#IsCadlag.tendsto_subseq)). It follows that the image of a compact set [has compact closure](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Jumps.html#IsCadlag.isCompact_closure_image), made up of values and left limits.

### Notable definitions and infrastructure

- **Càdlàg paths** — [`Cadlag`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag) bundles a map `ℝ≥0 → E` with Mathlib's `IsCadlag`. It is the carrier on which every later layer is stated.
- **Jump size** — [`Cadlag.jumpSize`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize) is the distance from `x(t-)` to `x(t)`. It vanishes exactly at continuity points and always at time `0`. The jump-counting results are stated with it, and the largest-jump functional of 3.1 will use it too.
- **The junk-value constructor** — [`Cadlag.ofFun`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.ofFun) keeps a càdlàg function and sends any other function to the constant path at its value at `0`. This lets restriction, shift, stopping, concatenation, composition and step paths all be defined as total maps.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done, and the general `IsCadlag` lemmas behind it apply beyond the bundled type. Items 1.2 (the J1 metric on `[0,∞)` and Polishness), 1.3 (the unit interval and restrictions), 1.4 (evaluations and the Borel σ-algebra) and 1.5 (shift, stopping and concatenation) are untouched. Layers 2, 3 and 4 are untouched. That includes the mapping and representation theorems, the modulus `w'`, compactness, tightness, Aldous's criterion, the continuity of the path functionals, Donsker's theorem in `D`, Skorokhod's theorem and the functional martingale central limit theorem.

## The frontier

- **The J1 metric on `[0,∞)` (1.2)** — this needs the log-slope `Cadlag.logSlope`, Ethier and Kurtz's `Cadlag.j1EDist` and the proof that it is a metric. Separation uses the countability of jumps, which is now available. Metrizability, separability, the time-change characterisation of convergence, completeness, Polishness and the closed embedding of continuous paths follow.
- **The mapping theorem and Skorokhod's representation (2.1, 2.2)** — these are stated for general (pseudo-)metric and Polish spaces and do not involve the path space, so they can be built alongside Layer 1.
- **Evaluations and the Borel σ-algebra (1.4)** — this needs continuity of evaluation at continuity points, generation of the Borel σ-algebra by evaluations at a dense set of times, and uniqueness of laws from finite-dimensional laws. It waits on 1.2 and 1.3.
- **The unit interval and restrictions (1.3)** — this needs Billingsley's metric on `D([0,1];E)` and the rescaled restriction and extension maps. It depends on 1.2 and on OptimalTransport §8.5 for the carrier `D([0,1];E)` and its Polish structure.
- **The modulus `w'` (2.3)** — that `w'(x, δ, T) → 0` follows from the finiteness of large jumps in 1.1. Its semicontinuity and Borel measurability wait on 1.2 and 1.4.
