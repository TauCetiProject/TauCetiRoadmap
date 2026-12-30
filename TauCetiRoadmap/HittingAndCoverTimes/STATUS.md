<!--tauceti-status:v1 {"roadmap":"HittingAndCoverTimes","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"worked checks: the two-state and exchange-chain fundamental matrices and their hitting times","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"worked checks: exact cover times of the cycle, of general paths, and the star example for the lower bound","state":"done"}],"readme_sha":"c5809f1ceebde952bfd83d810578f037927d42dc5da56128642fa097f2aa7ec2","roadmap":"HittingAndCoverTimes","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: HittingAndCoverTimes

This file documents the status of the HittingAndCoverTimes roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered target, 1.1 through 4.3, is proved. That includes both summits that were still open, the mixing bound by hitting times and Matthews' lower bound. What remains is a handful of the README's worked checks: exact cover times of cycles, of paths in general and of the star, and the two-state and exchange-chain fundamental matrices.

### Named results

- **Hitting times bound mixing times** — for a lazy chain reversible with respect to `π`, `t_mix(1/4) ≤ 2 max_x E_π τ_x + 1`. This is Levin–Peres Theorem 10.22 ([`mixingTime_le_of_lazy`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Mixing.html#ProbabilityTheory.Kernel.IsReversible.mixingTime_le_of_lazy)). A [form for every accuracy](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Mixing.html#ProbabilityTheory.Kernel.IsReversible.mixingTime_le_ofReal_mul_iSup_meanHittingTime_add_one), `t_mix(ε) ≤ (8ε²)⁻¹ max_x E_π τ_x + 1`, comes with it.
- **Matthews' bounds** — the mean cover time lies between `t_min · H_(n − 1)` and `t_hit · H_(n − 1)`. The [upper bound](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MatthewsBound.html#ProbabilityTheory.Kernel.meanCoverTime_dirac_univ_le_mul_harmonic) holds from every start. The [lower bound](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MatthewsBound.html#ProbabilityTheory.Kernel.mul_harmonic_le_meanCoverTime) holds for every finite target `A` and every initial law, with `t_min^A` and `H_(|A| − 1)`.
- **The mean hitting time formula** — for an irreducible finite chain, periodic or not, `E_x τ_y = (Z(y, y) − Z(x, y))/π(y)`. This is Aldous–Fill Lemma 2.12 ([`meanHittingTime_dirac_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/FundamentalMatrix.html#ProbabilityTheory.Kernel.meanHittingTime_dirac_eq)). Hitting from stationarity, the random target lemma and the cycle identity for reversible chains all follow from it.
- **Hitting from stationarity as a series** — `π(x) E_π τ_x = Σ_t (P^t(x, x) − π(x))`, Levin–Peres Proposition 10.26 ([`hasSum_measureReal_pow_apply_singleton_self_sub`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/Mixing.html#ProbabilityTheory.Kernel.Invariant.hasSum_measureReal_pow_apply_singleton_self_sub)). The mixing bound is built on this identity.
- **The linear equations for mean hitting times** — on a countable state space, `x ↦ E_x τ_A` is the least `[0, ∞]`-valued solution of the first-step equations ([`isLeast_meanHittingTime_of_countable`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime_of_countable)). On a finite space where `A` is reachable from every state, it is the unique real solution ([`meanHittingTime_ne_top_and_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.html#ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff)).

### Notable definitions and infrastructure

- **Mean hitting time and mean cover time** ([`meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime), [`meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanCoverTime)) — expectations in `[0, ∞]`, so statements need no finiteness hypotheses. An infinite hitting time makes a bound hold trivially, which lets the Matthews bounds be stated without irreducibility, as the README asks.
- **A harmonic bound from a recursion over finite sets** ([upper](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/FinsetRecursion.html#TauCeti.le_mul_harmonic_card_of_card_mul_le_sum_erase), [lower](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/FinsetRecursion.html#TauCeti.mul_harmonic_card_le_of_sum_erase_le_card_mul)) — a purely combinatorial lemma. It replaces the random permutation of the textbook proofs, and both Matthews bounds reduce to a one-step inequality on target sets.
- **Monotone return probabilities** ([`antitone_measureReal_pow_apply_singleton_self`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Spectral.html#ProbabilityTheory.Kernel.IsReversible.antitone_measureReal_pow_apply_singleton_self)) — for a lazy reversible chain, `t ↦ P^t(x, x)` is nonincreasing, because the spectrum of a lazy kernel is nonnegative. This is the spectral input to the mixing bound.

### Roadmap coverage

All four layers are done in their numbered targets. Layer 1 includes Tetali's [hitting time identity on networks](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum). Layer 2 now has the aperiodic series form of 2.2's bullet that the previous report could not find. Layer 3 has all of 3.1's checks: the exchange chain, a lazy rotation (of length 20 rather than the README's 11), and the [lazy 4-cycle with `t_mix(1/4) = 1`](https://taucetiproject.org/docs/TauCeti/Examples/Probability/MarkovChain/HittingTimeMixing.html#TauCeti.Examples.HittingTimeMixing.mixingTime_cycleWalk_four). Some worked checks are still missing from the index:

- **Layer 2:** the two-state and exchange-chain fundamental matrices.
- **Layer 4:** the cycle's cover time `n(n − 1)/2`, the general path formula and the star example for 4.3. The complete graph, with and without loops, is in. Only the three-vertex path from an end ([`meanCoverTime_unitPath`](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/ElectricalNetwork/CoverTime.html#TauCeti.Examples.ElectricalNetworkCoverTime.meanCoverTime_unitPath)) is there.

## The frontier

- **Cover time of the cycle (4.1 check)** — `E_0 τ_cov = n(n − 1)/2` for the uniform walk on the `n`-cycle, with the `n = 4` value `6` testing both Matthews bounds. The exact hitting times `k(n − k)` on the cycle ([`meanHittingTime_dirac_cycleStep`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/LazyCycle.html#TauCeti.Probability.meanHittingTime_dirac_cycleStep)) are in place.
- **Cover times of paths and the star (4.1, 4.3 checks)** — the general formula `E_k τ_cov = (n − 1)² + k(n − 1 − k)` on the path, and the star with `A = {1, 2}`, where `E_0 τ_cov^A = 5`. The star checks the lower bound from a start outside `A`.
- **Fundamental-matrix checks (2.1–2.3)** — the two-state chain with `P(a, b) = 1/3`, `P(b, a) = 1/2`, and the periodic exchange chain, with their `Z`, hitting times and trace.
