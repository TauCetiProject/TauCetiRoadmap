<!--tauceti-status:v1 {"roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the weighted uniform spanning tree measure ust and the copied product weight forestWeight, with their singleton-mass and integral API","state":"partial"},{"id":"Layer 2","remaining":"Kirchhoff's current theorem (2.2): pathCrossing and transferCurrent_eq_integral_pathCrossing; waits on ust","state":"partial"},{"id":"Layer 3","remaining":"determinantal identity for projections, transfer-current theorem, negative correlation of disjoint edge sets","state":"untouched"},{"id":"Layer 4","remaining":"the rooted-tree chain treeStep with stationarity of c(r) w(T), and the Aldous–Broder theorem","state":"untouched"}],"readme_sha":"40f4466e766f5aab44553d87a23d09face7cc48b323438d6e8b0f3dde71a0065","roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: UniformSpanningTreesAndTransferCurrents

This file documents the status of the UniformSpanningTreesAndTransferCurrents roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of the transfer-current matrix (Layer 1.2 and the transfer-current half of 1.1) is done, and so is the forest formula for voltages (2.1). The uniform spanning tree measure `ust` has still not been defined. Until it is, Kirchhoff's current theorem, the transfer-current theorem, negative correlation and the Aldous–Broder theorem cannot be stated, and none of them has landed.

### Named results

- **The forest formula for voltages** — for `a ≠ z`, the voltage at `x` of the unit current from `a` to `z` is the weight of the two-component spanning forests rooted at `{a, z}` with `x` on the side of `a`, over the weight of the spanning trees. It holds on every network ([`voltage_eq_sum_rootedForests_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/SpanningTree.html#TauCeti.ElectricalNetwork.voltage_eq_sum_rootedForests_div)).
- **The reciprocity law** — `c(e) Y(e, f) = c(f) Y(f, e)` on every network, so the transfer-current matrix becomes symmetric after rescaling by conductances ([`cond_mul_transferCurrent_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.cond_mul_transferCurrent_comm)).
- **The projection identity** — `½ Σ_{x,y} Y(e, (x, y)) Y((x, y), f) = Y(e, f)`, so in the edge basis `Y` is the orthogonal projection onto the star space ([`sum_transferCurrent_mul_transferCurrent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.sum_transferCurrent_mul_transferCurrent)). Negative correlation in 3.3 will rest on it.
- **Reciprocity of voltages** — the four-point symmetry `v_{ab}(x) − v_{ab}(y) = v_{xy}(a) − v_{xy}(b)` behind both identities above ([`voltage_sub_voltage_comm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/ResistanceMetric.html#TauCeti.ElectricalNetwork.voltage_sub_voltage_comm)).
- **Kirchhoff's formula for effective resistance** — the supplier result from LaplacianSpectraAndSpanningTrees 3.1: `R(a ↔ z)` is the forest weight rooted at `{a, z}` over the tree weight. The previous report listed it as absent, but it is in the library ([`effResistance_eq_sum_rootedForests_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/SpanningTree.html#TauCeti.ElectricalNetwork.effResistance_eq_sum_rootedForests_div)), and 2.1 is built on it.

### Notable definitions and infrastructure

- **The transfer current** `Y(e, f)` is the unit current read as a matrix on ordered pairs ([`transferCurrent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.transferCurrent)). It comes with Ohm's law in both forms and the diagonal value `Y(e, e) = c(e) R(e)` ([`transferCurrent_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/TransferCurrent.html#TauCeti.ElectricalNetwork.transferCurrent_self)), which the edge-probability and Foster checks of 3.2 need.
- **Forests with two roots.** The library characterises them as acyclic edge sets in which every vertex is joined to exactly one root. It has the deletion and insertion bijection with spanning trees through an edge, and splits the forest weight by the side of a third vertex ([`sum_rootedForests_pair_eq_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootedForest.html#SimpleGraph.sum_rootedForests_pair_eq_add)). The bijection is exactly step 3 of the route to Kirchhoff's current theorem.
- **The supplier side of Layer 3.** Weighted Cauchy–Binet through Plücker coordinates ([`det_mul_transpose_eq_sum_plucker_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Plucker.html#TauCeti.det_mul_transpose_eq_sum_plucker_mul)) and the Hadamard–Fischer inequality ([`det_fromBlocks_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/Determinant.html#Matrix.PosSemidef.det_fromBlocks_le)) are both present.

### Roadmap coverage

Layer 1 is partial: 1.2 and the transfer-current half of 1.1 are done. The weighted uniform spanning tree `ust` and the copied product weight `forestWeight` are missing. A search of the index for `ust`, `forestWeight` and for any measure on spanning trees found nothing; the forest formulas write the weight out as a product of conductances. Layer 2 is partial: 2.1 is done, and 2.2 (`pathCrossing`, `transferCurrent_eq_integral_pathCrossing`) is absent. Layers 3 and 4 are untouched. The index has no `sum_plucker_sq_mul_prod_eq`, transfer-current theorem, `ust_real_union_subset_le`, `treeStep`, `sum_cond_mul_forestWeight_treeStep`, `firstEntranceTree` or `map_firstEntranceTree`.

## The frontier

- **The uniform spanning tree measure (1.1)** — define `forestWeight` and `ust` as the weighted sum of Dirac masses on spanning trees, with the singleton-mass and integral formulas. Every target in Layers 2 to 4 that mentions `P` or `E` waits on this. Its inputs, spanning trees and `numSpanningTrees_pos_iff`, are in the library.
- **Kirchhoff's current theorem (2.2)** — define `pathCrossing` and prove that the unit current is the expected signed current along the tree path. The forest formula (2.1) and the forest–tree bijection through an edge are already in place, so it waits only on `ust`.
- **The determinantal identity for projections (3.1)** — pure linear algebra, independent of networks, with its Cauchy–Binet and Plücker inputs present. It can proceed in parallel with 1.1.
- **The rooted-tree chain (4.1)** — define `treeStep` and prove that `c(r) w(T)` is stationary. It needs only the product weight and spanning trees.
- **The transfer-current theorem and negative correlation (3.2, 3.3)** — these need 1.1 and 3.1. Once those are in, 3.3 should be short, because the projection identity and the reciprocity law it uses have already landed.
