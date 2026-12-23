<!--tauceti-status:v1 {"roadmap":"RuntimeAnalysisOfEvolutionaryAlgorithms","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the closed form e n (1 + log n) in 3.2, the lower tail (3.3), the mean lower bound (3.4) and random local search on OneMax (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the LeadingOnes formula (4.1) and its bit-flip consequences (4.2, 4.3); only level lemmas exist","state":"partial"}],"readme_sha":"e4b4c3f994d540e831f1b9d61179a4943cb928b0a6b92769e7c05eeb1e9d8dd2","roadmap":"RuntimeAnalysisOfEvolutionaryAlgorithms","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: RuntimeAnalysisOfEvolutionaryAlgorithms

This file documents the status of the RuntimeAnalysisOfEvolutionaryAlgorithms roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The drift theory is complete. That covers all five drift theorems of Layer 1 for adapted processes, and the Markov-chain drift bound and fitness-level method of Layer 2. Layer 3 is partial: the elitist mutation chains are defined and the OneMax upper bound is proved in its harmonic form, but the lower bounds and random local search remain. LeadingOnes (Layer 4) has only preparatory lemmas.

### Named results

- **Additive drift, both directions**: a nonnegative potential that drops by at least δ > 0 in conditional expectation before a stopping time τ gives E[τ; A] ≤ E[X 0; A]/δ. The reverse inequality holds when the drift is at most δ and the steps are bounded ([`additiveDrift_upper`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AdditiveDrift.html#MeasureTheory.IsStoppingTime.additiveDrift_upper), [`additiveDrift_lower`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AdditiveDrift.html#MeasureTheory.IsStoppingTime.additiveDrift_lower)).
- **The variable drift theorem**: a drift bounded below by a nondecreasing `h` bounds the mean time to fall below `xmin` by `xmin/h(xmin)` plus the integral of `1/h` from `xmin` to the start (Kötzing–Krejca, Theorem 9; [`variableDrift_upper`](https://taucetiproject.org/docs/TauCeti/Probability/Process/VariableDrift.html#MeasureTheory.Adapted.variableDrift_upper)).
- **Multiplicative drift and its tail**: drift at least δX gives mean time at most (1 + E[log(X 0/xmin)])/δ. It also gives the integer-time tail bound P(T > t) ≤ e^(−δt) E[X 0]/xmin, both conditional on events known at time zero ([`multiplicativeDrift_upper`](https://taucetiproject.org/docs/TauCeti/Probability/Process/MultiplicativeDrift.html#MeasureTheory.Adapted.multiplicativeDrift_upper), [`multiplicativeDrift_tail`](https://taucetiproject.org/docs/TauCeti/Probability/Process/MultiplicativeDrift.html#MeasureTheory.Adapted.multiplicativeDrift_tail)).
- **The fitness-level method**: if a chain never moves to a lower level and leaves level `i` upward with probability at least `p i`, then its mean time to reach level `m` is at most the sum of the `1/p i` over the remaining levels. Here `p i = 0` gives `⊤` ([`meanHittingTime_le_of_fitnessLevels`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Drift.html#ProbabilityTheory.Kernel.meanHittingTime_le_of_fitnessLevels)).
- **The OneMax upper bound**: from a string with `k` zeros, the elitist chain with standard bit mutation at rate `1/n` reaches the all-ones string in mean time at most `n H_k / (1 − 1/n)^(n−1)` ([`meanHittingTime_oneMax_le_harmonic`](https://taucetiproject.org/docs/TauCeti/Probability/EvolutionaryAlgorithm/OneMax.html#TauCeti.meanHittingTime_oneMax_le_harmonic)). A [form for every rate](https://taucetiproject.org/docs/TauCeti/Probability/EvolutionaryAlgorithm/OneMax.html#TauCeti.meanHittingTime_oneMax_le_harmonic_div) is also proved.

### Notable definitions and infrastructure

- **The elitist mutation chain**: [`elitistKernel`](https://taucetiproject.org/docs/TauCeti/Probability/EvolutionaryAlgorithm/ElitistKernel.html#TauCeti.elitistKernel) is the Markov kernel that adds a random mask to the current string and accepts the result when the objective does not decrease. The mask laws are [standard bit mutation](https://taucetiproject.org/docs/TauCeti/Probability/EvolutionaryAlgorithm/ElitistKernel.html#TauCeti.bitFlipMask) and random local search, and the objectives are OneMax and LeadingOnes. Every statement in Layers 3 and 4 is about this kernel.
- **The Markov-chain drift bound**: a potential that drops by δ in one step off the target set bounds the mean hitting time by its mean over δ ([`meanHittingTime_le_of_drift`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Drift.html#ProbabilityTheory.Kernel.meanHittingTime_le_of_drift)). It is the route from the library's mean hitting times to fitness levels.
- **The one-step Hamming estimate**: after one elitist step with independent bit flips, the expected value of `a` raised to the Hamming distance from any target is at most `(p + (1 − p)a)` raised to the old distance ([`integral_pow_hammingDist_elitistKernel_le`](https://taucetiproject.org/docs/TauCeti/Probability/EvolutionaryAlgorithm/HammingBound.html#TauCeti.integral_pow_hammingDist_elitistKernel_le)). This is the inductive step of the lower tail (3.3).

### Roadmap coverage

Layers 1 and 2 are done: 1.1–1.5, 2.1 and 2.2 are all in the tree. Layer 3 is partial. Section 3.1 is done. Section 3.2 is done in its harmonic form, but the closed form `e n (1 + log n)` is not stated. The tree has no lower-tail theorem (3.3), only its one-step estimate. It has no mean lower bound (3.4) and no exact `n H_k` for random local search (3.5). Layer 4 is partial only in a weak sense: the level characterisation of LeadingOnes and a lemma on how one elitist step moves strings between levels exist, but none of 4.1–4.3 is proved.

## The frontier

- **The lower tail (3.3)**: what remains is the induction over time through the Markov property at time 1 and the average over the uniform start. The one-step Hamming estimate supplies the mask expectation.
- **Random local search on OneMax (3.5)**: check that `n H_k` solves the first-step equations, then apply the library's [linear-system characterisation](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.html#ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff). Nothing beyond 3.1 is needed.
- **The closed OneMax bound (3.2)**: derive `e n (1 + log n)` from the proved harmonic bound using `H_n ≤ 1 + log n` and `(1 − 1/n)^(n−1) ≥ 1/e`.
- **The lower bound in expectation (3.4)**: `(1 − 1/e)(n − 1) log(n/2)` for every objective and target. It is blocked on 3.3.
- **The LeadingOnes formula (4.1)**: the restart argument, which says the suffix stays uniform given the revealed information, still has to be proved from the finite-path product formula. Sections 4.2 and 4.3 follow from it by a geometric sum and elementary bounds.
