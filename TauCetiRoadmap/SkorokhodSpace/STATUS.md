<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"completeness, separability and Polishness (1.2); continuous paths (1.2); the unit interval (1.3); evaluations and Borel generation (1.4); shift, stop, concat (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Skorokhod coupling (2.2); semicontinuity and measurability of w' (2.3); compactness, tightness, fdd convergence, Aldous (2.4-2.7)","state":"partial"},{"id":"Layer 3","remaining":"every continuity statement; only the running supremum is defined, with no continuity; max jump, first passage, composition, Vervaat","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"ba249b7c1c16c68de9e3677b7c142a9283390aa98b694a9f19e294eba0e450c5","roadmap":"SkorokhodSpace","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The carrier `D([0,∞);E)` exists, and so do its J1 metric, its J1 topology and its Borel σ-algebra. Completeness, separability and Polishness of the space are not yet proved. Layer 2 has its mapping theorem and most of the modulus `w'`, but none of compactness, tightness or Aldous's criterion. Layer 3 has only the running supremum as a path, and Layer 4 has not begun.

### Named results

- **The Ethier–Kurtz J1 metric** — the infimum over time changes of the larger of the time change's log-slope and a discounted integral of the truncated distance between the stopped paths. It is a metric with values in `[0,1]` that separates paths ([`Cadlag.j1EDist_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist_eq_zero_iff)). The topology of its balls is [metrizable](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Topology.html#TauCeti.Cadlag.metrizableSpace) for every extended metric space of values.
- **The time-change characterisation of J1 convergence** — paths converge exactly when time changes of vanishing log-slope make them uniformly close on every bounded horizon ([`Cadlag.tendsto_iff_exists_logSlope`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/LogConvergence.html#TauCeti.Cadlag.tendsto_iff_exists_logSlope)).
- **The mapping theorem** — if laws converge weakly and a map is continuous at almost every point of the limit law, then the image laws converge weakly ([`ProbabilityMeasure.tendsto_map_of_ae_continuousAt`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Map.html#MeasureTheory.ProbabilityMeasure.tendsto_map_of_ae_continuousAt)). The same holds for convergence in distribution.
- **Càdlàg functions are characterised by their modulus** — for complete `E`, a function on the half-line is càdlàg iff `w'(f, δ, T) → 0` as `δ ↓ 0` for every `T > 0` ([`isCadlag_iff_forall_tendsto_cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.isCadlag_iff_forall_tendsto_cadlagModulus)).
- **Billingsley's partition lemma** — for every `ε > 0` and horizon `T`, a càdlàg path has a finite partition of `[0,T]` on whose half-open cells it varies by less than `ε` ([`IsCadlag.exists_partition_dist_lt`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Jumps.html#IsCadlag.exists_partition_dist_lt)).

### Notable definitions and infrastructure

- **Càdlàg paths** — [`Cadlag`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Basic.html#TauCeti.Cadlag) bundles a map `ℝ≥0 → E` with Mathlib's `IsCadlag`. The roadmap's maps between path spaces are to be defined through its junk-value constructor.
- **The log-slope of a time change** — [`OrderIso.logSlope`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/LogSlope.html#OrderIso.logSlope) is `sup_{t<s} |log((λs − λt)/(s − t))|`. It is symmetric under inversion and subadditive under composition, and it controls how far a time change moves each time.
- **The running supremum** — [`Cadlag.runningSup`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RunningSup.html#TauCeti.Cadlag.runningSup) is again a càdlàg path. It is the object of 3.1, although its continuity is not yet proved.

### Roadmap coverage

- **Layer 1 is partial.** Item 1.1 is done.
  - In 1.2, the log-slope, `j1EDist`, its metric axioms, the ball topology, the Borel σ-algebra, metrizability and the log-slope form of the convergence criterion are done. Separability, completeness, Polishness, `Cadlag.ofContinuous` and the closed embedding of continuous paths remain. So does the convergence criterion in the README's form with `sup_t |λ_n t − t|`.
  - Items 1.3, 1.4 and 1.5 are untouched, apart from the Borel σ-algebra itself and the density of continuity times.
- **Layer 2 is partial.**
  - Item 2.1 is done.
  - In 2.2, only the realisation on `[0,1]` is in place. The coupling and the theorem itself are missing.
  - In 2.3, everything is done except `Cadlag.limsup_modulus_le` and Borel measurability of `w'`.
  - Items 2.4–2.7 are untouched.
- **Layer 3 is partial only in a minimal sense.** The running supremum exists as a path, but none of its continuity statements do. The largest jump, first-passage times, composition and the Vervaat transform are untouched.
- **Layer 4 is untouched.**

## The frontier

- **Completeness, separability and Polishness of `j1EDist` (1.2)** — Ethier and Kurtz's Theorem 5.6, by composing the time changes of a fundamental subsequence and using step paths with rational jump times. The closed embedding of `C(ℝ≥0, E)` also remains. Everything in Layer 2 past 2.3 waits on Polishness.
- **The coupling step of Skorokhod's representation (2.2)** — this is the partition into cells with null boundaries and the Borel–Cantelli argument. The realisation on the unit interval it feeds into is already proved.
- **Semicontinuity and measurability of `w'` (2.3)** — what remains is `limsup_n w'(x_n, δ, T) ≤ w'(x, δ, T + ε)` along J1-convergent paths, which uses the now-available time changes. Borel measurability follows from it but needs the Borel results of 1.4.
- **Evaluations and the Borel σ-algebra (1.4)** — this needs continuity of evaluation at continuity times and generation of the Borel σ-algebra by evaluations at a dense set. It also needs the unit-interval space of 1.3, which depends on OptimalTransport §8.5.
- **Continuity of the running supremum (3.1)** — the path is defined. Its continuity on `D([0,∞);ℝ)` and the largest-jump functional remain, and both go through the J1 time changes now in place.
