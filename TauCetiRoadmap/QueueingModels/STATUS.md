<!--tauceti-status:v1 {"roadmap":"QueueingModels","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the M/M/1/N law, its mean, and its geometric limit as N → ∞ (tendsto_mm1nLaw_geometric)","state":"untouched"},{"id":"Layer 3","remaining":"3.1 first bullet: erlangLaw c (λ/μ) is the stationary law of the birth–death generator with b = λ, d n = nμ","state":"partial"},{"id":"Layer 4","remaining":"the Engset law and its rate-weighted identity; the machine-repair law and its identification with an Erlang law","state":"untouched"}],"readme_sha":"f75d4e26f76a01c96e40486a50cfeef837bd4c2688f358907eedaa2029996523","roadmap":"QueueingModels","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: QueueingModels

This file documents the status of the QueueingModels roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the birth–death generator and its stationary vectors, is done, and the Erlang loss system of Layer 3 has all its headline theorems, but Erlang's law has not yet been identified as the stationary law of the M/M/c/c generator. The single-server queue with a finite waiting room (Layer 2) and the finite-source models (Layer 4) have not begun.

### Named results

- **The product form of the stationary law** — with nonnegative birth rates and positive death rates, the unique stationary probability vector of a birth–death generator is the normalized product weights `∏_(k < n) b_k / d_(k+1)`, even when some birth rate vanishes ([`stationary_iff_eq_birthDeathLaw`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.stationary_iff_eq_birthDeathLaw)).
- **Stationarity is detailed balance for birth–death generators** — for any real rates, signed or not, a row vector `π` has `πQ = 0` exactly when `π_n b_n = π_(n+1) d_(n+1)` between neighbouring states ([`vecMul_birthDeathGenerator_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.vecMul_birthDeathGenerator_eq_zero_iff)).
- **Jagerman's integral** — for `a > 0`, `1/B(c, a) = a ∫_(y > 0) e^(−ay) (1 + y)^c dy` ([`inv_erlangB_eq_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.inv_erlangB_eq_integral)).
- **Monotonicity of Erlang's formula in the load** — with at least one server, `a ↦ B(c, a)` is strictly increasing on `[0, ∞)` ([`erlangB_strictMonoOn`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.erlangB_strictMonoOn)).
- **The many-server limit of Erlang's formula** — at a fixed load `a ≥ 0` per server, `B(c, ac)` tends to `0` if `a ≤ 1` and to `1 − 1/a` if `a > 1` ([`tendsto_erlangB_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.tendsto_erlangB_mul)).

### Notable definitions and infrastructure

- **The birth–death generator** ([`birthDeathGenerator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.birthDeathGenerator)) on `{0, …, N}`, shown to be a Q-matrix exactly when its rates are nonnegative and irreducible exactly when they are positive in the sense of ContinuousTimeMarkovChains.
- **The truncated Poisson law and Erlang's formula** ([`erlangLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.erlangLaw), [`erlangB`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.erlangB)), with the recursion `B(c + 1, a) = aB(c, a)/(c + 1 + aB(c, a))`, the carried load `a(1 − B(c, a))` as the mean number of busy servers, the reading of the law as the Poisson law conditioned on `{0, …, c}`, and its convergence to the Poisson masses as `c → ∞` ([`tendsto_erlangLaw_poissonMass`](https://taucetiproject.org/docs/TauCeti/Probability/Queueing/ErlangLoss.html#TauCeti.tendsto_erlangLaw_poissonMass)).

### Roadmap coverage

Layer 1 is done: 1.1 (the generator, its Q-matrix and irreducibility criteria), 1.2 (detailed balance) and 1.3 (the product form) have all landed. Layer 3 is done except for the first bullet of 3.1, the theorem that a vector is a stationary probability vector of the generator with `b = λ`, `d n = nμ` exactly when it is `erlangLaw c (λ/μ)`; the conditioned-Poisson reading of 3.1 and all of 3.2, 3.3 and 3.4 are proved. Layers 2 and 4 are untouched: none of the M/M/1/N law, its mean, its geometric limit, the Engset law or the machine-repair law has landed.

## The frontier

- **M/M/c/c stationarity (3.1)** — show that Erlang's law is the stationary law of the birth–death generator with `b = λ`, `d n = nμ`, by specializing the product form to the weights `aⁿ/n!`; this closes Layer 3 and connects it to Layer 1.
- **The truncated geometric law and its mean (2.1, 2.2)** — define the M/M/1/N law, identify it via the product form with constant rates, and prove the closed form `ρ/(1 − ρ) − (N + 1)ρ^(N+1)/(1 − ρ^(N+1))` of its mean for `ρ ≥ 0`, `ρ ≠ 1`.
- **The infinite waiting room as a limit (2.3)** — the headline `tendsto_mm1nLaw_geometric`: masses and mean of the M/M/1/N law tend to those of the geometric law as `N → ∞` when `ρ < 1`; it needs 2.1 and 2.2.
- **The Engset law (4.1, 4.2)** — stationarity with `b n = (M − n)λ`, `d n = nμ`, the conditioned-binomial reading, and the identity between the rate-weighted Engset law and the law with one source fewer; only Layer 1 is needed.
- **The machine-repair model (4.3)** — its stationary law and the identity with `erlangLaw M (1/r) (M − n)`; both prerequisites, the product form and Erlang's law, are now in place.
