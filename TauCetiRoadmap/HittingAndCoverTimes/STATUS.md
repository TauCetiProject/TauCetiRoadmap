<!--tauceti-status:v1 {"roadmap":"HittingAndCoverTimes","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the aperiodic series form of 2.2's bullet and the worked two-state and exchange-chain checks","state":"done"},{"id":"Layer 3","remaining":"t_mix(1/4) ≤ 2 max_x E_π τ_x + 1 for lazy reversible chains","state":"untouched"},{"id":"Layer 4","remaining":"Matthews' lower bound (4.3)","state":"partial"}],"readme_sha":"c5809f1ceebde952bfd83d810578f037927d42dc5da56128642fa097f2aa7ec2","roadmap":"HittingAndCoverTimes","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HittingAndCoverTimes

This file documents the status of the HittingAndCoverTimes roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: mean hitting times, the equations that characterise them, Tetali's identity on networks, and the fundamental-matrix formulas through to the random target lemma and the cycle identity. Layer 4 has cover times and Matthews' upper bound, but not his lower bound. Layer 3, the mixing bound, has not begun.

### Named results

- **The mean hitting time formula** — for an irreducible finite chain with stationary law `π` and fundamental matrix `Z`, periodic or not, `E_x τ_y = (Z(y, y) − Z(x, y))/π(y)`. This is Aldous–Fill Lemma 2.12 ([`meanHittingTime_dirac_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/FundamentalMatrix.html#ProbabilityTheory.Kernel.meanHittingTime_dirac_eq)). Hitting from stationarity, `E_π τ_x = Z(x, x)/π(x)` ([`meanHittingTime_stationary_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/FundamentalMatrix.html#ProbabilityTheory.Kernel.meanHittingTime_stationary_eq)), follows from it.
- **The random target lemma and the cycle identity** — `Σ_y π(y) E_x τ_y` equals the trace of `Z` for every start ([`sum_mul_meanHittingTime_eq_trace`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/FundamentalMatrix.html#ProbabilityTheory.Kernel.sum_mul_meanHittingTime_eq_trace)). For reversible chains, `E_a τ_b + E_b τ_c + E_c τ_a` is unchanged when the cycle is reversed ([`meanHittingTime_cycle`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/FundamentalMatrix.html#ProbabilityTheory.Kernel.meanHittingTime_cycle)).
- **Matthews' upper bound** — on `n` states, from every start, `E_x τ_cov ≤ t_hit · H_(n − 1)`, where `t_hit` is the largest mean hitting time ([`meanCoverTime_dirac_univ_le_mul_harmonic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MatthewsBound.html#ProbabilityTheory.Kernel.meanCoverTime_dirac_univ_le_mul_harmonic)). It is proved by a recursion over target sets rather than by a random ordering, and it also gives `t_hit · H_#B` for any finite target `B` from any initial law.
- **The hitting time identity** — on a preconnected electrical network, `E_a τ_z = Σ_x c(x) v(x)`, where `v` is the voltage of the unit current from `a` to `z`. This is Tetali's identity, Lyons–Peres Proposition 2.20 ([`meanHittingTime_walk_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum)).
- **The linear equations for mean hitting times** — on a countable state space, with no irreducibility, `x ↦ E_x τ_A` is the least `[0, ∞]`-valued solution of the first-step equations ([`isLeast_meanHittingTime_of_countable`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime_of_countable)). On a finite space where `A` is reachable from every state, it is the unique real solution ([`meanHittingTime_ne_top_and_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.html#ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff)).

### Notable definitions and infrastructure

- **Mean hitting time and mean cover time** ([`meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime), [`meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanCoverTime)) — expectations in `[0, ∞]` of the first entrance and cover times, so statements need no finiteness hypotheses. The cover time is now known to be a stopping time, which lets the strong Markov property be applied at it.
- **The strong Markov property for nonnegative functionals** ([`setLIntegral_stoppedValue_shift_iterate_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongMarkov/Lintegral.html#MeasureTheory.Measure.setLIntegral_stoppedValue_shift_iterate_markovChainLaw)) — integrals of the shifted path over events before a stopping time. This is the form Matthews' arguments use, and the lower bound will need it too.
- **Detailed balance for the fundamental matrix** ([`IsReversible.measureReal_mul_fundamentalMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.IsReversible.measureReal_mul_fundamentalMatrix)) — `π(x) Z(x, y) = π(y) Z(y, x)` for a reversible chain. It is the symmetry behind the cycle identity.

### Roadmap coverage

Layers 1 and 2 are done: every numbered target, 1.1–2.4, is proved. I could not find in the index the aperiodic series form `π(x) E_π τ_x = Σ_t (P^t(x, x) − π(x))` from 2.2's bullet, or Layer 2's worked checks (the two-state and exchange chains). Layer 4 is partial: 4.1 and 4.2 are proved, and Matthews' lower bound (4.3) is missing. Layer 3 is untouched. The index has the mixing time and the fundamental matrix but no bound of the mixing time by hitting times.

## The frontier

- **Matthews' lower bound (4.3)** — `E_x τ_cov^A ≥ t_min^A · H_(|A| − 1)` for every start. The stopping-time and strong Markov machinery built for 4.2 is in place. What remains is the argument itself, including the strong Markov step at `τ_A` for starts outside `A`.
- **The aperiodic series for hitting from stationarity (2.2, bullet)** — `π(x) E_π τ_x = Σ_t (P^t(x, x) − π(x))` for aperiodic chains. It needs the series form of `Z` from MCMCAsymptoticVariance 1.2, which I did not find in the index, and Layer 3 needs it.
- **Hitting bounds mixing (3.1)** — `t_mix(1/4) ≤ 2 max_x E_π τ_x + 1` for lazy reversible chains. The mixing time and the lazy kernel exist. It still needs the bullet above, monotone return probabilities from the spectral decomposition of MarkovChainMixing 2.1, and convergence to equilibrium.
- **Worked checks for Layers 2 and 4** — the two-state and exchange chains for the fundamental-matrix formulas, and the exact cover times of cycles, complete graphs and paths that test Matthews' bounds.
