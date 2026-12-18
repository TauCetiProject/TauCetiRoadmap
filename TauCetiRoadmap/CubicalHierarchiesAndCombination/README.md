# Roadmap: Cubical hierarchies and combination theorems

**Summary.** A hierarchy of a group is a way of taking it apart: split the group as a finite graph
of groups, split each vertex group again, and so on, until the pieces are simple. A Haken
3-manifold is cut along incompressible surfaces into balls, and a compact special cube complex is
cut along its hyperplanes into points; in both cases the fundamental group acquires a hierarchy.
Wise's programme runs this in reverse. If the pieces at the bottom of a hierarchy of a hyperbolic
group are virtually special, and every splitting is along a quasiconvex subgroup that meets its
conjugates in finite groups, then the whole group is virtually special. The steps are combination
theorems: Haglund and Wise glue special cube complexes along a hyperplane whose fundamental group
is malnormal and find a special finite cover, and Hsu and Wise cubulate amalgams and HNN
extensions along such subgroups. Agol, Groves and Manning use the resulting malnormal quasiconvex
hierarchy theorem, together with the malnormal special quotient theorem, to prove that hyperbolic
cubulated groups are virtually special.

The headline theorems are these.

- *Hierarchies and finite index (Agol–Groves–Manning).* A hierarchy of `G` induces a hierarchy of
  every normal subgroup of finite index, whose edge and terminal groups are the intersections
  with it of conjugates of those of `G`. If the hierarchy is quasiconvex, every group at every
  level is undistorted in `G`.
- *Separable quasiconvex subgroups are virtually malnormal.* A separable quasiconvex subgroup of a
  hyperbolic group is almost malnormal in a finite-index subgroup containing it (Haglund–Wise),
  and malnormal in one if the group is virtually torsion-free. So a quasiconvex hierarchy of a
  hyperbolic virtually compact special group induces a malnormal hierarchy on some, and then every
  smaller, normal subgroup of finite index; the same holds for fully `P`-elliptic hierarchies
  relative to a peripheral structure.
- *The Haglund–Wise combination theorem.* Let `Q` be a compact nonpositively curved cube complex
  with hyperbolic fundamental group, and `P` an embedded two-sided hyperplane whose fundamental
  group is malnormal in `π₁Q`. If every component of `Q` cut along `P` is virtually special, then
  `Q` is virtually special. A version for proper cocompact actions allows torsion and almost
  malnormal hyperplane stabilizers. Consequently a compact nonpositively curved cube complex with
  hyperbolic fundamental group is virtually special as soon as its hyperplane subgroups are
  separable.
- *The Hsu–Wise cubulation.* A hyperbolic group splitting as a finite graph of groups with
  quasiconvex almost malnormal edge groups, in which edge groups at a common vertex form an almost
  malnormal collection, and with virtually compact special vertex groups, acts properly and
  cocompactly on a CAT(0) cube complex, with a hyperplane for each edge group.
- *Malnormal special combination and the MQH theorem (Wise; Agol–Groves–Manning).* A hyperbolic
  group splitting as a finite graph of groups with quasiconvex almost malnormal edge groups and
  virtually compact special vertex groups is virtually compact special. Hence a hyperbolic group
  with a quasiconvex hierarchy, each of whose edge groups is almost malnormal in the group it
  splits, terminating in virtually compact special groups, is virtually compact special. Groups
  with such a hierarchy terminating in finite groups are hyperbolic, so they are virtually
  compact special.
- *QVH.* Wise's class of groups with a quasiconvex virtual hierarchy is closed under extensions by
  finite groups (Agol), and finite graphs of virtually torsion-free groups with finite edge groups
  are virtually torsion-free.
- *Applications.* Amalgams of free groups along finitely generated malnormal subgroups, and
  hyperbolic amalgams and HNN extensions of cubulated groups along malnormal cyclic subgroups, act
  properly and cocompactly on CAT(0) cube complexes; a uniform lattice in `Isom(ℍⁿ)` with enough
  cocompact totally geodesic hyperplanes is cubulated and virtually special.

The roadmap consumes GraphsOfSpaces for graphs of spaces, their total spaces, the van Kampen
theorem, asphericity and splitting along bicollared subspaces, and Tau Ceti's Bass–Serre theory of
groups acting on trees for graphs of groups. GromovHyperbolicGroups supplies hyperbolic groups,
quasiconvexity, height, the Bestvina–Feighn combination theorem and its corollaries for malnormal
amalgams. CATZeroCubeComplexes supplies hyperplanes, convex subcomplexes, wallspaces, Sageev's
construction and convex cores. RightAngledArtinGroupsAndSpecialCubeComplexes supplies special
cube complexes, canonical completion and retraction, the separability of quasiconvex subgroups of
hyperbolic virtually compact special groups and the criterion that makes virtual specialness a
property of the group. ResidualFinitenessAndSubgroupSeparability supplies separability and the
virtual freeness of finite graphs of finite groups, and RelativelyHyperbolicGroupsAndDehnFilling
supplies relatively hyperbolic pairs and the relative form of the virtual malnormality theorem.

Layer 1 treats graphs of spaces and hierarchies of spaces. Layer 2 defines splittings and
hierarchies of groups and relates them to hierarchies of spaces. Layer 3 induces hierarchies on
finite-index subgroups. Layer 4 defines quasiconvex and malnormal hierarchies and proves that
separable quasiconvex subgroups are virtually malnormal. Layer 5 treats hierarchies relative to a
peripheral structure. Layer 6 cuts and glues cube complexes along hyperplanes, proves that
quasiconvex almost malnormal hierarchies of hyperbolic groups give hyperbolic groups, and treats
the class QVH and virtual torsion-freeness. Layer 7 is the Haglund–Wise combination theorem.
Layer 8 is the Hsu–Wise cubulation. Layer 9 proves the malnormal special combination theorem and
the malnormal quasiconvex hierarchy theorem. Layer 10 collects examples and applications.

## Conventions

- **Graphs and graphs of groups.** Graphs are Tau Ceti's Serre graphs (`TauCeti.SerreGraph`), with
  darts, reversal and spanning trees. A *graph of groups* is Tau Ceti's `TauCeti.GraphOfGroups`,
  with injective boundary maps, and `π₁(𝔸, T)` its fundamental group for a spanning tree `T`; a
  *pre-graph of groups*, with arbitrary boundary homomorphisms, is that of GraphsOfSpaces §1.1.
  AGM call the first kind faithful.
- **Splittings.** A *splitting* (graph of groups structure, AGM Definition 3.3) of a subgroup
  `H ≤ G` is an action of `H` without inversions on a tree (Tau Ceti `TauCeti.GTree`) with
  finitely many orbits of vertices and darts, and a chosen vertex over each vertex of the quotient
  graph (`Splitting`). Its *vertex groups* are the stabilizers of the chosen vertices, and its
  *edge groups* the stabilizers of all darts, as subgroups of `G`. By Tau Ceti's structure theorem
  (`TauCeti.GTree.Lifting.π₁TreeEquiv`) this is the same thing as a finite graph of groups with an
  isomorphism of its fundamental group onto `H`. The *degenerate* splitting is the one-vertex tree
  (`TauCeti.GTree.point`).
- **Hierarchies.** A *hierarchy* of `H ≤ G` is a leaf, or a splitting of `H` together with a
  hierarchy of each vertex group (`Hierarchy`, AGM Definition 3.4). Hierarchies of groups are
  faithful in AGM's sense by construction. Its *edge groups*, *groups at all levels* and *terminal
  groups* are `Hierarchy.edgeSubgroups`, `Hierarchy.levelSubgroups` and
  `Hierarchy.terminalSubgroups`. Wise's hierarchies are sequences of one-edge splittings
  (AGM Remark 3.8); 2.4 converts between the two.
- **Graphs of spaces.** Graphs of spaces, their total spaces, basings and the graph of groups of a
  based graph of spaces are those of GraphsOfSpaces §§2.1, 2.2 and 3.1
  (`TauCetiRoadmap.GraphsOfSpaces.GraphOfSpaces`, `GraphOfSpaces.TotalSpace`,
  `GraphOfSpaces.Basing`, `Basing.π₁Graph`). Their total space, built from cylinders `X_e × I`,
  is homeomorphic to AGM's realization from semistars (1.1).
- **Malnormality.** `H ≤ G` is *malnormal* if `H ∩ gHg⁻¹ = 1` for `g ∉ H` (Tau Ceti
  `TauCeti.IsTISubgroup`) and *almost malnormal* if `H ∩ gHg⁻¹` is finite for `g ∉ H`
  (`IsAlmostMalnormal`, GromovHyperbolicGroups §9.1). A family `(H₁, …, Hₘ)` is an *almost
  malnormal collection* if `Hᵢ ∩ g Hⱼ g⁻¹` is finite unless `i = j` and `g ∈ Hᵢ`. `H` is
  *virtually malnormal* if `H ∩ G₀` is malnormal in `G₀` for some finite-index `G₀` (AGM
  Definition 3.25). Height is that of GromovHyperbolicGroups §9.1.
- **Hyperbolic groups and quasiconvexity.** Hyperbolic groups (`IsHyperbolicGroup`) and
  quasiconvex subgroups are those of CoarseGeometryOfGroupsDictionary §§4.1–4.2 as used by
  GromovHyperbolicGroups. A subgroup is *undistorted* if it is finitely generated and its word
  metric is bounded by an affine function of that of `G` (`IsUndistorted`,
  GromovHyperbolicGroups §1.5); in a hyperbolic group quasiconvex and undistorted subgroups coincide
  (GromovHyperbolicGroups §8.1), and the Lean statements use `IsUndistorted`. Group-level uses of
  geodesic-space theory go through the Cayley graph realization of GromovHyperbolicGroups §1.3.
- **Separability.** The profinite topology and separable subgroups (`Subgroup.IsSeparable`) are
  those of ResidualFinitenessAndSubgroupSeparability §§1.1–1.2. *Virtually torsion-free* means
  having a torsion-free subgroup of finite index (`IsVirtuallyTorsionFree`).
- **Cube complexes.** Cube complexes, vertex links, combinatorial maps, local isometries,
  coverings, nonpositive curvature (NPC) and CAT(0) cube complexes are those of
  PolyhedralAndCubicalComplexesDictionary §§4.1, 5.2, 6.3, 7.1, 7.2; hyperplanes, carriers, the
  open cubical neighbourhood `N°(P)` and the cubical neighbourhood `N(P)` of a hyperplane, and
  two-sidedness, those of PolyhedralAndCubicalComplexesDictionary §§8.1–8.2. Hyperplanes and
  convex subcomplexes of CAT(0) cube complexes, wallspaces and dual cube complexes are those of
  CATZeroCubeComplexes (§§3.1, 5.1, 6.1–6.2). *Cutting `Q` along `P`* means passing to
  `Q − N°(P)`. Proper, cocompact and cubical actions are those of CATZeroCubeComplexes
  (Conventions, §7.1).
- **Special.** Special cube complexes, special, compact special, virtually special and virtually
  compact special groups are those of PolyhedralAndCubicalComplexesDictionary §§9.3–9.4. AGM's
  "special group" (their Definition 2.1) is the fundamental group of a compact special cube
  complex, so AGM's "virtually special" is "virtually compact special" here. The Lean statements
  use RightAngledArtinGroupsAndSpecialCubeComplexes's stand-in `IsVirtuallyConvexInRAAG`, a
  group with a finite-index subgroup isomorphic to a convex subgroup of a right-angled Artin group
  on a finite graph, equivalent to virtually compact special by
  RightAngledArtinGroupsAndSpecialCubeComplexes §4.4.
- **Notation of AGM.** `H ≤˙ G` and `H ⊴˙ G` mean that `H` is a subgroup, respectively a normal
  subgroup, of finite index. For a family `P` of subgroups of `G` and `G₀ ⊴˙ G`,
  `(G₀, P₀) ⊴˙ (G, P)`
  means that `P₀` consists of representatives of the `G₀`-conjugacy classes of the subgroups
  `gPg⁻¹ ∩ G₀`, `P ∈ P`, `g ∈ G`.

## Layer 1: graphs of spaces and hierarchies of spaces

### 1.1 Graph of spaces structures

*Needs:* GraphsOfSpaces §§2.1, 2.2, 2.6; Mathlib `ContinuousMap.HomotopyEquiv`.

Define a *graph of spaces structure* on a space `X` (AGM Definition 3.12): a graph of spaces `𝕏`
over a finite connected graph with path-connected vertex and edge spaces, and a homotopy
equivalence from the total space of `𝕏` to `X` (`ContinuousMap.HomotopyEquiv`). The *degenerate*
structure is the one-vertex graph labelled by `X` with the identity. Prove:

