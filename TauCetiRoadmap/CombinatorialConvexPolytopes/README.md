# Roadmap: combinatorial convex polytopes

**Summary.** A convex polytope is the convex hull of finitely many points of a real vector space.
Its faces are its exposed subsets, the empty set and the polytope itself included; ordered by
inclusion they form the face lattice, and the numbers `f_k` of `k`-dimensional faces form the
`f`-vector. This roadmap builds the combinatorial theory of polytopes on Mathlib's `IsExposed`,
`extremePoints` and `convexHull` and on the face theory of convex polyhedra in Tau Ceti, for
polytopes in any finite-dimensional real normed space.

The main results are these.

- *Face lattice.* Faces of a polytope are polytopes spanned by the vertices they contain; there
  are finitely many; a face of a face is a face. The face lattice is graded by `dim + 1` and has
  the diamond property, and the faces through a vertex correspond to the faces of a vertex figure.
- *Euler–Poincaré.* `f_0 - f_1 + ⋯ + (-1)^d f_d = 1` for every nonempty `d`-polytope, and the face
  lattice is Eulerian: its Möbius function is `μ(F, G) = (-1)^(rk G - rk F)`.
- *Three dimensions.* `f_1 ≤ 3 f_0 - 6` and `f_2 ≤ 2 f_0 - 4`, with equality in the second exactly
  for simplicial polytopes, and the dual bounds. The interior angles of a convex polygon with `n`
  vertices sum to `(n - 2) π`, and Descartes' theorem: the angle defects of a `3`-polytope sum to
  `4 π`.
- *Simplicial and simple polytopes.* The Dehn–Sommerville equations `h_k = h_{d-k}` for
  simplicial polytopes, and their dual form for simple polytopes. Simplicial polytopes of
  dimension at least `2` have shellings with the star of any vertex first, and every shelling
  counts the `h`-vector.
- *Upper bound theorem.* Cyclic polytopes (convex hulls of `n ≥ d + 1` points on the moment curve
  in `ℝ^d`, `d ≥ 2`) are simplicial and neighbourly, with `h_k = C(n - d - 1 + k, k)` for
  `k ≤ d / 2`. McMullen's inequality `(k + 1) h_{k+1} ≤ (n - d + k) h_k` gives
  `h_k ≤ C(n - d - 1 + k, k)` for `k ≤ d` and every simplicial `d`-polytope with `n` vertices, so
  no face number exceeds that of the cyclic polytope with `n` vertices.

The Euler relation itself comes from RandomTessellations, which owns it for polytopes in
Euclidean space; here it is carried to the face numbers of polytopes in any finite-dimensional
normed space. The Eulerian property is stated as `IsEulerian` of EulerianPosetsAndCdIndex, whose
Dehn–Sommerville theorem for Eulerian posets with Boolean lower intervals gives the simplicial
case here. The sides and the cyclic order of the vertices of a convex polygon, behind its angle
sum, come from DiscreteAndEuclideanGeometryDictionary. Layer 1 builds faces and the face lattice;
Layer 2 the Euler relation and angles; Layer 3 simplicial and simple polytopes and the upper bound
theorem.

## Conventions

- **Carrier.** `E` is a real normed space (`NormedAddCommGroup`, `NormedSpace ℝ`); theorems
  assume `[FiniteDimensional ℝ E]`. Angles need an inner product space `V`. Euclidean space
  `EuclideanSpace ℝ (Fin d)` and coordinate spaces `ι → ℝ` are instances.
- **Polytopes and faces.** `IsConvexPolytope P` means `P = convexHull ℝ S` for a finite set `S`;
  `∅` is a polytope. `faces P` is the set of `F` with `IsExposed ℝ P F`; it contains `∅` and `P`.
  The vertices of `P` are its extreme points `P.extremePoints ℝ`. `faceDim F` is
  `Module.finrank ℝ (vectorSpan ℝ F)`, the dimension of the affine hull; it is `0` for `∅` and
  for a point, so emptiness is always stated separately. `faceRank F` is `0` for `F = ∅` and
  `faceDim F + 1` otherwise. `faceNumber P k` is the number (`Set.ncard`) of nonempty faces with
  `faceDim = k`; so `faceNumber P (faceDim P) = 1` for nonempty `P`, and every face number of `∅`
  is `0`. `IsFacet P F`: `F` a nonempty face with `faceDim F + 1 = faceDim P`. The vertex count
  `n` is `(P.extremePoints ℝ).ncard`, and `f_{-1} = 1` counts the empty face.
- **Face lattice.** `Face P` is the subtype of `faces P` ordered by inclusion. Two polytopes, in
  possibly different spaces, are combinatorially equivalent when their face posets are order
  isomorphic (`Face P ≃o Face Q`); no target here uses the notion.
- **Simplicial and simple.** `IsSimplicialPolytope P`: a polytope whose every facet has affinely
  independent vertices. `IsSimplePolytope P`: a polytope each of whose vertices lies in exactly
  `faceDim P` edges (faces of dimension `1`). Both hold for `∅` and for a point; a segment and
  every polygon are both.
- **h-vector.** `hVector P k = ∑_{i ≤ k} (-1)^(k-i) C(d - i, k - i) f_{i-1}` in `ℤ`, with
  `d = faceDim P`; it is used for `k ≤ d`. Then `f_{j-1} = ∑_{k ≤ j} C(d - k, j - k) h_k`.
- **Shellings.** For a simplicial polytope, `IsShelling P F` for `F : Fin m → Set E` says that `F`
  lists every facet exactly once and that for `i < j` there is `l < j` with
  `F i ∩ F j ⊆ F l ∩ F j` and `F l ∩ F j` a facet of `F j`. `restrictionCard F j` counts the
  vertices `v` of `F j` for which `convexHull ℝ (vert (F j) \ {v})` lies in an earlier facet.
- **Cyclic polytopes.** `momentCurve d t = (t, t², …, t^d) : Fin d → ℝ`, and
  `cyclicPolytope d T` is the convex hull of `momentCurve d '' T` for a finset `T ⊆ ℝ`.
- **Angles.** `interiorAngle F v` is the supremum of `∠ u v w` over `u, w ∈ F \ {v}` (`0` when
  `F ⊆ {v}`); at a vertex of a polygon it is the angle between the two edges at `v`. The angle
  defect at a vertex `v` of a `3`-polytope `P` is `2π - ∑ interiorAngle F v` over the facets
  `F ∋ v`.
- **Eulerian posets.** `IsEulerian` is the predicate of EulerianPosetsAndCdIndex, Conventions
  (Eulerian), for a finite bounded poset with a grading `grade ℕ`; for `Face P` the grading is
  required to be `faceRank`.
- **Labels.** A target ends with [New.] when no Lean proof of it in an outside library is known,
  and with [Upstreaming.] when one is, in PaperLib or atlas-lean (see Prior formalization); a
  qualified label says which part.

## Layer 1: faces and the face lattice

### 1.1 Vertices and faces

`IsConvexPolytope.faces_spec`: for a polytope `P`, `P` is a convex polyhedron in the sense of
Tau Ceti's `TauCeti.IsConvexPolyhedron`; the vertex set is finite and equals the set of exposed
points; `P` is the convex hull of its vertices; every face `F` is `convexHull ℝ (F ∩ vert P)`;
`faces P` is finite; and every face of a face of `P` is a face of `P` ([Z], Lemma 2.23,
Propositions 2.25, 2.26 and Corollary 2.27). [Upstreaming.]

This section is the interface between convex hulls of finite sets and the face theory of convex
polyhedra in the pinned Tau Ceti; each conclusion is a short combination of pinned declarations.

