<!--tauceti-status:v1 {"roadmap":"PlanarMaps","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"closureMap and closureRotation (2.2); CVS and its inverse (2.3); distances from labels (2.4); mobile label count and BDG (2.5); labels through jsWhite (2.6)","state":"partial"},{"id":"Layer 3","remaining":"Tutte's formula (3.2), prescribed face degrees (3.3), Krikun's count (3.4), root-edge deletion bijection and Tutte's equation (3.5), 3-orientations (3.6)","state":"partial"},{"id":"Layer 4","remaining":"Boltzmann weights and laws on maps (4.1), map_boltzmannLawOfEdges (4.2), and 4.3–4.7","state":"partial"}],"readme_sha":"95b207fa6d4bd62d706cae314f53ad8aec2910406ec440f2c067c9f239790aba","roadmap":"PlanarMaps","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: PlanarMaps

This file documents the status of the PlanarMaps roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 3 has Tutte's bijection and the recursion for counting labelled trees by distance, but none of its closed-form counts. Layers 2 and 4 are partial. All of their tree-side ingredients are in: labelled trees, bridge labellings, mobiles as maps, the Janson–Stefánsson tree bijection and its BGW law. None of the bijections that build a map from a tree (CVS, BDG) exist, because the successor closure map has not been built.

### Named results

- **Euler's formula for maps.** A connected map of genus `g` has `V − E + F = 2 − 2g` ([`IsConnected.vertexCount_sub_edgeCount_add_faceCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/EulerCharacteristic.html#TauCeti.CombinatorialMap.IsConnected.vertexCount_sub_edgeCount_add_faceCount)).
- **Tutte's bijection.** Tutte's quadrangulation is a bijection from rooted planar maps to rooted planar quadrangulations. It turns edges into faces, and vertices and faces into vertices ([`RootedClass.quadrangulation_isPlanar_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Quadrangulation.html#TauCeti.CombinatorialMap.RootedClass.quadrangulation_isPlanar_bijective)).
- **The bipartite criterion.** A planar map is bipartite iff all its faces have even degree ([`IsPlanar.isBipartite_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Bipartite.html#TauCeti.CombinatorialMap.IsPlanar.isBipartite_iff)). In a connected bipartite map, the two ends of an edge are at distances from any vertex that [differ by exactly `1`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Distance.html#TauCeti.CombinatorialMap.IsConnected.dist_graph_vertexOf_α_eq_add_one_or).
- **The Janson–Stefánsson tree is a BGW tree.** For admissible face weights, the BGW tree of the JS offspring law [equals a finite tree `t` with probability `w(t)/Z`](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.bgwLaw_jsOffspringLaw_singleton). Conditioned on its size, it is [the simply generated tree of the JS weights](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.IsAdmissible.sizeConditionedLaw_jsOffspringLaw). It is critical exactly when [`Z² f′(Z) = 1`](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.offspringMean_jsOffspringLaw_eq_one_iff).
- **Rooted trees are plane trees.** Sending a plane tree to its contour map is a bijection onto rooted tree maps ([`PlaneTree.rootedClassEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/PlaneTree.html#TauCeti.PlaneTree.rootedClassEquiv)). There are `3ⁿ · catalan n` labelled trees ([`natCard_labelledTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Basic.html#TauCeti.natCard_labelledTree)), and a plane tree has `∏ N(kᵤ)` [bridge labellings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/BridgeLabelling.html#TauCeti.PlaneTree.natCard_bridgeLabelling).

### Notable definitions and infrastructure

- **[Rooted classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted.html#TauCeti.CombinatorialMap.RootedClass).** Rooted connected maps have no symmetry, so these classes are counted by dividing labelled maps by `(|D| − 1)!` ([`natCard_rootedClass_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted.html#TauCeti.CombinatorialMap.natCard_rootedClass_mul)). Layer 3 counts through this.
- **[The successor of a corner](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Successor.html#TauCeti.CombinatorialMap.closureSucc)** under the [unit-drop condition](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Successor.html#TauCeti.CombinatorialMap.IsUnitDrop). This is the first half of the closure behind CVS and BDG. [Labelled mobile maps](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Mobile.html#TauCeti.CombinatorialMap.IsMobileMap) are already shown to [satisfy the unit-drop condition on their white corners](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Mobile.html#TauCeti.CombinatorialMap.IsMobileMap.isUnitDrop).
- **[The opening of a labelled quadrangulation](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Opening.html#TauCeti.CombinatorialMap.cvsOpening).** Built for the inverse of CVS, it has one edge per face. Alongside it is [edge deletion](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/DeleteEdge.html#TauCeti.CombinatorialMap.deleteEdge), which merges two faces and preserves planarity.

### Roadmap coverage

Layer 1 is done. Every item from 1.1 to 1.7 is proved, including simple-boundary triangulations with their [edge count](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SimpleBoundary.html#TauCeti.CombinatorialMap.IsSimpleBoundaryTriangulation.edgeCount_add_three) and triangle count, and the mirror clauses.

Layer 2 is partial:

- 2.1 is done.
- 2.2 has the successor but not `closureMap` or `closureRotation`.
- 2.3 has only the opening. It is not yet proved to be a tree or an inverse.
- 2.4 is untouched.
- 2.5 has the mobile-map predicate, but not the label count or the closure.
- 2.6 has `jsWhite` and the bridge-labelling count. The transfer of mobile labels through `jsWhite` and the label sequences are missing.

Layer 3 is partial:

- 3.1 is done.
- 3.2 has the [two-point-function recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Positive.html#TauCeti.mk_positiveLabelCount_succ) but not Tutte's formula or Schaeffer's form.
- 3.3 and 3.4 are open.
- 3.5 has the merge case of edge deletion on maps, but no disk classes and no bijection.
- 3.6 is untouched.

Layer 4 is partial:

- 4.1 has the JS weights, `jsPartition`, admissibility and its criteria. Boltzmann weights on maps, class weights and the Boltzmann law are not there.
- 4.2 has the tree half of `jsOffspringLaw_spec`, but not the statements about maps.
- 4.3–4.7 are untouched.

## The frontier

- **The closure map (rest of 2.2).** This needs `closureRotation`, `closureMap` and `bijective_closureRotation_tree` on top of the successor. It gates the rest of Layer 2.
- **The Cori–Vauquelin–Schaeffer bijection (2.3).** This needs `closureMap_tree_isPlanar_isQuadrangulation` and `exists_cvs_equiv`. The opening is in place for the inverse, but it still has to be shown to be a labelled tree that inverts the closure. It is the last missing input to Tutte's formula (3.2).
- **Krikun's formula (3.4).** The closed form is already in the tree as [`krikunNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula.html#TauCeti.krikunNumber), and the triangulation predicate and its counts are done. What remains is the root-triangle recursion on rooted classes, and the proof that `krikunNumber` satisfies it.
- **BDG and the label transfer (2.5, 2.6).** This needs `natCard_mobileLabelling`, `bijective_closureRotation_mobile`, `bdg_closureMap` and `exists_bdg_equiv`, plus the transfer of mobile labels through `jsWhite` (`IsJSLabellingEquiv`). All but the label transfer wait on the closure map.
- **Boltzmann laws on maps (rest of 4.1 and 4.2).** This needs `boltzmannWeight`, `sum_boltzmannWeight`, `classWeight`, `boltzmannLaw` and `map_boltzmannLawOfEdges`. These wait on BDG.
