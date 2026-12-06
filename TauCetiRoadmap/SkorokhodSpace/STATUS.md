<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finish 1.1 (Cadlag.ofFun, partition lemma, countable jumps); the J1 metric and Polishness (1.2); restrictions, Borel structure, shift/stop/concat (1.3–1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b71a17bdd3c2b932b1069efa63551c4064a1cad21c21d4f9088f6391012ded22","roadmap":"SkorokhodSpace","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first definitions exist so far. The type of càdlàg paths on `[0,∞)` and their jump sizes are defined, which covers part of item 1.1. The J1 topology, the Borel structure, all of the weak-convergence and tightness theory, the continuity of functionals and every functional limit theorem are still to come.

### Notable definitions and infrastructure

- **Càdlàg paths** — [`Cadlag`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag) bundles a map `ℝ≥0 → E` with Mathlib's `IsCadlag`. It is the carrier of `D([0,∞);E)`, and every later layer is stated on it.
- **Jump size** — [`Cadlag.jumpSize`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize) measures the distance from `x(t-)` to `x(t)`. It [vanishes exactly at continuity points](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag.jumpSize_eq_zero_iff) and always vanishes at time `0`, which is the language that the countability of jump times (1.1) and the largest-jump functional (3.1) will use.

### Roadmap coverage

Layer 1 is partial. Within item 1.1, `Cadlag`, `Cadlag.const` and `Cadlag.jumpSize` are defined, but `Cadlag.ofFun` and the three structural results (compact closure of the range on `[0,T]`, the partition lemma, and finiteness and countability of jumps) are missing. Items 1.2 to 1.5 are untouched. Layers 2, 3 and 4 are untouched, including the Polish structure, Aldous's criterion, Donsker's theorem in `D`, Skorokhod's theorem and the functional martingale central limit theorem.

## The frontier

- **Finishing item 1.1** — this needs the junk-value constructor `Cadlag.ofFun`, Billingsley's partition lemma (oscillation below `ε` on the cells of a finite partition of `[0,T]`), its corollaries `Cadlag.finite_setOf_jumpSize_gt` and `Cadlag.countable_setOf_jumpSize_pos`, and the compactness of the closure of `x([0,T])`. All of these follow from what is already defined.
- **The J1 metric on `[0,∞)` (1.2)** — this needs the log-slope, Ethier and Kurtz's `j1EDist` and the proof that it is a metric, which uses the countability of jumps from 1.1. After that come the time-change characterisation of convergence, completeness, separability and Polishness.
- **The mapping theorem and Skorokhod's representation (2.1, 2.2)** — these are stated for general (pseudo-)metric spaces and do not depend on the path space, so they can be built in parallel with Layer 1.
- **The unit interval and restrictions (1.3)** — this needs Billingsley's metric on `D([0,1];E)` and the rescaled restriction and extension maps. It depends on OptimalTransport §8.5 for the carrier `D([0,1];E)` and its Polish structure.
- **Borel structure and path operations (1.4, 1.5)** — this needs the evaluations generating the Borel σ-algebra, and uniqueness of laws from finite-dimensional laws. These come before any tightness or limit theorem. The README's prior-formalization table points to closely matching real-valued or `[0,T]` versions in an external library.
