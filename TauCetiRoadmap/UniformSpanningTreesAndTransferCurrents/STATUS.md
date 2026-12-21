<!--tauceti-status:v1 {"roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the weighted uniform spanning tree measure ust and the copied product weight forestWeight, with their singleton-mass and integral API","state":"partial"},{"id":"Layer 2","remaining":"forest formula for voltages and Kirchhoff's current theorem; needs ust and Kirchhoff's resistance formula via rooted forests","state":"untouched"},{"id":"Layer 3","remaining":"determinantal identity for projections, transfer-current theorem, negative correlation of disjoint edge sets","state":"untouched"},{"id":"Layer 4","remaining":"the rooted-tree chain treeStep with stationarity of c(r) w(T), and the Aldous–Broder theorem","state":"untouched"}],"readme_sha":"40f4466e766f5aab44553d87a23d09face7cc48b323438d6e8b0f3dde71a0065","roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: UniformSpanningTreesAndTransferCurrents

This file documents the status of the UniformSpanningTreesAndTransferCurrents roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The transfer-current matrix and its algebra are in place: the reciprocity law and the projection identity are proved on every network. The uniform spanning tree measure, the other half of Layer 1, has not been defined. Nothing from Layers 2 to 4 has landed: no forest formula for voltages, no Kirchhoff current theorem, no transfer-current theorem and no Aldous–Broder theorem.

### Named results

- **The reciprocity law** — on every network, `c(e) Y(e, f) = c(f) Y(f, e)`, so the transfer-current matrix is not symmetric, but it becomes symmetric after a diagonal rescaling by conductances ([`cond_mul_transferCurrent_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.cond_mul_transferCurrent_comm)).
- **The projection identity** — on every network, `½ Σ_{x,y} Y(e, (x, y)) Y((x, y), f) = Y(e, f)`. Read in the edge basis, `Y` is the orthogonal projection onto the star space ([`sum_transferCurrent_mul_transferCurrent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.sum_transferCurrent_mul_transferCurrent)). Negative correlation in Layer 3 will need this.
- **Reciprocity of voltages** — the voltage drop from `x` to `y` of the unit current from `a` to `b` equals the voltage drop from `a` to `b` of the unit current from `x` to `y`. This four-point symmetry underlies both results above ([`voltage_sub_voltage_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_sub_voltage_comm)).

### Notable definitions and infrastructure

- **The transfer current** `Y(e, f)` is the unit current of the electrical-network library read as a matrix on ordered pairs ([`transferCurrent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.transferCurrent)). It comes with Ohm's law in both forms, `Y(e, f) = c(f)(v_e(f.1) − v_e(f.2)) = c(f)(v_f(e.1) − v_f(e.2))`, and the diagonal value `Y(e, e) = c(e) R(e.1 ↔ e.2)` ([`transferCurrent_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.transferCurrent_self)). These are the inputs the edge probability and Foster checks of 3.2 will use.
- **The supplier side of Layer 3** is already in the library: weighted Cauchy–Binet through Plücker coordinates ([`det_mul_transpose_eq_sum_plucker_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Plucker.html#TauCeti.det_mul_transpose_eq_sum_plucker_mul)) and the Hadamard–Fischer inequality ([`det_fromBlocks_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/Determinant.html#Matrix.PosSemidef.det_fromBlocks_le)).

### Roadmap coverage

Layer 1 is partial. The transfer-current half of 1.1 and all of 1.2 are done. The weighted uniform spanning tree `ust` and the copied product weight `forestWeight` are missing: a search of the index for `ust`, `forestWeight` and any spanning-tree measure in the electrical-network namespace found nothing. Layers 2, 3 and 4 are untouched. None of their targets is in the index: `voltage_eq_sum_rootedForests_div`, `pathCrossing`, `sum_plucker_sq_mul_prod_eq`, the transfer-current theorem, `ust_real_union_subset_le`, `treeStep` and `firstEntranceTree` are all absent.

## The frontier

- **The uniform spanning tree measure (1.1)** — define `forestWeight` and `ust` as the weighted sum of Dirac masses on spanning trees, with the singleton-mass and integral formulas. Everything in Layers 2 to 4 that mentions `P` or `E` waits on this, and its prerequisites (spanning trees, `numSpanningTrees_pos_iff`) are in the library.
- **The determinantal identity for projections (3.1)** — this is pure linear algebra, independent of the networks, and its Cauchy–Binet and Plücker inputs are present. It can proceed in parallel with 1.1.
- **The rooted-tree chain (4.1)** — define `treeStep` and prove that `c(r) w(T)` is stationary. It needs only the product weight from 1.1 and Mathlib's trees.
- **The forest formula for voltages and Kirchhoff's current theorem (2.1, 2.2)** — 2.1 takes Kirchhoff's resistance formula through two-component forests from LaplacianSpectraAndSpanningTrees 3.1 as an input. No declaration of that name (`effResistance_eq_sum_rootedForests_div`) appears in the index, so that supplier may itself be the blocker.
- **The transfer-current theorem and negative correlation (3.2, 3.3)** — these need 1.1 and 3.1. Once those are in, 3.3 is short, because the projection identity and reciprocity law it relies on have already landed.