- AGM's realization `R(Γ, 𝕏)`, the union of the mapping cylinders of the maps
  `Ψ_v : ⊔_{tgt e = v} X_e → X_v` glued along the identifications `X_e = X_{rev e}` (AGM
  Definition 3.11), is homeomorphic to the total space of GraphsOfSpaces §2.2. Route: both are
  quotients of `(Σ v, X_v) ⊕ (Σ e, X_e × I)`, a semistar being the half-cylinders at `v`, and the
  homeomorphism reparametrizes each cylinder `[0, 1]` as two half-cylinders `[0, 1/2]` and
  `[1/2, 1]`;
- graph of spaces structures can be transported: composing with a homotopy equivalence `X ≃ X'`
  gives a structure on `X'`, and replacing each vertex space by a homotopy equivalent space,
  compatibly with the edge maps up to homotopy, gives a structure on the same `X`
  (GraphsOfSpaces §2.6).

**Checks.**

- The degenerate structure on `X` has total space `X` itself: the graph has no darts.
- A graph of spaces over the one-edge segment with vertex spaces two points and edge space a point
  has total space an interval, and is a structure on a point; a structure is a homotopy
  equivalence, not a homeomorphism.

### 1.2 The graph of groups of a graph of spaces

*Needs:* 1.1; GraphsOfSpaces §§3.1, 3.3, 3.4, 4.2, 5.1.

Prove (AGM Remark 3.13), for a graph of spaces structure `h` on `X` and a basing `b` of `𝕏`:

- the based graph of groups `b.π₁Graph` (a pre-graph of groups) has fundamental group isomorphic
  to `π₁(X)`, by GraphsOfSpaces §3.3 composed with `h`; the isomorphism class does not depend on
  the basing (GraphsOfSpaces §3.4);
- if every edge map is π₁-injective, `b.π₁Graph` is a graph of groups and every vertex and edge
  space is π₁-injective in `X` (GraphsOfSpaces §5.1), so the vertex and edge groups become
  subgroups of `π₁(X)`, well defined up to conjugacy, and pinned down by a spanning tree;
- conversely, every finite graph of groups is realized by a graph of classifying spaces whose
  total space has the fundamental group of the graph of groups (GraphsOfSpaces §4.2).

**Checks.**

- The torus cut along a meridian: one vertex (an annulus), one edge (a circle), both edge maps
  inducing the identity of `ℤ`, and `π₁ = ℤ ∗_ℤ = ℤ²`.
- The closed disc as the total space of a graph with vertex spaces the disc and edge space its
  boundary circle mapped in by inclusion and by the constant map to a point: the edge map to the
  disc is not π₁-injective, and the pre-graph of groups `ℤ → 1` has fundamental group `1`.

### 1.3 Hierarchies of spaces

*Needs:* 1.1, 1.2.

Define (AGM Definition 3.14) a *hierarchy of length `0`* of `X` as its degenerate structure, and a
*hierarchy of length `n`* as a graph of spaces structure on `X` with a hierarchy of length
`n − 1` on each vertex space. Its *levels* are the collections of vertex spaces at each stage, and
the vertex spaces at level `n` are its *terminal spaces*. A hierarchy is *π₁-injective* if every
edge map at every level is π₁-injective. Prove:

- composing the structures, a hierarchy of spaces with π₁-injective edge maps gives, after choosing
  basings and spanning trees, a hierarchy of `π₁(X)` in the sense of 2.2 whose vertex and edge
  groups are the images of the fundamental groups of the vertex and edge spaces (AGM Remark
  3.17);
- conversely every hierarchy of groups of 2.2 is the hierarchy of groups of a hierarchy of spaces
  of classifying spaces (AGM Remark 3.17), by 1.2 at each level. This is where homotopy
  equivalences, rather than homeomorphisms, are needed.

**Checks.**

- A hierarchy whose graphs of spaces are all degenerate has every level equal to `{X}`; AGM allow
  this, and 2.2 does too.

### 1.4 Cutting along bicollared subspaces

*Needs:* 1.3; GraphsOfSpaces §§6.1, 6.2.

Let `M` be path connected and locally path connected and `N₁, …, Nₖ` pairwise disjoint closed
subspaces, each with a bicollar in the complement of the previous ones meeting the closedness
hypothesis of GraphsOfSpaces §6.1. Prove that cutting successively along `N₁`, then along the
components of `Nᵢ` in the pieces obtained so far, gives a hierarchy of spaces of `M` of length `k`
whose edge spaces at level `i` are the components of `Nᵢ` and whose level `i` consists of the path
components of `M` minus the open collars of `N₁, …, Nᵢ` (GraphsOfSpaces §6.1 applied in each
piece, with §6.2 to restore the collars).

Examples (cited, not proved here):

- *Haken manifolds.* A Haken hierarchy (GeometricTopology §8.3, and for compact manifolds with
  boundary patterns GeometricTopology §8.3.1 item 1) is a hierarchy of spaces with incompressible,
  so π₁-injective, edge spaces and terminal spaces balls (AGM Example 3.16).
- *Surfaces.* A closed orientable surface of genus `g ≥ 1` cut along `2g − 1` disjoint
  nonseparating simple closed curves and then along arcs is a hierarchy terminating in discs; in
  group form, 2.3.

**Checks.**

- The core circle of a Möbius band has no bicollar, so it does not cut the band in this sense; its
  boundary-parallel circle does, with vertex spaces an annulus and a Möbius band.

### Examples

The torus and its meridian; Haken hierarchies; the disc with its boundary (a non-π₁-injective
edge map).

### Dependencies

GraphsOfSpaces Layers 2 to 6; GeometricTopology §§8.3, 8.3.1 for the Haken example.

## Layer 2: splittings and hierarchies of groups

### 2.1 Splittings

*Needs:* Tau Ceti `TauCeti.GTree`, `TauCeti.GTree.quotient`, `TauCeti.GTree.quotientMap`,
`TauCeti.GTree.Lifting`, `TauCeti.GTree.Lifting.graphOfGroups`,
`TauCeti.GTree.Lifting.π₁TreeEquiv`, `TauCeti.GraphOfGroups.bassSerreTree`,
`TauCeti.GTree.point`; FreeGroupsAndLimitGroups §§4.7, 4.8.

Define `Splitting G H`, `Splitting.vertexSubgroup` and `Splitting.edgeSubgroup` as in the
Conventions. Prove:

- *the two descriptions agree*: a splitting gives, through the chosen vertices completed to a
  lifting, a finite graph of groups with vertex groups the vertex subgroups, edge groups the
  stabilizers of lifted darts and an isomorphism `π₁Tree ≃* H` that is the inclusion on vertex
  groups (`TauCeti.GTree.Lifting.π₁TreeEquiv`); conversely a finite connected graph of groups
  with an isomorphism `π₁(𝔸, v) ≃* H` gives a splitting of `H` on its Bass–Serre tree
  (`TauCeti.GraphOfGroups.bassSerreTree`; FreeGroupsAndLimitGroups §4.7), with vertex groups the
  images of the vertex groups of `𝔸`;
- *edge groups*: every edge subgroup lies in the vertex subgroups of its two ends up to
  conjugacy in `H`, the edge subgroups of the darts of one orbit are `H`-conjugate, and there are
  finitely many `H`-conjugacy classes of them;
- *one-edge splittings* (FreeGroupsAndLimitGroups §4.5): a splitting with one orbit of geometric
  edges is an amalgam `A ∗_C B` (two vertex orbits) or an HNN extension `A ∗_C` (one vertex
  orbit).

**Checks.**

- The degenerate splitting has one vertex, with vertex group `H`, and no edge groups.
- `ℤ = ⟨t⟩` acting on the line by translation: one vertex orbit with trivial vertex group, one
  edge orbit with trivial edge group, the HNN extension `1 ∗_1 = ℤ`.
- `SL(2, ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6` acts on its Bass–Serre tree with two vertex orbits; its edge groups
  are the conjugates of the centre `{±1}`, all equal, so here infinitely many darts have one edge
  group.

### 2.2 Hierarchies, levels and terminal groups

*Needs:* 2.1.

Define `Hierarchy G H`, `Hierarchy.edgeSubgroups`, `Hierarchy.levelSubgroups` and
`Hierarchy.terminalSubgroups`. The *length* is the height of the tree of splittings; the groups at
*level `i`* are the vertex groups of the splittings at depth `i` (AGM Definition 3.5), with a
leaf at depth `j < i` counted again at each level below it, as AGM's degenerate structures do.
Prove:

- the hierarchies of AGM Definition 3.4 of length `n` correspond to hierarchies here of length at
  most `n`, padding with degenerate splittings, with the same edge and terminal groups;
- a hierarchy has finitely many splittings, its edge groups form finitely many conjugacy classes
  in `G`, and its terminal groups finitely many conjugacy classes; every group at every level is
  generated by its terminal groups, edge groups and the elements of `G` acting as stable letters,
  read off the lifting of 2.1;
- *conjugation*: conjugating every tree action by `g ∈ G` turns a hierarchy of `H` into one of
  `gHg⁻¹`, with conjugate edge, level and terminal groups.

**Checks.**

- The leaf hierarchy of `H` has no edge groups and the single terminal group `H`; so "a hierarchy
  terminating in virtually special groups" includes the case that `H` itself is virtually
  special.
- A splitting of `G` with a vertex group `A` and the degenerate splitting of `A` below it has
  the same edge and terminal groups as the splitting alone.

### 2.3 Terminating hierarchies and examples

*Needs:* 2.2; FreeGroupsAndLimitGroups §§4.5, 4.11.

Define `Hierarchy.TerminatesIn` (AGM Definition 3.7): every terminal group is conjugate in `G` to
a member of a given family. Prove that the following groups have hierarchies terminating in the
trivial group:

- free groups of finite rank, by one splitting as a free product of copies of `ℤ` followed by the
  HNN splittings `ℤ = 1 ∗_1`;
- the fundamental group of a closed orientable surface of genus `g ≥ 1`, as an HNN extension of a
  free group of rank `2g − 1` along `ℤ` (cutting along a nonseparating curve), followed by the free
  group's hierarchy;
- free products and amalgams `A ∗_C B` of groups with such hierarchies, when `C` has one, by
  concatenation;
- `ℤⁿ`, by `n` successive HNN splittings `ℤᵏ = ℤᵏ⁻¹ ∗_{ℤᵏ⁻¹}`.

**Checks.**

- `ℤ²` has the hierarchy `ℤ² = ℤ ∗_ℤ` then `ℤ = 1 ∗_1`: its first edge group `ℤ` is normal and
  infinite, as far from malnormal as possible, although its terminal group is trivial.
- A finite group has no splitting with an edge orbit and no fixed vertex (Tau Ceti
  `TauCeti.GTree.isEllipticSubgroup_of_finite`), so its only hierarchies have all splittings with
  a global fixed vertex; it terminates in the trivial group only if it is trivial.

### 2.4 Refinement to one-edge splittings

*Needs:* 2.1, 2.2; FreeGroupsAndLimitGroups §4.12.

Prove (AGM Remark 3.8): every hierarchy can be refined to one in which every splitting has at most
one orbit of geometric edges, with the same terminal groups up to conjugacy and with edge groups
conjugates of the original ones. Route: for a splitting with geometric edge orbits
`y₁, …, yₖ`, collapse all orbits but `y₁` (FreeGroupsAndLimitGroups §4.12; Tau Ceti
`TauCeti.GTree.collapse`); the vertex groups of the one-edge splitting are the fundamental groups
of the subgraphs of groups spanned by the other orbits, each of which splits with the remaining
`k − 1` orbits; induct on `k`.

The intermediate vertex groups introduced this way contain the edge groups split off below them.
So a property of an edge group `K` relative to the group `L` it splits that passes from `L` to
subgroups `L' ≤ L` containing `K` survives the refinement. Almost malnormality in `L` passes to
`L'`, and so does undistortedness when `L'` is finitely generated: `|k|_K ≤ c|k|_L + c` and
`|k|_L ≤ c'|k|_{L'}` give an affine bound by `|k|_{L'}`.

**Checks.**

- The free group `F₂ = ℤ ∗ ℤ` as a two-vertex, one-edge splitting with trivial edge group is
  already one-edge; the rose with two loops and trivial vertex group refines to `ℤ ∗_1` with
  vertex group `ℤ = 1 ∗_1`.

### Examples

Free groups, surface groups and `ℤⁿ` with their hierarchies; `SL(2, ℤ)` as a splitting; the
degenerate hierarchy.

### Dependencies

Layer 1 for the space side; Tau Ceti's G-trees and graphs of groups; FreeGroupsAndLimitGroups
Layer 4.

## Layer 3: induced hierarchies

### 3.1 Induced splittings

*Needs:* 2.1; FreeGroupsAndLimitGroups §4.10; Tau Ceti `TauCeti.GTree.comap`,
`TauCeti.GTree.stabilizer_comap_vertex`, `TauCeti.GTree.stabilizer_comap_dart`.

