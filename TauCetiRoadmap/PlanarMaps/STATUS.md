<!--tauceti-status:v1 {"roadmap":"PlanarMaps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.8: totalGenus and two_mul_totalGenus, IsFirstReturn, edge contraction, edgeDeletion_spec and edgeContraction_spec","state":"partial"},{"id":"Layer 2","remaining":"exists_cvs_equiv (2.3); pointed distance and contour upper bound (2.4); bdg_closureMap and exists_bdg_equiv (2.5); root-face clause of 2.6","state":"partial"},{"id":"Layer 3","remaining":"Tutte's formula (3.2), card_rootedClass_faceDegrees (3.3), map count for Krikun (3.4), full root-edge deletion and Tutte equation (3.5), minimal 3-orientations (3.6)","state":"partial"},{"id":"Layer 4","remaining":"partition-function sums and Boltzmann laws (4.1), map statements of 4.2, and 4.4–4.7","state":"partial"}],"readme_sha":"aa7d9849e95df38ad1c9f8ad54f262f3138d01f8b2a50dd322b8a8251904698e","roadmap":"PlanarMaps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: PlanarMaps

This file documents the status of the PlanarMaps roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tutte's bijection (3.1) and the two-type law of the mobile (4.3) are done, and so is Layer 1 apart from total genus and edge contraction (1.8). Both directions of the Cori–Vauquelin–Schaeffer bijection exist with their main properties, but the bijection itself is not proved. Neither is BDG, nor any closed-form map count of Layer 3, nor any law on maps in Layer 4.

### Named results

- **Euler's formula for maps** — a connected map of genus `g` has `V − E + F = 2 − 2g` ([`IsConnected.vertexCount_sub_edgeCount_add_faceCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/EulerCharacteristic.html#TauCeti.CombinatorialMap.IsConnected.vertexCount_sub_edgeCount_add_faceCount)).
- **Tutte's bijection** — rooted planar maps with `n` edges correspond to rooted planar quadrangulations with `n` faces ([`exists_rootedClass_equiv_quadrangulation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Quadrangulation.html#TauCeti.CombinatorialMap.exists_rootedClass_equiv_quadrangulation)).
- **The CVS closure is a planar quadrangulation** — closing a labelled tree along all its corners gives a planar map whose faces all have degree four, one for each tree edge ([`closureMap_tree_isPlanar_isQuadrangulation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Quadrangulation.html#TauCeti.CombinatorialMap.closureMap_tree_isPlanar_isQuadrangulation)). Distances in it are bounded below by [the cactus bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Distance.html#TauCeti.CombinatorialMap.IsLabelledTreeMap.toNat_label_add_sub_le_rootDist_closureMap).
- **Labelled mobiles are bridge-labelled trees** — the Janson–Stefánsson bijection carries mobile labellings to bridge labellings, reading labels at the even steps of the contour ([`labelledMobileEquivBridgeLabelledTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/MobileLabelling.html#TauCeti.labelledMobileEquivBridgeLabelledTree)).
- **The two-type law of the mobile** — for admissible face weights, the two-type weight of a mobile is the probability of its Janson–Stefánsson tree under the JS BGW law, and these weights sum to one ([`twoTypeWeight_eq_bgwLaw_jsWhite`](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/TwoTypeLaw.html#TauCeti.CombinatorialMap.twoTypeWeight_eq_bgwLaw_jsWhite)). This builds on [the JS tree being a BGW tree](https://taucetiproject.org/docs/TauCeti/Probability/CombinatorialMap/JansonStefanssonLaw.html#TauCeti.CombinatorialMap.bgwLaw_jsOffspringLaw_singleton).

### Notable definitions and infrastructure

- **[Rooted classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Basic.html#TauCeti.CombinatorialMap.RootedClass)** and their pointed version. Every count in Layer 3 goes through them, and they are now carried through chord insertion and [rerooting by face degree](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Rerooting.html#TauCeti.CombinatorialMap.natCard_rootedClass_rootFaceDegree).
- **[The successor closure](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Closure.html#TauCeti.CombinatorialMap.closureMap)** and **[the opening](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Opening/Basic.html#TauCeti.CombinatorialMap.cvsOpening)** are the two directions of CVS. The closure serves BDG too: under the unit-drop condition it is [bipartite](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SuccessorClosure/Distance.html#TauCeti.CombinatorialMap.IsUnitDrop.isBipartite_closureMap).
- **[Boltzmann weights](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/BoltzmannWeight.html#TauCeti.CombinatorialMap.boltzmannWeight)** on maps and pointed rooted classes. They are the objects that the partition-function identities of 4.1 sum.

### Roadmap coverage

- **Layer 1** is partial. Items 1.1–1.7 are done. In 1.8, edge deletion covers both face cases, with cell counts, planarity and components, and maps have connected components over which the Euler characteristic adds. Total genus, the first-return predicate, contraction and `edgeDeletion_spec`/`edgeContraction_spec` are absent.
- **Layer 2** is partial.
  - 2.1 and 2.2 are done.
  - 2.6 is done apart from the root-face clause, which waits on the BDG closure.
  - 2.3 has the quadrangulation property and the opening as a labelled tree, but not `exists_cvs_equiv`.
  - 2.4 has the label-difference and cactus lower bounds, but not the exact distance to `v*` or the contour upper bound.
  - 2.5 has mobile maps and [the count of mobile labellings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/MobileLabelling.html#TauCeti.PlaneTree.natCard_mobileLabelling), but not `bdg_closureMap` or `exists_bdg_equiv`.
- **Layer 3** is partial.
  - 3.1 is done.
  - 3.2 has the two-point-function recursion and the pointing factor.
  - 3.3 has rerooting by face degree.
  - 3.4 has [Krikun's formula for the solution of his recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula/Recursion.html#Nat.factorial_mul_doubleFactorial_mul_krikunCount), but nothing yet ties that solution to triangulations.
  - 3.5 has the chord-insertion bijection for a root edge between two faces.
  - 3.6 has [the existence of 3-orientations](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/ThreeOrientation.html#TauCeti.CombinatorialMap.IsSimpleTriangulation.exists_isThreeOrientation).
- **Layer 4** is partial. 4.3 is done. 4.1 has weights and admissibility but no partition-function sums or Boltzmann laws, 4.2 has its tree half, and 4.4–4.7 are untouched.

## The frontier

- **The CVS bijection and Tutte's formula (2.3, 3.2).** Both directions and the quadrangulation property are proved. What remains is to show that the opening inverts the closure, giving `exists_cvs_equiv`. Then `tutte_quadrangulations`, `tutte_planarMaps` and Schaeffer's rooted form follow from 3.1 and the `n + 2` pointing count.
- **Distances from labels (2.4).** Both lower bounds are in place. The pointed-distance identity `ℓ − min ℓ + 1` and the contour upper bound remain.
- **BDG (2.5).** This needs `bdg_closureMap` (vertices, faces of degree `2k`, root face) and `exists_bdg_equiv`. The bipartite closure and the mobile label count are ready. It also unlocks 3.3's `card_rootedClass_faceDegrees` and the root-face clause of 2.6.
- **Krikun's count (3.4).** The closed form solves the recursion. What remains is the root-triangle decomposition showing that rooted triangulations of the `m`-gon satisfy the same recursion.
- **Deletion, contraction and the root-edge recursion (1.8, 3.5).** Total genus, contraction and the bridge case of `exists_rootEdgeDeletion_equiv` remain, followed by `diskPerimeterPolynomial_tutte`.
