<!--tauceti-status:v1 {"roadmap":"RuntimeAnalysisOfEvolutionaryAlgorithms","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"variable drift (1.3), multiplicative drift (1.4) and the multiplicative upper tail (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the Markov-chain drift bound (2.1) and the fitness-level method (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"the elitist mutation chains (3.1), then OneMax bounds, the lower tail and random local search","state":"untouched"},{"id":"Layer 4","remaining":"the LeadingOnes formula (4.1) and its bit-flip consequences (4.2, 4.3)","state":"untouched"}],"readme_sha":"e4b4c3f994d540e831f1b9d61179a4943cb928b0a6b92769e7c05eeb1e9d8dd2","roadmap":"RuntimeAnalysisOfEvolutionaryAlgorithms","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: RuntimeAnalysisOfEvolutionaryAlgorithms

This file documents the status of the RuntimeAnalysisOfEvolutionaryAlgorithms roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both additive drift theorems of Layer 1 are proved, for an arbitrary stopping time and conditionally on the start. The rest of Layer 1 (variable drift, multiplicative drift and its tail bound) has not started, and neither have the Markov-chain, OneMax and LeadingOnes layers. The Tau Ceti suppliers those layers need, mean hitting times and the Markov property of the path law, are already in place.

### Named results

- **The additive drift upper bound**: if a real adapted process stays nonnegative up to a stopping time τ and drops by at least δ > 0 in conditional expectation before τ, then E[τ; A] ≤ E[X 0; A]/δ on every event A known at time zero ([`additiveDrift_upper`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AdditiveDrift.html#MeasureTheory.IsStoppingTime.additiveDrift_upper); Kötzing–Krejca, Theorem 5, here for any stopping time).
- **The additive drift lower bound**: the reverse inequality E[τ; A] ≥ E[X 0; A]/δ for a potential that is nonpositive at τ, drops by at most δ before τ, and has bounded expected step length ([`additiveDrift_lower`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AdditiveDrift.html#MeasureTheory.IsStoppingTime.additiveDrift_lower); Kötzing–Krejca, Theorem 7).

### Notable definitions and infrastructure

- **One-step increments of a stopped process**: the decrease from t to t + 1 is the process's own decrease on {t < τ} and zero elsewhere ([`stoppedProcess_sub_stoppedProcess_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Stopping.html#MeasureTheory.stoppedProcess_sub_stoppedProcess_succ)). Integrated over events known at time t, this turns a drift hypothesis into a bound on the stopped process's integral ([`setIntegral_stoppedProcess_sub_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AdditiveDrift.html#MeasureTheory.IsStoppingTime.setIntegral_stoppedProcess_sub_succ)). This is the computation that 1.5 also starts from.
- **Supersolution bound for mean hitting times**: the library's [`meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.html#ProbabilityTheory.Kernel.meanHittingTime) is dominated by any supersolution of the first-step equations ([`meanHittingTime_dirac_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.html#ProbabilityTheory.Kernel.meanHittingTime_dirac_le)). This is the whole input of 2.1. Its companion, the [linear system](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.html#ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff) for finite chains, is the input of 3.5.

### Roadmap coverage

Layer 1 is partial: 1.1 and 1.2 are proved, but no declarations realise variable drift (1.3), multiplicative drift (1.4) or the multiplicative tail (1.5). Layers 2, 3 and 4 are untouched. A search of the tree finds no Markov-chain drift bound, no fitness-level theorem, and no OneMax, LeadingOnes, elitist kernel or mutation-mask definitions.

## The frontier

- **The multiplicative upper tail (1.5)**: P(A ∩ {t < T}) ≤ e^(−δt) E[X 0; A]/xmin for every real δ. It needs only Mathlib's conditional expectation and the stopped-increment lemmas above, so it is independent of 1.3.
- **The drift bound for Markov chains (2.1)**: a short consequence of the supersolution bound for mean hitting times after dividing the potential by δ. The fitness-level method (2.2) follows from it, and with it the route to the OneMax upper bound.
- **Variable drift (1.3), then multiplicative drift (1.4)**: these apply the proved upper bound to the transformed potential g ∘ X. 1.4 is then a specialisation with h x = δx.
- **Elitist mutation chains (3.1)**: the definitions of `oneMax`, `leadingOnes`, `offspring`, `elitistKernel`, `bitFlipMask` and `rlsMask`. Everything in Layers 3 and 4 is blocked on these, and none of them exist yet.
- **Random local search on OneMax (3.5) and the lower tail (3.3)**: once 3.1 is in place, both rest only on library results that already exist: the linear system for mean hitting times and the [Markov property](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MarkovProperty.html#MeasureTheory.Measure.markovChainLaw_map_shift_iterate).