Prove (AGM Proposition 3.18, from Bass): for a splitting of `H` and `H₀ ≤˙ H`, restricting the
action to `H₀` (`TauCeti.GTree.comap` along the inclusion) is a splitting of `H₀`, with finitely
many orbits because each `H`-orbit is a union of at most `[H : H₀]` orbits of `H₀`. Its vertex
groups are the groups `gAg⁻¹ ∩ H₀` for vertex groups `A` and `g ∈ H` (of finite index in `gAg⁻¹`),
and its edge groups the groups `C ∩ H₀` for edge groups `C` (`TauCeti.GTree.stabilizer_comap_dart`).
For finitely generated `H₀` of infinite index this is FreeGroupsAndLimitGroups §4.10 on a
minimal subtree.

**Checks.**

- `ℤ = 1 ∗_1` acting on the line and `H₀ = 2ℤ`: two orbits of vertices and of edges, trivial
  groups; the quotient is a circle of length 2.
- For `H₀ = 1`, finite index only when `H` is finite: then the restricted action has as many
  orbits as vertices, finitely many exactly when the tree is finite.

### 3.2 Induced hierarchies

*Needs:* 2.2, 3.1.

Prove `Hierarchy.exists_induced` (AGM Corollary 3.19): for a hierarchy of `G` and `G₀ ⊴˙ G` there
is a hierarchy of `G₀` of the same length whose groups at level `i` are the groups `gKg⁻¹ ∩ G₀`
for `K` at level `i` and `g ∈ G`, and likewise for edge groups and terminal groups. Route:
induction on the hierarchy with 3.1, conjugating the hierarchy of `A` (2.2) to obtain one of
`gAg⁻¹` and using `gAg⁻¹ ∩ G₀ = g(A ∩ G₀)g⁻¹`, which needs `G₀` normal.

**Checks.**

- For the surface group hierarchy of 2.3 and `G₀` the kernel of the map onto `ℤ/2` sending the
  stable letter to the generator and the free vertex group `A` to `0`, the induced hierarchy of
  `G₀` starts with a splitting with two vertex orbits, with vertex groups `A` and `tAt⁻¹`.
- Normality matters for the stated form: for non-normal `G₀`, `gAg⁻¹ ∩ G₀` need not be conjugate
  in `G` to `A ∩ G₀` (in `S₃` with `A = ⟨(12)⟩`, `G₀ = A`, `g = (13)`).

### Examples

Index-two subgroups of surface groups and of `ℤ ∗ ℤ`.

### Dependencies

Layer 2; FreeGroupsAndLimitGroups §4.10.

## Layer 4: quasiconvex and malnormal hierarchies

### 4.1 Definitions

*Needs:* 2.2, 2.4; GromovHyperbolicGroups §§1.5, 9.1; Tau Ceti `TauCeti.IsTISubgroup`.

Define (AGM Definition 3.9 and Remark 3.10; Wise, Definition 11.1):

- `Hierarchy.IsQuasiconvex`: `G` is finitely generated and every edge group is undistorted in
  `G`;
- `Hierarchy.IsMalnormal` and `Hierarchy.IsAlmostMalnormal`: every edge group is (almost)
  malnormal in `G`;
- `Hierarchy.IsLocallyAlmostMalnormal`: every edge group of a splitting of `L` is almost
  malnormal in `L`. This is Wise's condition, and what AGM Remark 6.4 shows suffices.

AGM's quasiconvexity asks instead that every edge group of a splitting of `L` be undistorted in
`L`, for finitely generated `G`. Prove that the two agree for finitely generated `G`, using 4.2:
if every edge group is undistorted in `G`, then every group `L` at every level is undistorted in
`G`, hence finitely generated, and an edge group `K ≤ L` undistorted in `G` is undistorted in `L`
(the word metric of `L` dominates a multiple of that of `G` on `L`); conversely, AGM's condition
gives by 4.2 that each `L` is undistorted in `G`, and an edge group undistorted in `L` is then
undistorted in `G`. Prove that malnormal hierarchies are almost malnormal, and almost malnormal
hierarchies locally almost malnormal (malnormality passes to subgroups containing the edge group,
GromovHyperbolicGroups §9.1), and that the refinement of 2.4 preserves all four properties.

**Checks.**

- The hierarchy `ℤ² = ℤ ∗_ℤ` of 2.3 is quasiconvex but not locally almost malnormal: the edge
  group is normal and infinite.
- For genus `g ≥ 2` the surface group hierarchy of 2.3 is quasiconvex and malnormal: the cyclic
  subgroup of a nonseparating simple closed curve is maximal cyclic, hence malnormal
  (GromovHyperbolicGroups §6.3), and the free group's edge groups are trivial. For `g = 1` it is
  the hierarchy of `ℤ²` in the next check.
- Local almost malnormality is strictly weaker. Let `A = ⟨x, y, z⟩ ∗_{⟨x, y⟩} ⟨x, y, w⟩`, free on
  `x, y, z, w`, and `G = A ∗_{⟨x⟩}` with stable letter `t` and `t x t⁻¹ = y`, free on
  `x, z, w, t`. The hierarchy splitting `G` along `⟨x⟩` (malnormal in `G`) and then `A` along
  `D = ⟨x, y⟩` (malnormal in `A`, a free factor of both sides) is quasiconvex and locally
  malnormal, but `D ∩ tDt⁻¹ ∋ y` is infinite with `t ∉ D`, so `D` is not almost malnormal in `G`.

### 4.2 Undistorted groups at all levels

*Needs:* 4.1; GromovHyperbolicGroups §§1.5, 11.1; FreeGroupsAndLimitGroups §§4.3, 4.5.

Prove:

- *finite generation of vertex groups*: if `G` is finitely generated and splits as a finite graph
  of groups with finitely generated edge groups, every vertex group is finitely generated. Route:
  write a finite generating set as words in vertex groups and stable letters; the vertex groups
  `A_v⁰` generated by the edge groups at `v` and the finitely many letters from `A_v` give a
  graph of groups whose fundamental group maps onto `G`, injectively by the normal form theorem
  (FreeGroupsAndLimitGroups §4.3), and `A_v⁰ = A_v` by normal forms again;
- `Hierarchy.IsQuasiconvex.isUndistorted` (AGM Corollary 3.21): every group at every level of a
  quasiconvex hierarchy is undistorted in `G`. Route: induction on levels with the previous item
  and GromovHyperbolicGroups §11.1 (AGM Lemma 3.20), which needs finitely generated vertex
  groups, and the transfer of undistortedness of 4.1;
- (AGM Lemma 3.22) the hierarchy induced by a quasiconvex hierarchy on `G₀ ⊴˙ G` (3.2) is
  quasiconvex: finite-index subgroups are undistorted, and `gKg⁻¹ ∩ G₀` has finite index in the
  undistorted `gKg⁻¹`.

**Checks.**

- `BS(1, 2) = ⟨a⟩ ∗_{⟨a⟩}` (GromovHyperbolicGroups §11.1, Checks): the edge group is distorted in
  `G` and so is the vertex group; the hierarchy is not quasiconvex.
- Finite generation of the edge groups is needed in the first item: `BS(1, 2) = ℤ[1/2] ⋊ ℤ` is
  the HNN extension of `ℤ[1/2]` along itself by multiplication by `2`, a splitting of a finitely
  generated group with infinitely generated vertex group.

### 4.3 Separable quasiconvex subgroups are virtually malnormal

*Needs:* 4.1; GromovHyperbolicGroups §§8.1, 9.1, 9.2;
RelativelyHyperbolicGroupsAndDehnFilling §7.3; ResidualFinitenessAndSubgroupSeparability §1.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2.

Prove:

- `exists_finiteIndex_isAlmostMalnormal_subgroupOf` (Haglund–Wise 2012, Lemma 9.1): a separable
  quasiconvex subgroup `H` of a hyperbolic group lies in a finite-index `K` in which it is almost
  malnormal. Route: there are finitely many double cosets `Hg₁H, …, HgₘH` with `gᵢ ∉ H` and
  `H ∩ gᵢHgᵢ⁻¹` infinite (the double coset bound of GromovHyperbolicGroups §9.2); separability
  gives a finite-index `K ⊇ H` avoiding every `gᵢ`
  (ResidualFinitenessAndSubgroupSeparability §1.2); for `k ∈ K − H` with `H ∩ kHk⁻¹` infinite,
  `k ∈ HgᵢH ⊆ HgᵢH` forces `gᵢ ∈ K`. This is the
  `P = ∅` case of RelativelyHyperbolicGroupsAndDehnFilling §7.3 (Hruska–Wise 2009, Theorem 9.3);
- `exists_finiteIndex_isTISubgroup_subgroupOf` (AGM Proposition 3.27): if moreover `G` is
  virtually torsion-free, `H` is virtually malnormal. Route: intersect `K` with a torsion-free
  finite-index `G₁`; `H ∩ G₁ ∩ K` is almost malnormal in `G₁ ∩ K` (GromovHyperbolicGroups §9.1,
  AGM Lemma 3.24) and its finite intersections with conjugates are torsion-free, hence trivial;
- `IsVirtuallyConvexInRAAG.exists_finiteIndex_isTISubgroup_subgroupOf` (AGM Corollary 3.29): in a
  hyperbolic virtually compact special group every quasiconvex subgroup is virtually malnormal,
  since it is separable (RightAngledArtinGroupsAndSpecialCubeComplexes §6.2, AGM Theorem 3.28)
  and the group is virtually torsion-free (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6).

**Checks.**

- In `G = ℤ/2 × F₂` the subgroup `H = ℤ/2 × ⟨a⟩` is almost malnormal and not malnormal: the
  central `ℤ/2` lies in every conjugate. Its intersection `⟨a⟩` with the torsion-free `F₂` is
  malnormal in `F₂`. Virtual torsion-freeness is what converts "almost malnormal" into
  "malnormal".
- `H = ⟨a, bab⁻¹⟩ ≤ F₂` is quasiconvex and separable (free groups are LERF), and not almost
  malnormal: `H ∩ bHb⁻¹ ⊇ ⟨bab⁻¹⟩`. In the fibre product of its Stallings graph with itself the
  only off-diagonal components with infinite fundamental group give the double cosets `HbH` and
  `Hb⁻¹H`, so `H` is almost malnormal in the index-two kernel of `F₂ → ℤ/2`, `a ↦ 0`, `b ↦ 1`,
  which contains `H` and excludes `b^{±1}`.

### 4.4 Virtually malnormal hierarchies

*Needs:* 3.2, 4.2, 4.3.

Prove `IsVirtuallyConvexInRAAG.exists_isTISubgroup_induced` (AGM Theorem 3.30): for a quasiconvex
hierarchy of a hyperbolic virtually compact special group `G` there is `G₀ ⊴˙ G` such that for
every finite-index `G' ≤ G₀` and every edge group `K` and `g ∈ G`, `gKg⁻¹ ∩ G'` is malnormal in
`G'`; so for normal `G'` the induced hierarchy of 3.2 is malnormal, and (4.2) quasiconvex. Route:
the edge groups form finitely many conjugacy classes (2.2), each virtually malnormal (4.3); take
`G₀` the normal core of the intersection of the finitely many finite-index subgroups obtained;
malnormality passes to smaller finite-index subgroups (GromovHyperbolicGroups §9.1) and is
preserved by the conjugation automorphisms of `G₀`.

**Checks.**

- For the surface hierarchy of genus `g ≥ 2` (already malnormal), `G₀ = G` works.
- `G = ℤ/2 × F₂ = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)`: the edge group is central, so not malnormal;
  `G₀ = F₂` works, its induced splitting being `⟨a⟩ ∗ ⟨b⟩` up to conjugacy, with trivial edge
  groups.

### Examples

Surface group hierarchies (malnormal); `ℤ²` (not); `⟨a, bab⁻¹⟩ ≤ F₂` made almost malnormal in an
index-two subgroup.

### Dependencies

Layers 2 and 3; GromovHyperbolicGroups Layers 8, 9 and 11;
RelativelyHyperbolicGroupsAndDehnFilling §7.3; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6,
6.2.

## Layer 5: fully P-elliptic hierarchies

### 5.1 P-elliptic hierarchies

*Needs:* 2.2, 3.2; Tau Ceti `TauCeti.GTree.IsEllipticSubgroup`.

For a family `P` of subgroups of `G`, define (AGM Definition 3.31): a hierarchy is *`P`-elliptic*
if for every group `L` of the hierarchy, with its splitting, every `G`-conjugate `P'` of a member
of `P` with `P' ≤ L` fixes a vertex of the tree of the splitting of `L`
(`TauCeti.GTree.IsEllipticSubgroup`; equivalently, it is `L`-conjugate into a vertex group); and
*fully `P`-elliptic* if moreover, for every such conjugate `P'` and every edge group `E`, either
`P' ∩ E` is finite or `P' ≤ E`. Define `(G₀, P₀) ⊴˙ (G, P)` as in the Conventions.

**Checks.**

- With `P = ∅` every hierarchy is fully `P`-elliptic.
- For the HNN hierarchy `ℤ² = ℤ ∗_ℤ` and `P = {ℤ²}`, the hierarchy is not `P`-elliptic: `ℤ²`
  acts on the line without a fixed vertex.

