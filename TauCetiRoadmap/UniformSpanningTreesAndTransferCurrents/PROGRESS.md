# Progress log: UniformSpanningTreesAndTransferCurrents

An append-only record of what landed on the UniformSpanningTreesAndTransferCurrents roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"ac9adb21d0a71589f3e567620944b565274ba827","prs":[60548],"roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
## UniformSpanningTreesAndTransferCurrents: 2026-12-15 to 2026-12-16 (`ac9adb2` to `ec0b239`)

The roadmap's first work is the algebra of the transfer-current matrix. The [transfer current](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.transferCurrent) `Y(e, f)` is now defined as the unit current from one end of `e` to the other, read across `f`. Two headline identities come with it, both on every network with no connectivity hypothesis. The first is the [reciprocity law](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.cond_mul_transferCurrent_comm) `c(e) Y(e, f) = c(f) Y(f, e)`. The second is the [projection identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.sum_transferCurrent_mul_transferCurrent), which says `Y` is idempotent, with the sum taken over ordered pairs and halved (TauCeti#60548). Reciprocity rests on a four-point [reciprocity of voltages](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_sub_voltage_comm), which was added next to the resistance metric. The projection identity goes through a Laplacian pairing of two voltages.

The rest is the basic API: Ohm's law for `Y` in both of its forms, the diagonal value `Y(e, e) = c(e) R(e)`, sign changes when either pair is reversed, and vanishing on loops, on pairs of zero conductance and on disconnected networks. The uniform spanning tree measure itself, the other half of Layer 1, has not landed yet.
