# Roadmap: CAT(0) cube complexes

**Summary.** A cube complex is built by gluing unit cubes along faces by isometries; it is
nonpositively curved when the link of every vertex is a flag simplicial complex, and a CAT(0) cube
complex when it is moreover simply connected. These spaces carry a rich combinatorial structure.
Their hyperplanes, the subspaces made of midcubes, cut them into halfspaces. Their vertex sets form
median graphs, and every median graph arises this way. Conversely, any set with a system of walls
gives rise to a CAT(0) cube complex, by Sageev's construction. This roadmap builds that theory and
the theory of group actions on these complexes, from the combinatorics up to the cubulation of
hyperbolic groups.

The headline theorems are these.

- *Hyperplanes (Sageev).* In a CAT(0) cube complex of any dimension, finite or not, every hyperplane
  is embedded and two-sided and its complement has exactly two components. A shortest edge path
  crosses each hyperplane at most once, so the combinatorial distance between two vertices is the
  number of hyperplanes separating them. Two hyperplanes dual to edges at a common vertex cross
  exactly when the edges span a square. In particular every CAT(0) cube complex is special.
- *Median graphs (Chepoi, Roller, Gerasimov).* The vertices and edges of a CAT(0) cube complex form
  a median graph: any three vertices have exactly one vertex lying on geodesics between each pair.
  Conversely, filling every subgraph isomorphic to the 1-skeleton of a cube with a cube makes a
  median graph into a CAT(0) cube complex, and every CAT(0) cube complex is recovered from its
  1-skeleton in this way. CAT(0) cube complexes are contractible.
- *Convexity.* Convex subcomplexes satisfy the Helly property, disjoint nonempty ones are separated
  by a hyperplane, and a combinatorial local isometry of nonpositively curved cube complexes is
  injective on fundamental groups and lifts to an isomorphism onto a convex subcomplex of the
  universal cover. In a CAT(0) cube complex of dimension at most `D`, the convex hull of an
  `R`-quasiconvex set of vertices lies in its `DR`-neighbourhood.
- *Sageev's construction.* Every wallspace in the sense of Haglund–Paulin and Hruska–Wise has a dual
  CAT(0) cube complex, whose vertices are the coherent choices of halfspaces and whose hyperplanes
  are the nonvacuous walls, functorially for group actions.
- *Group actions.* A group acting with a bounded orbit fixes a point (Roller). A group acting
  properly has the Haagerup property, the combinatorial distance on vertices being a conditionally
  negative semidefinite kernel (Niblo–Reeves). A group has a codimension-one subgroup exactly when
  it acts essentially on a CAT(0) cube complex (Sageev, Roller). Properness follows from the number
  of separating walls tending to infinity, and finite dimension from bounded packing (Hruska–Wise).
- *Hyperbolic groups.* For quasiconvex subgroups of a hyperbolic group, the dual cube complex of a
  finite family of walls is acted on cocompactly (Sageev). Suppose that any two distinct points of
  the boundary are separated by the limit sets of the two halfspaces of some wall of a quasiconvex
  subgroup. Then finitely many such walls give a proper cocompact action (the boundary criterion of
  Bergeron–Wise). When a hyperbolic group acts properly and cocompactly on a CAT(0) cube complex,
  its quasiconvex subgroups are exactly the subgroups acting cocompactly on nonempty convex
  subcomplexes, and each one has a superconvex cocompact core.

The definitions of cube complexes, links, combinatorial maps, local isometries, nonpositive
curvature, CAT(0) cube complexes, the cubical metrics and hyperplanes are those
of PolyhedralAndCubicalComplexesDictionary; Layer 0 below states the parts this roadmap uses.
CATZeroSpacesPartII proves that the Euclidean metric of a CAT(0) cube complex is CAT(0),
which is the metric side of the theory. This roadmap does the combinatorial side and needs that
result only to compare the two. CoarseGeometryOfGroupsDictionary supplies hyperbolic groups, their
boundaries and quasiconvex subgroups, and Layer 0 states the results on them that this roadmap
uses, whose home is GromovHyperbolicGroups. FreeGroupsAndLimitGroups supplies the trees of
Bass–Serre theory as the one-dimensional examples. The roadmaps on special cube complexes, cubical
hierarchies, relative cubulation and the virtual specialness of hyperbolic groups build on this one.

Layer 0 states the basic theory of cube complexes and of hyperbolic groups that the later layers
use. Layer 1 develops median graphs. Layer 2 builds disc diagrams over cube complexes, the tool of
Sageev's proofs. Layer 3 proves the hyperplane theorems and that 1-skeleta of CAT(0) cube complexes
are median, and Layer 4 the converse, through cube completions. Layer 5 treats convex subcomplexes,
local isometries, convex hulls and the cubical barycentric subdivision. Layer 6 builds wallspaces
and Sageev's dual cube complex. Layer 7 studies group actions: fixed points, the Haagerup property
and codimension-one subgroups. Layer 8 makes walls in finitely generated groups and gives the
criteria for properness, local finiteness and finite dimension. Layer 9 cubulates hyperbolic groups:
Sageev's cocompactness, the Bergeron–Wise criterion and convex cores. Layer 10 gives the standard
examples.

## Conventions

- **Cube complexes.** A cube complex, its space with the weak topology, its cubes, vertices and
  1-skeleton graph, vertex links, combinatorial maps, immersions, coverings, combinatorial local
  isometries and automorphisms, nonpositive curvature (NPC: every vertex link simplicial and flag)
  and CAT(0) cube complexes (NPC and simply connected for the weak topology) are those
  of §§0.1–0.3 (`CubeComplex`,
  `CubeComplex.IsNonpositivelyCurved`, `CubeComplex.IsCAT0`). Cubes are unit cubes `[0,1]^k`. No
  finiteness, local finiteness or dimension bound is assumed unless a statement says so. The
  dimension of a cube complex is `CubeComplex.dimension`, valued in `ℕ∞`. "Local isometry" of cube
  complexes always means the combinatorial notion of that §6.3; the metric notion is that
  of CATZeroSpacesPartII §9.4.
- **The vertex graph and its metric.** For a cube complex X, `X⁰` is its set of vertices and the
  *vertex graph* `Γ(X)` is the simple graph on `X⁰` whose edges join the two ends of an edge of X
  (loops and multiple edges forgotten): `CubeComplex.vertexGraph`, the restriction to vertices of
  `CubeComplex.oneSkeleton` of §0.1. The *combinatorial distance* `d(x, y)` is the distance of
  `Γ(X)` (Mathlib `SimpleGraph.dist`), which is the ℓ¹ string metric `d₁` on vertices
  (PolyhedralAndCubicalComplexesDictionary §7.3). A *combinatorial geodesic* is a shortest edge
  path. The *interval* `I(x, y)` is the set of vertices `z` with `d(x, z) + d(z, y) = d(x, y)`, in a
  connected graph.
- **Hyperplanes and halfspaces.** Midcubes, hyperplanes (connected components of the midcube
  complex), dual edges, walls (classes of parallel edges), carriers and the pathologies of
  hyperplanes (self-intersection, one-sidedness, osculation) are those of §0.4. In a CAT(0) cube
  complex the two *halfspaces* of a hyperplane H are the two sets of vertices of the two components
  of `X ∖ H` (§3.1). A hyperplane *separates* two sets of vertices lying in its two halfspaces.
- **Convexity.** In a connected simple graph a set S of vertices is *convex* if `I(x, y) ⊆ S` for
  all `x, y ∈ S`. A subcomplex of a CAT(0) cube complex X (a union of
  cells, PolyhedralAndCubicalComplexesDictionary §2.1) is *convex* if it is the full subcomplex
  spanned by a convex vertex set, that is, the union of the cubes of X all of whose vertices lie in
  that set. "Convex" never means geodesic convexity for `d₂` in this roadmap; §5.1 compares the two.
- **Cubical actions.** A *cubical action* of a group G on a cube complex X is a homomorphism `ρ : G
  →* Equiv.Perm X.Space` whose values are combinatorial maps, as in §0.2; each `ρ g` is then an
  automorphism. A cubical
  action is *proper* if for some vertex x (equivalently every vertex, §7.1) and every `r ≥ 0` the
  set `{g | d(x, g x) ≤ r}` is finite (metric properness for `d` on vertices, as in Hruska–Wise,
  before Theorem 5.2), and *cocompact* if some compact subset K of `X.Space` has `⋃_g g K =
  X.Space`. It is *free* if no nontrivial element fixes a point of `X.Space`.
- **Groups and cosets.** For a subgroup H of G, a subset `S ⊆ G` is *H-finite* if it lies in a
  finite union `H f₁ ∪ ⋯ ∪ H fₙ` of right cosets, that is, in finitely many orbits of the action of
  H by left multiplication. Word metrics `d_P(g, h) = |g⁻¹h|_P` are left invariant and the edges of
  Cayley graphs are right multiplications by generators (CoarseGeometryOfGroupsDictionary §1.4).
  Statements about a finitely generated group G with a finite generating family P that use geodesic
  spaces use the Cayley realization `X_P` of §0.6, a proper geodesic space on
  which G acts geometrically, with `(G, d_P)` as its vertex set.
- **Hyperbolic groups and boundaries.** Hyperbolic groups, quasiconvex subgroups (`IsQuasiconvex P H
  K`), the Gromov boundary `∂G` and limit sets `ΛH` are those of CoarseGeometryOfGroupsDictionary
  §§3.2, 4.1–4.3 and 5.1 and of §0.7. For a subset `S ⊆ G`, its *limit set* `ΛS ⊆ ∂G` is the set of
  boundary points represented by a sequence of elements of S converging at infinity; for a subgroup
  it is `ΛH`.
- **Wallspaces.** Wallspaces are those of Hruska–Wise, §2.1 and Remark 2.3: a *wall* of a set X is a
  pair of subsets, its two closed halfspaces, whose union is X. They may intersect, and walls are
  indexed, so that equal pairs may occur as different walls unless they are genuine partitions
  (§6.2). A wallspace whose walls are partitions with no duplicates is a *space with walls* in the
  sense of Haglund–Paulin (HW, Remark 2.1). Nica, Definition 2.1, asks moreover that the trivial
  wall `{∅, X}` be one of the walls and that any two distinct points be separated by some wall.
- **Sources.** "HW" is Hruska–Wise, *Finiteness properties of cubulated groups* (arXiv:1209.1074v3),
  "BW" Bergeron–Wise, *A boundary criterion for cubulation* (arXiv:0908.3609v3), "Roller" Roller,
  *Poc sets, median algebras and group actions* (arXiv:1607.07747), "Nica" Nica, *Cubulating spaces
  with walls* (AGT 4, 2004), "Agol" Agol, *The virtual Haken conjecture* (arXiv:1204.2810), "AGM"
  Agol–Groves–Manning, *An alternate proof of Wise's malnormal special quotient theorem*
  (arXiv:1405.0726), "HW09" Hruska–Wise, *Packing subgroups in relatively hyperbolic groups*
  (arXiv:math/0609369). Theorem numbers are those of these versions. Sageev's 1995 theorems are
  cited through Roller §10, which states and uses them. "Proved here" means the route is written out
  in this README; it claims no novelty.

## Layer 0: cube complexes and hyperbolic groups

The later layers use the basic theory of cube complexes, whose home is
PolyhedralAndCubicalComplexesDictionary, and results on hyperbolic groups and their quasiconvex
subgroups, whose home is GromovHyperbolicGroups. This layer states the parts used, each section in
the generality of its subject and naming the roadmap and the layers whose subject it is.
`Suggested.lean` copies the definitions of §§0.1–0.3 from the `Suggested.lean` of
PolyhedralAndCubicalComplexesDictionary, and `IsHyperbolicWith`, `ConvergesAtInfinity`,
`BoundaryRel`, `GromovBoundary`, `GromovBoundary.mk`, `IsQuasiconvex`, `WordMetric` with its
word-metric instance, `WordMetric.ofGroup`, `IsHyperbolicWithGenerators` and `WordBoundary` from
that of GromovHyperbolicGroups, which takes those that CoarseGeometryOfGroupsDictionary owns from
CoarseGeometryOfGroupsDictionary.

### 0.1 Cube complexes

A *cube complex* (`CubeComplex`) is a family of unit cubes `[0,1]^k` (`unitCube`), with no bound
on k and indexed by a type of any universe, together with an equivalence relation on their disjoint
union that identifies no two distinct points of the relative interior (`cubeFaceInterior`) of one
face (`cubeFace`) of one cube, and that identifies the relative interiors of two faces only along
an isometry of those faces under which each point is identified with its image; two faces of one
cube may be glued. Its space `CubeComplex.Space` is the quotient, with the quotient (weak)
topology and the quotient map `CubeComplex.proj`; its dimension `CubeComplex.dimension`, in `ℕ∞`,
is the supremum of the dimensions of its cubes; its *vertices* (`CubeComplex.IsVertex`), *edges*
and *squares* are the images of the cubes of dimension 0, 1 and 2; its *1-skeleton graph*
(`CubeComplex.oneSkeleton`) joins two distinct vertices that are the ends of an edge; and its
*2-skeleton* `X²` is the union of its cubes of dimension at most 2 (HW08, Definition 2.1, with cubes
`[−1,1]^k`). The *product* `X × Y` has the products of the cubes of X with those of Y. X is *strict*
if every cube embeds and two cubes meet, if at all, in a face of each. A subcomplex L′ of a
simplicial complex L is *full* if every simplex of L whose vertices lie in L′ lies in L′, and L is
*flag* if every finite nonempty set of pairwise adjacent vertices spans a simplex (HW08, Definitions
2.1 and 2.9). Prove, or take from the sources cited:

- the images of the relative interiors of the faces of the cubes are the open cells of a CW
  structure on `X.Space` (Mathlib `Topology.CWComplex`) whose n-skeleton is the union of the cubes
  of dimension at most n (HW08, Definition 2.1, builds cube complexes as CW complexes); so the space
  is Hausdorff, every compact subset meets finitely many open cells (Tau Ceti
  `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`), and the inclusion of `X²` induces
  an isomorphism of fundamental groups at every vertex, paths compressing into the 1-skeleton and
  homotopies of paths into the 2-skeleton (Tau Ceti `TauCeti.exists_path_homotopic_skeletonLT`,
  `TauCeti.exists_homotopicRel_skeletonLT_finrank`);
- *attaching 2-cells*: if Y is obtained from a path-connected space X by attaching 2-cells along
  loops at a point x (Tau Ceti `TauCeti.TwoCellAttachment`), the inclusion induces a surjection
  `π₁(X, x) → π₁(Y, x)` (Tau Ceti `TauCeti.TwoCellAttachment.surjective_map_incl`) whose kernel is
  the normal closure of the classes of the loops: the relations half of van Kampen's theorem (Tau
  Ceti `TauCeti.ker_vanKampenLift`, `TauCeti.ker_vanKampenWideLift`), applied to a neighbourhood
  of X that retracts onto it and to neighbourhoods of the cells, whose open parts are simply
  connected (`TauCeti.TwoCellAttachment.isSimplyConnected_image_cell`);
- up to the choice of the index family, the cube complexes of dimension at most 2 are the Tau Ceti
  `TauCeti.PolygonalComplex`es all of whose faces have four sides, the 1-skeleton being a Tau Ceti
  `TauCeti.SerreGraph`; full subcomplexes of flag complexes are flag, and so are joins of flag
  complexes.

**Checks.**

- The one-square torus, one square with boundary word `a b ā b̄`, has one vertex, two edges and one
  square; its 1-skeleton graph has no edge, the two edges being loops, and its fundamental group is
  `⟨a, b | a b a⁻¹ b⁻¹⟩ ≅ ℤ²`, the square being a 2-cell attached to a wedge of two circles. It is
  not strict.
- The 4-cycle is a flag complex, and the boundary of a 2-simplex, three pairwise joined vertices
  spanning no 2-simplex, is not.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layers 3 and 4, and its statement
on attaching 2-cells to AlgebraicTopology, Layer 1.