### 5.2 Passing to finite index

*Needs:* 3.2, 5.1.

Prove (AGM Lemma 3.32): if `(G₀, P₀) ⊴˙ (G, P)` and `G` has a fully `P`-elliptic hierarchy, the
induced hierarchy of `G₀` is fully `P₀`-elliptic. AGM call this straightforward; the following
route is this roadmap's. A `G₀`-conjugate of a member of `P₀` is `P'' ∩ G₀` for a `G`-conjugate
`P''` of a member of `P`. If `P''` is finite it fixes a vertex of every tree
(`TauCeti.GTree.isEllipticSubgroup_of_finite`). Otherwise show by induction on the level that if
`P'' ∩ G₀` lies in a group `hLh⁻¹ ∩ G₀` of the induced hierarchy, then `P'' ≤ hLh⁻¹`: by
induction `P''` lies in the group one level up and, by `P`-ellipticity, fixes a vertex `w` of its
tree; the infinite group `P'' ∩ G₀` fixes `w` and the vertex `v` with stabilizer `hLh⁻¹`, so if
`v ≠ w` it lies in the edge group `E` of the first edge from `v` towards `w`; full ellipticity gives
`P'' ≤ E`, so `P''` fixes `v`. Hence `P'' ∩ G₀` fixes a vertex whenever `P''` does. The edge group
dichotomy for `P'' ∩ G₀` and `E ∩ G₀` follows from that for `P''` and `E`.

**Checks.**

- With `P` the family of one infinite cyclic subgroup of a surface group, and the surface
  hierarchy cutting along a curve representing it, the hierarchy is fully `P`-elliptic, and so
  are its induced hierarchies.

### 5.3 Malnormal relative hierarchies

*Needs:* 4.4, 5.2; RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 5.2.

Prove (AGM Theorem 3.33): let `G` be hyperbolic and virtually compact special, `(G, P)` relatively
hyperbolic (RelativelyHyperbolicGroupsAndDehnFilling §2.1; by §5.2 there, `P` is an almost
malnormal family of quasiconvex subgroups), and let `G` have a quasiconvex fully `P`-elliptic
hierarchy terminating in `P`. Then there is `(G₀, P₀) ⊴˙ (G, P)` such that for every
`(G', P') ⊴˙ (G, P)` with `G' ≤ G₀` the induced hierarchy is quasiconvex, malnormal, fully
`P'`-elliptic and terminates in `P'`. Route: 4.4 for `G₀`; 4.2 and GromovHyperbolicGroups §9.1 for
`G'`; 5.2; the terminal groups of the induced hierarchy are among the conjugates of members of
`P'` (3.2), and conversely every member of `P'` is elliptic at every level, so is conjugate into
a terminal group, and equals it.

**Checks.**

- With `P = ∅`, the hierarchy terminates in `∅` only if it has no terminal groups, which never
  happens: the theorem is about nonempty `P`.

### Examples

Surface groups relative to a boundary-parallel cyclic subgroup, with the hierarchy cutting along
it.

### Dependencies

Layers 3 and 4; RelativelyHyperbolicGroupsAndDehnFilling Layers 2 and 5.

## Layer 6: cube complexes, hyperbolicity and QVH

### 6.1 Cutting and gluing nonpositively curved cube complexes

*Needs:* 1.2; PolyhedralAndCubicalComplexesDictionary §§6.3, 7.1, 8.1, 8.2;
CATZeroSpacesPartII §§9.4, 13.3; CATZeroCubeComplexes §§5.1, 5.3.

Prove:

- *cutting*: let `P` be an embedded two-sided hyperplane of an NPC cube complex `Q`, so that
  `N°(P) ≅ P × (−1, 1)` and the inclusion extends to `φ : P × [−1, 1] → Q` (Haglund–Wise 2012,
  Section 6). Then `X = Q − N°(P)` is a locally convex subcomplex: a cube of `Q` spanned at a
  vertex by edges not dual to `P` does not meet `P`, since the hyperplanes crossing a cube are
  those dual to its edges at any corner. The restrictions of `φ` to `P × {±1}` are local isometries
  into `X` (the carrier map is a local isometry, CATZeroCubeComplexes §5.1). `Q` is homeomorphic to
  the total space of the graph of spaces (GraphsOfSpaces §2.2) with edge space `P`, vertex spaces
  the components of `X` and edge maps `φ` on `P × {±1}`; the graph is a single edge if `P`
  separates and a loop otherwise; the edge maps are π₁-injective (CATZeroCubeComplexes §5.3), and
  1.2 gives `π₁Q` as an amalgam or HNN extension over `π₁P`;
- *gluing* (Haglund–Wise 2012, discussion after Theorem 8.2): for NPC cube complexes `A`, `B`, `C`
  and local isometries `C → A`, `C → B`, the complex `A ∪ (C × [−1, 1]) ∪ B` is NPC and
  `C × {0}` is an embedded two-sided hyperplane whose cutting returns `A ⊔ B`; likewise
  `A ∪ (C × [−1, 1])` for two local isometries `C → A`. Route: the link of a vertex of `A` in the
  glued complex is the link in `A` with cones on the links of the preimages in `C`, attached along
  full subcomplexes because the maps are local isometries, and a flag complex with a cone
  attached along a full subcomplex is flag (PolyhedralAndCubicalComplexesDictionary §7.1); this is
  the cubical form of the tube gluing of CATZeroSpacesPartII §13.3, through §9.4 there.

**Checks.**

- The square torus cut along a hyperplane is an annulus `S¹ × [0, 1]`, and gluing its two
  boundary circles back by the identity via `C × [−1, 1]` returns a torus; `π₁ = ℤ ∗_ℤ = ℤ²`.
- Gluing along a map that is a combinatorial immersion but not a local isometry can break
  nonpositive curvature: two squares glued along two consecutive edges of each other's boundary
  (CATZeroSpacesPartII §9.4, Checks).

### 6.2 The hyperplane hierarchy of a special cube complex

*Needs:* 1.3, 2.2, 6.1; PolyhedralAndCubicalComplexesDictionary §§9.3, 9.4;
CATZeroCubeComplexes §9.4.

Prove (AGM Example 3.15): for a compact special cube complex `X` with hyperplanes ordered
`H₁, …, Hₙ`, cutting successively along `H₁`, then along the components of `Hₖ` in the pieces
obtained so far, gives a hierarchy of spaces of length `n` whose level `k` consists of the
components of `X − ⋃_{i ≤ k} N°(Hᵢ)`, whose edge spaces at level `k` are the components of
`Hₖ − ⋃_{i < k} N°(Hᵢ)`, and whose terminal spaces are points. All edge maps are local isometries
(each piece is locally convex), so π₁-injective, and 1.3 gives a hierarchy of `π₁X` terminating
in the trivial group. If `π₁X` is hyperbolic the hierarchy is quasiconvex: each edge group acts
cocompactly on a convex subcomplex of the universal cover, so is quasiconvex
(CATZeroCubeComplexes §9.4).

**Checks.**

- The square torus with its two hyperplanes gives the hierarchy `ℤ² = ℤ ∗_ℤ`, `ℤ = 1 ∗_1` of 2.3:
  specialness gives a hierarchy, not a malnormal one.
- For the Salvetti complex of `F₂`, a rose with two edges, the two hyperplanes are the midpoints
  of the edges, and the hierarchy is `F₂ = ℤ ∗_1`, `ℤ = 1 ∗_1`.

### 6.3 Hyperbolicity of almost malnormal hierarchies

*Needs:* 2.4, 4.1, 4.2; GromovHyperbolicGroups §§8.1, 11.5.

Prove `Hierarchy.isHyperbolicGroup`: a group with a quasiconvex locally almost malnormal
hierarchy whose terminal groups are hyperbolic is hyperbolic. Route: refine to one-edge
splittings (2.4, which preserves the hypotheses by 4.1) and induct from the leaves. At a splitting
`L = A ∗_C B` the groups `A`, `B` are hyperbolic by induction and undistorted in `G` (4.2), so `C`
is undistorted, hence quasiconvex, in `A` and `B` (4.1, GromovHyperbolicGroups §8.1), and almost
malnormal in `A` since it is in `L`; GromovHyperbolicGroups §11.5 (malnormal amalgams, Kapovich's
almost malnormal form) makes `L` hyperbolic. At `L = A ∗_C` with stable letter `t` and
`tCt⁻¹ ≤ A`, almost malnormality of `C` in `L` gives the conjugate separation of the pair
`(C, tCt⁻¹)` in `A` required by the HNN item of GromovHyperbolicGroups §11.5: `C ∩ a tCt⁻¹ a⁻¹`
is finite because `at ∉ C`, `C ∩ aCa⁻¹` is finite for `a ∉ C`, and
`tCt⁻¹ ∩ a tCt⁻¹ a⁻¹ = t(C ∩ t⁻¹at C t⁻¹a⁻¹t)t⁻¹` is finite for `a ∉ tCt⁻¹`. Wise (after
Definition 11.1) attributes the statement to Bestvina–Feighn without a proof; the derivation of
conjugate separation here is this roadmap's.

**Checks.**

- `ℤ² = ℤ ∗_ℤ`: quasiconvex in the sense of undistorted edge groups, terminal groups `1`, not
  hyperbolic; almost malnormality is what fails.
- `BS(1, 2)`: the edge group is almost malnormal in neither sense and distorted.

### 6.4 The class QVH

*Needs:* 2.1, 6.2, 6.3; GromovHyperbolicGroups §§5.5, 8.1.

Define `IsQVH` (Wise, Definition 11.5; Agol 2013, Definition 2.6; AGM Definition 10.1): the
smallest class of hyperbolic groups containing the trivial group, closed under hyperbolic
amalgams `A ∗_B C` and HNN extensions `A ∗_B` with `B` finitely generated and undistorted, and
under finite-index overgroups. The Lean form is relative to an ambient group `G`, with finite
graphs of groups in place of one-edge splittings; prove that `IsQVH G ⊤` is equivalent to Wise's
definition for `G` (by 2.4 and 4.1, and since every derivation stays among subgroups of `G`).
Prove:

- `IsQVH.of_surjective` (Agol 2013, Lemma 2.8): if `φ : G' → G` is onto with finite kernel and `G`
  is in QVH, so is `G'`. Route: Agol's induction over the defining operations; preimages of
  amalgams and HNN extensions under `φ` are amalgams and HNN extensions over the preimages, which
  are undistorted since `φ` is a quasi-isometry, and finite groups are finite-index overgroups of
  `1`;
- a hyperbolic group with a quasiconvex hierarchy terminating in groups in QVH is in QVH, by
  induction with 4.2 (vertex groups are undistorted, hence hyperbolic,
  GromovHyperbolicGroups §8.1);
- the fundamental group of a compact special cube complex with hyperbolic fundamental group is in
  QVH (6.2 and the previous item); so every hyperbolic virtually compact special group is in QVH.

The converse, that every group in QVH is virtually compact special (Wise, Theorem 13.3; AGM
Theorem 10.2), needs the malnormal special quotient theorem and is
CubulatedHyperbolicGroupsAreVirtuallySpecial's.

**Checks.**

- Finite groups are in QVH: `1` has finite index in them.
- `ℤ²` is not in QVH: the class consists of hyperbolic groups, although `ℤ²` has a quasiconvex
  hierarchy in the undistorted sense.

### 6.5 Virtual torsion-freeness

*Needs:* 2.1; ResidualFinitenessAndSubgroupSeparability §9.1; Tau Ceti
`TauCeti.GraphOfGroups.exists_vertexHom_eq_of_isOfFinOrder`.

Prove `Splitting.isVirtuallyTorsionFree` (AGM Lemma 10.6): a finite graph of groups with finite
edge groups and virtually torsion-free vertex groups has virtually torsion-free fundamental group.
Route (AGM): choose torsion-free `N_v ⊴˙ A_v`; they meet the finite edge groups trivially, so the
quotients `A_v ⧸ N_v` form a finite graph of finite groups and the vertex maps induce a surjection
`q` of fundamental groups; a torsion element is conjugate into a vertex group (Tau Ceti
`TauCeti.GraphOfGroups.exists_vertexHom_eq_of_isOfFinOrder`) and `A_v → A_v ⧸ N_v` has torsion-free
kernel, so `ker q` is torsion-free; the target is virtually free
(ResidualFinitenessAndSubgroupSeparability §9.1), and the preimage of a free finite-index subgroup
is torsion-free of finite index.

**Checks.**

- `ℤ/2 ∗ ℤ/3 = PSL(2, ℤ)`: finite vertex groups, trivial edge group, virtually free.
- Finiteness of edge groups is used: with infinite edge groups the quotient graph of groups need
  not have injective boundary maps after dividing by `N_v`.

### Examples

The square torus and the rose; finite groups in QVH; `PSL(2, ℤ)`.

### Dependencies

