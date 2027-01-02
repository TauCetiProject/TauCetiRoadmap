# Roadmap: Tutte paths in plane graphs

**Summary.** This roadmap develops Tutte's method of bridges for finite simple graphs embedded in
the sphere, and proves the theorems on Hamiltonian cycles and paths in 4-connected planar graphs
that the method gives. Embeddings are combinatorial throughout: a plane graph is a graph together
with a rotation system of genus `0`, and its faces are the cycles of the face permutation, so any
face can serve as the outer face. For a subgraph `T` of `G`, a `T`-bridge is an edge of `G` outside
`T` with both ends on `T`, or a component of `G − V(T)` together with its edges to `T`; its
attachments are its vertices on `T`. `T` is a Tutte subgraph when every bridge has at most three
attachments, and `C`-Tutte for a subgraph `C` when moreover every bridge containing an edge of `C`
has at most two.

The headline theorems are these.

- *Thomassen's theorem, in Ozeki's form.* Let `G` be a connected plane graph, `C` the boundary walk
  of a face, `x` a vertex of `C`, `y` any other vertex and `e` an edge of `C`. If some `x`–`y` path
  passes through `e`, then some `C`-Tutte `x`–`y` path passes through `e`. For 2-connected `G`, where
  every face is bounded by a cycle and such a path always exists, this is Thomassen's theorem.
- *Tutte's theorem and Thomassen's corollary.* Every 4-connected planar graph is
  Hamiltonian-connected: any two distinct vertices are the ends of a Hamiltonian path. So every
  4-connected planar graph is Hamiltonian, and in a 4-connected plane graph any two edges of one face
  lie on a common Hamilton cycle.
- *Prescribed edges on a face.* In a 2-connected plane graph, any two edges of an arc `W` of a face,
  where `W` is a path, lie on a `W`-Tutte path joining the ends of the arc, and any three edges of a
  face `C` lie on a `C`-Tutte cycle (Thomas and Yu; Sanders); in a 4-connected plane graph, any
  three edges of a face of length at least four lie on a common Hamilton cycle (Thomas and Yu). The
  first vertex of a `C`-Tutte path through an edge of `C` may be any vertex of `G` (Sanders).

The roadmap builds on PlanarMaps, whose combinatorial maps, Euler characteristic, mirror images and
deletion of edges are the maps of plane graphs here; on EdgeSeparatorsOfMinorSparseGraphs, whose
rotation systems of simple graphs and rotation genus define plane graphs; on
GraphConnectivityAndFlows, which supplies vertex connectivity, cut vertices, blocks and Menger's
theorem; and on HamiltonianCycles, whose conventions on Hamiltonian cycles and paths it uses.

Layer 1 treats bridges and Tutte subgraphs in arbitrary finite graphs, with the fact that a Tutte
subgraph with at least four vertices of a 4-connected graph is spanning. Layer 2 sets up plane
graphs: faces, facial walks and arcs, the restriction of a plane rotation to a subgraph with the
merging of faces it causes, the insertion of an edge into a face, and the faces of 2-connected plane
graphs. Layer 3 reads PlanarMaps' spanning of the cycle space by face boundaries on plane graphs
and derives the combinatorial Jordan curve theorem: every cycle has two sides, and alternating
vertices of a face cannot be joined by disjoint paths.
Layer 4 proves Ozeki's theorem by his simultaneous induction, and Thomassen's theorem from it.
Layer 5 derives the Hamiltonicity theorems. Layer 6 proves the theorems of Thomas and Yu and of
Sanders on prescribed edges.

## Conventions

- **Graphs.** A graph is a Mathlib `SimpleGraph V` with `[Fintype V]` and `[DecidableEq V]`. A path is
  a walk `p : G.Walk x y` with `p.IsPath`, a cycle a closed walk with `SimpleGraph.Walk.IsCycle`; the
  vertex set of a walk is the set of vertices of `p.support`, its edges are `p.edges`, and it passes
  through an edge `e` when `e ∈ p.edges`. The subgraph of a walk is Mathlib's
  `SimpleGraph.Walk.toSubgraph`. Sizes of vertex sets are `Set.ncard`.
- **Connectivity.** `G` is `k`-connected when Tau Ceti's `SimpleGraph.IsVertexConnected G k` holds: it
  has at least `k + 1` vertices and stays connected after deleting fewer than `k` of them. Cut
  vertices and blocks are Tau Ceti's `SimpleGraph.IsCutVertex` and `SimpleGraph.IsBlock`
  (GraphConnectivityAndFlows §§2.2 and 2.3). For a set `S` of vertices, an `S`-flap is the vertex set
  of a component of `G − S`, the image in `V` of the support (Mathlib
  `SimpleGraph.ConnectedComponent.supp`) of a component of `G.induce Sᶜ`.
- **Hamiltonicity.** Hamiltonian paths, Hamilton cycles and Hamiltonian graphs are Mathlib's
  `SimpleGraph.Walk.IsHamiltonian`, `SimpleGraph.Walk.IsHamiltonianCycle` and
  `SimpleGraph.IsHamiltonian`, with the conventions of HamiltonianCycles. A graph is
  Hamiltonian-connected when any two distinct vertices are the ends of a Hamiltonian path; the
  theorems state this directly and no predicate is introduced for it.
- **Rotation systems.** The darts of `G` are Mathlib's `SimpleGraph.Dart`, and `dartReversal G` is
  `SimpleGraph.Dart.symm` as a permutation. A rotation system is a permutation `σ` of the darts with
  `IsRotationSystem G σ`: `σ d` starts where `d` starts, and any two darts at a common vertex lie in
  one cycle of `σ`. Its genus is read from `twiceRotationGenus G σ`, the integer `2c − n + e − F` with
  `c` the number of components and `F` the number of cycles of the face permutation plus the number
  of isolated vertices. These three are the definitions of EdgeSeparatorsOfMinorSparseGraphs §3.1,
  which owns them; the companion Lean file restates them, since a roadmap file imports no other.
- **Plane graphs.** A plane rotation of `G` is a rotation system with `twiceRotationGenus G σ = 0`
  (`IsPlaneRotation G σ`), and `G` is planar when it has one. A plane graph is `G` with a fixed plane
  rotation. For connected `G` with an edge, `σ` is a plane rotation exactly when the combinatorial map
  of `σ` (darts `G.Dart`, rotation `σ`, edge involution `dartReversal G`) is planar in the sense of
  PlanarMaps §1.2 (EdgeSeparatorsOfMinorSparseGraphs §3.1, item *Rotation genus 0*). Drawings in the
  sphere or the plane are not used.