Route. Write `P = convexHull ℝ S` with `S` finite. Then `P` is a convex polyhedron
(`Set.Finite.isConvexPolyhedron_convexHull`) and compact (`Set.Finite.isCompact_convexHull`).
The vertices lie in `S` (`extremePoints_convexHull_subset`), so they are finitely many. An exposed
point is extreme (`exposedPoints_subset_extremePoints`); conversely, for a vertex `v` the singleton
`{v}` is a convex extreme subset (`isExtreme_singleton`), hence exposed in the polyhedron `P`
(`IsExtreme.isExposed_of_isConvexPolyhedron`), so `v` is an exposed point
(`mem_exposedPoints_iff_exposed_singleton`). Minkowski's theorem for the compact convex set `P`
(`IsCompact.convexHull_extremePoints`) gives `convexHull ℝ (vert P) = P`. A face `F` is compact
and convex (`IsExposed.isCompact`, `IsExposed.convex`), so Minkowski's theorem for `F` gives
`F = convexHull ℝ (vert F)`, and `vert F = F ∩ vert P` because `F` is an extreme subset of `P`
(`IsExposed.isExtreme`, `IsExtreme.extremePoints_eq`). Finiteness of `faces P` is
`TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`, and a face of a face is a face by
`IsExposed.trans_of_isConvexPolyhedron`. (Proved here.)

*Needs:* Mathlib `IsExposed`, `IsExposed.isExtreme`, `IsExposed.isCompact`, `IsExposed.convex`,
`IsExtreme.extremePoints_eq`, `isExtreme_singleton`, `convex_singleton`, `convex_convexHull`,
`extremePoints_convexHull_subset`, `exposedPoints_subset_extremePoints`,
`mem_exposedPoints_iff_exposed_singleton`, `Set.Finite.isCompact_convexHull`; Tau Ceti
`TauCeti.IsConvexPolyhedron`, `Set.Finite.isConvexPolyhedron_convexHull`,
`TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`, `IsExtreme.isExposed_of_isConvexPolyhedron`,
`IsExposed.trans_of_isConvexPolyhedron`, `IsCompact.convexHull_extremePoints`.

### 1.2 Vertex figures

`IsConvexPolytope.vertexFigure_faces`: each vertex `v` is separated from the other vertices by a
hyperplane `{l = c}` with `c < l v`; for every such hyperplane the section `Q = P ∩ {l = c}` is a
polytope, each face `F ∋ v` of `P` meets it in a face of `Q` of rank `faceRank F - 1`, and each
face of `Q` comes from exactly one face of `P` through `v`. [Upstreaming.]

Route. [Z] Proposition 2.30 (`Q` is the hull of the points where the segments from `v` to the
other vertices cross the hyperplane) and Proposition 2.32 (`aff ((F ∩ H) ∪ {v}) = aff F`; the face
of `P` over a face `{b ≤ β}` of `Q` is cut out by `b + μ a` for the `μ` making it tight at `v`).
At a point `P = {v}` the section is `∅` and the statement reduces to `{v} ↦ ∅`.

*Needs:* 1.1; Mathlib `geometric_hahn_banach_point_closed`, `Convex.convexHull_eq`.

### 1.3 The graded face lattice and the diamond property

`IsConvexPolytope.face_graded`: on `Face P` a strict inclusion strictly raises `faceRank`, a cover
raises it by exactly one, and an inclusion `F ⊆ G` with `faceRank G = faceRank F + 2` has exactly
two faces strictly between. [Upstreaming.]