Layers 1, 2 and 4; PolyhedralAndCubicalComplexesDictionary Layers 7 to 9;
CATZeroSpacesPartII §§9.4, 13.3; CATZeroCubeComplexes §§5.3, 9.4; GromovHyperbolicGroups Layers 8
and 11;
ResidualFinitenessAndSubgroupSeparability §9.1.

## Layer 7: the Haglund–Wise combination theorem

Throughout, `X` is a compact NPC cube complex, "special" is
PolyhedralAndCubicalComplexesDictionary §9.3's, and covers are finite unless said otherwise.

### 7.1 Elevations, wall projections and embedding radii

*Needs:* 6.1; RightAngledArtinGroupsAndSpecialCubeComplexes §§5.1, 5.2;
CATZeroCubeComplexes §§1.3, 5.1, 5.4.

Define (Haglund–Wise 2012, Definitions 3.14, 3.17 and 4.4): the *wall projection*
`WProj_X(A → B)` of a subcomplex `A` onto a subcomplex `B`, the union of the vertices of `B` and
the cubes of `B` all of whose edges are parallel to edges of `A`, and *trivial* wall projection
(every closed loop in it is null-homotopic in `X`); *elevations* of a map `A → X` to a cover
`X̄ → X`, the components of the fibre product; the *`R`-thickening* `Y⁺ᴿ` of a local isometry
`Y → X`, the quotient by `π₁Y` of the combinatorial `R`-neighbourhood of `Ỹ` in `X̃`, and
*`R`-embeddings*; the injectivity radius and hyperplane embedding radius of `X`. Prove:

- (Lemma 3.16) the canonical retraction `C(A, B) → A` of
  RightAngledArtinGroupsAndSpecialCubeComplexes §5.2 maps the preimage of a subcomplex `D` of the
  special complex `B` into
  `WProj_B(D → A)`;
- (Remark 3.15) wall projections onto locally convex subcomplexes are locally convex;
- (Lemmas 4.5 and 4.8) intersections of `R`-embedded locally convex subcomplexes with connected
  intersection are `R`-embedded, the thickening of the intersection being a component of the
  intersection of thickenings (through the Helly property, CATZeroCubeComplexes §1.3), and
  elevations of `R`-embeddings are `R`-embeddings;
- (Lemma 4.9 and Corollary 4.10) for special `X` and a compact local isometry `Y → X`, every
  `R` has a finite cover beyond which all elevations of `Y` are `R`-embeddings (canonical
  completion of `Y⁺ᴿ → X`); hence virtually high injectivity and hyperplane embedding radius;
- (Lemmas 4.6, 4.7 and 4.11) loops of small radius are null-homotopic when the injectivity radius
  is large; a short local geodesic leaving a hyperplane carrier and returning bounds its
  embedding radius; unions of `R`-embedded locally convex subcomplexes meeting suitably are
  `R`-embedded.

**Checks.**

- Haglund–Wise 2012, Figure 5: an interval `A` of length 3 can have wall projection all of a
  circle `B`; trivial wall projection is a real condition.

### 7.2 Quasiconvex amalgams of subcomplexes

*Needs:* 7.1; CATZeroCubeComplexes §5.4; GromovHyperbolicGroups §§3.2, 3.4.

For `X̃` δ-hyperbolic, prove (Haglund–Wise 2012, Lemmas 4.12–4.14 and Corollary 4.15): there are
constants such that for locally convex `A`, `B` with a component `C` of `A ∩ B`, if `A` and `B` have
large embedding radius then the map `A ∪_C B → X` is π₁-injective and factors through a compact
local isometry `T → X` with `A ∪_C B → T` a π₁-isomorphism and every point of `T` within bounded
distance of `A ∪_C B`; for special `X`, `T` embeds in a finite cover as a wall-injective locally
convex subcomplex that is the union of thickenings of `A` and `B` with connected intersection.
Route: a line or tree of convex subcomplexes with far-apart consecutive intersections maps
bilipschitz to `X̃` (local-to-global for quasi-geodesics, GromovHyperbolicGroups §3.4), so the
union is quasiconvex, and its convex hull lies in a bounded neighbourhood
(CATZeroCubeComplexes §5.4); then canonical completion (7.1).

**Checks.**

- Without hyperbolicity the lemma fails: in the square torus, two parallel closed geodesics far
  apart, joined at a point by a transverse arc, have union carrying `ℤ ∗ ℤ`, which does not
  inject into `ℤ²`.

### 7.3 Virtually connected intersection

*Needs:* 7.1, 7.2.

Prove (Haglund–Wise 2012, Theorem 4.25 and Corollary 4.26): for a compact special `X` with `X̃`
δ-hyperbolic and compact local isometries `B₀, …, Bₙ → X` through which an injective `A → X`
factors, there is a finite cover with an elevation of `A` at which the elevations of the `Bⱼ` are
injective and every subcollection of them has connected intersection. Route: Haglund–Wise's
induction through synchronized pairs (their Definition 4.21, Lemmas 4.20, 4.23 and 4.24),
separating a subcomplex from the components of an intersection that miss it by canonical
completion.

**Checks.**

- In a cover of a rose with two petals, two elevations of the `a`-circle and the `b`-circle can
  meet in two points; passing to a further cover separates the components.

### 7.4 Trivial wall projections

*Needs:* 7.1, 7.3.

Prove (Haglund–Wise 2012, Lemma 5.5, Theorem 5.3 and Corollary 5.8): let `X` be compact virtually
special with `π₁X` hyperbolic, and `A → X` a compact local isometry with `π₁A` malnormal in
`π₁X`. Then there is a finite cover `A₀ → A` such that every further finite cover `Ā → A₀`
completes to a finite special cover `X̄ → X` in which all elevations of `A` are injective, `Ā` is
wall-injective, and every other elevation of `A` has trivial wall projection onto `Ā`; and the
same with a second compact local isometry `B → X`, `π₁B` malnormal, whose conjugates meet `π₁A`
trivially, whose elevations then also have trivial wall projection onto `Ā`. Route: narrow wall
projections are trivial in a suitable cover (Lemma 5.5); malnormality and hyperbolicity bound the
overlap of distinct elevations (their Lemma 5.7); the auxiliary pair of their Corollary 5.8 adds a
1-cube joining base points.

**Checks.**

- Haglund–Wise 2012, Example 5.4: for the presentation complex of `⟨a, b, c | a⁻¹b⁻¹ac⟩` and `A`
  the `a`-circle, no single finite cover has trivial wall projections in every further cover;
  the theorem's order of quantifiers (first `A₀`, then any `Ā`) is necessary.

### 7.5 Matching covers of the two sides of a hyperplane

*Needs:* 6.1, 7.4.

Prove (Haglund–Wise 2012, Theorem 6.1): let `Q` be compact connected NPC with `π₁Q` hyperbolic,
`P` an embedded nonseparating two-sided hyperplane with `π₁P` malnormal in `π₁Q`, and
`X = Q − N°(P)` virtually special, with sides `A, B` of `P` in `X`. Then every finite cover `X̂` of
`X` is dominated by a finite regular cover `X̆ → X` inducing the same cover on `A` and on `B`
(isomorphic through the identification `A ≅ P ≅ B`). Route: covers with trivial wall projection
onto elevations of `A` and of `B` (7.4); then Haglund–Wise's Steps 2 to 4, which build the common
cover by canonical completion and retraction relative to the two sides.

**Checks.**

- If `P` is a tree (so `π₁P = 1` is malnormal), every cover of `X` restricts to trivial covers of
  the sides, and any finite regular cover dominating `X̂` will do: the content of the theorem is in
  the sides with nontrivial fundamental group.
- The quantifier order matters: the cover `X̆` depends on `X̂`, and is required to dominate it, so
  that the theorem produces covers of `Q` dominating any given cover of `X`.

### 7.6 Separability of quasiconvex subgroups

*Needs:* 7.5; RightAngledArtinGroupsAndSpecialCubeComplexes §§6.2, 7.5;
CATZeroCubeComplexes §9.4.

Prove (Haglund–Wise 2012, Theorem 7.1, Lemma 7.3 and Corollary 7.4): in the situation of 7.5,
if moreover `π₁X` has separable double cosets of quasiconvex subgroups, then every quasiconvex
subgroup of `π₁Q` is separable; and, for `Q` compact connected NPC with `π₁Q` hyperbolic, `P` an
embedded two-sided hyperplane (separating or not) with `π₁P` malnormal and every component of
`Q − N°(P)` virtually special, every quasiconvex subgroup of `π₁Q` is separable. Route: the
cocompact convex core property (CATZeroCubeComplexes §9.4); the double coset hypothesis holds for
virtually compact special hyperbolic `π₁X` (Minasyan,
RightAngledArtinGroupsAndSpecialCubeComplexes §7.5); for separating `P`, add a 1-cube joining the
components, which is a local isometry
`Q → Q'` with `P` nonseparating in `Q'`.

**Checks.**

- A separating `P`: a closed genus-2 surface with a square structure in which a separating simple
  closed curve is a hyperplane; its fundamental group, generated by a commutator, is maximal
  cyclic and so malnormal, and the two pieces are punctured tori with free fundamental groups.

### 7.7 The combination theorem

*Needs:* 6.1, 7.6; RightAngledArtinGroupsAndSpecialCubeComplexes §7.2.

Prove (Haglund–Wise 2012, Theorem 8.2): let `Q` be compact connected NPC with `π₁Q` hyperbolic,
`P` an embedded two-sided hyperplane with `π₁P` malnormal in `π₁Q`, and every component of
`Q − N°(P)` virtually special. Then `Q` is virtually special. Route: 7.6 makes every quasiconvex
subgroup separable, and the Haglund–Wise criterion
(RightAngledArtinGroupsAndSpecialCubeComplexes §7.2; Haglund–Wise 2012, Proposition 8.1) concludes.
Deduce:

- (Haglund–Wise 2012, Theorem 1.2) for compact virtually special `A`, `B` with hyperbolic
  fundamental groups, a compact `M` with local isometries `M → A`, `M → B`, and `π₁M` malnormal
  in `π₁(A ∪_M B)`, the complex `A ∪_M B` of 6.1 is virtually special;
- (Haglund–Wise 2012, Theorem 8.3, and Remark 8.4) if every hyperplane of a compact NPC `C` with
  `π₁C` hyperbolic is two-sided and embedded with malnormal fundamental group, then `C` is
  virtually special; more generally, a compact NPC complex with hyperbolic fundamental group and
  a malnormal hyperplane hierarchy (a sequence of cuts along embedded two-sided hyperplanes of
  the pieces, each with fundamental group malnormal in the fundamental group of its piece, ending
  in points) is virtually special. Route: induct on the number of cuts with Theorem 8.2, the base
  being a point. The pieces are locally convex, and for an embedded locally convex piece `Y` and
  a hyperplane `D` of `Q` meeting it in a connected hyperplane of `Y`, malnormality of `π₁D` in
  `π₁Q` restricts to `π₁(D ∩ Y) = π₁D ∩ π₁Y` in `π₁Y`. Haglund–Wise's proof of Theorem 8.3 is one
  sentence; this restriction step is this roadmap's.

Haglund–Wise's statement of Theorem 8.3 in the preprint omits its conclusion; it is "C is
virtually special", as Remark 8.4 and the proof show.

**Checks.**

- The genus-2 surface of 7.6, Checks: cutting along the separating hyperplane leaves two punctured
  tori with free, hence virtually special, fundamental groups, and the theorem recovers the
  virtual specialness of the surface.
- The hypothesis is malnormality in `π₁Q`, not in the pieces: in the hierarchy form, each cut
  needs malnormality only in the piece being cut.

### 7.8 Torsion

*Needs:* 7.7; ResidualFinitenessAndSubgroupSeparability §9.1; CATZeroCubeComplexes §7.1.

Prove (Haglund–Wise 2012, Theorem 8.5): let `G` act properly and cocompactly on a CAT(0) cube
complex `Q̃`, `P̃` a hyperplane with stabilizer `H`, and suppose: `G` is hyperbolic; `H` is almost
malnormal in `G`; `gP̃ ∩ P̃ = ∅` unless `g ∈ H`; `H \ P̃` embeds in `H \ N(P̃)` as a two-sided
hyperplane; and for each component `X̃` of `Q̃ − G N°(P̃)` the stabilizer of `X̃` has a torsion-free
finite-index subgroup `J` with `J \ X̃` special. Then `G` has a torsion-free finite-index `G₀` with
`G₀ \ Q̃` special. Route (Haglund–Wise): reduce to a transitive action on the components; match the
two sides as in 7.5 by a finite-index normal subgroup of the stabilizer of a component; the
resulting finite quotient of the graph of groups of the splitting of `G` along `H` is a finite
graph of finite groups, virtually free (ResidualFinitenessAndSubgroupSeparability §9.1), with all
torsion of `G` surviving; the preimage `G*` of a torsion-free finite-index subgroup is torsion-free
and `G* \ Q̃` has finitely many embedded two-sided hyperplanes over `P̃` with malnormal
fundamental groups, cut successively by 7.7.

