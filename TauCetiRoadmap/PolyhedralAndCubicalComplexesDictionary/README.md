# Roadmap: polyhedral and cubical complexes, a dictionary

**Summary.** Recent work on strict hyperbolization, one-relator groups, fixed points of random
groups, min–max theory and torsion invariants states its theorems in the vocabulary of polyhedral
and cubical complexes: complexes of convex cells of constant curvature, complexes of simplices, flag
complexes, cube complexes and their links, immersions, nonpositively curved and CAT(0) cube
complexes, hyperplanes, right-angled Artin groups and special cube complexes. This roadmap is a
dictionary of those notions. It defines each one at the generality the papers use, with the
elementary facts and Checks that show the formal definition is the intended one, and it proves no
theorem of the papers. The curvature κ is any real number, complexes are indexed by arbitrary types
with no finiteness or dimension bound, and a cell may be glued to itself along two different faces.

The headline statements are these.

- *Length structure.* For every complex of convex cells of curvature κ, the string pseudometric is
  an extended pseudometric for which the complex is a length space, and the identity from the weak
  topology to the metric topology is continuous.
- *Subdivision and topology.* The barycentric subdivision of such a complex is a complex of
  simplices with the same space, topology and string pseudometric, and the second subdivision is
  simplicial. Hence the weak topology is Hausdorff, and the open cells form a CW structure.
- *Salvetti complexes.* For every simple graph Γ, finite or not, the Salvetti complex is a
  nonpositively curved special cube complex whose fundamental group is the right-angled Artin group
  of Γ. The computation of the fundamental group rests on a general fact: attaching 2-cells to any
  space along loops at a point replaces its fundamental group at that point by the quotient by the
  normal closure of the classes of the loops.
- *Cubical metrics.* On the vertices of a cube complex the ℓ¹ string pseudometric is the
  combinatorial distance of the 1-skeleton, and in dimension at most n, for n ≥ 1, the ℓ² and ℓ¹
  string pseudometrics satisfy d₂ ≤ d₁ ≤ √n·d₂.
- *Fixed points.* Property FW of order n + 1 implies property FW of order n.

The roadmap sits on Mathlib's convex geometry, abstract simplicial complexes, CW complexes and
fundamental groups, and on Tau Ceti's convex polyhedra, realizations of simplicial complexes, Serre
graphs and polygonal complexes. LengthSpacesAndPointedLimitsDictionary gives the rescaled spaces
and the angle metric on spheres from which the spherical model spaces are made,
SpecialFunctionsRankOneSymmetricSpaces the hyperboloid distance of the hyperbolic ones, and
AlgebraicTopology the theorem on attaching 2-cells used for Salvetti complexes. The metric theory
of these complexes (Bridson's theorem on finitely many shapes, Gromov's link condition, the CAT(0)
geometry of CAT(0) cube complexes) is not part of this roadmap: it would rest on this dictionary
and on CATZeroSpaces, which treats CAT(0) spaces but not polyhedral complexes.

Of the layers below, Layer 1 treats model spaces and convex cells; Layer 2 polyhedral complexes,
their weak topology and string pseudometric; Layer 3 complexes of simplices, subdivision, the CW
structure and flag complexes; Layer 4 cube complexes and the grid complexes of min–max theory;
Layer 5 links; Layer 6 combinatorial maps and immersions; Layer 7 nonpositive curvature, CAT(0)
cube complexes, cubical metrics and property FW; Layer 8 hyperplanes; Layer 9 right-angled Artin
groups, Salvetti complexes and specialness.

## Conventions

- **Model spaces.** For κ ≠ 0 a point of M_κⁿ is a vector of the linear model ℝⁿ⁺¹: a unit vector
  when κ > 0, a point of the upper sheet of [x, x] = 1 for the Lorentz form
  [x, y] = x₀y₀ − x₁y₁ − ⋯ − xₙyₙ when κ < 0. The curvature only rescales the distance, by
  κ^(−1/2) or (−κ)^(−1/2). D_κ = π/√κ for κ > 0 and D_κ = ∞ otherwise. Witness: e₁ and e₂ are at
  distance π/2 in M_1¹ and π/4 in M_4¹. The Lorentz form is negative definite on the orthogonal
  complement of a point of ℍⁿ, so lengths and angles of vectors there, as in the links of 5.1, are
  taken for −[·, ·]. Witness: at (1, 0) ∈ ℍ¹ the vector (0, 1), orthogonal to (1, 0), has
  [v, v] = −1 and length 1.
- **Gluing conventions.** A complex is *weak* unless a statement says otherwise: two faces of one
  cell may be glued, while gluing a face to itself by an isometry other than the identity is
  excluded. *Regular* complexes embed every cell; *strict* complexes are regular, and two cells meet
  in one common face or not at all. Witness: the one-square torus is weak and not regular;
  `∂[0,1]³` is strict.
- **Cube side.** Cubes are the unit cubes `[0,1]^k` unless a side s is named. HW08 and Mun25 use
  `[−1,1]^k`, cubes of side 2, so their distances are twice ours. Witness: the diagonal of a square
  is √2 here and 2√2 in their normalisation.
- **Topology and metric.** A complex carries the weak topology, the quotient topology of its model
  cells. The string pseudometric lives on a type synonym; its topology is coarser in general.
  Connectedness, simple connectivity, CW structures and fundamental groups refer to the weak
  topology. Witness: the infinite fan of 2.2.
- **Graphs.** A 1-dimensional complex is a Tau Ceti `TauCeti.SerreGraph`, with loops and multiple
  edges; its darts are the oriented edges, and a germ at a vertex v is a dart starting at v, so a
  loop at v gives two germs. The graphs Γ of right-angled Artin groups and of flag complexes are
  Mathlib `SimpleGraph`s on arbitrary vertex types.
- **Commutators.** ⁅s, t⁆ = s t s⁻¹ t⁻¹, as in Mathlib. Witness: the boundary of the square of an
  edge {s, t} of a Salvetti complex, with x_s horizontal, read counterclockwise from the corner
  `(0,0)`, is s t s⁻¹ t⁻¹. Mathlib's product of fundamental-group classes composes loops in the
  reverse order (`FundamentalGroup.mul_def`: p * q is q followed by p), so as a class the same
  loop is t⁻¹ s⁻¹ t s = ⁅t⁻¹, s⁻¹⁆, the conjugate of ⁅s, t⁆⁻¹ by (t s)⁻¹.
- **Special.** *Special* means nonpositively curved with embedded two-sided hyperplanes, no direct
  self-osculation and no inter-osculation. HW08 calls the four hyperplane conditions A-special, for a
  simple complex that need not be nonpositively curved (9.3), and its own *special* omits
  two-sidedness (here *HW-special*). Direct self-osculation is taken in the oriented-wall form of
  HW08, Definition 3.1: a hyperplane directly self-osculates at (v; e₁, e₂) when it self-osculates
  there and e₁, e₂ lie in one oriented wall, so every self-osculation of a one-sided hyperplane is
  direct. Witness: the Klein-bottle square of 8.2.
- **Universes.** A complex is indexed by a type of an arbitrary universe. Where a property of a
  group G quantifies over cube complexes (property FW_n in 7.4, special groups in 9.4), the cube
  complexes are those indexed by types of the universe of G; the restriction loses nothing (7.4,
  9.4). Witness: the Salvetti complex of a graph on a vertex type V is indexed by the finite
  cliques, finite subsets of V, so it lies in the universe of V and of A_Γ.

## Layer 1: Model spaces and convex cells

### 1.1 Model spaces

For n ≥ 0 the model space M_κⁿ is the following metric space (LR24, §2.1, p. 12).

- κ = 0: Mathlib `EuclideanSpace ℝ (Fin n)`.
- κ > 0: the unit sphere of ℝⁿ⁺¹ with the angle metric, LengthSpacesAndPointedLimitsDictionary §3.1
  (`AngleSphere (n + 1)`), rescaled by κ^(−1/2) (LengthSpacesAndPointedLimitsDictionary §2.1,
  `Rescaled`).
- κ < 0: the hyperboloid ℍⁿ = {x ∈ ℝⁿ⁺¹ : [x, x] = 1, x₀ > 0} with the distance arcosh [x, y]
  (SpecialFunctionsRankOneSymmetricSpaces §2.1, `hyperboloid` and `hyperbolicDist`), rescaled by
  (−κ)^(−1/2).

An m-plane is an m-dimensional affine subspace when κ = 0, and the intersection of M_κⁿ with an
(m + 1)-dimensional linear subspace of ℝⁿ⁺¹ that meets it when κ ≠ 0. *Needs:* Mathlib
`EuclideanSpace`, `InnerProductGeometry.angle`, `Real.arcosh`, `Dilation`; Tau Ceti
`TauCeti.riemannianEDist_sphere`; LengthSpacesAndPointedLimitsDictionary §§2.1 and 3.1;
SpecialFunctionsRankOneSymmetricSpaces §2.1.

API, proved here:

- Each M_κⁿ is a metric space. For κ < 0 and n ≥ 1 this is the statement of
  SpecialFunctionsRankOneSymmetricSpaces §2.1 that arcosh [x, y] is a metric on ℍⁿ, transported to
  the subtype; M_κ⁰ is one point.
- For κ and κ′ both positive or both negative, the identity of the underlying set is a dilation of ratio
  √(κ/κ′) from M_κⁿ to M_κ′ⁿ (Mathlib `Dilation`), and it carries m-planes to m-planes.
- *Diameter.* For n ≥ 1 the diameter of M_κⁿ is D_κ: antipodal points realise π/√κ when κ > 0,
  and the space is unbounded otherwise. For n = 0, M_κ⁰ is two points at distance D_κ when κ > 0
  and a single point when κ ≤ 0.
- *Agreement.* For κ > 0 and n ≥ 1, the distance is κ^(−1/2) times the Riemannian distance of the
  round unit sphere (`TauCeti.riemannianEDist_sphere`). For n = 0 the round sphere puts its two
  points at infinite Riemannian distance, while M_κ⁰ puts them at D_κ. For κ < 0 and n ≥ 1,
  SpecialFunctionsRankOneSymmetricSpaces §2.1 identifies arcosh [x, y] with the Riemannian distance
  of the hyperboloid model.
- *Segments.* For κ ≠ 0 and points x ≠ y with d(x, y) < D_κ, the radial normalisation of the
  linear segment from x to y, parametrised by arc length, is a geodesic segment of length d(x, y);
  for κ = 0 the affine segment is.

**Checks.**

- In M_1², d(e₁, e₂) = arccos 0 = π/2; in M_4², d(e₁, e₂) = π/4.
- M_4ⁿ has diameter π/2 for n ≥ 1.
- In M_(−1)¹, the point (cosh t, sinh t) is at distance arcosh(cosh t) = |t| from (1, 0); in
  M_(−4)¹ the same two points are at distance |t|/2.
- M_0⁰ is a point of diameter 0, not D_0 = ∞; M_1⁰ is two points at distance π.
- For κ = 0 the 1-planes are the affine lines; in M_(−1)² the 1-plane {x₂ = 0} is the geodesic
  t ↦ (cosh t, sinh t, 0).

### 1.2 Convex cells

Let S be a finite nonempty subset of M_κⁿ. When κ > 0, assume that S lies in an open ball of radius
D_κ/2, that is, ⟨u, s⟩ > 0 for some unit vector u and all s ∈ S. The convex cell C spanned by S is
the convex hull of S (Mathlib `convexHull`) when κ = 0. When κ ≠ 0 it is the radial normalisation
of the convex hull of S in ℝⁿ⁺¹, by v ↦ v/‖v‖ when κ > 0 and by v ↦ v/√[v, v] when κ < 0; the hull
lies in the open half-space ⟨u, ·⟩ > 0, respectively in the open future cone, so the normalisation
is defined. A *face* of C is a nonempty set F = {x ∈ C : ℓ(x) = 0} for an affine functional (κ = 0)
or a linear functional (κ ≠ 0) ℓ with ℓ ≤ 0 on C; ℓ = 0 gives C itself. The dimension of C is
that of its affine span (κ = 0), or one less than that of its linear span (κ ≠ 0); vertices and
edges are the faces of dimension 0 and 1; the relative interior of C is C minus its proper faces
(LR24, §2.1.1, p. 12, where faces are the intersections with hyperplanes having C on one side).
*Needs:* 1.1; Mathlib `convexHull`, `IsExposed`, `intrinsicInterior`; Tau Ceti
`TauCeti.IsConvexPolyhedron`, `TauCeti.IsPolyhedralFace`, `Set.Finite.isConvexPolyhedron_convexHull`,
`IsExposed.trans_of_isConvexPolyhedron`, `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`,
`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`.

API, proved here:

- *Charts.* For κ > 0 the gnomonic chart x ↦ x/⟨u, x⟩ maps the open hemisphere ⟨u, ·⟩ > 0
  bijectively onto the affine hyperplane ⟨u, ·⟩ = 1; for κ < 0 the Klein chart x ↦ x/x₀ maps ℍⁿ
  onto the open unit ball of the hyperplane x₀ = 1. A chart maps C onto the convex hull of the image
  of S (`Set.Finite.isConvexPolyhedron_convexHull`), and carries the faces of C exactly onto its
  nonempty exposed faces (`TauCeti.IsPolyhedralFace`), preserving dimensions and relative
  interiors. For κ = 0 the faces are themselves the nonempty exposed faces.
- C has finitely many faces (`TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`); a face of a face
  is a face (`IsExposed.trans_of_isConvexPolyhedron`); every face is the cell spanned by the
  vertices it contains; the vertices of C lie in S, possibly as a proper subset; and the relative
  interiors of the faces partition C.
- *Isometries.* An isometry between two cells, for the metrics of M_κ, is the restriction of an
  affine isometry between their affine spans (κ = 0), or of a linear map between their linear spans
  preserving the inner product, respectively the Lorentz form (κ ≠ 0). Distances determine the Gram
  matrix (cosines for κ > 0, hyperbolic cosines for κ < 0, inner products of differences for
  κ = 0), and the Gram matrix determines linear relations, because the Lorentz form restricted to a
  span of points of ℍⁿ is nondegenerate. Hence an isometry of cells carries faces onto faces,
  preserving dimensions, vertices and relative interiors, and it is determined by its values on the
  vertices.
- *Convexity.* For x, y ∈ C the segment of 1.1 from x to y lies in C.

**Checks.**

- For κ = 0 the cells in ℝⁿ are exactly the nonempty bounded convex polyhedra
  (`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`), with the same faces.
- In M_1², S = {e₁, e₂, e₃} with u = (1, 1, 1)/√3 spans the closed positive octant of the sphere: a
  2-cell with 3 vertices, 3 edges of length π/2 and 7 faces.
