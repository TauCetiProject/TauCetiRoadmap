<!--tauceti-status:v1 {"roadmap":"ElectricalNetworksAndRandomWalks","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Green function of 3.1 (geometric law of visits to a before τ_z) and the occupation identity for returning stopping times in 3.2","state":"partial"}],"readme_sha":"8cc739d8aba63e59692f453083830aaa33cbe8285bd1dbe627a597c26a5638a7","roadmap":"ElectricalNetworksAndRandomWalks","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: ElectricalNetworksAndRandomWalks

This file documents the status of the ElectricalNetworksAndRandomWalks roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Every headline theorem of the roadmap is proved: Dirichlet's and Thomson's principles, the Nash-Williams inequality, the escape probability formula, the commute time identity and Foster's theorem. Layer 3 is partial only because two side results are not yet established: the Green function of 3.1 and the occupation identity of 3.2.

### Named results

- **Thomson's principle** — on a preconnected network with distinct terminals, the least energy of a unit flow from `a` to `z` is `R(a ↔ z)`, and the unit current attains it ([`isLeast_flowEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.isLeast_flowEnergy)). No other unit flow attains it ([`eq_current_of_flowEnergy_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.eq_current_of_flowEnergy_eq)).
- **The Nash-Williams inequality** — if disjoint sets of pairs each meet every walk from `a` to `z`, the inverses of their total conductances sum to at most `R(a ↔ z)` ([`sum_inv_le_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/NashWilliams.html#TauCeti.ElectricalNetwork.sum_inv_le_effResistance)).
- **The escape probability formula** — for `a ≠ z` on a preconnected network, the walk from `a` reaches `z` before returning to `a` with probability `1/(c(a) R(a ↔ z))` ([`escapeProb_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EscapeProbability.html#TauCeti.ElectricalNetwork.escapeProb_eq)).
- **The commute time identity** — on a preconnected network, `E_a τ_b + E_b τ_a = c_G R(a ↔ b)` ([`meanHittingTime_add_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/CommuteTime.html#TauCeti.ElectricalNetwork.meanHittingTime_add_meanHittingTime)). A [real-valued form](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/CommuteTime.html#TauCeti.ElectricalNetwork.toReal_meanHittingTime_add_toReal_meanHittingTime) is also proved.
- **Foster's theorem** — on a connected network with `n` vertices, `∑ x, ∑ y, c(x, y) R(x ↔ y) = 2(n − 1)`, so the edges contribute `n − 1` in total ([`sum_cond_mul_effResistance`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Foster.html#TauCeti.ElectricalNetwork.sum_cond_mul_effResistance)).

### Notable definitions and infrastructure

- **Unit flows and their energy** ([`IsUnitFlow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.IsUnitFlow), [`flowEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.flowEnergy)) — the energy splits orthogonally into the energy of the unit current plus the energy of the difference from it. Thomson's principle, the cut estimate and Nash-Williams all rest on this.
- **Hitting probabilities as normalized voltages** ([`hitBefore_singleton_eq_voltage_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HitBefore.html#TauCeti.ElectricalNetwork.hitBefore_singleton_eq_voltage_div)) — `P_x(τ_a < τ_z) = v(x)/R(a ↔ z)`. This links the walk to the [voltage](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.voltage), and the escape probability formula follows from it by first-step analysis.
- **The Laplacian of mean hitting times** ([`laplacian_mulVec_toReal_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/CommuteTime.html#TauCeti.ElectricalNetwork.laplacian_mulVec_toReal_meanHittingTime)) — `x ↦ E_x τ_b` is a potential that sends current `c(x)` out of each `x ≠ b`. The commute time identity is proved through this electrical description.

### Roadmap coverage

Layer 1 (1.1–1.3) is done, though the maximum principle and the Dirichlet problem are stated with per-component hypotheses rather than full connectivity. Layer 2 is done:
- 2.1 and 2.2: the voltage, `R(a ↔ z)` as voltage drop over current, and [Dirichlet's principle](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.isLeast_dirichletEnergy);
- 2.3: Thomson's principle;
- 2.4: [Rayleigh's monotonicity law](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.effResistance_le_of_cond_le);
- 2.5: positivity, symmetry and the [triangle inequality](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.effResistance_triangle);
- 2.6: the Nash-Williams inequality and its [cut estimate](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/NashWilliams.html#TauCeti.ElectricalNetwork.IsUnitFlow.two_le_sum_sum_abs).

Layer 3 is partial. Its three headline theorems are proved. So is the [monotonicity of escape probabilities](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EscapeProbability.html#TauCeti.ElectricalNetwork.escapeProb_le_of_cond_le) when the weight of `a` stays the same. Examples on the unit path, the unit triangle, a lazy path and an edge with a loop check the roadmap's numbers. Two results are not established in the supplied material: the Green function bullet of 3.1 and the occupation-measure bullet of 3.2.

## The frontier

- **The Green function (3.1)** — show that under `P_a` the number of visits to `a` before `τ_z`, counting time `0`, is geometric with parameter the escape probability, and so has mean `c(a) R(a ↔ z)`. The escape probability is now available. This step also needs the strong Markov property at returns to `a`.
- **Occupation measures of returning stopping times (3.2)** — for a stopping time `T` with `E_a T < ∞` and `X_T = a`, the expected number of visits to `x` before `T` is `π{x} · E_a T`. The commute time identity here was proved through the Laplacian of mean hitting times, so this bullet now stands as a separate result. Whether Kac's formula from MarkovChainsAndRenewal is available is not established here.
- **Remaining worked examples** — the complete graph on four vertices (`R = 1/2`, escape probability `2/3`, commute time `6`) and the unit 4-cycle (`R = 3/4` and `1`, commute time `8`, Nash-Williams bound `1`) are not among the examples seen.