**Checks.**

- For torsion-free `G` the hypotheses reduce to those of 7.7 for `Q = G \ Q̃` and `P = H \ P̃`
  (Haglund–Wise's remark before the theorem).
- `G = D_∞ = ℤ/2 ∗ ℤ/2` acting on the line `ℝ` with vertices `ℤ`, the free factors acting as the
  reflections in `0` and `1`, and `P̃` the midpoint of `[0, 1]`: `H = 1`, the translates of `P̃` are
  disjoint, the components of `ℝ − G N°(P̃)` are the vertices with stabilizers of order 2 and
  `J = 1`. The conclusion holds with `G₀` the translation subgroup `2ℤ`, whose quotient is a
  circle of two edges; torsion of `G` is what the theorem is for.

### 7.9 Virtual specialness from separable hyperplane subgroups

*Needs:* 4.3, 7.7; RightAngledArtinGroupsAndSpecialCubeComplexes §4.2.

Prove (Haglund–Wise 2012, Theorem 9.2): a compact NPC cube complex `C` with hyperbolic
fundamental group is virtually special if and only if the fundamental group of every immersed
hyperplane is separable in `π₁C`. Route: "only if" is
RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 (hyperplane subgroups are quasiconvex,
CATZeroCubeComplexes §9.4); for "if", 4.3 gives finite covers in which each hyperplane subgroup is
almost malnormal, and a torsion-free cover makes it malnormal; separability embeds the hyperplane
carriers in a further finite cover; a further cover makes the hyperplanes two-sided
(RightAngledArtinGroupsAndSpecialCubeComplexes §4.2); then 7.7 (Theorem 8.3).

**Checks.**

- For the square torus every hyperplane subgroup `ℤ` is separable and the torus is special; the
  theorem's hyperbolicity hypothesis excludes it, but the conclusion holds anyway.

### Examples

The square torus as a non-hyperbolic test case throughout; Haglund–Wise's Example 5.4; doubles of
special complexes along malnormal locally convex subcomplexes (Theorem 1.2).

### Dependencies

Layer 6; RightAngledArtinGroupsAndSpecialCubeComplexes Layers 4 to 7; CATZeroCubeComplexes Layers
1, 5 and 9; GromovHyperbolicGroups Layer 3; ResidualFinitenessAndSubgroupSeparability §9.1.

## Layer 8: the Hsu–Wise cubulation

Throughout, `G` is hyperbolic, and the walls and wallspaces are those of
CATZeroCubeComplexes §6.1 in Hsu–Wise's topological form (their Definition 3.1).

### 8.1 Sparse and cocompact cubulation of wallspaces

*Needs:* CATZeroCubeComplexes §§6.2, 7.1, 8.2, 9.1, 9.4.

Prove (Hsu–Wise 2015, Propositions 3.4 to 3.6 in the hyperbolic case): if `G` acts properly and
cocompactly on a wallspace whose walls have quasiconvex stabilizers acting cocompactly on them,
the action on the dual cube complex is cocompact (CATZeroCubeComplexes §9.1); a quasiconvex
subgroup of a group acting properly and cocompactly on a CAT(0) cube complex acts cocompactly on a
convex subcomplex (CATZeroCubeComplexes §9.4).

**Checks.**

- `ℤ` acting on `ℝ` with the walls `{n + 1/2}`: the dual cube complex is the line.

### 8.2 Turns and collared wallspaces

*Needs:* 8.1; CATZeroCubeComplexes §§5.1, 5.3; RightAngledArtinGroupsAndSpecialCubeComplexes §5.2.

Define (Hsu–Wise 2015, Definitions 4.1, 4.2, 4.4 and 4.6): for a connected cover `C̄ → C` and a
two-sided subspace `B ⊂ C̄` with product neighbourhood, the *turn* `V → C × [−1, 1]`, obtained from
`C̄` cut along `B` by attaching the two copies `B^±` of `B` times `[−1, 0]`; the *normal cover*
`D^±` of an immersed hyperplane; the *radius* of a turn, the least length of a path in `V` from
`B^± × {0}` to itself not homotopic into it; and the *collared wallspace* `A⁺`, a convex subspace
`A` of a CAT(0) cube complex with mapping-cylinder collars `Cᵢ × [−1, 1]` along convex subcomplexes
`Cᵢ ⊆ A`, whose walls are the hyperplanes of `A` continued through the collars by turns. Prove
(their Lemma 4.5): for an immersed two-sided hyperplane `B → C` of a compact NPC cube complex with
`π₁B` separable in `π₁C`, and every `r`, there is a finite cover of `C` in which the carrier of
`B` embeds and whose turn has no local geodesic of length at most `r` with ends on `B^± × {0}`
that is not homotopic into it. Route: finitely many double cosets `π₁B g π₁B` with `gB̃` within
`r` of `B̃`, avoided by a finite-index subgroup containing `π₁B` (separability).

**Checks.**

- When `B` separates `C̄`, the turn is disconnected and there are two orbits of turns (Hsu–Wise
  2015, after Definition 4.1).
- With no collars, `A⁺ = A` with the walls of its hyperplanes.

### 8.3 Recubulation

*Needs:* 8.2; GromovHyperbolicGroups §§2.3, 3.2.

Prove (Hsu–Wise 2015, Theorems 5.4, 5.6, 5.7, 5.13 and 5.14, with Lemmas 5.1 to 5.3 and 5.9 to
5.12, in the hyperbolic case): if all turns have radius larger than a constant depending on the
action, the new walls of a collared wallspace are quasi-isometrically embedded, embedded, do not
backtrack into collars, separate points linearly in their distance, and the dual cube complex of
the new walls is `G`-cocompact and has the collars as convex subcomplexes. Route: their divergence
lemma (Hsu–Wise 2015, Theorem 2.3, specialized to hyperbolic spaces, where it is thin triangles
and the Morse lemma) and the local-to-global argument of their Section 5.

**Checks.**

- With a single collar and no turns the construction returns the original walls.

### 8.4 Trees of wallspaces

*Needs:* 8.1, 8.3; CATZeroCubeComplexes §§6.1, 6.2, 8.2, 9.3; GromovHyperbolicGroups §7.2.

Define (Hsu–Wise 2015, Definitions 6.1, 6.3, 6.5 and 6.6): the insertion of a wallspace into
another along a subspace, a tree of wallspaces over a `G`-tree, its walls (equivalence classes of
walls of vertex spaces matched across edge spaces), and walls *cutting* an automorphism. Prove
(their Lemmas 6.4, 6.7, 6.9 and 6.13, Proposition 6.11 and Theorem 6.12, hyperbolic case): if `G`
acts cocompactly by isometries on a tree of wallspaces that is a length space, each vertex
stabilizer acts properly on the cube complex dual to its vertex space, the edge groups are
quasiconvex and almost malnormal in `G`, and the walls of the vertex spaces have quasiconvex
stabilizers, then the induced wallspace has every element of infinite order cut by a wall and
quasiconvex wall stabilizers (the criterion of Bigdely–Wise, Hsu–Wise 2015, Proposition 6.11), so
`G` acts properly (their Lemma 6.7, torsion subgroups of hyperbolic groups being finite,
GromovHyperbolicGroups §7.2) and cocompactly (8.1) on the dual cube complex.

**Checks.**

- A tree of points over the Bass–Serre tree, each edge carrying one wall: the dual cube complex
  is the tree itself.

### 8.5 The extension property

*Needs:* 8.4; RightAngledArtinGroupsAndSpecialCubeComplexes §§5.2, 6.2;
ResidualFinitenessAndSubgroupSeparability §1.2.

Define (Hsu–Wise 2015, Definition 7.1): for `A ≤ H ≤ G`, an *`A`-wall* in `H` (an `A`-cocompact
subgraph of the Cayley graph of `H` with two `A`-invariant sides), its *extension* to a `B`-wall
of `G` with `A = H ∩ B`, and the *extension property for quasiconvex walls* relative to a
quasiconvex `H`. Prove:

- (Hsu–Wise 2015, Proposition 7.2 and the paragraph before it) a hyperbolic group with a
  finite-index subgroup that is the fundamental group of a compact special cube complex has the
  extension property relative to each quasiconvex subgroup. Route (their sketch): represent `H`
  by a local isometry `Y → X`, an `A`-wall by a locally convex `Z → Y` lifting to an embedding in
  a cover `Ŷ`; take `B` the fundamental group of the preimage of `Z` under the canonical
  retraction `C(Ŷ → X) → Ŷ` (RightAngledArtinGroupsAndSpecialCubeComplexes §5.2);
- for `G_v` hyperbolic and virtually compact special, `G_e ≤ G_v` quasiconvex and `H ≤ G_v`
  quasiconvex, `G_e ∩ H` is separable in `G_e`: `G_e` and `H` are separable in `G_v`
  (RightAngledArtinGroupsAndSpecialCubeComplexes §6.2), their intersection is separable, and the
  inclusion `G_e → G_v` pulls separable subgroups back to separable subgroups
  (ResidualFinitenessAndSubgroupSeparability §1.2).

**Checks.**

- When `G` acts properly on a CAT(0) cube complex, each infinite cyclic subgroup has the
  extension property (Hsu–Wise 2015, Section 7): extend a hyperplane of its axis.

### 8.6 The Hsu–Wise theorem

*Needs:* 2.1, 4.2, 8.1, 8.4, 8.5; CATZeroCubeComplexes §§7.1, 10.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §4.4.

Prove `Splitting.exists_cubeComplex` (Hsu–Wise 2015, Main Theorem 8.1 with Remarks 8.3 and 8.4,
hyperbolic case): let `G` be hyperbolic and split as a finite graph of groups whose edge groups
are quasiconvex and almost malnormal in `G`, whose edge groups at each vertex form an almost
malnormal collection in the vertex group (distinct darts with a common terminal vertex have
stabilizers with finite intersection), and whose vertex groups are virtually compact special.
Then `G` acts properly and cocompactly on a CAT(0) cube complex, with a `G`-equivariant map to the
Bass–Serre tree and, for each dart, a hyperplane `D` whose stabilizer is the edge group, which
preserves the halfspaces of `D`, with `gD ∩ D = ∅` for `g` outside it. Route: the vertex groups
are undistorted (4.2), hence hyperbolic, and act properly and cocompactly on CAT(0) cube complexes
(below); the extension and separability hypotheses of Main Theorem 8.1 hold by 8.5; the proof of
Main Theorem 8.1 builds a tree of wallspaces (8.4) with collars recubulated by 8.3, and Remark 8.3
gives cocompactness for hyperbolic `G` with cocompact vertex actions.

The vertex actions: a group `L` with a finite-index subgroup `L₀` acting properly and cocompactly
on a CAT(0) cube complex `Y` acts properly and cocompactly on the product of `[L : L₀]` copies of
`Y` (CATZeroCubeComplexes §10.2), through the induced action on the `L₀`-equivariant maps `L → Y`.
This route is this roadmap's; Hsu–Wise take the vertex actions as hypotheses. A virtually compact
special group has such an `L₀`, the fundamental group of a compact special complex, acting on its
universal cover.

**Checks.**

- Two vertices `F₂` and `F₂` and edge group `⟨a⟩` malnormal in both: the double of `F₂` along
  `⟨a⟩`, free of rank 3 (GromovHyperbolicGroups §11.6, Checks), cubulated by a tree.
- The collection hypothesis is not implied by almost malnormality of each edge group in `G`: in
  `A ∗_C B ∗_C D` with `C` malnormal in `A`, `B`, `D`, `C` is malnormal in `G`, while the two darts
  at `B` have the same stabilizer `C`; collapsing one edge (2.4) gives a one-edge splitting that
  satisfies it.
- `BS(1, 2)` and `ℤ²` are excluded by hyperbolicity and almost malnormality (Hsu–Wise 2015,
  Example 8.7 discusses Baumslag–Solitar groups).

### Examples

Free groups doubled along malnormal cyclic subgroups; surface groups split along a separating
curve.

### Dependencies

Layers 2 and 4; CATZeroCubeComplexes Layers 5 to 10;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.4, 5.2, 6.2; GromovHyperbolicGroups Layers 2 and
3;
ResidualFinitenessAndSubgroupSeparability §1.2.

## Layer 9: malnormal special combination and the MQH theorem

### 9.1 Malnormal special combination

*Needs:* 2.4, 4.2, 6.1, 7.8, 8.6; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.4, 7.4;
CATZeroCubeComplexes §9.4.

Prove `Splitting.isVirtuallyConvexInRAAG` (Wise, Theorem 11.3, for finite graphs of groups): a
hyperbolic group splitting as a finite graph of groups with quasiconvex edge groups almost
malnormal in `G` and virtually compact special vertex groups is virtually compact special; and
its malnormal case `Splitting.isVirtuallyConvexInRAAG_of_isTISubgroup` (AGM Theorem 6.2). Route
(AGM, proof of Theorem 6.2, adapted to almost malnormality and torsion):

- *one edge suffices*: collapse all but one edge orbit (2.4); the new vertex groups are undistorted
  (4.2), hence hyperbolic, split over fewer edge orbits with edge groups almost malnormal in `G`,
  hence in them, and are virtually compact special by induction on the number of edge orbits;
- *one edge*: a one-edge splitting satisfies the collection hypothesis of 8.6 (for `A ∗_C`, the
  collection `{C, t⁻¹Ct}` at `A` is almost malnormal because `C` is almost malnormal in `G`), so
  `G` acts properly and cocompactly on a CAT(0) cube complex `Q̃` with a hyperplane `P̃` whose
  stabilizer is `C`, with `gP̃ ∩ P̃ = ∅` for `g ∉ C` and `C` preserving the sides of `P̃`;
- the components of `Q̃ − G N°(P̃)` are the convex subcomplexes over the vertices of the Bass–Serre
  tree, stabilized by conjugates of the vertex groups, which act on them properly and cocompactly
  and are virtually compact special; so they have torsion-free finite-index subgroups with special
  quotients (RightAngledArtinGroupsAndSpecialCubeComplexes §7.4, AGM Remark 2.2);
- Haglund–Wise's torsion form 7.8 concludes, and
  RightAngledArtinGroupsAndSpecialCubeComplexes §4.4 converts the special quotient to
  `IsVirtuallyConvexInRAAG`.

AGM instead build the cube complex from convex cores of the vertex and edge groups glued as in 6.1
(AGM, proof of Theorem 6.2, Cases 1 and 2, citing Haglund's Theorem 2.28 for the cores,
CATZeroCubeComplexes §9.4 here); both routes need 8.6 for the cubulation. AGM Remark 6.4 records
that only malnormality of each edge group in the group it splits is used; the identification of
the complementary components above with the vertex pieces is this roadmap's.

**Checks.**

- `F₂ ∗_{⟨a⟩} F₂` with `⟨a⟩` malnormal: free, virtually compact special.
- `ℤ/2 × F₂` split as `ℤ/2 × (⟨a⟩ ∗ ⟨b⟩) = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)`: the edge group `ℤ/2` is
  finite, so almost malnormal but not malnormal; the theorem applies with torsion.

### 9.2 The malnormal quasiconvex hierarchy theorem

*Needs:* 4.1, 4.2, 6.3, 9.1.

Prove `Hierarchy.isVirtuallyConvexInRAAG` (Wise, Theorem 11.2): a hyperbolic group with a
quasiconvex locally almost malnormal hierarchy whose terminal groups are virtually compact special
is virtually compact special. Route: induction from the leaves; every group `L` at every level is
undistorted in `G` (4.2), hence hyperbolic, and its edge groups are undistorted in `L` (4.1) and
almost malnormal in `L`, so 9.1 applies to `L`. Deduce
`Hierarchy.isVirtuallyConvexInRAAG_of_isMalnormal` (AGM Theorem 6.1), the form with every edge
group malnormal in `G` (4.1).

**Checks.**

- The leaf hierarchy: the theorem says that a virtually compact special hyperbolic group is
  virtually compact special.
- The surface group hierarchy (4.1, Checks): closed hyperbolic surface groups are virtually
  compact special.
- `ℤ²` with its hierarchy is excluded twice: it is not hyperbolic and the hierarchy is not almost
  malnormal.

### 9.3 Groups with a malnormal quasiconvex hierarchy

*Needs:* 6.3, 6.4, 9.2; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4.

Wise's class MQH (Wise, Definition 11.1) is the smallest class containing the finite groups and
closed under amalgams `A ∗_B C` and HNN extensions `A ∗_B` with `B` quasiconvex and almost malnormal
in the result. Prove that a group is in MQH exactly when it has a quasiconvex locally almost
malnormal hierarchy terminating in finite groups (2.4, 4.1), and
`Hierarchy.isHyperbolicGroup_and_isVirtuallyConvexInRAAG`: such a group is hyperbolic (6.3) and
virtually compact special (9.2). Consequently
(RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4) groups in MQH are linear over `ℤ`,
virtually torsion-free, have all quasiconvex
subgroups separable, and are large unless virtually cyclic; and they are in QVH (6.4).

**Checks.**

- `PSL(2, ℤ) = ℤ/2 ∗ ℤ/3` is in MQH (trivial edge group), hyperbolic and virtually free.
- Free products of finitely many finite groups are in MQH.

### Examples

Closed hyperbolic surface groups; `F₂ ∗_{⟨a⟩} F₂`; free products of finite groups; `ℤ/2 × F₂`.

### Dependencies

Layers 2, 4, 6, 7 and 8; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.4, 4.6, 6.2, 6.4, 7.4.

## Layer 10: examples and applications

### 10.1 Malnormal amalgams of free groups

*Needs:* 8.6, 9.1; GromovHyperbolicGroups §§8.1, 11.5, 11.6;
ResidualFinitenessAndSubgroupSeparability §§7.2, 9.4.

Prove (Hsu–Wise 2015, Corollary B): an amalgam `F₁ ∗_M F₂` of finitely generated free groups along
a finitely generated subgroup `M` malnormal in both factors acts properly and cocompactly on a
CAT(0) cube complex and is virtually compact special. Route: finitely generated subgroups of free
groups are quasiconvex; `M` malnormal in each factor is malnormal in `G`, which is hyperbolic
(GromovHyperbolicGroups §11.5); `M` is quasiconvex in `G` (GromovHyperbolicGroups §11.6); free
groups are virtually compact special; 8.6 and 9.1. Prove the HNN analogue `F ∗_M` with `M`
and its image conjugately separated, and Hsu–Wise 2015, Corollary C: a hyperbolic amalgam or HNN
extension of groups acting properly and cocompactly on CAT(0) cube complexes along a malnormal
infinite cyclic subgroup acts properly and cocompactly on a CAT(0) cube complex, by Main Theorem
8.1 directly (8.4, 8.5 with the cyclic extension property of 8.5's Checks).

**Checks.**

- `⟨a, b⟩ ∗_{⟨w⟩} ⟨c, d⟩` with `w` not a proper power is the double-type amalgam; for
  `w = [a, b]` and the second factor `⟨c, d⟩` with `w ↦ [c, d]` it is the genus 2 surface group.
- With `M = ⟨a²⟩`, not malnormal in `⟨a, b⟩`, the corollary does not apply (and
  ResidualFinitenessAndSubgroupSeparability §9.4 treats such cyclic amalgams separately).

### 10.2 Lattices with many totally geodesic hyperplanes

*Needs:* 7.9; CATZeroCubeComplexes §§8.2, 9.1, 9.2;
ResidualFinitenessAndSubgroupSeparability §§1.2, 3.2.

Prove (Haglund–Wise 2012, Theorem 10.1 with Proposition 10.2 and Lemma 10.3): let `G` be a
uniform lattice in `Isom(ℍⁿ)` and `H₁, …, Hₖ` totally geodesic copies of `ℍⁿ⁻¹` with cocompact
stabilizers, such that every geodesic segment of length `D` meets some `gHᵢ`. Then `G` acts
properly and cocompactly on a CAT(0) cube complex whose hyperplane stabilizers are those of the
`gHᵢ`, and has a finite-index subgroup acting with special quotient. Route: the walls of the
`gHᵢ` are geometric walls (CATZeroCubeComplexes §9.2), cocompactness is
CATZeroCubeComplexes §9.1, and properness holds because every element of infinite order has an axis
crossing some
`gHᵢ` transversally, which then cuts it (CATZeroCubeComplexes §8.2); the stabilizer of `Hᵢ` is
the centralizer in `G` of the reflection `r` in `Hᵢ`, separable in the finitely generated linear,
hence residually finite (ResidualFinitenessAndSubgroupSeparability §3.2), group `⟨G, r⟩`; pass to a
torsion-free finite-index subgroup (Selberg) and apply 7.9.

**Checks.**

- Right-angled reflection groups in `ℍ²` and `ℍ³` (the right-angled pentagon group, the
  right-angled dodecahedron group) satisfy the hypotheses with the reflection walls.
- The hypothesis on `D` matters: a single hyperplane orbit with stabilizer cocompact but no
  transverse crossings of some closed geodesic gives an action that is not proper.

### Examples

Amalgams of free groups along malnormal subgroups; genus 2 surface groups as amalgams;
right-angled reflection groups.

### Dependencies

Layers 7 to 9; GromovHyperbolicGroups Layer 11; CATZeroCubeComplexes Layers 8 and 9;
ResidualFinitenessAndSubgroupSeparability Layers 1, 3, 7 and 9.

## Downstream consumers

- CubulatedHyperbolicGroupsAreVirtuallySpecial uses the hierarchy language of Layers 1 and 2
  (AGM §3, including hierarchies of spaces for the virtual hierarchy theorem), induced
  hierarchies (3.2), quasiconvexity and malnormality of hierarchies (4.1, 4.2), virtual
  malnormality (4.3, 4.4: AGM Proposition 3.27, Corollary 3.29 and Theorem 3.30), fully
  `P`-elliptic hierarchies (Layer 5: AGM Definition 3.31, Lemma 3.32 and Theorem 3.33), the class
  QVH with Agol's Lemma 2.8 and AGM Lemma 10.6 (6.4, 6.5), the malnormal special combination
  theorem and the malnormal quasiconvex hierarchy theorem in AGM's forms (9.1, 9.2: AGM Theorems
  6.1 and 6.2), and the Haglund–Wise combination theorem with torsion (7.8).
- VirtualFibering and VirtualPropertiesOfThreeManifoldGroups use the virtual compact specialness
  of hyperbolic groups with malnormal quasiconvex hierarchies (9.2, 9.3), and the hyperplane
  hierarchy of special cube complexes (6.2).
- SurfaceSubgroupsOfHyperbolicThreeManifolds uses Layer 1 and 2.3 for hierarchies of surfaces and
  the language of quasiconvex hierarchies.

## Scope and ownership

This roadmap owns: graph of spaces structures, hierarchies of spaces and the passage between
hierarchies of spaces and of groups (Layer 1); splittings and hierarchies of groups, their levels,
terminal groups and refinement to one-edge splittings (Layer 2); induced hierarchies (Layer 3);
quasiconvex, malnormal and locally almost malnormal hierarchies, the finite generation of vertex
groups, Haglund–Wise's Lemma 9.1 and AGM Proposition 3.27, Corollary 3.29 and Theorem 3.30
(Layer 4); fully `P`-elliptic hierarchies and AGM Lemma 3.32 and Theorem 3.33 (Layer 5); cutting
and gluing NPC cube complexes along hyperplanes, the hyperplane hierarchy of a special cube
complex, hyperbolicity of quasiconvex almost malnormal hierarchies, the class QVH, Agol's Lemma
2.8 and AGM Lemma 10.6 (Layer 6); the Haglund–Wise combination theorem of 2012, with wall
projections, elevations, virtually connected intersections and Theorem 9.2 (Layer 7); the Hsu–Wise
cubulation (Layer 8); the malnormal special combination theorem and Wise's malnormal quasiconvex
hierarchy theorem and class MQH (Layer 9); amalgams of free groups along malnormal subgroups and
hyperbolic lattices with many totally geodesic hyperplanes (Layer 10).

Stated elsewhere and used here, not restated:

- graphs of spaces, total spaces, the van Kampen theorem, π₁-injectivity, asphericity, classifying
  realizations and splitting along bicollared subspaces: GraphsOfSpaces;
- Haken hierarchies: GeometricTopology §§8.3 and 8.3.1, cited as examples;
- graphs of groups, Bass–Serre trees and the structure theorem, induced splittings, collapses:
  FreeGroupsAndLimitGroups Layer 4 and Tau Ceti;
- hyperbolic groups, quasiconvexity, height and width, the double coset bound, the
  Bestvina–Feighn combination theorem, malnormal amalgams and quasiconvexity of vertex groups:
  GromovHyperbolicGroups and CoarseGeometryOfGroupsDictionary;
- relatively hyperbolic pairs and Hruska–Wise's Theorem 9.3 in its relative form:
  RelativelyHyperbolicGroupsAndDehnFilling (§§2.1, 5.2, 7.3);
- cube complexes, hyperplanes, special cube complexes and special groups:
  PolyhedralAndCubicalComplexesDictionary; CAT(0) cube complexes, wallspaces, Sageev's
  construction, the Bergeron–Wise criterion and convex cores: CATZeroCubeComplexes; metric gluing
  of NPC spaces and the metric form of cubical nonpositive curvature: CATZeroSpacesPartII;
- canonical completion and retraction, separability of quasiconvex subgroups of hyperbolic
  virtually compact special groups, Minasyan's double cosets, the Haglund–Wise criterion
  (virtually special iff quasiconvex subgroups separable) and AGM Remark 2.2:
  RightAngledArtinGroupsAndSpecialCubeComplexes;
- separability, retracts and virtual freeness of finite graphs of finite groups:
  ResidualFinitenessAndSubgroupSeparability.

Left to other roadmaps:

- the malnormal special quotient theorem, Wise's quasiconvex hierarchy theorem (QVH equals
  virtually compact special for hyperbolic groups, AGM Theorem 10.2), AGM Proposition 10.7, the
  virtual hierarchy theorem and Agol's theorem that hyperbolic cubulated groups are virtually
  special: CubulatedHyperbolicGroupsAreVirtuallySpecial;