- e₁ and −e₁ span no cell: every point c of the sphere has d(c, e₁) + d(c, −e₁) = π, so no open
  ball of radius π/2 contains both.
- For 0 < θ < π/2, the points (1, 0, 0), (cos θ, sin θ, 0) and (cos 2θ, sin 2θ, 0) of M_1² have a
  triangle as chordal convex hull, while the cell they span is the arc from (1, 0, 0) to
  (cos 2θ, sin 2θ, 0): dimension 1, two vertices, and the middle point of S is not a vertex. In
  M_(−1)², the points (cosh t, sinh t, 0) for t = −1, 0, 1 likewise span a segment of length 2 with
  two vertices.
- A single point spans a 0-cell with one face.
- The triangle with vertices (0, 0), (1, 0), (0, 1) in ℝ² has exactly two self-isometries: the
  identity and the swap of (1, 0) and (0, 1), the only vertex permutations preserving the edge
  lengths 1, 1, √2.

### Examples

Euclidean space, round spheres of every radius and hyperbolic space in the hyperboloid model;
polygons and polytopes, the spherical octant triangle, arcs and hyperbolic segments.

### Dependencies

1.1 uses Mathlib's Euclidean spaces, angles and dilations, Tau Ceti's round distance on spheres,
rescaling and the angle sphere from LengthSpacesAndPointedLimitsDictionary §§2.1 and 3.1, and the
hyperboloid distance from SpecialFunctionsRankOneSymmetricSpaces §2.1. 1.2 uses 1.1, Mathlib's
convex hulls and exposed sets, and Tau Ceti's convex polyhedra, their faces and the Minkowski–Weyl
theorem.

## Layer 2: Polyhedral complexes

### 2.1 Polyhedral complexes

An M_κ-polyhedral complex K consists of an index type Λ, for each λ ∈ Λ a dimension n_λ and a cell
C_λ ⊆ M_κ^(n_λ) (1.2), and an equivalence relation ∼ on the disjoint union of the C_λ, with
quotient map p onto K, such that:

- (a) p is injective on the relative interior of every face of every C_λ;
- (b) if p x = p x′, where x lies in the relative interior of the face F of C_λ and x′ in that of
  the face F′ of C_μ, there is an isometry h from F onto F′ with h x = x′ and p ∘ h = p on F.

(LR24, §2.1.2, p. 13, whose cell complexes are the strict ones below and which reports that
Bridson–Haefliger, Definition I.7.37, allow two faces of one cell to be glued; Mun25, §2.2, p. 7,
for cubes.) The *cells* of K are the images p(F) of faces, the *open cells* the images of their
relative interiors; the dimension of K is the supremum in ℕ∞ of the dimensions
of the C_λ, 0 for the empty complex; a *subcomplex* is a set of cells closed under taking faces,
itself a complex indexed by the faces whose images it contains; the *k-skeleton* is the subcomplex
of cells of dimension at most k. K is *finite* if Λ is, and *locally finite* if every cell is the
image of a face of C_λ for finitely many λ; both notions depend on the index family, not only on
the space and its cells (one segment indexed by infinitely many copies of itself, all identified,
is neither). The *shapes* of K are the isometry classes of the C_λ. K is *regular* if p is
injective on every C_λ, and *strict* if it is regular and any two cells p(C_λ), p(C_μ) are disjoint
or meet in the image of a face of each. *Needs:* 1.2; Mathlib `Setoid`, `Quotient`, `Isometry`,
`ENat`.

API, proved here:

- *Generated relations.* For every family of isometries between faces of the C_λ, the equivalence
  relation it generates satisfies (b): restrict each generator along a chain to the face whose
  relative interior contains the point, and compose, using that isometries of cells carry faces to
  faces (1.2). So a complex is the same as a family of cells with face isometries whose generated
  relation satisfies (a); every example below is built this way.
- *Canonical isometries.* The isometry h of (b) is unique: two choices differ by a self-isometry g
  of F with p ∘ g = p, which (a) makes the identity on the relative interior, hence on F. Canonical
  isometries compose and restrict to faces.
- The open cells partition K, two open cells meeting only if they are equal; each cell has a
  well-defined dimension; in a regular complex each p restricted to C_λ is a bijection onto its
  cell.

**Checks.**

- A convex polygon in ℝ² with the trivial relation is a strict 2-dimensional M_0-complex.
- The *one-square torus*: `[0,1]²` with the two translations identifying opposite sides. Condition
  (a) holds, since no open edge is glued to itself; it has one vertex, two edges and one square,
  and it is not regular, since the four corners become one point.
- `∂[0,1]³`, its six squares glued along common edges in ℝ³, is strict, with 6, 12 and 8 cells of
  dimensions 2, 1 and 0.
- The *folded-edge triangle*, one triangle with one edge glued to itself by the flip, satisfies (b)
  and violates (a): the open edge maps two-to-one away from its midpoint, which the flip fixes.
- Two triangles glued along two pairs of edges that share a vertex, the third edges free, form a
  regular complex that is not strict: the two cells meet in the union of two edges, which is not a
  face.
- The chain Δ⁰ ⊂ Δ¹ ⊂ Δ² ⊂ ⋯ of standard simplices, each glued as a face of the next, has infinite
  dimension and is not locally finite; a finite complex has finite dimension.
- A Tau Ceti `TauCeti.FinitePolyhedralComplex` in `EuclideanSpace ℝ (Fin n)` all of whose cells are
  bounded is a finite strict M_0-complex, indexed by its cells, with x ∼ y when x = y in the ambient
  space; strictness is its `inter_face` field.

### 2.2 The weak topology and the string pseudometric

K carries the quotient topology of p, each C_λ having the subspace topology of M_κ^(n_λ). A string
from x to y is a finite sequence x = x₀, x₁, …, x_m = y with indices λ₁, …, λ_m and points
a_i, b_i ∈ C_(λ_i) with p a_i = x_(i−1) and p b_i = x_i; its length is the sum of the distances
d(a_i, b_i) in M_κ. The string pseudometric d_K(x, y) ∈ [0, ∞] is the infimum of the lengths of
strings from x to y, and ∞ when there is none (Lea13, Appendix A, p. 23, where strings and this
infimum are defined on connected strict cube complexes and connected strict complexes of
all-right spherical simplices; LR24, §2.1.4, p. 14, where K is given this intrinsic
pseudometric). *Needs:* 2.1, 1.1, 1.2; Mathlib `PseudoEMetricSpace`,
`Topology.IsQuotientMap`, `eVariationOn`; Tau Ceti `TauCeti.IsLengthSpace`,
`TauCeti.IsLengthSpace.of_exists_eVariationOn_lt`.

API, proved here:

- d_K is an extended pseudometric on a type synonym of K (reverse and concatenate strings; the
  string with m = 0 gives d_K(x, x) = 0).
- p restricted to each C_λ is 1-Lipschitz from the metric of M_κ to d_K.
- *Length space.* (K, d_K) is a length space (Tau Ceti `TauCeti.IsLengthSpace`, through
  `TauCeti.IsLengthSpace.of_exists_eVariationOn_lt`): the segments of 1.2 in the cells of a string
  concatenate to a curve whose variation is at most the length of the string, because p is
  1-Lipschitz on cells.
- The identity from K with the weak topology to (K, d_K) is continuous: p is a quotient map, and
  it is continuous on each C_λ.

Cited, not proved here: when K is connected and has finitely many shapes, d_K is a complete
geodesic metric (Bridson's theorem, Bridson–Haefliger Theorem I.7.50, as quoted in LR24, §2.1.4,
p. 14); for a connected strict cube complex, or a connected strict complex of all-right spherical
simplices (Leary's cubical and simplicial complexes, which he takes from Bridson–Haefliger,
Example I.7.40), of any dimension, d_K is a metric (Lea13, Appendix A, p. 23), and it is
complete exactly when there is no infinite ascending chain of cells (Lea13, Theorem A.6, p. 24).

**Checks.**

- Two vertices a ≠ b joined, for every n ≥ 1, by an edge of length 1/n form a regular M_0-complex in
  which d_K(a, b) = 0: d_K is only a pseudometric. (LengthSpacesAndPointedLimitsDictionary §4.2 has
  the simplicial version.)
- The boundary of the unit square, four unit edges glued cyclically, has opposite corners at
  d_K-distance 2, not √2.
- In the one-square torus the vertex is at distance √2/2 from the centre of the square and at
  distance 1/2 from the midpoint of each edge.
- The *infinite fan*, unit segments `[0,1]` indexed by ℕ glued at 0: the union U of the
  half-open segments `[0, 1/(i+1))` on the i-th segment is open in the weak topology but contains
  no d_K-ball about the vertex, so the two topologies differ, and the weak topology is not first
  countable at the vertex.
- The ray of edges [v_n, v_(n+1)], n ≥ 0, of lengths 2^(−n) is a connected simplicial
  M_0-complex with infinitely many shapes and no infinite ascending chain of cells, in which
  d_K(v_m, v_n) = 2^(1−m) − 2^(1−n) for m ≤ n, so (v_n) is Cauchy, and it has no limit: a point of
  [v_k, v_(k+1)] is at distance at least 2^(−k−1) from every v_n with n ≥ k + 2. Leary's criterion
  needs unit cells. (LengthSpacesAndPointedLimitsDictionary §4.2 has the same ray.)

### Examples

Polygons, the boundary of the cube, the one-square torus, the folded-edge triangle (a non-example),
two triangles glued along two edges, the chain of standard simplices, Tau Ceti's finite polyhedral
complexes, edges of lengths 1/n between two vertices, the infinite fan.

### Dependencies

2.1 uses 1.2 and Mathlib's quotients and isometries. 2.2 uses 2.1, 1.1 and 1.2, Mathlib's quotient
maps and variation, and Tau Ceti's length spaces.

## Layer 3: Complexes of simplices, subdivision and the CW structure

### 3.1 Complexes of simplices

A *geodesic k-simplex* is a cell of dimension k with k + 1 vertices. A *complex of simplices* is an
M_κ-polyhedral complex all of whose cells C_λ are geodesic simplices; by 1.2 a face isometry of
simplices is determined by its bijection of vertices. The vertices of K are the images of the
vertices of the C_λ. K is *simplicial* if p is injective on the vertices of each C_λ and two cells
of K with the same set of vertices in K are equal. A *Δ-complex structure* is a linear order on the
vertices of each C_λ such that every canonical isometry of 2.1 preserves the orders (Hat02, §2.1,
pp. 103–104). The *vertex scheme* of a simplicial K is the abstract simplicial complex (Mathlib
`AbstractSimplicialComplex`) on the vertices of K whose faces are the vertex sets of its cells
(Mun25, §2.2, p. 7, "simplicial"). For a simplex with vertices v₀, …, v_k, the *barycentric
coordinates* of x are the coefficients tᵢ ≥ 0 with Σ tᵢ = 1 such that x is Σ tᵢvᵢ (κ = 0), or the
normalisation of Σ tᵢvᵢ (κ ≠ 0). *Needs:* 2.1, 2.2, 1.2; Mathlib `AbstractSimplicialComplex`;
Tau Ceti `AbstractSimplicialComplex.Realization`, `AbstractSimplicialComplex.faceInclusion`,
`AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`,
`AbstractSimplicialComplex.standardGeometricComplex`; LengthSpacesAndPointedLimitsDictionary §§4.1
and 4.2.

API, proved here:

- Barycentric coordinates are preserved by isometries of simplices, which are linear (κ ≠ 0) or
  affine (κ = 0) by 1.2.
- *Simplicial means strict.* A complex of simplices is simplicial exactly when it is strict. If it
  is simplicial, a canonical isometry between two faces of one C_λ fixes their vertices, hence is
  the identity, so p is injective on C_λ; and two cells meet in the cell spanned by their common
  vertices. Conversely, in a strict complex two cells with the same vertices meet in a face of each
  containing all their vertices, so they are equal.
- *Realization.* A simplicial K is homeomorphic, for the weak topologies, to the realization of its
  vertex scheme (Tau Ceti `AbstractSimplicialComplex.Realization`), by barycentric coordinates,
  carrying the cells to the images of `AbstractSimplicialComplex.faceInclusion`; both sides are
  quotients of their simplices (`AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`).
  Conversely, the realization of every abstract simplicial complex is a simplicial M_0-complex of
  regular simplices with edges of length √2, the convex hulls of standard basis vectors.
- *Agreement with piecewise Euclidean metrics.* For a flat piecewise Riemannian metric g on an
  abstract simplicial complex L (LengthSpacesAndPointedLimitsDictionary §4.1), the M_0-complex of
  Euclidean simplices with the edge lengths of g is simplicial with vertex scheme L, and under the
  homeomorphism above its string pseudometric is the length pseudometric d_g of
  LengthSpacesAndPointedLimitsDictionary §4.2: a string is a simplexwise affine path of the same
  length, and each simplexwise C¹ piece of a path is at least as long as the segment between its
  ends.

**Checks.**

- The *one-vertex circle*, one edge with its two ends glued, is a complex of simplices with one
  vertex and one edge, and it is not simplicial. The smallest simplicial circle has 3 vertices:
  with 2 vertices, the two edges have the same vertex set.
- The *two-triangle torus*, `[0,1]²` cut along a diagonal with opposite sides glued, has 1 vertex,
  3 edges and 2 triangles, so its Euler characteristic is 0. It is a Δ-complex and not simplicial.
- The *cyclic triangle*, one triangle whose three edges are glued by the isometries
  [v₀, v₁] → [v₁, v₂] → [v₂, v₀] (boundary word a a a), satisfies (a) and admits no Δ-complex
  structure: preserving orders along the three gluings forces v₀ < v₁ < v₂ < v₀ or the reverse
  (Hat02, §2.1, p. 104, the identification preserving a cyclic orientation of the edges).
- The 2-sphere as one 2-simplex with its whole boundary collapsed to a point, a simplicial set
  with one nondegenerate 2-simplex, is not a complex of simplices: in a complex of simplices the
  three edges of a 2-simplex are 1-dimensional cells of K.
- The realization of the boundary of the abstract 2-simplex is the simplicial circle with 3
  vertices.

### 3.2 Barycentric subdivision

The barycentre b(F) of a face F of a cell is the average of its vertices (κ = 0), or the
normalisation of their sum (κ ≠ 0); it lies in the relative interior of F, and isometries of cells
preserve barycentres. The barycentric subdivision K′ of an M_κ-polyhedral complex K has one model
simplex [b(F₀), …, b(F_k)] for each λ and each chain F₀ ⊊ ⋯ ⊊ F_k of faces of C_λ, with two
points equivalent when their images in K agree (LR24, §2.1.2, p. 13, the subdivision B(X)).
*Needs:* 3.1, 2.2, 2.1; Tau Ceti `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`.

API, proved here:

