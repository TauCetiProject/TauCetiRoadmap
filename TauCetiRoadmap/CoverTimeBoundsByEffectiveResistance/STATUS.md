<!--tauceti-status:v1 {"roadmap":"CoverTimeBoundsByEffectiveResistance","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2, the lower bound (c(x)+1)⁻¹ + (c(y)+1)⁻¹ ≤ R(x ↔ y) for an edge of a simple graph; Examples beyond the unit path","state":"partial"},{"id":"Layer 2","remaining":"the spanning tree bound and its c_G (n − 1) form (2.1), then the 3n² bound for regular graphs (2.2)","state":"untouched"}],"readme_sha":"b640a0bd2970e263795c02465135a39c95a70012dbba91358b7f9e6a36087f27","roadmap":"CoverTimeBoundsByEffectiveResistance","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: CoverTimeBoundsByEffectiveResistance

This file documents the status of the CoverTimeBoundsByEffectiveResistance roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly done: the voltage at a third vertex and Tetali's formula are proved. The lower bound for the resistance of an edge is not. Layer 2, the cover-time bounds, has not begun, although every supplier it cites is in the library.

### Named results

- **Tetali's formula.** On a connected network, the mean time for the walk from `a` to hit `z` is `½ Σ_x c(x) (R(a ↔ z) + R(z ↔ x) − R(x ↔ a))`, so a hitting time is determined by effective resistances alone ([`meanHittingTime_walk_eq_sum_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum_effResistance)). A real-valued version for preconnected networks is also proved ([`toReal_meanHittingTime_walk_eq_sum_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.toReal_meanHittingTime_walk_eq_sum_effResistance)).
- **The voltage at a third vertex.** On every network, connected or not, the voltage at `x` of the unit current from `a` to `z` is `(R(a ↔ z) + R(x ↔ z) − R(a ↔ x))/2` ([`voltage_eq_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_eq_effResistance)).
- **Reciprocity of voltages.** The voltage at `x` of a unit current from `a` to `z` equals the voltage at `a` of a unit current from `x` to `z`. This holds because the grounded Laplacian is symmetric ([`voltage_apply_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.voltage_apply_comm)).

### Notable definitions and infrastructure

- **The commute time identity**, `E_a τ_b + E_b τ_a = c_G R(a ↔ b)`, is in the library ([`meanHittingTime_add_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/CommuteTime.html#TauCeti.ElectricalNetwork.meanHittingTime_add_meanHittingTime)). Step 4 of the spanning tree bound uses it to turn a sum of hitting times along a tree into a sum of resistances.
- **Foster's theorem**, `Σ_x Σ_y c(x, y) R(x ↔ y) = 2(n − 1)` on a connected network, is in the library ([`sum_cond_mul_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Foster.html#TauCeti.ElectricalNetwork.sum_cond_mul_effResistance)). The bound for regular graphs needs it.
- **Matthews' upper bound** on the mean cover time is in the library ([`meanCoverTime_dirac_univ_le_mul_harmonic`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MatthewsBound.html#ProbabilityTheory.Kernel.meanCoverTime_dirac_univ_le_mul_harmonic)). With the commute time identity, it gives the resistance forms of Matthews' bounds that Layer 2 lists as Examples.

### Roadmap coverage

Layer 1 is partial. Sections 1.1 (the voltage at a third vertex) and 1.3 (Tetali's formula) are proved. They are checked on the unit path, where the edge resistances are computed and `E_1 τ_2 = 3` follows from the resistances alone. Section 1.2, the lower bound `(c(x) + 1)⁻¹ + (c(y) + 1)⁻¹ ≤ R(x ↔ y)` for an edge of a simple graph, has nothing in the tree index. The Layer 1 Examples (triangles, complete graphs, networks with loops, stars) are absent apart from the unit path. Layer 2 is untouched. The tree index has no spanning tree bound, no `c_G (n − 1)` bound and no `3n²` bound for regular graphs, and none of the closed walk around a tree that the route of 2.1 builds.

## The frontier

- **The resistance of an edge from below (1.2).** This is the whole remaining piece of Layer 1: for an edge `xy` of a connected simple graph, possibly with loops, `R(x ↔ y) ≥ (c(x) + 1)⁻¹ + (c(y) + 1)⁻¹`. The route needs only Dirichlet's principle ([`isLeast_dirichletEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.isLeast_dirichletEnergy)), applied to a three-valued test potential, and the algebra `s² − 4p = (α − β)²`.
- **The spanning tree bound (2.1 (a)).** Nothing is formalised yet. The proof needs a closed walk around a finite tree that crosses every ordered edge exactly once, built by induction on leaves. It also needs the successive hitting times along that walk, shown to be stopping times, and the strong Markov property of the path law, which Tau Ceti already provides, to add up their means.
- **The bound `c_G (n − 1)` (2.1 (b)).** This follows from (a) once (a) is proved. A unit edge has resistance at most `1` by Thomson's energy bound ([`effResistance_le_flowEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.effResistance_le_flowEnergy)), and a spanning tree has `n − 1` edges.
- **Regular graphs, `E_x τ_cov ≤ 3n²` (2.2).** This depends on both 1.2 and 2.1 (a). Foster's theorem is already in place, and the rest is arithmetic.
- **The remaining Examples.** These are Tetali's formula on triangles, complete graphs, networks with loops and stars, and Matthews' bounds in terms of the largest resistance. All of their ingredients are in the library.