- **Faces.** The face permutation is `facePerm G σ = σ * dartReversal G`, so the face successor of the
  dart from `u` to `v` is the dart that follows the dart from `v` to `u` in the rotation at `v`, as in
  PlanarMaps, where `σ` turns clockwise. The face of a dart is its cycle under the face permutation.
  Its facial walk starts at the first vertex of the dart and follows the darts of the face in order;
  its vertices and edges form the face subgraph `faceSubgraph σ d`. *The outer walk* of the sources
  is the facial walk of a chosen face, and every theorem below is stated for an arbitrary face. A
  face is a facial cycle when its facial walk is a cycle. An arc of a face is a walk whose darts are
  consecutive darts of the face, a dart `d₀` of the face, its face successor, and so on, and whose
  first vertex is the first vertex of `d₀` (`IsFacialSegment σ d q`); so an arc of length zero is a
  vertex of the face. The clockwise subpath xCy of a facial cycle `C` is the arc from `x` to
  `y` that is a path, and a subpath of `C` in either direction is a path `q` such that `q` or its
  reverse is an arc.
- **Tutte sets.** A Tutte or `W`-Tutte condition depends only on the vertex set of the subgraph it is
  asked of (1.2), and the Lean statements ask it of vertex sets: `IsTutteSet G S` and
  `IsRelTutteSet G W S`. A path is a `W`-Tutte path when its vertex set is `W`-Tutte, and for a set
  `Z` of vertices off a path `T`, the subgraph `T ∪ Z` of the sources is `T` with the vertices of `Z`
  added and no edge, whose vertex set is `V(T) ∪ Z`.

## Layer 1: bridges and Tutte subgraphs

This layer is graph theory without embeddings.

### 1.1 Bridges and attachments

For a subgraph `T` of `G` (a Mathlib `G.Subgraph`), the `T`-bridges are defined as follows (Tutte
1956, §1, pp. 99–100; Ozeki 2014, §1, p. 417). A *trivial* bridge is an edge of `G` that is not an
edge of `T` and has both ends in `V(T)`. A *nontrivial* bridge is a `V(T)`-flap `K` together with every
edge of `G` having an end in `K`, and the ends of these edges. The *attachments* of a bridge are its
vertices in `V(T)`; for the bridge of a flap `K` of a vertex set `S` they form `attachments G S K`, the
vertices of `S` with a neighbour in `K`. The inner vertices of the bridge of `K` are those of `K`.
Prove:

- every edge of `G` that is not an edge of `T` lies in exactly one `T`-bridge, and distinct nontrivial
  bridges have no common edge and no common inner vertex;
- a trivial bridge has exactly two attachments; the nontrivial bridges depend only on `V(T)`, and the
  trivial ones only on `V(T)` and the edges of `T`;
- every neighbour of a vertex of an `S`-flap `K` lies in `K` or in `attachments G S K` (Mathlib
  `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp`), so the attachments are the exterior
  neighbourhood of `K`; when `G` is connected and `S` is nonempty, every flap has an attachment;
- *separation:* the attachments of an `S`-flap `K` meet every walk from a vertex of `K` to a vertex
  outside `K`; in particular they separate `K` from every vertex of `S` that is not an attachment;
- a nontrivial bridge contains an edge of a subgraph `W` exactly when some edge of `W` has an end in
  its flap.

**Checks.**

- In the cycle `0 1 2 3 4 5` with `T` the path `0 1 2`, there is one nontrivial bridge, the flap
  `{3, 4, 5}` with attachments `{0, 2}`, and no trivial one. Adding the chord `0 2` adds a trivial
  bridge with attachments `{0, 2}` and leaves the flap unchanged.
- In the star with centre `c` and leaves `a`, `b`, `d`, the set `{c}` has three flaps, each a leaf with
  the single attachment `c`, while `{a}` has one flap `{c, b, d}` with the single attachment `a`.

*Needs:* Mathlib `SimpleGraph.Subgraph`, `SimpleGraph.induce`, `SimpleGraph.ConnectedComponent`,
`SimpleGraph.ConnectedComponent.supp`, `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp`.

### 1.2 Tutte subgraphs

A subgraph `T` is a *Tutte subgraph* when every `T`-bridge has at most three attachments, and, for a
second subgraph `W`, a `W`-*Tutte subgraph* when it is a Tutte subgraph and every `T`-bridge containing
an edge of `W` has at most two attachments (Ozeki 2014, §1, p. 417; Tutte 1956, Theorem I, p. 100, for
cycles). On vertex sets define `IsTutteSet G S`: every `S`-flap has at most three attachments; and
`IsRelTutteSet G W S`: `IsTutteSet G S` holds, and every `S`-flap `K` such that some edge of `W` has an
end in `K` has at most two attachments. Prove:

- *comparison:* `T` is a Tutte subgraph exactly when `IsTutteSet G V(T)`, and a `W`-Tutte subgraph
  exactly when `IsRelTutteSet G W V(T)`, since trivial bridges have two attachments (1.1);
- *monotonicity:* a `W`-Tutte set is `W′`-Tutte for every subgraph `W′` whose edges are edges of `W`;
- *edges inside the set:* deleting from `G`, or adding to it, an edge with both ends in `S` changes
  neither the `S`-flaps nor their attachments, so it preserves both predicates in both directions.

**Checks.**

- In `K₄` on `{a, b, c, d}`, the triangle `a b c` has the single flap `{d}`, with three attachments: it
  is a Tutte cycle. Let `W` be the subgraph with the vertex `d` and no edge. Then the triangle is
  `W`-Tutte, since no bridge contains an edge of `W`, while the variant that asks for at most two
  attachments of every flap meeting `V(W)` would reject it: the condition is on edges of `W`, not on
  its vertices.
- In `K₄` the edge `a b` is `W`-Tutte for `W` the triangle `b c d`: its only flap `{c, d}` has the two
  attachments `a` and `b`.

*Needs:* 1.1.

### 1.3 Gluing at a cut vertex

Let `A` and `B` be sets of vertices with `A ∪ B = V` and `A ∩ B = {v}` such that no edge joins `A ∖ {v}`
to `B ∖ {v}`, and write `G[A]`, `G[B]` for the induced graphs. Prove, for `S ⊆ V`:

- if `S ⊆ A` and `v ∉ S`, the `S`-flaps of `G` are the `S`-flaps of `G[A]` not containing `v`, the
  union of the one containing `v` with the component of `G[B]` containing `v`, and the other
  components of `G[B]`, which have no attachments; the attachments of the first two kinds are those
  in `G[A]`;
- if `v ∈ S`, the `S`-flaps of `G` are the `(S ∩ A)`-flaps of `G[A]` and the `(S ∩ B)`-flaps of `G[B]`,
  with the same attachments.

Consequently, for subgraphs `W₁` of `G[A]` and `W₂` of `G[B]`: a `W₁`-Tutte path of `G[A]` ending at `v`
and a `W₂`-Tutte path of `G[B]` starting at `v` concatenate to a `(W₁ ⊔ W₂)`-Tutte path of `G`; and a
`W₁`-Tutte path of `G[A]` avoiding `v` is `(W₁ ⊔ W₂)`-Tutte in `G` when `W₂` has no edge, or when the flap
of `G[A]` containing `v` has at most two attachments. These are the facts used without statement in
Ozeki 2014, proof of Claim 1, p. 420.

