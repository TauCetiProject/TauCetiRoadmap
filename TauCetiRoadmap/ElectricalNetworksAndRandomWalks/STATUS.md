<!--tauceti-status:v1 {"roadmap":"ElectricalNetworksAndRandomWalks","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Thomson's principle and unit flows, Rayleigh monotonicity, symmetry and triangle inequality of R, the Nash-Williams inequality","state":"partial"},{"id":"Layer 3","remaining":"escape probability formula, commute time identity, Foster's theorem","state":"untouched"}],"readme_sha":"8cc739d8aba63e59692f453083830aaa33cbe8285bd1dbe627a597c26a5638a7","roadmap":"ElectricalNetworksAndRandomWalks","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ElectricalNetworksAndRandomWalks

This file documents the status of the ElectricalNetworksAndRandomWalks roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: networks and their random walk, the maximum principle, the Dirichlet problem, and harmonicity of hitting probabilities. Layer 2 is done through Dirichlet's principle. Unit flows, Thomson's principle and everything that depends on them are still open. Layer 3 (escape probabilities, commute times, Foster's theorem) has not begun.

### Named results

- **Dirichlet's principle** — on a preconnected network with `a ≠ z`, the least Dirichlet energy of a potential equal to `1` at `a` and `0` at `z` is `1/R(a ↔ z)`. It is attained only by the rescaled voltage ([`isLeast_dirichletEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.isLeast_dirichletEnergy), [`dirichletEnergy_eq_inv_effResistance_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.dirichletEnergy_eq_inv_effResistance_iff)). A [general form](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.dirichletEnergy_le_of_harmonicAt) holds for any boundary set.
- **Effective resistance as voltage drop over current** — on a preconnected network, every potential harmonic away from `a` and `z` with `W a ≠ W z` gives `R(a ↔ z) = (W a − W z) / (current out of a)` ([`effResistance_eq_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.effResistance_eq_div)).
- **The Dirichlet problem** — if every vertex can reach the boundary, any boundary values extend uniquely to a potential harmonic off the boundary ([`existsUnique_harmonic_extension`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/DirichletProblem.html#TauCeti.ElectricalNetwork.existsUnique_harmonic_extension)). The hypothesis is per component, which is weaker than the roadmap's connectivity.
- **The maximum principle** — a potential harmonic at the interior vertices of a component that meets the boundary is bounded at each vertex by some boundary value in the same component ([`exists_mem_le_of_harmonicAt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Harmonic.html#TauCeti.ElectricalNetwork.exists_mem_le_of_harmonicAt)).
- **Harmonicity of hitting probabilities** — `x ↦ P_x(τ_A < τ_B)` is harmonic at every vertex outside `A` and `B`, with no connectivity assumed ([`sum_cond_mul_hitBefore_sub_eq_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HitBefore.html#TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero)).

### Notable definitions and infrastructure

- **The network random walk** ([`walk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.html#TauCeti.ElectricalNetwork.walk)) is [reversible](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.html#TauCeti.ElectricalNetwork.isReversible_walk) with respect to `c(x)/c_G`. It is irreducible on preconnected networks. [Every reversible kernel is such a walk](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.html#TauCeti.ElectricalNetwork.walk_ofIsReversible), so the electrical results apply to any reversible finite chain.
- **The voltage** ([`voltage`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.voltage)) is read off the inverse of the grounded Laplacian. That Laplacian is [invertible exactly on connected networks](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.isUnit_det_groundedLaplacian_iff), which pins down the roadmap's junk-value conventions for disconnected networks.
- **First-step analysis for Markov chains** ([`markovChainLaw_dirac_hittingAfter_lt_of_notMem`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HitBefore.html#TauCeti.Probability.markovChainLaw_dirac_hittingAfter_lt_of_notMem)) is proved for general chains, alongside a [mean-visits formula](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Visits.html#MeasureTheory.Measure.lintegral_encard_setOf_succ_eq_markovChainLaw) `ℙ(T_y⁺ < ∞)·(1 − ρ_y)⁻¹`. Both are the probabilistic tools that 3.1 will need.

### Roadmap coverage

Layer 1 (1.1–1.3) is done. In places it is proved under preconnectedness or per-component hypotheses rather than full connectivity. A path example checks the hitting probability `2/3`. Layer 2 is partial. 2.1 (Laplacian, grounded Laplacian, voltage, `effResistance_eq_div`) and 2.2 (Dirichlet's principle with uniqueness) are done. From 2.5 only positivity has landed. 2.3 (unit flows, Thomson's principle), 2.4 (Rayleigh monotonicity), symmetry and the triangle inequality in 2.5, and 2.6 (Nash-Williams) are untouched. Layer 3 is untouched.

## The frontier

- **Rayleigh's monotonicity law (2.4)** — `effResistance_le_of_cond_le` remains. Its route uses only Dirichlet's principle, which is now available, so this is the nearest target.
- **Thomson's principle (2.3)** — `IsUnitFlow`, `flowEnergy`, `isLeast_flowEnergy` and uniqueness of the minimising flow (the unit current) all remain. The voltage and the unit current out of `a` from 2.1 are in place.
- **Effective resistance is a metric (2.5)** — symmetry and the triangle inequality remain. The roadmap's route to symmetry goes through Thomson's principle. The triangle inequality uses the maximum principle, which is done.
- **Nash-Williams inequality (2.6)** — the cut estimate and `sum_inv_le_effResistance` remain. Both depend on Thomson's principle.
- **Escape probability, commute time and Foster's theorem (Layer 3)** — `escapeProb_eq` needs hitting probabilities identified with the rescaled voltage, using the harmonicity and uniqueness results already present. The commute time identity and Foster's theorem also need Kac's formula from MarkovChainsAndRenewal. Whether that formula is available is not established here.
