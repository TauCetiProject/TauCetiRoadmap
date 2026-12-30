<!--tauceti-status:v1 {"roadmap":"LindleyRecursionAndQueueRuinDuality","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the recursion lindley w ξ, Lindley's pathwise identity (1.2) and the discrete Skorokhod characterisation (1.3)","state":"untouched"},{"id":"Layer 2","remaining":"equality in law with the running maximum (2.1), queue–ruin duality (2.2), forgetting a random initial waiting time (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"3.2 (an independent invariant initial law is preserved) and 3.4 (no invariant law and P(Wₙ \u003e u) → 1 for positive drift)","state":"partial"},{"id":"Layer 4","remaining":"the M/M/1 stationary law 4.1; its inputs 3.3 and the exponential-claims ruin formula are both available","state":"untouched"}],"readme_sha":"61ef97808b38f72e24b077cd512b4f9dc8d7c3089f55617c8bce589d2af51660","roadmap":"LindleyRecursionAndQueueRuinDuality","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: LindleyRecursionAndQueueRuinDuality

This file documents the status of the LindleyRecursionAndQueueRuinDuality roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The stationary law for negative drift, the roadmap's main GI/G/1 result, is proved, together with the transition kernel it lives on. It is proved in a stronger form than planned. The rest of Layer 3 (preservation of an invariant law, positive drift) remains, and so does everything in Layers 1, 2 and 4: the recursion on real sequences, the waiting time as a running maximum, the queue–ruin duality and the M/M/1 law.

### Named results

- **The stationary law for negative drift.** For independent, identically distributed increments of negative mean, the Lindley kernel has exactly one invariant probability measure, and its strict tail at every real capital is the ruin probability: [invariant_lindleyKernel_of_integral_neg](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Lindley/Stationary.html#ProbabilityTheory.iIndepFun.invariant_lindleyKernel_of_integral_neg). This is target 3.3.
- **Stationarity under drift to minus infinity.** The same conclusion holds whenever the walk tends almost surely to minus infinity, including for non-integrable increments: [invariant_lindleyKernel_of_tendsto_atBot](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Lindley/Stationary.html#ProbabilityTheory.iIndepFun.invariant_lindleyKernel_of_tendsto_atBot).
- **Convergence to the law of the maximum.** From any fixed real starting state, the powers of the Lindley kernel converge setwise to the law of the walk's all-time maximum: [tendsto_pow_lindleyKernel_apply](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Lindley/Stationary.html#ProbabilityTheory.iIndepFun.tendsto_pow_lindleyKernel_apply). This is a kernel form of forgetting a deterministic initial waiting time.

### Notable definitions and infrastructure

- **The Lindley kernel** ([lindleyKernel](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Lindley/Kernel.html#MeasureTheory.Measure.lindleyKernel)) sends `x` to the law of `max (x + Y) 0`. It is a Markov kernel for a probability increment law, and an invariant measure is carried by `[0, ∞)`. The one-step identity [bind_lindleyKernel](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Lindley/Kernel.html#MeasureTheory.Measure.bind_lindleyKernel) is the roadmap's identity (★), which 3.2 and 4.1 will use.
- **Invariance from convergence of kernel powers.** [invariant_of_tendsto_pow_apply](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Composition/Power.html#ProbabilityTheory.Kernel.invariant_of_tendsto_pow_apply) and [eq_of_tendsto_pow_apply](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Composition/Power.html#ProbabilityTheory.Kernel.Invariant.eq_of_tendsto_pow_apply) turn setwise convergence of the powers of a general kernel into existence and uniqueness of an invariant probability. They are not specific to queues.
- **Coupling from the past.** [tendsto_lintegral_pow_of_ae_eventually_eq_backwardMap](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CouplingFromThePast/Composition.html#ProbabilityTheory.iIndepFun.tendsto_lintegral_pow_of_ae_eventually_eq_backwardMap) derives convergence of kernel powers from eventual agreement of backward compositions. This is how 3.3 was proved, in place of the README's route through 2.3 and 3.2.

### Roadmap coverage

Layer 3 is partial. The kernel (3.1) and the stationary law for negative drift (3.3) are done, the latter with uniqueness and the ruin-probability tail. Two targets are open. One is 3.2, that a waiting time started from an independent invariant law keeps that law; a search for `hasLaw_lindley_of_invariant` and similar names found nothing. The other is 3.4, positive drift. Layers 1, 2 and 4 are untouched: the tree index has no Lindley recursion on real sequences, no pathwise identity or Skorokhod characterisation, no equality in law with the running maximum, no queue–ruin duality and no M/M/1 waiting-time law. The convergence from a fixed starting state above does not discharge 2.3, which allows a random initial waiting time that depends on the increments.

## The frontier

- **The M/M/1 stationary law (4.1).** This now needs only 3.3, which is done, and the exponential-claims ruin formula [ruinProb_eq_of_exponential_claims_and_waiting_times](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/ExponentialClaims.html#TauCeti.Probability.ruinProb_eq_of_exponential_claims_and_waiting_times), which is in the tree. What remains is building the product space of service and interarrival times and comparing tails with `(1 − ρ) δ₀ + ρ · Exp(μ − λ)`.
- **The recursion on real sequences (Layer 1).** This means defining `lindley w ξ`, proving Lindley's pathwise identity `Wₙ = max (w + Sₙ) (max_k ∑_{k ≤ i < n} ξᵢ)`, and proving the discrete Skorokhod characterisation. It needs no probability, and Layer 2 and 3.4 depend on it.
- **The waiting time as a running maximum and the duality (2.1, 2.2).** For exchangeable increments, `Wₙ` has the law of `max_{k ≤ n} Sₖ`, and `P(Wₙ > u)` increases to the ruin probability. This needs Layer 1.
- **Forgetting a random initial waiting time (2.3) and preservation of an invariant law (3.2).** Both remain as stated. The kernel convergence already proved covers only deterministic starting states.
- **Positive drift (3.4).** Show that there is no invariant probability and that `P(Wₙ > u) → 1`. Its input [ruinProb_eq_one](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.ruinProb_eq_one) is in the tree. The README's route also uses 2.2 and 3.2.
