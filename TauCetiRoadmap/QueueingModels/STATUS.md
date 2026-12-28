<!--tauceti-status:v1 {"roadmap":"QueueingModels","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"f75d4e26f76a01c96e40486a50cfeef837bd4c2688f358907eedaa2029996523","roadmap":"QueueingModels","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: QueueingModels

This file documents the status of the QueueingModels roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The birth–death generator and its product-form stationary law underlie stationary laws for the M/M/1/N queue, the Erlang loss system, the Engset system and the machine-repair model. All three headline results are proved: the infinite waiting room as a limit, Jagerman's integral and the monotonicity and many-server limit of Erlang's formula.

### Named results

- **The product form of the stationary law**: with nonnegative birth rates and positive death rates, the unique stationary probability vector of a birth–death generator is the normalized product weights `∏_(k < n) b_k / d_(k+1)`, even when some birth rate vanishes ([`stationary_iff_eq_birthDeathLaw`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.stationary_iff_eq_birthDeathLaw)). Every model's stationary law is obtained by specializing it.
- **The infinite waiting room as a limit**: for `ρ = 1 − p < 1`, the truncated geometric law of the M/M/1/N queue converges at every state, and in mean, to the geometric law of parameter `p` as `N → ∞`, with no chain on an infinite state space involved ([`tendsto_mm1nLaw_geometric`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/MM1N.html#TauCeti.tendsto_mm1nLaw_geometric)).
- **Jagerman's integral**: for `a > 0`, `1/B(c, a) = a ∫_(y > 0) e^(−ay) (1 + y)^c dy` ([`inv_erlangB_eq_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.inv_erlangB_eq_integral)).
- **The many-server limit of Erlang's formula**: at a fixed load `a ≥ 0` per server, `B(c, ac)` tends to `0` if `a ≤ 1` and to `1 − 1/a` if `a > 1` ([`tendsto_erlangB_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.tendsto_erlangB_mul)). Strict increase in the load is [`erlangB_strictMonoOn`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.erlangB_strictMonoOn).
- **The machine-repair law as an Erlang law**: for `r ≠ 0` and `n ≤ M`, the probability of `n` broken machines equals Erlang's law at `M − n` with load `1/r`, so the repairer is idle with probability `B(M, 1/r)` ([`machineRepairLaw_eq_erlangLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/MachineRepair.html#TauCeti.machineRepairLaw_eq_erlangLaw)).

### Notable definitions and infrastructure

- **Detailed balance for birth–death generators** ([`vecMul_birthDeathGenerator_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.vecMul_birthDeathGenerator_eq_zero_iff)): for any real rates, `πQ = 0` exactly when `π_n b_n = π_(n+1) d_(n+1)`. This reduces every stationarity question in the roadmap to a product of ratios.
- **The truncated laws compared with Mathlib's laws**: Erlang's law is a conditioned Poisson law and converges to the Poisson masses as servers are added. The Engset law is a conditioned binomial law ([`engsetLaw_eq_cond_binomial_real`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Engset.html#TauCeti.engsetLaw_eq_cond_binomial_real)) and is the binomial law itself once there are at least as many servers as sources.
- **The rate-weighted Engset identity** ([`mul_engsetLaw_div_sum_eq_engsetLaw_pred`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/Engset.html#TauCeti.mul_engsetLaw_div_sum_eq_engsetLaw_pred)): weighting the Engset law by the calling rates gives the law with one source fewer. As the roadmap intends, this is the finite-law identity only, not its reading as what an arriving call sees.

### Roadmap coverage

All four layers are done. Layer 1 (generator, detailed balance, product form) was already complete. Layer 2 has the M/M/1/N law and its stationarity, the closed form of its mean for `ρ ≠ 1` (with `N/2` at `ρ = 1`), the geometric limit, and the unstable and full-system limits. Layer 3 is now closed by [`stationary_iff_eq_erlangLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss/Stationary.html#TauCeti.stationary_iff_eq_erlangLaw), alongside the recursion, Jagerman's integral, the carried load, monotonicity and both many-server limits. Layer 4 has the Engset stationarity, its binomial readings and the rate-weighted identity. It also has the machine-repair stationary law ([`stationary_iff_eq_machineRepairLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/MachineRepair.html#TauCeti.stationary_iff_eq_machineRepairLaw)) and its Erlang identification.

## The frontier

- **Nothing open within scope**: a search of the tree turns up every target the README names, in each layer. The roadmap's stated scope is exhausted.
- **Beyond the roadmap**: path-level statements (waiting times, busy periods, Burke's theorem), arrival-view readings such as call congestion, chains on infinite state spaces and M/G/1 are all declared outside scope. Any continuation would need a new roadmap.
