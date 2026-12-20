<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"continuous paths and the sup|λt−t| criterion (1.2); unit interval (1.3); measurable evaluations and Borel generation (1.4); shift, stop, concat (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Borel measurability of w' (2.3); relative compactness, tightness, fdd convergence and Aldous's criterion (2.4–2.7)","state":"partial"},{"id":"Layer 3","remaining":"measurability of the largest jump and the [0,1] extrema (3.1); first passage, composition, Vervaat transform (3.2–3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"ba249b7c1c16c68de9e3677b7c142a9283390aa98b694a9f19e294eba0e450c5","roadmap":"SkorokhodSpace","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** `D([0,∞);E)` with the J1 metric is now Polish, and Skorokhod's representation theorem is proved. The rest of the space is partial: there are no continuous paths, no unit-interval space, no Borel generation by evaluations, and no shift, stop or concatenation. Layer 2 has its mapping and representation theorems and the modulus `w'`, but no compactness, tightness or Aldous criterion. Layer 3 has the running supremum and the largest jump. Layer 4 has not begun.

### Named results

- **Polishness of the Skorokhod space**: for complete separable `E` the half-line J1 space is [Polish](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.polishSpace) (Ethier–Kurtz, Theorem 5.6). It combines [completeness of `j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.exists_tendsto_j1EDist_of_cauchy) for complete `E` with [separability](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Separable.html#TauCeti.Cadlag.exists_countable_forall_exists_j1EDist_lt) for separable `E`.
- **Skorokhod's representation theorem**: on a metrizable second-countable standard Borel space, which includes every Polish space, weakly convergent laws are realised by random elements on `[0,1]` that [converge almost surely](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Skorokhod/Representation.html#MeasureTheory.ProbabilityMeasure.exists_tendsto_ae_of_tendsto).
- **The time-change characterisation of J1 convergence**: paths converge exactly when time changes of vanishing log-slope make them uniformly close on every bounded horizon ([`Cadlag.tendsto_iff_exists_logSlope`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/LogConvergence.html#TauCeti.Cadlag.tendsto_iff_exists_logSlope)).
- **The mapping theorem**: weak convergence survives every map that is continuous at almost every point of the limit law ([`ProbabilityMeasure.tendsto_map_of_ae_continuousAt`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Map.html#MeasureTheory.ProbabilityMeasure.tendsto_map_of_ae_continuousAt)).
- **Continuity of the running supremum**: the running supremum is [continuous on the J1 space](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Extrema.html#TauCeti.Cadlag.continuous_runningSup), and the largest jump up to `t` is [continuous at paths continuous at `t`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Extrema.html#TauCeti.Cadlag.continuousAt_maxJump_apply).

### Notable definitions and infrastructure

- **The Ethier–Kurtz J1 metric**: [`Cadlag.j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist) is defined for every metric `E`, takes values in `[0,1]` and separates paths. Since it is itself complete, nothing above needs a second metric.
- **Time changes and their log-slope**: [`OrderIso.logSlope`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/LogSlope.html#OrderIso.logSlope) is used for convergence, completeness, separability and the functionals. It comes with limits of time changes and with a [time-change operation on paths](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/TimeChange.html#TauCeti.Cadlag.timeChange) that commutes with the running supremum and the largest jump.
- **The càdlàg modulus `w'`**: [`cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.cadlagModulus) characterises càdlàg functions for complete `E`. It is [upper semicontinuous along J1 convergence](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Modulus.html#Filter.Tendsto.limsup_cadlagModulus_le) with the horizon enlarged, which is the input relative compactness needs.

### Roadmap coverage

- **Layer 1 is partial.**
  - Item 1.1 is done.
  - In 1.2, everything is done except `Cadlag.ofContinuous` with the closed embedding of continuous paths, and the convergence criterion in its `sup_t |λ_n t − t|` form.
  - Item 1.3 is untouched: the tree has no unit-interval space.
  - In 1.4, only the continuity of evaluations is proved. Their Borel measurability, the generation of the Borel σ-algebra, uniqueness from finite-dimensional laws and the countability of fixed jump times remain.
  - Item 1.5 is untouched.
- **Layer 2 is partial.**
  - Items 2.1 and 2.2 are done.
  - Item 2.3 is done except for Borel measurability of `w'`.
  - Items 2.4–2.7 are untouched.
- **Layer 3 is partial.** Item 3.1 is done on the half-line, apart from Borel measurability of the largest jump and the `[0,1]` statements. Items 3.2–3.4 are untouched.
- **Layer 4 is untouched.**

## The frontier

- **Relative compactness and tightness (2.4–2.5)**: the inputs are now in place: Polishness, the modulus and its semicontinuity, and compact closure of a path's range. What remains is Ethier and Kurtz's compactness characterisation and its transfer to laws through Prokhorov's theorem.
- **Borel measurability of `w'` (2.3)**: by Ethier and Kurtz's route this follows from the semicontinuity now proved together with monotonicity in the horizon.
- **Evaluations and the Borel σ-algebra (1.4)**: what remains is measurability of evaluations and of `(x, t) ↦ x(t)`, generation by the evaluations at a dense set, and uniqueness from finite-dimensional laws. The `[0,1]` part and the measurability of the largest jump go through the unit-interval space of 1.3, which depends on OptimalTransport §8.5.
- **Continuous paths (1.2)**: `Cadlag.ofContinuous` and the closed embedding of `C(ℝ≥0, E)` are needed to state Donsker's theorem in Layer 4 with a Brownian limit.
- **First-passage times (3.2)**: the theorem it uses, continuity of the supremum at continuity times, is proved. What remains is the definition, its continuity under the strict sub-level hypothesis, and measurability through rational times.