- K′ is a complex of simplices: conditions (a) and (b) for K′ follow from those of K, since the
  relative interior of a face of [b(F₀), …, b(F_k)] lies in the relative interior of its largest
  face F_j, and canonical isometries carry chains to chains.
- The inclusions of the model simplices in the C_λ induce a homeomorphism from K′ onto K for the
  weak topologies, carrying d_(K′) to d_K: a string of K′ is a string of K, and a segment in one
  cell of K crosses finitely many simplices of the subdivision of that cell, in subsegments of the
  same total length.
- Every simplex of K′ has distinct vertices in K′: they lie in open cells of K of distinct
  dimensions.
- If every simplex of a complex of simplices L has distinct vertices, then L′ is simplicial
  (Hat02, §2.1, Exercise 23, p. 133, for Δ-complexes): a cell of L′ is located by the chain of
  cells of L through its vertices, and distinct vertices place that chain in a unique way in the
  top simplex. Hence the second subdivision K″ is simplicial.
- For simplicial K, the vertex scheme of K′ is the barycentric subdivision of the vertex scheme of
  K (Tau Ceti `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`, the order complex of
  the face poset).

**Checks.**

- For the one-vertex circle, K′ has two vertices (the vertex and the midpoint of the edge) and two
  edges with the same two ends: its simplices have distinct vertices and it is not simplicial. K″ is
  a simplicial 4-cycle.
- The subdivision of one triangle has 7 vertices, 12 edges and 6 triangles, so Euler
  characteristic 1.
- In the one-vertex circle with an edge of length 1, the vertex and the midpoint are at distance
  1/2 in K and in K′.

### 3.3 The CW structure

For every M_κ-polyhedral complex K, the weak topology is Hausdorff, and the open cells of K, with
characteristic maps parametrising the faces F of the C_λ by closed balls, form a CW structure on K
(Mathlib `Topology.CWComplex` on `Set.univ`) whose n-cells are the open cells of dimension n and
whose n-skeleton is the n-skeleton of 2.1 (Hat02, §2.1, p. 104, for Δ-complexes; HW08, Definition
2.1, p. 4, for cube complexes). *Needs:* 3.2, 3.1, 2.1, 1.2; Mathlib `Topology.CWComplex`,
`gaugeRescaleHomeomorph`, `T2Space`, `FundamentalGroup`; Tau Ceti
`AbstractSimplicialComplex.instT2SpaceRealization`, `AbstractSimplicialComplex.realizationCWComplex`,
`TauCeti.exists_path_homotopic_skeletonLT`, `TauCeti.exists_homotopicRel_skeletonLT_finrank`.

API, proved here:

- *Hausdorff.* K is homeomorphic to K″ (3.2), which is homeomorphic to the realization of its
  vertex scheme (3.1), a Hausdorff space (`AbstractSimplicialComplex.instT2SpaceRealization`).
- *Cells.* The characteristic map of the open cell p(relint F) is p composed with a homeomorphism
  from the closed unit ball of ℝ^(dim F) onto F that carries the open ball onto the relative
  interior (`gaugeRescaleHomeomorph`, after identifying the span of F, or its chart, with ℝ^(dim F)
  and moving b(F) to 0). Condition (a) makes it injective on the open ball; the boundary sphere
  lands in finitely many cells of lower dimension; and the weak-topology axiom is the quotient
  topology of p. For simplicial K the cells are those of Tau Ceti's
  `AbstractSimplicialComplex.realizationCWComplex` under the homeomorphism of 3.1.
- *Fundamental groups.* For a vertex x, every loop at x is homotopic to a loop in the
  1-skeleton (`TauCeti.exists_path_homotopic_skeletonLT`), and homotopies of loops compress into
  the 2-skeleton (`TauCeti.exists_homotopicRel_skeletonLT_finrank`, for the square), so the
  inclusion of the 2-skeleton induces an isomorphism of fundamental groups at x.

**Checks.**

- The one-square torus has one 0-cell, two 1-cells and one 2-cell; `∂[0,1]³` has 8, 12 and 6, with
  Euler characteristic 2.
- The folded-edge triangle of 2.1 shows why (a) is imposed: there, the characteristic map of the
  folded edge would not be injective on the open interval.
- The infinite fan is a CW complex that is not compact, while each of its closed cells is.

### 3.4 Flag complexes, clique complexes and full subcomplexes

The *clique complex* of a simple graph G on a type V (Mathlib `SimpleGraph`) is the abstract
simplicial complex on V whose faces are the finite nonempty cliques (Mathlib
`SimpleGraph.IsClique`). An abstract simplicial complex L is *flag* if every finite nonempty set of
vertices that are pairwise joined by edges of L is a face; a simplicial M_κ-complex is flag when
its vertex scheme is. A subcomplex L′ of L is *full* if every face of L whose vertices are all
vertices of L′ is a face of L′ (Mun25, §2.2, p. 7; HW08, Definitions 2.1 and 2.9, pp. 4 and 6–7;
Lea13, Definition B.2, p. 25). *Needs:* Mathlib `SimpleGraph`, `SimpleGraph.IsClique`,
`AbstractSimplicialComplex`; Tau Ceti `AbstractSimplicialComplex.restrict`,
`AbstractSimplicialComplex.join`, `TauCeti.ripsComplex`.

API, proved here:

- A complex is flag exactly when it is the clique complex of its 1-skeleton graph, and clique
  complexes are flag.
- The full subcomplex spanned by a set W of vertices is Tau Ceti's `AbstractSimplicialComplex.restrict`
  to W; full subcomplexes of flag complexes are flag.
- The join of two flag complexes (Tau Ceti `AbstractSimplicialComplex.join`) is flag: a set of
  pairwise joined vertices of the join splits into pairwise joined sets of the two factors.

**Checks.**

- For r ≥ 0, Tau Ceti's `TauCeti.ripsComplex x r` has the faces of the clique complex of the graph
  in which i ≠ j are adjacent when d(x i, x j) ≤ 2r. For r < 0 it has no faces at all, not even
  the singletons of the clique complex.
- The boundary of a 2-simplex is not flag: its three vertices are pairwise joined. The 4-cycle is
  flag.
- In the 4-cycle a b c d, the vertices a and c span a full subcomplex, while the edge ab with the
  vertex c is not full: it misses the edge bc.

### Examples

The one-vertex circle, the two-triangle torus, the cyclic triangle, the collapsed 2-simplex (a
non-example), realizations of abstract simplicial complexes, subdivisions, Rips complexes, cycles of
length 3 and 4.

### Dependencies

3.1 uses 2.1, 2.2 and 1.2, Mathlib's abstract simplicial complexes, Tau Ceti's realizations, and the
piecewise Riemannian metrics of LengthSpacesAndPointedLimitsDictionary §§4.1 and 4.2. 3.2 uses 3.1,
2.2, 2.1 and Tau Ceti's barycentric subdivision. 3.3 uses 3.2, 3.1, 2.1 and 1.2, Mathlib's CW
complexes and gauge rescaling, and Tau Ceti's Hausdorffness and CW structure of realizations and its
cellular compression. 3.4 uses Mathlib's graphs and cliques and Tau Ceti's restrictions, joins and
Rips complexes.

## Layer 4: Cube complexes

### 4.1 Cube complexes

For s > 0, a *cube complex of side s* is an M_0-polyhedral complex (2.1) all of whose cells C_λ are
cubes `[0,s]^k` in `EuclideanSpace ℝ (Fin k)`, k ≥ 0; a *cube complex* has side 1 (HW08,
Definition 2.1, p. 4; Mun25, §2.2, p. 7). The faces of a
cube fix some coordinates at 0 or s, and the isometries between faces are the cube isometries,
coordinate permutations followed by reflections. A cube complex is a `CubeComplex`: an index type,
a dimension for each index, and an equivalence relation on the disjoint union of the cubes
`unitCube k` satisfying (a) and (b) of 2.1 for the faces `cubeFace f`, where f fixes each
coordinate at 0 or 1 or leaves it free, and their relative interiors `cubeFaceInterior f`. Its
space is the quotient `CubeComplex.Space` by `CubeComplex.proj`, its dimension is
`CubeComplex.dimension`, and its vertices, the images of the vertices of its cubes, are the points
satisfying `CubeComplex.IsVertex`. A strict cube complex is a *cubical complex*:
LR24, §2.1.2, p. 13, calls a complex of cubes cubical when every cube embeds and two cubes are
disjoint or meet in a cell, which is strictness (2.1), since a cell of K inside the image of an
embedded cube is the image of one of its faces. Leary uses the same term and separates cube
complexes from cubical complexes (Lea13, Appendix C, p. 29), taking both definitions from
Bridson–Haefliger, Example I.7.40, as Appendix A, p. 23, and Appendix C say. The
*1-skeleton graph* of a cube complex is the Tau Ceti `TauCeti.SerreGraph` whose vertices are the
0-cells and whose darts are the edges of K with one of their two orientations, `rev` reversing the
orientation and the source being the initial vertex; condition (a) of 2.1 makes the two
orientations of an edge distinct, loops included. The *product* X × Y of two cube complexes has the
cubes C_λ × C_μ, with the product relation (products as HW08, Lemma 3.5, p. 11, uses them).
*Needs:* 2.1, 2.2, 3.3; Mathlib `EuclideanSpace`, `IsometryEquiv`,
`Topology.IsQuotientMap.continuous_lift_prod_left`,
`Topology.IsQuotientMap.continuous_lift_prod_right`; Tau Ceti `TauCeti.SerreGraph`,
`TauCeti.PolygonalComplex`.

API, proved here:

- *Side.* Scaling every cube by s′/s gives a bijection from the cube complexes of side s onto those
  of side s′, with the same cells, and it multiplies the string pseudometric by s′/s.
- *Products.* X × Y is a cube complex, with cells the products of cells, of dimension
  dim X + dim Y when X and Y are nonempty. The bijection from X × Y onto the product of the two
  spaces is continuous; when Y
  is finite it is a homeomorphism, since the product of a quotient map with a locally compact space
  is a quotient map (`Topology.IsQuotientMap.continuous_lift_prod_left`,
  `Topology.IsQuotientMap.continuous_lift_prod_right`).
- *Low dimensions.* Up to the choice of the index family (complexes with the same space and the
  same cells, such as one edge indexed by itself and the same edge indexed by itself and its two
  end points), the cube complexes of dimension at most 1 correspond to the Serre graphs, through
  the 1-skeleton graph; a graph gives the complex indexed by its vertices and edges. Up to the same
  choice, the cube complexes of dimension at most 2 correspond to the Tau Ceti
  `TauCeti.PolygonalComplex`es all of whose faces have 4 sides: the graph is the 1-skeleton graph,
  and each square is a face whose boundary path reads its four edges counterclockwise from the
  corner `(0,0)`. A cube complex gives one polygonal complex, while the eight choices of a starting
  corner and a direction for each face give polygonal complexes with the same cube complex.

Cited, not proved here: HW08, Definition 2.1, builds a cube complex as a CW complex whose closed
cells are cubes `[−1,1]^k` with attaching maps that restrict to isometries on faces; translating
`[−1,1]^k` to `[0,2]^k` matches these with the cube complexes of side 2 here (Conventions).

**Checks.**

- The one-square torus is a cube complex that is not strict. Its 1-skeleton graph is the rose with
  two petals (Tau Ceti `TauCeti.SerreGraph.rose` on two petals): one vertex and four darts.
- The Salvetti complex of a nonempty graph (9.2, below) is not strict, its edges being loops; for
  the empty graph it is a point, which is strict.
- `∂[0,1]³` is a strict cube complex.
- The diagonal of a square is √2 at side 1 and 2√2 at side 2.
- The product of two trees, each a 1-dimensional cube complex, is a square complex; the product of
  the line with vertex set ℤ with itself is the square tiling of ℝ².

### 4.2 The grid complexes I(m, j)