Route. [Z] Theorem 2.36 (faces of `P` inside a face `F` are the faces of `F`, by 1.1; a face
`G ⊊ F` has smaller rank: if `G` is nonempty it has smaller dimension, and if `G = ∅` its rank is
`0 < faceRank F`; a gap of two in rank is filled by induction through 1.2), Theorem 2.43 (the
interval `[∅, F]` is the face lattice of `F` itself, by 1.1; for a nonempty face `G ⊊ F` the
interval `[G, F]` is the face lattice of a polytope of dimension `dim F - dim G - 1`, by 1.2 at a
vertex of `G` and induction on `dim G`; and `[F, F]` is the one-element face lattice of `∅`) and
Corollary 2.44 (the diamond property: by 2.43 an interval of length two is the face lattice of a
segment, which has exactly two vertices).
Meets are intersections (Mathlib's `IsExposed.inter`).

*Needs:* 1.1, 1.2; Mathlib `IsExposed.mono`, `IsExposed.inter`, `vectorSpan_mono`,
`Submodule.finrank_mono`, `CovBy`.

### Examples

- A vertex figure of the `3`-cube at a vertex is a triangle (1.2), and one of the octahedron
  `conv {±e₁, ±e₂, ±e₃}` is a square.
- The square `[0,1]²` has the faces `∅`, four vertices, four edges and itself; the interval from
  a vertex to the square contains two edges (1.3).

### Dependencies

§1.1 uses Mathlib and the face theory of convex polyhedra in the pinned Tau Ceti; §1.2 uses §1.1,
and §1.3 uses §§1.1–1.2; both also use Mathlib.

## Layer 2: the Euler relation, angles and three dimensions

### 2.1 Euler–Poincaré relation

`IsConvexPolytope.euler_poincare`: for a nonempty polytope `P` with `d = faceDim P`,
`∑_{k ≤ d} (-1)^k f_k = 1`. This is the Euler relation for polytopes in Euclidean space of
RandomTessellations §1.3, carried to polytopes in a finite-dimensional real normed space and to
the count `faceNumber`; 2.2, 2.3 and 2.5 take the relation from here. [New in this transported form:
KitaKen1/kalai-three-pow-five proves the relation for hulls of finite sets in
`EuclideanSpace ℝ (Fin d)`, not in a normed space or for `faceNumber`; see Prior formalization.]

**Checks.**
- `d = 0`: a point, `f = (1)`. `d = 1`: a segment, `2 - 1 = 1`.
- `3`-simplex `(4, 6, 4, 1)`, `3`-cube `(8, 12, 6, 1)`, octahedron `(6, 12, 8, 1)`, `4`-cube
  `(16, 32, 24, 8, 1)`, `4`-cross-polytope `(8, 24, 32, 16, 1)`: each alternating sum is `1`.
- Without the improper face (`f_d` dropped) the sum is `1 - (-1)^d`; adding the empty face
  (`f_{-1} = 1` with sign `-1`) gives `0`. `∅` is excluded: all its face numbers are `0`.

Route. Transport. Let `m = finrank ℝ E`, write `Eucl m` for `EuclideanSpace ℝ (Fin m)` as in
RandomTessellations, and fix a continuous linear equivalence `e : E ≃L[ℝ] Eucl m` (Mathlib's
`ContinuousLinearEquiv.ofFinrankEq` with `finrank_euclideanSpace_fin`). For a finite `S` with
`P = convexHull ℝ S`, the image `e '' P` is the convex hull of the finite set `e '' S`
(`LinearMap.image_convexHull`). A subset `F` of `P` is exposed in `P` exactly when `e '' F` is
exposed in `e '' P`: a functional `l` on `Eucl m` exposing `e '' F` gives `l ∘ e` exposing `F`, and
conversely with `e⁻¹`. The dimension is kept, because `vectorSpan ℝ (e '' F)` is the image of
`vectorSpan ℝ F` under `e` (Mathlib's `AffineMap.map_vectorSpan`) and a linear equivalence keeps
`finrank`. A nonempty exposed subset of `P` is compact, as `P` is
(`Set.Finite.isCompact_convexHull`, `IsExposed.isCompact`). So `F ↦ e '' F` is a bijection from the
nonempty faces of `P` of dimension `k` onto the `k`-faces of `e '' P` in the sense of
RandomTessellations §1.1 (nonempty compact exposed subsets whose affine hull has dimension `k`);
both sets are finite by 1.1, so `faceNumber P k` is the number of `k`-faces of `e '' P` for every
`k`, and `e '' P` has dimension `d`. The Euler relation of RandomTessellations §1.3 for the nonempty
polytope `e '' P` is the claim.

*Needs:* 1.1; RandomTessellations §1.1, §1.3; Mathlib `ContinuousLinearEquiv.ofFinrankEq`,
`finrank_euclideanSpace_fin`, `LinearMap.image_convexHull`, `AffineMap.map_vectorSpan`,
`LinearEquiv.finrank_map_eq`, `Set.Finite.isCompact_convexHull`, `IsExposed.isCompact`.

### 2.2 The face lattice is Eulerian

`IsConvexPolytope.isEulerian_face`: for any instances `Fintype`, `DecidableEq`,
`LocallyFiniteOrder`, `BoundedOrder` and `GradeMinOrder ℕ` on `Face P` whose grade is `faceRank`,
`IsEulerian (Face P)`. [New.]

**Checks.**
- `∅`: `Face ∅` has one element; `μ = 1 = (-1)^0`.
- Octahedron: the interval from a vertex to `P` has rank `3` and `1 - 4 + 4 - 1 = 0`.

Route. By Mathlib's `IncidenceAlgebra.mu_apply` and induction on the rank difference,
`μ(F, G) = (-1)^(rk G - rk F)` follows once `∑_{F ≤ H ≤ G} (-1)^(faceRank H) = 0` for faces
`F ⊊ G`. Prove this by induction on `faceRank F`, for all polytopes at once. The faces of `P`
between `F` and `G` are the faces of the polytope `G` containing `F` (1.1 and Mathlib's
`IsExposed.mono`). If `F = ∅`, the sum is `1 - ∑_{k ≤ dim G} (-1)^k f_k(G)`, which is `0` by 2.1.
If `F ≠ ∅`, take a vertex `v` of `F` (1.1) and a vertex figure `Q = G ∩ {l = c}` of `G` at `v`
(1.2): `H ↦ H ∩ {l = c}` maps the faces of `G` through `v` bijectively onto the faces of `Q`,
lowering the rank by one, and it preserves and reflects inclusion (if
`H ∩ {l = c} ⊆ H' ∩ {l = c}`, the face `H ∩ H'` through `v`, by Mathlib's `IsExposed.inter`, has
the same section as `H`, so `H ∩ H' = H` by the uniqueness in 1.2). It carries the faces between
`F` and `G` onto the faces of `Q` containing `F ∩ {l = c}`, whose rank is `faceRank F - 1`, and
changes every sign, so the sum vanishes by induction. (Proved here.)

*Needs:* 1.1, 1.2, 2.1; Mathlib `IsExposed.mono`, `IsExposed.inter`, `IncidenceAlgebra.mu_apply`,
`IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`.

### 2.3 Face numbers of 3-polytopes

`IsConvexPolytope.faceNumber_bounds_of_faceDim_eq_three`: for `faceDim P = 3`, `f_1 ≤ 3 f_0 - 6`,
`f_2 ≤ 2 f_0 - 4`, `f_1 ≤ 3 f_2 - 6` and `f_0 ≤ 2 f_2 - 4`; `f_2 = 2 f_0 - 4` exactly when `P` is
simplicial and `f_0 = 2 f_2 - 4` exactly when `P` is simple. [New.]

**Checks.**
- Tetrahedron `(4, 6, 4)`: all four bounds are equalities; it is simplicial and simple.
- Cube `(8, 12, 6)`: `12 < 18`, `6 < 12`, `12 = 12`, `8 = 8`; simple, not simplicial.
- Square pyramid `(5, 8, 5)`: `8 < 9` and `5 < 6` both ways; neither simplicial nor simple.

Route. [Z], Corollary 3.59: each facet is a polygon with at least three edges, and each edge lies in
exactly two facets (1.3), so `3 f_2 ≤ 2 f_1`, with equality exactly when every facet is a triangle,
that is, `P` is simplicial. Dually each vertex lies in at least three edges (its vertex figure,
1.2, is a polygon) and each edge has two vertices, so `3 f_0 ≤ 2 f_1`, with equality exactly when
`P` is simple. With `f_0 - f_1 + f_2 = 2` (2.1) the four bounds and the equality cases follow by
linear arithmetic. (Proved here.)

*Needs:* 1.2, 1.3, 2.1.

### 2.4 Angle sum of a convex polygon

`IsConvexPolytope.sum_interiorAngle_of_faceDim_eq_two`: for a polytope `P` in an inner product
space with `faceDim P = 2` and `n` vertices, `∑_v interiorAngle P v = (n - 2) π`. [Upstreaming:
PaperLib proves it for polygons with nonempty interior in the Euclidean plane; see Scope.]

**Checks.**
- Equilateral triangle: `3 · π/3 = π`. Square: `4 · π/2 = 2π`. Regular hexagon: `6 · 2π/3 = 4π`.

Route. Transport to a plane. As `faceDim P = 2`, `P` is nonempty; fix `c ∈ P` and let
`W = vectorSpan ℝ P`, a real inner product space of dimension `2`, hence a Euclidean plane in the
sense of DiscreteAndEuclideanGeometryDictionary (Conventions). The map `φ : W → V`,
`φ w = w + c`, is the isometric embedding `Submodule.subtypeₗᵢ` followed by a translation, so an
injective affine isometry, and `P ⊆ φ '' W` (Mathlib's `vsub_mem_vectorSpan`). Let
`K = φ⁻¹' P`, so `φ '' K = P`. For a finite `S` with `P = convexHull ℝ S`, `K` is the convex hull
of the finite set `φ⁻¹' S` (`AffineMap.image_convexHull` and injectivity), and its vector span is
all of `W`, being carried onto `vectorSpan ℝ P` (`AffineMap.map_vectorSpan`); so `K` has nonempty
interior in `W` (`AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty`,
`Convex.interior_nonempty_iff_affineSpan_eq_top`), and `K` is a convex polygon in the sense of
DiscreteAndEuclideanGeometryDictionary §1.6. The map `φ` carries the extreme points of `K` onto
those of `P`, as it carries open segments onto open segments (`image_openSegment`) and `P` lies in
its image. A set `F ⊆ P` is exposed in `P` exactly when `φ⁻¹' F` is exposed in `K`: a functional
`l` on `V` gives `l ∘ W.subtype`, and `l (φ w) = l w + l c`; a functional `l'` on `W` gives
`l' ∘ W.orthogonalProjectionOnto` on `V`, equal to `w ↦ l' w + l' (W.orthogonalProjectionOnto c)`
at `φ w` (`Submodule.orthogonalProjectionOnto_mem_subspace_eq_self`); a constant does not change
the set of maximizers. For `G ⊆ K`, the vector span of `φ '' G` is the image of that of `G`
under the injective map `W.subtype` (`AffineMap.map_vectorSpan`), so `φ` keeps dimensions. So the
facets of `P` (`IsFacet`) are the images of the exposed faces of `K` of dimension one, the sides of
`K` in DiscreteAndEuclideanGeometryDictionary §1.6, and `φ` keeps angles
(`AffineIsometry.angle_map`), so `interiorAngle P (φ v) = interiorAngle K v` for every `v ∈ K`. It
suffices to prove the claim for `K`, and `n` is its number of vertices.

The polygon `K`. DiscreteAndEuclideanGeometryDictionary §1.6 gives `n ≥ 3` and, listing the
vertices in their angular order about an interior point, a vertex family `v_0, …, v_{n-1}`
(indices modulo `n`) whose edges, the segments from `v_i` to `v_{i+1}`, are exactly the `n` sides
of `K`, with `K` in a closed half-plane of the line of each side. So `K` lies in the closed
half-planes bounded by the lines of the two sides at `v_i`, that is, in the cone at `v_i` spanned
by `v_{i-1}` and `v_{i+1}`. For
`x ≠ v_i` in that cone, `∠ v_{i-1} v_i x + ∠ x v_i v_{i+1} = ∠ v_{i-1} v_i v_{i+1}`; for `u, w` in
it, the triangle inequality for angles bounds `∠ u v_i w` both by
`∠ u v_i v_{i-1} + ∠ v_{i-1} v_i w` and by `∠ u v_i v_{i+1} + ∠ v_{i+1} v_i w`, two numbers with sum
`2 ∠ v_{i-1} v_i v_{i+1}`. Hence `interiorAngle K v_i = ∠ v_{i-1} v_i v_{i+1}`, attained at
`u = v_{i-1}`, `w = v_{i+1}`. Then fan-triangulate from `v_0`: the triangles `v_0 v_i v_{i+1}`,
`1 ≤ i ≤ n - 2`, have angle sum `(n - 2) π`; at each `v_i` the angles of the triangles meeting
there add up to the angle of `K` by the additivity in the cone at `v_i`, which contains all
vertices, and at `v_0` the rays to `v_1, …, v_{n-1}` occur in this angular order. (Proved here,
with the boundary listing taken from DiscreteAndEuclideanGeometryDictionary §1.6.)

*Needs:* DiscreteAndEuclideanGeometryDictionary §1.6; Mathlib `Submodule.subtypeₗᵢ`,
`Submodule.orthogonalProjectionOnto`, `Submodule.orthogonalProjectionOnto_mem_subspace_eq_self`,
`vsub_mem_vectorSpan`, `AffineMap.image_convexHull`, `AffineMap.map_vectorSpan`,
`AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty`,
`Convex.interior_nonempty_iff_affineSpan_eq_top`, `image_openSegment`,
`AffineIsometry.angle_map`, `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
`EuclideanGeometry.angle_add_angle_eq_of_sbtw_of_sameRay`,
`EuclideanGeometry.angle_le_angle_add_angle`.

### 2.5 Descartes' theorem

`IsConvexPolytope.sum_angleDefect_eq_four_pi`: for a polytope `P` in an inner product space with
`faceDim P = 3`, the angle defects at its vertices sum to `4 π`. [New.]

**Checks.**
- Cube: three right angles at each vertex, defect `π/2`, eight vertices: `4π`.
- Regular tetrahedron: defect `2π - π = π` at four vertices. Octahedron: `2π - 4π/3`, six times.

Route. Pak [P], Theorem 25.3. Exchange the sums: the total defect is
`2π f_0 - ∑_F ∑_{v ∈ F} interiorAngle F v`, the inner sums over the vertices of the facet `F`,
which are the vertices of `P` in `F` (1.1). By 2.4 this is `2π f_0 - π ∑_F (k_F - 2)` with `k_F`
the number of vertices of `F`. As each polygon has as many edges as vertices and each edge lies in
exactly two facets (1.3), `∑_F k_F = 2 f_1`, so the total is `2π (f_0 - f_1 + f_2) = 4π` by 2.1.

*Needs:* 1.1, 1.3, 2.1, 2.4.

### Examples

- The triangular prism has `f = (6, 9, 5, 1)`: `6 - 9 + 5 - 1 = 1` (2.1); it is simple, and
  `f_0 = 6 = 2 · 5 - 4` (2.3). Its defects (right prism over an equilateral triangle) are
  `2π - (π/3 + π/2 + π/2) = 2π/3` at six vertices, `4π` in all (2.5).

### Dependencies

§2.1 uses Layer 1 and RandomTessellations §1.1, §1.3; §§2.2, 2.3 and 2.5 use Layer 1 and earlier
sections of this layer, and §2.2 the predicate `IsEulerian` of EulerianPosetsAndCdIndex,
Conventions (Eulerian), restated in `Suggested.lean` because a roadmap's module is not importable.
§2.4 uses the convex polygons of DiscreteAndEuclideanGeometryDictionary §1.6, with Mathlib's
angles, isometric embeddings and orthogonal projections.

## Layer 3: simplicial and simple polytopes, and the upper bound theorem

### 3.1 Faces of simplicial polytopes

`IsSimplicialPolytope.properFace_simplex`: in a simplicial polytope every proper face `F` has
affinely independent vertices, and every subset `S` of them spans a face of `P` of rank `|S|`.
[Upstreaming: PaperLib proves the face part for the vertex sets of facets of full-dimensional
simplicial polytopes.]

Route. The empty face has the empty family of vertices, which is affinely independent, and its
only subset spans `∅`, a face of rank `0` (Mathlib's `isExposed_empty`); this covers a point
`P = {v}`, whose only proper face is `∅` and which has no facet. A nonempty proper face `F` lies
in a facet ([Z], Corollary 2.45), by the pinned facet theory of polyhedra: a point `x` of the
relative interior of `F` (`Set.Nonempty.intrinsicInterior`) lies in the relative frontier of `P`
(`IsExposed.subset_intrinsicFrontier`, as `F ≠ P`), so the polyhedron `P` of 1.1 has an exposed
`G ∋ x` with `finrank ℝ (vectorSpan ℝ G) + 1 = finrank ℝ (vectorSpan ℝ P)`
(`TauCeti.IsConvexPolyhedron.exists_facet_of_mem_intrinsicFrontier`). As faces are the exposed
subsets and `faceDim` is `finrank ℝ (vectorSpan ℝ ·)`, this with `x ∈ G` is `IsFacet P G`.
And `F ⊆ G`: `G ∩ F` is exposed in `F` (`IsExposed.inter_of_subset`) and contains the relative
interior point `x`, so it is `F` (`IsExposed.eq_of_mem_intrinsicInterior`). By 1.1 the facet `G`
is the hull of its vertices, which are affinely independent as `P` is simplicial, and the vertices
`F ∩ vert P` of `F` are among them, hence affinely independent. For a subset `S` of the vertices
of `F`, `convexHull ℝ S` is a convex extreme subset of `G`
(`AffineIndependent.isExtreme_convexHull_inter`), and `G` is a polyhedron
(`AffineIndependent.isConvexPolyhedron_convexHull`), so `convexHull ℝ S` is exposed in `G`
(`IsExtreme.isExposed_of_isConvexPolyhedron`; [Z], Lemma 2.41), hence a face of `P` (1.1), with
rank `|S|` by `AffineIndependent.finrank_vectorSpan`. (Proved here.)

*Needs:* 1.1, 1.3; Mathlib `isExposed_empty`, `Set.Nonempty.intrinsicInterior`,
`convex_convexHull`, `AffineIndependent.finrank_vectorSpan`; Tau Ceti
`IsExposed.subset_intrinsicFrontier`, `IsExposed.inter_of_subset`,
`IsExposed.eq_of_mem_intrinsicInterior`,
`TauCeti.IsConvexPolyhedron.exists_facet_of_mem_intrinsicFrontier`,
`AffineIndependent.isExtreme_convexHull_inter`, `AffineIndependent.isConvexPolyhedron_convexHull`,
`IsExtreme.isExposed_of_isConvexPolyhedron`.

### 3.2 Dehn–Sommerville equations for simplicial polytopes

`IsSimplicialPolytope.hVector_symm`: `h_k = h_{d-k}` for `k ≤ d = faceDim P`. [New in this form;
PaperLib proves the polar-dual statement for compact simple H-polytopes, see 3.3 and Scope.]

**Checks.**
- Octahedron `h = (1, 3, 3, 1)`; `4`-cross-polytope `(1, 4, 6, 4, 1)`; pentagon `(1, 3, 1)`.
- `d = 0`, a point: `h = (1)`. `∅` (`d = 0`): `h_0 = 1`, trivially symmetric.

Route. If `P = ∅`, then `d = 0` and the claim is `h_0 = h_0`. Let `P` be nonempty, so that
`faceRank P = d + 1`. Build the instances on `Face P`: finite by 1.1, `⊥ = ∅`, `⊤ = P`, and
`grade = faceRank`, which is a grading by 1.3 with `grade ⊥ = 0`. By 2.2 the poset is Eulerian; by
3.1 every proper lower interval `[∅, F]` is isomorphic to `Finset (Fin (faceRank F))`. The number
of faces of rank `i` is `f_{i-1}`, so EulerianPosetsAndCdIndex 2.2 (`dehnSommerville`), whose sums
run over `i < grade ⊤ = d + 1`, gives, with `g(Y) = ∑_{i ≤ d} f_{i-1} Y^i`, the identity
`g(X - 1) = (-1)^d g(-X)`. (At `P = ∅` the supplier's sums are empty and give `0 = 0`, while
`g = 1`.) The `h`-polynomial is `∑_k h_k x^(d-k) = (x - 1)^d g(1/(x - 1))`;
substituting `X = x/(x - 1)` and clearing denominators gives `x^d H(1/x) = H(x)`, which is the
claim. (Proved here.) Gallier [G], Theorem 7.8, proves it by reversing a shelling instead.

*Needs:* 1.1, 1.3, 2.2, 3.1; EulerianPosetsAndCdIndex 2.2.

### 3.3 Dehn–Sommerville equations for simple polytopes

`IsSimplePolytope.dehnSommerville`: for `k ≤ d = faceDim P`,
`∑_{i=k}^{d} (-1)^i C(i, k) f_i = ∑_{i=d-k}^{d} (-1)^(d-i) C(i, d-k) f_i`. [Upstreaming: the
`symm` field of PaperLib's `GeomHPolytope.IsCompactSimpleHPolytope.isMcMullenFVector` is this
symmetry for compact simple H-polytopes in `ℝ^d`; see Scope.]

**Checks.**
- `3`-cube, `k = 0`: `8 - 12 + 6 - 1 = 1 = (-1)^0 C(3,3) f_3`. `k = 1`: `-12 + 12 - 3 = -3` and
  `-C(2,2) f_2 + C(3,2) f_3 = -6 + 3 = -3`.
- Segment, `k = 1`: `-1` on both sides. `4`-cube and triangular prism: all `k` checked exactly.
- `d = 0`, `k = 0`: both sides are `f_0`, which is `0` for `∅` and `1` for a point.

Route. If `d = 0` (`P` is `∅` or a point), then `k = 0` and both sides are the same sum `f_0`; let
`d ≥ 1`, so that `P` is nonempty. Pak [P], Theorem 8.1. Take a linear function `φ` that is
nonconstant on every edge, so that every nonempty face has a unique lowest vertex, and let `h_i(φ)`
count the vertices with `i` edges going up. At a vertex `v` with `i` upward edges every set of them
spans a face whose lowest vertex is `v`: the vertex figure at `v` (1.2) is a polytope of dimension
`d - 1` with `d` vertices, a simplex, whose vertex sets all span faces ([Z], Lemma 2.41); and `v` is
the lowest vertex of such a face `G` because `G` lies in the cone at `v` spanned by its edges at `v`
(the segment from `v` to a point of `G` beyond a vertex figure of `G` at `v` crosses that vertex
figure, whose vertices lie on the edges of `G` at `v`: 1.2 and [Z], Proposition 2.30). Hence
`f_k = ∑_i C(i, k) h_i(φ)`, which determines `h(φ)` from `f`; replacing `φ` by `-φ` turns `h_i` into
`h_{d-i}`, and the identity is the coefficient form of `h_i = h_{d-i}` (the case `k = 0` is 2.1).

*Needs:* 1.1, 1.2, 2.1.

### 3.4 Shellings

`IsSimplicialPolytope.shelling`: for a simplicial polytope with `faceDim P ≥ 2`, every vertex `v`
has a shelling listing the facets through `v` first; and for every shelling and `k ≤ faceDim P`,
`h_k` is the number of facets with restriction set of size `k`. [New; PaperLib proves the count
for abstract shelling orders, see Scope.]

**Checks.**
- Square and pentagon (`d = 2`), `3`-simplex, octahedron: every one of the 16, 40, 24 and 4224
  shellings has restriction counts `(1, 2, 1)`, `(1, 3, 1)`, `(1, 1, 1, 1)` and `(1, 3, 3, 1)`,
  and every vertex has a shelling with its star first (exhaustive enumeration).

Route. Work in `aff P`. Line shellings: Bruggesser–Mani [BM], Proposition 2 and its Corollary, and
[G], Theorem 7.4 and Corollary 7.5(2): for a point `p` beyond `v` (just past `v` on the ray from an
interior point through `v`) the facets visible from `p` are exactly those containing `v` ([BM],
Lemma 2), and a generic line through `p` and the interior lists the visible facets first. For a
simplicial polytope the shelling condition says that each facet after the first meets the union of
the earlier ones in a nonempty union of its own facets ([Z], Definition 3.77 and the remark after
Examples 3.78); this is `IsShelling`, because a face `F i ∩ F j` of the simplex `F j` lies in a
union of facets of `F j` exactly when it lies in one of them. The first facet has no earlier one,
so its restriction set is empty. The count: [Z], Lemma 3.90, with McMullen [M], p. 182: the
faces new at step `j` are those containing the restriction set `R_j`, so
`f_{i-1} = ∑_j C(d - |R_j|, i - |R_j|)`, which inverts to the claim.

*Needs:* 1.1, 1.2, 1.3, 3.1.

### 3.5 Cyclic polytopes

`cyclicPolytope_spec`: for `|T| ≥ d + 1` with `d ≥ 2` or `|T| = d + 1`, `cyclicPolytope d T` is a
simplicial polytope of dimension `d` whose vertices are the points `momentCurve d t`, `t ∈ T`; every
`S ⊆ T` with `2 |S| ≤ d` spans a face; and `h_k = C(n - d - 1 + m, m)` with `n = |T|` and
`m = min k (d - k)`. [Upstreaming in part: PaperLib proves that cyclic polytopes are simplicial
with the moment-curve points as vertices, atlas-lean that they are neighbourly; the `h`-vector is
new.]

**Checks.**
- `C(6, 3)`: `f = (6, 12, 8)`, `h = (1, 3, 3, 1)`. `C(8, 4)`: `f = (8, 28, 40, 20)`,
  `h = (1, 4, 10, 4, 1)`. `C(8, 5)`: `h = (1, 3, 6, 6, 3, 1)`. `C(9, 6)`:
  `f = (9, 36, 84, 117, 90, 30)`, `h = (1, 3, 6, 10, 6, 3, 1)`. All computed from the vertices.
- `d = 1`, `|T| = 3`: the hull is a segment with two vertices, which the hypothesis excludes.
- `d = 2`, `T = {0, 1, 2}`, `S = ∅`: `2 |S| ≤ d`, and `convexHull ℝ ∅ = ∅` is a face, although
  `∏_{s ∈ S} (t - s)²` is the constant `1`.

Route. [G], Proposition 7.9 (`d + 1` points of the moment curve are affinely independent: a
polynomial of degree `≤ d` with `d + 1` roots vanishes; so the hull has dimension `d` and every
facet has exactly `d` vertices) and Proposition 7.10 (the polynomial `∏ (t - s)²` over `s ∈ S`
gives a supporting hyperplane exactly through `S`; for `d ≥ 2` singletons show that every point
`momentCurve d t` is a vertex). That proposition assumes `2 ≤ 2 |S|`: for `S = ∅` the product is
the constant `1` and cuts out no hyperplane, and the claim is instead that
`convexHull ℝ ∅ = ∅` (Mathlib's `convexHull_empty`) is a face (`isExposed_empty`); the
polynomial argument is used for nonempty `S` with `2 |S| ≤ d`. Neighbourliness gives
`f_{i-1} = C(n, i)` for `i ≤ d/2`, hence `h_k = ∑_i (-1)^(k-i) C(d - i, k - i) C(n, i)`, which is
`C(n - d - 1 + k, k)`, for `k ≤ d/2` ([M], p. 181); 3.2 gives the upper half.

*Needs:* 3.1, 3.2; Mathlib `convexHull_empty`, `isExposed_empty`,
`Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero`.

### 3.6 McMullen's upper bound theorem for simplicial polytopes

`IsSimplicialPolytope.upperBound`: for a simplicial polytope with `faceDim P = d` and `n` vertices,
`(k + 1) h_{k+1} ≤ (n - d + k) h_k` for `k < d`, `h_k ≤ C(n - d - 1 + m, m)` with
`m = min k (d - k)`, and `f_j(P) ≤ f_j(cyclicPolytope d T)` for every `T` with `|T| = n`. [New;
PaperLib proves a stronger, polar-dual statement for the `h`-bound.]

**Checks.**
- Octahedron (`n = 6`, `d = 3`): `3 ≤ 3`, `6 ≤ 12`, `3 ≤ 15`; `h ≤ (1, 3, 3, 1)` with equality, so
  `f = (6, 12, 8)` equals that of `C(6, 3)`.
- `4`-cross-polytope (`n = 8`): `h = (1, 4, 6, 4, 1) ≤ (1, 4, 10, 4, 1)`, `f = (8, 24, 32, 16)`
  against `(8, 28, 40, 20)`.
- `∅` (`d = n = 0`) and a point (`d = 0`, `n = 1`): only `h_0 = 1 ≤ 1`.

Route. McMullen [M], pp. 182–183, the proof of his Lemma 3. For `d ≤ 2` the claims are checked
directly (`∅`, a point, a segment, and `h = (1, n - 2, 1)` for a polygon); let `d ≥ 3`. For a vertex
`v`, its vertex figure `P/v` (1.2) is a simplicial `(d - 1)`-polytope whose faces correspond to the
faces of `P` through `v`, with rank lowered by one: the face `{v}` goes to `∅`, of the same
dimension `0`, and the dimension drops by one only for faces strictly containing `v`. First
relation: `∑_v h_k(P/v) = (k + 1) h_{k+1} + (d - k) h_k` for `k < d`, from the definition of `h`
and `∑_v f_{j-1}(P/v) = (j + 1) f_j(P)` for `0 ≤ j < d`. For `j = 0` both sides are `n`, as
`f_{-1}(P/v) = 1` counts the empty face of each `P/v`. For `0 < j < d` the `(j - 1)`-faces of
`P/v` are the sections of the `j`-faces of `P` through `v`, and each `j`-face is a proper face, a
simplex with `j + 1` vertices (3.1), so it is counted once for each of them. Second relation:
`h_k(P/v) ≤ h_k(P)`, from a shelling with the star of `v` first (3.4), whose initial segment induces
a shelling of `P/v` with restriction sets of the same sizes (3.4 for `P/v`, of dimension at least
`2`). Summing the second over the `n` vertices and comparing with the first gives McMullen's
inequality; by induction from `h_0 = 1`,
`h_{k+1} ≤ (n - d + k) / (k + 1) · C(n - d - 1 + k, k) = C(n - d + k, k + 1)`, and 3.2 gives the
bound with `m`. Finally `f_{j-1} = ∑_k C(d - k, j - k) h_k` ([Z], Lemma 3.89) has nonnegative
coefficients, and 3.5 (with `|T| = n ≥ d + 1`) shows that the same sum with the bounds in place of
the `h_k` is `f_{j-1}` of the cyclic polytope.

*Needs:* 1.2, 3.1, 3.2, 3.4, 3.5.

### Examples

- `C(7, 4)` has `f = (7, 21, 28, 14)`: every pair of vertices is an edge (3.5), and no simplicial
  `4`-polytope with seven vertices has more faces in any dimension (3.6).

### Dependencies

Layers 1 and 2; the facet and simplex theory of convex polyhedra in the pinned Tau Ceti (3.1);
EulerianPosetsAndCdIndex 2.2 (3.2).

## Scope and ownership

This roadmap owns: convex polytopes as convex hulls of finite sets, with faces, face dimension and
rank, face numbers, facets and the face poset; the face lattice (1.1–1.3); the Euler–Poincaré
relation in the form of 2.1, counted by `faceNumber` (the relation itself is RandomTessellations
§1.3), and the Eulerian property of face lattices (2.2); face-number bounds and equality
cases for `3`-polytopes (2.3); polygon angle sums (2.4) and Descartes' theorem (2.5); simplicial
and simple polytopes, `h`-vectors and shellings (3.1–3.4); cyclic polytopes (3.5) and the upper
bound theorem for simplicial polytopes (3.6).

Already in the libraries and not restated: Mathlib's exposed and extreme sets, convex hulls,
Krein–Milman, Carathéodory, finitely generated cones and faces of pointed cones; intersections of
exposed sets (`IsExposed.inter`) and exposed subsets of a smaller set (`IsExposed.mono`). The
pinned Tau Ceti library has convex polyhedra (`TauCeti.IsConvexPolyhedron`, finite intersections
of closed half-spaces) with their face theory: finitely many exposed faces, convex extreme subsets
are exposed, and an exposed face of an exposed face is exposed
(`TauCeti/Analysis/Convex/Polyhedron/Face.lean`); the convex hull of a finite set is a polyhedron
(`Set.Finite.isConvexPolyhedron_convexHull`); and Minkowski's theorem that a compact convex set is
the convex hull of its extreme points (`IsCompact.convexHull_extremePoints`). It also has the
facets of polyhedra: every point of the relative frontier lies in an exposed face of codimension
one (`TauCeti/Analysis/Convex/Polyhedron/Facet.lean`), and simplices are polyhedra whose vertex
subsets span extreme subsets (`TauCeti/Analysis/Convex/Polyhedron/Simplex.lean`,
`TauCeti/Analysis/Convex/Extreme.lean`). 1.1 connects these to convex hulls of finite sets, 3.1
uses the facet and simplex statements, and neither proves them again.

Left to other roadmaps: ConvexAnalysisAndDuality 1.3 owns the Minkowski–Weyl theorem (bounded
polyhedra are the convex hulls of finite sets), which the pinned Tau Ceti proves
(`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`); 1.1 uses only the direction from
finite hulls to polyhedra, `Set.Finite.isConvexPolyhedron_convexHull`. LatticePointEnumeration
§5.1 asks, for polytopes in `ι → ℝ`, that the vertices of `convexHull ℝ s` lie in `s` and are
finite for finite `s`, and that `P = convexHull ℝ (Set.extremePoints ℝ P)` for every polytope. The
inclusion is Mathlib's `extremePoints_convexHull_subset`; finiteness and spanning are conclusions
of 1.1 for every finite-dimensional real normed space, `ι → ℝ` with `ι` finite included, and
LatticePointEnumeration §5.1 adds rationality to them. EulerianPosetsAndCdIndex
owns Eulerian posets and Dehn–Sommerville for Eulerian posets, and lists "the face lattices of
polytopes and the Euler relation (no face-lattice carrier is built)" as not treated there; 2.2
states that the face posets of polytopes satisfy its `IsEulerian`.

RandomTessellations §1.3 owns the Euler relation for polytopes in Euclidean space, as a prose
target, and its §3.1 averages it for `incidenceNumber_euler`; IntegralGeometryOfConvexBodies lists
the same relation under "Beyond this roadmap". 2.1 does not prove it again: it carries that
relation, by a linear equivalence with Euclidean space and the bijection between the faces
counted by `faceNumber` and the `k`-faces of RandomTessellations §1.1, to hulls of finite sets in
any finite-dimensional real normed space, and 2.2, 2.3 and 2.5 take it from 2.1.

DiscreteAndEuclideanGeometryDictionary §1.6 owns convex polygons in a Euclidean plane: their sides
and the boundary polygon listing the vertices in angular order about an interior point, and it
states that its sides are the facets (`IsFacet`) of a polytope of face dimension two here. 2.4
carries a polygon in an inner product space to the plane `vectorSpan ℝ P` by an affine isometry,
takes the cyclic listing and the sides from that section, and proves the identification of the
interior angles and the angle sum.

OrderAndChainPolytopes §1.1 asks to "prove full dimension `n`; the
irredundant order facets come from minimal/maximal coordinates and cover relations, and the chain
facets from coordinates and maximal chains", and notes that "equal vertex counts do not imply
equal face lattices"; it names no supplier for facets, dimension or face lattices. On `P → ℝ` these
are `IsFacet`, `faceDim` and order isomorphisms of `Face` here.

Not treated here: sufficiency in Steinitz's characterization of `f`-vectors of `3`-polytopes;
the upper bound theorem for polytopes that are not simplicial (it needs Klee's pulling reduction);
the lower bound theorem; the `g`-theorem; Balinski's theorem and the graphs of polytopes;
Steinitz's theorem on `3`-connected planar graphs; Gale diagrams; polar duality; lattice polytopes
and Ehrhart theory.

**Prior formalization.** The shared library PaperLib of google-deepmind/formal-papers (Apache-2.0,
commit `91adefe`) proves, without `sorry`: Minkowski–Weyl and the graded lattice with the diamond
property in `Combinatorics/Polytope/FaceLatticeFVector/PolytopeDehnSommerville.lean`
(`Combinatorics.PolytopeRigidity.vPolytope_iff_bounded_hPolytope`,
`Combinatorics.PolytopeRigidity.faceLattice_graded_diamondProperty`,
`Combinatorics.PolytopeRigidity.exists_face_between_of_faceRank_lt`), with Dehn–Sommerville for
Eulerian spheres (`Combinatorics.PolytopeRigidity.dehnSommerville_hVector_symm`); finiteness of
faces (`Convex.IsPolytope.finite_faces`, `Analysis/PolyhedralBanach/Polytope.lean`); vertex figures
(`Convex.vertexFigure_face_bijOn`, `Convex.isPolytope_vertexFigure`,
`Analysis/PolyhedralBanach/FaceFigure.lean`); cyclic polytopes are simplicial
(`Convex.isSimplicialPolytope_cyclicPolytope`, `Geometry/Convex/Polytope/CyclicPolytope.lean`); for
full-dimensional simplicial polytopes, that every set of vertices of a facet spans a face
(`Convex.IsSimplicialPolytope.isFace_convexHull_of_subset_extremePoints_of_isFacet`,
`Geometry/Convex/Polytope/BoundaryComplex.lean`); the Euler relation for polygons only (rank `3` in
its convention: `PaperLib.Combinatorics.Polytope.eval_neg_one_facePoly_of_rank_three`); an
asymptotic upper bound `O(n^⌊d/2⌋)` (`PaperLib.Convex.mcmullen_upperBound_euclidean`) and the
pulling step (`PaperLib.Convex.exists_isSimplicialPolytope_faceCount_ge`) in
`Geometry/Convex/Polytope/McMullenUpperBound/`; that the order complex of the proper faces is a
combinatorial sphere (`PaperLib.isCombinatorialSphere_faceOrderComplex_polytopeProperFaces`), from
which the face-number identity 2.1 is not derived there; McMullen's count of `h`-numbers by
restriction sets for abstract shelling orders
(`PreAbstractSimplicialComplex.IsShellingOrder.hNumber_ofFacets`,
`AlgebraicTopology/SimplicialComplex/Shellability.lean`), the combinatorial half of 3.4; and, in
`Combinatorics/SimplePolytope/GTheorem.lean`, the `g`-theorem for compact simple H-polytopes in
`ℝ^d` (`GeomHPolytope.billera_lee_stanley_g_theorem`,
`GeomHPolytope.IsCompactSimpleHPolytope.isMcMullenFVector`), which contains the Dehn–Sommerville
equations of 3.3. Through PaperLib's polar-duality bridge to boundary complexes of full-dimensional
simplicial polytopes in Euclidean space
(`AbstractSimplicialComplex.isPolytopalSphere_iff_exists_isCompactSimpleHPolytope`), the `g`-theorem
also yields 3.2 and the `h`-bound of 3.6 for such polytopes, after several translation steps that
PaperLib does not carry out. For convex polygons with nonempty interior in the Euclidean plane,
`ConvexBody.exists_strictlyPosConvex_polygon_of_isPolytope` and
`Polygon.IsStrictlyPosConvex.sum_double_curvature_eq_four_pi`
(`Geometry/EuclideanConeSurface/PlanarPolytopePolygon.lean`) together give the angle sum of 2.4,
with oriented polygon angles. The Descartes–Gauss–Bonnet identity
`PaperLib.Geometry.DiscreteDifferential.WhitneyFormGaussBonnet.descartesGaussBonnet_angleDefect_twoPiChi`
is for abstract triangulated surfaces with given corner angles, not Descartes' theorem for convex
polytopes. KitaKen1/kalai-three-pow-five (Apache-2.0, commit
`41deb21`), a proof repository for one theorem, proves the Euler–Poincaré relation for convex hulls
of finite sets in `EuclideanSpace ℝ (Fin d)` (`Kalai5.euler_poincare`,
`leanWithoutComparator/Kalai5/Euler/Euler.lean`); it is not a dependency of Tau Ceti.
facebookresearch/atlas-lean (commit `3641e5c`) proves finiteness and the vertex
description of faces (`MathlibExt.Geometry.Polytope.faces_finite`,
`MathlibExt.Geometry.Polytope.eq_convexHull_inter_of_mem_faces`,
`MathlibExt/Geometry/Polytope/Faces.lean`) and neighbourliness and Gale evenness of cyclic polytopes
(`MathlibExt.Geometry.Polytope.isExposed_cyclicPolytope_of_two_mul_card_le`,
`MathlibExt.Geometry.Polytope.isExposed_cyclicPolytope_iff_galeEvenness`,
`MathlibExt/Geometry/Polytope/GaleEvenness.lean`); the Euler–Poincaré relation, Steinitz's lemma and
the upper bound theorem are open statements there
(`WantedExt/Geometry/Polytope/FaceNumbersWanted.lean`). XTRose29/proof_arena (commit `77b6571`)
holds a contest solution proving Dehn–Sommerville for finite simplicial spheres
(`Submission.dehn_sommerville`, in `question_sets/dehn_sommerville/`). The Isabelle AFP entry
*Euler_Polyhedron_Formula* proves 2.1 in Isabelle/HOL.

**Relation to PaperLib.** PaperLib's faces of a polytope are exposed sets with a nonempty-face
dimension predicate, its simple polytopes are H-polytopes with independent active normals, and its
`h`-vectors live on abstract simplicial complexes. Here every notion is stated for convex hulls of
finite sets in a normed space of any dimension (not only full-dimensional ones), faces include `∅`
and `P`, face numbers are `Set.ncard` of sets of faces, and the simplicial statements 3.2 and 3.6
are proved for V-polytopes directly, without polarity. Two short definitions coincide in content
with PaperLib's, as the standard notions do: `faceRank` with
`Combinatorics.PolytopeRigidity.faceRank`, and the shelling condition of `IsShelling`, stated here
for facets of a polytope, with that of `PreAbstractSimplicialComplex.IsShellingOrder` for abstract
complexes.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Convex/Exposed.lean`: `IsExposed`
  (`B.Nonempty → ∃ l, B = {x ∈ A | ∀ y ∈ A, l y ≤ l x}`, so `∅` and `A` are exposed),
  `isExposed_empty`, `IsExposed.mono`, `IsExposed.inter`, `IsExposed.isExtreme`,
  `IsExposed.isCompact` (an exposed subset of a compact set is compact, in a Hausdorff space),
  `IsExposed.convex` (an exposed subset of a convex set is convex), `Set.exposedPoints`,
  `mem_exposedPoints_iff_exposed_singleton`, `exposedPoints_subset_extremePoints`.
- `Mathlib/Analysis/Convex/Intrinsic.lean`: `intrinsicInterior`, `intrinsicFrontier`,
  `Set.Nonempty.intrinsicInterior` (a nonempty convex set in a finite-dimensional real normed
  space has nonempty relative interior).
- `Mathlib/Analysis/Convex/Extreme.lean`: `Set.extremePoints`, `extremePoints_convexHull_subset`,
  `isExtreme_singleton` (`IsExtreme 𝕜 A {x} ↔ x ∈ A.extremePoints 𝕜`),
  `IsExtreme.extremePoints_eq` (`IsExtreme 𝕜 A B → B.extremePoints 𝕜 = B ∩ A.extremePoints 𝕜`).
- `Mathlib/Analysis/Convex/Basic.lean`: `convex_singleton`.
- `Mathlib/Analysis/Convex/Hull.lean`, `Mathlib/Analysis/Convex/Combination.lean`,
  `Mathlib/Analysis/Convex/Topology.lean`: `convexHull`, `convex_convexHull`, `convexHull_empty`,
  `LinearMap.image_convexHull`, `Convex.convexHull_eq`, `Set.Finite.isCompact_convexHull`.
- `Mathlib/Topology/Algebra/Module/FiniteDimension.lean`: `ContinuousLinearEquiv.ofFinrankEq`;
  `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `finrank_euclideanSpace_fin`;
  `Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Basic.lean`: `AffineMap.map_vectorSpan`;
  `Mathlib/LinearAlgebra/Dimension/Finrank.lean`: `LinearEquiv.finrank_map_eq`.
- `Mathlib/Analysis/LocallyConvex/Separation.lean`: `geometric_hahn_banach_point_closed`.
- `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`: `vectorSpan`, `vectorSpan_mono`,
  `AffineIndependent`, `AffineIndependent.finrank_vectorSpan`; `Submodule.finrank_mono`.
- `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`: `IncidenceAlgebra.mu`,
  `IncidenceAlgebra.mu_apply`, `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`;
  `Mathlib/Order/Grade.lean`: `GradeMinOrder`, `grade`.
- `Mathlib/Geometry/Euclidean/Triangle.lean`: `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
  `EuclideanGeometry.angle_add_angle_eq_of_sbtw_of_sameRay`;
  `Mathlib/Geometry/Euclidean/Angle/Unoriented/TriangleInequality.lean`:
  `EuclideanGeometry.angle_le_angle_add_angle`.
- `Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero`; `Nat.choose`, `Set.ncard`, `finsum`.

### From Tau Ceti

Used in 1.1, except where 3.1 is named.

- `TauCeti/Analysis/Convex/Polyhedron/Basic.lean`: `TauCeti.IsConvexPolyhedron s`, for `s` in a
  real vector space `E` with a topology:
  `∃ (n : ℕ) (g : Fin n → (E →ᴬ[ℝ] ℝ)), s = {x | ∀ i, g i x ≤ 0}`, a finite intersection
  of closed affine half-spaces.
- `TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean`:
  `Set.Finite.isConvexPolyhedron_convexHull`: in a finite-dimensional real vector space with a
  Hausdorff topology making it a topological additive group with continuous scalar
  multiplication, the convex hull of a finite set is a
  `TauCeti.IsConvexPolyhedron`.
- `TauCeti/Analysis/Convex/Polyhedron/Face.lean`, for `P` a `TauCeti.IsConvexPolyhedron` in a real
  vector space with a topology:
  `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`, `{F | IsExposed ℝ P F}.Finite`;
  `IsExtreme.isExposed_of_isConvexPolyhedron`, a convex `F` with `IsExtreme ℝ P F` satisfies
  `IsExposed ℝ P F`; `IsExposed.trans_of_isConvexPolyhedron`, `IsExposed ℝ P F` and
  `IsExposed ℝ F G` give `IsExposed ℝ P G` (the last also in 3.1).
- `TauCeti/Analysis/Convex/MinkowskiCaratheodory.lean`: `IsCompact.convexHull_extremePoints`: in a
  finite-dimensional real normed space, a compact convex `K` satisfies
  `convexHull ℝ (K.extremePoints ℝ) = K`.
- `TauCeti/Analysis/Convex/Polyhedron/Facet.lean` (3.1):
  `TauCeti.IsConvexPolyhedron.exists_facet_of_mem_intrinsicFrontier`: for a
  `TauCeti.IsConvexPolyhedron P` in a real vector space with a topology, with
  `vectorSpan ℝ P` finite-dimensional, every `x ∈ intrinsicFrontier ℝ P` lies in some `F` with
  `IsExposed ℝ P F` and `finrank ℝ (vectorSpan ℝ F) + 1 = finrank ℝ (vectorSpan ℝ P)`.
- `TauCeti/Analysis/Convex/Exposed.lean` (3.1), in a real vector space with a topology making
  addition and scalar multiplication continuous: `IsExposed.subset_intrinsicFrontier`,
  `IsExposed ℝ P F` and `F ≠ P` give `F ⊆ intrinsicFrontier ℝ P`;
  `IsExposed.eq_of_mem_intrinsicInterior`, `IsExposed ℝ P F` with a point of `F` in
  `intrinsicInterior ℝ P` gives `F = P`; and, with no continuity assumption,
  `IsExposed.inter_of_subset`, `IsExposed ℝ A F` and `Q ⊆ A` give `IsExposed ℝ Q (F ∩ Q)`.
- `TauCeti/Analysis/Convex/Extreme.lean` (3.1): `AffineIndependent.isExtreme_convexHull_inter`:
  for `s` affinely independent (over a linearly ordered field `𝕜`) and any `B`,
  `IsExtreme 𝕜 (convexHull 𝕜 s) (convexHull 𝕜 (s ∩ B))`.
- `TauCeti/Analysis/Convex/Polyhedron/Simplex.lean` (3.1):
  `AffineIndependent.isConvexPolyhedron_convexHull`: under the hypotheses of
  `Set.Finite.isConvexPolyhedron_convexHull`, the convex hull of an affinely independent set is a
  `TauCeti.IsConvexPolyhedron`.

### From TauCetiRoadmap.RandomTessellations

- §1.1 `faces K k`, for `K : Set (Eucl d)`: the `k`-faces of `K`, elements `F` of
  `TopologicalSpace.NonemptyCompacts (Eucl d)` with `IsExposed ℝ K F` and
  `Module.finrank ℝ (vectorSpan ℝ F) = k`. Used in 2.1.
- §1.3, the Euler relation for polytopes (a prose target there, Schneider–Weil (14.63)): for the
  convex hull `K` of a nonempty finite subset of `Eucl d`, with `j = finrank ℝ (vectorSpan ℝ K)`,
  the alternating sum `∑_{k ≤ j} (-1)^k` of the numbers of elements of `faces K k` is `1`. Used
  in 2.1.

### From TauCetiRoadmap.DiscreteAndEuclideanGeometryDictionary

- §1.6, convex polygons (prose definitions and API there), in a Euclidean plane, an affine space
  over a real inner product space of dimension `2`: a convex polygon is the convex hull `K` of a
  finite set with nonempty interior; its vertices are its extreme points, `n ≥ 3` of them; its
  sides are its exposed faces of dimension one. Sides: there are `n`, each the segment between two
  vertices, each vertex on exactly two, and `K` lies in one closed half-plane of the line of each
  side. Boundary polygon: listing the vertices in their angular order about an interior point gives
  a Mathlib `Polygon` whose edges are the sides. Used in 2.4.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

- Conventions (Eulerian), `IsEulerian P` for `[PartialOrder P] [Fintype P] [DecidableEq P]`
  `[LocallyFiniteOrder P] [BoundedOrder P] [GradeMinOrder ℕ P]`:
  `∀ s t : P, s ≤ t → mu ℤ s t = (-1) ^ (grade ℕ t - grade ℕ s)`. Restated verbatim in
  `Suggested.lean`, because a roadmap's module is not importable.
- 2.2 `dehnSommerville`: for `hP : IsEulerian P` and
  `hsimp : ∀ t : P, t ≠ ⊤ → Nonempty (Set.Icc (⊥ : P) t ≃o Finset (Fin (grade ℕ t)))`,
  the conclusion
  ```lean
  ∑ i ∈ range (grade ℕ (⊤ : P)), (#{t : P | grade ℕ t = i} : ℤ[X]) * (X - 1) ^ i =
    ∑ i ∈ range (grade ℕ (⊤ : P)),
      (-1) ^ (grade ℕ (⊤ : P) - 1 - i) * (#{t : P | grade ℕ t = i} : ℤ[X]) * X ^ i
  ```
  Used in 3.2.

## References

- [Z] G. M. Ziegler, *Discrete Geometry I*, preliminary lecture notes, FU Berlin, winter term
  2013/14, parts 1–9,
  `https://wikis.fu-berlin.de/download/attachments/528515139/Ziegler%20DiscGeo%20Lec%20Notes%20Parts%201-9.pdf`:
  Lemma 2.23,
  Propositions 2.25, 2.26, 2.30, 2.32, Corollary 2.27, Theorems 2.36, 2.43, Corollaries 2.44,
  2.45, Lemma 2.41, Corollary 3.59, Definition 3.77, Lemmas 3.89, 3.90.
- [BM] H. Bruggesser and P. Mani, *Shellable decompositions of cells and spheres*, Math. Scand. 29
  (1971) 197–205, `https://journals.msp.org/mscand/article/view/2310`: Lemma 2, Proposition 2 and
  its Corollary.
- [G] J. Gallier, *Notes on convex sets, polytopes, polyhedra, combinatorial topology, Voronoi
  diagrams and Delaunay triangulations*, `arXiv:0805.0292v1`: Theorems 7.4, 7.8, Corollary 7.5,
  Propositions 7.9, 7.10.
- [M] P. McMullen, *The maximum numbers of faces of a convex polytope*, Mathematika 17 (1970)
  179–184: pp. 181–183 (the `h`-numbers of neighbourly polytopes, the shelling count, and the proof
  of Lemma 3 for simplicial polytopes).
- [P] I. Pak, *Lectures on Discrete and Polyhedral Geometry*, author's manuscript (2009),
  `https://www.math.ucla.edu/~pak/geompol8.pdf`: Theorems 8.1 and 25.3.
