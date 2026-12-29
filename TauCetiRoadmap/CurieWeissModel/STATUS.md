<!--tauceti-status:v1 {"roadmap":"CurieWeissModel","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"d354d8543a19fa81f4e7568ba3c4755d209b2f35bdbb3c89179a2c4f60928bc1","roadmap":"CurieWeissModel","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: CurieWeissModel

This file documents the status of the CurieWeissModel roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. The tree holds the Curie–Weiss law and the solved mean-field equation. It also holds the thermodynamic limit of the pressure and of the magnetisation, and exponential concentration of the magnetisation on both sides of `β = 1`. The finite-`N` exchangeable-pair bound and exponentially slow Glauber mixing at low temperature complete the list. Every headline theorem of the README is proved, several in more general form than stated.

### Named results

- **Slow mixing at low temperature**: for every `β > 1`, the Glauber dynamics of the zero-field model on `N ≥ 1` spins has `t_mix(1/4) ≥ ⌈C e^{rN}⌉`, with `C` independent of `β` ([`exists_ceil_mul_exp_le_mixingTime_glauber_curieWeiss`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/SlowMixing.html#TauCeti.CurieWeiss.exists_ceil_mul_exp_le_mixingTime_glauber_curieWeiss)).
- **The phase transition in probability**: at zero field and `β ≤ 1`, `P(|m_N| < ε) ≥ 1 − 2e^{−cN}`. For every real `β`, `| |m_N| − m*(β) | < ε` with probability at least `1 − 2e^{−bN}`, which for `β > 1` puts the mass near `±m*(β)` ([`exists_pos_eventually_one_sub_two_mul_exp_le_measureReal_abs_magnetization_lt`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Concentration.html#TauCeti.CurieWeiss.exists_pos_eventually_one_sub_two_mul_exp_le_measureReal_abs_magnetization_lt), [`exists_pos_eventually_one_sub_two_mul_exp_le_measureReal_abs_abs_magnetization_sub_lt`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Concentration.html#TauCeti.CurieWeiss.exists_pos_eventually_one_sub_two_mul_exp_le_measureReal_abs_abs_magnetization_sub_lt)).
- **The exchangeable-pair bound**: for `N ≥ 1`, `β ≥ 0` and every field, `P(|m_N − tanh(βm_N + h)| > 2ε) ≤ (2 + 2β)/(Nε²)`. It is proved by Stein's method, with one Glauber step as the exchangeable pair ([`measureReal_two_mul_lt_abs_magnetization_sub_tanh_le`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ExchangeablePair.html#TauCeti.CurieWeiss.measureReal_two_mul_lt_abs_magnetization_sub_tanh_le)).
- **The thermodynamic limit and large deviations**: `(1/N) log Z_N(β, h) → ψ(β, h)` for all real `β` and `h`. Also, `(1/N) log P(m_N ∈ J)` tends to minus the infimum of the rate function over `J`, for every `J ⊆ [−1, 1]` contained in the closure of its interior ([`tendsto_log_partitionFunction_div`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ThermodynamicLimit.html#TauCeti.CurieWeiss.tendsto_log_partitionFunction_div), [`tendsto_log_measureReal_magnetization_mem_div`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/ThermodynamicLimit.html#TauCeti.CurieWeiss.tendsto_log_measureReal_magnetization_mem_div)).
- **The solutions of the mean-field equation**: for every real `β`, the solutions of `tanh(βm) = m` are exactly `−m*(β)`, `0` and `m*(β)`, and only `0` when `β ≤ 1`. Moreover `m*(β)² ≤ 3(β − 1)` ([`setOf_tanh_mul_eq_self`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.setOf_tanh_mul_eq_self), [`spontaneousMagnetization_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/MeanFieldEquation.html#TauCeti.CurieWeiss.spontaneousMagnetization_sq_le)).

### Notable definitions and infrastructure

- **The Curie–Weiss law and its heat-bath structure**: the law is the Gibbs law of the mean-field energy. Its partition function decomposes binomially by magnetisation level. One spin given the rest follows the heat-bath formula, now also in detailed-balance form. Together these drive both the counting proofs and the Glauber arguments ([`curieWeiss`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Law.html#TauCeti.CurieWeiss.curieWeiss), [`measureReal_cond_spin_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Law.html#TauCeti.CurieWeiss.measureReal_cond_spin_eq_one)).
- **Concentration at the zeros of the rate function**: in any field `h`, the magnetisation lies in any neighbourhood of the zeros of the rate function, with failure probability `e^{−cN}`. Both concentration theorems are corollaries ([`exists_pos_eventually_one_sub_exp_le_measureReal_magnetization_mem`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/Concentration.html#TauCeti.CurieWeiss.exists_pos_eventually_one_sub_exp_le_measureReal_magnetization_mem)).
- **The binomial–entropy estimate**: `e^{nH(k/n)}/(n + 1) ≤ C(n, k) ≤ e^{nH(k/n)}`. It replaces Stirling's formula in the thermodynamic limit and in the slow-mixing bound ([`exp_mul_binEntropy_div_le_choose`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BinaryEntropy.html#TauCeti.exp_mul_binEntropy_div_le_choose), [`choose_le_exp_mul_binEntropy`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BinaryEntropy.html#TauCeti.choose_le_exp_mul_binEntropy)).

### Roadmap coverage

Every layer is done. 1.1 and 1.2 (the law, free energy, pressure, rate function and spontaneous magnetisation) are proved, and so are 2.1 and 2.2 for every real `β`. 3.1 is proved, and 3.2 is proved in a form more general than stated. 4.1 and 4.3 are proved as stated. 4.2 is proved for every real `β` rather than only `β > 1`. 5.1 is proved as stated.

## The frontier

The roadmap's own targets are exhausted. The items below come from the README's "not treated here" list. The tree index has nothing for any of them under the Curie–Weiss namespace.

- **Concentration in a nonzero field**: the general concentration theorem already applies in any field. By [`rateFunction_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Probability/CurieWeiss/FreeEnergy.html#TauCeti.CurieWeiss.rateFunction_eq_zero_iff), the zeros of the rate function are the maximisers of `hm − f_β(m)`. What remains is to identify that maximiser for `h ≠ 0` as the single solution of `tanh(βm + h) = m` with the sign of `h`.
- **Fluctuations of the magnetisation**: neither the central limit theorem at `β < 1` nor the non-Gaussian scaling limit at `β = 1` is in the tree.
- **Fast mixing at high temperature**: no upper bound on the Glauber mixing time for `β < 1` is in the tree. Only the low-temperature lower bound is proved.
