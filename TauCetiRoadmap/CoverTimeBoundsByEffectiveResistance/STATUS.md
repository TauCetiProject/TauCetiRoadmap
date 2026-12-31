<!--tauceti-status:v1 {"roadmap":"CoverTimeBoundsByEffectiveResistance","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the spanning tree bound and its c_G (n − 1) form (2.1), then the 3n² bound for regular graphs (2.2)","state":"untouched"}],"readme_sha":"b640a0bd2970e263795c02465135a39c95a70012dbba91358b7f9e6a36087f27","roadmap":"CoverTimeBoundsByEffectiveResistance","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: CoverTimeBoundsByEffectiveResistance

This file documents the status of the CoverTimeBoundsByEffectiveResistance roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The voltage at a third vertex, Tetali's formula and the lower bound for the resistance of an edge are all proved. Nothing in Layer 2, the cover-time bounds, has begun, although every supplier it cites is in the library.

### Named results

- **Tetali's formula.** On a connected network, the mean time for the walk from `a` to hit `z` is `½ Σ_x c(x) (R(a ↔ z) + R(z ↔ x) − R(x ↔ a))`, so hitting times are determined by effective resistances alone ([`meanHittingTime_walk_eq_sum_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum_effResistance)). A real-valued form for preconnected networks is also proved ([`toReal_meanHittingTime_walk_eq_sum_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.toReal_meanHittingTime_walk_eq_sum_effResistance)).
- **The resistance between two vertices from below.** On a preconnected network, for distinct `x` and `y`, `(c(x) + c(x, y))⁻¹ + (c(y) + c(x, y))⁻¹ ≤ R(x ↔ y)` ([`inv_add_inv_le_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EdgeResistance.html#TauCeti.ElectricalNetwork.inv_add_inv_le_effResistance)). With `c(x, y) = 1` this is the Coppersmith–Feige–Shearer bound that the roadmap asks for in 1.2, and no restriction on the other conductances is needed. The bound is sharp on complete graphs ([`inv_add_inv_eq_effResistance_complete`](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/ElectricalNetwork/EdgeResistance.html#TauCeti.Examples.ElectricalNetworkEdgeResistance.inv_add_inv_eq_effResistance_complete)).
- **The voltage at a third vertex.** On every network, connected or not, the voltage at `x` of the unit current from `a` to `z` is `(R(a ↔ z) + R(x ↔ z) − R(a ↔ x))/2` ([`voltage_eq_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_eq_effResistance)).
- **Reciprocity of voltages.** The voltage at `x` of a unit current from `a` to `z` equals the voltage at `a` of a unit current from `x` to `z`, because the grounded Laplacian is symmetric ([`voltage_apply_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.voltage_apply_comm)).

### Notable definitions and infrastructure

- **The commute time identity**, `E_a τ_b + E_b τ_a = c_G R(a ↔ b)`, is in the library ([`meanHittingTime_add_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/CommuteTime.html#TauCeti.ElectricalNetwork.meanHittingTime_add_meanHittingTime)). The spanning tree bound uses it to turn a sum of hitting times along a tree into a sum of resistances.
- **Foster's theorem**, `Σ_x Σ_y c(x, y) R(x ↔ y) = 2(n − 1)` on a connected network, is in the library ([`sum_cond_mul_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Foster.html#TauCeti.ElectricalNetwork.sum_cond_mul_effResistance)). The regular-graph bound combines it with the edge bound above.
- **Matthews' upper bound** on the mean cover time is in the library ([`meanCoverTime_dirac_univ_le_mul_harmonic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MatthewsBound.html#ProbabilityTheory.Kernel.meanCoverTime_dirac_univ_le_mul_harmonic)). Together with the commute time identity, it gives the resistance forms of Matthews' bounds that Layer 2 lists as Examples.

### Roadmap coverage

Layer 1 is done. Sections 1.1, 1.2 and 1.3 are proved, and 1.2 is proved in a more general weighted form. Some of its Examples are proved: the unit path, the unit edge with a loop (where the loop counts in the weight), complete graphs for the edge bound, and the necessity of connectivity. The tree index has no Tetali computations on triangles, complete graphs or stars. Layer 2 is untouched. A search of the tree index finds no spanning tree bound, no `c_G (n − 1)` bound and no `3n²` bound, and no closed walk around a tree of the kind the route of 2.1 builds. The only cover-time results for networks are the general Matthews bounds.

## The frontier

- **The spanning tree bound (2.1 (a)).** This is now the only obstacle to the rest of the roadmap. The proof needs a closed walk around a finite tree that crosses every ordered edge exactly once, built by induction on leaves. It also needs the successive hitting times along that walk, shown to be stopping times, so that the strong Markov property of the path law, which Tau Ceti already provides, can add up their means.
- **The bound `c_G (n − 1)` (2.1 (b)).** This follows from (a). A unit edge has resistance at most `1` by Thomson's energy bound ([`effResistance_le_flowEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.effResistance_le_flowEnergy)), and a spanning tree has `n − 1` edges.
- **Regular graphs, `E_x τ_cov ≤ 3n²` (2.2).** Now that the edge bound and Foster's theorem are both proved, this waits only on 2.1 (a); the rest is arithmetic.
- **The resistance forms of Matthews' bounds.** These are the Layer 2 Examples, with the largest resistance `R_max` in place of the largest hitting time. They are short consequences of results already in the library.
- **The remaining Layer 1 Examples.** Tetali's formula on triangles, complete graphs and stars. All the ingredients are in place.