*Needs:* Mathlib `EuclideanSpace`, `IsometryEquiv`, `Topology.CWComplex`, `FundamentalGroup`,
`Subgroup.normalClosure`; Tau Ceti `TauCeti.TwoCellAttachment`,
`TauCeti.TwoCellAttachment.surjective_map_incl`,
`TauCeti.TwoCellAttachment.isSimplyConnected_image_cell`, `TauCeti.ker_vanKampenLift`,
`TauCeti.ker_vanKampenWideLift`, `TauCeti.exists_path_homotopic_skeletonLT`,
`TauCeti.exists_homotopicRel_skeletonLT_finrank`, `TauCeti.PolygonalComplex`, `TauCeti.SerreGraph`,
`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`.

### 0.2 Vertex links and combinatorial maps

Let X be a cube complex. A *corner* at a vertex x is a cube with a vertex over x and a face of
positive dimension through that vertex (`CubeComplex.Corner`, with its face
`CubeComplex.Corner.face` and its *germs* `CubeComplex.Corner.germ`, the edges of the face at the
vertex). The *vertex link* `Link(x)` has one simplex for each corner at x, spanned by its germs; two
corners give the same simplex when an isometry of their faces matching their vertices identifies
each point with its image (`CubeComplex.CornerRel`; `CubeComplex.SpansGerms` says that a corner has,
up to this identification, a given set of germs). X is *simple* if every vertex link is a simplicial
complex. A *combinatorial map* `f : X → Y` (`CubeComplex.IsCombinatorialMap`) is a map of spaces
that carries each cube of X by an isometry onto a face of a cube of Y, compatibly with the quotient
maps; a cube of dimension k goes onto a face of dimension k. It induces maps of vertex links, and it
is an *immersion* if these are injective, a *covering* if they are isomorphisms, and, for simple X
and Y, a *local isometry* if it is an immersion and the image of every vertex link is a full
subcomplex (§0.1). A subcomplex is *locally convex* if its inclusion is a local isometry, and an
*automorphism* is a combinatorial map with a combinatorial inverse (HW08, Definitions 2.1 and 2.9).
A *cubical action* of a group G on X is a homomorphism `G →* Equiv.Perm X.Space` whose values are
combinatorial maps, hence automorphisms. Prove, or take from the sources cited:

- the vertices of `Link(x)` are the oriented edges starting at x;
- composites of combinatorial maps, immersions, coverings and local isometries are maps of the same
  kind, and coverings between simple cube complexes are local isometries;
- *covering spaces*: if `q : Y → X.Space` is a covering map (Mathlib `IsCoveringMap`), each cube of
  X, being convex, has exactly one lift through each point of Y over one of its points (Tau Ceti
  `IsCoveringMap.existsUnique_continuousMap_lifts_of_convex`); with these lifts as cubes Y is a cube
  complex, q is a covering in the sense above, and every homeomorphism g of Y with `q ∘ g = q` is an
  automorphism.

**Checks.**

- The one-square torus has as link of its vertex the 4-cycle on the germs `a, b, ā, b̄`; it is
  simple.
- Two squares glued along two consecutive edges are not simple: at the common corner the link has
  two vertices joined by two edges.
- The inclusion of the boundary 4-cycle of a square into the square is a combinatorial map and an
  immersion, and not a local isometry: at a corner the two germs of the 4-cycle span an edge of the
  link of the square and none of the link of the 4-cycle, so the image is not full.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layers 5 and 6, and its
definition of cubical actions to its Layer 7.

*Needs:* §0.1; Mathlib `IsCoveringMap`, `Equiv.Perm`, `MonoidHom`; Tau Ceti
`IsCoveringMap.existsUnique_continuousMap_lifts_of_convex`.

### 0.3 Nonpositively curved and CAT(0) cube complexes

A cube complex is *nonpositively curved* (NPC, `CubeComplex.IsNonpositivelyCurved`) if every vertex
link is a simplicial flag complex, and a *CAT(0) cube complex* (`CubeComplex.IsCAT0`) if it is NPC
and its space is simply connected (Mathlib `SimplyConnectedSpace`, which includes connectedness and
so nonemptiness) (HW08, Definition 2.1). No local finiteness or dimension bound is assumed. Read
through corners, NPC says that the germs of a corner in two distinct directions are distinct, that
two corners with the same germs give the same simplex, and that a finite nonempty set of germs any
two of which are germs of one corner is the set of germs of one corner. Prove, or take from the
sources cited:

- NPC cube complexes are simple; a simple cube complex with a local isometry to an NPC one is NPC,
  its vertex links being isomorphic to full subcomplexes of flag complexes (HW08, Lemma 2.11 (1));
- *products*: the vertex link of `(x, y)` in `X × Y` is the join of those of x and y, so products of
  NPC cube complexes are NPC, and products of CAT(0) cube complexes are CAT(0), a path or a homotopy
  of paths in the product lying in the product of two finite subcomplexes (§0.1);
- *universal covers*: a connected NPC cube complex X is locally path connected and semilocally
  simply connected, being a CW complex (§0.1), so it has a universal cover (Tau Ceti
  `TauCeti.UniversalCover`, a covering by `TauCeti.UniversalCover.isCoveringMap` and simply
  connected by `TauCeti.UniversalCover.simplyConnectedSpace`); with the lifted cubes of §0.2 it is a
  CAT(0) cube complex whose vertex links are those of X, on which `π₁(X, x)` acts freely by
  automorphisms.

**Checks.**

- The one-square torus is NPC, its link being a 4-cycle, and not CAT(0), its fundamental group
  being `ℤ²`; its universal cover is the square tiling of `ℝ²`.
- `∂[0,1]³` is simply connected and not NPC: its vertex links are empty triangles.
- Every 1-dimensional cube complex is NPC, its links being discrete; the infinite-valence star is a
  CAT(0) cube complex, and the one-edge loop is NPC and not CAT(0).

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layer 7.

*Needs:* §§0.1, 0.2; Mathlib `SimplyConnectedSpace`, `IsCoveringMap`; Tau Ceti
`TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`,
`TauCeti.UniversalCover.simplyConnectedSpace`.

### 0.4 Hyperplanes and their pathologies

Let X be a cube complex. A *midcube* of `[0,1]^k`, k ≥ 1, is the set where one coordinate is 1/2.
The midcubes of the cubes of X, glued as the faces of the cubes are, form a cube complex whose
connected components are the *hyperplanes* of X, each with its map to X. An edge is *dual* to the
hyperplane containing its midpoint, and the *carrier* `N(H)` of H is the union of the cubes having
a midcube in H. Two oriented edges are *elementarily parallel* if they are opposite edges of a
square with the same orientation; the classes of the equivalence relation they generate are the
*oriented walls*, and forgetting orientations gives the *walls*. The dual edges of a hyperplane
form a wall, and this is a bijection from hyperplanes to walls (HW08, Definitions 2.2 and 2.3). For
hyperplanes H, H₁ and H₂ (HW08, Definition 3.1, in the form by oriented walls that it states as
equivalent for two-sided hyperplanes, used here for every hyperplane):

- H *self-intersects* if it contains two midcubes of one cube, and is *embedded* otherwise;
- H is *two-sided* if its wall is the union of two distinct oriented walls, and *one-sided*
  otherwise;
- H₁ and H₂ *osculate* at `(v; e₁, e₂)`, for distinct oriented edges e₁ and e₂ starting at v that
  are not two edges of one square at v, if eᵢ is dual to Hᵢ; when H₁ = H₂ this is a
  *self-osculation*, *direct* if e₁ and e₂ lie in one oriented wall and *indirect* if e₁ and the
  reverse of e₂ do;
- H₁ ≠ H₂ *inter-osculate* if they cross, containing two midcubes of one cube, and osculate.

Prove: every midcube lies in exactly one hyperplane; osculation at `(v; e₁, e₂)` says that e₁ and e₂
are distinct vertices of `Link(v)` not joined by an edge (§0.2); a self-osculation of a two-sided
hyperplane is direct or indirect and not both.

**Checks.**

- In the square tiling the hyperplanes are the lines `x = m + 1/2` and `y = n + 1/2`, with the
  strips `[m, m + 1] × ℝ` and `ℝ × [n, n + 1]` as carriers.
- In the one-square torus the hyperplanes dual to a and b are embedded and two-sided and cross; each
  self-osculates indirectly, at `(v; a, ā)` and `(v; b, b̄)`, and none directly, and they do not
  inter-osculate, every germ of a being adjacent to every germ of b in the link.
- In the Klein-bottle square, one square with boundary word `a b a b̄`, the bottom and top edges
  make a parallel to ā, so the hyperplane dual to a is one-sided and directly self-osculates at
  `(v; a, ā)`.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layer 8.

*Needs:* §§0.1, 0.2; Mathlib `connectedComponent`.

### 0.5 Salvetti complexes and special cube complexes

The *Salvetti complex* `S_Γ` of a simple graph Γ has one cube `[0,1]^σ` for each finite clique σ of
Γ, the empty one included, the faces `x_s = 0` and `x_s = 1` of `[0,1]^σ` for `s ∈ σ` being both
glued to `[0,1]^(σ ∖ {s})` by forgetting `x_s`; it has one vertex v and one loop for each vertex of
Γ (HW08, §2.3, where it is `ART(Γ)`). A cube complex is *special* if it is NPC, every hyperplane is
embedded and two-sided, no hyperplane directly self-osculates and no two hyperplanes inter-osculate
(§0.4); for NPC complexes these are the conditions HW08, Definition 3.2, calls A-special. Prove, or
take from the sources cited:

- the vertices of the link of v are `s⁺` and `s⁻` for the vertices s of Γ, a set of them spanning a
  simplex exactly when their underlying vertices are distinct and form a clique; it is flag, so
  `S_Γ` is NPC (§0.3);
- the 2-skeleton of `S_Γ` is a wedge of circles indexed by the vertices of Γ with one square
  attached along a commutator of s and t for each edge `{s, t}`, so `π₁(S_Γ, v)` is the
  right-angled Artin group `A_Γ`, presented by the vertices of Γ with the commutators of adjacent
  ones as relators (§0.1), and its universal cover is a CAT(0) cube complex on which `A_Γ` acts
  freely by automorphisms (§0.3);
- `S_Γ` is special (HW08, Example 3.3 (2)): the edges of a cube carry distinct labels, the oriented
  wall of an oriented loop is that loop alone, and the hyperplanes of s and t cross exactly when s
  and t are adjacent, and osculate exactly when they are not.

**Checks.**

- For Γ one edge `{s, t}`, `S_Γ` is the one-square torus, special and not CAT(0) (§§0.3–0.4), with
  `π₁ = ℤ²`; for Γ with n vertices and no edge it is the rose with n petals, with free fundamental
  group of rank n.
- The Klein-bottle square is NPC and not special: the hyperplane dual to a is one-sided (§0.4).

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layer 9.

*Needs:* §§0.1, 0.3, 0.4; Mathlib `PresentedGroup`, `FundamentalGroup`.

### 0.6 Geometric actions, Cayley realizations and the Morse lemma

Let G be a group with a finite generating family P and word metric `d_P`
(CoarseGeometryOfGroupsDictionary §1.4). The *Cayley realization* `X_P` is the realization with
unit edges of the Cayley graph of P: vertices the elements of G, and one edge of length 1 joining g
and `g·(P i)` for each `g ∈ G` and each index i, the distance being the length of a shortest path.
Prove, or take from the sources cited:

- `X_P` is a proper geodesic metric space; its vertex set, with `d_P`, is isometrically embedded and
  `1/2`-dense, and G acts on `X_P` by left multiplication geometrically
  (CoarseGeometryOfGroupsDictionary §2.2); geodesics of `X_P` between vertices are edge paths
  reading geodesic words;
- *the Švarc–Milnor lemma* (DK18, Theorem 8.37): if G acts geometrically on a proper geodesic metric
  space X, then G is finitely generated, and for every finite generating family and every `x ∈ X`
  the orbit map `g ↦ g x` is a quasi-isometry (CoarseGeometryOfGroupsDictionary §1.2);
- *the Morse lemma* (DK18, Theorem 11.40): there is `D(L, A, δ)` such that in every δ-hyperbolic
  geodesic space each `(L, A)`-quasi-geodesic segment is at Hausdorff distance at most D from every
  geodesic with the same endpoints; in a proper δ-hyperbolic geodesic space every quasi-geodesic ray
  or bi-infinite quasi-geodesic is at Hausdorff distance at most D from a geodesic ray or a
  bi-infinite geodesic (DK18, Lemma 11.105);
- a subset Y of a geodesic space is *R-quasiconvex* if every geodesic between points of Y lies in
  the closed R-neighbourhood of Y (DK18, Definition 11.47); a subgroup H is quasiconvex in the sense
  of CoarseGeometryOfGroupsDictionary §4.2 iff it is a quasiconvex subset of `X_P` (DK18, Remark
  11.128), by the first item.

**Checks.**

- For `ℤ` with the family `(1)`, `X_P` is the line `ℝ`; for `ℤ²` with the standard basis, the orbit
  map of the translation action on `ℝ²` is `√2`-bi-Lipschitz from `d_P`, the `ℓ¹` metric.
- An infinite group acting trivially on a point acts isometrically and coboundedly, not properly,
  and its orbit map is no quasi-isometry: properness is needed in the Švarc–Milnor lemma.

This section belongs to GromovHyperbolicGroups, Layers 1 to 3.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 2.2, 3.1, 4.2; Mathlib `Group.FG`,
`ProperSpace`; Tau Ceti `TauCeti.SerreGraph`.

### 0.7 Boundaries and quasiconvex subgroups of hyperbolic groups

Let G be a hyperbolic group with a finite generating family P, `∂G` the Gromov boundary of
`(G, d_P)` with the topology of the bordification `G ⊔ ∂G` (CoarseGeometryOfGroupsDictionary §§3.2,
4.3), and, for `S ⊆ G`, `ΛS` the set of points of `∂G` that are limits of sequences in S
(Conventions). The *height* of a subgroup H is the largest n such that some n distinct left cosets
`g₁H, …, gₙH` have `g₁Hg₁⁻¹ ∩ ⋯ ∩ gₙHgₙ⁻¹` infinite, and 0 when H is finite (HW09, Definition
4.1). Prove, or take from the sources cited:

- *the boundary*: `∂G` is empty iff G is finite, and has otherwise two points or infinitely many
  (DK18, Lemma 11.130); two distinct points of `∂G` are the ends of a bi-infinite geodesic of `X_P`
  (DK18, Lemma 11.83); a quasi-isometry of proper geodesic hyperbolic spaces extends to a
  homeomorphism of their boundaries (DK18, Theorem 11.108), so an orbit map of a geometric action
  of G on a proper geodesic hyperbolic space Y identifies `∂G` with `∂Y`, G-equivariantly (§0.6);
- *limit sets*: `ΛS` is closed in `∂G`, the bordification being first countable, `Λ(gS) = gΛS`, and
  `ΛS` is empty when S is finite; for subgroups `H ≤ K`, `ΛH ⊆ ΛK` and ΛH is H-invariant;
- *elements of infinite order*: for g of infinite order, `n ↦ gⁿ` is a quasi-isometric embedding of
  `ℤ` in `(G, d_P)` (DK18, Remark 11.128), so by the Morse lemma (§0.6) `gⁿ` converges, as n tends
  to `+∞` and to `−∞`, to two distinct points `g^{+∞}` and `g^{−∞}` of `∂G`, which g fixes, and
  `Λ⟨g⟩ = {g^{+∞}, g^{−∞}}`;
- every subgroup of G is finite, virtually infinite cyclic or contains a nonabelian free subgroup
  (DK18, item 4 of the list after Problem 11.127); so every infinite subgroup contains an
  element of infinite order, and every torsion subgroup is finite;
- *convergence* (DK18, Theorem 11.132): if `∂G` has at least three points, G acts on
  the space of triples of distinct points of `∂G` properly discontinuously and with compact
  quotient, a uniform convergence action (CoarseGeometryOfGroupsDictionary §5.1);
