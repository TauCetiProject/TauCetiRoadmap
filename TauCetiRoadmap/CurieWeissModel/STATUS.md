<!--tauceti-status:v1 {"roadmap":"CurieWeissModel","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.1 and 4.2, exponential concentration of the magnetisation on either side of β = 1, and 4.3, the exchangeable-pair bound","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"d354d8543a19fa81f4e7568ba3c4755d209b2f35bdbb3c89179a2c4f60928bc1","roadmap":"CurieWeissModel","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: CurieWeissModel

This file documents the status of the CurieWeissModel roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done. That covers the Curie–Weiss law, the solved mean-field equation, the thermodynamic limit of the pressure and of the magnetisation, and exponentially slow Glauber mixing at low temperature. Layer 4, the concentration of the magnetisation, has not begun.

### Named results

- **Slow mixing at low temperature**: for every `β > 1`, the Glauber dynamics of the zero-field model on `N ≥ 1` spins has `t_mix(1/4) ≥ ⌈C e^{rN}⌉`, with `C` independent of `β`. This is exactly the roadmap's Layer 5 target ([`exists_ceil_mul_exp_le_mixingTime_glauber_curieWeiss`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/SlowMixing.html#TauCeti.CurieWeiss.exists_ceil_mul_exp_le_mixingTime_glauber_curieWeiss)).
- **The thermodynamic limit of the pressure**: `(1/N) log Z_N(β, h) → ψ(β, h)` for all real `β` and `h`, by counting configurations level by level ([`tendsto_log_partitionFunction_div`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ThermodynamicLimit.html#TauCeti.CurieWeiss.tendsto_log_partitionFunction_div)).
- **Large deviations of the magnetisation**: `(1/N) log P(m_N ∈ J)` tends to minus the infimum of the rate function over `J`. This holds for every `J ⊆ [−1, 1]` contained in the closure of its interior, which is more general than the roadmap's intervals ([`tendsto_log_measureReal_magnetization_mem_div`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ThermodynamicLimit.html#TauCeti.CurieWeiss.tendsto_log_measureReal_magnetization_mem_div); the interval form is [`tendsto_log_measureReal_magnetization_mem_div_of_ordConnected`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ThermodynamicLimit.html#TauCeti.CurieWeiss.tendsto_log_measureReal_magnetization_mem_div_of_ordConnected)).
- **The solutions of the mean-field equation**: for every real `β`, the solutions of `tanh(βm) = m` are exactly `−m*(β)`, `0` and `m*(β)`, and only `0` when `β ≤ 1`. The minimisers of the free energy are `±m*(β)` ([`setOf_tanh_mul_eq_self`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.setOf_tanh_mul_eq_self), [`isMinOn_freeEnergy_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.isMinOn_freeEnergy_iff)).
- **The critical bound `m*(β)² ≤ 3(β − 1)`**: the spontaneous magnetisation vanishes continuously at `β = 1`, with the sharp constant ([`spontaneousMagnetization_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.spontaneousMagnetization_sq_le)).

### Notable definitions and infrastructure

- **The Curie–Weiss law**: the Gibbs law of the mean-field energy on `N` spins. Its partition function decomposes binomially by magnetisation level, which turns every probability into a sum of `N + 1` terms. It also carries spin-flip symmetry and the heat-bath formula for one spin given the rest, which is the input the Glauber dynamics needs ([`curieWeiss`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Law.html#TauCeti.CurieWeiss.curieWeiss), [`partitionFunction_eq_sum_choose`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Law.html#TauCeti.CurieWeiss.partitionFunction_eq_sum_choose), [`measureReal_cond_spin_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Law.html#TauCeti.CurieWeiss.measureReal_cond_spin_eq_one)).
- **The binomial–entropy estimate**: `e^{nH(k/n)}/(n + 1) ≤ C(n, k) ≤ e^{nH(k/n)}`, proved from the binomial expansion and the mode of the binomial law. It replaces Stirling's formula in both the thermodynamic limit and the slow-mixing bound ([`exp_mul_binEntropy_div_le_choose`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BinaryEntropy.html#TauCeti.exp_mul_binEntropy_div_le_choose), [`choose_le_exp_mul_binEntropy`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BinaryEntropy.html#TauCeti.choose_le_exp_mul_binEntropy)).
- **The bottleneck bound for a single set**: on a finite state space, a set `A` with `0 < π(A) ≤ 1/2` and bottleneck ratio at most `b` forces `t_mix(ε) ≥ (1/2 − ε)/b`. Together with the bound on the bottleneck at zero magnetisation, this gives slow mixing ([`ceil_sub_div_le_mixingTime_of_bottleneckRatioOf_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Bottleneck.html#ProbabilityTheory.Kernel.ceil_sub_div_le_mixingTime_of_bottleneckRatioOf_le)).

### Roadmap coverage

Layers 1, 2, 3 and 5 are done:

- 1.1 (the law, its binomial decomposition, spin-flip symmetry and the heat-bath formula) and 1.2 (free energy, pressure, rate function, spontaneous magnetisation) are both proved.
- 2.1 and 2.2 are proved for every real `β`.
- 3.1 and 3.2 are proved, 3.2 in a more general form than stated.
- 5.1 is proved as stated.

Layer 4 is untouched. The tree index has nothing for 4.1, 4.2 or 4.3.

## The frontier

- **Concentration at high temperature (4.1)**: for `β ≤ 1` and `ε > 0`, show `P(|m_N| < ε) ≥ 1 − 2e^{−cN}` at zero field. Both inputs are in place: `0` is the only zero of the zero-field rate function (2.1), and the interval large deviations of 3.2 apply. What remains is the compactness step and the application to `[−1, −ε]` and `[ε, 1]`.
- **Concentration at low temperature (4.2)**: for `β > 1`, show that `| |m_N| − m*(β) | < ε` with probability `1 − 2e^{−bN}`. This is the same argument on three intervals, using [`rateFunction_zero_middle_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.rateFunction_zero_middle_eq_zero_iff) for the zeros of the rate function.
- **The exchangeable-pair bound (4.3)**: show `P(|m_N − tanh(βm_N + h)| > 2ε) ≤ (2 + 2β)/(Nε²)` for `N ≥ 1` and `β ≥ 0`. The heat-bath formula and the reversibility of the Glauber dynamics ([`isReversible_glauber`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Glauber.html#MeasureTheory.Measure.isReversible_glauber)) are available. What remains is the Stein-type variance computation for one Glauber step, followed by Chebyshev.