The first consequence is a case of the gluing lemma (2.3) of Thomas–Yu 1994.

*Needs:* 1.2; Mathlib `SimpleGraph.induce`.

### 1.4 Tutte subgraphs in 4-connected graphs

Prove:

- if `G` is `k`-connected and `K` is an `S`-flap such that some vertex of `S` is not an attachment of
  `K`, then `K` has at least `k` attachments (the separation of 1.1);
- if `G` is 4-connected and `S` is a Tutte set with at least four vertices, then `S = V` (Ozeki 2014,
  p. 418; Tutte 1956, (3.5), p. 103, for circuits);
- hence in a 4-connected graph a Tutte cycle with at least four vertices is a Hamilton cycle and a
  Tutte path with at least four vertices is a Hamiltonian path;
- if `G` is 4-connected, `S` is a `W`-Tutte set with exactly three vertices and some vertex outside `S`
  is an end of an edge of `W`, a contradiction follows: the flap of that vertex has at most two
  attachments, and the first item asks for four.

**Checks.**

- In `K₅` a single vertex is a Tutte set that is not spanning, so the bound of four vertices cannot be
  dropped.
- In the octahedron, which is 4-connected, the boundary of a triangular face is a Tutte cycle (its
  only flap is the opposite triangle, with three attachments) and is not a Hamilton cycle: four
  vertices are needed, not three.

*Needs:* 1.1, 1.2; Tau Ceti `SimpleGraph.IsVertexConnected`; Mathlib `SimpleGraph.Walk.IsHamiltonian`,
`SimpleGraph.Walk.IsHamiltonianCycle`.

### Examples

The cycle on six vertices with a path of three vertices, the star with three leaves, `K₄` with a
triangle and with an edge, `K₅` with a vertex, and the octahedron with a facial triangle, with the flaps
and attachments named in the Checks.

### Dependencies

Mathlib simple graphs, subgraphs, walks, connected components and Hamiltonicity; Tau Ceti
`SimpleGraph.IsVertexConnected`. No other layer.

## Layer 2: plane graphs

### 2.1 Plane rotations, faces and facial walks

