<!--tauceti-status:v1 {"roadmap":"RegularCellComplexes","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face posets (§1.2): Cells C, antisymmetry, cover raises dimension, face poset of a realization; the hemispherical-cell ball example","state":"partial"},{"id":"Layer 2","remaining":"classical-CW reconstruction via a bridge to RegularCellDecomposition, homeomorphism from face-poset isomorphism, Björner recognition and its PL form","state":"partial"},{"id":"Layer 3","remaining":"the stellar ball step, Danaraj–Klee (isCombinatorialSphere_of_isShellable), Björner Prop. 4.5, IsThinInterior","state":"partial"}],"readme_sha":"c7e1fffd1edd0edb4862637f681c99b36aa0d7aa70e217fdd89bbce32770d52c","roadmap":"RegularCellComplexes","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RegularCellComplexes

This file documents the status of the RegularCellComplexes roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Regularity and normality of classical CW complexes (§1.1) are essentially done, and so is the shelling and thinness groundwork of §3.1. Face posets (§1.2), the reconstruction and recognition theorems for classical CW complexes (Layer 2), and the Danaraj–Klee theorem (§3.2) have not been proved. A triangulation theorem of the Layer 2 kind does exist, but for a different structure, Tau Ceti's poset-indexed regular cell decompositions.

### Named results

**Normality of regular complexes (Lundell–Weingram)** — in a Hausdorff space, every closed cell of a regular CW complex is the underlying set of a subcomplex, and its frontier is a union of closed cells of lower dimension ([`IsRegular.isNormal`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Regular/Basic.html#Topology.RelCWComplex.IsRegular.isNormal)).

**Closed cells are balls** — in a regular CW complex in a Hausdorff space each closed `n`-cell is homeomorphic to the closed `n`-ball and its frontier to the `(n − 1)`-sphere ([`IsRegular.nonempty_homeomorph_closedCell`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Regular/Basic.html#Topology.RelCWComplex.IsRegular.nonempty_homeomorph_closedCell)).

**Links and joins of shellable complexes (Wachs)** — the link of a face of a shellable complex is shellable ([`IsShellable.link`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Shelling/Link.html#PreAbstractSimplicialComplex.IsShellable.link)), and a join of nonvoid complexes is shellable exactly when both factors are ([`isShellable_join_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Shelling/Join.html#PreAbstractSimplicialComplex.isShellable_join_iff)).

**Thinness is the ridge condition** — when `Δ(P)` is pure of dimension `d`, `P̂` is thin exactly when every ridge of `Δ(P)` lies in exactly two facets ([`isThin_withBot_withTop_iff_isPseudomanifoldOfDim`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex/Thin.html#TauCeti.isThin_withBot_withTop_iff_isPseudomanifoldOfDim)). Alongside it, purity of `Δ(P)` is gradedness of `P̂` ([`isPure_orderComplex_iff_exists_gradeMinOrder`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex/Pure.html#TauCeti.AbstractSimplicialComplex.isPure_orderComplex_iff_exists_gradeMinOrder)).

**Triangulating a regular cell decomposition** — a finite regular cell decomposition of a Hausdorff space is homeomorphic to the order complex of its cells, with closed cells going to the chains below them ([`RegularCellDecomposition.realizationHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Triangulable/RegularCell.html#TauCeti.RegularCellDecomposition.realizationHomeomorph)). It is stated for that structure, not for regular classical CW complexes with their face posets.

### Notable definitions and infrastructure

- **Regularity and normality as separate predicates** ([`IsRegular`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Regular/Basic.html#Topology.RelCWComplex.IsRegular), [`IsNormal`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Regular/Normal.html#Topology.RelCWComplex.IsNormal)), as the roadmap asks. Regularity is stable under subcomplexes, disjoint unions and transport along closed embeddings. The realization of a simplicial complex is [regular](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Regular.html#AbstractSimplicialComplex.isRegular_realizationCWComplex), and the one-vertex, one-cell sphere gives the normal-but-not-regular check.
- **Shellings** ([`IsShellable`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Shelling/Basic.html#PreAbstractSimplicialComplex.IsShellable)), with the [geometric form](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Shelling/Basic.html#PreAbstractSimplicialComplex.isShelling_succ_iff) of the definition, strong connectivity, restriction to initial segments, and shellability of simplices and their boundaries. Together these are the inputs to an induction along a shelling.
- **Björner thinness** ([`IsThin`](https://taucetiproject.org/docs/TauCeti/Order/Thin.html#TauCeti.IsThin)) and the ridge condition `IsPseudomanifoldOfDim`, with thinness of `P̂` unfolded into conditions on `P` itself ([`isThin_withBot_withTop_iff`](https://taucetiproject.org/docs/TauCeti/Order/Thin.html#TauCeti.isThin_withBot_withTop_iff)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done apart from the regular closed `n`-ball with hemispherical cells, which is not in the tree. §1.2 has not begun: no face poset `Cells C` of a CW complex, no antisymmetry or cover-dimension lemmas, and no identification of the face poset of a realization. Layer 2 is partial at most. Nothing is stated for classical CW complexes (`exists_homeomorph_realization_orderComplex`, `exists_homeomorph_of_orderIso`, recognition, the PL form), but `realizationHomeomorph` proves the triangulation step for poset-indexed regular cell decompositions. Layer 3 is partial. §3.1 is done except for the named internal-thinness predicate `IsThinInterior` and its equivalence, although [`isThin_withBot_withTop_iff_of_isPure`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex/Thin.html#TauCeti.isThin_withBot_withTop_iff_of_isPure) already states thinness in terms of `P` for `d ≥ 1`. §3.2 has not begun.

## The frontier

- **Face posets of CW complexes (§1.2)** — define `Cells C` with the closed-cell order, prove that it is a partial order with `c < d ⇒ dim c < dim d`, prove that covers raise dimension by one in the regular case, and identify the face poset of a realization with the faces of `K`. Normality, now proved, supplies the lower-set correspondence.
- **The ball step and Danaraj–Klee (§3.2)** — Alexander's gluing theorem in stellar form and the starring of combinatorial balls are not in the tree. Joins of combinatorial balls and spheres and stellar invariance are available, and with the shelling API they are what the induction along a shelling needs.
- **Reconstruction for classical CW complexes (§2.1)** — bridge a finite regular classical CW complex to a `RegularCellDecomposition` indexed by its face poset, so that `realizationHomeomorph` gives `exists_homeomorph_realization_orderComplex`. This waits on §1.2.
- **Internal thinness (§3.1)** — package the end-rank form as `IsThinInterior` with `isThin_withBot_withTop_iff_isThinInterior`. Most of the content is already in `isThin_withBot_withTop_iff_of_isPure`.
- **Recognition (§2.2)** — Björner's characterisation of face posets by sphere lower intervals, and its PL form. This needs §2.1.
