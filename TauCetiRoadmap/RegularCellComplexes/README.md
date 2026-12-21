# Roadmap: finite regular cell complexes and shellability

**Summary.** A CW complex is *regular* when each characteristic map is injective on the closed
ball, so that every closed cell is a ball with its boundary sphere embedded. A finite regular CW
complex is determined up to cellular homeomorphism by its *face poset*, the cells ordered by
inclusion of closures, and the order complex of the face poset is a triangulation of the space
in which every closed cell is a subcomplex. The posets that arise are characterized by their
lower intervals, and shellings give a finite certificate that these intervals are spheres. The
headline theorems are these.

- *Normality.* In a regular CW complex in a Hausdorff space every closed cell is a subcomplex,
  and its boundary sphere is a union of closed cells of lower dimension (Lundell–Weingram).
- *Reconstruction.* For a finite regular CW complex `X` with face poset `P` there is a
  homeomorphism from the realization of the order complex `Δ(P)` onto `X` carrying `|Δ(P_≤c)|` onto
  the closed cell `c` for every cell `c`. Two finite regular CW complexes with isomorphic face
  posets are homeomorphic by a homeomorphism carrying closed cells to the corresponding closed
  cells.
- *Recognition (Björner).* A finite poset is the face poset of a finite regular CW complex exactly
  when the order complex of each strict lower interval `P_<x` realizes to a sphere, the empty
  interval counting as the sphere of dimension `−1`. If these order complexes are combinatorial
  spheres, the complex can be chosen with piecewise-linear characteristic maps.
- *Shellability (Danaraj–Klee, Björner).* A finite pure shellable simplicial complex of dimension
  `d` in which every face of dimension `d − 1` lies in exactly two facets is a combinatorial
  `d`-sphere. Consequently, if `P ⊔ {0̂, 1̂}` is thin and `Δ(P)` is shellable, `|Δ(P)|` is a PL
  sphere and `P` is the face poset of a regular CW decomposition of it.

The roadmap builds on Mathlib's classical CW complexes (`Topology.CWComplex`) and on Tau Ceti's
simplicial polyhedra: the CW structure of a realization and the polyhedron API of
GeometricTopology §11.1, Tau Ceti's order complexes and the comparison of their realizations
with nerves, and its combinatorial balls and spheres with the PL theory of GeometricTopology
§§1.6, 11.3. It supplies the face-poset carrier whose enumerative theory EulerianPosetsAndCdIndex
develops, and the regular cell complexes stratified in FiniteStratifications.

- **Layer 1** defines regularity, proves normality and the homeomorphism types of closed cells
  and their boundaries, and builds the face poset with its basic theory.
- **Layer 2** reconstructs a finite regular CW complex from its face poset and characterizes the
  posets that arise, in a topological and a PL form.
- **Layer 3** defines shellings, translates thinness of a poset into the pseudomanifold
  condition on its order complex, and proves that thin shellable complexes are combinatorial
  spheres.

## Conventions

- *CW complexes* are Mathlib's classical `Topology.CWComplex C` for `C : Set X` (absolute,
  `D = ∅`), with cells `cell C n`, characteristic maps `map n i : PartialEquiv (Fin n → ℝ) X`
  on the closed unit ball of the sup norm, `openCell`, `closedCell` and `cellFrontier`. *Finite*
  is `RelCWComplex.Finite C`. The ambient space `X` is Hausdorff wherever a statement needs it, and
  the hypothesis is written.
- *Face order.* Cells are ordered by inclusion of closed cells: `c ≤ d` iff
  `closedCell c ⊆ closedCell d`, so a face is below the cells it bounds. The *entrance order*,
  in which an arrow goes from a cell to each of its faces, is the order dual and is written
  `Pᵒᵈ` wherever it is used.
- *Order complexes* are Tau Ceti's `AbstractSimplicialComplex.orderComplex P`, whose faces are
  the nonempty finite chains of `P`, realized with the weak topology. `|Δ(∅)|` is empty. For
  `x ∈ P`, `P_<x`, `P_≤x` are Mathlib's `Set.Iio x`, `Set.Iic x` as subtypes.
