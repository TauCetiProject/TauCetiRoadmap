<!--tauceti-status:v1 {"roadmap":"MetastabilityAndCapacitiesOfMarkovChains","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.3 the renewal bound h_{A,B}(y) ≤ cap({y}, A)/cap({y}, B); §3.1 bullet: g_B(x, y) c(y) as mean visits to y before τ_B","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"e7943a36f629f6acaf0873f5adf47362ccb0923a52e33cf6a79870af07a8c87a","roadmap":"MetastabilityAndCapacitiesOfMarkovChains","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: MetastabilityAndCapacitiesOfMarkovChains

This file documents the status of the MetastabilityAndCapacitiesOfMarkovChains roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. That covers the potential-theoretic objects between sets and both variational principles, Dirichlet's and Thomson's. Layer 3 is partial: the Green function and the mean hitting time formula are proved, and the renewal bound is missing. Layer 4, on metastable sets, exit times and the principal Dirichlet eigenvalue, has not begun.

### Named results

- **The mean hitting time formula**: started from the equilibrium measure on `A`, the walk hits `B` in mean time `Σ_y c(y) h_{A,B}(y)/cap(A, B)`, whenever every vertex can reach `B` ([`meanHittingTime_equilibriumMeasure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EquilibriumHittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_equilibriumMeasure)). The single-vertex form, BEGK (3.26), expresses `E_x τ_B` through the one capacity `cap({x}, B)` ([`meanHittingTime_walk_eq_sum_hitBefore_div_capacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EquilibriumHittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum_hitBefore_div_capacity)).
- **The Green function through capacities**: outside `B`, the inverse of the restricted Laplacian is `g_B(x, y) = P_y(τ_x < τ_B)/cap({x}, B)` ([`dirichletGreen_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.dirichletGreen_apply)). It is symmetric, and outside a single vertex its diagonal is the effective resistance ([`dirichletGreen_singleton_apply_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.dirichletGreen_singleton_apply_self)).
- **Thomson's principle for sets**: between disjoint sets of positive capacity, `1/cap(A, B)` is the least energy of a unit flow from `A` to `B` ([`isLeast_flowEnergy_capacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Thomson.html#TauCeti.ElectricalNetwork.isLeast_flowEnergy_capacity)). The normalized equilibrium current is the only flow that attains it ([`flowEnergy_eq_one_div_capacity_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Thomson.html#TauCeti.ElectricalNetwork.flowEnergy_eq_one_div_capacity_iff)).
- **Dirichlet's principle for sets**: `cap(A, B)` is the least Dirichlet energy of a potential equal to `1` on `A` and `0` on `B`, and the equilibrium potential attains it ([`isLeast_dirichletEnergy_capacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.isLeast_dirichletEnergy_capacity)). On a connected network that minimizer is unique.
- **The two-point capacity is the effective conductance**: on a connected network, `cap({a}, {z}) = 1/R(a ↔ z)` ([`capacity_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.capacity_singleton)). This ties the roadmap to the electrical-network effective resistance.

### Notable definitions and infrastructure

- **The capacity** ([`capacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.capacity)) is the weighted sum of escape probabilities, not normalized by the total weight. Every bound in Layers 3 and 4 is phrased through it.
- **The equilibrium measure** ([`equilibriumMeasure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.equilibriumMeasure)) is the starting law of the mean hitting time formula. On a single vertex of positive capacity it is the point mass.
- **The Dirichlet Green function** ([`dirichletGreen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.dirichletGreen)) is the inverse of the Laplacian restricted to the states outside a finite set `B`. With it, mean hitting times become `E_x τ_B = Σ_{y ∉ B} g_B(x, y) c(y)` ([`toReal_meanHittingTime_walk_eq_sum_dirichletGreen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.toReal_meanHittingTime_walk_eq_sum_dirichletGreen)), which is the first step of the exit-time bound in 4.1.

### Roadmap coverage

Layers 1 and 2 are done. In several places the statements are weaker in their hypotheses than the roadmap asks. The complementary potentials need only reachability. The Green function and the mean hitting time formula need only that every vertex can reach `B`, not a connected network. Thomson's principle needs only positive capacity. Layer 3 is partial:

- §3.1 is done except for its visits bullet. The tree index has the visit count only point to point (the expected number of visits to `a` before `z`), not the identification of `g_B(x, y) c(y)` with the mean visits to `y` before `τ_B`.
- §3.2 is done with all three of its bullets.
- §3.3, the renewal bound, has no counterpart in the tree index.

Layer 4 is untouched. A search of the tree index finds no metastable set, exit-time bound, principal Dirichlet eigenvalue of a network or hitting-time Poincaré inequality. The Dirichlet eigenvalues in the index belong to elliptic PDE on domains, not to networks.

## The frontier

- **The renewal bound (§3.3)**: prove `h_{A,B}(y) ≤ cap({y}, A)/cap({y}, B)` for `y ∉ A ∪ B`. It needs only §§1.1 and 2.1, both done, and the strong Markov property ([`markovChainLaw_restrict_map_stoppedValue_shift_iterate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongMarkov/Basic.html#MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate)), which exists. It is the last open part of Layer 3 apart from the visits bullet, and §4.2 waits on it.
- **Exit times from a metastable set (§4.1)**: define `IsMetastableSet` and prove `E_z τ_M ≤ |V ∖ M|/b`. Its route uses only §§1.1, 2.1 and 3.1. The Green-function expression for `E_z τ_M` and the symmetry of `g_M` are now in place, so the work can start now.
- **The principal Dirichlet eigenvalue (§4.3)**: define `λ_B` as a constrained infimum of the Dirichlet energy and identify it as the least eigenvalue outside `B`. It depends only on the Dirichlet energy. Once it lands, §4.4 can follow, because the mean hitting time formula it needs is done.
- **Visits before hitting a set (§3.1, bullet)**: show that `g_B(x, y) c(y)` is the mean number of visits to `y` before `τ_B` from `x`, extending the existing point-to-point visit count to general `B`.
- **Sharp exit-time bounds (§4.2)**: the two-sided estimates for `cap({x}, B) E_x τ_B`. They follow from the single-vertex mean hitting time formula, which is done, once the renewal bound is in.