- *quasiconvex subgroups*: a quasiconvex H is finitely generated and undistorted
  (CoarseGeometryOfGroupsDictionary §4.2); the intersections `H ∩ g₂Hg₂⁻¹ ∩ ⋯ ∩ gⱼHgⱼ⁻¹` are
  quasiconvex (Agol, Remark A.6); H has finite height (HW09, Lemma 4.4;
  Agol, Corollary A.33); and every bi-infinite geodesic of `X_P` with both ends in ΛH lies within a
  bounded distance of H (AGM, proof of Lemma 5.13).

**Checks.**

- For `ℤ`, `∂ℤ = {+∞, −∞}`, and `2ℤ` has the same limit set; for `D∞`, the reflections exchange the
  two boundary points while the translations, of infinite order, fix both.
- In `FreeGroup (Fin 2)`, `⟨a⟩` is quasiconvex with `Λ⟨a⟩ = {a^{+∞}, a^{−∞}}` and height 1, since
  `⟨a⟩ ∩ g⟨a⟩g⁻¹` is trivial for `g ∉ ⟨a⟩`; the normal closure N of a is not finitely generated,
  hence not quasiconvex, and has infinite height, being an infinite normal subgroup of infinite
  index: any number of distinct cosets `gN` have the intersection N of their conjugates.

This section belongs to GromovHyperbolicGroups, Layers 4 and 6 to 9.

*Needs:* §0.6; CoarseGeometryOfGroupsDictionary §§3.2, 4.1, 4.2, 4.3, 5.1; Mathlib `Subgroup`.

## Layer 1: median graphs

### 1.1 Median graphs and intervals

A connected simple graph Γ (Mathlib `SimpleGraph`, `SimpleGraph.Connected`) is a *median graph* if
for all vertices `x, y, z` the set `I(x, y) ∩ I(y, z) ∩ I(z, x)` has exactly one element, the
*median* `m(x, y, z)` (`IsMedianGraph`; Nica, Definition 3.1; Roller, introduction). Prove:

- median graphs are bipartite, and contain no induced `K_{2,3}`;
- intervals are finite (Nica, Lemma 3.2);
- `m` is symmetric, `m(x, x, y) = x`, and `m(m(x, y, z), y, w) = m(x, y, m(z, y, w))` for the median
  of a fixed `y`; with this operation the vertex set is a discrete median algebra (Roller §1; Nica,
  Definitions 3.3–3.4): every interval `[x, y] = {z | m(x, y, z) = z}` is finite;
- products: the box product of two median graphs (Mathlib `SimpleGraph.boxProd`) is median, with `m`
  computed coordinatewise; trees (Mathlib `SimpleGraph.IsTree`) are median, the median being the
  tree median of Tau Ceti `TauCeti/Combinatorics/Graph/Serre/Between.lean` transported along the
  simple graph of a tree;
- the *hypercube graph* `Q_n` on `Fin n → Bool` (adjacent when they differ in one coordinate) and
  the grid `ℤⁿ` (box power of the path on `ℤ`) are median, `m` being the coordinatewise majority,
  respectively median.

*Needs:* Mathlib `SimpleGraph.dist`, `SimpleGraph.Connected`, `SimpleGraph.boxProd`,
`SimpleGraph.IsTree`; Tau Ceti `TauCeti.SerreGraph.IsBetween`.

**Checks.**

- `K₃` is not median: it is not bipartite, and `I(x, y) ∩ I(y, z) ∩ I(z, x) = ∅` for its three
  vertices.
- `K_{2,3}` with parts `{a, b}` and `{x, y, z}` is not median: `x, y, z` have the two medians `a`
  and `b`.
- The 6-cycle is not median: its vertices `0, 2, 4` have `I(0, 2) ∩ I(2, 4) ∩ I(4, 0) = ∅`.
- In `Q_n`, the interval between `x` and its antipode is the whole vertex set.

### 1.2 Halfspaces and the Djoković–Winkler relation

Let Γ be a median graph. For an edge `uv` let `W(u, v) = {x | d(x, u) < d(x, v)}`. Two edges `uv`
and `u′v′` are in the *Djoković–Winkler relation*, `uv Θ u′v′`, if `d(u, u′) + d(v, v′) ≠ d(u, v′) +
d(v, u′)`. Prove (Bandelt–Chepoi, §2, for the statements; proved here, by the route through the
median below):

- `W(u, v)` and `W(v, u)` partition the vertex set and are convex; these sets are the *halfspaces*
  of Γ (`halfspace`);
- Θ is the equivalence relation generated by the relation "opposite edges of a 4-cycle"; the edges
  of a Θ-class form a perfect matching between the vertices of `W(u, v)` adjacent to `W(v, u)` and
  the vertices of `W(v, u)` adjacent to `W(u, v)`, and the class determines the pair
  `{W(u, v), W(v, u)}`;
- a shortest path crosses each Θ-class at most once, and `d(x, y)` is the number of halfspace pairs
  separating `x` from `y` (`IsMedianGraph.dist_eq_ncard_halfspaces`); a vertex `z` lies in `I(x, y)`
  exactly when no halfspace contains `z` and neither of `x, y`;
- `|I(x, y)| ≤ 2^{d(x, y)}`, a vertex of `I(x, y)` being determined by which of the `d(x, y)`
  separating halfspace pairs it lies on the `x` side of; in `Q_n` equality holds;
- the map `x ↦ σ_x = {halfspaces containing x}` embeds the vertices into the power set of the set of
  halfspaces, `σ_x Δ σ_y` has `2 d(x, y)` elements, and `σ_{m(x, y, z)}` is the set of halfspaces
  containing at least two of `x, y, z` (Roller, Theorem 2.7, that halfspaces separate points,
  and §2; Nica, Proposition 3.6).

Route: convexity of `W(u, v)` from the uniqueness of medians (for `x, y ∈ W(u, v)` and `z ∈ I(x,
y)`, compare `m(x, y, v)` and `m(x, y, u)`); the remaining items from convexity and the matching, as
in Roller §2 for discrete median algebras.

*Needs:* §1.1.

**Checks.**

- In a tree, the halfspaces are the vertex sets of the two components left after deleting an edge,
  and Θ is equality of edges.
- In `Q_n` there are `n` Θ-classes, the coordinate directions, and `W` is `{x | x_i = b}`.
- In `ℤ²` the Θ-classes are the columns and rows of parallel edges.

### 1.3 Convex sets, projections and the Helly property

Let Γ be a median graph. Prove (Roller §2; Bandelt–Chepoi, §2):

- a nonempty set of vertices is convex iff it is an intersection of halfspaces; the *convex hull*
  `hull S`, the least convex set containing S, is for nonempty S the intersection of the halfspaces
  containing S, and the hull of a finite set is finite;
- *projections*: for a nonempty convex set C and a vertex x there is a unique `π_C(x) ∈ C` with
  `π_C(x) ∈ I(x, c)` for every `c ∈ C`; the halfspaces separating x from `π_C(x)` are exactly those
  separating x from C;
- *separation*: a nonempty convex set and a vertex outside it are separated by a halfspace pair
  (Roller, Theorem 2.7), and so are two disjoint nonempty convex sets (Roller, Theorem 2.8;
  `IsMedianGraph.exists_separating_halfspace`);
- *Helly*: finitely many pairwise intersecting convex sets have a common vertex (Roller, Helly's
  Theorem 2.2); for three of them, the median of three pairwise intersection points lies in all;
- intervals `I(x, y)` are convex, and `I(x, y) = hull {x, y}`.

*Needs:* §§1.1–1.2.

**Checks.**

- In the 6-cycle, which is not median, the three paths `{0, 1, 2}`, `{2, 3, 4}`, `{4, 5, 0}` are
  convex and pairwise intersecting with empty intersection: the Helly property needs the median
  hypothesis.
- In `ℤ²`, the hull of `{(0, 0), (2, 1)}` is the rectangle `[0, 2] × [0, 1]`.
- Nonemptiness is needed for separation: `∅` and the whole vertex set are disjoint convex sets, and
  no halfspace pair separates them, since no halfspace `W(u, v)` contains v.

### Dependencies

Layer 1 uses Mathlib's simple graphs and Tau Ceti's betweenness in trees.

## Layer 2: edge paths and disc diagrams

### 2.1 Edge paths and combinatorial homotopy

Let X be a cube complex and `X²` the union of its cubes of dimension at most 2, a square complex,
which §0.1 identifies with a Tau Ceti
`TauCeti.PolygonalComplex` all of whose faces have four sides. Edge paths are paths of darts of the
1-skeleton graph (`TauCeti.SerreGraph`). Two edge paths are *combinatorially homotopic* if they are
related by insertions and deletions of backtracks `e ē` and by replacing two consecutive sides of a
square by the other two sides. Prove:

- every path in `X.Space` between vertices is homotopic rel endpoints to the realization of an edge
  path, and two edge paths are homotopic rel endpoints in `X.Space` iff they are combinatorially
  homotopic; so for connected X the face presentation of `X²` (Tau Ceti
  `PolygonalComplex.FacePresentation` for a spanning tree) is isomorphic to `π₁(X, x)`;
- X is simply connected iff it is connected and every closed edge path is combinatorially
  null-homotopic.

Route: cellular approximation for the CW structure of §0.1, compressing paths and homotopies into
`X²`, and the fundamental group of a space with 2-cells attached (§0.1) compared with Tau Ceti's
combinatorial form (`PolygonalComplex.facePresentationEquivQuotient`).

*Needs:* §0.1; Tau Ceti
`TauCeti.PolygonalComplex`, `PolygonalComplex.FacePresentation`,
`PolygonalComplex.facePresentationEquivQuotient`, `TauCeti.SerreGraph.Path`.

**Checks.**

- In the one-square torus the edge loop `a b ā b̄` is combinatorially null-homotopic (one square
  move and two backtracks), while `a` is not: its image in the face presentation `⟨a, b | [a, b]⟩`
  is a generator of `ℤ²`.

### 2.2 Disc diagrams and van Kampen's lemma

A *disc diagram* is a finite square complex D (a cube complex of dimension at most 2 with finitely
many cubes) whose space is contractible and admits a topological embedding in the plane
(`Topology.IsEmbedding` into `EuclideanSpace ℝ (Fin 2)`), together with a combinatorial map `D → X`.
Its *boundary path* is the closed edge path read around the frontier of the image of D in the plane
(Tau Ceti `TauCeti/Combinatorics/PolygonalComplex/Boundary.lean`, boundary darts and contours), and
its *area* is its number of squares. Prove *van Kampen's lemma*: a closed edge path in X is
combinatorially null-homotopic iff it is the boundary path of a disc diagram in X (Lyndon–Schupp,
Chapter V, §1, for presentation complexes; Sageev 1995, §4; Wise, *From riches to raags*, §2).

Route: from a combinatorial null-homotopy build the diagram one move at a time, attaching a square
or folding a backtrack along the boundary of the diagram already built, as in Lyndon–Schupp's proof;
conversely, removing a square adjacent to the boundary (or a spur) shortens a combinatorial
null-homotopy by induction on area.

*Needs:* §§0.1, 0.2, 2.1; Tau Ceti
`TauCeti/Combinatorics/PolygonalComplex/Boundary.lean`; Mathlib `ContractibleSpace`,
`Topology.IsEmbedding`.

**Checks.**

- A single square, mapped to a square of X, is a disc diagram of area 1 for the boundary path of
  that square; a single vertex is a disc diagram of area 0 for the constant path.

### 2.3 Dual curves and Sageev's reductions

In a disc diagram D, a *dual curve* is a hyperplane of D
(§0.4) realized as a curve in the plane: the concatenation
of the midsegments of the squares it meets. Prove (Sageev 1995, §4, as used in Roller §10; Wise,
*From riches to raags*, §2):

- every dual curve of a disc diagram is either an immersed arc with its two ends at midpoints of
  boundary edges or an immersed closed curve; its dual edges map into one wall of X;
- *reductions*: if X is NPC and D has minimal area among disc diagrams with a given boundary path,
  then no dual curve of D crosses itself or is closed, and two dual curves cross at most once. A
  diagram violating one of these contains a subdiagram (a monogon, a nonogon or a bigon) which the
  flag condition at the vertices of X lets one replace by a diagram of smaller area with the same
  boundary.

*Needs:* §§0.3, 0.4, 2.2.

**Checks.**

- In the square tiling, the disc diagram filling the boundary of an `m × n` rectangle has `m + n`
  dual curves, each an arc joining opposite sides, pairwise crossing at most once.

### Dependencies

Layer 2 uses §§0.1–0.4 and Tau Ceti's polygonal complexes. §2.3 uses §2.2, which uses §2.1.

## Layer 3: hyperplanes in CAT(0) cube complexes

### 3.1 Hyperplanes separate

Let X be a CAT(0) cube complex. Prove (Sageev 1995, Theorem 4.10, as stated in Roller §10, (i)):

- every hyperplane H of X (§0.4) is embedded and two-sided, and its image is a closed subset of
  `X.Space` whose complement has exactly two connected components;
- each edge dual to H joins the two components; the vertex sets of the components are the two
  *halfspaces* of H, and the dual edges of H are exactly the edges joining them;
- the carrier N(H) is the image of an embedding `H × [0, 1] → X` of cube complexes (the carrier
  immersion of Munro, PolyhedralAndCubicalComplexesDictionary §8.1, is injective; Mun25, Theorem
  2.1, cited there).

Route. Parity first: for a wall W and an edge path p, the number of edges of p in W, mod 2, is
unchanged by backtracks and square moves (a square has an even number of sides in each wall), so
by §2.1 it vanishes on closed edge paths, and W 2-colours the vertices. Then embeddedness and
two-sidedness by §2.3: a self-intersection or a one-sided dual edge in a minimal diagram for a loop
through the offending square gives a dual curve crossing itself. Connectedness of each side: paths
in `X ∖ H` are pushed off the carrier.

*Needs:* §§0.3, 0.4, 2.1, 2.3.

**Checks.**

- In the square tiling the hyperplane `x = 1/2` separates `{x < 1/2}` from `{x > 1/2}`.
- Simple connectivity is needed: in the one-square torus, which is NPC and not CAT(0), the
  complement of the hyperplane dual to `a` is connected (an open annulus).
- The infinite fan of unit edges: every hyperplane is the midpoint of one edge, with halfspaces the
  centre side and the leaf.

### 3.2 Combinatorial geodesics and hyperplanes

Let X be a CAT(0) cube complex. Prove (Sageev 1995, Theorem 4.13, and Roller §10, (ii)–(v)):

- a combinatorial geodesic crosses each hyperplane at most once, and every edge path between `x` and
  `y` crosses every hyperplane separating them; so `d(x, y)` is the number of hyperplanes separating
  x from y, and `z ∈ I(x, y)` iff no hyperplane separates z from `{x, y}`;
- *parallel transport*: if edges `xy` and `x′y′` are dual to one hyperplane with `x, x′` in one
  halfspace, every combinatorial geodesic from `x` to `x′` is one side of a ladder of squares whose
  other side is a combinatorial geodesic from `y` to `y′` (Roller §10, (iv));
- two hyperplanes dual to edges `e₁, e₂` at a common vertex cross iff `e₁, e₂` span a square
  (Roller §10, (v)); hyperplanes `H₁, …, H_k` dual to edges at a vertex pairwise cross iff those
  edges span a k-cube.

Route: the first item by §2.3 (a geodesic crossing H twice, closed up by a path in the carrier,
bounds a minimal diagram in which the two dual curves from H form a bigon or a nonogon), as in
Sageev's proof; the rest as in Roller §10, the last using the flag condition.

*Needs:* §§2.3, 3.1.

**Checks.**

- In the square tiling `d((0, 0), (2, 3)) = 5`, the number of lines `x = 1/2, 3/2` and `y = 1/2,
  3/2, 5/2` between them.
- In `[0,1]³` the three hyperplanes pairwise cross, matching the three edges at a corner spanning
  the cube.

### 3.3 The 1-skeleton is a median graph

Let X be a CAT(0) cube complex. Prove (Roller, Theorem 10.3, second half, and its proof (vi);
Chepoi, *Graphs of some CAT(0) complexes*, main theorem):