For j ≥ 0, I(1, j) is the cube complex of side 3^(−j) that subdivides `[0,1]` at the points
i·3^(−j), 0 ≤ i ≤ 3^j, and I(m, j) is its m-fold product (4.1), a strict cube complex of side
3^(−j) whose cells are the products of cells of I(1, j), realised in `[0,1]^m`. For a subcomplex X of
I(m, k), the refinement X(j) is the subcomplex of I(m, k + j) of the cells contained in cells of X,
and for i ≥ j the *nearest-vertex map* n(i, j) sends each vertex of X(i) to the vertex of X(j)
closest to it in the Euclidean distance (MN17, §2.1, pp. 5–6; Zho20, Appendix A, p. 37, which
cites Pitts' book for n(i, j)). With k = 0 these are the X(j) and n(i, j) of both sources, whose X
there is a subcomplex of I^m = I(m, 0) and whose X(j) lies in I(m, j); for a subcomplex Y of
I(m, k) both sources index the refinement relative to k, as here, writing Y(l) for the subcomplex
of I(m, k + l) (MN17, §2.12, p. 10; Zho20, Appendix A, p. 37). *Needs:* 4.1, 2.2; Mathlib
`EuclideanSpace`, `round`.

API, proved here:

- The space of I(m, j) is `[0,1]^m` with the Euclidean topology, and its string pseudometric is the
  Euclidean distance: a segment in the convex set `[0,1]^m` crosses finitely many cubes.
- *Counts.* I(m, j) has C(m, q)·3^(jq)·(3^j + 1)^(m−q) cells of dimension q.
- *Refinement.* X(j) has the same underlying set as X, and each q-cube of I(m, k) is the union of
  3^(jq) q-cubes of I(m, k + j).
- *Nearest vertices.* For a vertex x of X(i), the nearest vertex of I(m, k + j) is unique and is
  obtained by rounding each coordinate to the nearest multiple of 3^(−(k+j)): a tie would need
  a·3^(−(k+i)) = (b + 1/2)·3^(−(k+j)), that is 2a = (2b + 1)·3^(i−j), with an even left side and an
  odd right side. Rounding keeps every coordinate of x that is a multiple of 3^(−k) and keeps the
  others in the same interval between consecutive multiples of 3^(−k), so the nearest vertex lies in
  every cell of X containing x, and n(i, j) lands in X(j). n(i, i) is the identity.

**Checks.**

- I(m, j) has (3^j + 1)^m vertices and 3^(jm) top cubes; I(2, 1) has 16 vertices, 24 edges and 9
  squares, with Euler characteristic 1.
- I(1, 0) is `[0,1]` with two vertices and one edge.
- n(1, 0) sends 0 and 1/3 to 0, and 2/3 and 1 to 1.
- n(2, 0) = n(1, 0) ∘ n(2, 1) at 4/9 and 5/9: 4/9 ↦ 1/3 ↦ 0 and 4/9 ↦ 0 directly, 5/9 ↦ 2/3 ↦ 1 and
  5/9 ↦ 1 directly.

### Examples

The one-square torus, the boundary of the cube, trees and their products, the square tiling, the
grid complexes I(m, j) and their refinements.

### Dependencies

4.1 uses 2.1, 2.2 and 3.3, Mathlib's Euclidean spaces and quotient maps of products, and Tau Ceti's
Serre graphs and polygonal complexes. 4.2 uses 4.1, 2.2 and Mathlib's rounding. The Check of 4.1
on Salvetti complexes looks ahead to their definition in 9.2, which rests on 4.1 and not on that
Check.

## Layer 5: Links

### 5.1 Links of cells

Let F be a face of a cell C ⊆ M_κⁿ. For κ = 0, let T be the tangent cone of C at a point of the
relative interior of F, the cone spanned by the vectors y − x for y ∈ C, and N the orthogonal
complement in the direction of the affine span of C of the direction of the affine span of F. For
κ ≠ 0, let T be the cone in ℝⁿ⁺¹ spanned by C and by the negatives of the points of F, the tangent
cone of the cone over C at a point over the relative interior of F, and N the orthogonal complement
in the linear span of C of the linear span of F, for the inner product (κ > 0) or the Lorentz form
(κ < 0). Let ⟨·, ·⟩_N be the restriction to N of the Euclidean inner product (κ ≥ 0), respectively
of the negative −[·, ·] of the Lorentz form (κ < 0); it is positive definite, since for κ < 0 the
span of F contains a point x of ℍⁿ, with [x, x] = 1 > 0, and the Lorentz form is negative definite
on the orthogonal complement of x. The *link* Lk(F, C) is the set of vectors v of T ∩ N with
⟨v, v⟩_N = 1, with the angle metric arccos ⟨u, v⟩_N: the unit tangent vectors at a point of F that
are orthogonal to F and point into C. For a cell σ of an M_κ-polyhedral complex K, the link
Lk(σ, K) is the M_1-polyhedral complex with one cell Lk(F, C_λ) for each pair (λ, F) with F a
proper face of C_λ and p(F) = σ, in which Lk(F, G) and Lk(F′, G′), for faces G ⊋ F of C_λ and
G′ ⊋ F′ of C_μ, are glued by the linear part of the canonical isometry h : G → G′ of 2.1 whenever
it exists and h(F) = F′ (LR24, §2.1.3, pp. 13–14).
*Needs:* 2.1, 1.2, 1.1, 3.1; Mathlib `Submodule.orthogonal`, `PointedCone`; Tau Ceti
`PreAbstractSimplicialComplex.link`.

API, proved here:

- T contains the span of F, so T ∩ N is the orthogonal projection of T to N, a pointed polyhedral
  cone, and Lk(F, C) is a convex M_1-cell (1.2) of dimension dim C − dim F − 1 in the unit sphere
  of (N, ⟨·, ·⟩_N), spanned by the normalised projections to N of the vertices of C outside F;
  it does not depend on the chosen point of F, and its faces are the links Lk(F, G) for the faces
  G ⊋ F of C. Lk(C, C) is empty, which is why only proper faces index the
  cells of Lk(σ, K): the link of an isolated vertex is the empty complex.
- Lk(σ, K) satisfies (a) and (b) of 2.1: its gluing is generated by face isometries, and a canonical
  isometry fixing F is the identity by (a) for K. Isometric pairs (F, C) have isometric links.
- *Simplicial case.* For a strict complex of simplices K and a simplex σ, Lk(σ, K) is a complex of
  simplices whose vertex scheme is the combinatorial link of the vertex set of σ in the vertex
  scheme of K (Tau Ceti `PreAbstractSimplicialComplex.link`), the vertex Lk(F, G) of a simplex G
  with one vertex v more than F corresponding to v.

**Checks.**

- At a vertex of interior angle α of a convex polygon, the link is an arc of length α.
- In the square tiling of ℝ², the link of a vertex is a circle made of four arcs of length π/2, and
  the link of an edge is two points, one for each square, joined by no string.
- For the arc of length π/4 of the unit circle from e₁ to (e₁ + e₂)/√2, the link of the vertex e₁
  is one point, the direction e₂, although the cone over the arc meets the normal line ℝe₂ only
  in 0: this is why T contains the negatives of the points of F.
- In M_(−1)¹, for the segment C from (1, 0) to (cosh 1, sinh 1) and F = {(1, 0)}, N = ℝ(0, 1),
  T ∩ N = ℝ≥0(0, 1) and [(0, 1), (0, 1)] = −1, so the link is the one point (0, 1), of dimension
  1 − 0 − 1 = 0; unit vectors taken for the Lorentz form itself would make it empty. In M_(−1)², at
  the vertex (1, 0, 0) of the triangle with further vertices (cosh 1, sinh 1, 0) and
  (cosh 1, sinh 1·cos θ, sinh 1·sin θ), 0 < θ < π, the link is an arc of length θ, the angle of the
  triangle there.
- At a vertex of `[0,1]³` the link is the spherical octant triangle, with pairwise distances π/2
  between its vertices; the link of an edge of the cube is an arc of length π/2.
- The link of an edge of a triangle in ℝ² is a single point.

### 5.2 Vertex links of cube complexes

Let x be a vertex of a cube complex K. A *corner* at x is a pair (λ, c) of a cube C_λ of dimension
k ≥ 1 and a vertex c of C_λ with p(c) = x. The *vertex link* Link(x) is the complex of simplices
with one all-right spherical (k − 1)-simplex for each corner (λ, c) at x, spanned by the k unit
vectors at c along the edges of C_λ at c; for a face G of C_λ through c, of dimension at least 1,
the face of this simplex spanned by the edges of G at c is the *corner simplex of G at c*. For
such faces G of C_λ through c and G′ of C_μ through c′, the corner simplices of G at c and of G′ at
c′ are identified through the linear part of the canonical isometry h : G → G′ of 2.1 whenever it
exists and h(c) = c′, as the links of 5.1 are glued; G and G′ need not be model cubes.
Its vertices are the germs at x, and every edge has length π/2. A corner simplex is a
`CubeComplex.Corner`: a cube, a vertex of it and the free directions of a face G through the
vertex, with G as `CubeComplex.Corner.face` and the edges of G at the vertex as
`CubeComplex.Corner.germ`; two corner simplices are identified exactly when
`CubeComplex.CornerRel` holds, and `CubeComplex.SpansGerms` says that a corner simplex has, up to
this identification, a given set of germs. K is *simple* if every vertex link
is simplicial (3.1) (Mun25, §2.2, pp. 7–8; HW08, Definition 2.1, p. 4). *Needs:* 5.1, 4.1, 3.1,
2.1; Tau Ceti `TauCeti.PolygonalComplex.vertexLink`.

API, proved here:

- Link(x) is isometric to Lk(x, K) of 5.1, cell by cell: the link of a corner of `[0,1]^k` is the
  all-right simplex of the unit vectors in the positive orthant spanned by the edge directions.
- The vertices of Link(x) are the darts of the 1-skeleton graph (4.1) that start at x.
- For a 2-dimensional cube complex, Link(x) has the vertices and edges of the Tau Ceti vertex link
  of the associated polygonal complex (`TauCeti.PolygonalComplex.vertexLink`, whose vertices are the
  germs at x and whose edges are the corners at x).
- For a 1-dimensional cube complex, Link(x) is the discrete set of germs at x.

**Checks.**

- In the square tiling, Link(x) is a 4-cycle of total length 2π; at a corner of `[0,1]²` it is one
  edge of length π/2.
- The one-square torus has as link of its vertex a 4-cycle, on the germs a, b, ā, b̄, of total
  length 2π; it is simple.
- The rose with n petals has a link of 2n points.
- `∂[0,1]³` has as vertex links three vertices with three edges, an empty triangle.
- Two squares glued along two consecutive edges have, at the common corner, a link with two
  vertices joined by two edges, a bigon of length π: the complex is not simple.
- Two squares glued along one edge, indexed by the two squares alone: at an end of the common edge,
  Link(x) is a path of two edges of length π/2 meeting at the germ of the common edge, as Lk(x, K)
  of 5.1 is. Gluing corner simplices only through canonical isometries between whole model cubes
  would identify nothing, there being none between the two squares, and would leave two disjoint
  edges.

### Examples

Polygon corners, the square tiling, the cube and its boundary, a hyperbolic segment and a
hyperbolic triangle, the one-square torus, roses, two squares glued along two consecutive edges.

### Dependencies

5.1 uses 2.1, 1.2, 1.1 and 3.1, Mathlib's orthogonal complements and cones, and Tau Ceti's
combinatorial links. 5.2 uses 5.1, 4.1, 3.1, 2.1 and Tau Ceti's vertex links of polygonal
complexes.

## Layer 6: Combinatorial maps and immersions

### 6.1 Immersions and coverings of graphs

A morphism f : Γ → Δ of Serre graphs (Tau Ceti `TauCeti.SerreGraph.Hom`) is an *immersion* if, for
every vertex v, its map from the darts starting at v to the darts starting at f(v) is injective,
and a *covering* if that map is bijective for every v (Lin25, §2, p. 5, maps that are locally
injective; LW24, Definition 2.3, p. 7). *Needs:* Tau Ceti `TauCeti.SerreGraph`,
`TauCeti.SerreGraph.Hom`, `TauCeti.SerreGraph.Iso`, `TauCeti.SerreGraph.rose`,
`TauCeti.SerreGraph.segment`, `TauCeti.StallingsGraph`, `TauCeti.StallingsGraph.IsFolded`,
`TauCeti.StallingsGraph.toRose`, `TauCeti.SerreGraph.toQuiver`,
`TauCeti.SerreGraph.Hom.toPrefunctor`; Mathlib `Prefunctor.IsCovering`.

API, proved here:

- Composites of immersions are immersions, composites of coverings are coverings, and isomorphisms
  (`TauCeti.SerreGraph.Iso`) are coverings.
- *Coverings of quivers.* A morphism f is a covering exactly when its prefunctor
  (`TauCeti.SerreGraph.Hom.toPrefunctor`), on the quivers whose arrows are the darts
  (`TauCeti.SerreGraph.toQuiver`), is a covering of quivers in Mathlib's sense
  (`Prefunctor.IsCovering`, bijective on stars and on costars): its map on stars is the map of
  darts starting at a vertex, and reversal carries the stars bijectively onto the costars,
  compatibly with f.
- A Stallings graph is folded (`TauCeti.StallingsGraph.IsFolded`) exactly when the graph morphism
  of its label map to the rose (`TauCeti.StallingsGraph.toRose`) is an immersion.
- LW24's oriented graphs, whose morphisms preserve orientations, give Serre graphs with the edges
  with a sign as darts, and their immersions are the immersions above.

**Checks.**

- The cycle of two edges, both labelled a in the direction of the cycle, is folded, and its label
  map is a covering of degree 2 of the rose with one petal: each vertex has the two darts labelled
  a and a⁻¹.
- Two edges at one vertex with the same label leaving it form a graph that is not folded, and its
  label map is not an immersion.
- The segment (`TauCeti.SerreGraph.segment`) mapped onto the rose with one petal is an immersion and
  not a covering: its ends have one dart each.

### 6.2 Combinatorial maps of polygonal complexes

Let X and Y be Tau Ceti `TauCeti.PolygonalComplex`es. A *combinatorial map* f : X → Y is a morphism
of 1-skeleta (`TauCeti.SerreGraph.Hom`) together with, for each face φ of X, a face f(φ) of Y, a
degree d_φ ≥ 1, a starting side and a direction, such that φ has d_φ times as many sides as f(φ)
and its i-th side maps to the side of f(φ) i steps after the starting side, in the chosen
direction, reversed when the direction is backwards. Such a map induces maps of corners and of
vertex links (`TauCeti.PolygonalComplex.vertexLink`). Then f is:

- a *branched map* if, for every edge e of X, the map from the sides of faces of X along e to the
  sides of faces of Y along f(e) is injective (LW24, Definitions 2.10 and 2.12, pp. 9–10);
- a *branched immersion* if, for every vertex v, the induced map of vertex links is injective on
  germs and on corners (LW24, Definitions 2.8 and 2.12, pp. 9–10);
- a *strong immersion* if it is a branched immersion with every d_φ = 1 (LW24, Definition 2.13,
  p. 10, where it is called an immersion);
- a *weak immersion* if its map of 1-skeleta is an immersion (6.1) and every d_φ = 1 (Lin25,
  Definition 2.5, p. 7, where it is called an immersion).

When X has finitely many faces, the degree of f is the natural number Σ_φ d_φ (LW24, Definition
2.13); with infinitely many faces it is not defined. A *combinatorial 2-complex* is a polygonal
complex whose face boundary paths (`TauCeti.PolygonalComplex.facePath`) are cyclically
reduced (`TauCeti.SerreGraph.Path.IsCyclicallyReduced`) (Lin25, Definition 2.4, p. 7; LW24,
Definition 2.6, p. 8; JZL25, §2.4, p. 9). *Needs:* 6.1; Tau Ceti `TauCeti.SerreGraph.Hom`,
`TauCeti.PolygonalComplex`, `TauCeti.PolygonalComplex.Corner`, `TauCeti.PolygonalComplex.cornerEnds`,
`TauCeti.PolygonalComplex.vertexLink`, `TauCeti.PolygonalComplex.facePath`,
`TauCeti.SerreGraph.Path.IsCyclicallyReduced`.

API, proved here:

- A branched immersion is a branched map: two sides of faces along e with one image have previous
  sides with one image, since faces map to faces by coverings of their boundary cycles, so their
  corners have one image.
- A strong immersion is a weak immersion.
- Composites of combinatorial maps are combinatorial maps, with degrees multiplying face by face;
  composites of branched maps, branched immersions, strong immersions and weak immersions are maps
  of the same kind. Inclusions of subcomplexes and isomorphisms are strong immersions.
- With no faces, a combinatorial map is a graph morphism, every one is a branched map, and branched
  immersions, strong immersions and weak immersions are the immersions of 6.1.

Cited, not proved here: a strong immersion is exactly a combinatorial map whose realisation is
locally injective (LW24, Remark 2.14, p. 10).

**Checks.**

- Two faces with the same boundary, mapped onto one face by the identity of the 1-skeleton, give a
  weak immersion that is not a branched map, hence not a strong immersion: two sides along each
  edge map to one.
- The cycle of two edges with one face of length 2, mapped onto the one-loop complex with one face
  of length 1, is a branched immersion of degree 2 and an immersion of neither kind.
- Two copies of the one-loop complex with one face of length 1, wedged at their vertex and mapped
  onto one copy, give a branched map that is not a branched immersion: four germs map onto two.

### 6.3 Combinatorial maps of cube complexes

A *combinatorial map* f : X → Y of cube complexes is a map of spaces such that for every cube C_λ
of X there are a cube C_μ of Y, a face G of C_μ of the dimension of C_λ and an isometry
g : C_λ → G with f ∘ p_X = p_Y ∘ g on C_λ (`CubeComplex.IsCombinatorialMap`); G need not be a model
cube of Y, so that the notion depends only on the cells of Y and not on how Y is indexed. It
induces a map of vertex links Link(x) → Link(f x), the corner simplex of (λ, c) going onto the
corner simplex of G at g(c) (5.2), independent of the choices of μ, G and g up to the canonical
isometries of Y. f is an *immersion* if
every induced map of vertex links is injective, a *covering* if every one is an isomorphism, and,
for simple X and Y, a *local isometry* if it is an immersion and the image of every vertex link is a
full subcomplex (3.4). An *automorphism* is a combinatorial map with a combinatorial inverse (HW08,
Definitions 2.1 and 2.9 and Remark 2.10, pp. 4–7; LR24, §2.1.2, p. 13). *Needs:* 5.2, 4.1, 3.4,
3.3, 2.1; Mathlib `IsCoveringMap`; Tau Ceti
`IsCoveringMap.existsUnique_continuousMap_lifts_of_convex`, `TauCeti.cwComplexPreimage`.

API, proved here:

- Combinatorial maps are continuous for the weak topologies, and the induced maps of vertex links
  are well defined: two choices g : C_λ → G and g′ : C_λ → G′ give an isometry g′ ∘ g⁻¹ : G → G′
  with p_Y ∘ g′ ∘ g⁻¹ = p_Y on G, which is the canonical isometry of 2.1 by its uniqueness.
- Composites of combinatorial maps, immersions, coverings and local isometries are maps of the same
  kind; a full subcomplex of a full subcomplex is full. Coverings between simple cube complexes are
  local isometries.
- The automorphisms of a cube complex form a group under composition.
- *Covering spaces.* Let X be a cube complex and q : Y → X a covering map (Mathlib
  `IsCoveringMap`). For each cube C_λ and each point y of Y over p(c), c ∈ C_λ, there is exactly
  one continuous lift ℓ : C_λ → Y of p with ℓ(c) = y, a cube being convex (Tau Ceti
  `IsCoveringMap.existsUnique_continuousMap_lifts_of_convex`). Y is then a cube complex, with one
  cube C_λ for each pair (λ, ℓ) of a cube of X and such a lift, two points being equivalent when
  their lifts agree: (a) holds because q ∘ ℓ = p, and (b) because, for the canonical isometry h of
  X between two faces, ℓ′ ∘ h and ℓ lift the same map on a connected face and agree at one point;
  the weak topology is the topology of Y because q is a local homeomorphism, as for the lifted CW
  structure (Tau Ceti `TauCeti.cwComplexPreimage`). For this structure q is a covering in the sense
  above, the corners at y corresponding to the corners at q(y), and every homeomorphism g of Y with
  q ∘ g = q is an automorphism, permuting the lifts.

**Checks.**

- The quotient map from the square tiling onto the one-square torus is a covering, hence a local
  isometry: the links are 4-cycles mapped isomorphically.
- The inclusion of the boundary 4-cycle of a square into the square, the square indexed by itself
  alone, is a combinatorial map, each edge going isometrically onto an edge of the square, a face
  that is no model cube; it is an immersion and not a local isometry: at a corner the two germs of
  the boundary span an edge of the link of the square and none in the link of the 4-cycle, so the
  image is not full.
- The automorphism group of a single square is the dihedral group of order 8.

### Examples

Labelled graphs and roses, foldings, polygonal complexes with one or two faces and their maps, the
square tiling over the one-square torus, the boundary of a square in the square.

### Dependencies

6.1 uses Tau Ceti's Serre graphs, their morphisms, quivers, prefunctors, isomorphisms, roses and
segments, its Stallings graphs, and Mathlib's coverings of quivers. 6.2 uses 6.1 and Tau Ceti's
morphisms of Serre graphs, polygonal complexes, corners, vertex links, face paths and cyclically
reduced paths. 6.3 uses 5.2, 4.1, 3.4, 3.3 and 2.1, Mathlib's covering maps, and Tau Ceti's lifting
through covering maps and lifted CW structures.

## Layer 7: Cubical nonpositive curvature

### 7.1 Nonpositively curved cube complexes

A cube complex is *nonpositively curved* if every vertex link (5.2) is simplicial (3.1) and flag
(3.4). No local finiteness, finite dimension or simple connectivity is assumed (HW08, Definition
2.1, p. 4; Mun25, §2.2, p. 8; Cha07, §2.4, pp. 7–8). Read through corner simplices
(`CubeComplex.IsNonpositivelyCurved`): the germs of a corner in two distinct directions are
distinct, two corner simplices with the same germs are identified, and a finite nonempty set of
germs any two of which are germs of one corner simplex is the set of germs of one. *Needs:* 5.2,
3.4, 3.1, 4.1, 6.3; Tau Ceti `AbstractSimplicialComplex.join`.

API, proved here:

- A nonpositively curved cube complex is simple.
- *Products.* For simple X and Y, the vertex scheme of the link of (x, y) in X × Y is the join of
  the vertex schemes of Link(x) and Link(y) (Tau Ceti `AbstractSimplicialComplex.join`): a corner of
  a product cube is a pair of corners. So products of nonpositively curved cube complexes are
  nonpositively curved.
- *Local isometries.* If f : X → Y is a local isometry (6.3) and Y is nonpositively curved, so is
  X: each Link(x) is isomorphic to a full subcomplex of a flag complex.

Cited, not proved here: this is Gromov's link condition, under which the ℓ² metric is locally CAT(0)
(Bridson–Haefliger, Theorem II.5.20, in finite dimension; LR24, Lemma 2.2, p. 14, for cubical
complexes). Leary proves it for cube complexes of any dimension: a cube complex is locally CAT(0)
exactly when its vertex links are flag simplicial complexes (Lea13, Theorem C.9, p. 33). His proof
subdivides twice to a cubical complex (Lea13, Proposition C.6, p. 31) and applies the simply
connected case for cubical complexes (Lea13, Theorem B.8, p. 28) to its universal cover; the second
cubical subdivision of a locally CAT(0) cube complex is cubical (Lea13, Corollary C.11, p. 33).

**Checks.**

- Every 1-dimensional cube complex is nonpositively curved: its links are discrete.
- The one-square torus and the square tiling are nonpositively curved: their links are 4-cycles.
- `∂[0,1]³` is not: its vertex links are empty triangles.
- The two squares glued along two consecutive edges are not, although their links contain no empty
  triangle: the bigon at the common corner is not simplicial.
- The product of two graphs is nonpositively curved: the vertex links are complete bipartite graphs,
  which contain no triangle.

### 7.2 CAT(0) cube complexes

A *CAT(0) cube complex* is a nonpositively curved cube complex that is simply connected for the
weak topology (Mathlib `SimplyConnectedSpace`, which includes connectedness), of any dimension and
possibly not locally finite (HW08, Definition 2.1, p. 4; Mun25, §2.2, p. 8);
`CubeComplex.IsCAT0` is this definition.
*Needs:* 7.1, 6.3, 4.1, 3.3; Mathlib `SimplyConnectedSpace`, `LocallyContractibleSpace`,
`DeltaGeneratedSpace`; Tau Ceti `TauCeti.simplyConnectedSpace_prod_iff`,
`AddCircle.fundamentalGroupMulEquiv`, `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`,
`TauCeti.instDeltaGeneratedSpaceOfCWComplexUniv`,
`TauCeti.SemilocallySimplyConnectedSpace.of_locallyContractibleSpace`, `TauCeti.UniversalCover`,
`TauCeti.UniversalCover.isCoveringMap`, `TauCeti.UniversalCover.simplyConnectedSpace`.

API, proved here:

- If X and Y are CAT(0) cube complexes, so is X × Y. It is nonpositively curved (7.1). Its space is
  simply connected: the bijection onto the product of the two spaces is continuous (4.1), and a
  path or a homotopy of paths in the product has compact image, whose projections meet finitely
  many open cells (`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`), so that it lies in
  the product of two finite subcomplexes, on which the bijection is a homeomorphism (4.1). Paths and
  their homotopies therefore correspond, and the product of the two spaces is simply connected
  (`TauCeti.simplyConnectedSpace_prod_iff`; Hat02, Appendix, Theorem A.6, p. 524, for CW
  complexes). Neither factor need be finite or locally finite: the product of two trees is
  CAT(0).
- *Universal covers.* A cube complex is locally path connected, being a Hausdorff CW complex (3.3;
  `TauCeti.instDeltaGeneratedSpaceOfCWComplexUniv` and Mathlib `DeltaGeneratedSpace`), and
  semilocally simply connected, being locally contractible as every CW complex is (Hat02,
  Appendix, Proposition A.4, p. 522;
  `TauCeti.SemilocallySimplyConnectedSpace.of_locallyContractibleSpace`). So for a connected
  nonpositively curved cube complex X and a point x, the universal cover `TauCeti.UniversalCover x`,
  a covering space of X (`TauCeti.UniversalCover.isCoveringMap`) that is simply connected
  (`TauCeti.UniversalCover.simplyConnectedSpace`), is, with the cubes of 6.3, a CAT(0) cube
  complex: its vertex links are isomorphic to those of X. The fundamental group π₁(X, x) acts on it
  by deck transformations, which are automorphisms (6.3), and the action on points is free.

Cited, not proved here: the ℓ² metric of a CAT(0) cube complex is CAT(0) in the sense of
CATZeroSpaces (Lea13, Theorem C.9, p. 33, whose proof shows that the universal cover of a cube
complex with flag simplicial vertex links is CAT(0), through Theorem B.8, p. 28; Bridson–Haefliger,
Theorem II.5.20 with the Cartan–Hadamard theorem, in finite dimension), and complete exactly when
there is no infinite ascending chain of cubes (Lea13, Theorem A.6, p. 24, which applies because a
cube complex that is CAT(0) as a metric space is a connected cubical complex, Theorem C.4, p. 31).

**Checks.**

- The cube `[0,1]^n` is a CAT(0) cube complex: it is convex, hence simply connected, and its vertex
  links are single all-right simplices.
- The infinite fan with unit edges, an infinite-valence star, is a CAT(0) cube complex: it is
  contractible to its centre, the contraction being continuous on the product with `[0,1]` because
  `[0,1]` is locally compact.
- The one-edge loop is homeomorphic to `AddCircle 1`, whose fundamental group is ℤ (Tau Ceti
  `AddCircle.fundamentalGroupMulEquiv`): it is nonpositively curved and not CAT(0). The one-square
  torus, the product of the one-edge loop with itself, is another such complex: its space is the
  product of two such circles (4.1), which is not simply connected
  (`TauCeti.simplyConnectedSpace_prod_iff`).

### 7.3 Metrics on a cube complex

For a cube complex X, d₂ is the string pseudometric of 2.2, built from the Euclidean distance on
each cube, and d₁ is the same construction with the ℓ¹ distance on each cube, which cube isometries
preserve: with strings `CubeComplex.IsString` and the string pseudometric of a distance on cubes
`CubeComplex.stringDist`, they are `CubeComplex.ell2Dist` and `CubeComplex.ell1Dist`. The
*combinatorial distance* between two vertices is the least number of edges of an edge
path joining them, ∞ when there is none: the distance `TauCeti.SerreGraph.dist` of the 1-skeleton
graph (4.1) between joined vertices (Mun25, §2.2, pp. 8–9, for the ℓ² metric and the graph metric;
Cha07, §2.4, p. 7). It is also the extended distance (Mathlib `SimpleGraph.edist`) of
`CubeComplex.oneSkeleton`, the simple graph on the points of X in which two distinct vertices are
adjacent when they are the ends of an edge; loops and multiple edges change no distance.
*Needs:* 2.2, 4.1, 4.2; Mathlib `PiLp`, `PseudoEMetricSpace`, `SimpleGraph.fromRel`,
`SimpleGraph.edist`, `ENat.toENNReal`; Tau Ceti `TauCeti.SerreGraph.dist`.

API, proved here:

- d₁ is an extended pseudometric for which X is a length space, as in 2.2.
- d₂ ≤ d₁ ≤ √n·d₂ when X has dimension at most n, for n ≥ 1 (`CubeComplex.ell2Dist_le_ell1Dist`,
  which needs no bound, and `CubeComplex.ell1Dist_le_sqrt_mul_ell2Dist`): on a k-cube with k ≤ n,
  ‖v‖₂ ≤ ‖v‖₁ ≤ √k·‖v‖₂, and the inequalities pass to strings. For n = 0 the bound fails: in the
  complex of two 0-cubes the two points are at d₁- and d₂-distance ∞, while √0·∞ = 0 in `ℝ≥0∞`; a
  0-dimensional complex has dimension at most 1, so n ≥ 1 loses nothing.
- *Vertices.* On vertices, d₁ is the combinatorial distance
  (`CubeComplex.ell1Dist_eq_edist_oneSkeleton`). An edge path of length m is a string
  of d₁-length m. Conversely, for a vertex x, the function sending a point z of a cube to the
  minimum over the vertices v of that cube of the combinatorial distance from x to v plus the
  ℓ¹ distance from z to v is well defined on X (projecting a vertex of a cube onto a face containing
  z does not increase the minimand), 1-Lipschitz for d₁, 0 at x and equal to the combinatorial
  distance at every vertex.

**Checks.**

- In the square tiling, (0, 0) and (1, 1) are at distance √2 for d₂ and 2 for d₁ and the
  combinatorial distance.
- `[0,1]^n` has d₁-diameter n and d₂-diameter √n.
- In the grid complex I(m, k) of 4.2, two vertices x and y are at combinatorial distance
  3^k·Σ|xᵢ − yᵢ| (Zho20, Appendix A, p. 37).
- The chain `[0,1]⁰ ⊂ [0,1]¹ ⊂ [0,1]² ⊂ ⋯` of cubes, each a face of the next, has opposite corners of
  `[0,1]^n` at d₁-distance n and d₂-distance √n, so no constant C gives d₁ ≤ C·d₂ in infinite
  dimension.

### 7.4 Cubical actions and property FW

A *cubical action* of a group G on a cube complex X is a homomorphism from G to the group of
automorphisms of X (6.3); a fixed point is a point of the space X fixed by every element of G. G
has *property FW_n* if every cubical action of G on an n-dimensional CAT(0) cube complex has a fixed
point, *property FW_∞* if it has FW_n for every n, and *property FW* if every cubical action on a
CAT(0) cube complex has a fixed point (Mun25, Definition 1.1, p. 2). The cube complexes are those
indexed by types of the universe of G (Conventions). `HasPropertyFW G n` is property FW_n, a
cubical action being a homomorphism to `Equiv.Perm` of the space whose values are combinatorial
maps, hence automorphisms. *Needs:* 7.2, 6.3, 4.1, 3.3; Mathlib `MonoidHom`, `Equiv.Perm`;
Tau Ceti `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`.

API, proved here:

- *Dimension.* G has FW_n exactly when every cubical action on a CAT(0) cube complex of dimension at
  most n has a fixed point: replace X of dimension m ≤ n by X × `[0,1]^(n−m)`, a CAT(0) cube complex
  of dimension n (7.2) on which G acts trivially on the second factor; a fixed point projects to a
  fixed point of X.
- Hence FW_(n+1) implies FW_n (`HasPropertyFW.of_succ`), and FW implies FW_∞.
- Every group has FW_0: a 0-dimensional CAT(0) cube complex is connected, hence a point.
- *Universes.* If G has FW_n, every cubical action of G on an n-dimensional CAT(0) cube complex X
  indexed by a type of any universe has a fixed point, and likewise for FW_∞ and FW: the
  restriction to the universe of G loses nothing. Choose a vertex v and build a G-invariant
  subcomplex Y as an increasing union: start with edge paths from v to its G-translates, and at
  each later step add a finite subcomplex containing a nullhomotopy in X of each edge loop already
  present (a compact set meets finitely many open cells,
  `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`) and every cube of X at a vertex
  already present whose edges there are present, together with all their G-translates. The union
  Y is connected and simply connected (3.3 compresses loops to edge loops, each of which appears
  at some step), and its vertex links are full subcomplexes of those of X, hence simplicial and
  flag, so Y is a CAT(0) cube complex of dimension at most n. It has at most max(|G|, ℵ₀) cubes,
  so it is isomorphic to a cube complex indexed by a type of the universe of G, to which the item
  on dimension above applies, and a fixed point in Y is a fixed point in X.

Cited, not proved here: property FW_1 is Serre's property FA (Mun25, p. 2), and finite groups have
FW (Lea13, Theorem B.11, p. 29, for CAT(0) cubical complexes, with the remark of 7.2, from Lea13,
Theorems C.9 and C.4, pp. 33 and 31, that CAT(0) cube complexes are CAT(0) as metric spaces and
cubical).

**Checks.**

- ℤ acting on the line with vertex set ℤ by translations has no fixed point, and the line is a
  1-dimensional CAT(0) cube complex, homeomorphic to ℝ: ℤ fails FW_1, hence FW_n for every n ≥ 1.
- The trivial group has FW_n for every n.
- ℤ/2 acting on `[0,1]` by x ↦ 1 − x fixes the midpoint and no vertex: fixed points are points of
  the space, not vertices.

### Examples

Graphs, the square tiling, the cube, the boundary of the cube, two squares glued along two edges,
products of graphs, the infinite fan, the one-edge loop, the line with ℤ acting by translations,
the flip of an edge.

### Dependencies

7.1 uses 5.2, 3.4, 3.1, 4.1 and 6.3 and Tau Ceti's joins. 7.2 uses 7.1, 6.3, 4.1 and 3.3,
Mathlib's simple connectivity, local contractibility and delta-generated spaces, and Tau Ceti's
simple connectivity of products, fundamental group of the circle, compact sets in CW complexes,
local path-connectedness and semilocal simple connectivity of CW complexes, and universal covers.
7.3 uses 2.2, 4.1 and 4.2, Mathlib's distance in simple graphs, and Tau Ceti's graph distance. 7.4
uses 7.2, 6.3, 4.1 and 3.3, and Tau Ceti's compact sets in CW complexes.

## Layer 8: Hyperplanes

### 8.1 Hyperplanes, walls and carriers

A *midcube* of `[0,1]^k`, k ≥ 1, is the set where one coordinate equals 1/2; it is a cube of
dimension k − 1. Let X be a cube complex. The *midcube complex* Υ(X) is the cube complex with one
cube for each midcube of each C_λ, in which the midcube of a face G for a coordinate i free on G is
a face of the midcube of C_λ for i, and two such faces are glued by the canonical isometries
G → G′ of 2.1. An *immersed hyperplane* H is a connected component of Υ(X), with its map to X; its
*dual edges* are the edges whose midpoints it contains. Two oriented edges are *elementarily
parallel* if they are opposite edges of a square with the same orientation; the classes of the
equivalence relation they generate are the *oriented walls*, and forgetting orientations gives the
*walls*. The *carrier* N(H) is the union of the cubes of X having a midcube in H (HW08, Definitions
2.2–2.3, p. 5, and Definition 3.1, p. 9; Mun25, §2.2, p. 8, where cubes are `[−1,1]^k` and midcubes
are the sets where one coordinate is 0). This carrier is the image of Munro's carrier, the
immersion H × `[−1,1]` → X extending the inclusions of midcubes, which is an embedding when X is
CAT(0) (Mun25, Theorem 2.1, p. 8) but not in general, and the closure of Haglund–Wise's N(H), the
open cubical neighbourhood made of the open cubes meeting H. *Needs:* 4.1, 2.1; Mathlib
`connectedComponent`.

API, proved here:

- Υ(X) is a cube complex (2.1, generated relations), of dimension dim X − 1 when dim X ≥ 1. Every
  midcube lies in exactly one hyperplane.
- The 0-cubes of H are the midpoints of its dual edges, and its 1-cubes are midsegments of squares,
  joining midpoints of opposite edges. So the dual edges of H form one wall, and H ↦ its wall is a
  bijection from hyperplanes to walls.
- The reverses of the edges of an oriented wall W form an oriented wall, and the oriented edges of
  the wall of W are W together with it: one oriented wall when some oriented edge of W is parallel
  to its reverse, two otherwise.

**Checks.**

- In the square tiling, the hyperplanes are the lines x = m + 1/2 and y = n + 1/2, and their
  carriers are the strips `[m, m+1] × ℝ` and `ℝ × [n, n+1]`.
- In one square, opposite edges are dual to one hyperplane and adjacent edges to two.
- The one-square torus has two hyperplanes, dual to the two loops a and b; each is a circle made of
  one vertex and one edge, and they cross once, at the centre of the square. The carrier of each
  is the whole torus, while Munro's carrier immersion from the annulus H × `[−1,1]` sends both
  boundary circles onto the other loop, so it is not an embedding.
- `[0,1]³` has three hyperplanes, its three midsquares.

### 8.2 Pathologies of hyperplanes

Let X be a cube complex and H, H₁, H₂ hyperplanes (HW08, Definition 3.1, pp. 9–10).

- H *self-intersects* if two of its dual edges are consecutive in a square, that is, if it contains
  two midcubes of one cube; otherwise H is *embedded*.
- H is *two-sided* if its oriented walls do not contain both orientations of one edge, that is, if
  its wall is the union of two distinct oriented walls; otherwise it is *one-sided*. HW08 defines
  two-sidedness by an extension of H → X to a combinatorial map H × `[−1,1]` → X and states the
  wall form as equivalent (pp. 9–10).
- H₁ and H₂ *osculate* at (v; e₁, e₂), for distinct oriented edges e₁, e₂ starting at v that do not
  span a corner of a square at v, if eᵢ is dual to Hᵢ. When H₁ = H₂ = H, H *self-osculates* there.
- A self-osculation of H at (v; e₁, e₂) is *direct* if e₁ and e₂ lie in one oriented wall, and
  *indirect* if e₁ and the reverse of e₂ do. HW08 defines both for two-sided H, through a transverse
  orientation, and states the oriented-wall form as equivalent; this roadmap uses the oriented-wall
  form for every hyperplane (Conventions).
- H₁ ≠ H₂ *inter-osculate* if they cross, containing two midcubes of one cube, and osculate.

*Needs:* 8.1, 5.2.

API, proved here:

- Osculation at (v; e₁, e₂) is a statement about Link(v): e₁ and e₂ are distinct vertices of
  Link(v) not joined by an edge.
- A self-osculation of a two-sided hyperplane is direct or indirect and not both; every
  self-osculation of a one-sided hyperplane is direct and indirect.

**Checks.**

- *One-square torus.* Both hyperplanes are embedded and two-sided, the oriented wall of a being
  {a}. The hyperplane of a self-osculates at (v; a, ā), since a and ā are not adjacent in the
  link 4-cycle a, b, ā, b̄, and the self-osculation is indirect; likewise for b. There is no
  inter-osculation: every germ of a is adjacent to every germ of b.
- *Klein-bottle square,* the square with boundary word a b a b⁻¹: one vertex, link the 4-cycle
  a, b, ā, b̄, so it is nonpositively curved. The bottom and top edges give a ∥ ā, so the hyperplane
  of a is one-sided, and it directly self-osculates at (v; a, ā). The left and right edges give
  b ∥ b, so the hyperplane of b is two-sided and self-osculates only indirectly, at (v; b, b̄).
- *One-square Möbius band,* `[0,1]²` with (0, y) glued to (1, 1 − y): two vertices u and w, the
  bottom edge b from u to w, the top edge t from w to u, and the side s. Its links are the paths
  b, s, t̄ at u and b̄, s̄, t at w, so it is nonpositively curved. The core hyperplane, dual to s, is
  one-sided (s ∥ s̄) and does not self-osculate, s having one germ at each vertex. The hyperplane
  dual to b and t is two-sided, with oriented walls {b, t} and {b̄, t̄}, and self-osculates only
  indirectly, at (u; b, t̄) and (w; b̄, t). The two hyperplanes cross and do not osculate.
- In `∂[0,1]³` any two germs at a vertex span a corner, so no hyperplane osculates; its three
  hyperplanes are embedded two-sided 4-cycles.

### Examples

The square tiling, one square, the cube, the one-square torus, the Klein-bottle square, the
one-square Möbius band, the boundary of the cube.

### Dependencies

8.1 uses 4.1, 2.1 and Mathlib's connected components. 8.2 uses 8.1 and 5.2.

## Layer 9: Right-angled Artin groups and specialness

### 9.1 Right-angled Artin groups

For a simple graph Γ on a type V (Mathlib `SimpleGraph`), the right-angled Artin group A_Γ is the
presented group (Mathlib `PresentedGroup`) on V with the relators ⁅s, t⁆ for adjacent s and t. For
a flag complex L, A_L is the right-angled Artin group of its 1-skeleton graph (HW08, Definition
2.12, pp. 7–8, for any graph; Cha07, §2.1, p. 4, for finite graphs; OS24, p. 12, for flag
complexes). *Needs:* 3.4; Mathlib `SimpleGraph`, `PresentedGroup`, `PresentedGroup.toGroup`,
`FreeGroup`, `Subgroup.normalClosure`, `CoxeterMatrix`; Tau Ceti `TauCeti.ArtinGroup`.

API, proved here:

- *Universal property.* Homomorphisms from A_Γ to a group G correspond to maps f : V → G with
  f(s) and f(t) commuting whenever s and t are adjacent (`PresentedGroup.toGroup`).
- *One relator per edge.* For a linear order on V, the relators ⁅s, t⁆ with s < t adjacent have the
  same normal closure (Mathlib `Subgroup.normalClosure`) as all of them, since ⁅t, s⁆ = ⁅s, t⁆⁻¹, so
  they present the same group.
- *Artin–Tits groups.* A_Γ is isomorphic, generator to generator, to Tau Ceti's Artin–Tits group
  `TauCeti.ArtinGroup` of the Coxeter matrix M_Γ (Mathlib `CoxeterMatrix`) with entry 1 on the
  diagonal, 2 for adjacent s and t, and 0, no relation, for distinct non-adjacent s and t: its
  relator for an entry 2 is s t (t s)⁻¹ = ⁅s, t⁆, and its relators for the entries 0 and 1 are
  trivial, so the two sets of relators have the same normal closure.

**Checks.**

- The edgeless graph on n vertices gives the free group `FreeGroup (Fin n)`.
- The complete graph on n vertices gives ℤⁿ, through the universal property in both directions.
- One edge and one isolated vertex give ℤ² ∗ ℤ (Mathlib `Monoid.Coprod`).

### 9.2 Salvetti complexes

The Salvetti complex S_Γ of a simple graph Γ is the cube complex with one cube `[0,1]^σ` for each
finite clique σ of Γ, the empty clique included, in which for every s ∈ σ both faces x_s = 0 and
x_s = 1 of `[0,1]^σ` are glued to `[0,1]^(σ∖{s})` by forgetting x_s. It has one vertex v, and one
loop for each vertex of Γ (Cha07, §2.6, pp. 9–10; HW08, §2.3, p. 8, where it is ART(Γ)).
*Needs:* 9.1, 7.2, 7.1, 5.2, 4.1, 3.4, 3.3; AlgebraicTopology §1.7; Mathlib `PresentedGroup`,
`FundamentalGroup.mul_def`, `Subgroup.normalClosure`; Tau Ceti `TauCeti.TwoCellAttachment`,
`TauCeti.WedgeSum.circleFundamentalGroupMulEquiv`,
`TauCeti.WedgeSum.circleFundamentalGroupMulEquiv_expLoop`, `Circle.expLoop`.

API, proved here:

- Each point of S_Γ is the image of exactly one interior point of one cube, obtained by deleting the
  coordinates equal to 0 or 1; this gives conditions (a) and (b) of 2.1. The dimension of S_Γ is the
  supremum of the sizes of the finite cliques.
- *Link.* Link(v) has the vertices s⁺ and s⁻ for s ∈ V, the two germs of the loop of s, and a set
  of these is a simplex exactly when the underlying vertices of Γ are distinct and form a clique. It
  is simplicial and flag, so S_Γ is nonpositively curved.
- *Fundamental group.* The 2-skeleton of S_Γ is homeomorphic to the two-cell attachment
  `TauCeti.TwoCellAttachment γ` of the wedge of circles indexed by V along the boundary loops of its
  squares: the loop of s is matched with the s-th circle by t ↦ exp(2πit) (`Circle.expLoop`), and
  the square of the edge {s, t}, s < t for a linear order on V chosen as in 9.1, is matched with
  the cell of the attachment, `I × I` with three sides collapsed to the base point, a closed disc
  whose fourth side is attached along the boundary loop γ_(s,t) of the square read counterclockwise
  from `(0,0)`. The class of γ_(s,t) is t⁻¹ s⁻¹ t s
  (`TauCeti.WedgeSum.circleFundamentalGroupMulEquiv_expLoop`, and
  `FundamentalGroup.mul_def` for the order, Conventions), a conjugate of ⁅s, t⁆⁻¹, so these
  classes have the normal closure of the relators of 9.1. The fundamental group of a wedge of
  circles with 2-cells attached along arbitrary loops at the wedge point is the group presented by
  the classes of the loops in the free group (AlgebraicTopology §1.7; Hat02, §1.2, Proposition 1.26
  (a), p. 50, and Corollary 1.28, p. 52). With it and 3.3 this gives π₁(S_Γ, v) ≃* A_Γ (Cha07, §2.6,
  p. 9, where it is called clear by construction). Tau Ceti's
  `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` covers only the loops
  `TauCeti.PresentationComplex.attachingLoop`, unspecified representatives of the relators, so S_Γ,
  glued along given loops, uses AlgebraicTopology §1.7 rather than a homeomorphism with
  `TauCeti.PresentationComplex`.
- *Universal cover.* The universal cover of S_Γ is a CAT(0) cube complex on which A_Γ, through the
  isomorphism above, acts freely by automorphisms: S_Γ is connected and nonpositively curved, so
  7.2 applies (Cha07, §2.6 and Theorem 2.6, p. 10, for finite Γ).

Cited, not proved here: the name Salvetti complex sometimes denotes a cover of S_Γ (Cha07, §2.6,
footnote, p. 9).

**Checks.**

- One edge {s, t}: S_Γ is the one-square torus, with link the 4-cycle s⁺, t⁺, s⁻, t⁻ and
  fundamental group ℤ²; it is nonpositively curved and, not being simply connected, not CAT(0).
  The boundary loop of its square has class t⁻¹ s⁻¹ t s in Mathlib's fundamental group, not the
  boundary word s t s⁻¹ t⁻¹, and both present ℤ².
- n isolated vertices: S_Γ is the rose with n petals, with link 2n points and free fundamental
  group of rank n.
- The complete graph on three vertices: S_Γ is the 3-torus, a cube with opposite faces glued, and
  its link is the boundary of the octahedron, the join of three pairs of points.
- The empty graph gives a point.
- For the statement of AlgebraicTopology §1.7 used above, one cell attached to the circle along the
  loop that goes twice around gives the projective plane: the kernel is 2ℤ ⊂ ℤ, the normal closure
  of the class 2, and the fundamental group ℤ/2.
- For the statement of AlgebraicTopology §1.7, one cell attached to the wedge X of two circles a, b
  along the loop a gives Y with fundamental group ℤ, generated by b. The kernel of π₁(X, x) →
  π₁(Y, x) is the normal closure of a, which contains b a b⁻¹; the subgroup generated by a does
  not, so the kernel is not the subgroup generated by the classes of the loops.
- For the statement of AlgebraicTopology §1.7 with no loops, the attachment Y is X itself
  (`TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty`), and the kernel of π₁(X, x) → π₁(Y, x) is
  trivial, the normal closure of the empty set.
- For the discrete space {x, y} and one constant loop at x, the attachment is a 2-sphere and the
  isolated point y; both fundamental groups at x are trivial, so the statement of AlgebraicTopology
  §1.7 holds for this space, which is not path-connected.

### 9.3 Special cube complexes

A cube complex is *special* if it is nonpositively curved, every hyperplane is embedded and
two-sided, no hyperplane directly self-osculates, and no two hyperplanes inter-osculate (8.2). For a
simple cube complex: *A-special* asks for the four hyperplane conditions; *HW-special* asks for
embedded hyperplanes, no direct self-osculation and no inter-osculation, which is HW08's "special";
*C-special* asks for embedded hyperplanes, a 1-skeleton that is a bipartite graph without loops, no
self-osculation and no inter-osculation (HW08, Definitions 3.1–3.2, pp. 9–10, and Theorem 1.1,
p. 2). By these definitions a cube complex is special exactly when it is nonpositively
curved and A-special, and special complexes are HW-special. *Needs:* 8.2, 7.1, 9.2, 6.3.

API, proved here:

- *The 2-skeleton.* A simple cube complex X has a simple 2-skeleton X², whose vertex links are the
  1-skeleta of those of X, and X is A-special, HW-special or C-special exactly when X² is: dual
  edges, parallelism of oriented edges, self-intersection, crossing and osculation are all read in
  the squares of X, and the 1-skeleton is that of X² (HW08, Remark 3.4, p. 11). Being special is
  not read in X², which need not be nonpositively curved.
- *Salvetti complexes.* For every simple graph Γ, finite or not, S_Γ is special (HW08, Example 3.3,
  pp. 10–11). It is nonpositively curved (9.2). The edges of each cube carry distinct labels, so no
  hyperplane meets a cube in two midcubes and the hyperplanes are embedded. The oriented wall of each
  oriented loop s is that loop alone, so the hyperplanes are two-sided and none directly
  self-osculates. The hyperplanes of s and t cross exactly when s and t are adjacent in Γ, every
  pair of germs s^±, t^± then spanning a corner of their torus square, and osculate exactly when s
  and t are not adjacent, so no two hyperplanes inter-osculate.

Cited, not proved here: for nonpositively curved X, X is special exactly when there is a local
isometry (6.3) from X to S_Γ for some graph Γ (HW08, Theorem 4.2, p. 16, with Remark 2.10, p. 7;
LR24, p. 2, takes this as its definition, for cubical complexes), and Γ can be taken finite when
X is compact (HW08, Theorem 1.1, p. 2).

**Checks.**

- In S_Γ every hyperplane indirectly self-osculates, at (v; s⁺, s⁻): the two germs of the loop s
  span no corner of a square and lie in different oriented walls. So S_Γ, special by the API above,
  is not C-special once Γ has a vertex; a definition of special that forbade every self-osculation
  would reject it. The identity of S_Γ is a local isometry.
- The one-square torus and the roses are special.
- The Klein-bottle square is nonpositively curved and neither special nor HW-special: the
  hyperplane of a directly self-osculates (8.2).
- *A two-sheeted cover of the Klein-bottle square.* Lift a to edges a₀ from v₀ to v₁ and a₁ from
  v₁ to v₀, and b to loops b₀ at v₀ and b₁ at v₁, with two squares of boundary words
  a₀ b₁ a₁ b₀⁻¹ and a₁ b₀ a₀ b₁⁻¹; the map to the Klein-bottle square is a covering (6.3). Its
  oriented walls are {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁} and {b̄₀, b̄₁}, so both hyperplanes are
  two-sided, and the link at v₀ is the 4-cycle a₀, b₀, ā₁, b̄₀, so the hyperplane of a directly
  self-osculates at (v₀; a₀, ā₁) and the cover is not HW-special. Coverings of HW-special cube
  complexes are HW-special (HW08, Corollary 3.8, p. 13), so the Klein-bottle square is not either.
  Read only for two-sided hyperplanes, direct self-osculation would exempt the one-sided
  hyperplane of a and make the Klein-bottle square HW-special, against that corollary: this is
  why the oriented-wall form is used for every hyperplane.
- The one-square Möbius band is HW-special and not special: its core hyperplane is one-sided.
- `∂[0,1]³` is A-special and not special: it is not nonpositively curved.
- The 3-torus, S_Γ for the complete graph on three vertices s, t, u, is special, while its
  2-skeleton is A-special and not special: the vertex link of the 2-skeleton is the complete
  tripartite graph on {s⁺, s⁻}, {t⁺, t⁻}, {u⁺, u⁻}, whose triangle s⁺ t⁺ u⁺ spans no simplex, so it
  is not flag.
- Every graph is special, and a bipartite graph is C-special (HW08, Example 3.3); a rose with at
  least one petal is not C-special, having loops.

### 9.4 Special groups

A group G is *special* if it is isomorphic to the fundamental group of a nonempty connected special
cube complex X at some point (Mathlib `FundamentalGroup`), X being indexed by a type of the
universe of G (Conventions), and *compact special* if moreover X is finite. G is *virtually
special*, respectively *virtually compact special*, if some subgroup of finite index (Mathlib
`Subgroup.FiniteIndex`) is special, respectively compact special. The virtual forms are those of
LR24, p. 2, which defines virtual compact specialness through compact special cubical complexes,
the strict cube complexes of 4.1, and of Lin25, Theorem 7.2, stated in the introduction, p. 2,
which uses virtual specialness; the comparison of LR24's cubical form with the cube-complex form
here passes through cubical subdivision, which this roadmap does not treat. Special and compact
special groups are this roadmap's names for the two cases over which the virtual forms quantify.
*Needs:* 9.3, 9.2, 8.2, 7.1, 6.3, 4.1, 3.3; Mathlib `FundamentalGroup`,
`FundamentalGroup.fundamentalGroupMulEquivOfPath`, `Subgroup.FiniteIndex`; Tau Ceti
`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`.

API, proved here:

- The definitions do not depend on the base point (`FundamentalGroup.fundamentalGroupMulEquivOfPath`)
  and are invariant under isomorphism of groups; compact special implies special, and each notion
  implies its virtual form.
- Right-angled Artin groups are special, and compact special for finite graphs (9.2, 9.3).
- *Universes.* If G is isomorphic to π₁(X, x) for a nonempty connected special cube complex X
  indexed by a type of any universe, G is special, and compact special when X is finite: the
  restriction to the universe of G loses nothing. A finite X is reindexed by a finite type. In
  general, choose a vertex v, so that G is isomorphic to π₁(X, v), and build a connected
  subcomplex Y containing v as an increasing union: start with one edge loop at v in each class of
  π₁(X, v), and at each later step add a finite subcomplex containing a
  nullhomotopy in X of each edge loop already present that is nullhomotopic in X (a compact set
  meets finitely many open cells, `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`) and
  every cube of X at a vertex already present whose edges there are present. Then Y has at most
  max(|G|, ℵ₀) cubes, the inclusion of Y is a local isometry (6.3) and induces an isomorphism of
  fundamental groups at v (3.3 compresses loops to edge loops), and Y is special: it is
  nonpositively curved (7.1), and its hyperplanes lie in hyperplanes of X, so that a
  self-intersection, a one-sided hyperplane, a direct self-osculation or an inter-osculation of Y
  would give one of X (8.2), osculations being kept because the vertex links of Y are full in
  those of X, and two crossing hyperplanes of Y lying in distinct hyperplanes of X because X has
  no self-intersection.

**Checks.**

- ℤⁿ and the free group of rank n are compact special, through the complete and the edgeless graphs
  on n vertices.
- Every finite group is virtually compact special: the trivial subgroup has finite index, and it is
  the fundamental group of a point.
- The Klein bottle group, presented by the boundary word a b a b⁻¹, is virtually compact special:
  a and b² generate a subgroup of index 2 isomorphic to ℤ², by the normal form aᵐbⁿ.

### Examples

Free groups, free abelian groups and their free products; roses, tori and the 3-torus as Salvetti
complexes; the Klein-bottle square and the one-square Möbius band; graphs; finite groups and the
Klein bottle group.

### Dependencies

9.1 uses 3.4, Mathlib's presented groups, normal closures and Coxeter matrices, and Tau Ceti's
Artin–Tits groups. 9.2 uses 9.1, 7.2, 7.1, 5.2, 4.1, 3.4 and 3.3, the fundamental group of a
two-cell attachment from AlgebraicTopology §1.7, Mathlib's presented groups, normal closures and
its order of multiplication in fundamental groups, and Tau Ceti's two-cell attachments and wedges
of circles.
9.3 uses 8.2, 7.1, 9.2 and 6.3. 9.4 uses 9.3, 9.2, 8.2, 7.1, 6.3, 4.1 and 3.3, Mathlib's
fundamental groups and finite-index subgroups, and Tau Ceti's compact sets in CW complexes.

## Downstream consumers

Research roadmaps would use the following; none of them supplies anything to this roadmap.

| Work | Locators | Sections used here |
|---|---|---|
| LR24 | p. 2, §2.1 with §§2.1.1–2.1.4, Lemma 2.2 | 1.1–3.3, 5.1, 6.3, 7.1, 7.2, 9.3, 9.4 |
| Lin25 | §2, Definitions 2.4–2.5, Theorem 7.2 | 6.1, 6.2, 9.4 |
| LW24 | Definitions 2.3, 2.6–2.13 | 6.1, 6.2 |
| JZL25 | §2.4 | 6.2 |
| Mun25 | Definition 1.1, Theorem 1.2, §2.2 | 3.1, 5.2, 7.1–7.4, 8.1 |
| MN17 | §§2.1, 2.12 | 4.2 |
| Zho20 | Appendix A | 4.2, 7.3 |
| OS24 | p. 12 | 3.4, 9.1 |

A roadmap on special cube complexes and cubulation (Haglund–Wise, Agol's theorem, Wise's
quasiconvex hierarchies), of which GeometricTopology §7.4 states the consequences and leaves special
cube complexes out of scope, would cite Layers 6 to 9. A roadmap computing the homology of
right-angled Artin groups from S_Γ, a geometric `K(G, 1)` that is not one of the pinned models of
ClassifyingSpaces, would cite 9.1 and 9.2 here and ClassifyingSpaces Layer 2. A roadmap on the
metric theory of polyhedral complexes (below) would cite Layers 1 to 7.

## Scope and ownership

This roadmap owns the following:

- the model spaces M_κⁿ for every real κ as metric spaces, with their planes;
- convex cells of constant curvature, their faces, charts and isometries;
- M_κ-polyhedral complexes with the weak, regular and strict gluing conventions, their cells,
  skeleta, subcomplexes, local finiteness and shapes, their weak topology, string pseudometric and
  CW structure;
- complexes of simplices, simplicial complexes as polyhedral complexes, Δ-complex structures and
  barycentric subdivision of polyhedral complexes;
- clique complexes, flag complexes and full subcomplexes;
- cube complexes of every side and dimension, products, the grid complexes I(m, j) with their
  refinements and nearest-vertex maps;
- links of cells and vertex links of cube complexes, simple cube complexes;
- immersions and coverings of Serre graphs; combinatorial maps of polygonal complexes, branched maps,
  branched immersions, degrees, strong and weak immersions, and combinatorial 2-complexes;
- combinatorial maps, immersions, coverings, local isometries and automorphisms of cube complexes,
  and the cube structure of covering spaces and universal covers of cube complexes;
- nonpositively curved and CAT(0) cube complexes, the ℓ¹, ℓ² and combinatorial metrics, cubical
  actions and the properties FW_n, FW_∞ and FW;
- midcubes, hyperplanes, walls, oriented walls, carriers, and the pathologies of hyperplanes;
- right-angled Artin groups, Salvetti complexes, special, A-special, HW-special and C-special cube
  complexes, and special, compact special and virtually (compact) special groups.

Stated elsewhere and used here, not restated:

- Euclidean spaces, angles, convex hulls, exposed sets, abstract simplicial complexes, cliques,
  distances in simple graphs, CW complexes, covering maps, local contractibility, fundamental
  groups, simple connectivity, presented and free groups: Mathlib;
- convex polyhedra and their faces, realizations of abstract simplicial complexes with their
  topology and CW structure, combinatorial links, joins, restrictions and order complexes, Rips
  complexes, Serre graphs and their distance, Stallings graphs, polygonal complexes and their vertex
  links, presentation complexes, two-cell attachments, wedges of circles and their fundamental
  groups, cellular compression, compact sets in CW complexes, local path-connectedness of CW
  complexes, lifting through covering maps, lifted CW structures, universal covers, length spaces,
  the round distance on spheres and the fundamental group of the circle: Tau Ceti;
- that immersions of Serre graphs (6.1) preserve and reflect reduced and cyclically reduced paths:
  Tau Ceti `TauCeti.SerreGraph.Hom.isReduced_mapPath_iff` and
  `TauCeti.SerreGraph.Hom.isCyclicallyReduced_mapPath_iff`, stated for morphisms injective on the
  darts issuing from each vertex, which is the condition defining an immersion;
- rescaled metric spaces and the angle metric on spheres: LengthSpacesAndPointedLimitsDictionary
  §§2.1 and 3.1;
- the hyperboloid model and its distance: SpecialFunctionsRankOneSymmetricSpaces §2.1;
- the kernel of the map of fundamental groups induced by attaching 2-cells to any space along loops
  at a point, and the fundamental group of a wedge of circles with 2-cells attached along arbitrary
  loops, used in 9.2: AlgebraicTopology §1.7, whose subject, van Kampen's theorem and its
  group-presentation corollaries, it is; Tau Ceti proves the second only for the loops of its own
  presentation complexes.

Compared, not consumed:

- the finite rational polyhedral complexes of Tau Ceti (`TauCeti.FinitePolyhedralComplex`), whose
  cells may be unbounded; those in `EuclideanSpace ℝ (Fin n)` with bounded cells are finite strict
  M_0-complexes (2.1);
- the lattice polytopal complexes of ConeComplexesAndSubdivisions §9.1, glued by lattice-preserving
  affine maps rather than isometries;
- the sublevel complexes of lattice cubes of CombinatorialHeegaardFloer §4.1, unions of unit cubes
  of ℤ^s in ℝ^s used through their cellular chains, which are strict cube complexes as in 4.2;
- the piecewise Riemannian simplicial complexes of LengthSpacesAndPointedLimitsDictionary Layer 4,
  whose flat case is the agreement of 3.1;
- the Salvetti complex of a reflection arrangement in ReductiveGroups Layer 11, a different object
  with the same name;
- Tau Ceti's Artin–Tits groups (`TauCeti.ArtinGroup`), of which A_Γ is the case of a Coxeter
  matrix with entries 2 and 0 off the diagonal (9.1);
- Mathlib's coverings of quivers (`Prefunctor.IsCovering`), which are the coverings of 6.1 on the
  quivers of darts;
- Tau Ceti's coverings of simple graphs (`SimpleGraph.Hom.IsCovering`), surjective homomorphisms
  of simple graphs bijective on neighbourhoods, while the coverings of 6.1 are maps of Serre graphs,
  with loops and multiple edges, and need not be surjective;
- Tau Ceti's hyperboloid in ℝ × E (`TauCeti.hyperboloid`), which carries no distance; its radial
  projection `TauCeti.hyperboloidNormalize`, v ↦ v/√(t² − ‖x‖²) on the future cone, is the
  normalisation that 1.2 uses for κ < 0, read in ℝ × ℝⁿ rather than ℝⁿ⁺¹.

Not treated here:

- Bridson's theorem that connected complexes with finitely many shapes are complete geodesic spaces
  (Bridson–Haefliger, Theorem I.7.50), Leary's completeness criterion for cubical complexes and
  all-right simplicial complexes (Lea13, Theorem A.6), Gromov's link condition (Bridson–Haefliger,
  Theorem II.5.20; Lea13, Theorems B.8 and C.9), the CAT(0) property of CAT(0) cube complexes and
  Sageev's construction. No roadmap owns them. A roadmap on them would rest on this one and on
  CATZeroSpaces, which treats CAT(0) spaces but neither polyhedral complexes nor CAT(κ) for κ ≠ 0,
  which the link condition uses for links, nor the passage from local to global nonpositive
  curvature (the Cartan–Hadamard theorem), which the CAT(0) property uses;
