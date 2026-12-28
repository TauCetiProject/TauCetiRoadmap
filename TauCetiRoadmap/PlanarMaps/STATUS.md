<!--tauceti-status:v1 {"roadmap":"PlanarMaps","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.8: total genus, edge contraction, same-face deletion, edgeDeletion_spec and edgeContraction_spec","state":"partial"},{"id":"Layer 2","remaining":"CVS quadrangulation property and bijection (2.3); distances from labels (2.4); BDG (2.5); label transfer through jsWhite (2.6)","state":"partial"},{"id":"Layer 3","remaining":"Tutte's formula and Schaeffer's form (3.2), 3.3, Krikun's count (3.4), root-edge decomposition (3.5), 3-orientations (3.6)","state":"partial"},{"id":"Layer 4","remaining":"sum_boltzmannWeight, tsum_classWeight and Boltzmann laws (4.1), map statements of 4.2, and 4.3–4.7","state":"partial"}],"readme_sha":"aa7d9849e95df38ad1c9f8ad54f262f3138d01f8b2a50dd322b8a8251904698e","roadmap":"PlanarMaps","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: PlanarMaps

This file documents the status of the PlanarMaps roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tutte's bijection (3.1) is done, and so is everything in Layer 1 except the new item on deleting and contracting an edge (1.8). The successor closure is now built, so Layer 2 has every tree-side ingredient and the forward map of CVS. None of the map-from-tree bijections (CVS, BDG) is proved yet, and none of Layer 3's closed-form counts is either. Layer 4 has the Janson–Stefánsson BGW law and Boltzmann weights on maps, but no laws on maps.

### Named results

- **Euler's formula for maps.** A connected map of genus `g` has `V − E + F = 2 − 2g` ([`IsConnected.vertexCount_sub_edgeCount_add_faceCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/EulerCharacteristic.html#TauCeti.CombinatorialMap.IsConnected.vertexCount_sub_edgeCount_add_faceCount)).
- **Tutte's bijection.** Tutte's quadrangulation gives an equivalence from rooted planar maps with `n` edges to rooted planar quadrangulations with `n` faces ([`exists_rootedClass_equiv_quadrangulation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Quadrangulation.html#TauCeti.CombinatorialMap.exists_rootedClass_equiv_quadrangulation)). Each such quadrangulation has [`n + 2` pointed rooted classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Quadrangulation.html#TauCeti.CombinatorialMap.natCard_pointedRootedClass_isQuadrangulation_eq).
- **The bipartite criterion.** A planar map is bipartite iff all its faces have even degree ([`IsPlanar.isBipartite_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Bipartite.html#TauCeti.CombinatorialMap.IsPlanar.isBipartite_iff)).
- **The Janson–Stefánsson tree is a BGW tree.** For admissible face weights, the BGW tree of the JS offspring law [equals a finite tree `t` with probability `w(t)/Z`](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.bgwLaw_jsOffspringLaw_singleton). Conditioned on its size, it is [the simply generated tree](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.IsAdmissible.sizeConditionedLaw_jsOffspringLaw).
- **Counting labelled trees.** There are `3ⁿ · catalan n` labelled trees with `n` edges ([`natCard_labelledTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Basic.html#TauCeti.natCard_labelledTree)), and a plane tree has `∏ N(kᵤ)` [bridge labellings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/BridgeLabelling.html#TauCeti.PlaneTree.natCard_bridgeLabelling).

### Notable definitions and infrastructure

- **[Rooted classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Basic.html#TauCeti.CombinatorialMap.RootedClass)** and their pointed version. Every count in Layer 3 goes through them. Rooted connected maps have no symmetry, so the classes are counted by [dividing labelled maps by `(|D| − 1)!`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Basic.html#TauCeti.CombinatorialMap.natCard_rootedClass_mul). Both kinds of class are carried along bijections of darts.
- **[The successor closure](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Closure.html#TauCeti.CombinatorialMap.closureMap)** has one arc for each active corner, and [its rotation is bijective on trees](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Closure.html#TauCeti.CombinatorialMap.bijective_closureRotation_tree). It is the common engine of CVS and BDG. For the inverse direction there is [the opening of a labelled quadrangulation](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Opening.html#TauCeti.CombinatorialMap.cvsOpening).
- **[Boltzmann weights](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/BoltzmannWeight.html#TauCeti.CombinatorialMap.boltzmannWeight)** on maps, with [class weights](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/BoltzmannWeight.html#TauCeti.CombinatorialMap.classWeight). Both are invariant under relabelling and mirroring. These are the objects that the partition-function identities of 4.1 sum.

### Roadmap coverage

- **Layer 1** is partial. Items 1.1–1.7 are done.
  - 1.8, newly added to the README, has only [edge deletion](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/DeleteEdge.html#TauCeti.CombinatorialMap.deleteEdge) in the case where the two darts lie in different faces. There it merges the faces and preserves genus and planarity. Total genus, contraction, the same-face case and `edgeDeletion_spec`/`edgeContraction_spec` are absent.
- **Layer 2** is partial.
  - 2.1 is done, and so is 2.2 for trees; the mobile case belongs to 2.5.
  - 2.3 has the closure and the opening, but neither the quadrangulation property nor the bijection.
  - 2.4 is untouched.
  - 2.5 has only the mobile-map predicate and its unit-drop property.
  - 2.6 has `jsWhite` and the bridge-labelling count, but not the transfer of mobile labels.
- **Layer 3** is partial.
  - 3.1 is done.
  - 3.2 has the [two-point-function recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Positive.html#TauCeti.mk_positiveLabelCount_succ) and the pointing count, but not Tutte's formula or Schaeffer's form.
  - 3.3 and 3.4 are open. Only the closed form [`krikunNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.krikunNumber) exists, with no count of triangulations.
  - 3.5 has only the merge case of deletion.
  - 3.6 is untouched.
- **Layer 4** is partial.
  - 4.1 has the JS weights, admissibility and its criteria, Boltzmann weights and class weights. It lacks `sum_boltzmannWeight`, `tsum_classWeight` and the Boltzmann laws.
  - 4.2 has its tree half.
  - 4.3–4.7 are untouched.

## The frontier

- **The Cori–Vauquelin–Schaeffer bijection (2.3).** Both directions now exist as constructions. What remains is `closureMap_tree_isPlanar_isQuadrangulation`, then `exists_cvs_equiv`, by showing that the opening inverts the closure.
- **Tutte's formula (3.2).** Tutte's bijection and the `n + 2` pointing factor are both proved. Only the CVS count of pointed quadrangulations by `LabelledTree n × Bool` is missing. After it, Schaeffer's rooted form and `natCard_wellLabelledTree` follow the same inverse rule.
- **Deleting and contracting an edge (1.8).** The remaining pieces are `totalGenus` with `two_mul_totalGenus`, the first-return predicate, contraction, and the same-face case of deletion. The face-merging case is in place.
- **BDG and the label transfer (2.5, 2.6).** This needs `bijective_closureRotation_mobile`, the mobile label count, `exists_bdg_equiv`, and the transfer of mobile labels through `jsWhite`. The closure no longer blocks it.
- **Boltzmann laws on maps (rest of 4.1, 4.2).** The weights are defined. `sum_boltzmannWeight`, `tsum_classWeight`, `boltzmannLaw` and `map_boltzmannLawOfEdges_eq_cond` still wait on BDG and the JS label transfer.