- the vertex graph `Γ(X)` is a median graph (`IsCAT0.isMedianGraph_vertexGraph`), whose halfspaces
  (§1.2) are the halfspaces of the hyperplanes of X and whose Θ-classes are the walls of X; the map
  from hyperplanes to halfspace pairs is a bijection;
- X is *special* in the sense of §0.5: hyperplanes are
  embedded and two-sided (§3.1), and no hyperplane self-osculates or inter-osculates (§3.2);
- the cubes of X are determined by their vertex sets: X is a strict cube complex (a cubical
  complex, §0.1), each cube spans a subgraph of `Γ(X)`
  isomorphic to some `Q_k`, and every such subgraph is spanned by a cube.

Route: medians exist by Roller's argument (vi) from §3.2, and are unique because two distinct
vertices are separated by a hyperplane (§3.2) and a median lies in every halfspace containing two of
the three points. The cube statement by §3.2's last item applied at a corner.

*Needs:* §§0.1, 0.5, 1.1–1.2, 3.1–3.2.

**Checks.**

- The square tiling has vertex graph `ℤ²`, and a tree its own graph.
- The one-square torus is special (§0.5, Checks), but its hyperplanes indirectly self-osculate
  (§0.4, Checks), which
  the second item excludes in a CAT(0) cube complex; so it is not CAT(0).

### Dependencies

Layer 3 uses §§0.1–0.5 and Layers 1–2.

## Layer 4: cube completions of median graphs

### 4.1 The cube completion

For a median graph Γ, its *cube completion* `K(Γ)` is the cube complex with one cube for each finite
vertex set spanning a subgraph isomorphic to a hypercube graph `Q_k`, glued along the faces spanned
by sub-hypercubes. Prove (Roller, Theorem 10.3, first half, with Propositions 10.1–10.2; Chepoi,
main theorem; Nica, §4):

- `K(Γ)` is a cube complex in the sense of §0.1, strict,
  with vertex graph Γ;
- it is NPC: its vertex links are simplicial, and flag because k edges at a vertex pairwise spanning
  squares span a k-cube. Route: the case `k = 3` is the cube condition of median graphs (the median
  of the three far corners of the squares completes the 3-cube, §1.1); induction on k, applying the
  case `k = 3` to the far corners of the `(k − 1)`-cubes;
- it is simply connected, so CAT(0) (`IsMedianGraph.exists_isCAT0`). Route: an edge loop lies in a
  finite convex set (§1.3), and the full subcomplex on a finite convex set of a median graph
  collapses to a point by removing, one halfspace at a time, a halfspace together with the carrier
  of its dual edges (Roller, Proposition 10.2).

*Needs:* §§0.1–0.3, 1.1–1.3, 2.1.

**Checks.**

- The cube completion of a tree is the tree, of `Q_n` the cube `[0,1]^n`, of `ℤ²` the square tiling.

### 4.2 The equivalence

Prove:

- for a CAT(0) cube complex X, the map `K(Γ(X)) → X` sending each cube to the cube spanned by its
  vertex set (§3.3) is an isomorphism of cube complexes (Roller, Theorem 10.3: `K = K_M`); so CAT(0)
  cube complexes and median graphs correspond, cube completion and the vertex graph being mutually
  inverse up to isomorphism;
- automorphisms of X correspond to graph automorphisms of `Γ(X)`, and cubical actions of G on X to
  actions of G on `Γ(X)` by graph automorphisms;
- the product of two CAT(0) cube complexes (§§0.1, 0.3) is
  the cube completion of the box product of their vertex graphs; its hyperplanes are the products of
  a hyperplane of one factor with the other factor.

*Needs:* §§0.1–0.3, 3.3, 4.1.

**Checks.**

- The 1-skeleton of `∂[0,1]³` is `Q₃`, a median graph, whose cube completion is `[0,1]³` and not
  `∂[0,1]³`: a complex is recovered from its 1-skeleton only when it is CAT(0) (`∂[0,1]³` is simply
  connected and not NPC).

### 4.3 Contractibility