- the characterisation of special cube complexes by local isometries to Salvetti complexes
  (HW08, Theorem 4.2), cubulation, virtual specialness and separability;
- the local injectivity of realisations of strong immersions (LW24, Remark 2.14), which needs
  realisations of polygonal complexes;
- cubical subdivision (LR24, §2.1.2), right-angled Coxeter groups, and Almgren–Pitts sweepouts;
- Gromov hyperbolicity and geometric actions (CoarseGeometryOfGroupsDictionary).

## Exact supplier contracts

### From Mathlib

- Euclidean geometry: `EuclideanSpace`, `PiLp`, `InnerProductGeometry.angle`, `Real.arcosh`,
  `Dilation`, `Isometry`, `IsometryEquiv`, `Submodule.orthogonal`, `PointedCone`.
- Convexity: `convexHull`, `IsExposed` (the empty set is exposed, so faces are required nonempty),
  `intrinsicInterior`, `gaugeRescaleHomeomorph`.
- Quotients and topology: `Setoid`, `Quotient`, `Topology.IsQuotientMap`,
  `Topology.IsQuotientMap.continuous_lift_prod_left`,
  `Topology.IsQuotientMap.continuous_lift_prod_right` (products with a locally compact factor),
  `T2Space`, `connectedComponent`, `Topology.CWComplex` (no Hausdorff field: Hausdorffness is proved
  separately in 3.3), `IsCoveringMap`, `LocallyContractibleSpace` (every neighbourhood contains one
  whose inclusion is nullhomotopic), `DeltaGeneratedSpace` (delta-generated spaces are locally path
  connected).
