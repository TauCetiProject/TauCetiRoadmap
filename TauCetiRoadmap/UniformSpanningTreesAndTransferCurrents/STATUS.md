<!--tauceti-status:v1 {"roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bookkeeping only: the README's copied product weight forestWeight is not in the library","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"40f4466e766f5aab44553d87a23d09face7cc48b323438d6e8b0f3dde71a0065","roadmap":"UniformSpanningTreesAndTransferCurrents","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: UniformSpanningTreesAndTransferCurrents

This file documents the status of the UniformSpanningTreesAndTransferCurrents roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The uniform spanning tree and the transfer-current algebra (Layer 1), the forest formula and Kirchhoff's current theorem (Layer 2), the determinantal identity, the transfer-current theorem and negative correlation (Layer 3), and the rooted-tree chain and the Aldous–Broder theorem (Layer 4) are all proved. The only open item is a naming one: the README asks for a copied product weight `forestWeight`, which the library does not have.

### Named results

- **The transfer-current theorem (Burton–Pemantle)** — on a connected network, the probability that the weighted uniform spanning tree contains distinct edges `e₁, …, e_k` is `det(Y(e_i, e_j))` ([`ust_real_forall_mem_eq_det`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/BurtonPemantle.html#TauCeti.ElectricalNetwork.ust_real_forall_mem_eq_det)). It also holds in generating form, `E Π([e_i ∈ T] + t_i) = det(Y + diag t)`, which gives the mixed and avoidance events ([`integral_ust_prod_add_eq_det`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/BurtonPemantle.html#TauCeti.ElectricalNetwork.integral_ust_prod_add_eq_det)).
- **The Aldous–Broder theorem** — the edges by which the network's random walk first enters each vertex form a tree with the law of the weighted uniform spanning tree. It is proved on preconnected networks and from any initial law ([`map_firstEntranceTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/AldousBroder.html#TauCeti.ElectricalNetwork.map_firstEntranceTree)).
- **Kirchhoff's current theorem** — on every network, the unit current from `a` to `z` across `(x, y)` is the expected signed crossing of `(x, y)` by the tree path from `a` to `z` ([`transferCurrent_eq_integral_pathCrossing`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/UnitCurrent.html#TauCeti.ElectricalNetwork.transferCurrent_eq_integral_pathCrossing)).
- **Negative correlation of disjoint edge sets** — on every network, `P(S₁ ∪ S₂ ⊆ T) ≤ P(S₁ ⊆ T) P(S₂ ⊆ T)` for disjoint `S₁` and `S₂` ([`ust_real_union_subset_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/BurtonPemantle.html#TauCeti.ElectricalNetwork.ust_real_union_subset_le)).
- **The determinantal identity for projections** — for any matrix `A`, the squared Plücker coordinates weighted by `Π_{e∈S}([e ∈ s] + x_e)` sum to `det(A Aᵀ)` times a principal minor of the projection onto the row space plus `diag x`. This is the linear-algebra core of Layer 3 ([`sum_plucker_sq_mul_prod_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Plucker/Determinantal.html#Matrix.sum_plucker_sq_mul_prod_eq)).

### Notable definitions and infrastructure

- **The weighted uniform spanning tree** gives each spanning tree the mass `w(T)/Z`. It is a probability measure on connected networks, and every `P` and `E` of the roadmap is stated against it ([`ust`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/UniformSpanningTree.html#TauCeti.ElectricalNetwork.ust)).
- **The determinantal measure on the bases of a real matrix** has its own determinantal formula and its own negative correlation. The uniform spanning tree is its [image for the weighted grounded incidence matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/BurtonPemantle.html#TauCeti.ElectricalNetwork.ust_eq_map_basisMeasure), which opens the way to determinantal measures on matroid bases beyond graphs ([`basisMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/BasisMeasure.html#Matrix.basisMeasure)).
- **The rooted-tree chain** moves the root of a spanning tree along the walk. As a Markov kernel it is irreducible on rooted spanning trees, and the normalized rooted weight `c(r) w(T)` is its [only invariant law](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RootedTreeChain.html#TauCeti.ElectricalNetwork.invariant_rootedTreeWalk_iff). These are the stationarity and uniqueness steps of Aldous–Broder ([`rootedTreeWalk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/RootedTreeChain.html#TauCeti.ElectricalNetwork.rootedTreeWalk)).

### Roadmap coverage

All four layers are done. Layer 1 has the measure `ust`, the reciprocity law and the projection identity for `Y`. The README's copied `forestWeight` is not in the index; the weight is written out as a product of conductances. Layer 2 has the forest formula for voltages (2.1) and Kirchhoff's current theorem (2.2). Layer 3 has the determinantal identity (3.1), the transfer-current theorem in both forms (3.2) and negative correlation (3.3). Layer 3's statement (a)/(b) is split over two declarations rather than the README's single `integral_prod_add_eq_det_and_ust_real_eq_det`. Layer 4 has the stationarity of the rooted weight (4.1) and the Aldous–Broder theorem (4.2). The README's checks are formalized as examples, among them Foster's sum as `E|T| = n − 1`, the cycle and `K₄` computations, and the simple random walk on any graph giving the uniform law on spanning trees.

## The frontier

- **The copied `forestWeight` (1.1)** — the README asks for the product weight under that name, copied from LaplacianSpectraAndSpanningTrees. Nothing in the index carries it. Adding it, or amending the README to accept the written-out product, would close the roadmap.
- **Single-statement form of 3.2** — the README names one theorem combining the generating and classical forms. Both halves exist separately, so this is a matter of naming, not mathematics.
- **Uses outside the roadmap** — the README's scope lists Wilson's algorithm, Feder–Mihail negative association and uniform spanning forests of infinite networks as not treated here. The determinantal basis measure and the rooted-tree chain are the natural starting points for any roadmap that takes them up.