- virtual fibering and the virtual Haken theorem: VirtualFibering and
  VirtualPropertiesOfThreeManifoldGroups.

Not treated here: the relatively hyperbolic Hsu–Wise theorem (Main Theorem 8.1 with virtually
abelian parabolics and cosparse actions, Theorem 8.5), Haglund–Wise's arithmetic lattices of
simple type (Theorems 1.6 and 10.4), Wise's special combination for groups hyperbolic relative to
abelian subgroups and his treatment of one-relator groups with torsion, which need the quasiconvex
hierarchy theorem.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Group/Subgroup/*`, `Mathlib/GroupTheory/Index.lean`: `Subgroup.FiniteIndex`,
  `Subgroup.Normal`, `Subgroup.subgroupOf`, `Subgroup.relIndex`, `Subgroup.map`; Layers 2 to 6
  and the Lean statements.
- `Mathlib/GroupTheory/GroupAction/Basic.lean`: `MulAction.stabilizer`; 2.1.
- `Mathlib/Algebra/Group/End.lean` (`MulAut.conj`); conjugate subgroups in 2.2, 3.2, 4.4.
- `Mathlib/Algebra/Group/Monoid.lean` (`IsMulTorsionFree`); 4.3, 6.5.
- `Mathlib/Geometry/Group/WordMetric.lean`: `Group.Generators`, `Group.Generators.wordLength`,
  `Group.Generators.normedGroup`; through the copied `IsUndistorted` and `IsHyperbolicGroup`.
- `Mathlib/GroupTheory/Finiteness.lean` (`Group.FG`); 4.1.
- `Mathlib/GroupTheory/PresentedGroup.lean`, `Mathlib/Combinatorics/SimpleGraph/Cayley.lean`:
  `PresentedGroup`, `SimpleGraph.mulCayley`; through the copied `IsVirtuallyConvexInRAAG`.
- `Mathlib/Topology/Homotopy/Equiv.lean` (`ContinuousMap.HomotopyEquiv`); 1.1.
- `Mathlib/GroupTheory/PushoutI.lean`, `Mathlib/GroupTheory/HNNExtension.lean`:
  `Monoid.PushoutI`, `HNNExtension`; one-edge splittings in 2.1, 6.1.

### From Tau Ceti

- `TauCeti/GroupTheory/GTree/Basic.lean`: `TauCeti.GTree`, `TauCeti.GTree.quotient`,
  `TauCeti.GTree.quotientMap`, `TauCeti.GTree.point`, `TauCeti.GTree.IsEllipticSubgroup`; 2.1,
  5.1, and `Splitting`.
- `TauCeti/GroupTheory/GTree/Restrict.lean`: `TauCeti.GTree.comap`,
  `TauCeti.GTree.stabilizer_comap_vertex`, `TauCeti.GTree.stabilizer_comap_dart`; 3.1.
- `TauCeti/GroupTheory/GTree/Lifting.lean`, `TauCeti/GroupTheory/GTree/QuotientGraphOfGroups.lean`:
  `TauCeti.GTree.Lifting`, `TauCeti.GTree.Lifting.graphOfGroups`,
  `TauCeti.GTree.Lifting.π₁TreeEquiv`; 2.1.
- `TauCeti/GroupTheory/GTree/Collapse.lean`: `TauCeti.GTree.collapse`; 2.4.
- `TauCeti/GroupTheory/GTree/FixedPoint.lean`: `TauCeti.GTree.isEllipticSubgroup_of_finite`; 2.3,
  5.2.
- `TauCeti/GroupTheory/GraphOfGroups/Basic.lean`,
  `TauCeti/GroupTheory/GraphOfGroups/Presentation.lean`:
  `TauCeti.GraphOfGroups`, `TauCeti.GraphOfGroups.π₁Tree`; Conventions, 2.1.
- `TauCeti/GroupTheory/GraphOfGroups/BassSerre/Tree.lean`: `TauCeti.GraphOfGroups.bassSerreTree`;
  2.1.
- `TauCeti/GroupTheory/GraphOfGroups/BassSerre/Torsion.lean`:
  `TauCeti.GraphOfGroups.exists_vertexHom_eq_of_isOfFinOrder`; 6.5.
- `TauCeti/Combinatorics/Graph/Serre/Basic.lean`,
  `TauCeti/Combinatorics/Graph/Serre/SpanningTree.lean`:
  `TauCeti.SerreGraph`, `TauCeti.SerreGraph.SpanningTree`; Conventions.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup`; 4.1, 4.3, 4.4, 9.1.

### From TauCetiRoadmap.GraphsOfSpaces

- `GraphOfSpaces`, `GraphOfSpaces.TotalSpace` (§§2.1, 2.2), homotopy invariance (§2.6); 1.1.
- `GraphOfSpaces.Basing`, `Basing.π₁Graph`, `GraphOfSpaces.exists_vanKampenEquiv` (§§3.1, 3.3,
  3.4); 1.2.
- `PreGraphOfGroups.classifyingGraph`, `PreGraphOfGroups.exists_classifyingRealizationEquiv`
  (§4.2); 1.2, 1.3.
- `GraphOfSpaces.injective_map_vertexIncl`, `GraphOfSpaces.injective_map_cylinder` (§5.1); 1.2.
- Splitting along a bicollared subspace and gluing along collars (§§6.1, 6.2); 1.4, 6.1.

### From TauCetiRoadmap.GeometricTopology

- Haken hierarchies, §8.3, and compact Haken manifolds with boundary patterns, §8.3.1 item 1;
  examples in 1.4.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- Graphs of groups and their fundamental groups, normal forms, one-edge graphs of groups as
  amalgams and HNN extensions, the Bass–Serre tree and the structure theorem (§§4.1–4.8); 2.1,
  4.2.
- Induced splittings, `GraphOfGroups.inducedSplitting` (§4.10); 3.1.
- Kurosh decompositions (§4.11) and collapses of splittings (§4.12); 2.3, 2.4.

### From TauCetiRoadmap.GromovHyperbolicGroups

- The Cayley graph realization (§1.3) and undistorted subgroups, `IsUndistorted` (§1.5);
  Conventions, 4.1.
- Quasi-geodesics and the local-to-global principle (§§3.2, 3.4); 7.2.
- Finite subgroups (§5.5) and maximal cyclic subgroups (§6.3); 4.1, 6.4.
- Quasiconvex equals undistorted, independence of generators (§8.1), intersections (§8.2); 4.3,
  6.3.
- Height, width, almost malnormality, `IsAlmostMalnormal`, AGM Lemma 3.24 (§9.1); the double coset
  bound and finite height (§9.2); 4.3, 4.4.
- Quasi-isometrically embedded vertex groups, AGM Lemma 3.20 (§11.1); malnormal amalgams, HNN
  extensions with conjugately separated edge groups and acylindrical graphs of groups (§11.5);
  quasiconvexity of edge groups (§11.6); 4.2, 6.3, 10.1.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- Hyperbolic groups and quasiconvex subgroups (§§4.1, 4.2), through `IsHyperbolicWith`,
  `IsHyperbolicWithGenerators` and `IsHyperbolicGroup` as copied in GromovHyperbolicGroups.

### From TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

- Relatively hyperbolic pairs (§2.1) and the absolute case (§5.2); 5.3.
- Separability and relative malnormality, Hruska–Wise 2009 Theorem 9.3 (§7.3), whose `P = ∅`
  case is Haglund–Wise 2012 Lemma 9.1; 4.3.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- The profinite topology and separability, `profiniteTopology`, `IsSeparable`,
  `Subgroup.IsSeparable`; preimages and intersections of separable subgroups (§§1.1, 1.2); 4.3,
  8.5.
- Malcev's theorem (§3.2); 10.2.
- Free groups are LERF (§7.2); 4.3, 10.1.
- Finite graphs of finite groups are virtually free (§9.1); 6.5, 7.8. Cyclic amalgams of free
  groups (§9.4); 10.1.

### From TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

- Cube complexes, links, combinatorial maps and local isometries, NPC and CAT(0) cube complexes
  (§§4.1, 5.2, 6.3, 7.1, 7.2), through the copied `CubeComplex`, `CubeComplex.IsCAT0`; hyperplanes,
  carriers and two-sidedness (§§8.1, 8.2); special cube complexes and groups (§§9.3, 9.4);
  Layers 6 to 9.

### From TauCetiRoadmap.CATZeroCubeComplexes

- Convex sets and the Helly property (§1.3); hyperplanes (§3.1); convex subcomplexes, local
  isometries and bounded hulls (§§5.1, 5.3, 5.4); Layer 7.
- Wallspaces and the dual cube complex (§§6.1, 6.2); proper and cocompact cubical actions,
  `CubeComplex.IsCubicalAction`, `CubeComplex.IsProperCubicalAction`,
  `CubeComplex.IsCocompactCubicalAction` (Conventions, §7.1); properness (§8.2); Sageev's
  cocompactness (§9.1), geometric walls (§9.2), the Bergeron–Wise criterion (§9.3), quasiconvex
  subgroups and convex cores (§9.4); products (§10.2); Layers 8 to 10.
- `interval`, `IsConvexSet` (§1.1, Conventions); through the copied `IsVirtuallyConvexInRAAG`.

### From TauCetiRoadmap.CATZeroSpacesPartII

- Cube complexes with `d₂` and combinatorial local isometries (§9.4); tubes and graphs of NPC
  spaces (§13.3); 6.1.

### From TauCetiRoadmap.RightAngledArtinGroups

- `relators`, `RightAngledArtinGroup`, `of` (§1.1); through the copied `IsVirtuallyConvexInRAAG`.

### From TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

- `cayleyGraph`, `IsConvexSubgroup`, `IsVirtuallyConvexInRAAG` (Conventions, §§1.1, 1.4, 4.4);
  Conventions and the Lean statements.
- Parity covers (§4.2); algebraic consequences of virtual compact specialness (§4.6); 4.3, 7.9,
  9.3.
- Clean and special maps (§5.1), canonical completion and retraction (§5.2); 7.1, 8.2, 8.5.
- Separability of quasiconvex subgroups (§6.2), largeness (§6.4); 4.3, 8.5, 9.3.
- The Haglund–Wise criterion (§7.2), AGM Remark 2.2 (§7.4), Minasyan's double cosets (§7.5); 7.6,
  7.7, 9.1.

## References

- I. Agol, D. Groves and J. F. Manning, *The virtual Haken conjecture*, with an appendix,
  Documenta Math. 18 (2013), 1045–1087; arXiv:1204.2810. The appendix and Section 2 (Definition
  2.6, Theorem 2.7, Lemma 2.8, Theorem A.42) are cited as Agol 2013.
- I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016), e1; arXiv:1405.0726. Cited as AGM; Section 3 (Definitions
  3.1–3.31, Proposition 3.18 to Theorem 3.33), Section 6 (Theorems 6.1, 6.2, Remark 6.4) and
  Section 10 (Definition 10.1, Theorem 10.2, Lemma 10.6).
- F. Haglund and D. T. Wise, *A combination theorem for special cube complexes*, Ann. of Math.
  176 (2012), 1427–1482; statement numbers of the 2011 preprint.
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620.
- T. Hsu and D. T. Wise, *Cubulating malnormal amalgams*, Invent. Math. 199 (2015), 293–331.
- G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13
  (2009), 1945–1988.
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, manuscript (2012); numbering
  of the version of October 29, 2012 (Definition 11.1, Theorems 11.2 and 11.3, Remark 11.4,
  Definition 11.5, Theorem 6.6, Corollary 6.8, Proposition 6.17, Proposition 7.8). Published as
  Annals of Mathematics Studies 209 (2021).
- D. T. Wise, *From riches to raags: 3-manifolds, right-angled Artin groups, and cubical
  geometry*, CBMS Regional Conference Series in Mathematics 117, AMS (2012); background for the
  hierarchy chapters.
- M. Bestvina and M. Feighn, *A combination theorem for negatively curved groups*, J. Differential
  Geom. 35 (1992), 85–101.
- I. Kapovich, *The combination theorem and quasiconvexity*, Internat. J. Algebra Comput. 11
  (2001), 185–216.
- R. Gitik, M. Mitra, E. Rips and M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc. 350
  (1998), 321–329.
- H. Bigdely and D. T. Wise, *Quasiconvexity and relatively hyperbolic groups that split*, Michigan
  Math. J. 62 (2013), 387–406.
- H. Bass, *Covering theory for graphs of groups*, J. Pure Appl. Algebra 89 (1993), 3–47.