- Metrics: `PseudoEMetricSpace`, `eVariationOn`, `ENat`, `round`.
- Combinatorics: `AbstractSimplicialComplex` (every singleton is a face), `SimpleGraph`,
  `SimpleGraph.IsClique`, `SimpleGraph.fromRel` (symmetrised, without loops), `SimpleGraph.edist`
  (`⊤` between vertices joined by no walk), `ENat.toENNReal`.
- Homotopy and groups: `FundamentalGroup`, `FundamentalGroup.fundamentalGroupMulEquivOfPath`,
  `FundamentalGroup.mul_def` (p * q is the class of q followed by p),
  `SimplyConnectedSpace` (nonempty and path-connected), `PresentedGroup`, `PresentedGroup.toGroup`,
  `FreeGroup`, `Subgroup.normalClosure`, `Monoid.Coprod`, `Subgroup.FiniteIndex`, `MonoidHom`,
  `Equiv.Perm`,
  `CoxeterMatrix` (entry 0 for no relation), `Prefunctor.IsCovering` (bijective on stars and
  costars).

### From Tau Ceti

- Polyhedra: `TauCeti.IsConvexPolyhedron`, `TauCeti.IsPolyhedralFace` (nonempty exposed faces),
  `Set.Finite.isConvexPolyhedron_convexHull`, `IsExposed.trans_of_isConvexPolyhedron`,
  `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`,
  `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`, `TauCeti.FinitePolyhedralComplex`.
