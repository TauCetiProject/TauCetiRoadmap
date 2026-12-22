# Progress log: CoverTimeBoundsByEffectiveResistance

An append-only record of what landed on the CoverTimeBoundsByEffectiveResistance roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"60db742ef060fe27ba30822934dc83c355347ba7","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16273"],"roadmap":"CoverTimeBoundsByEffectiveResistance","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
## CoverTimeBoundsByEffectiveResistance: 2026-12-13 to 2026-12-13 (`60db742` to `ef762a2`)

The roadmap's first headline theorem landed: [Tetali's formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum_effResistance), which says that on a connected network the mean time for the walk from `a` to hit `z` is `½ Σ_x c(x) (R(a ↔ z) + R(z ↔ x) − R(x ↔ a))`. It comes with a [real-valued form](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.toReal_meanHittingTime_walk_eq_sum_effResistance) for preconnected networks (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16273).

Underneath it is the identity the README calls 1.1: the voltage at a third vertex `x` of the unit current from `a` to `z` is [`(R(a ↔ z) + R(x ↔ z) − R(a ↔ x))/2`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_eq_effResistance). It holds on every network, connected or not, and is proved through the [reciprocity of voltages](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.voltage_apply_comm), which comes from the symmetry of the grounded Laplacian. The unit path `0 — 1 — 2` serves as a check: its edge resistances are computed, and Tetali's formula gives [`E_1 τ_2 = 3`](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.Examples.ElectricalNetworkHittingTime.meanHittingTime_unitPath_one_two) from the resistances alone.

Two things have not landed: the lower bound `1/(d_x + 1) + 1/(d_y + 1)` for the resistance of an edge, which closes Layer 1, and all of the cover-time bounds in Layer 2.