- *Spheres* are `Metric.sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1` for `d ≥ 0`; the sphere
  of dimension `−1` is empty. A poset "realizes to a sphere" if its order complex is homeomorphic
  to one of these.
- *Thinness* follows Björner. For a finite poset `P`, `P̂` is `P` with a new least element `0̂` and
  a new greatest element `1̂` (Mathlib's `WithBot (WithTop P)`). A graded poset is *thin* if every
  interval `[x, z]` of rank `2` has exactly four elements. Thinness is always asked of `P̂`, and the
  intervals involving `0̂` and `1̂` count: thinness of `P̂` is not a condition on the intervals of `P`
  alone. The unaugmented condition used in Douglas–Dorn, Lemma 3.27, is the internal thinness of
  §3.1, which needs the end-rank conditions beside it.
- *Shellings* are of finite simplicial complexes; dimension of a face is its cardinality minus
  one, *facets* are maximal faces, *ridges* are faces of dimension `d − 1` in a complex pure of
  dimension `d` (Tau Ceti `PreAbstractSimplicialComplex.IsPure`).

## Layer 1: regular cells and incidence

### 1.1 Regularity and normality

A classical CW complex `C` is **regular** if `Set.InjOn (map n i) (closedBall 0 1)` for every
`n` and `i`. For `X` Hausdorff prove:

- each `map n i` restricts to a closed embedding of the closed ball, so `closedCell n i` is
  homeomorphic to the closed ball and `cellFrontier n i` to the sphere of dimension `n − 1`,
  with `openCell n i = closedCell n i \ cellFrontier n i`;
- regularity is preserved by transport of CW structures along closed embeddings
  (`Topology.IsClosedEmbedding.relCWComplex`), passes to subcomplexes and to disjoint unions;
- **normality.** Every closed cell of a regular CW complex is the underlying set of a subcomplex:
  `cellFrontier n i` is the union of the closed cells it meets, all of dimension less than `n`.
  Prove by induction on `n`, using that `cellFrontier n i` is a sphere of dimension `n − 1`
  contained in the `(n − 1)`-skeleton and invariance of domain for its intersections with the open
  cells of dimension `n − 1` (Lundell–Weingram, Chapter III, §2). State the normality property as a
  predicate on CW complexes of its own, so that the intermediate statements need it and not
  regularity;
- the realization of a finite abstract simplicial complex with its pinned CW structure
  (`AbstractSimplicialComplex.realizationCWComplex`) is regular, by the pinned
  `injOn_characteristicMap_closedBall`; the closed `n`-ball with two hemispherical cells in each
  dimension below `n` and one `n`-cell is regular.

*Needs:* Mathlib `Topology.CWComplex`, `RelCWComplex.Subcomplex`, `IsCompact.isClosedEmbedding`;
Tau Ceti `Topology.IsClosedEmbedding.relCWComplex`, `AbstractSimplicialComplex.realizationCWComplex`,
`injOn_characteristicMap_closedBall`, invariance of domain
(`TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean`).

**Checks.**

- *Circles.* The circle with one `0`-cell and one `1`-cell is not regular: both endpoints of the
  closed interval go to the vertex. The circle with two `0`-cells and two `1`-cells is regular.
- *Normal, not regular.* The `2`-sphere with one `0`-cell and one `2`-cell is normal (each closed
  cell is a subcomplex) and not regular.
- The cellular incidence numbers of a regular CW complex are units, by the pinned
  `isUnit_cellularIncidence_of_injective` (`TauCeti/AlgebraicTopology/Cellular/Regular.lean`).

### 1.2 Face posets

For a finite regular CW complex in a Hausdorff space, the **face poset** `P(C)` is the type of
all cells `Σ n, cell C n` with the face order. Prove:

- the face order is a partial order; `c < d` implies `dim c < dim d`, and if `d` covers `c` then
  `dim d = dim c + 1`; every cell of dimension `n ≥ 1` has a face of every dimension below `n`;
- `P(C)_<d` is the face poset of the subcomplex `cellFrontier d` and `P(C)_≤d` that of
  `closedCell d`; the map from subcomplexes to their sets of cells is an order isomorphism onto
  the lower sets of `P(C)` (Mathlib `LowerSet`);
- for a finite abstract simplicial complex `K`, the face poset of `realizationCWComplex` is
  isomorphic to the poset of faces of `K` ordered by inclusion, a cell of dimension `n` going to
  the corresponding face with `n + 1` vertices;
- a cellular homeomorphism carrying cells onto cells induces an isomorphism of face posets, and
  the face poset of a disjoint union is the disjoint union of face posets.

*Needs:* §1.1; Tau Ceti `Topology/CWComplex/Comparison.lean`, `realizationCWComplex`; Mathlib
`LowerSet`.

**Checks.**

- The face poset of the two-cell circle is `{v, w} < {e, f}` with each edge above both vertices;
  its order complex is a `4`-cycle.
- The face poset of the boundary of the `n`-simplex is the poset of nonempty proper subsets of an
  `(n + 1)`-element set.
- The face poset of the cube `[0, 1]³` with its product cell structure has `27` elements, with
  `8, 12, 6, 1` cells of dimensions `0, 1, 2, 3`.

## Layer 2: reconstruction and recognition

### 2.1 The order complex of the face poset

Let `C` be a finite regular CW complex in a Hausdorff space `X`, with face poset `P`. Prove that
there is a homeomorphism `h : |Δ(P)| ≃ₜ C` such that, for every cell `c`, `h` carries
`|Δ(P_≤c)|` onto `closedCell c`, `|Δ(P_<c)|` onto `cellFrontier c`, and the points whose support
has maximum `c` onto `openCell c`. Construct `h` by induction on dimension: a homeomorphism of
`|Δ(P_<c)|` onto the sphere `cellFrontier c`, compatible with those already chosen on its closed
cells, extends to the cone `|Δ(P_≤c)|`, which is the cone on `|Δ(P_<c)|` with apex `c`, by coning
into the closed ball through `map c`. The choices are explicit: the homeomorphism depends on the
characteristic maps and on the radial structure of the ball.

Prove also: an isomorphism of face posets of two finite regular CW complexes induces a
homeomorphism carrying each closed cell onto the corresponding closed cell, through the
homeomorphisms above and the realization of the induced isomorphism of order complexes
(`orderComplexMap`); and the realization `|Δ(P)|` is homeomorphic to the realization of the nerve
of `P` (the pinned `orderComplexRealizationHomeomorph`), compatibly with the closed cells.

*Needs:* §1.2; Tau Ceti `AbstractSimplicialComplex.orderComplex`, `orderComplexMap`,
`orderComplexRealizationHomeomorph`, the cone on a realization
(`AbstractSimplicialComplex.coneContraction`, `Realization/Cone.lean`), the closed gluing of
homeomorphisms on finite closed covers; GeometricTopology §11.1.

**Checks.**

- For the two-cell circle the homeomorphism sends the `4`-cycle `v – e – w – f – v` onto the circle
  with each edge `e`, `f` the union of two segments of `Δ(P)`.
- For a single closed `n`-simplex with its simplicial cell structure the result is the barycentric
  subdivision.

### 2.2 Recognition of face posets

For a finite poset `P` prove that the following are equivalent:

1. `P` is isomorphic to the face poset of a finite regular CW complex in a Hausdorff space;
2. for every `x ∈ P`, `|Δ(P_<x)|` is homeomorphic to a sphere (of dimension `−1` when `x` is
   minimal);
3. the realization `|Δ(P)|` has a regular CW structure whose closed cells are the subpolyhedra
   `|Δ(P_≤x)|` and whose face poset is `P` through `x ↦ |Δ(P_≤x)|`.

Then `x ↦ d` where `|Δ(P_<x)|` is a `(d − 1)`-sphere is a grading of `P`. The implication from 2 to
3 builds the characteristic maps from cones on the given sphere homeomorphisms, by induction over a
linear extension of `P`.

*PL form.* If every `Δ(P_<x)` is a combinatorial sphere (`IsCombinatorialSphere`, of dimension
`d − 1`; for minimal `x` the void complex), then the regular CW structure in 3 can be chosen so that
every characteristic map, read in the barycentric coordinates of `|Δ(P)|`, is piecewise linear on
the closed ball with piecewise-linear inverse on the closed cell (`TauCeti.IsPLOn`), using the
pinned PL homeomorphism of a combinatorial sphere with the boundary of a simplex and the PL coning
of `TauCeti.IsPLOn.coneMap`. Conversely, for such a structure each `Δ(P_<x)` is PL homeomorphic
(`PLHomeomorphic`) to the boundary of a simplex.

*Needs:* §2.1; Tau Ceti `IsCombinatorialSphere`, `IsCombinatorialSphere.plHomeomorphic_standardSimplexBoundary`,
`PLHomeomorphic`, `TauCeti.IsPLOn.coneMap`; GeometricTopology §§1.6, 11.1.

**Checks.**

- The two-element chain `a < b` fails 2: `P_<b = {a}` realizes to a point, not to a sphere.
- The poset `{v, w} < {e, f} < {t}` with `t` above both edges: `P_<t` is the `4`-cycle, a circle, so
  `P` is the face poset of the closed disk with boundary the two-cell circle.
- The poset of a circle with one `0`-cell `v` and one `1`-cell `e` would be `v < e`; then `P_<e`
  realizes to a point, so no regular CW complex has it, in agreement with §1.1.

## Layer 3: shellings

### 3.1 Shellings, thinness and links

A finite simplicial complex `K` pure of dimension `d` is **shellable** if its facets admit a linear
order `F₁, …, F_t` such that for each `j ≥ 2` the intersection of the closed simplex of `F_j` with
the union of the closed simplices of `F₁, …, F_(j−1)` is pure of dimension `d − 1`, that is, a
nonempty union of facets of the boundary of `F_j`. Prove:

- shellability is decidable for complexes on a finite vertex type, through a checker that tests a
  given facet order and its specification theorem, and searches all orders;
- a shellable complex of dimension `d ≥ 1` is strongly connected: any two facets are joined by a
  sequence of facets in which consecutive ones share a ridge;
- **links.** The link of a face of a shellable complex is shellable, and a join of complexes is
  shellable iff each factor is; a simplex and the boundary of a simplex are shellable;
- **thinness.** For a nonempty finite poset `P`, `Δ(P)` is pure of dimension `d` iff `P̂` is
  graded of rank `d + 2`. In that case `P̂` is thin iff every ridge of `Δ(P)` lies in exactly two
  facets, where for `d = 0` the only ridge is the empty face, so that the condition says that `P`
  has exactly two elements. A ridge is a maximal chain with one rank removed, and the facets
  containing it correspond to the elements other than its neighbours of the interval of rank two
  in `P̂` between them; when the removed rank is the first or the last of `P`, that interval has
  `0̂` or `1̂` as an endpoint;
- **internal and end-rank conditions.** Call `P` *internally thin* if every interval `[x, z]` of
  `P` itself of rank two has exactly four elements. For `P` as above with `d ≥ 1`, `P̂` is thin iff
  `P` is internally thin and both *end-rank conditions* hold: every element of rank one covers
  exactly two minimal elements, and every element of corank one is covered by exactly two maximal
  elements. These are the intervals `[0̂, y]` and `[x, 1̂]` of rank two; for `d ≥ 1` the interval
  `[0̂, 1̂]` has rank at least three.

*Needs:* Tau Ceti `PreAbstractSimplicialComplex.IsPure`, `IsPure.link`,
`PreAbstractSimplicialComplex.link`, `join`, `simplex`, `simplexBoundary`,
`AbstractSimplicialComplex.orderComplex`; Mathlib `WithBot`, `WithTop`, `GradeOrder`, `Fintype`.

**Checks.**

- The boundary of a triangle with its three edges in any order is a shelling. Two triangles
  meeting at a single vertex are not shellable in either order.
- *End ranks.* For the two-element chain `P = {a < b}`, `P` has no interval of rank two, so it is
  internally thin, while `Δ(P)` is an edge whose two vertices are ridges in one facet each. In `P̂`
  the intervals `[0̂, b]` and `[a, 1̂]` have three elements, so `P̂` is not thin, and `b` is an
  element of rank one covering one minimal element.
- *Rank zero.* For an antichain `P` of `k` elements, `P̂` has the single interval `[0̂, 1̂]` of rank
  two, with `k + 2` elements: `P̂` is thin iff `k = 2`, when `Δ(P)` is the `0`-sphere.
- For the face poset of the two-cell circle, `P̂` is thin and `Δ(P)` is the `4`-cycle, in which each
  vertex lies in two edges.

### 3.2 Shellable pseudomanifolds are spheres

Prove:

- **the ball step.** Let `B` be a combinatorial `d`-ball and `σ` a `d`-simplex with
  `B ∩ σ` a nonempty union of facets of `∂σ`, all lying in the boundary of `B`. If the union is a
  proper subcomplex of `∂σ`, then `B ∪ σ` is a combinatorial `d`-ball, whose boundary is obtained
  from that of `B` by removing the interiors of the shared facets and adding the others; if it is
  all of `∂σ`, then `B ∪ σ` is a combinatorial `d`-sphere. A nonempty proper union of facets of
  `∂σ` is a combinatorial `(d − 1)`-ball (Rourke–Sanderson, Chapter 3, unions of balls);
- **the theorem.** A nonempty finite complex pure of dimension `d ≥ 1`, shellable, with every ridge
  in exactly two facets, is a combinatorial `d`-sphere (`IsCombinatorialSphere`). By induction along
  the shelling, every initial segment `F₁ ∪ ⋯ ∪ F_j` with `j < t` is a combinatorial `d`-ball whose
  boundary consists of the ridges lying in exactly one of its facets, and the last facet is
  attached along its whole boundary. In dimension `0` the complex is two points, the
  combinatorial `0`-sphere. If instead every ridge lies in at most two facets and some ridge in
  exactly one, the complex is a combinatorial `d`-ball;
- **cellular posets (Björner, Prop. 4.5).** If `P̂` is thin and `Δ(P)` is shellable, then `|Δ(P)|` is a combinatorial
  sphere of dimension `rank P̂ − 2`; for every non-minimal `x`, `Δ(P_<x)` is a combinatorial sphere,
  being the link in `Δ(P)` of a saturated chain from `x` to a maximal element of `P`, hence
  shellable by §3.1, with `P̂_≤x` thin; and `P` is the face poset of a regular CW decomposition of
  `|Δ(P)|` with PL characteristic maps, by §2.2;
- **the unaugmented form.** For `d ≥ 1`, if `P` is internally thin, satisfies both end-rank
  conditions and `Δ(P)` is shellable, then `Δ(P)` is a combinatorial `d`-sphere and `P` is the
  face poset of a regular CW decomposition of it. This is the preceding statement through the
  equivalence of §3.1; internal thinness alone does not suffice (§3.1 Checks).

*Needs:* §§2.2, 3.1; Tau Ceti `IsCombinatorialBall`, `IsCombinatorialSphere`,
`IsCombinatorialBall.isCombinatorialSphere_manifoldBoundary`, stellar equivalence up to relabeling
(`Subdivision/Stellar/*`); GeometricTopology §11.3.

**Checks.**

- The boundary of the octahedron, the boundary of the cube with its face poset, and the boundary of
  the simplex satisfy the theorem.
- The boundary of the `4`-simplex, with its five tetrahedra in any order, is a shelling whose last
  facet is attached along its whole boundary.
- *Pseudomanifolds that are not spheres.* In a triangulation of the suspension of two disjoint
  circles every edge lies in exactly two triangles, and the space is not a sphere; the complex is
  not strongly connected, so it is not shellable. A triangulated torus is strongly connected, has
  every edge in two triangles, and is not shellable, being no sphere.

## Worked examples

- The `n`-simplex and its boundary: face posets, order complexes (barycentric subdivisions), and
  shellings in the lexicographic order of facets.
- The cube `[0, 1]ⁿ` with its product cell structure is a finite regular CW complex whose face
  poset with `0̂` and `1̂` adjoined is thin and whose order complex is shellable.
- The circle with one vertex and one edge, and the `2`-sphere with one vertex and one `2`-cell:
  CW complexes outside the scope of Layer 2.

## Scope and ownership

- This roadmap owns regularity and normality of classical CW complexes, face posets of finite
  regular CW complexes, the reconstruction of such complexes from their face posets through order
  complexes, the recognition theorem for face posets in its topological and PL forms, shellability
  of finite simplicial complexes and of order complexes, and the theorem that thin shellable
  complexes are combinatorial spheres.
- GeometricTopology owns the simplicial polyhedra, their CW structures and the PL groupoid
  (Layers 1.6, 11.1, 11.3), consumed here; MobiusFunctionsOfLattices excludes EL- and
  CL-labelings and shellability, and this roadmap does not treat lexicographic shellability.
  EulerianPosetsAndCdIndex owns the enumerative theory of Eulerian posets, which includes the
  face posets of regular CW spheres with `0̂` and `1̂` adjoined; this roadmap does not prove that
  they are Eulerian.
- Not treated here: infinite regular CW complexes; decision procedures for whether a complex is a
  sphere; Gorenstein* posets; polytopality; the Bruhat order and other examples of CW posets from
  representation theory.

## Exact supplier contracts

### From Mathlib

- `Topology.CWComplex`, `Topology.RelCWComplex.map`, `openCell`, `closedCell`, `cellFrontier`,
  `RelCWComplex.Finite`, `RelCWComplex.Subcomplex` (`Mathlib/Topology/CWComplex/Classical/*`):
  Layer 1.
- `IsCompact.isClosedEmbedding`, `Metric.closedBall`, `Metric.sphere`, `EuclideanSpace`: §§1.1, 2.1.
- `LowerSet`, `Set.Iio`, `Set.Iic`, `WithBot`, `WithTop`, `GradeOrder`: §§1.2, 3.1.

### From Tau Ceti

- `AbstractSimplicialComplex.realizationCWComplex`, `injOn_characteristicMap_closedBall`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Basic.lean`): §§1.1, 1.2.
- `Topology.IsClosedEmbedding.relCWComplex`, `TauCeti/Topology/CWComplex/Comparison.lean`: §1.1–1.2.
- `isUnit_cellularIncidence_of_injective` (`TauCeti/AlgebraicTopology/Cellular/Regular.lean`): §1.1
  Checks.
- `AbstractSimplicialComplex.orderComplex`, `orderComplexMap`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex.lean`) and
  `orderComplexRealizationHomeomorph` (`TauCeti/AlgebraicTopology/SimplicialSet/Realization/OrderComplex.lean`):
  Layers 2–3.