Define `IsPlaneRotation G σ` (Conventions), `facePerm G σ`, the face subgraph `faceSubgraph σ d` (the
supremum, over the darts `d′` in the face of `d`, of Mathlib's `SimpleGraph.subgraphOfAdj` of `d′`),
the facial walk of a dart, a closed walk whose length is the period of the dart under the face
permutation, facial cycles, and arcs `IsFacialSegment σ d q`. Prove, for a rotation system `σ`:

- the face successor of a dart starts where the dart ends, so the facial walk is a walk of `G` and
  every arc, its first vertex included, is a walk of the face subgraph;
- the vertices of `faceSubgraph σ d` are the first vertices of the darts of the face, and its edges
  are the edges of these darts;
- each dart lies on exactly one face, the two darts of an edge lie on one or two faces, and the face
  lengths sum to twice the number of edges;
- a face is a facial cycle exactly when its period is at least three and the first vertices of its
  darts are pairwise distinct over one period;
- *mirror:* `σ⁻¹` is a rotation system, plane when `σ` is, whose faces are the faces of `σ` traversed
  backwards (PlanarMaps §1.4, mirror image), so the arcs of `σ⁻¹` are the reverses of the arcs of `σ`;
  every statement below that names a direction along a face therefore holds in the other;
- *transport:* an isomorphism of graphs carries rotation systems, plane rotations, faces and arcs to
  rotation systems, plane rotations, faces and arcs;
- for connected `G` with an edge, `σ` is a plane rotation exactly when `n − e + F = 2`, with `F` the
  number of faces (EdgeSeparatorsOfMinorSparseGraphs §3.1).

**Checks.**

- `K₄` has two plane rotations among its sixteen rotation systems (EdgeSeparatorsOfMinorSparseGraphs
  §3.1, enumeration); each has four faces, all facial triangles.
- A cycle of length `n ≥ 3` has one rotation system; it is plane, with two faces, both facial cycles
  of length `n`, traversed in opposite directions.
- The star with three leaves has two rotation systems, each plane with a single face of length six
  whose facial walk passes three times through the centre: this face is not a facial cycle.

*Needs:* EdgeSeparatorsOfMinorSparseGraphs §3.1; PlanarMaps §§1.1, 1.2 and 1.4; Mathlib
`SimpleGraph.Dart`, `SimpleGraph.subgraphOfAdj`, `SimpleGraph.Walk.IsCycle`, `Equiv.Perm.SameCycle`,
`Function.minimalPeriod`.

### 2.2 Restriction to subgraphs and merging of faces

For a subgraph `H` of `G`, the darts of `H` are the darts of `G` whose edges are edges of `H`; the
*restriction* of `σ` to `H` sends a dart of `H` to the first dart of `H` among its images under
`σ, σ², …` (a first-return map in the sense of PlanarMaps §1.8), read as a permutation of the darts of
the simple graph `H.coe`. Prove:

- the restriction is a rotation system of `H.coe`, and it is a plane rotation when `σ` is. Route:
  delete the edges of `G` outside `H` one at a time and then the vertices outside `V(H)`, which are
  then isolated; deleting an edge does not raise the total genus (PlanarMaps §1.8), the total genus
  is half of `twiceRotationGenus` (EdgeSeparatorsOfMinorSparseGraphs §3.1, item *The genus of the
  map*), and a composite of first-return maps is a first-return map;
- *bridges and faces:* for a plane rotation, the two darts of an edge lie on one face exactly when the
  edge is a bridge of `G` (Mathlib `SimpleGraph.IsBridge`). This is the bridge criterion of
  PlanarMaps §1.6 for planar maps, a singleton edge cut being the same as a dual loop, read on the map
  of the restriction of `σ` to the component containing the edge: an edge of a simple graph is a
  bridge exactly when it alone is an edge cut of its component;
- *merging:* for a plane rotation, deleting an edge that is not a bridge merges its two faces into
  one and leaves the other faces as they are. Deleting a bridge cuts the face containing its two
  darts into `2 − δ` faces, where `δ` is the number of ends of the bridge of degree one, as in
  PlanarMaps §1.8 (cells of the deletion): an end of degree one becomes an isolated vertex, which
  has no dart and lies on no face, and each part with an edge lies in its own component;
- *faces of a connected subgraph:* for a plane rotation, if `H` is connected and has an edge, the
  darts of `H` that lie on one face `F` of `G` lie on one face of the restriction, the face of `H`
  *containing* `F`;
- *deleting vertices of a face:* for a plane rotation, let `X` be a set of vertices of a face `F` of
  `G`, and `H` a component of `G − X` with at least one edge, with the restricted rotation. The
  darts of `H` that lie, in `G`, on `F` or on a face containing a dart that starts at a vertex of
  `X` all lie on one face of `H`; every vertex of `H` adjacent to `X`, and every vertex of `H` on
  `F`, lies on it (Ozeki 2014, p. 420, where C_H is this face). A component of `G − X` with a single
  vertex has no dart and no face, and nothing is asserted of it. Route: delete the edges at the
  vertices of `X` one at a time; the faces around one vertex of `X` are merged through the edges
  between them, those around different vertices of `X` through `F`, which meets them all, and a
  bridge cuts a face into parts lying in different components (the two items above).

**Checks.**

- Deleting an edge of `K₄` with a plane rotation leaves four vertices, five edges and three faces,
  two triangles and a quadrilateral: `4 − 5 + 3 = 2`.
- The path on three vertices has one face, containing both darts of each of its two edges, which are
  bridges.

*Needs:* 2.1; PlanarMaps §§1.2, 1.6 and 1.8; EdgeSeparatorsOfMinorSparseGraphs §3.1; Mathlib
`SimpleGraph.IsBridge`, `SimpleGraph.Subgraph.coe`.

### 2.3 Inserting an edge into a face

Let `a` and `b` be distinct darts on one face, starting at distinct nonadjacent vertices `u` and `w`.
The *insertion* of the edge `u w` at the corners of `a` and `b` is the rotation of
`G ⊔ SimpleGraph.edge u w` in which the dart from `u` to `w` comes immediately before `a` in the
rotation at `u`, the dart from `w` to `u` immediately before `b` in the rotation at `w`, and all else is
as in `σ`. Prove (Ozeki 2014, p. 424, where both uses occur):

- it is a plane rotation when `σ` is, its restriction to `G` is `σ`, and it cuts the face of `a` and `b`
  into two faces: the arc of the old face from `a` up to the dart before `b`, closed by the dart from
  `w` to `u`, and the arc from `b` up to the dart before `a`, closed by the dart from `u` to `w`; the
  other faces are unchanged. Route: the two new darts lie on different faces, so deleting the new
  edge merges them back and leaves the total genus unchanged (2.2, PlanarMaps §1.8);
- in particular, if `Q` is an arc of a face that is a path of length at least two from `z` to `y`,
  with `z` and `y` nonadjacent, the edge `z y` can be inserted so that `Q` and the new edge bound a
  face; if they are adjacent, the edge `z y`, which is not an edge of `Q`, can first be deleted (2.2)
  and then inserted in this way, which changes the rotation and not the graph. An arc of length one
  is not closed in this way: a face of length two of a simple graph consists of the two darts of an
  edge whose ends both have degree one, and no simple graph has a second edge between the ends of an
  arc of length one;
- *a pendant vertex:* for a dart `a` on a face, starting at `u`, joining a new vertex to `u` at the
  corner of `a`, on the vertex type `Option V` with the new dart from `u` immediately before `a` in the
  rotation at `u`, gives a plane rotation when `σ` is, in which the face of `a` is longer by two and
  the other faces are unchanged. Route: it is the reverse of the deletion of an edge with an end of
  degree one, which keeps the total genus (2.2, PlanarMaps §1.8).

*Needs:* 2.1, 2.2; PlanarMaps §1.8; Mathlib `SimpleGraph.edge`.

### 2.4 Faces of 2-connected plane graphs

Prove: in a 2-connected plane graph every face is a facial cycle, and at each vertex the faces of
the corners, one for each dart at the vertex and the next dart in the rotation, are pairwise
distinct. This is the form in which Ozeki 2014, p. 420, uses that the outer walk of a 2-connected
plane graph is a cycle.

Route: let `v` have degree `k`. Every face has length at least three, since `G` is simple with minimum
degree at least two, so every face at `v` has a dart not at `v`. Delete `v`; what is left is connected,
so by 2.2 the faces at `v` merge into one face and the others are unchanged. Comparing the numbers of
faces given by the two Euler formulas, `n − e + F = 2` and `(n − 1) − (e − k) + F′ = 2`, shows that the
`k` corners at `v` lie on `k` distinct faces. So no facial walk passes twice through a vertex.

**Checks.**

- Two triangles sharing one vertex have a plane rotation with three faces, two triangles and one face
  of length six that passes twice through the shared vertex, a cut vertex: the hypothesis of
  2-connectivity is needed.
- In the octahedron each vertex has degree four and lies on four distinct triangular faces.

*Needs:* 2.1, 2.2; Tau Ceti `SimpleGraph.IsVertexConnected`.

### Examples

`K₄`, cycles, the star with three leaves, the path on three vertices, two triangles sharing a vertex
and the octahedron, with the plane rotations and faces of the Checks; `K₄` with a deleted edge, and a
cycle of length four with a chord inserted into one of its faces.

### Dependencies

PlanarMaps §§1.1, 1.2, 1.4, 1.6 and 1.8 (maps, Euler characteristic, mirror images, the bridge
criterion, deletion of edges and total genus); EdgeSeparatorsOfMinorSparseGraphs §3.1 (rotation
systems of simple graphs and their genus); Tau Ceti `SimpleGraph.IsVertexConnected`; Mathlib darts,
subgraphs and bridges. No other layer.

## Layer 3: sides of cycles

### 3.1 Sides of an even set of edges

Let `σ` be a plane rotation of a connected graph `G` with an edge. Prove: for every set `E` of edges in
which every vertex has even degree, there is a function `s` from the faces to `ZMod 2` such that, for
every dart `d`, the values of `s` on the face of `d` and on the face of its reverse differ exactly
when the edge of `d` is in `E`; `s` is unique up to adding a constant.

Route: this is the spanning of the binary cycle space by face boundaries, and the description of
the relations among them as the constant face functions, of PlanarMaps §1.5 (the route of its
bipartiteness criterion), read on the map of `σ`. The comparison to be proved here is that the edges
of that map are the edges of `G`, an edge of the map being the pair of darts of an edge of `G`
(EdgeSeparatorsOfMinorSparseGraphs §3.1, item *The genus of the map*), so that the even sets of
edges of `G` are the cycle space of the map and a combination of face boundaries with coefficients
`s` is the required function.

**Checks.**

- For a plane rotation of `K₄` and `E` the boundary of one face, `s` takes one value on that face and
  the other on the remaining three.
- On the torus the statement fails: a rotation system of `K₄` of genus one has two faces, whose
  boundaries are equal, while the cycle space has dimension `6 − 4 + 1 = 3`.

*Needs:* 2.1; PlanarMaps §1.5; EdgeSeparatorsOfMinorSparseGraphs §3.1; Mathlib `ZMod`.

### 3.2 The two sides of a cycle

Let `σ` be a plane rotation of a connected graph and `Z` a cycle. Applying 3.1 to the edges of `Z`
gives the two *sides* of `Z`, the two classes of faces under `s`; both are nonempty. Prove:

- every vertex off `Z` has all its faces on one side, and every `Z`-bridge (1.1) has the faces of all
  darts of its edges on one side; a walk avoiding `Z` stays on one side;
- at a vertex `v` of `Z`, the two darts of `Z` at `v` cut the rotation at `v` into two arcs; the
  faces of the corners on one arc, a corner being a dart at `v` with the next dart of the rotation,
  lie on one side, and those on the other arc on the other side;
- a `Z`-bridge has all its attachments on `Z`, and none of its inner vertices lies on a face of the
  other side.

*Needs:* 3.1; 1.1.

### 3.3 Disjoint paths between alternating vertices of a face

Prove: if `a`, `b`, `c`, `d` are distinct vertices occurring in this order along a facial cycle of a
plane graph, there are no vertex-disjoint paths, one from `a` to `c` and one from `b` to `d`. The same
holds when the face is not a facial cycle and its facial walk meets the distinct vertices `a`, `b`,
`c`, `d` in this order at four of its corners.

Route: add a new vertex in the face, joined to `a`, `b`, `c`, `d` at their corners (a pendant vertex at
`a` and then three insertions, 2.3), so that its rotation is `a, b, c, d`. The path from `a` to `c`
and the new vertex form a cycle; the edges from the new vertex to `b` and to `d` leave it on opposite
sides (3.2), and the path from `b` to `d` avoids the cycle, which 3.2 excludes.

Consequences for a subpath `P` of a facial cycle `C` and a set `X` of vertices containing `V(P)`, used
at the steps of Ozeki 2014, pp. 421–424, that invoke planarity: the attachments on `P` of two
`X`-flaps do not interlace along `P`, since four attachments alternating between the two flaps would
be joined alternately by two disjoint paths through the flaps; and, on the flaps with at least two
distinct attachments on `P`, the relation `B′ ≼ B`, which holds when `B′ = B` or when `B′` lies on the
side away from `C` of the cycle formed by P[x_B, y_B] and a path through `B` between the extreme
attachments x_B and y_B of `B` on `P`, is a partial order (Ozeki 2014, p. 421, on the family of
bridges with at least two attachments there). A flap with a single attachment on `P` spans no such
cycle and is kept out of the order; the attachment bounds of 4.1 treat it separately.

**Checks.**

- In the wheel with hub `h` and rim `a b c d`, a path from `a` to `c` passes through `h`, `b` or `d`; in
  the first case it contains all neighbours of `b` other than `a` and `c`, and in the others it contains
  `b` or `d`, so it meets every path from `b` to `d`.
- In the cube graph, with a square face `a b c d`, the path from `a` to `c` through the opposite face
  blocks every path from `b` to `d` that avoids `a` and `c`.

*Needs:* 2.3, 3.2.

### Examples

`K₄` with the sides of a facial triangle; the wheel with four rim vertices; the cube graph with a
square face.

### Dependencies

3.1 needs 2.1, PlanarMaps §1.5 and EdgeSeparatorsOfMinorSparseGraphs §3.1; 3.2 needs 3.1 and 1.1;
3.3 needs 2.3 and 3.2.

## Layer 4: Tutte paths through an edge of a face

### 4.1 Ozeki's theorem

Let `G` be a connected graph with a plane rotation `σ`, `d` a dart and `C = faceSubgraph σ d`. Prove
(Ozeki 2014, Theorem 1.2, p. 418):

- **(I)** `exists_relTutte_path_of_face`: if `x` is a vertex of `C`, `y ≠ x` is any vertex and `e` is an
  edge of `C`, and some `x`–`y` path passes through `e`, then some `C`-Tutte `x`–`y` path passes
  through `e`;
- **(I′)** the same with a vertex `w` of `C` in place of `e`: if some `x`–`y` path passes through `w`,
  some `C`-Tutte one does (Ozeki 2014, p. 419, the remark that (I) gives this form; Thomas–Yu 1994,
  (2.2), for the case in which `y` too lies on `C`);
- **(II-a)** `exists_relTutte_path_avoiding_one`: if `Q₁` is a subpath of the face from `z` to `y`
  through a vertex `x ∉ {y, z}`, there is an `x`–`y` path `T` avoiding `z` such that `V(T) ∪ {z}` is
  `Q₁`-Tutte;
- **(II-b)** `exists_relTutte_path_avoiding_two`: if `z₁ ≠ z₂` are vertices of `C` and `Q₂` is a subpath
  of the face from `x` to `y ≠ x` avoiding both, there is an `x`–`y` path `T` avoiding `z₁` and `z₂` such
  that `V(T) ∪ {z₁, z₂}` is `Q₂`-Tutte. This is the statement (2.4) of Thomas–Yu 1994, with two
  vertices (Ozeki 2014, p. 418).

Subpaths are taken in either direction along the face (Conventions). The four statements are proved
together by induction on the number of vertices, every graph of the induction carrying the plane
rotation it inherits (2.2, 2.3); graphs with at most three vertices are checked directly.

Route for (I) (Ozeki 2014, §2, statement (i), pp. 420–424), assuming all four for smaller graphs:

- *a cut vertex* (Claim 1, p. 420): split `G` at a cut vertex into two parts, one containing `x`,
  restrict the face to each part (2.2), apply (I) in one part or in both, and glue by 1.3;
- *`G` 2-connected:* `C` is a cycle (2.4). Write `e = u₁ u₂` with the trivial cases set aside, so that
  some path from `x` to `y` passes through `u₁` and then `u₂`. Let `H` be the component of `G` minus the
  vertices of the clockwise arc `C[x, u₁]` containing `u₂` and `y`, C_H its face given by 2.2, `w` the
  vertex of C_H on `C` nearest to `x` along `C[u₂, x]` through which `H` has a `u₂`–`y` path, and T_H
  a C_H-Tutte `u₂`–`y` path through `w`, by (I′) in `H`;
- sort the nontrivial bridges of `C[x, u₁] ∪ T_H` that have an attachment on `C[x, u₁]` by their
  number of attachments there, keep the maximal ones for the order of 3.3, and bound their
  attachments on T_H (Claims 2 and 3, p. 422, by 3.3 and the C_H-Tutte property);
- in the subgraph `B*` of each maximal bridge, with its face given by 2.2, replace the interval
  C[x_B, y_B] by a path given by (I), (II-a) or (II-b) for `B*`, which has fewer vertices than `G`;
  the resulting walk is a `C`-Tutte `x`–`y` path through `e` (pp. 423–424, by 1.2 and 3.3).

Route for (II) (statement (ii), p. 424), assuming (I) for graphs with at most as many vertices: for
(II-a), give `G` the edge `z y` so that `Q₁` and this edge bound a face (2.3), take by (I) a path
from `z` to `x` through the edge `z y`, and delete `z`; for (II-b), with `x, z₁, z₂, y` in this
order on `C`, delete `z₂`, whose neighbours then lie on the merged face (2.2), give the graph left
the edge `z₁ x` inside that face (2.3; an edge `z₁ x` already present is first deleted, 2.2), take
by (I) a path from `z₁` to `y` through that edge, delete `z₁`, and check the bridges attached at
`z₂` by 3.3.

**Checks.**

- The path hypothesis of (I) is needed: in the tree with edges `x c`, `c y` and `c w`, the only face
  contains the edge `c w`, and no `x`–`y` path passes through it.
- In the wheel with hub `h` and rim `r₁ r₂ r₃ r₄ r₅`, with `C` the rim, `x = r₁`, `y = h` and
  `e = r₂ r₃`: the path `r₁ r₂ r₃ h` is a Tutte path but not `C`-Tutte, since its flap `{r₄, r₅}`
  contains rim edges and has the three attachments `r₁`, `r₃`, `h`; the path `r₁ r₅ r₄ r₃ r₂ h` is a
  `C`-Tutte path through `e`. The vertex `y` need not lie on `C`.

*Needs:* 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.4, 3.3.

### 4.2 Thomassen's theorem

Prove `exists_relTutte_path_of_isVertexConnected_two`: if `G` is 2-connected with a plane rotation, `C`
is the face subgraph of a dart, `x` is a vertex of `C`, `y ≠ x` and `e` is an edge of `C`, there is a
`C`-Tutte `x`–`y` path through `e` (Thomassen 1983, as stated in Ozeki 2014, Theorem 1.1, p. 418, and in
Thomas–Yu 1994, (2.1);
Chiba and Nishizeki 1986 complete the original proof). Here `C` is a cycle (2.4).

Route: (I) of 4.1, once an `x`–`y` path through `e = a b` is found. If `{x, y} = {a, b}`, take `e`. If
`x = a`, say, join `b` to `y` in `G − a`, which is connected; similarly when `y` is an end of `e`.
Otherwise set-to-set Menger (GraphConnectivityAndFlows §5.1) gives two disjoint paths from `{x, y}`
to `{a, b}`, since no single vertex meets every such path in a 2-connected graph; join them by `e`.

*Needs:* 2.4, 4.1; GraphConnectivityAndFlows §5.1.

### Examples

The wheel with five rim vertices, with its rim face and the paths of the Check; the tree with three
edges.

### Dependencies

4.1 needs Layer 1, Layer 2 and 3.3; 4.2 needs 2.4, 4.1 and GraphConnectivityAndFlows §5.1.

## Layer 5: Hamiltonian cycles and paths

### 5.1 Hamiltonian-connectedness

Prove `exists_isHamiltonian_walk_of_isVertexConnected_four`: in a 4-connected planar graph any two
distinct vertices are the ends of a Hamiltonian path (Thomassen 1983; Ozeki 2014, p. 418).

Route: fix a plane rotation and distinct vertices `x`, `y`. The vertex `x` has degree at least four,
and its corners lie on distinct faces (2.4), at most two of which contain the edge `x y`. Take a face
`C` at `x` not containing that edge, an edge `e = x c` of `C`, and a `C`-Tutte `x`–`y` path `T` through `e`
(4.2). `T` has at least three vertices, since `c ≠ y`. If it has exactly three, it is `x c y`, and `C`,
not being the triangle `x c y`, has a vertex off `T`: 1.4 excludes this. So `T` has at least four
vertices and is a Hamiltonian path (1.4).

**Checks.**

- The cube graph is 3-connected and planar but not Hamiltonian-connected: it is bipartite with both
  parts of size four, so a Hamiltonian path joins two vertices of different parts, and two vertices
  of one part are joined by none. 4-connectivity cannot be weakened to 3-connectivity.

*Needs:* 1.4, 2.4, 4.2; Mathlib `SimpleGraph.Walk.IsHamiltonian`.

### 5.2 Tutte's theorem

Prove `isHamiltonian_of_isVertexConnected_four`: every 4-connected planar graph is Hamiltonian (Tutte
1956, Theorem II, p. 115). Route: close the Hamiltonian path of 5.1 between the ends of an edge.

**Checks.**

- The Herschel graph, which is 3-connected, planar and bipartite with parts of sizes five and six,
  is not Hamiltonian (HamiltonianCycles §1.2, the bipartite criterion); 4-connectivity cannot be
  weakened to 3-connectivity.
- The octahedron is 4-connected and planar, and is Hamiltonian.

*Needs:* 5.1; Mathlib `SimpleGraph.IsHamiltonian`.

### 5.3 Two edges of a face

Prove `exists_isHamiltonianCycle_of_mem_faceSubgraph`: in a 4-connected graph with a plane rotation,
any two edges of one face lie on a common Hamilton cycle (Tutte 1956, Theorem II, p. 115, where the
terminal circuits are the facial cycles).

Route: let `e = u v` and `e′` be distinct edges of the facial cycle `C` (2.4), and `D` the other face at
`e`. In `G − e`, which is 2-connected, `C` and `D` merge into a face `F` that contains `u`, `v` and `e′`
(2.2). An `F`-Tutte `u`–`v` path through `e′` in `G − e` (4.2) closes with `e` to a cycle `K` of `G`
through `e` and `e′`, which is `F`-Tutte in `G` by 1.2. If `K` had three vertices, `C` and `D` would both
be the triangle on them, and the rotation at `u` would consist of its two darts in that triangle,
against the degree four of `u`; so a vertex of `F` lies off `K`, which 1.4 excludes. Hence `K` has at
least four vertices and is a Hamilton cycle (1.4). When `e = e′`, use another edge of `C` as `e′`.

**Checks.**

- In the octahedron no Hamilton cycle contains the three edges of a triangular face, so on a face of
  length three two edges cannot be replaced by three; on a face of length at least four they can
  (6.2).

*Needs:* 1.2, 1.4, 2.2, 2.4, 4.2; Mathlib `SimpleGraph.Walk.IsHamiltonianCycle`.

### Examples

The octahedron, the cube graph and the Herschel graph.

### Dependencies

5.1 needs 1.4, 2.4 and 4.2; 5.2 needs 5.1; 5.3 needs 1.2, 1.4, 2.2, 2.4 and 4.2.

## Layer 6: Tutte paths and cycles through prescribed edges

### 6.1 Two edges of an arc

Prove `exists_relTutte_path_two_edges`: let `G` be 2-connected with a plane rotation, and `W` an arc of
a face that is a path from `u` to `v`. For any edges `e` and `f` of `W` there is a `W`-Tutte `u`–`v` path
through `e` and `f` (Thomas–Yu 1994, (2.6), the last assertion of (2.5); Liu and Yu 2021, Lemma 2.9,
p. 8).

Route: if `e = f`, 4.2 gives a `C`-Tutte path for the facial cycle `C` containing `W`, and it is `W`-Tutte
(1.2). Otherwise let `e` be the one of the two edges nearer to `v` along `W`. Delete the vertices of `W`
from `v` up to the nearer end of `e`; in the component left that contains `u`, with its face given by
2.2, take by (I) of 4.1 a path from `u` to the farther end of `e` through `f`; then cross `e` and return
to `v` through the deleted vertices, replacing each interval of the deleted arc spanned by a bridge
by a path given by (I), (II-a) or (II-b) of 4.1 in the region of that bridge, as in the route of (I).

*Needs:* 1.2, 2.2, 3.3, 4.1, 4.2.

### 6.2 Three edges of a face

Prove `exists_relTutte_cycle_three_edges`: if `G` is 2-connected with a plane rotation and `e₁`, `e₂`,
`e₃` are edges of the face subgraph `C` of a dart, some `C`-Tutte cycle contains all three (Thomas–Yu
1994, (2.7); Sanders 1996; Schmid and Schmidt 2017, Lemma 18, p. 15). Prove also
`exists_isHamiltonianCycle_three_edges_of_face`: in a 4-connected graph with a plane rotation, any
three edges of a face with at least four edges lie on a common Hamilton cycle (Thomas–Yu 1994,
(2.8)).

Route: with `e₁ = a b`, the arc of the facial cycle from `b` to `a` avoiding `e₁` contains `e₂` and `e₃` when
they differ from `e₁`. 6.1 gives a path from `b` to `a` through them, Tutte with respect to that arc, and
`e₁` closes it to a `C`-Tutte cycle, since the ends of `e₁` lie on it. An edge equal to `e₁` is replaced
by another edge of `C`. For the second statement, the `C`-Tutte cycle has at least four vertices,
since otherwise a vertex of the face of length at least four would lie off it, which 1.4 excludes;
so it is a Hamilton cycle (1.4).

*Needs:* 1.2, 1.4, 2.4, 6.1.

### 6.3 Sanders' theorem

Prove `exists_relTutte_path_sanders`: if `G` is 2-connected with a plane rotation, `C` is the face
subgraph of a dart, `e` is an edge of `C` and `x ≠ y` are any vertices, there is a `C`-Tutte `x`–`y` path
through `e` (Sanders 1997; Schmid and Schmidt 2017, Theorem 2, p. 1).

Route (Schmid and Schmidt 2017, §3.4, pp. 15–17), by induction on the number of vertices: if `x` or `y`
lies on `C`, or on the merged face after deleting one edge (2.2), use 4.2. If a 2-separation with both
vertices on `C` separates `x` from `e`, decompose along it. Otherwise `x` and `y` lie in one component of
`G − V(C)`; take the chain of blocks of that component from `x` to `y`, replace the bridges of the chain
together with `C` that reach the part of `C` near `e` by two new vertices and edges into a smaller plane
graph, apply the induction hypothesis there, and expand each replaced bridge by 4.2 or 6.2 inside it,
correcting the part of `C` between them as in the route of (I).

**Checks.**

- Sanders' theorem contains Thomassen's (4.2) as the case in which `x` lies on `C`; in the wheel with
  five rim vertices, with `C` the rim, it gives for `x = h` and `y = r₁` the `C`-Tutte path
  `h r₂ r₃ r₄ r₅ r₁` through `e = r₂ r₃`.

*Needs:* 1.3, 2.2, 2.3, 4.2, 6.2.

### Examples

The wheel with five rim vertices and the octahedron, with Tutte paths and cycles through prescribed
rim and face edges.

### Dependencies

6.1 needs 1.2, 2.2, 3.3, 4.1 and 4.2; 6.2 needs 1.2, 1.4, 2.4 and 6.1; 6.3 needs 1.3, 2.2, 2.3, 4.2 and 6.2.

## Scope and ownership

This roadmap owns the targets above: bridges and attachments of subgraphs, Tutte and relatively Tutte
subgraphs, their gluing at cut vertices and their spanning property in 4-connected graphs; plane
rotations of simple graphs as a predicate, their faces, facial walks, face subgraphs, facial cycles
and arcs, the restriction of a plane rotation to a subgraph with the merging of faces, the insertion
of an edge into a face, and the faces of 2-connected plane graphs; the sides of an even set of edges
and of a cycle in a plane graph and the disjoint-paths obstruction on a face; the
theorems of Ozeki, Thomassen, Thomas and Yu, and Sanders on Tutte paths and cycles; the
Hamiltonian-connectedness of 4-connected planar graphs, Tutte's theorem and the Hamilton cycles
through two edges of a face.

Left to other roadmaps and used as they state them:

- EdgeSeparatorsOfMinorSparseGraphs owns rotation systems of simple graphs, their genus and rotation
  genus, and the closure of rotation genus under minors (its §§3.1 and 3.3). The predicate of a plane
  rotation here is its genus `0` for one rotation system.
- PlanarMaps owns combinatorial maps, their Euler characteristic and genus, duality and mirror
  images, the spanning of the cycle space of a planar map by its face boundaries, the bridge
  criterion for planar maps, and the deletion of edges with its cell counts (its §§1.1, 1.2, 1.4,
  1.5, 1.6 and 1.8).
- GraphConnectivityAndFlows owns vertex connectivity, cut vertices, blocks and Menger's theorem (its
  §§2.2, 2.3 and 5.1).
