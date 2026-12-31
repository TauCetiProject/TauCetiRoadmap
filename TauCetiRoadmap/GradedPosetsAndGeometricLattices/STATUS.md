<!--tauceti-status:v1 {"roadmap":"GradedPosetsAndGeometricLattices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"b529fa215f79d861525d3cfe52f65a3db0d0160a50ad8b9194709847bbaa597f","roadmap":"GradedPosetsAndGeometricLattices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: GradedPosetsAndGeometricLattices

This file documents the status of the GradedPosetsAndGeometricLattices roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of all three layers is now in the tree. That covers gradings from covers and rank-generating functions, the partition lattice as a geometric lattice, geometric lattices as lattices of flats with Rota's strict sign theorem, the complete graphic matroid, Birkhoff's representation, and the linear-extension counts. Nothing in the README remains open.

### Named results

- **Rota's sign theorem for geometric lattices**: in a graded, atomistic, upper semimodular, locally finite lattice, `(−1)^(ρ(t) − ρ(s)) μ(s, t) > 0` for all `s ≤ t`. This is more general than the roadmap's finite case ([`IncidenceAlgebra.neg_one_pow_mul_mu_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/GeometricLattice.html#IncidenceAlgebra.neg_one_pow_mul_mu_pos)).
- **Geometric lattices are lattices of flats**: a geometric lattice is order-isomorphic to the lattice of flats of a loopless matroid on its atoms, with `x` going to the atoms below it ([`TauCeti.orderIsoFlatAtomMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Geometric.html#TauCeti.orderIsoFlatAtomMatroid)).
- **Flats of the complete graphic matroid are set partitions**: over any field, the flats of the linear matroid of the vectors `e_i − e_j` correspond to the partitions of the vertex set, ordered by refinement. The flat of `π` has rank `n − #π` ([`Matroid.IsLinearMatroid.completeGraphFinpartitionOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/CompleteGraph.html#Matroid.IsLinearMatroid.completeGraphFinpartitionOrderIso), [`eRk_completeGraphFinpartitionOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/CompleteGraph.html#Matroid.IsLinearMatroid.eRk_completeGraphFinpartitionOrderIso)).
- **Birkhoff's representation of finitary distributive lattices**: a distributive lattice with a least element is the lattice of finite lower sets of its sup-irreducibles exactly when its principal ideals are finite ([`TauCeti.orderIsoFiniteLowerSetsSupIrred`](https://taucetiproject.org/docs/TauCeti/Order/Birkhoff.html#TauCeti.orderIsoFiniteLowerSetsSupIrred), [`TauCeti.nonempty_orderIsoFiniteLowerSetsSupIrred_iff`](https://taucetiproject.org/docs/TauCeti/Order/Birkhoff.html#TauCeti.nonempty_orderIsoFiniteLowerSetsSupIrred_iff)). Young's lattice is the case `ℕ × ℕ`.
- **The rank criterion for semimodularity**: a lattice graded by `ℕ` is upper semimodular exactly when its grade is submodular, and modular exactly when equality holds ([`TauCeti.isUpperModularLattice_iff_isSubmodular_grade`](https://taucetiproject.org/docs/TauCeti/Order/ModularLattice/Grade.html#TauCeti.isUpperModularLattice_iff_isSubmodular_grade)).

### Notable definitions and infrastructure

- **The partition lattice**: `Finpartition s` is graded by `#s − #parts` and order-isomorphic to the equivalence relations ([`Finpartition.equivSetoid`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Setoid.html#Finpartition.equivSetoid)). Both the partitions and the equivalence relations are atomistic and upper semimodular ([`Finpartition.instIsUpperModularLattice`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Semimodular.html#Finpartition.instIsUpperModularLattice)), so for a finite ground set they are geometric lattices in the roadmap's sense.
- **Rank-generating functions** ([`TauCeti.rankGenFun`](https://taucetiproject.org/docs/TauCeti/Order/Grade/RankGenFun.html#TauCeti.rankGenFun)): they multiply over products, add over sums, shift over ordinal sums, and are invariant under isomorphism. Their values are computed for chains, Boolean lattices, partitions (`Σ S(n, n − k) X^k`), lower sets, and subspaces over a finite field (the Gaussian polynomial `Σ [n k]_q X^k`, [`TauCeti.rankGenFun_submodule`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/RankGenFun.html#TauCeti.rankGenFun_submodule)).
- **Linear and affine matroids** ([`TauCeti.linearMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/Basic.html#TauCeti.linearMatroid)): closure is span, and rank is dimension, or affine dimension plus one for points. The lattice of flats of a vector configuration is the lattice `L(S)` of traces of subspaces ([`flatOrderIsoLinearMatroidOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/VectorSet.html#Matroid.IsLinearMatroid.flatOrderIsoLinearMatroidOn)).

### Roadmap coverage

All three layers are done.

- **Layer 1** has gradings from covers, the partition lattice, rank-generating functions with all their stated values, the subspace and lower-set gradings, and sums, ordinal sums, products, duals and the distributive order isomorphisms.
- **Layer 2** has finite semilattices as lattices, the rank criteria, relative complements, and geometric lattices with their standard examples, matroid representation and strict sign. It also has linear and affine matroids and the complete graphic matroid.
- **Layer 3** has Birkhoff's representation and Young's lattice. It also has the counts of order-preserving maps and linear extensions by chains of `J(P)`, including `e(P ⊕ Q) = (m + n choose m) e(P) e(Q)` ([`TauCeti.natCard_linExt_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Card.html#TauCeti.natCard_linExt_sum)) and `e(Fin 2 × Fin k) = catalan k` ([`TauCeti.natCard_linExt_fin_two_prod_fin`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/LinearExtension.html#TauCeti.natCard_linExt_fin_two_prod_fin)).

## The frontier

- **Closing the roadmap**: every target in the README is in the tree, so nothing remains here. The roadmap can be treated as complete.
- **Downstream consumers**: IncidenceAlgebrasAndBinomialPosets and ExponentialStructuresAndPartitionLattice can now take from here the gradings, the partition lattice as a geometric lattice, and the subspace and lower-set lattices. This report does not assess how far those roadmaps have got.
