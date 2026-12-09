<!--tauceti-status:v1 {"roadmap":"HittingAndCoverTimes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the real linear system with finiteness and uniqueness (1.3) and the hitting time identity on networks (1.4)","state":"partial"},{"id":"Layer 2","remaining":"the mean hitting time formula via the fundamental matrix, hitting from stationarity, random target lemma, cycle identity","state":"untouched"},{"id":"Layer 3","remaining":"t_mix(1/4) ≤ 2 max_x E_π τ_x + 1 for lazy reversible chains","state":"untouched"},{"id":"Layer 4","remaining":"Matthews' upper and lower bounds (4.2, 4.3)","state":"partial"}],"readme_sha":"8cea7afa8af8753deb901dc04aff6b29b9660573fe7267ac90b6fca58cd20d19","roadmap":"HittingAndCoverTimes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: HittingAndCoverTimes

This file documents the status of the HittingAndCoverTimes roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Mean hitting times and the first-step equations they satisfy are done (Layer 1's sections 1.1 and 1.2). Cover times and their means are defined, which is Layer 4's section 4.1. The real linear system, the network identity, Matthews' bounds, the fundamental-matrix formulas of Layer 2 and the mixing bound of Layer 3 have not landed.

### Named results

- **The least solution of the first-step equations**: on a countable state space and for any Markov kernel, `x ↦ E_x τ_A` is the least `[0, ∞]`-valued function vanishing on `A` that satisfies `h(x) = 1 + Σ_y P(x, y) h(y)` off `A`. No irreducibility is assumed. This is Norris's minimal-solution theorem, [`isLeast_meanHittingTime_of_countable`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime_of_countable). The same characterisation holds on general measurable state spaces, with the sum replaced by an integral against the kernel ([`isLeast_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime)).
- **First-step analysis of mean hitting times**: started outside `A`, the mean hitting time is one step plus the average of the mean hitting times from the next state ([`meanHittingTime_dirac_of_notMem`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime_dirac_of_notMem)). Its companion says every supersolution of the equations dominates the mean hitting times ([`meanHittingTime_dirac_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime_dirac_le)).
- **First-step analysis of the mean return time**: the mean return time to `x` is `1 + ∫ E_y τ_x d κ x`, the identity that Layer 2's route combines with Kac's formula ([`meanReturnTime_eq_one_add_lintegral_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanReturnTime_eq_one_add_lintegral_meanHittingTime)).
- **Hitting is no slower than covering**: the mean hitting time of a state in the target set is at most the mean cover time of that set, which is LPW (11.2) ([`meanHittingTime_le_meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanHittingTime_le_meanCoverTime)).

### Notable definitions and infrastructure

- **Mean hitting time** ([`meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime)): the expected first entrance time counted from time zero, valued in `[0, ∞]`. It is `⊤` when the set is missed with positive probability, and from an initial law it is the mixture of the means from fixed states. Every later layer is stated in terms of it.
- **Cover time and mean cover time** ([`Finset.coverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#Finset.coverTime), [`meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanCoverTime)): the cover time is the largest of the hitting times of the target states along a path. Its basic properties are in place: it is monotone in the target, it equals the hitting time for a singleton, and it is measurable. These are the objects Matthews' bounds are about.
- **The Markov property from a fixed state** ([`markovChainLaw_dirac_map_shift_iterate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MarkovProperty.html#TauCeti.Probability.markovChainLaw_dirac_map_shift_iterate)): the path seen from time `n` is the chain restarted at the time-`n` state, stated both as a law and for integrals. This is the form the first-step arguments use.

### Roadmap coverage

Layer 1 is partial: 1.1 and 1.2 are done, and the real linear system (1.3) and the hitting time identity on networks (1.4) remain. Layer 4 is partial: 4.1 is done, and both of Matthews' bounds (4.2, 4.3) remain. Layers 2 and 3 are untouched.

## The frontier

- **The real linear system (1.3)**: show that on a finite state space where `A` is reachable from every state, every `E_x τ_A` is finite and is the unique real solution of the first-step equations. Both the Markov property and the least-solution theorem are in hand. What remains is the geometric tail bound and the maximum-principle uniqueness argument. This target unblocks 1.4 and all of Layer 2.
- **Matthews' upper bound (4.2)**: `E_x τ_cov ≤ t_hit H_(n − 1)`. This needs only 4.1 and Tau Ceti's strong Markov property, so it can start now. The work is the random-permutation argument.
- **Matthews' lower bound (4.3)**: the matching bound by `t_min^A H_(|A| − 1)`. It uses the same machinery as 4.2, plus the strong Markov property at `τ_A` for starts outside `A`.
- **The hitting time identity on networks (1.4)**: `E_a τ_z = Σ_x c(x) v(x)`. It waits on 1.3 and on the network and voltage definitions of ElectricalNetworksAndRandomWalks, including invertibility of the grounded Laplacian.
- **The mean hitting time formula (2.1), then Layers 2 and 3**: this needs 1.3, Kac's formula from MarkovChainsAndRenewal, and the fundamental-matrix identities from MCMCAsymptoticVariance. The first-step return-time identity it uses is already proved. Layer 3's mixing bound comes after 2.2 and also needs MarkovChainMixing's spectral decomposition.
