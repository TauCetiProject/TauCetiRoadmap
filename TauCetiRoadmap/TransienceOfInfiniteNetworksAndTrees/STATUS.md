<!--tauceti-status:v1 {"roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"T. Lyons's criterion (§2.2): transience gives a unit flow to infinity of finite energy, on networks not assumed connected or infinite","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"91cf383bcd096feed8ef37a099b6b10dce2d5b673cac400b382769bc4bee6782","roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: TransienceOfInfiniteNetworksAndTrees

This file documents the status of the TransienceOfInfiniteNetworksAndTrees roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit has been reached: Lyons's theorem is proved in both directions. Layers 1 and 3 are done. Layer 2 is done except for T. Lyons's criterion (§2.2), the theorem that a transient walk on a network that need not be connected has a unit flow to infinity of finite energy.

### Named results

- **Lyons's theorem** (Lyons–Peres Theorem 3.5) — the λ-biased walk on a locally finite tree is transient at every vertex for 0 < λ < br T, and recurrent at every vertex for λ > br T, on finite and infinite trees alike. [`isTransient_walk_biasedNetwork_of_lt_branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Tree/Lyons.html#TauCeti.LocallyFiniteTree.isTransient_walk_biasedNetwork_of_lt_branchingNumber), [`isRecurrent_walk_biasedNetwork_of_branchingNumber_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Tree/Lyons.html#TauCeti.LocallyFiniteTree.isRecurrent_walk_biasedNetwork_of_branchingNumber_lt)
- **The Green function formula** (Lyons–Peres Proposition 2.12) — on a connected, locally finite infinite network, the expected number of visits to x from a is c(x) R(a ↔ ∞) P_x(τ_a < ∞), in the recurrent case as well as the transient one. Its corollary is that the walk is [transient exactly when R(a ↔ ∞) < ∞](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Transience.html#TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isTransient_walk_iff_resistanceToInfty_lt_top). [`tsum_pow_walk_apply_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/GreenFunction.html#TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.tsum_pow_walk_apply_singleton)
- **The Nash-Williams inequality at infinity** (Lyons–Peres (2.14)) — pairwise disjoint finite cutsets separating a from infinity give R(a ↔ ∞) ≥ ∑_k (∑_{e ∈ Π_k} c(e))⁻¹. [`tsum_inv_le_resistanceToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/NashWilliams.html#TauCeti.ElectricalNetwork.tsum_inv_le_resistanceToInfty)
- **Thomson's bound at infinity** — on any locally finite network, every unit flow to infinity has energy at least R(a ↔ ∞), with no connectivity or finiteness assumed. [`resistanceToInfty_le_flowEnergyToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Current.html#TauCeti.ElectricalNetwork.resistanceToInfty_le_flowEnergyToInfty)
- **The current to infinity** (Lyons–Peres Proposition 2.12) — when R(a ↔ ∞) is finite, the limit of the wired voltages drives a unit flow of energy R(a ↔ ∞), and it is the [only one](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Current.html#TauCeti.ElectricalNetwork.IsUnitFlowToInfty.eq_of_flowEnergyToInfty_le) of energy at most R(a ↔ ∞). [`exists_currentToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Current.html#TauCeti.ElectricalNetwork.exists_currentToInfty)

### Notable definitions and infrastructure

- **Wired networks and the resistance to infinity.** The [wired network](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Basic.html#TauCeti.ElectricalNetwork.wired) merges everything outside a finite set into one vertex, and [`resistanceToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Basic.html#TauCeti.ElectricalNetwork.resistanceToInfty) is the supremum of its resistances. The [exhaustion theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Dirichlet.html#TauCeti.ElectricalNetwork.tendsto_wiredResistance) and [Dirichlet's principle at infinity](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Dirichlet.html#TauCeti.ElectricalNetwork.inv_resistanceToInfty) make it the resistance to infinity of Lyons–Peres. Every later theorem is stated against it.
- **The wired voltage.** [`wiredVoltage`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Voltage.html#TauCeti.ElectricalNetwork.wiredVoltage) increases with the finite set and [converges](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Voltage.html#TauCeti.ElectricalNetwork.tendsto_wiredVoltage) along every exhaustion, which is how the current to infinity is built.
- **The biased network of a tree.** [`biasedNetwork`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Tree/Biased.html#TauCeti.LocallyFiniteTree.biasedNetwork) puts conductance λ^(−|x|) on the edge into x. Its resistance to infinity is [finite below br T](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Tree/Biased.html#TauCeti.LocallyFiniteTree.resistanceToInfty_biasedNetwork_lt_top) and [infinite above](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Tree/Biased.html#TauCeti.LocallyFiniteTree.resistanceToInfty_biasedNetwork_eq_top), which turns Lyons's theorem into a statement about resistance.

### Roadmap coverage

**Layers 1 and 3 are done.**

- Layer 1 has every section, §§1.1–1.5. The wired currents converge in the form of pointwise convergence of the wired voltages, whose limit drives the current.
- Layer 3 has the dominated-flow energy bound (§3.1), proved earlier from the branching-number inputs, and both halves of Lyons's theorem (§§3.2–3.3).

**Layer 2 is partial.**

- The Green function formula (§2.1) is done, with the escape probability 1/(c(a) R(a ↔ ∞)) and the transience criterion.
- T. Lyons's criterion (§2.2) is not in the index. That is the statement that transience gives a finite-energy unit flow to infinity on a network that need not be connected.

## The frontier

- **T. Lyons's criterion (§2.2).** For a locally finite network that need not be connected, a walk transient at a should give a unit flow from a to infinity of finite energy. On connected infinite networks this already follows from the [transience criterion](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Transience.html#TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isTransient_walk_iff_resistanceToInfty_lt_top) and the current, but no theorem states it. The general case still needs four steps: restrict to the component of a, show that component is infinite (a finite component gives a recurrent chain), and apply §§1.5 and 2.1 there. The last step is to extend the current by zero. The component is already known to be [closed for the walk](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.html#TauCeti.ElectricalNetwork.isClosedSet_walk_setOf_reachable).
- **The critical worked examples.** At λ = br T, the README's binary tree should be recurrent and its 2-or-4-children tree transient, but neither is stated in the index. Both should now be short consequences of the Nash-Williams inequality, Thomson's bound and the transience criterion.