- `PreAbstractSimplicialComplex.IsPure`, `link`, `join`, `simplex`, `simplexBoundary`,
  `IsCombinatorialBall`, `IsCombinatorialSphere`, `PLHomeomorphic`, `TauCeti.IsPLOn.coneMap`:
  §§2.2, 3.1, 3.2.

### From TauCetiRoadmap.GeometricTopology

- §11.1 (the realization, its CW structure, cones and joins), §1.6 (PL maps through charts) and
  §11.3 (combinatorial manifolds and their PL structures).

## References

- A. Björner, *Posets, regular CW complexes and Bruhat order*, European J. Combin. 5 (1984), 7–16:
  CW posets, Prop. 3.1 (recognition) and Prop. 4.5 (thin shellable posets).
- G. Danaraj and V. Klee, *Shellings of spheres and polytopes*, Duke Math. J. 41 (1974), 443–451:
  shellable pseudomanifolds are spheres or balls.
- A. T. Lundell and S. Weingram, *The Topology of CW Complexes*, Van Nostrand Reinhold (1969),
  Chapter III: regular complexes are normal, and the triangulation of regular complexes.
- C. P. Rourke and B. J. Sanderson, *Introduction to Piecewise-Linear Topology*, Springer (1972),
  Chapters 1–3.
- C. L. Douglas and C. Dorn, *Framed combinatorial topology*, arXiv:2112.14700, §1.3 and Lemma 3.27
  (use of thin shellable face posets, with the unaugmented thinness condition).
- A. Björner, *Shellable and Cohen–Macaulay partially ordered sets*, Trans. Amer. Math. Soc. 260
  (1980), 159–183: shellability of order complexes and its behaviour under links and joins.
