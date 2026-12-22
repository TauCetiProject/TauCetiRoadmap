<!--tauceti-status:v1 {"roadmap":"GibbsMeasuresAndTheIsingModel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"prose target only: the Gibbs measures as the closed convex hull of limits of finite-volume kernels","state":"done"},{"id":"Layer 3","remaining":"3.2: uniqueness in one dimension under a bounded boundary interaction, and for finite-range potentials on ℤ","state":"partial"},{"id":"Layer 4","remaining":"4.2 plus and minus states (existence, invariance, bracketing, extremality, ergodicity) and 4.3 the uniqueness criterion and magnetization","state":"partial"},{"id":"Layer 5","remaining":"one-dimensional uniqueness, Peierls' estimate and spontaneous magnetization in d = 2, and the bounds on the critical inverse temperature","state":"partial"}],"readme_sha":"980d1aa38f37343823cd41e6bcd6ae494c2f320aa65c0e2c42117cd35acffaad","roadmap":"GibbsMeasuresAndTheIsingModel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GibbsMeasuresAndTheIsingModel

This file documents the status of the GibbsMeasuresAndTheIsingModel roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory is done: extremal Gibbs measures (Layer 1) and existence with the Gibbsian specification of a potential (Layer 2) are complete. In Layer 3 only uniqueness in one dimension is missing. The Ising model has its finite-volume monotonicity and its high-temperature uniqueness. The plus and minus states, Peierls' argument and the critical inverse temperature have not begun.

### Named results

- **High-temperature uniqueness for the Ising model**: if `2d tanh|β| < 1`, the Ising model on `ℤ^d` has exactly one Gibbs measure for every field `h`. This is the README's 5.1 high-temperature target, in the sharper `tanh` form ([`existsUnique_isIsingGibbs_of_tanh`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/HighTemperature.html#TauCeti.existsUnique_isIsingGibbs_of_tanh)).
- **The FKG inequality for the Ising model**: for `β ≥ 0`, any field and any boundary condition, functions that are nondecreasing in the spins are positively correlated under the finite-volume kernel ([`isingKernel_fkg`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Basic.html#TauCeti.isingKernel_fkg)).
- **Dobrushin's uniqueness theorem**: a quasilocal specification on the full shift with `sup_i ∑_j c_ij < 1` has exactly one Gibbs measure ([`existsUnique_isGibbs_of_dobrushin`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.Specification.existsUnique_isGibbs_of_dobrushin)). For a potential, it yields [uniqueness at high temperature](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Dobrushin.html#TauCeti.Potential.existsUnique_isGibbs_of_highTemperature).
- **The extremal decomposition**: one tail-measurable kernel splits every finite Gibbs measure into extreme ones ([`exists_extremalDecomposition`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Decomposition/Basic.html#TauCeti.Specification.exists_extremalDecomposition)). The mixing law is [unique](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Decomposition/Uniqueness.html#TauCeti.Specification.join_eq_join_iff_of_ae_mem_extremePoints).
- **Extremal means tail-trivial**: a Gibbs measure is extreme exactly when every tail event has measure 0 or 1 ([`mem_extremePoints_gibbsMeasures_iff_measure_eq_zero_or_one`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Tail.html#TauCeti.Specification.mem_extremePoints_gibbsMeasures_iff_measure_eq_zero_or_one)).

### Notable definitions and infrastructure

- **The Gibbsian specification of a potential**: for an absolutely summable potential, the finite-volume Gibbs distributions form a quasilocal specification, and its Gibbs measures are the solutions of the integrated DLR equations. Every abstract theorem of Layers 1–3 applies to concrete models through it ([`gibbsSpecification`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Specification.html#TauCeti.Potential.gibbsSpecification)).
- **The Ising potential and kernels**: the nearest-neighbour potential on `ℤ^d`, with its kernels and Gibbs measures. It is proved absolutely summable and, for `β ≥ 0`, submodular, which is what the FKG and Holley inequalities need ([`isingPotential`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Ising/Basic.html#TauCeti.isingPotential)).
- **The sharp oscillation bound**: Dobrushin's coefficient of a potential is at most the tanh of half the summed oscillations of the energies linking two sites. This is how every high-temperature statement is proved ([`dobrushinCoeff_gibbsKernel_le_tanh`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Dobrushin.html#TauCeti.Potential.dobrushinCoeff_gibbsKernel_le_tanh)).

### Roadmap coverage

- **Layer 1 is done**, including its prose targets: [tail-measurable functions are almost surely constant exactly under extreme measures](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Tail.html#TauCeti.Specification.mem_extremePoints_gibbsMeasures_iff_exists_ae_eq_const), and the decomposing measure is unique. Extremality is phrased through extreme points rather than a separate `IsExtremalGibbs` predicate.
- **Layer 2 is done.** This covers existence and boundary insensitivity (2.1), and potentials with their quasilocal specifications (2.2). The only unproved piece is the prose target that the Gibbs measures are the closed convex hull of the limits of finite-volume kernels.
- **Layer 3 is partial.** Section 3.1 is done, including the oscillation bound and the high-temperature corollary. Nothing from 3.2 (one dimension) has landed.
- **Layer 4 is partial.** Section 4.1 is done: FKG, monotonicity in the boundary condition, and the plus kernel decreasing in the volume. The plus and minus states (4.2) and the uniqueness criterion through the magnetization (4.3) have not begun.
- **Layer 5 is partial.** High-temperature uniqueness is proved. The other targets are missing: uniqueness in one dimension, Peierls' estimate, spontaneous magnetization, and the critical inverse temperature with its bounds.

## The frontier

- **The plus and minus states (4.2)**: define them as limits of the plus and minus kernels. Then prove existence, translation invariance, the spin flip, bracketing, extremality and ergodicity. The inputs are now all in place: the decrease of the plus kernel in the volume, quasilocality of the Ising specification, and the Layer 1 characterisation of extremality.
- **Uniqueness in one dimension (3.2, and the `d = 1` half of 5.1)**: prove uniqueness under a bounded boundary interaction, then for finite-range potentials on `ℤ`, then for the one-dimensional Ising model at every `β` and `h`. Its Layer 1 inputs (singularity of distinct extreme measures, almost-sure limits) are proved.
- **The uniqueness criterion and the magnetization (4.3)**: uniqueness holds exactly when `μ⁺ = μ⁻`, which in turn holds exactly when the one-point magnetizations agree. Also needed: monotonicity and right-continuity of the magnetization in `h`. This needs 4.2.
- **Peierls' argument in two dimensions (5.2)**: the contour estimate, the count of surrounding dual cycles, and spontaneous magnetization. This needs 4.2–4.3 and the surrounding-cycle and path-count results of BernoulliPercolation.
- **The critical inverse temperature (5.3)**: once `isingCriticalBeta` is defined, the lower bound and `β_c(1) = ∞` follow from the uniqueness results. The upper bound `β_c(2) ≤ 0.88` waits on Peierls.
