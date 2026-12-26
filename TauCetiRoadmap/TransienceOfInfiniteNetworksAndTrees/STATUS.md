<!--tauceti-status:v1 {"roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Nash-Williams criterion at infinity (§1.4), Thomson's bound at infinity and the current (§1.5), and the wired voltage","state":"partial"},{"id":"Layer 2","remaining":"the Green function formula G(a,x) = c(x) R(a ↔ ∞) P_x(τ_a \u003c ∞) and T. Lyons's criterion","state":"untouched"},{"id":"Layer 3","remaining":"the biased network and Lyons's theorem: transience for 0 \u003c λ \u003c br T and recurrence for λ \u003e br T (§§3.2–3.3)","state":"partial"}],"readme_sha":"91cf383bcd096feed8ef37a099b6b10dce2d5b673cac400b382769bc4bee6782","roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: TransienceOfInfiniteNetworksAndTrees

This file documents the status of the TransienceOfInfiniteNetworksAndTrees roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 1 are in: the resistance to infinity, the exhaustion theorem and Dirichlet's principle at infinity. The rest of Layer 1 is not: the Nash-Williams criterion, Thomson's bound at infinity and the current. Layer 2 has no theorem yet, and in Layer 3 only the energy bound for dominated tree flows (§3.1) is proved, so neither half of Lyons's theorem is.

### Named results

- **The exhaustion theorem** (Lyons–Peres Exercise 2.4) — along any increasing exhaustion by finite sets, the wired resistances increase to R(a ↔ ∞), so the limit does not depend on the exhaustion. [`tendsto_wiredResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Dirichlet.html#TauCeti.ElectricalNetwork.tendsto_wiredResistance)
- **Dirichlet's principle at infinity** (Lyons–Peres Exercise 2.93) — 1/R(a ↔ ∞) is the infimum of the energies of finitely supported potentials equal to 1 at a. [`inv_resistanceToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Dirichlet.html#TauCeti.ElectricalNetwork.inv_resistanceToInfty)
- **The energy bound for dominated flows** (Lyons–Peres Proposition 3.4, with an explicit constant) — a tree flow with θ(x) ≤ w_{|x|} c(x) has energy at most (∑ w_n) times its strength. [`IsFlow.tsum_sq_div_le_tsum_mul_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.tsum_sq_div_le_tsum_mul_strength)
- **The flow characterization of the branching number** (Lyons–Peres (3.4)) — br T is the supremum of the t admitting a flow of positive strength bounded by t^(−|x|). This is the tree input for transience below br T. [`branchingNumber_eq_sSup_flow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber_eq_sSup_flow)
- **König's lemma for locally finite graphs** — if infinitely many vertices are reachable from a, there is a ray from a. It is the compactness step in the Nash-Williams route. [`exists_ray_of_infinite_reachable`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ray.html#SimpleGraph.exists_ray_of_infinite_reachable)

### Notable definitions and infrastructure

- **Wired networks and the resistance to infinity.** The [wired network](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Basic.html#TauCeti.ElectricalNetwork.wired) merges everything outside a finite set into one vertex. [`resistanceToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Basic.html#TauCeti.ElectricalNetwork.resistanceToInfty) is the supremum of its resistances. Every later theorem is stated against this pair.
- **Unit flows to infinity and their energy.** [`IsUnitFlowToInfty`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Infinite/Current.html#TauCeti.ElectricalNetwork.IsUnitFlowToInfty) and its energy in [0, ∞] are defined, and affine combinations of unit flows are unit flows. These are the objects of Thomson's bound at infinity, of the current, and of the parallelogram argument for its uniqueness.
- **The walk on infinite networks.** The walk kernel and vertex weights now make sense on infinite vertex types. On a [locally finite](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Basic.html#TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork) preconnected network the walk is [irreducible](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.html#TauCeti.ElectricalNetwork.IsLocallyFiniteNetwork.isIrreducible_walk). Induced networks, a k-step Markov property and first-entrance lemmas for hitting times are the start of what the Green function coupling needs.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except for the wired voltage, which the index does not contain and the current of §1.5 needs. §§1.2 and 1.3 are done. §1.4 has only its preliminaries: König's lemma, finiteness of what a cut leaves reachable, and positivity of cutset conductance. §1.5 has its definitions but neither theorem. Layer 2 is untouched: the walk and supporting probability lemmas are in place, but neither the Green function formula nor T. Lyons's criterion is proved. Layer 3 is partial. §3.1 is done, with its branching-number inputs. The biased network and both halves of Lyons's theorem (§§3.2–3.3) are not in the index.

## The frontier

- **Thomson's bound at infinity (§1.5, first half).** R(a ↔ ∞) is at most the energy of any unit flow to infinity, and no such theorem is in the index yet. The definitions are in place. What remains is restricting a flow to a wired network, using local finiteness and Cauchy–Schwarz, and applying the finite [Thomson bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.effResistance_le_flowEnergy). It is on the critical path to transience below br T.
- **The Nash-Williams criterion at infinity (§1.4).** Disjoint finite cutsets give ∑_k (∑_{e ∈ Π_k} c(e))⁻¹ ≤ R(a ↔ ∞). The König and positivity steps have landed. What remains is choosing a finite S that contains each reachable set and transferring the finite inequality to the wired network. Recurrence above br T needs it.
- **The Green function formula (§2.1).** G(a, x) = c(x) R(a ↔ ∞) P_x(τ_a < ∞) is still to prove. The coupling between the walk on N and the walk on the wired network is the longest step, and its Markov-property and hitting-time tools are only partly assembled.
- **Lyons's theorem (§§3.2–3.3).** Still needed: the biased network RW_λ, transience for 0 < λ < br T, and recurrence for λ > br T. Transience waits on Thomson's bound and §2.1, and recurrence on §1.4 and §2.1.
- **The current and T. Lyons's criterion (§1.5 second half, §2.2).** The wired voltage, the limit current of energy R(a ↔ ∞) with its uniqueness, and the finite-energy flow from transience all remain. They are off the critical path to Lyons's theorem.