- Spheres and length spaces: `TauCeti.riemannianEDist_sphere` (positive dimension only),
  `TauCeti.IsLengthSpace`, `TauCeti.IsLengthSpace.of_exists_eVariationOn_lt`.
- Simplicial complexes: `AbstractSimplicialComplex.Realization`,
  `AbstractSimplicialComplex.faceInclusion`,
  `AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`,
  `AbstractSimplicialComplex.standardGeometricComplex`,
  `AbstractSimplicialComplex.instT2SpaceRealization`,
  `AbstractSimplicialComplex.realizationCWComplex` (vertex type with a linear order),
  `AbstractSimplicialComplex.restrict`, `AbstractSimplicialComplex.join`,
  `PreAbstractSimplicialComplex.link`, `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`,
  `TauCeti.ripsComplex` (faces with pairwise distances at most 2r, none for r < 0).
- CW complexes and fundamental groups: `TauCeti.exists_path_homotopic_skeletonLT`,
  `TauCeti.exists_homotopicRel_skeletonLT_finrank` (Hausdorff spaces),
  `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact` (a compact set in a Hausdorff CW
  complex meets finitely many open cells, with no local finiteness),
  `TauCeti.instDeltaGeneratedSpaceOfCWComplexUniv` (a Hausdorff space with a CW structure is
  delta-generated), `TauCeti.SemilocallySimplyConnectedSpace.of_locallyContractibleSpace`,
  `TauCeti.simplyConnectedSpace_prod_iff`, `AddCircle.fundamentalGroupMulEquiv`,
  `TauCeti.PresentationComplex`, `TauCeti.PresentationComplex.attachingLoop` (an unspecified
  representative of each relator, chosen by `Quotient.out`),
  `TauCeti.PresentationComplex.fundamentalGroupMulEquiv`.