- HamiltonianCycles owns Hamiltonian cycles and paths of general graphs and their sufficient
  conditions by degrees, connectivity and independence; it leaves planar graphs aside, and Tutte's
  theorem is 5.2 above.

Not treated here: drawings of graphs in the sphere or the plane and their correspondence with
rotation systems; the characterizations of planarity by Kuratowski and Wagner; Grinberg's criterion;
Tait's conjecture and Tutte's counterexample to it; Hamiltonicity of graphs embedded in other
surfaces, including the theorems of Thomas and Yu on the projective plane and the torus and of
Kawarabayashi and Ozeki, and the conjecture of Grünbaum and Nash-Williams; the theorem of Thomas and
Yu that deleting two vertices from a 4-connected planar graph leaves a Hamiltonian graph; bounds on
the number of bridges of a Tutte path; and procedures for finding Tutte paths.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Basic.lean`, `Dart.lean`, `Operations.lean`: `SimpleGraph`,
  `SimpleGraph.Dart` (an ordered pair of adjacent vertices, with first vertex `SimpleGraph.Dart.fst`),
  `SimpleGraph.Dart.symm`, `SimpleGraph.Dart.edge`, `SimpleGraph.edge` (the graph with the single edge
  `s(u, v)`).
- `Mathlib/Combinatorics/SimpleGraph/Walk` and `Paths.lean`: `SimpleGraph.Walk` with
  `SimpleGraph.Walk.support`, `SimpleGraph.Walk.edges`, `SimpleGraph.Walk.darts`,
  `SimpleGraph.Walk.length` and `SimpleGraph.Walk.reverse`, `SimpleGraph.Walk.IsPath`,
  `SimpleGraph.Walk.IsCycle`, `SimpleGraph.IsBridge`.
- `Mathlib/Combinatorics/SimpleGraph/Subgraph.lean` and `Connectivity/Subgraph.lean`:
  `SimpleGraph.Subgraph` with `SimpleGraph.Subgraph.verts`, `SimpleGraph.Subgraph.edgeSet`,
  `SimpleGraph.Subgraph.coe` and its complete lattice,
  `SimpleGraph.subgraphOfAdj`, `SimpleGraph.Walk.toSubgraph`.
- `Mathlib/Combinatorics/SimpleGraph/Hamiltonian.lean`: `SimpleGraph.Walk.IsHamiltonian`,
  `SimpleGraph.Walk.IsHamiltonianCycle`, `SimpleGraph.IsHamiltonian`.
- `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`: `SimpleGraph.ConnectedComponent`,
  `SimpleGraph.ConnectedComponent.supp`, `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp`;
  `SimpleGraph.induce`.
- `Equiv.Perm.SameCycle`, `Function.minimalPeriod`, `Set.ncard`, `ZMod`.

### From Tau Ceti

- `SimpleGraph.IsVertexConnected G k` (at least `k + 1` vertices, and connected after deleting fewer
  than `k` vertices), `SimpleGraph.IsCutVertex`, `SimpleGraph.IsBlock`.
- `TauCeti.orbitCount` (the number of cycles of a permutation of a finite type, fixed points
  included), used by `twiceRotationGenus`.

### From TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs

- §3.1: the reversal of darts as a permutation, rotation systems of a simple graph, twice the genus
  `2c − n + e − F` of a rotation system, and the comparisons of genus `0` with planarity of the map of
  the rotation system and of twice the genus with twice the total genus of PlanarMaps §1.8.

### From TauCetiRoadmap.PlanarMaps

- §1.1: combinatorial maps, the face permutation `σ * α`, vertices, edges and faces as cycles.
- §1.2: connectedness, the Euler characteristic `V − E + F`, planarity.
- §1.4: the dual map and the mirror image, with their faces.
- §1.5: the face boundaries of a planar map span its binary cycle space, the relations among them
  being the constant face functions.
- §1.6: in a planar map a single edge is an edge cut exactly when its dual edge is a loop, that is,
  when its two darts lie on one face.
- §1.8: first-return maps, the deletion of a non-loop edge, its cells, components and total genus.

### From TauCetiRoadmap.HamiltonianCycles

- Conventions: Hamiltonian paths, Hamilton cycles and Hamiltonian graphs as Mathlib's
  `SimpleGraph.Walk.IsHamiltonian`, `SimpleGraph.Walk.IsHamiltonianCycle` and
  `SimpleGraph.IsHamiltonian`.
- §1.2: a bipartite graph whose parts have different sizes is not Hamiltonian, used in the Check of
  5.2 above.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §§2.2 and 2.3: cut vertices and blocks of simple graphs.
- §5.1: the set-to-set form of Menger's theorem for vertex-disjoint paths.

## Prior formalization

The folder `grunbaum-nash-williams/lean/GNW` of the repository
`fireflySentinel-experiments/wp-open-math-problem-llm-experiment` (Apache License 2.0), by the author
of this roadmap, contains a Lean 4 formalization of parts of Layers 4 to 6 on a carrier of its own: a
structure on a fixed vertex type with a rotation and a two-sides property of even edge sets, proved
from Euler characteristic `2` (the content of 3.1). Its files `PlanarOzeki*.lean` prove (I), (II-a)
and (II-b) of 4.1 for `y` on the face. In `PlanarThomasYu.lean`, `thomasYu_2_6` proves the
two-edge path theorem of 6.1 and `thomasYu_2_7` proves the three-edge Tutte cycle theorem of 6.2.
The repository does not state Thomas–Yu (2.8), the Hamilton cycle conclusion of 6.2, which follows
from the latter theorem and 1.4.
`PlanarTutte.lean` proves Tutte's theorem. These files are sources for proofs. The statements
above give the specification.

## References

- W. T. Tutte, *A theorem on planar graphs*, Trans. Amer. Math. Soc. 82 (1956), 99–116: bridges and
  attachment numbers, §§1–2, pp. 99–101; Theorem I, p. 100; (3.5), p. 103; Theorem II, p. 115.
- C. Thomassen, *A theorem on paths in planar graphs*, J. Graph Theory 7 (1983), 169–176: the main
  theorem and its corollary on Hamiltonian-connectedness, cited as stated in Ozeki 2014, Theorem 1.1
  and p. 418.
- N. Chiba and T. Nishizeki, *A theorem on paths in planar graphs*, J. Graph Theory 10 (1986),
  449–450: the completion of Thomassen's proof, as Ozeki 2014, p. 418, reports it.
- K. Ozeki, *A shorter proof of Thomassen's theorem on Tutte paths in plane graphs*, SUT J. Math. 50
  (2014), 417–425: definitions, §1, pp. 417–418; Theorems 1.1 and 1.2 and the derivation of
  Hamiltonian-connectedness, p. 418; the remark on prescribed vertices, p. 419; the proof, §2,
  pp. 419–424, with Claim 1, p. 420, Claims 2 and 3, p. 422, and statement (ii), p. 424.
- R. Thomas and X. Yu, *4-connected projective-planar graphs are Hamiltonian*, J. Combin. Theory
  Ser. B 62 (1994), 114–132: §2, (2.1) (Thomassen's theorem), (2.2), (2.3) (gluing), (2.4), (2.5)
  and (2.6) (two edges of an arc), (2.7) (three edges of a face) and (2.8) (the Hamilton cycle through
  three edges of a face of length at least four); statement numbers as in the authors' manuscript
  on Robin Thomas's page.
- D. P. Sanders, *On Hamilton cycles in certain planar graphs*, J. Graph Theory 21 (1996), 43–50: the
  three-edge lemma, cited as Schmid and Schmidt 2017, Lemma 18, attribute it.
- D. P. Sanders, *On paths in planar graphs*, J. Graph Theory 24 (1997), 341–345: Tutte paths from an
  arbitrary vertex, cited as stated in Schmid and Schmidt 2017, Theorem 2.
- A. Schmid and J. M. Schmidt, *Computing Tutte paths*, arXiv:1707.05994v1 (2017): Theorems 1 and 2,
  p. 1; the definitions of §2, p. 4; Lemma 18, p. 15; §3.4, pp. 15–17.
- X. Liu and X. Yu, *Number of Hamiltonian cycles in planar triangulations*, arXiv:2104.04898v2
  (2021): Lemma 2.9, p. 8, the statement of 6.1 attributed to Thomas and Yu.