Prove that a CAT(0) cube complex X is contractible for the weak topology (Mathlib
`ContractibleSpace`), of any dimension and not necessarily locally finite. Route: every compact
subset of `X.Space` meets finitely many open cells (Tau Ceti
`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`), so lies in the full subcomplex of a
finite convex vertex set (§1.3), which collapses to a point (§4.1); so every homotopy group is
trivial, and the map to a point is a weak homotopy equivalence from a space of CW type, hence a
homotopy equivalence (Whitehead's theorem, Tau Ceti
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`). Consequently the universal cover of a
connected NPC cube complex is contractible, and a connected NPC cube complex is aspherical (Tau Ceti
`TauCeti.IsAspherical`).

*Needs:* §§0.1, 0.3, 1.3, 4.1–4.2; Tau Ceti
`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`, `TauCeti.IsAspherical`,
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`; Mathlib `ContractibleSpace`.

**Checks.**

- The infinite fan and the product of two trees of infinite valence are contractible; the one-square
  torus is aspherical, with universal cover the square tiling.

### Dependencies

Layer 4 uses §§0.1–0.3 and Layers 1–3.

## Layer 5: convex subcomplexes and local isometries

### 5.1 Convex subcomplexes and carriers

Let X be a CAT(0) cube complex. Prove (proved here):

- a nonempty convex subcomplex is a CAT(0) cube complex, and its inclusion is a local isometry
  (§0.2); its hyperplanes are the nonempty intersections
  with hyperplanes of X;
- halfspaces, intervals and carriers of hyperplanes span convex subcomplexes; the carrier of H is
  isomorphic to the product of H with an edge (§3.1);
- the *combinatorial convex hull* of a set of vertices is the full subcomplex on its hull (§1.3);
- *comparison with the metric*: in finite dimension, a convex subcomplex is convex for `d₂`
  (by CATZeroSpacesPartII §9.4, its inclusion is a metric local isometry, and a connected subset
  whose inclusion is a local isometry into a CAT(0) space is convex, CATZeroSpacesPartII §7.1).

Route: a convex vertex set S spans an induced subgraph of `Γ(X)` with the distances of `Γ(X)` (the
geodesics between points of S stay in S), which is therefore median; every subgraph of it
isomorphic to some `Q_k` is spanned by a cube of X (§3.3), so the full subcomplex on S is the cube
completion of that subgraph (§4.2), CAT(0) by §4.1 when S is nonempty. Its vertex links are full in
those of X, since a cube of X at a vertex v of S whose edges at v end in S has all its vertices in
the hull of v and those ends. The other items follow from §§1.2–1.3 and 3.1–3.3.

*Needs:* §§0.2, 0.4, 1.2–1.3, 3.1–3.3, 4.1–4.2; CATZeroSpacesPartII §§7.1, 9.4.

**Checks.**

- In the square tiling the staircase edge path from `(0, 0)` to `(2, 2)` is not convex; its hull is
  the square `[0, 2]²`.
- The carrier of the hyperplane `x = 1/2` of the square tiling is the strip `[0, 1] × ℝ`.
- The empty subcomplex is convex and is not CAT(0), a CAT(0) cube complex being simply connected
  and so nonempty: the first item needs nonemptiness.

### 5.2 Projections onto convex subcomplexes

Let X be a CAT(0) cube complex and Y a nonempty convex subcomplex. Prove (proved here, the first
two items from the projections of §1.3 read through §3.3):

- the projection `π_Y` of §1.3 on vertices extends to a cellular retraction `X → Y` that maps each
  cube of X onto a cube of Y, by the orthogonal projection of the cube onto a face that collapses
  the directions of the hyperplanes not meeting Y, followed by an isometry of that face onto a cube
  of Y; it is 1-Lipschitz for `d`;
- for a second nonempty convex subcomplex Z, the hyperplanes meeting both Y and Z are those meeting
  `π_Y(Z)`, and the hyperplanes separating Y from Z number `d(Y, Z)`;
- *Helly*: finitely many pairwise intersecting convex subcomplexes have a common vertex; disjoint
  nonempty convex subcomplexes are separated by a hyperplane (Roller, Theorem 2.8).

*Needs:* §§1.3, 3.3, 5.1.

**Checks.**

- The projection of the square tiling onto the strip `[0, 1] × ℝ` sends `(x, y)` to `(min(max(x, 0),
  1), y)` on vertices.
- For X an edge and Y one of its ends, the retraction maps the edge onto the vertex Y: it is
  cellular and 1-Lipschitz, and it is not a combinatorial map, which would carry the edge
  isometrically onto an edge.

### 5.3 Local isometries

Let `φ : Y → X` be a local isometry of NPC cube complexes
(§0.2), with Y connected. Prove (proved here, by the route
below; the statement is due to Haglund–Wise, *Special cube complexes*; Agol, Definition 2.3, for
the notion):

- any lift `φ̃ : Ỹ → X̃` to universal covers (§0.3) is an
  isomorphism onto a convex subcomplex; in particular φ is injective on fundamental groups (`π₁(Y,
  y) → π₁(X, φ y)` is injective);
- a connected subcomplex of a CAT(0) cube complex whose inclusion is a local isometry is convex.

Coverings of NPC cube complexes are local isometries (§0.2),
so the first item applies to them.

Route: the image of a combinatorial geodesic of Ỹ is a local geodesic of X̃ in the sense that
consecutive edges never span a square of X̃ unless they do in Ỹ (fullness of links); a minimal disc
diagram (§2.3) between such a path and a combinatorial geodesic of X̃ with the same ends shows that
the path crosses no hyperplane twice, so it is a geodesic, and that the image of `Ỹ⁰` is convex.
This is the combinatorial analogue, in every dimension, of the metric
statement CATZeroSpacesPartII §7.1, which with §9.4 there gives the same conclusion in finite
dimension.

*Needs:* §§0.2, 0.3, 2.3, 3.2, 5.1; Mathlib
`FundamentalGroup.map`.

**Checks.**

- The one-edge loop `a` of the one-square torus is a local isometry (at the vertex, the germs `a`
  and `ā` are not adjacent in the link 4-cycle), injective on `π₁ = ℤ → ℤ²`; its lift is a line of
  the square tiling.
- The inclusion of the boundary 4-cycle of a square is an immersion and not a local isometry
  (§0.2, Checks), and indeed not injective on fundamental
  groups (`ℤ → 1`).

### 5.4 Bounded hulls of quasiconvex sets

Let X be a CAT(0) cube complex of finite dimension `D` and `Y ⊆ X⁰` a set of vertices that is
*R-quasiconvex*: every vertex of `I(a, b)` for `a, b ∈ Y` lies within `d`-distance R of Y. Prove
that every vertex of `hull Y` lies within distance `D·R` of Y
(`IsCAT0.exists_dist_le_of_mem_graphHull`; compare Haglund, *Finite index subgroups of graph
products*, the theorem cited as Theorem H in AGM, proof of Lemma 5.13, and Sageev–Wise, *Cores for
quasiconvex actions*).

Route (proved here). Let `x ∈ hull Y` and `p ∈ Y` nearest to x, `n = d(x, p)`. The n hyperplanes
separating x from p pairwise cross or are nested, and pairwise crossing families have at most D
members (§3.2). Grading the poset by the length of the longest chain ending at each element gives
antichains, so some chain has at least n/D elements (the easy half of Mirsky's theorem): at least
n/D of them form a nested chain `H₁, …, H_m`, `H_m` nearest to x. No hyperplane separates x from Y,
so some `y ∈ Y` lies on the side of `H_m` containing x, and hence on the x side of every `H_i`. The
median `μ = m(p, x, y)` lies in `I(x, y)`, hence (halfspaces are convex) on the x side of every
`H_i`, so `d(p, μ) ≥ m`; it lies in `I(p, y)`, hence within R of some `y′ ∈ Y`; and it lies in `I(p,
x)`, so `d(x, μ) + d(μ, p) = d(x, p) ≤ d(x, y′) ≤ d(x, μ) + R`. Thus `m ≤ d(μ, p) ≤ R` and `n ≤
D·R`.

*Needs:* §§1.2–1.3, 3.2–3.3; Mathlib `Finset`, `IsChain`, `IsAntichain`.

**Checks.**

- Finite dimension is needed. In the infinite cube, the cube completion of the graph on the finitely
  supported `x : ℕ → Bool` (a median graph), `Y = {0} ∪ {e_i}` is 1-quasiconvex, but no halfspace
  contains Y, so `hull Y` is everything, and `e₁ + ⋯ + e_n` is at distance `n − 1` from Y.
- `R = 0`: a convex Y is its own hull.

### 5.5 The cubical barycentric subdivision

For a cube complex X, its *cubical barycentric subdivision* `Ẋ` cuts each `k`-cube into `2^k` cubes
of half the side, rescaled to side 1 (PolyhedralAndCubicalComplexesDictionary §4.1, sides). Its
vertices are the barycentres of the cubes of X; two of them are joined when one cube is a
codimension one face of the other (Agol, §6). Prove:

- `Ẋ` is a cube complex with the same space and weak topology as X; it is NPC iff X is, and CAT(0)
  iff X is. The link of an original vertex is that of X; the link of the barycentre of a k-cube C,
  `k ≥ 1`, is the join of the boundary of the k-dimensional cross-polytope with the link of C in X,
  and a join of two flag simplicial complexes is flag;
- for X NPC, so that `Ẋ` is NPC by the first item (local isometries are maps between simple cube
  complexes, §0.2), each hyperplane H of X is the image of a
  subcomplex `Ḣ` of the subdivision of the midcube complex, and the map from the subdivided midcube
  complex `Ẇ` (the disjoint union of the subdivided immersed hyperplanes) to `Ẋ` is a local
  isometry. When H is embedded, `Ḣ` is a subcomplex of `Ẋ` whose inclusion is a local isometry;
- the union of all hyperplanes is the full subcomplex of `Ẋ` spanned by the barycentres of cubes of
  positive dimension. For X NPC, its inclusion is a local isometry only when no two hyperplanes
  cross: Agol §6 calls this union a locally convex subcomplex `Ẇ ⊂ Ẋ`, and the correct statement is
  the second item;
- *splitting*: for each vertex v of X, the *cubical polyhedron* `P(v)` of its vertex link (Agol,
  Definition 6.1) is the abstract star of v in `Ẋ`, with one cube for each corner of a cube of X at
  v, and it maps to `Ẋ` by a combinatorial map; cutting X along its hyperplanes gives `X∖∖W`, the
  disjoint union of the `P(v)`. For X NPC each `P(v)` is a CAT(0) cube complex. (The map `P(v) → Ẋ`
  need not be injective: for the one-edge loop, `P(v)` is an arc of two edges and its image is the
  whole subdivided circle.)

*Needs:* §§0.1–0.4, 3.1, 5.1.

**Checks.**

- The subdivision of a square is four squares around the centre, with link there a 4-cycle (the
  boundary of the 2-dimensional cross-polytope, joined with the empty link of the square).
- At the centre of a square the two midlines form a subcomplex whose link is four points, not full
  in the link 4-cycle of `Ẋ`: the union of crossing hyperplanes is not locally convex, while each
  midline separately is (its link, two opposite points of the 4-cycle, is full).

### Dependencies

Layer 5 uses §§0.1–0.4, Layers 1–4 and, for the metric comparison of §5.1, CATZeroSpacesPartII
§§7.1 and 9.4.

## Layer 6: wallspaces and Sageev's dual cube complex

### 6.1 Wallspaces

A *wallspace* (HW, §2.1 and Remark 2.3) is a nonempty set X with an indexed family of walls `W ↦
(H⁻_W, H⁺_W)`, `H⁻_W ∪ H⁺_W = X`, such that (1) for all `x, y` finitely many walls have `x` in `H⁻_W
∖ H⁺_W` and `y` in `H⁺_W ∖ H⁻_W`; (2) every `x` lies in `H⁻_W ∩ H⁺_W` (*betwixts* W) for finitely
many W; (3) two walls with the same unordered pair of halfspaces, both pairs being partitions, are
equal (`Wallspace`). A wall is *vacuous* if one of its halfspaces is empty. A wall *separates* `x,
y` when they lie in its two open halfspaces `H^±_W ∖ H^∓_W`; `#(x, y)` is the number of separating
walls. Two walls are *transverse* when all four intersections of their halfspaces are nonempty. A
group *acts* on a wallspace when it acts on X and permutes the walls compatibly with the halfspaces.
Define also *geometric wallspaces* (HW §2.2: a path connected metric space with a locally finite
family of closed connected subspaces each with exactly two complementary components) and
*subwallspaces* (HW, Definition 2.5).

Prove: `#` is symmetric and satisfies the triangle inequality on a wallspace of partitions
(Nica §2), and the walls of a geometric wallspace are transverse iff they intersect (HW, Lemma 2.4).

*Needs:* Mathlib `Set.Finite`, `Nat.card`.

**Checks.**

- `ℝ²` with the lines `x = m + 1/2` and `y = n + 1/2`, closed halfspaces, is a geometric wallspace
  in which a vertical and a horizontal wall are transverse and two vertical ones are not.
- HW, Remark 5.4: on `{x, y, z}` with the single wall `({x, z}, {y, z})`, `#(x, y) = 1` and `#(x, z)
  = #(z, y) = 0`, so `#` fails the triangle inequality when walls are not partitions.

### 6.2 The dual cube complex

For a wallspace X, a *0-cube* is an orientation choosing one closed halfspace `c(W)` of each wall W,
such that `c(W) ∩ c(W′) ≠ ∅` for all W, W′ and every `x ∈ X` lies in `c(W)` for all but finitely
many W (HW, Construction 3.2; `Wallspace.IsDualVertex`). Two 0-cubes are adjacent if they differ on
exactly one wall (`Wallspace.dualGraph`). Prove:

- the graph of 0-cubes is connected (HW, Proposition 3.8, which uses (3)) and median (Nica,
  Proposition 4.5, for spaces with walls; the general case by the same Boolean-median argument,
  Roller §4) (`Wallspace.isMedianGraph_dualGraph`). Its cube completion (§4.1) is the *dual cube
  complex* `C(X)`, a CAT(0) cube complex (HW, Theorem 3.7, Propositions 3.9–3.10);
- the hyperplanes of `C(X)` correspond to the nonvacuous walls of X (a 0-cube orients a vacuous wall
  towards X, HW, after Proposition 3.8), and two hyperplanes cross iff the walls are transverse; so
  the dimension of `C(X)` is the supremum of the sizes of finite families of pairwise transverse
  walls (HW, Corollary 3.13), and maximal cubes correspond to finite maximal families of pairwise
  transverse walls (HW, Proposition 3.14);
- *canonical cubes*: each `x ∈ X` determines the cube `c_x` of the walls it betwixts (HW, Definition
  3.6), a 0-cube `σ_x` when every wall is a partition, and the hyperplanes separating `c_x` from
  `c_y` are the walls separating x from y, so their number is `#(x, y)` (HW, proof of Theorem 5.2);
- *functoriality*: an action of G on X induces a cubical action on `C(X)`, `(g c)(g W) = g c(W)`,
  mapping `c_x` to `c_{gx}` (HW, Remark 3.11; Nica, Proposition 4.11).

*Needs:* §§1.1–1.3, 4.1–4.2, 6.1.

**Checks.**

- The wallspace of `ℝ²` in §6.1 has dual cube complex the square tiling.
- HW, Proposition 3.8, remark: two copies of the partition `({u}, {v})` of `{u, v}` violate (3), and
  the 0-cubes would form two components.
- For the walls of a tree (the two sides of each edge, on its vertex set) the dual is the tree.

### 6.3 Duality

Prove:

- for a CAT(0) cube complex X, the halfspaces of its hyperplanes make `X⁰` a space with walls whose
  dual cube complex is isomorphic to X, by `x ↦ σ_x` (Roller, §§4 and 10; Nica, Corollary 4.10); for
  a median graph Γ likewise with its halfspaces;
- the vertex embedding `x ↦ σ_x` of a space with walls into its dual is injective iff walls separate
  points (Nica, Proposition 4.8), and the dual of a space with walls X is the median hull of the
  image of `σ` (Nica, Proposition 4.9).

*Needs:* §§1.2, 3.3, 6.2.

**Checks.**

- For the vertex set of `ℤ²` with its halfspaces, the dual is the square tiling again.

### Dependencies

Layer 6 uses Layers 1, 3 and 4.

## Layer 7: group actions on CAT(0) cube complexes

### 7.1 Proper and cocompact cubical actions

Let G act cubically on a CAT(0) cube complex X (Conventions). Prove (proved here, by the reasons
given with each item):

- properness does not depend on the vertex; a proper action has finite stabilizers of cubes; a
  cocompact action has finitely many orbits of cubes, so X is finite-dimensional, and a cocompact
  action with finite vertex stabilizers is proper and X is then locally finite (the edges at a
  vertex v in one orbit `G e` are indexed by finitely many cosets of the stabilizer of v);
- for X locally finite, the action is proper and cocompact iff its restriction to the vertex graph
  `Γ(X)`, a proper geodesic metric graph, is geometric (CoarseGeometryOfGroupsDictionary §2.2); so
  by the Švarc–Milnor lemma (§0.6) G is finitely generated and
  quasi-isometric to `Γ(X)`;
- the stabilizer of a hyperplane H preserves its carrier, and in a cocompact action acts cocompactly
  on it (finitely many orbits of cubes, each with finitely many midcubes);
- the quotient of X by a free cubical action is an NPC cube complex with fundamental group G and
  universal cover X (§§0.2, 0.3), compact iff the action is
  cocompact.

*Needs:* §§0.2, 0.3, 0.6, 3.3, 4.2; CoarseGeometryOfGroupsDictionary §2.2.

**Checks.**

- `ℤ²` acting on the square tiling by translations is free, proper and cocompact, with quotient the
  one-square torus.
- `ℤ` acting trivially on a point is cocompact and not proper.

### 7.2 Fixed points and asphericity

Prove:

- *Roller's fixed point theorem* (Roller, Theorem 11.9): if a group acting cubically on a CAT(0)
  cube complex X has a bounded orbit of vertices, it preserves a finite cube, and so fixes its
  centre (`IsCAT0.exists_fixedPoint_of_bounded`); no dimension or finiteness hypothesis is needed;
- finite groups acting cubically on CAT(0) cube complexes fix a point; a group acting freely is
  torsion-free;
- for a free cubical action, the quotient NPC cube complex is a `K(G, 1)` (§4.3; Tau Ceti
  `IsAspherical`), finite-dimensional ones of dimension n give G geometric dimension, hence
  cohomological dimension `cd_R G`, at most n (FinitenessAndDualityOfGroups §§5.1–5.2, the quotient
  being a CW complex by §0.1), and compact ones a finite
  `K(G, 1)`, to which ClassifyingSpaces Layer 2 applies.

*Needs:* §§0.1, 1.3, 4.3, 7.1; ClassifyingSpaces Layer 2; FinitenessAndDualityOfGroups §§5.1–5.2;
Tau Ceti `TauCeti.IsAspherical`.

**Checks.**

- `ℤ/2` acting on `[0,1]` by `x ↦ 1 − x` fixes the midpoint and no vertex
  (PolyhedralAndCubicalComplexesDictionary §7.4, Checks), so fixed points are points of the space;
  its invariant finite cube is the edge.
- `ℤ` acting on the line by translations has unbounded orbits and no fixed point.

### 7.3 The Haagerup property

Prove (proved here, from the conditionally negative semidefinite kernel of Niblo–Reeves, *Groups
acting on CAT(0) cube complexes*, §3, Technical Lemma, part 1): a group G with a proper cubical
action on a CAT(0) cube complex has the Haagerup property (Tau Ceti `TauCeti.HasHaagerupProperty`)
(`IsCAT0.hasHaagerupProperty`). Route: fix a vertex x and let `f_g = 1_{σ_{gx}} − 1_{σ_x}`, a
finitely supported function on the set of halfspaces (§1.2), so an element of `ℓ²`. Then
`‖f_g − f_h‖² = |σ_{gx} Δ σ_{hx}| = 2 d(g x, h x)`, so on every finite subset of G the kernel
`ψ(g, h) = d(g x, h x)` is conditionally negative semidefinite (Tau Ceti
`Matrix.condNegSemidef_sq_norm_sub`); by Schoenberg's theorem (Tau Ceti
`Matrix.CondNegSemidef.posSemidef_cexp_neg_mul`), `g ↦ exp(−t d(x, g x))` is positive definite for
`t > 0`, normalized, tends to `1` pointwise as `t → 0`, and vanishes at infinity by properness.

*Needs:* §§1.2, 3.3, 7.1; Tau Ceti `TauCeti.HasHaagerupProperty`,
`Matrix.condNegSemidef_sq_norm_sub`, `Matrix.CondNegSemidef.posSemidef_cexp_neg_mul`.

**Checks.**

- Free groups (acting on their Cayley trees) and `ℤⁿ` (on the cubical tiling of `ℝⁿ`) have the
  Haagerup property.
- Properness is needed: `ℤ² ⋊ SL(2, ℤ)` acts cubically on a point and lacks the Haagerup property
  (Tau Ceti `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`), so it has no proper cubical
  action on any CAT(0) cube complex.

### 7.4 Codimension-one subgroups and essential actions

For a subgroup H of a group G, a subset `A ⊆ G` is *H-almost invariant* if `H A = A` and `A g Δ A`
is H-finite for every `g ∈ G`, and *H-proper* if neither A nor `G ∖ A` is H-finite. H has
*codimension one* (`e(G, H) ≥ 2`, the relative ends of Scott) if there is an H-proper H-almost
invariant subset (Roller §11, (End 1)–(End 3); `IsCodimensionOne`). For finitely generated G this
says that the coset graph `H\Cay(G, P)` has at least two ends (HW §2.4). A halfspace h of a CAT(0)
cube complex with a cubical action of G *cuts properly* if for every vertex x both `h ∩ G x` and
its complement in `G x` are unbounded, and is *essential* if it cuts properly and its orbit `G h`
is infinite; an action is essential if some halfspace is (Roller §11, (i)–(iii) before
Proposition 11.1; Roller's (i) asks this for some x and adds that it then holds for every x, which
fails, as a Check below shows, while his proof of Proposition 11.18 uses it for every x). An
essential halfspace need not be *deep* (orbit points in h arbitrarily far from its complement): in
Roller's Example 11.2 (ii) every orbit point in the essential halfspace is at distance 1 from its
complement. Prove:

- (Roller, Theorem 11.5) G has a subgroup of codimension one iff it admits an essential cubical
  action on a CAT(0) cube complex, in the sense just defined; the stabilizer of an essential
  halfspace has codimension one, and from a codimension-one subgroup H the construction gives a
  halfspace whose stabilizer contains H with finite index. Route: from A, the wallspace on G with
  walls `{gA, G ∖ gA}`, `g ∈ G` (§6.1), and its dual (§6.2) (Sageev's construction); conversely, `A
  = {g | g x ∈ h}` for a vertex x;
- (Roller, Theorem 11.6) for finitely generated G, G has a subgroup of codimension one iff it acts
  cubically on a CAT(0) cube complex with an unbounded vertex orbit, equivalently (§7.2) without a
  fixed point (`IsCAT0.exists_isCodimensionOne_of_unbounded`, from the action to the subgroup);
- a codimension-one subgroup H of G gives a cubical action without fixed point
  (`IsCodimensionOne.exists_cubicalAction`): an essential halfspace cuts properly, so vertex orbits
  are unbounded, and a fixed point would bound them (§7.2).

*Needs:* §§3.1, 6.1–6.2, 7.2; Mathlib `Set.symmDiff`.

**Checks.**

- `ℤ` with `H = 1` and `A = ℕ`: the dual is the line with `ℤ` acting by translations.
- `ℤ × 0` in `ℤ²` has codimension one, with `A = ℤ × ℕ`; its dual is a line on which `ℤ²` acts
  through the second coordinate.
- A finite group has no codimension-one subgroup (every subset is H-finite), and a subgroup of
  finite index has codimension zero for the same reason.
- Unboundedness at one vertex does not suffice. Let `ℤ² × ℤ` act on the product of the star with
  centre c and leaves `ℓ_q`, `q ∈ ℤ²`, with the line, `(q, n)` sending `(ℓ_p, m)` to
  `(ℓ_{p+q}, m + n)` and `(c, m)` to `(c, m + n)`. The halfspace `h = {ℓ_0} × ℤ` has an infinite
  orbit, and both parts of the orbit of `(ℓ_0, 0)` are unbounded, but the orbit of `(c, 0)` misses
  h, so h does not cut properly. Its stabilizer `0 × ℤ` is normal with one-ended quotient `ℤ²`, so
  it does not have codimension one: with "some vertex" in the definition, the first item above
  would fail.

### 7.5 Combinatorial semisimplicity

An automorphism g of a CAT(0) cube complex X has an *inversion* along a hyperplane H if g exchanges
the two halfspaces of H; it acts *without inversion* if it has no inversion, and *stably without
inversion* if every power `gⁿ`, `n ≥ 1`, acts without inversion. Its *combinatorial translation
length* is `δ(g) = min d(x, g x)` over the vertices x. It is *combinatorially elliptic* if it fixes
a vertex, and *combinatorially hyperbolic* if it is not elliptic and preserves a bi-infinite
combinatorial geodesic, an *axis*, on which it acts as a nontrivial translation (Haglund,
*Isometries of CAT(0) cube complexes are semi-simple*, Definitions 3.1, 3.3 and 4.1). No dimension
or finiteness hypothesis is made. Prove:

- (Haglund, Lemma 4.2) every automorphism of X acts without inversion on the cubical subdivision `Ẋ`
  (§5.5), so every automorphism of X acts stably without inversion on `Ẋ`;
- (Haglund, Lemma 6.1) if g acts stably without inversion and `d(p, g p) = δ(g)`, then `d(p, gⁿ p) =
  n δ(g)` for every `n ≥ 0`;
- (Haglund, Theorem 1.4) an automorphism acting stably without inversion is combinatorially elliptic
  or combinatorially hyperbolic; in the hyperbolic case there is an axis through every vertex of
  minimal displacement, g translates every axis by `δ(g)`, and `δ(gⁿ) = n δ(g)` (Haglund,
  Proposition 5.1 and Corollary 5.2);
- consequently every automorphism of X fixes a vertex of `Ẋ` or has an axis in `Ẋ`;
- (Haglund, Theorem 1.5) if a finitely generated group Γ contains an element a such that `⟨a⟩` is
  distorted in Γ, then `⟨a⟩` fixes a point in every cubical action of Γ on a CAT(0) cube complex; so
  Γ has no proper cubical action on a CAT(0) cube complex, for instance `BS(m, n) = ⟨a, b | b aᵐ b⁻¹
  = aⁿ⟩` with positive `m ≠ n` (Haglund, Theorem 1.3).

Route, following Haglund. For Lemma 6.1, take a counterexample with n minimal and let
`γ = γ₀ γ₁ ⋯ γ_{n−1}` be the concatenation of the translates `γᵢ = gⁱ γ₀` of a combinatorial
geodesic `γ₀` from p to `g p`. By minimality of n, a hyperplane H crossing γ twice crosses `γ₀` and
`γ_{n−1}` once each and nothing in between (§3.2). Choosing H with the shortest middle subpath, that
subpath lies in the carrier of H, which is convex with a reflection exchanging its two sides
(§§3.1, 5.1). Reflecting it produces a vertex q adjacent to p, across a hyperplane K, with
`d(q, g q) = δ(g)` and `d(q, g^{n−1} q) = (n − 1) δ(g)`. Following K through these geodesics shows
that `g^{n−1}` has an inversion along K, which is excluded. Theorem 1.4 follows: the translates of
`γ₀` form an axis. For Theorem 1.5, pass to `Ẋ`. If a fixes no vertex there, then `δ(aⁿ) = n δ(a)`
with `δ(a) ≥ 1`, so `d(x, aⁿ x)` grows linearly in n, while distortion of `⟨a⟩` gives elements `aⁿ`
of word length `o(n)`, whose displacement of x is `o(n)` because orbit maps are Lipschitz.

*Needs:* §§3.1, 3.2, 5.1, 5.5, 7.1.

**Checks.**

- The flip of an edge has an inversion and fixes no vertex: it is neither elliptic nor hyperbolic
  (Haglund, Example 3.4). In the subdivision it fixes the midpoint.
- The rotation of order 4 of a square acts without inversion, its square has an inversion along both
  midlines, and it fixes no vertex: "stably" cannot be dropped (Haglund, after Lemma 6.1).
- The glide reflection `(x, y) ↦ (x + 1, 1 − y)` of the square tiling has an inversion along `y =
  1/2` and has no axis in the square tiling. In `Ẋ` the line `y = 1/2` is an axis, with translation
  length 2.
- Finite dimension is not needed: in Haglund's Example 3.2 (after Souche), an automorphism of an
  infinite-dimensional CAT(0) cube complex has CAT(0) translation length 0 and no fixed point, yet
  it is combinatorially hyperbolic with `δ = 1`.

### 7.6 Essential cores, flipping and rank rigidity

Let X be a finite-dimensional CAT(0) cube complex and Γ a group acting on it cubically. A halfspace
h is *Γ-deep* if it contains points of a vertex orbit arbitrarily far from its hyperplane, and
*Γ-shallow* otherwise. A hyperplane is *Γ-essential* if both its halfspaces are Γ-deep, and the
action is *essential in the sense of Caprace–Sageev* if every hyperplane is Γ-essential
(Caprace–Sageev, *Rank rigidity for CAT(0) cube complexes*, §§3.3–3.4). This differs from the
essential actions of §7.4. A *Γ-flip* of a halfspace h is an element γ with `h* ⊊ γ h`, where `h*`
is the complementary halfspace.

Fixed points at infinity are taken in the visual boundary `∂X` of the CAT(0) space `(X, d₂)`
(CATZeroSpacesPartII §§9.4 and 12.1). A *contracting isometry* is a hyperbolic isometry of `(X, d₂)`
(CATZeroSpacesPartII §10.1) with an axis λ such that the nearest-point projections to λ
(CATZeroSpaces §3.3) of the balls disjoint from λ have uniformly bounded diameter, one bound serving
for all of them (Caprace–Sageev, §1.1). A contracting isometry is *rank one*: none of its axes
bounds a flat half-plane (Caprace–Sageev, §1.1).

Prove (Caprace–Sageev):

- (Proposition 3.2) a hyperplane is Γ-essential iff some element of Γ *skewers* it, mapping one of
  its halfspaces properly into itself;
- (*essential core*, Caprace–Sageev, §3.2 and Proposition 3.5, corrected) the *Γ-essential core* Z
  of X is the restriction quotient `X(Ess(X, Γ))`: the CAT(0) cube complex dual (§6.2) to the
  wallspace on the vertices of X whose walls are the Γ-essential hyperplanes, with the induced
  action of Γ, which is essential, and the Γ-equivariant *restriction quotient map* `X → Z` sending
  a vertex to its orientation of these walls (§6.3). Suppose that Γ has finitely many orbits of
  hyperplanes or fixes no point of `∂X`. Then there is a nonempty Γ-invariant convex subcomplex Y of
  X with no Γ-half-essential hyperplanes (one Γ-deep and one Γ-shallow halfspace), obtained by
  pruning, and Y is Γ-equivariantly the product `Z × C` of the essential core with a bounded CAT(0)
  cube complex C, the restriction quotient to the Γ-trivial hyperplanes. Z is unbounded iff Γ fixes
  no point of X. Z need not embed in X as a Γ-invariant convex subcomplex, contrary to the last
  sentence of Caprace–Sageev, Proposition 3.5 (and Proposition 3.12 (iii)); see the Checks. The
  route is their pruning argument, read through to the product decomposition of Remark 3.4 that its
  proof reaches;
- (*flipping lemma*, Theorem 4.1) if a halfspace h has no Γ-flip, then Γ fixes a point of the visual
  boundary of h* or h is Γ-shallow; so if the action is essential and Γ fixes no point of `∂X`,
  every halfspace has a Γ-flip;
- (*double skewering lemma*, introduction) if the action is essential and Γ fixes no point of `∂X`,
  then for halfspaces `d ⊆ h` there is `γ ∈ Γ` with `γ h ⊊ d`;
- (*rank rigidity*, Theorem A and Theorem 6.3) if Γ fixes no point of `X ∪ ∂X`, there is a
  Γ-invariant convex subcomplex Y of X that is either a product of two unbounded cube subcomplexes
  or on which some element of Γ acts as a contracting isometry. If the action is essential and Γ
  fixes no point of `∂X`, then either X is a product of two cube subcomplexes or every hyperplane of
  X is skewered by a contracting isometry in Γ. When X is locally finite and Γ acts cocompactly, the
  same conclusion holds even if Γ fixes a point of `∂X`.

The first statement of rank rigidity follows from the corrected essential core and the second
statement applied to Z (proved here; Caprace–Sageev deduce it from the embedding). Here `∂Z = ∂Y ⊆
∂X` because C is bounded, so Γ fixes no point of `∂Z`. A product decomposition of Z gives one of `Y
= Z × C` into two unbounded factors. An element acting on Z as a contracting isometry with axis λ
fixes a point c of the bounded CAT(0) space C and acts on Y with axis `λ × {c}`. Projections to that
axis differ from those in Z by at most the diameter of C, so the element is contracting on Y.

The double skewering lemma follows from two flips: flip d to get g with `g h* ⊆ g d* ⊆ d`, then flip
`g h*`.

*Needs:* §§3.2, 5.1, 5.2, 6.2, 7.4, 7.5; CATZeroSpacesPartII §§9.4, 10.1, 10.2, 12.1;
and CATZeroSpaces §3.3.

**Checks.**

- `FreeGroup (Fin 2)` acting on its Cayley tree: every hyperplane is essential, no boundary point is
  fixed, and every element of infinite order is a contracting isometry.
- The right-angled Coxeter group of the 4-cycle, `D∞ × D∞`, acting on the square tiling (§10.5):
  essential without fixed point at infinity, and the tiling is the product of two lines.
- The essential core does not embed equivariantly: `ℤ/2 × ℤ` acts on the strip `[0, 1] × ℝ`, the
  factor `ℤ/2` by `(x, y) ↦ (1 − x, y)` and `ℤ` by vertical unit translations. The action is proper
  and cocompact, the vertical hyperplane is Γ-trivial and the horizontal ones are Γ-essential, so
  the essential core is a line. The strip is the product of that line with an edge, but no line of
  the strip is invariant, since the flip exchanges its two boundary lines.
- Fixed points at infinity matter: `ℤ` acting on the line by translations is essential, fixes both
  ends, and has no flip of the halfspace `[0, ∞)`. In the fixator of an end ξ of a regular tree,
  which is essential, two nested halfspaces, the larger one containing ξ and the smaller not, are
  not skewered by a common element (Caprace–Sageev, after the double skewering lemma).

### Dependencies

Layer 7 uses §§0.1–0.3 and 0.6, Layers 1, 3, 4, 5 and 6, ClassifyingSpaces Layer 2 and
FinitenessAndDualityOfGroups §§5.1–5.2 for §7.2, the metric theory
of CATZeroSpacesPartII and CATZeroSpaces §3.3 for §7.6, and the cited Tau Ceti material.

## Layer 8: walls in finitely generated groups

### 8.1 H-walls and the wallspace of a group

Let G be finitely generated and H a subgroup. An *H-wall* is a pair `{U, V}` of subsets of G with `U
∪ V = G`, preserved by H as an unordered pair (an element may swap U and V), with `U ∩ V` H-finite,
and with U and V of `Ḧ`-finite frontier in the Cayley graph, `Ḧ` being the subgroup of index at most
two of H preserving U (HW, Definition 2.10; `IsHWall`). For subgroups `H₁, …, H_k` with chosen
`H_i`-walls, the translates `g{U_i, V_i}` indexed by `(i, g{U_i, V_i})` form a G-wallspace on G (HW,
Definition 2.11, and the verification after it). Prove:

- that verification: conditions (1)–(3) of §6.1 hold, after discarding repeated genuine partitions;
- the stabilizer of a nonvacuous H-wall is commensurable with H (HW, after Definition 2.10);
- an H-proper H-almost invariant set A gives the H-wall `{A, G ∖ A}`; conversely, for a nonvacuous
  H-wall `{U, V}` that is a partition into two sets neither of which is H-finite, U is an `Ḧ`-proper
  `Ḧ`-almost invariant set, so `Ḧ` has codimension one (HW, Remark 2.12, with §7.4), and so does H
  when no element of H exchanges U and V.

*Needs:* §§6.1–6.2, 7.4; CoarseGeometryOfGroupsDictionary §1.4.

**Checks.**

- `G = ℤ`, `H = 1`, `{ℕ, ℤ ∖ ℕ}`: a wall whose translates give the line as dual complex.
- In a closed surface group, the two sides of the axis of a simple closed curve's lift give an
  H-wall for the cyclic subgroup H of the curve.
- `Ḧ` cannot be replaced by H. In `D∞ = ⟨s, t | s², t²⟩` with generators s and t the Cayley graph
  is a line; number its vertices so that 1 is at 0 and s at 1. Left multiplication by s is the
  reflection `k ↦ 1 − k`, so for `H = ⟨s⟩` the partition `{k ≥ 1}`, `{k ≤ 0}` is an H-wall with
  `Ḧ = 1`, and neither side is H-finite. Yet H does not have codimension one: an H-almost invariant
  set has finite boundary in the line, and as `sA = A` it cannot differ from a ray by a finite set,
  so it is finite or cofinite. `Ḧ = 1` has codimension one, `D∞` having two ends.

### 8.2 Properness

Let G act on a wallspace X. Prove:

- (HW, Theorem 5.2) if X is a metric space with a metrically proper action and `#(x, g x) → ∞` as `g
  → ∞` for some x (in particular under Linear Separation, `#(x, y) ≥ κ d(x, y) − ε`), then G acts
  properly on `C(X)`; for the wallspace of §8.1 on G, the condition is `#(1, g) → ∞`;
- (HW, Theorem 5.5, *axis separation*) if an element g of infinite order is cut by a wall W, in the
  sense that `W ≠ gⁿW` for `n ≠ 0` and `U ∩ gⁿU` and `V ∩ gⁿV` are nonempty for all n, and g fixes a
  0-cube of `C(X)`, then X has an infinite family of pairwise transverse walls; so if `C(X)` is
  finite-dimensional, an element cut by a wall fixes no 0-cube.

*Needs:* §§6.2, 7.1.

**Checks.**

- For `G = ℤ²` with the single `ℤ × 0`-wall `{ℤ × ℕ, ℤ × (ℤ ∖ ℕ)}`, the dual is a line on which `ℤ ×
  0` acts trivially: `#((0, 0), (n, 0)) = 0`, the hypothesis of the first item fails, and the action
  is cocompact and not proper. Adding the `0 × ℤ`-wall gives the square tiling and a proper action.

### 8.3 Local finiteness, bounded packing and finite dimension

Let G be a countable group with a proper left-invariant metric d (every ball finite; a word metric
when G is finitely generated). Two subsets are *D-close* if some two of their points are at distance
less than D, and a subgroup H has *bounded packing* in G if for each D there is k such that any
family of pairwise D-close distinct left cosets of H has at most k members (HW, Definition 3.26;
HW09, Definition 2.1). Since `gH` and `g′H` are D-close exactly when `g⁻¹g′ ∈ H B H` for the finite
ball B of radius D about 1, this says without a metric (`HasBoundedPacking`): for every finite
`F ⊆ G` there is k such that any family of distinct left cosets `gᵢH` with `gᵢ⁻¹gⱼ ∈ H F H` for all
`i ≠ j` has at most k members. Prove:

- the general lemmas of HW09 §2: bounded packing does not depend on the proper left-invariant metric
  (HW09, Lemma 2.2); finite-index subgroups have bounded packing (Lemma 2.3); for `H ≤ K ≤ G`,
  bounded packing of H in G implies it in K, and bounded packing of H in K and of K in G implies it
  of H in G (Lemma 2.4); bounded packing is a commensurability invariant, and for K of finite index
  in G, `H ∩ K` has bounded packing in K iff H has it in G (Proposition 2.5); finite subgroups have
  bounded packing (Corollary 2.6); an intersection of two subgroups with bounded packing has bounded
  packing (Proposition 2.7); for `1 → N → G → Q → 1` and `H ≤ G` with image `H̄`, `H̄` has bounded
  packing in Q iff `HN` has it in G (Lemma 2.8), so normal subgroups, and hence subnormal subgroups,
  have bounded packing (Corollaries 2.9 and 2.15); bounded packing is invariant under conjugation;
- (HW09, Theorem 2.12) every subgroup of a countable virtually nilpotent group has bounded packing.
  Route (HW09's proof): by Proposition 2.5 reduce to N nilpotent and induct on the length of the
  lower central series. With Z the centre, the image of H has bounded packing in `N/Z` by induction,
  so `HZ` has it in N (Lemma 2.8); H is normal in `HZ` because Z is central, so has bounded packing
  there (Corollary 2.9); conclude by Lemma 2.4;
- (HW, Theorem 5.7) for a metric wallspace without vacuous walls in which balls are crossed by
  finitely many walls, `C(X)` is locally finite iff compact sets are separated from far walls
  (compact–wall separation, HW, Definition 5.6);
- (HW, Theorem 3.30) if G acts on a wallspace with finitely many orbits of walls and of pairs of
  transverse walls, and wall stabilizers have bounded packing, then `C(X)` is finite-dimensional;
  with finitely many orbits of osculating pairs it is moreover uniformly locally finite; in
  particular (HW, Corollary 3.31) the dual of finitely many `H_i`-walls with `H_i` finitely
  generated of bounded packing is finite-dimensional;
- (HW, Theorem 3.32) a hyperplane stabilizer of a uniformly locally finite CAT(0) cube complex with
  a cubical action of a finitely generated group has bounded packing.

*Needs:* §§6.2, 7.1, 8.1.

**Checks.**

- Finite-index subgroups and the trivial subgroup of a finitely generated group have bounded packing
  (a ball of radius D meets boundedly many cosets).
- In `FreeGroup (Fin 2)`, the infinitely generated kernel of the map onto `ℤ` sending both
  generators to 1 is normal, so has bounded packing: bounded packing does not need finite generation
  or quasiconvexity.

### Dependencies

Layer 8 uses Layers 6 and 7 and CoarseGeometryOfGroupsDictionary §1.4.

## Layer 9: cubulating hyperbolic groups

`G` is a hyperbolic group with a finite generating family P, acting on its Cayley realization `X_P`
(§0.6).

### 9.1 Sageev's cocompactness

Prove:

- (HW09, Theorem 4.8; Sageev 1997, as stated in HW after Definition 3.26) quasiconvex subgroups of G
  have bounded packing. Route (HW09's proof): induct on the height of H, which is finite
  (§0.7); height 0 means H finite (§8.3). For height `n > 0`, translate a
  pairwise D-close family to contain H; the cosets meeting the D-neighbourhood of H lie in boundedly
  many H-orbits, and the cosets in the orbit `H(gH)` correspond bijectively to the left cosets in H
  of `K = H ∩ gHg⁻¹`, which is quasiconvex (§0.7) of height in H less than n
  (HW09, Lemma 4.2). Two of these cosets that are D-close in G give left cosets of K that are
  D′-close in H: thin triangles with sides near H and the two cosets give a point near both,
  neighbourhoods of two cosets meet within bounded distance of the intersection of their conjugates
  (HW09, Lemma 4.5), and H is undistorted (§0.7). The induction hypothesis
  for K in H then bounds the family;
- (HW, Lemma 7.3) for finitely many `κ`-quasiconvex subgroups and `D ≥ 0` there is `M(D, δ, κ)` such
  that any family of pairwise D-close left cosets of them has a common point within M of each;
  route: bounded packing bounds the size of the family, and a family of n pairwise D-close
  quasiconvex subsets of a δ-hyperbolic space has a point within `M(n)` of all of them
  (Niblo–Reeves, as recalled in HW after Lemma 7.3);
- (HW, Lemma 7.2) if G acts on a wallspace with finitely many orbits of families of pairwise
  transverse walls, it acts cocompactly on the dual;
- (HW, Theorem 7.1; BW, Proposition 1.1) for quasiconvex subgroups `H₁, …, H_k` of G and chosen
  `H_i`-walls, G acts cocompactly on the dual cube complex of §8.1, which is finite-dimensional.

*Needs:* §§0.6, 0.7, 6.2, 7.1, 8.1, 8.3; CoarseGeometryOfGroupsDictionary §4.2.

**Checks.**

- For `G = ℤ` (hyperbolic, with quasiconvex subgroup 1) and the wall `{ℕ, ℤ ∖ ℕ}` the dual is the
  line, acted on cocompactly.

### 9.2 Walls at infinity

Prove (proved here):

- *limit sets of walls*: for a quasiconvex H and a nonvacuous H-wall `{U, V}`, `ΛU ∪ ΛV = ∂G` and
  `ΛU ∩ ΛV ⊆ ΛH`, and `ΛH ⊆ ΛU ∩ ΛV`; hence `∂G ∖ ΛV` and `∂G ∖ ΛU` are disjoint open sets with
  union `∂G ∖ ΛH`. Route: a geodesic of `X_P` between `a ∈ U` and `b ∈ V` passes through a frontier
  vertex of U or a vertex of `U ∩ V`, both within bounded distance of H (H-finiteness); if `a_n ∈ U`
  and `b_n ∈ V` tend to one boundary point, these geodesics leave every ball (the Gromov products
  tend to infinity), so their points near H tend to it, which therefore lies in `ΛH`;
- *geometric walls*: let G act geometrically on a proper geodesic hyperbolic space Y with a base
  point `y₀`, H quasiconvex, `Z ⊆ Y` closed, H-invariant and at finite Hausdorff distance from `H
  y₀`, and `Y ∖ Z = O₁ ⊔ O₂` with `O₁, O₂` open and permuted by H. Then `U = {g | g y₀ ∈ O₁ ∪ Z}`,
  `V = {g | g y₀ ∈ O₂ ∪ Z}` is an H-wall, and a boundary point of Y outside `ΛH` that is a limit of
  points of `O_i` lies in the limit set of the corresponding halfspace only (identifying `∂Y` with
  `∂G`, §0.7). Route: a path from `O₁` to `O₂` meets Z, so short ones start
  near `H y₀`.

*Needs:* §§0.6, 0.7, 8.1; CoarseGeometryOfGroupsDictionary §3.2.

**Checks.**

- For `G = ℤ`, `H = 1`, `{ℕ, ℤ ∖ ℕ}`: `ΛU = {+∞}`, `ΛV = {−∞}`, `ΛH = ∅`.
- For `G = ℤ` acting on `ℝ`, `H = 1`, `Z = {0}`, `O₁ = (0, ∞)`, `O₂ = (−∞, 0)`: the geometric wall
  is `{ℕ, −ℕ}`, whose intersection `{0}` is H-finite.

### 9.3 The Bergeron–Wise boundary criterion

Prove (BW, Theorem 1.4, in the form its proof uses; `bergeronWise`): suppose that for every pair of
distinct points `u, v ∈ ∂G` there are a quasiconvex subgroup H and an H-wall `{U, V}` with `u ∈ ΛU ∖
ΛV` and `v ∈ ΛV ∖ ΛU`. Then there are finitely many quasiconvex subgroups `H₁, …, H_k` with
`H_i`-walls among these such that G acts properly and cocompactly on the dual cube complex of §8.1.
Also prove BW, Proposition 1.3: if for each element g of infinite order some translate of one of
finitely many `H_i`-walls, `H_i` quasiconvex, is nested with its `g^{±n}`-translates for some n, the
action on the dual is proper.

Route. Cocompactness and finite dimension are §9.1 for any finite choice. Elementary G: if G is
finite take `k = 0`; if `|∂G| = 2` use the single wall given for the two boundary points, which
every element of infinite order fixes (§0.7). Non-elementary G (BW, §2): by
§9.2 each given wall yields open sets `u ∈ ∂G ∖ ΛV`, `v ∈ ∂G ∖ ΛU`; G acts properly on the space of
distinct triples with compact quotient (§0.7), so finitely many walls cover,
up to translation, neighbourhoods of all triples (BW, Lemma 2.1 and the proof of Theorem 1.4); then
for g of infinite order, the triple `(g^{+∞}, g^{−∞}, w)` lies in one of them
(§0.7), so some translate W of a chosen wall has `g^{+∞} ∉ ΛV`,
`g^{−∞} ∉ ΛU`. This W cuts g in the sense of §8.2: `gⁿW = W` would put a power of g in a conjugate
of H and `g^{±∞}` in `ΛH ⊆ ΛU ∩ ΛV`. Since `g^k → g^{+∞} ∉ ΛV` and ΛV is closed, `g^k ∈ U ∖ V` for
all large k, and likewise `g^{−k} ∈ V ∖ U`; so for each n, `g^k ∈ U ∩ gⁿU` and `g^{−k} ∈ V ∩ gⁿV`
for k large. By §8.2 no element of infinite order fixes a 0-cube; vertex stabilizers are then
torsion, hence finite (§0.7), and §7.1 gives properness.

BW state the hypothesis as "u and v lie in distinct components of `∂G ∖ ∂H`" for a quasiconvex
codimension-one H, and pass to a wall by choosing a deep component of the complement of a
neighbourhood of H containing u. That step is not justified in BW, and the components of an open
subset of `∂G` need not be open, so this roadmap states the theorem with the wall hypothesis, which
is what the proof uses. A consumer applying the criterion must exhibit the walls, for instance as
geometric walls (§9.2) by producing Z, `O₁` and `O₂`.

*Needs:* §§0.7, 7.1, 8.1–8.2, 9.1–9.2.

**Checks.**

- `ℤ`: the hypothesis holds with the wall `{ℕ, ℤ ∖ ℕ}`, and the dual is the line, acted on properly
  and cocompactly.
- `FreeGroup (Fin 2)` with `H = 1` and, for each generator s, the wall of the edge from 1 to s of
  the Cayley tree: any two boundary points are separated by some translate, and the dual is the
  Cayley tree.

### 9.4 Quasiconvex subgroups and convex cores

Let G act properly and cocompactly on a CAT(0) cube complex X. Prove:

- `Γ(X)` is quasi-isometric to `X_P` by an orbit map (§7.1), and a subgroup H is quasiconvex iff H
  acts cocompactly on some nonempty convex subcomplex of X
  (`exists_isQuasiconvex_iff_exists_cocompact_convex`, the subcomplex given by its vertex set).
  Route: an H-cocompact convex subcomplex has quasiconvex vertex set (combinatorial geodesics
  between its vertices stay in it), so by the Morse lemma H is quasiconvex in `X_P`; conversely an
  orbit `H x` is quasiconvex in `Γ(X)` (Morse lemma), so its hull is within bounded distance (§5.4,
  X being finite-dimensional) and is H-cocompact by local finiteness (Haglund, Theorem 2.28 as
  cited in AGM, proof of Theorem 6.2);
- *superconvex cores* (AGM, Definition 5.12 and Lemma 5.13): for H quasiconvex there is a nonempty
  H-invariant, H-cocompact convex subcomplex `Ỹ` containing every bi-infinite combinatorial geodesic
  that lies in a bounded neighbourhood of `Ỹ` (`IsQuasiconvex.exists_superconvex_core`). Route:
  AGM's proof. Every bi-infinite geodesic with both ends in `ΛH` lies within bounded distance of
  `H x` (§0.7, transported by the Morse lemma of §0.6), hence in `H K` for a finite
  K; take `Ỹ` the hull of `H K` (cocompact by the first item); a bi-infinite geodesic near `Ỹ` has
  its ends in `ΛH`, so lies in `H K ⊆ Ỹ`. When the action is free, `Ỹ/H → X/G` is a superconvex
  local isometry with image of fundamental group H;
- hyperplane stabilizers are quasiconvex (they act cocompactly on carriers, §7.1, which are
  convex, §5.1); for a hyperplane whose halfspaces are essential in the sense of §7.4, the
  stabilizer of each halfspace has codimension one (§7.4), and so does the hyperplane stabilizer
  when none of its elements exchanges the two halfspaces.

AGM state Lemma 5.13 for G the fundamental group of an NPC cube complex X with no compactness
hypothesis; their proof (the identification `∂G = ∂X̃`, the compact set K and Haglund's Theorem H)
needs the proper cocompact action assumed here. The relative analogue, the convex core property of
relatively quasiconvex subgroups (HW, Definition 9.1, Theorem 9.3 and Corollary 9.4), is
in RelativelyHyperbolicGroupsAndDehnFilling §12.2.

*Needs:* §§0.6, 0.7, 5.1, 5.4, 7.1, 7.4.

**Checks.**

- In `FreeGroup (Fin 2)` acting on its Cayley tree, `⟨a⟩` acts cocompactly on its axis; the normal
  closure of `a`, not quasiconvex, acts on the tree with minimal invariant subtree the whole tree
  and infinitely many orbits of edges, so on no convex subcomplex cocompactly.
- In `D∞ = ⟨s, t | s², t²⟩` acting on the line as in the Checks of §8.1, the hyperplane at 1/2 has
  the essential halfspaces `{k ≥ 1}` and `{k ≤ 0}`, each with trivial stabilizer, which has
  codimension one (`D∞` has two ends); the hyperplane stabilizer `⟨s⟩` exchanges them and does not
  have codimension one.

### Dependencies

Layer 9 uses §§0.6–0.7, Layers 5–8 and the cited sections of CoarseGeometryOfGroupsDictionary.

## Layer 10: examples

### 10.1 Trees and splittings

Prove (proved here): a 1-dimensional CAT(0) cube complex is the realization of a simplicial tree (a
Serre tree without loops, FreeGroupsAndLimitGroups §4.6), and conversely; cubical actions on it are
actions on the tree, after subdividing edges to remove inversions; its hyperplanes are edge
midpoints. For a graph of groups, the Bass–Serre tree (FreeGroupsAndLimitGroups §4.7) is a CAT(0)
cube complex on which the fundamental group acts cubically and the edge stabilizers are hyperplane
stabilizers; when the fundamental group G is finitely generated and the splitting is nontrivial (no
vertex group equals the whole group), some edge group has codimension one.

Route: a 1-dimensional CAT(0) cube complex is a contractible graph (§4.3) without loops or multiple
edges (§3.3), so a tree; conversely a tree is simply connected and its vertex links are discrete. In
the Bass–Serre tree, which G acts on without inversion, a nontrivial splitting means that G fixes no
vertex, so its vertex orbits are unbounded (§7.2); for G finitely generated, the proof of Roller,
Theorem 11.6, gives an essential halfspace, whose stabilizer is that of an edge and has codimension
one (§7.4). Finite generation is needed: the direct sum `⊕_{n ∈ ℕ} ℤ` is the fundamental group of
the ray of groups `ℤ⁰ ≤ ℤ¹ ≤ ℤ² ≤ ⋯`, a nontrivial splitting, but each edge group `ℤⁿ` is normal
with quotient `⊕ ℤ` again, which has one end, so no edge group has codimension one.

*Needs:* §§3.1, 3.3, 4.2–4.3, 7.2, 7.4; FreeGroupsAndLimitGroups §§4.6, 4.7.

**Checks.**

- For `ℤ ∗ ℤ = ⟨a⟩ ∗ ⟨b⟩` as a segment of groups with trivial edge group, the Bass–Serre tree has
  the cosets of `⟨a⟩` and of `⟨b⟩` as vertices, all of infinite valence
  (FreeGroupsAndLimitGroups §4.7, Checks); as the rose with trivial vertex and edge groups it is the
  Cayley tree. In both, the trivial edge group has codimension one.

### 10.2 Products and free abelian groups

Prove (proved here, by §§4.1–4.2 and 7.1): the cubical tiling of `ℝⁿ` is the cube completion of
`ℤⁿ` and the product of n lines; `ℤⁿ` acts on it freely, properly and cocompactly; a product of
groups acting properly (cocompactly) on CAT(0) cube complexes acts properly (cocompactly) on the
product (§4.2).

*Needs:* §§4.1–4.2, 7.1.

**Checks.**

- The quotient of `ℝ²` by `ℤ²` is the one-square torus.

### 10.3 Coxeter groups

For a Coxeter system `(W, S)` with S finite (Mathlib `CoxeterSystem`), the *reflection walls* are,
for each reflection t (Mathlib `CoxeterSystem.IsReflection`), the partition of W into `{w | ℓ(t w) >
ℓ(w)}` and `{w | ℓ(t w) < ℓ(w)}`. Prove (proved here; the wallspace is that of Niblo–Reeves,
*Coxeter groups act on CAT(0) cube complexes*): these form a W-wallspace, left multiplication by v
carrying the wall of t to that of `v t v⁻¹`; `#(1, w) = ℓ(w)`, the walls separating 1 from w being
those of the left inversions of w (Mathlib `CoxeterSystem.IsLeftInversion`,
`CoxeterSystem.leftInvSeq`); so by §8.2 W acts properly on the dual cube complex and has the
Haagerup property (§7.3; first proved by Bożejko–Januszkiewicz–Spatzier).

*Needs:* §§6.1–6.2, 7.3, 8.2; Mathlib `CoxeterSystem`, `CoxeterSystem.IsReflection`,
`CoxeterSystem.IsLeftInversion`, `CoxeterSystem.leftInvSeq`.

**Checks.**

- The infinite dihedral group: the reflections are the conjugates of the two generators, the walls
  cut the line of the Cayley graph at the midpoints of its edges, and the dual is the line.
- For W finite, the dual is a cube of dimension the number of reflections, and the action fixes its
  centre.

### 10.4 Salvetti complexes and surface groups

Prove (proved here, by the reasons given with each item):

- for a finite simple graph Γ, the free action of the right-angled Artin group on the CAT(0)
  universal cover of the Salvetti complex, which is §0.5, is
  cocompact (§7.1), the Salvetti complex being compact;
- for `g ≥ 2`, the closed orientable surface of genus g is an NPC square complex: subdivide the
  standard `4g`-gon into `4g` squares by joining its centre to the midpoints of its sides; the three
  kinds of vertex (the centre, the side midpoints and the single corner vertex) have links cycles of
  lengths `4g`, 4 and `4g`, which are flag simplicial complexes. So the genus-g surface group acts
  freely, properly and cocompactly on a CAT(0) square complex, its universal cover.

*Needs:* §§0.2, 0.3, 0.5, 4.3, 7.1; Tau Ceti
`TauCeti/Combinatorics/PolygonalComplex/SurfaceModel.lean`.

**Checks.**

- For `g = 1` the same subdivision of the square gives the torus subdivided into four squares, with
  all links 4-cycles.
- A cycle of length 3 is not flag, which is why the construction needs links of length at least 4.

### 10.5 Right-angled Coxeter groups and the Davis complex

For a finite simple graph Γ on a vertex set S, the *right-angled Coxeter group* `W_Γ` is the Coxeter
group (Mathlib `CoxeterSystem`, `CoxeterMatrix`) with `m(s, t) = 2` for adjacent s, t and no
relation (Mathlib's entry 0) otherwise; as a group it belongs to
RightAngledArtinGroupsAndSpecialCubeComplexes, and this section treats its cube complex. Its *Davis
complex* `Σ_Γ` is the cube completion (§4.1) of its Cayley graph for S. Prove (proved here, by the
route below):

- the Cayley graph of `W_Γ` for S is a median graph whose halfspaces are the reflection walls
  of §10.3, so `Σ_Γ` is a CAT(0) cube complex; its cubes are the cosets `w W_T` for cliques T of Γ,
  each a cube of dimension `|T|`, and the link of every vertex is the flag complex of Γ;
- `Σ_Γ` is locally finite, of dimension the clique number of Γ, and `W_Γ` acts on it properly and
  cocompactly, freely on vertices, with cube stabilizers the conjugates of the finite groups `W_T`;
  `Σ_Γ` is the dual cube complex of the reflection walls of §10.3, so for right-angled Coxeter
  groups that dual is locally finite and finite-dimensional without the parallel wall theorem.

Route: the 2-skeleton of `Σ_Γ` is the Cayley complex of the presentation with relators `s²` (each
edge counted once) and `(st)²` for adjacent s, t, so `Σ_Γ` is simply connected (§2.1); its vertex
links are the flag complex of Γ, so it is NPC; the median property then follows from §3.3 and the
identification of the walls from §§6.3 and 10.3.

*Needs:* §§0.2, 2.1, 3.3, 4.1, 6.3, 7.1, 10.3; Mathlib `CoxeterSystem`, `CoxeterMatrix`.

**Checks.**

- Γ two vertices without an edge: `W_Γ = D∞` and `Σ_Γ` is the line; Γ one edge: `W_Γ = (ℤ/2)²` and
  `Σ_Γ` is a square; Γ the 4-cycle: `W_Γ = D∞ × D∞` and `Σ_Γ` is the square tiling.
- Γ the 5-cycle: every vertex link is a 5-cycle, and `Σ_Γ` is the square tiling of the hyperbolic
  plane dual to the tiling by right-angled pentagons; `W_Γ` is hyperbolic.

### Dependencies

Layer 10 uses §§0.2, 0.3 and 0.5, Layers 2–9, FreeGroupsAndLimitGroups §§4.6–4.7 and Mathlib's
Coxeter systems.

## Downstream consumers

- RightAngledArtinGroupsAndSpecialCubeComplexes uses Layers 3–5 (hyperplanes, the median structure,
  convex subcomplexes and local isometries) for specialness, canonical completion and retraction,
  and the separability of quasiconvex subgroups of virtually special groups, and §9.4 for convex
  cores.
- CubicalHierarchiesAndCombination uses Sageev's construction (Layer 6) and Layers 8–9 in the
  Hsu–Wise cubulation of malnormal amalgams, and convex cores (§9.4).
- CubulatedHyperbolicGroupsAreVirtuallySpecial uses superconvex cores (§9.4, AGM Lemma 5.13), the
  cubical barycentric subdivision (§5.5, Agol §6), and the boundary criterion (§9.3) with geometric
  walls (§9.2) for Bergeron–Wise, Theorem 5.3.
- RelativelyHyperbolicGroupsAndDehnFilling, in its relative cubulation layer, uses wallspaces and
  H-walls (§§6.1, 8.1), the dual cube complex (§6.2), codimension-one subgroups (§7.4), the
  properness and local finiteness criteria (§§8.2–8.3), bounded packing with the lemmas of HW09 §2
  and HW09, Theorem 2.12 (§8.3), Sageev's cocompactness (§9.1) and the boundary criterion (§9.3),
  and proves the relative versions.
- SurfaceSubgroupsOfHyperbolicThreeManifolds uses `H`-walls and properness on the dual cube
  complex (§§8.1, 8.2) for the peripheral walls of cusped manifolds, and the geometric walls of
  §9.2 with the hypothesis of §9.3 for the walls of quasi-Fuchsian surface subgroups.
- GeometricTopology §7.4 states the consequences of cubulation for 3-manifold groups; the cube
  complex side of those statements is this roadmap together with the roadmaps above.

## Scope and ownership

This roadmap owns: median graphs, their halfspaces, convexity, projections and the Helly property
(Layer 1); edge paths, disc diagrams and dual curves over cube complexes (Layer 2); the
combinatorial theory of hyperplanes of CAT(0) cube complexes and the median property of their
1-skeleta (Layer 3); cube completions, the equivalence of CAT(0) cube complexes with median graphs,
and contractibility (Layer 4); convex subcomplexes, projections, combinatorial local isometries,
bounded hulls and the cubical barycentric subdivision (Layer 5); wallspaces and Sageev's dual cube
complex (Layer 6); proper and cocompact cubical actions, Roller's fixed point theorem, the Haagerup
property from cubical actions, codimension-one subgroups and essential actions, combinatorial
semisimplicity, essential cores and rank rigidity (Layer 7); H-walls, properness, local finiteness,
bounded packing in general groups (the definition, the lemmas of HW09 §2 and HW09, Theorem 2.12) and
finite dimension (Layer 8); the cubulation of hyperbolic groups by quasiconvex walls, bounded
packing of quasiconvex subgroups, the Bergeron–Wise criterion and convex cores (Layer 9); and the
examples of Layer 10, including the Davis complex of a right-angled Coxeter group.

Layer 0 states, in their own generality, the parts of the theories of cube complexes and of
hyperbolic groups that the later layers use, and this roadmap does not own them: §§0.1–0.5 belong
to PolyhedralAndCubicalComplexesDictionary, the statement of §0.1 on attaching 2-cells to
AlgebraicTopology, and §§0.6–0.7 to GromovHyperbolicGroups, which carry the full theories.

Stated elsewhere and used here, not restated:

- the ℓ¹ and ℓ² metrics of cube complexes, property FW, and the theory of cube complexes beyond
  §§0.1–0.5: PolyhedralAndCubicalComplexesDictionary;
- that the ℓ² metric of a CAT(0) cube complex is CAT(0), the link condition and the metric
  comparison of local isometries: CATZeroSpacesPartII §9.4;
- hyperbolic isometries of CAT(0) spaces, their axes and the visual boundary: CATZeroSpacesPartII
  §§10.1, 10.2 and 12.1; nearest-point projections onto convex sets: CATZeroSpaces §3.3;
- quasi-isometries, word metrics, geometric actions, hyperbolic groups, quasiconvex subgroups, the
  boundary and convergence actions as definitions: CoarseGeometryOfGroupsDictionary;
- the theory of hyperbolic groups and their quasiconvex subgroups beyond §§0.6–0.7:
  GromovHyperbolicGroups;
- trees and Bass–Serre theory: FreeGroupsAndLimitGroups Layer 4;
- geometric and cohomological dimension of groups, and `cd_R G ≤ gd G`: FinitenessAndDualityOfGroups
  §§5.1–5.2;
- the Haagerup property, Schoenberg's theorem, polygonal complexes and their face presentations,
  2-cell attachments, universal covers and asphericity: Tau Ceti.

Left to other roadmaps:

- hyperplane pathologies beyond CAT(0) complexes, special cube complexes and their characterization
  by local isometries to Salvetti complexes, canonical completion and retraction, separability,
  right-angled Artin and Coxeter groups as groups, and RFRS:
  RightAngledArtinGroupsAndSpecialCubeComplexes;
- graphs of spaces of cube complexes, hierarchies and combination theorems (Haglund–Wise, Hsu–Wise,
  Wise's malnormal quasiconvex hierarchy theorem): CubicalHierarchiesAndCombination;
- relative cocompactness and properness for relatively hyperbolic groups (HW, §§7.2–9), the relative
  bounded packing theorems (HW, Theorem 3.27; HW09, Theorems 1.1, 1.4 and 1.6), the convex core
  property (HW, Definition 9.1, Theorem 9.3 and Corollary 9.4), and BW, Theorem
  6.1: RelativelyHyperbolicGroupsAndDehnFilling;
- the malnormal special quotient theorem, Agol's theorem and BW, Theorem 5.3:
  CubulatedHyperbolicGroupsAreVirtuallySpecial;
- the metric theory of polyhedral complexes and gluing NPC cube complexes: CATZeroSpacesPartII.

Not treated here: the cubulation of `C′(1/6)` small cancellation groups (Wise), which needs the
small cancellation theory of Greendlinger's lemma, ladders and the quasiconvexity of wall
stabilizers in `C′(1/6)` complexes, for which no roadmap of the family is the owner. Also not
treated: the finite dimension and local finiteness of the Niblo–Reeves cubulation of Coxeter groups,
which rest on the parallel wall theorem of Brink–Howlett, which no roadmap owns. Roller's boundary
of a median algebra and the topological duality of median algebras and poc sets (Roller §§5–9) are
not treated either.

The roadmap RightAngledArtinGroups treats normal forms and retractions of right-angled Artin
groups, which this roadmap does not touch.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph`, `SimpleGraph.Connected`, `SimpleGraph.dist`, `SimpleGraph.edist`,
  `SimpleGraph.boxProd`, `SimpleGraph.IsTree`, `SimpleGraph.induce`, `SimpleGraph.Iso`; Layer 1 and
  the vertex graph.
- `FundamentalGroup`, `FundamentalGroup.map`, `SimplyConnectedSpace`, `ContractibleSpace`,
  `Topology.IsEmbedding`, `EuclideanSpace`; Layers 2, 4, 5.
- `Equiv.Perm`, `MonoidHom`, `Subgroup`, `Set.Finite`, `Nat.card`, `symmDiff`, `Group.FG`,
  `Countable`; Layers 6–8.
- `CoxeterSystem`, `CoxeterSystem.length`, `CoxeterSystem.IsReflection`,
  `CoxeterSystem.IsLeftInversion`, `CoxeterSystem.leftInvSeq`; §10.3.
- `IsChain`, `IsAntichain`; §5.4.
- `IsometryEquiv`, `Topology.CWComplex`, `Subgroup.normalClosure`, `IsCoveringMap`,
  `connectedComponent`, `PresentedGroup`, `ProperSpace`, `Group.FG`; Layer 0.

### From Tau Ceti

- `TauCeti.SerreGraph`, `TauCeti.SerreGraph.Path`, `TauCeti.SerreGraph.IsBetween`
  (`TauCeti/Combinatorics/Graph/Serre/Between.lean`); §§1.1, 2.1.
- `TauCeti.PolygonalComplex`, `PolygonalComplex.FacePresentation`,
  `PolygonalComplex.facePresentationEquivQuotient`, the boundary darts and contours of
  `TauCeti/Combinatorics/PolygonalComplex/Boundary.lean`, and the surface models of
  `TauCeti/Combinatorics/PolygonalComplex/SurfaceModel.lean`; §§2.1, 2.2, 10.4.
- `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`,
  `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`, `TauCeti.IsAspherical`; §§4.3, 7.2.
- `TauCeti.TwoCellAttachment`, `TauCeti.TwoCellAttachment.surjective_map_incl`,
  `TauCeti.TwoCellAttachment.isSimplyConnected_image_cell`, `TauCeti.ker_vanKampenLift`,
  `TauCeti.ker_vanKampenWideLift`, `TauCeti.exists_path_homotopic_skeletonLT`,
  `TauCeti.exists_homotopicRel_skeletonLT_finrank`,
  `IsCoveringMap.existsUnique_continuousMap_lifts_of_convex`,
  `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`,
  `TauCeti.UniversalCover.simplyConnectedSpace`; Layer 0.
- `TauCeti.HasHaagerupProperty`, `Matrix.condNegSemidef_sq_norm_sub`,
  `Matrix.CondNegSemidef.posSemidef_cexp_neg_mul`,
  `not_hasHaagerupProperty_semidirectProduct_slTwo`; §7.3.

### From TauCetiRoadmap.CATZeroSpacesPartII

- §7.1 (`IsLocalIsometry.injective_fundamentalGroup_map`: a local isometry of complete NPC length
  spaces lifts to an isometric embedding of universal covers with convex image); §5.1.
- §9.4 (the metric criterion for cube complexes; CAT(0) cube complexes are CAT(0) for `d₂`;
  combinatorial local isometries of finite-dimensional NPC cube complexes are metric local
  isometries); §§5.1, 7.6.
- §10.1 (elliptic, hyperbolic and parabolic isometries, translation length), §10.2 (axes of
  hyperbolic isometries), §12.1 (rays from a base point and the visual boundary `∂X`); §7.6.

### From TauCetiRoadmap.CATZeroSpaces

- §3.3 (nearest-point projections onto complete convex subsets of a CAT(0) space); §7.6.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.2 (quasi-isometries), §1.3 (quasi-geodesics), §1.4 (word metrics, Cayley graphs), §2.2
  (geometric actions), §3.1 (Gromov hyperbolic spaces), §3.2 (boundary, bordification), §4.1
  (hyperbolic groups), §4.2 (`IsQuasiconvex`; quasiconvex subgroups are finitely generated and
  undistorted), §4.3 (the boundary of a hyperbolic group), §5.1 (convergence actions); Layers 0
  and 7–9.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.6 (`G`-trees), §4.7 (the Bass–Serre tree); §10.1.

### From TauCetiRoadmap.ClassifyingSpaces

- Layer 2 (group homology of a CW `K(G, 1)`); §7.2.

### From TauCetiRoadmap.FinitenessAndDualityOfGroups

- §5.1 (the geometric dimension `gd G`), §5.2 (`cd_R G ≤ gd G`, for the cohomological dimension of
  its §2.1); §7.2.

## References

- N. Bergeron and D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859; arXiv:0908.3609v3 (BW).
- G. C. Hruska and D. T. Wise, *Finiteness properties of cubulated groups*, Compos. Math. 150
  (2014), 453–506; arXiv:1209.1074v3 (HW).
- M. Roller, *Poc sets, median algebras and group actions*, preprint (1998); arXiv:1607.07747.
- V. Gerasimov, *Fixed point free actions on cubings*, preprint, Institute of Mathematics,
  Novosibirsk (1997) (credited in Roller's introduction with Roller's Theorems 10.3 and 11.6; not
  consulted).
- B. Nica, *Cubulating spaces with walls*, Algebr. Geom. Topol. 4 (2004), 297–309.
- I. Agol, *The virtual Haken conjecture*, Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810 (Agol).
- I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016); arXiv:1405.0726 (AGM).
- M. Sageev, *Ends of group pairs and non-positively curved cube complexes*, Proc. London Math. Soc.
  71 (1995), 585–617 (cited through Roller §10; not consulted).
- M. Sageev, *Codimension-1 subgroups and splittings of groups*, J. Algebra 189 (1997), 377–389
  (cited through HW; not consulted).
- V. Chepoi, *Graphs of some CAT(0) complexes*, Adv. Appl. Math. 24 (2000), 125–179 (not consulted).
- F. Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135 (2008), 167–209 (cited
  through AGM; not consulted).
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620; read
  in the authors' corrected preprint, whose numbering is cited (HW08).
- G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13
  (2009), 1945–1988; arXiv:math/0609369 (HW09).
- F. Haglund, *Isometries of CAT(0) cube complexes are semi-simple*, arXiv:0705.3386.
- P.-E. Caprace and M. Sageev, *Rank rigidity for CAT(0) cube complexes*, Geom. Funct. Anal. 21
  (2011), 851–891; arXiv:1005.5687v3.
- M. Sageev and D. T. Wise, *Cores for quasiconvex actions*, Proc. Amer. Math. Soc. 143 (2015),
  2731–2741 (not consulted).
- G. A. Niblo and L. D. Reeves, *Groups acting on CAT(0) cube complexes*, Geom. Topol. 1 (1997),
  1–7; arXiv:math/9702231.
- G. A. Niblo and L. D. Reeves, *Coxeter groups act on CAT(0) cube complexes*, J. Group Theory 6
  (2003), 399–413 (not consulted).
- H.-J. Bandelt and V. Chepoi, *Metric graph theory and geometry: a survey*, Contemp. Math. 453
  (2008), 49–86 (not consulted).
- R. C. Lyndon and P. E. Schupp, *Combinatorial Group Theory*, Springer (1977), Chapter V (not
  consulted).
- D. T. Wise, *From riches to raags: 3-manifolds, right-angled Artin groups, and cubical geometry*,
  CBMS 117, AMS (2012) (not consulted).
- C. Druțu and M. Kapovich, *Geometric Group Theory*, AMS Colloquium Publications 63 (2018); read in
  the authors' draft, whose numbering is cited (DK18).
- M. Bożejko, T. Januszkiewicz and R. Spatzier, *Infinite Coxeter groups do not have Kazhdan's
  property*, J. Operator Theory 19 (1988), 63–67 (not consulted).