- Two-cell attachments and wedges of circles: `TauCeti.TwoCellAttachment` (the square `I × I` with
  one side glued along the loop and the other three collapsed to the base point),
  `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty` (no loops),
  `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv`,
  `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv_expLoop` (the loop once counterclockwise around
  the s-th circle is the generator s), `Circle.expLoop`.
- Covering spaces: `IsCoveringMap.existsUnique_continuousMap_lifts_of_convex` (unique lifts from a
  convex set with one prescribed value), `TauCeti.cwComplexPreimage` (a CW structure on a Hausdorff
  base lifts along a covering map), `TauCeti.UniversalCover` with its free action of the
  fundamental group by deck transformations, `TauCeti.UniversalCover.isCoveringMap` and
  `TauCeti.UniversalCover.simplyConnectedSpace` (locally path connected and semilocally simply
  connected base).
- Coxeter groups: `TauCeti.ArtinGroup` (relators s t (t s)⁻¹ for an entry 2, trivial for 0).
- Graphs and 2-complexes: `TauCeti.SerreGraph`, `TauCeti.SerreGraph.Hom`,
  `TauCeti.SerreGraph.toQuiver` (arrows the darts), `TauCeti.SerreGraph.Hom.toPrefunctor`,
  `TauCeti.SerreGraph.Iso`,
  `TauCeti.SerreGraph.rose`, `TauCeti.SerreGraph.segment`, `TauCeti.SerreGraph.dist` (0 between
  vertices joined by no path), `TauCeti.SerreGraph.Path.IsCyclicallyReduced`,
  `TauCeti.SerreGraph.Hom.isReduced_mapPath_iff`,
  `TauCeti.SerreGraph.Hom.isCyclicallyReduced_mapPath_iff` (morphisms injective on the darts
  issuing from each vertex preserve and reflect reduced and cyclically reduced paths),
  `TauCeti.StallingsGraph`, `TauCeti.StallingsGraph.IsFolded`, `TauCeti.StallingsGraph.toRose`,
  `TauCeti.PolygonalComplex`, `TauCeti.PolygonalComplex.Corner`,
  `TauCeti.PolygonalComplex.cornerEnds`, `TauCeti.PolygonalComplex.facePath`,
  `TauCeti.PolygonalComplex.vertexLink` (vertices the germs, edges the corners).

### From TauCetiRoadmap.AlgebraicTopology

- §1.7: for a topological space X, a point x and loops γ_i at x indexed by any type, X not
  necessarily path connected, the kernel of the homomorphism from π₁(X, x) to the fundamental group
  of `TauCeti.TwoCellAttachment γ` at x, induced by the inclusion, is the normal closure of the
  classes of the γ_i; for a wedge of circles indexed by S, the fundamental group of the attachment
  at the wedge point is the group presented on S by the classes of the loops in the free group, the
  loop once counterclockwise around the s-th circle going to the generator s. Used in 9.2 for the
  fundamental group of S_Γ.

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- 2.1: `Rescaled c X`, the metric c·d for c > 0, and the identification being a dilation of ratio
  c. Used in 1.1 for κ ≠ 0.
- 3.1: `AngleSphere n`, the unit sphere of ℝⁿ with the angle metric, a metric space for every n,
  with S⁰ two points at distance π. Used in 1.1 for κ > 0, with n + 1 in place of n.
- 4.1 and 4.2: flat piecewise Riemannian metrics on abstract simplicial complexes and their length
  pseudometric d_g. Compared with the string pseudometric in 3.1.

### From TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces

- 2.1: the Lorentz form, the hyperboloid ℍⁿ ⊂ ℝⁿ⁺¹ with time coordinate 0 (`hyperboloid`), the
  distance arcosh [x, y] (`hyperbolicDist`), the statement that it is a metric on ℍⁿ, and its
  identification with the Riemannian distance of the hyperboloid model, all for n ≥ 1. Used in 1.1
  for κ < 0 and n ≥ 1.

## References

- [LR24] J.-F. Lafont, L. Ruffoni, *Special cubulation of strict hyperbolization*, Invent. Math.
  236 (2024); arXiv:2206.03620v4.
- [Mun25] Z. Munro, *Random groups are not n-cubulated*, Duke Math. J. 174 (2025);
  arXiv:2403.08522v2.
- [HW08] F. Haglund, D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620;
  the authors' corrected preprint, whose numbering is used.
- [Lin25] M. Linton, *One-relator hierarchies*, Duke Math. J. 174 (2025); arXiv:2202.11324v3.
- [LW24] L. Louder, H. Wilton, *Uniform negative immersions and the coherence of one-relator
  groups*, Invent. Math. 236 (2024); arXiv:2107.08911v2.
- [JZL25] A. Jaikin-Zapirain, M. Linton, *On the coherence of one-relator groups and their group
  algebras*, Ann. of Math. 201 (2025); arXiv:2303.05976v4.
- [OS24] B. Okun, K. Schreve, *Torsion invariants of complexes of groups*, Duke Math. J. 173 (2024);
  arXiv:2108.08892v2.
- [MN17] F. C. Marques, A. Neves, *Existence of infinitely many minimal hypersurfaces in positive
  Ricci curvature*, Invent. Math. 209 (2017); arXiv:1311.6501v2.
- [Zho20] X. Zhou, *On the multiplicity one conjecture in min-max theory*, Ann. of Math. 192 (2020);
  arXiv:1901.01173v2.
- [Cha07] R. Charney, *An introduction to right-angled Artin groups*, Geom. Dedicata 125 (2007);
  arXiv:math/0610668v1.
- [Lea13] I. J. Leary, *A metric Kan–Thurston theorem*, J. Topol. 6 (2013); arXiv:1009.1540v3.
- [Hat02] A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002); the author's online
  edition.
- [bridson-haefliger] M. R. Bridson, A. Haefliger, *Metric Spaces of Non-Positive Curvature*,
  Grundlehren 319, Springer (1999); cited only for statements that remain remarks, through LR24,
  Lea13 and HW08.
