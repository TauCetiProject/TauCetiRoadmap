# Roadmap: Delaunay triangulations

**Summary.** A triangulation of a finite point set `V` in a real vector space is a geometric
simplicial complex whose vertices are exactly the points of `V` and whose underlying space is the
convex hull of `V`. A simplex with vertices in `V` is Delaunay when some sphere through its
vertices has no point of `V` strictly inside, and strongly Delaunay when no point of `V` other
than its own vertices lies inside or on that sphere. This roadmap builds the theory of Delaunay
triangulations: existence, the local criterion, Lawson's flip algorithm as a theorem about
sequences of triangulations, uniqueness for generic sets, and the angle optimality of planar
Delaunay triangulations.

Headline theorems:

- **Strongly Delaunay simplices are forced.** In any real inner product space, a strongly Delaunay
  set and a Delaunay set meet in the convex hull of their common points, and every Delaunay
  triangulation of `V` contains every nonempty, affinely independent, strongly Delaunay subset of
  `V`.
- **Existence of triangulations.** Every finite subset of a real normed space has a triangulation.
- **The Delaunay lemma.** For a triangulation of a finite set in a Euclidean plane, being Delaunay,
  having only Delaunay triangles, having only Delaunay edges, and having only locally Delaunay
  edges are equivalent.
- **Lawson flips.** In a Euclidean plane, an edge that is not locally Delaunay lies in two
  triangles forming a convex quadrilateral and can be flipped to a locally Delaunay edge; a
  sequence of such flips from a triangulation of `n` points has at most `n(n − 1)/2` steps.
  Consequently every finite set in a Euclidean plane has a Delaunay triangulation, and it is unique
  when no four of the points lie on a circle with no point of the set strictly inside.
- **Angle optimality.** List the angles of a planar triangulation in increasing order. A Lawson
  flip increases this angle vector lexicographically, so a triangulation with lexicographically
  largest angle vector is Delaunay, and when no four points lie on a common empty circle the
  Delaunay triangulation has a strictly larger angle vector than every other triangulation.

The roadmap rests on Mathlib's geometric simplicial complexes, spheres, convex hulls and Euclidean
angles, and on the carrier lemma, cones and gluing of simplicial complexes of the Tau Ceti
library. No other roadmap is a supplier.

Layer 1 treats empty spheres in any dimension: the lifting criterion and the two statements about
strongly Delaunay sets. Layer 2 treats triangulations: existence in any dimension, then in the
plane the Delaunay lemma, flips, termination, existence and uniqueness of Delaunay
triangulations. Layer 3 treats angles: the flip inequality and the optimality of the Delaunay
triangulation for the angle vector.

## Conventions

- **Carriers.** Points lie in a real vector space (0.1), a real inner product space `E` (the
  other definitions and Layer 1), a real normed space (2.1), or a Euclidean plane, written
  `Module.finrank ℝ E = 2` (the rest of Layers 2 and 3). `V : Finset E` is the point set; `‖v‖`
  is the norm and `⟪u, v⟫` the inner product.
- **Simplicial complexes** are Mathlib's `Geometry.SimplicialComplex ℝ E`: a set of nonempty
  finite sets (faces), each affinely independent, closed under nonempty subsets, any two meeting
  in the convex hull of their common points. Its `vertices` are the points `x` with `{x}` a face
  and its `space` is the union of the convex hulls of its faces. A triangle is a face with three
  points, an edge a face with two.
- **Triangulation (0.1).** `IsTriangulation T V` says `T.vertices = V` and
  `T.space = convexHull ℝ V`, every point of `V` being a vertex. For `V = ∅` this is the empty
  complex; for one point it is that vertex; when `V` lies on a line, the faces are the points and
  the segments between consecutive points, with no triangle. Every face of a triangulation of `V`
  is a subset of `V`, so `T` has finitely many faces.
- **Delaunay (0.2).** `IsDelaunay V σ` says `σ ⊆ V` and some `s : EuclideanGeometry.Sphere E`
  has every point of `σ` at distance `s.radius` from `s.center` while the open ball
  `Metric.ball s.center s.radius` contains no point of `V`. `IsStronglyDelaunay V σ` asks instead
  that every point of `V` in the closed ball belong to `σ`. A one-point set `{v}` with `v ∈ V` is
  strongly Delaunay (the sphere of radius `0` about `v`), and so is `∅` (a sphere of negative
  radius). In a Euclidean plane, the sphere of a triangle is its circumcircle, and for an edge it
  ranges over the circles through its two points.
- **Delaunay triangulation (0.3).** `IsDelaunayTriangulation T V` is a triangulation of `V` all of
  whose faces are Delaunay. In the plane this is equivalent to all triangles being Delaunay
  (2.2), the convention of the source.
- **Locally Delaunay (0.4).** `IsLocallyDelaunay T e` says that for any two distinct triangles
  `t₁`, `t₂` of `T` containing `e`, `e` is Delaunay with respect to the point set `t₁ ∪ t₂`. An
  edge of at most one triangle is locally Delaunay.
- **Flips (0.5).** `IsFlip T T' a b c d` says that `{a, b, c}` and `{a, b, d}` are triangles of `T`
  (three points each, `c ≠ d`) and that the faces of `T'` are those of `T` with `{a, b}`,
  `{a, b, c}`, `{a, b, d}` removed and `{c, d}`, `{a, c, d}`, `{b, c, d}` added. That `T'` is a
  simplicial complex is part of the statement. `IsLawsonFlip T T'` is a flip of an edge `{a, b}`
  that is not locally Delaunay in `T`.
- **Angles (0.6).** `∠ q p r` is Mathlib's `EuclideanGeometry.angle`, in `[0, π]`.
  `cornerAngle t p` is half the sum of `∠ q p r` over ordered pairs of distinct points `q`, `r` of
  `t` other than `p`; for a triangle `t = {p, q, r}` it is `∠ q p r`. `triangles V T` is the
  finite set of triangles of `T` with points in `V`, `angleMultiset V T` the multiset of the three
  corner angles of each of them, and `angleVector V T` that multiset sorted increasingly.
  Lexicographic comparison is `List.Lex (· < ·)` on lists of reals.
- **Pencil computation (proved here).** It is used in Layers 2 and 3. Let `a ≠ b` be points of a
  Euclidean plane, `m` their midpoint, `h = ‖a − m‖ > 0`, `u = (b − a)/‖b − a‖`, and `n` a unit
  vector orthogonal to `u`. Write `x − m = α u + σ(x) n`, so `σ(x) = ⟪x − m, n⟫`.
  (i) A sphere passes through `a` and `b` if and only if its centre is `c_t = m + t n` for some
  real `t` and its radius `r_t` satisfies `r_t ≥ 0` and `r_t² = h² + t²`; call it `C_t`. Indeed
  `‖a − c‖ = ‖b − c‖` puts `c` on the perpendicular bisector `m + ℝ n`, and
  `‖a − c_t‖² = h² + t²`.
  (ii) For every `x`, `‖x − c_t‖² − r_t² = ‖x − m‖² − h² − 2 t σ(x)`. So for `σ(x) ≠ 0`, with
  `φ(x) = (‖x − m‖² − h²)/(2 σ(x))`, this equals `2 σ(x) (φ(x) − t)`: a point with `σ(x) > 0` is
  strictly inside `C_t` exactly when `t > φ(x)` and on it exactly when `t = φ(x)`; a point with
  `σ(x) < 0` is strictly inside exactly when `t < φ(x)`. A point with `σ(x) = 0` is strictly
  inside `C_t` exactly when `‖x − m‖ < h`, for every `t`.
  (iii) For `σ(x) ≠ 0`, `cot ∠ a x b = φ(x)/h` if `σ(x) > 0` (and `−φ(x)/h` if `σ(x) < 0`).
  Indeed `a − x = (−h − α) u − σ(x) n` and `b − x = (h − α) u − σ(x) n`, so
  `⟪a − x, b − x⟫ = α² + σ(x)² − h² = ‖x − m‖² − h²`, and the determinant of the two vectors in
  the orthonormal basis `(u, n)` is `2 h σ(x)`. The angle `θ = ∠ a x b` lies in `(0, π)` and
  satisfies `cos θ ‖a − x‖ ‖b − x‖ = ⟪a − x, b − x⟫` and `sin θ ‖a − x‖ ‖b − x‖ = |2 h σ(x)|`
  (the identity `‖y‖²‖z‖² = ⟪y, z⟫² + det(y, z)²` in an orthonormal basis), whence the cotangent.
  Since `cot` is strictly decreasing on `(0, π)`, among points on the side `σ > 0` the angle
  `∠ a x b` is a strictly decreasing function of `φ(x)`.

## Layer 0: definitions

### 0.1 Triangulations of a finite point set

**Definition** (`IsTriangulation`). As in the conventions.

### 0.2 Delaunay and strongly Delaunay sets

**Definitions** (`IsDelaunay`, `IsStronglyDelaunay`). As in the conventions.

**Check.** The four points `(±1, 0)`, `(0, ±1)` form a strongly Delaunay set with respect to
themselves (unit circle, no other point), but not a face of any complex: they are affinely
dependent. Adding the centre `(0, 0)` makes the four-point set not Delaunay, since the only circle
through the four points has the centre strictly inside.

### 0.3 Delaunay triangulations

**Definition** (`IsDelaunayTriangulation`). As in the conventions.

### 0.4 Locally Delaunay edges

**Definition** (`IsLocallyDelaunay`). As in the conventions.

**Check.** Locally Delaunay is weaker than Delaunay. Let
`V = {(0, 0), (4, 0), (2, 3), (2, −3), (3/10, 1/2)}` and `T` the triangulation with triangles
`{(0,0), (4,0), (2,3)}`, `{(0,0), (4,0), (2,−3)}`, `{(0,0), (3/10,1/2), (2,3)}`. The circles
through `e = {(0, 0), (4, 0)}` have centre `(2, t)` and radius `√(4 + t²)`. The point `(2, 3)` is
strictly inside exactly when `t > 5/6`, the point `(2, −3)` exactly when `t < −5/6`, and
`(3/10, 1/2)` exactly when `t > −43/50`. The circle with `t = 0` shows that `e` is locally
Delaunay in `T`; since `−43/50 < −5/6`, every circle through `e` has a point of `V` strictly inside,
so `e` is not Delaunay.

### 0.5 Flips

**Definitions** (`IsFlip`, `IsLawsonFlip`). As in the conventions.

### 0.6 Angle vectors

**Definitions** (`cornerAngle`, `triangles`, `angleMultiset`, `angleVector`). As in the
conventions.

**Check.** For the triangle `t = {(0, 0), (1, 0), (0, 1)}`, `cornerAngle t (0, 0) = π/2`: the two
ordered pairs give `∠ (1,0) (0,0) (0,1) = ∠ (0,1) (0,0) (1,0) = π/2`, and half their sum is
`π/2`. The angle vector of the triangulation of the unit square by the diagonal from `(0, 0)` to
`(1, 1)` is `[π/4, π/4, π/4, π/4, π/2, π/2]`.

### Examples

- `V = {(0,0), (1,0), (1,1), (0,1)}`: two triangulations, one for each diagonal. Both are
  Delaunay (the circle through the four corners is empty) and have the same angle vector.
- `V = {(0,0), (2,0), (2,2), (0,2), (1,1)}`: the only triangulation is the fan of four right
  isosceles triangles at the centre; it is Delaunay.

### Dependencies

Mathlib `Geometry.SimplicialComplex`, `EuclideanGeometry.Sphere`, `EuclideanGeometry.angle`,
`Multiset.sort`, `List.Lex`.

## Layer 1: empty spheres in any dimension

### 1.1 The lifting criterion

**Theorem** (`isDelaunay_iff_exists_affineMap`, `isStronglyDelaunay_iff_exists_affineMap`). The set
`σ` is Delaunay with respect to `V` if and only if `σ ⊆ V` and some affine map
`L : E →ᵃ[ℝ] ℝ` has `L v = ‖v‖²` for `v ∈ σ` and `L v ≤ ‖v‖²` for `v ∈ V`. It is strongly
Delaunay if and only if moreover `L v < ‖v‖²` can be required for `v ∈ V \ σ`. No dimension
hypothesis is needed.

In words: the graph of `L` is a hyperplane in `E × ℝ` through the lifted points `(v, ‖v‖²)` of
`σ` with all lifted points of `V` on or above it.

*Needs:* Mathlib `InnerProductSpace.toDual`, `FiniteDimensional.complete`,
`FiniteDimensional.span_finset`, `LinearMap.toContinuousLinearMap`.

*Route (proved here).* If `σ = ∅` both sides hold: on the left take the sphere of radius `0`
(for the strong form, radius `−1`, whose closed ball is empty), on the right the constant `−1`.
Let `σ` be nonempty. For a centre `c` and `r ≥ 0` put `L(x) = 2⟪c, x⟫ − ‖c‖² + r²`; then
`‖x‖² − L(x) = ‖x − c‖² − r²`. (⇒) Take the sphere `(c, r)` of `IsDelaunay`; `r` is the distance
from `c` to a point of `σ`, so `r ≥ 0`. On `σ` the difference is `0`; at `v ∈ V`, `v` is not in
the open ball, so `‖v − c‖ ≥ r ≥ 0` and the difference is `≥ 0`. (⇐) Write `L = ℓ + β` with `ℓ`
linear. The span `W` of `V` is finite-dimensional, hence complete, and `ℓ` restricted to `W` is
continuous (`LinearMap.toContinuousLinearMap`), so `ℓ = ⟪a, ·⟫` on `W` for some `a ∈ W`
(`InnerProductSpace.toDual` on `W`). Put `c = a/2`; then `‖x‖² − L(x) = ‖x − c‖² − (β + ‖c‖²)`
for `x ∈ W`, in particular on `V`. At a point
`p ∈ σ` the left side is `0`, so `β + ‖c‖² = ‖p − c‖²`; put `r = ‖p − c‖`. Every point of `σ` is
then at distance `r` from `c`, and a point of `V` has `‖v − c‖² ≥ r²`, so it is not in the open
ball. The strong form is the same computation with strict inequalities: a point of `V` in the
closed ball has `‖v‖² − L(v) ≤ 0`, hence lies in `σ`.

**Check.** For `V` the corners of the unit square and `σ` a diagonal `{(0,0), (1,1)}`,
`L(x, y) = x + y` agrees with `x² + y²` at both ends and equals it at `(1,0)` and `(0,1)`: `σ` is
Delaunay. No affine `L` lies strictly below at `(1,0)` and `(0,1)` while agreeing at the ends,
since `L(1,0) + L(0,1) = L(0,0) + L(1,1) = 2` is forced; so `σ` is not strongly Delaunay.

### 1.2 Strongly Delaunay meets Delaunay in a common face

**Theorem** (`convexHull_inter_convexHull_of_isStronglyDelaunay`). If `σ` is strongly Delaunay and
`τ` is Delaunay with respect to `V`, then
`convexHull σ ∩ convexHull τ = convexHull (σ ∩ τ)`.

No dimension or independence hypothesis is needed.

*Needs:* Mathlib `convexHull_mono`, `Finset.centerMass_mem_convexHull`.

*Route (proved here; the source proves the planar case with circles).* If `σ` or `τ` is empty both
sides are empty. Otherwise let `(c₁, r₁)` be the sphere of `σ` and `(c₂, r₂)` that of `τ`; both
radii are distances to points, so `r₁, r₂ ≥ 0`. Put
`f(x) = (‖x − c₁‖² − r₁²) − (‖x − c₂‖² − r₂²)`, an affine function of `x`. For `v ∈ σ`:
`‖v − c₁‖ = r₁`, and `v ∈ V` is not in the open ball of `τ`'s sphere, so `‖v − c₂‖ ≥ r₂`;
hence `f(v) ≤ 0`. For `w ∈ τ`: `‖w − c₂‖ = r₂`, and `w ∈ V`; if `w ∉ σ` then `w` is outside the
closed ball of `σ`'s sphere, so `‖w − c₁‖ > r₁ ≥ 0` and `f(w) > 0`; if `w ∈ σ` then `f(w) = 0`.
So `f ≤ 0` on `conv σ` and `f ≥ 0` on `conv τ`, and a common point `y` has `f(y) = 0`. Write
`y = ∑_{w ∈ τ} λ_w w` with `λ ≥ 0`, `∑ λ = 1`; then `0 = f(y) = ∑ λ_w f(w)`, a sum of nonnegative
terms, so `λ_w = 0` whenever `f(w) > 0`, that is whenever `w ∉ σ`. Hence `y ∈ conv(σ ∩ τ)`. The
reverse inclusion is monotonicity of the convex hull.

**Check.** The strong hypothesis cannot be weakened to Delaunay: for the four corners of the unit
square, the two diagonal triangles `{(0,0), (1,0), (1,1)}` and `{(0,0), (1,0), (0,1)}` are both
Delaunay, and their hulls meet in the triangle with vertices `(0,0)`, `(1,0)`, `(1/2, 1/2)`, not
in the hull of their common points `(0,0)`, `(1,0)`.

### 1.3 Delaunay triangulations contain the strongly Delaunay simplices

**Theorem** (`mem_faces_of_isStronglyDelaunay`). If `T` is a Delaunay triangulation of `V` and
`σ` is a nonempty, affinely independent, strongly Delaunay set with respect to `V`, then `σ` is a
face of `T`. (Any dimension.)

*Needs:* §1.2; Mathlib `Finset.centroid_mem_convexHull`,
`AffineIndependent.eq_of_sum_eq_sum_subtype`, `Geometry.SimplicialComplex.mem_space_iff`,
`Geometry.SimplicialComplex.down_closed`.

*Route (Shewchuk, Theorem 10; proved here in this form).* Let `p` be the centroid of `σ`. It lies
in `conv σ ⊆ conv V = T.space` (`σ ⊆ V`), so `p ∈ conv τ` for a face `τ` of `T`, which is
Delaunay. By §1.2, `p ∈ conv(σ ∩ τ)`: `p = ∑_{v ∈ σ ∩ τ} μ_v v` with `μ ≥ 0` and `∑ μ = 1`.
Extending `μ` by `0` on `σ \ τ` and comparing with `p = ∑_{v ∈ σ} v/#σ`, uniqueness of affine
weights on the independent set `σ` gives `μ_v = 1/#σ > 0` for every `v ∈ σ`, so `σ ⊆ τ`, and
`σ ∈ T.faces` by downward closure.

**Check.** Both side conditions are needed. The four corners of the unit square are strongly
Delaunay with respect to themselves but affinely dependent, and no face of any triangulation.
The empty set is strongly Delaunay but is never a face.

### Examples

- `V` the corners of the unit square: no diagonal is strongly Delaunay (every circle through a
  diagonal's endpoints has one of the other two corners inside or on it), the four sides are
  strongly Delaunay and lie in both Delaunay triangulations.
- In `ℝ³`, the four vertices of a regular tetrahedron together with its centre: the circumsphere
  of the tetrahedron contains the centre, and the tetrahedron is not Delaunay.

### Dependencies

Mathlib convex hulls, affine independence, simplicial complexes; Riesz representation on a
finite-dimensional span in 1.1.

## Layer 2: triangulations and flips

### 2.1 Existence of triangulations

**Theorem** (`exists_isTriangulation`). Every finite subset `V` of a real normed space has a
triangulation.

*Needs:* Tau Ceti `Geometry.SimplicialComplex.existsUnique_mem_intrinsicInterior`,
`Geometry.SimplicialComplex.IsConeApex`, `Geometry.SimplicialComplex.cone`,
`Geometry.SimplicialComplex.space_cone`, `Geometry.SimplicialComplex.vertices_cone`,
`Geometry.SimplicialComplex.glue`, `Geometry.SimplicialComplex.mem_glue_faces`,
`Geometry.SimplicialComplex.space_glue`, `Geometry.SimplicialComplex.vertices_glue`; Mathlib
`IsCompact.extremePoints_nonempty`, `Set.Finite.isCompact_convexHull`,
`extremePoints_convexHull_subset`, `Convex.mem_extremePoints_iff_convex_sdiff`, `convexHull_insert`.

*Route (proved here: the placing construction; Shewchuk §2.1 builds the special case of points
placed in lexicographic order).* Induction on `#V`; for `V = ∅` take the empty complex. Otherwise
the compact convex set `conv V` has an extreme point `p`, which lies in `V`. Put `V' = V \ {p}` and
`C = conv V'`. Since `conv V \ {p}` is convex and contains `V'`, `p ∉ C`. Let `T` triangulate `V'`.

(a) *Hit points.* Call `x ∈ C` visible if the segment `[p, x]` meets `C` only in `x`, and call a
face `σ` of `T` visible if all points of `conv σ` are. Let `V' ≠ ∅` and `y ∈ conv V \ C`. As
`conv V` is the union of the segments from `p` to points `c ∈ C` (`convexHull_insert`),
`y = (1 − t) p + t c` with `t ∈ [0, 1)`. The set of `s ∈ [0, 1]` with `(1 − s) p + s c ∈ C` is
closed (as `C` is compact), contains `1`, and misses `0`; its least element `s*` gives a visible
point `x = (1 − s*) p + s* c`, and `t < s*` (otherwise `y` lies in `[x, c] ⊆ C`), so
`y ∈ [p, x]`.

(b) *Visibility spreads over a face.* Let `x` be visible and in the relative interior of `conv σ`,
`σ ∈ T.faces`, and let `x' ∈ conv σ`, `x' ≠ x`. Suppose `z = (1 − u) p + u x' ∈ C` with
`0 < u < 1` (`u = 0` is impossible as `p ∉ C`). For small `δ > 0`, `w = x + δ(x − x') ∈ conv σ`,
and `x = λ x' + (1 − λ) w` with `λ = δ/(1 + δ)`. With `α = u/(λ + (1 − λ) u)`, which lies in
`(0, 1)` because `λ(1 − u) > 0`, and `β = α(1 − λ)`, one checks
`(1 − α) p + α x = (1 − β) z + β w` by comparing the coefficients of `p`, `x'`, `w`. This point
lies in `[z, w] ⊆ C` and in `[p, x]` minus `{x}`, contradicting the visibility of `x`. So every
point of `conv σ` is visible and `σ` is visible.

(c) *The visible subcomplex and its cone.* A nonempty subset of a visible face is visible, so the
visible faces of `T` are the faces of a simplicial complex `T_vis` (the axioms are inherited from
`T`), whose space consists of visible points and lies in `C`. Hence `p` is a cone apex for `T_vis`
(Tau Ceti `Geometry.SimplicialComplex.IsConeApex`): `p ∉ C`, and a segment from `p` to a point `x`
of the space of `T_vis` meets that space only in `x`. Tau Ceti's cone
(`Geometry.SimplicialComplex.cone`) is a simplicial complex whose faces are the visible faces, the
sets `insert p σ` for visible `σ`, and `{p}`; its space is `p` together with the segments from `p`
to the points of the space of `T_vis` (`Geometry.SimplicialComplex.space_cone`), and its vertices
are `p` and the vertices of `T_vis` (`Geometry.SimplicialComplex.vertices_cone`). For a visible
face `σ`, `conv(insert p σ)` is the union of the segments `[p, x]`, `x ∈ conv σ`, so it meets `C`
exactly in `conv σ`, by visibility.

(d) *Gluing.* Glue `T` and the cone (Tau Ceti `Geometry.SimplicialComplex.glue`). Its hypothesis
is that a face of either complex and a face of either complex meet in the hull of their common
points. Within one complex this holds. For a face `ρ` of `T` and a face `s` of the cone: if
`p ∉ s`, then `s` is a face of `T`; if `s = insert p σ` with `σ` visible, then
`conv s ∩ conv ρ ⊆ conv s ∩ C = conv σ`, so it lies in
`conv σ ∩ conv ρ ⊆ conv(σ ∩ ρ) = conv(s ∩ ρ)` (as `p ∉ ρ`); if `s = {p}`, the intersection is
empty as `p ∉ C`. Call the glued complex `T'`: its faces are those of `T` and of the cone
(`Geometry.SimplicialComplex.mem_glue_faces`), its space is the union of the two spaces
(`Geometry.SimplicialComplex.space_glue`) and its vertices are `V' ∪ {p} = V`
(`Geometry.SimplicialComplex.vertices_glue`). Space: every face of `T'` has its points in `V`, so
`T'.space ⊆ conv V`. Conversely `C = T.space`, `p` is in the space of the cone, and for
`y ∈ conv V \ C` with `y ≠ p` (so `V' ≠ ∅`) take the visible point `x` of (a); by the Tau Ceti
carrier lemma `x` lies in the relative interior of `conv σ` for a face `σ` of `T`, which is visible
by (b), so `x` is in the space of `T_vis` and `y ∈ [p, x]` is in the space of the cone. (If
`V' = ∅`, `T` and `T_vis` are empty and `T'` has the single face `{p}`.)

**Check.** For three collinear points `(0,0)`, `(1,0)`, `(2,0)` the triangulation consists of the
three points and the two segments `{(0,0),(1,0)}`, `{(1,0),(2,0)}`; the segment from `(0,0)` to
`(2,0)` cannot be a face, since it meets the face `{(1,0)}` in `(1,0)`, which is not in the hull of
their (empty) set of common points.

### 2.2 The Delaunay lemma

**Theorem** (`isDelaunayTriangulation_tfae`). Let `E` be a Euclidean plane and `T` a triangulation
of `V`. The following are equivalent: (A) `T` is a Delaunay triangulation; (B) every triangle of
`T` is Delaunay; (C) every edge of `T` is Delaunay; (D) every edge of `T` is locally Delaunay.

*Needs:* Mathlib `Geometry.SimplicialComplex.convexHull_inter_convexHull`,
`interior_convexHull_nonempty_iff_affineSpan_eq_top`,
`EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two`.

*Route (Shewchuk, Theorem 3, with the step of his Figure 2.8(b) proved by the pencil
computation).* Three facts about `T` are used throughout.

(F1) *Points of `V` in a face are its vertices.* If `v ∈ V ∩ conv ρ` then, as `{v}` is a face,
`v ∈ conv({v} ∩ ρ)`, so `v ∈ ρ`. Likewise a point in the relative interior of `conv ρ` lies in the
hull of another face `ρ'` only if `ρ ⊆ ρ'` (the argument of §1.3).

(F2) *Collinear `V`.* If `V` lies on a line, `T` has no triangle, and an edge `{a, b}` has no point
of `V` strictly between `a` and `b` (F1). The circle with centre the midpoint and radius
`‖a − b‖/2` passes through `a`, `b` and has every other point of the line outside the segment
strictly outside. So all four statements hold (vertices are always Delaunay).

(F3) *Purity.* If `V` is not on a line, every face lies in a triangle, and an edge lies in at most
two triangles, which lie on opposite sides of its line. For the first: `conv V` has nonempty
interior. Take `x` in the relative interior of a face `ρ` with at most two points. If no triangle
contained `x`, some disc `B(x, ε)` would miss all triangles; `B(x, ε) ∩ conv V` contains a small
disc, and a small circle inside it meets each of the finitely many lines through edges in at most
two points, so it has a point in no face at all, contradicting `T.space = conv V`. So `x ∈ conv τ`
for a triangle `τ`, and `ρ ⊆ τ` by (F1). For the second: two triangles `{a, b, z}`,
`{a, b, z'}` with `z`, `z'` on the same side of line `ab` both contain the points `m + ε n` near
the midpoint `m` of `ab` (`n` pointing to that side, `ε` small), which are not in `conv{a, b}`.

(F2) settles collinear `V`; let `V` not lie on a line. (A) ⇒ (B) is immediate. (B) ⇒ (C): by
(F3) an edge lies in a triangle, and the triangle's sphere is a sphere through the edge.
(C) ⇒ (D): a sphere whose open ball misses `V` misses `t₁ ∪ t₂ ⊆ V`.

(D) ⇒ (B). Assume (D), `V` not on a line, and a triangle `τ₀` that is not Delaunay. Its sphere is
its circumcircle (three non-collinear points lie on only one circle,
`EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two`), and some `v ∈ V` is strictly
inside it. By (F1) `v ∉ conv τ₀`, so some edge `e₁` of `τ₀` has `v` strictly on the side of its
line opposite the third point of `τ₀` (a point weakly on the inner side of all three edge lines
lies in the closed triangle). Let `y₁` be the midpoint of `e₁`; the segment `[y₁, v]` lies in the
open disc, and if it
contains points of `V` other than `v`, replace `v` by the one nearest to `y₁`; now no point of `V`
lies strictly between `y₁` and `v`. We build triangles `τ₀, τ₁, …` with edges `e_i ⊆ τ_{i−1}` and
points `y_i` in the relative interior of `e_i`, moving along `[y₁, v]` towards `v`, keeping the
condition `H(i)`: `v` is strictly inside the circumcircle of `τ_{i−1}`, and strictly on the side
of the line of `e_i` opposite the third point of `τ_{i−1}`.

*Step.* Points `y_i + ε (v − y_i)` for small `ε > 0` lie in `conv V` and strictly beyond the line
of `e_i`. They lie in faces of `T`; not in an edge, since an edge containing such points for
arbitrarily small `ε` would contain `y_i` and meet `e_i` in the single point `y_i`, which is not a
vertex. So a triangle `τ_i ≠ τ_{i−1}` contains `y_i` and, by (F1), `e_i`; its third point `w_i`
lies on `v`'s side. Apply the pencil computation to the chord `e_i`, with `n` pointing to `v`'s
side. Let `t_{i−1}` and `t_i` be the parameters of the circumcircles of `τ_{i−1}` and `τ_i`, and
`u` the third point of `τ_{i−1}` (`σ(u) < 0`), so `t_{i−1} = φ(u)` and `t_i = φ(w_i)`. As `e_i`
is locally Delaunay, some `C_{t*}` has neither `u` nor `w_i` strictly inside: `t* ≥ φ(u)` and
`t* ≤ φ(w_i)`. So `t_{i−1} ≤ t_i`. By `H(i)`, `φ(v) < t_{i−1} ≤ t_i`, so `v` is strictly inside the
circumcircle of `τ_i`. If `w_i = v` this is false (`v` is on that circle), a contradiction.
Otherwise `v ∉ conv τ_i` (F1), and the segment from `y_i` to `v` leaves `conv τ_i` at a point
`y_{i+1}` of one of the other two edges `e_{i+1}`; it is not a point of `V` (no point of `V` lies
strictly between `y₁` and `v`, and the segment is strictly beyond `e_i`'s line after `y_i`), so it
is in the relative interior of `e_{i+1}`. The point `v` is not on the line of `e_{i+1}` (else
`y_i` would be too, and `y_i` would lie in `e_i ∩ e_{i+1}`, a vertex), so it is strictly beyond
it, and `H(i + 1)` holds.

The `y_i` move strictly towards `v` and the pieces `[y_i, y_{i+1}] = [y₁, v] ∩ conv τ_i` overlap
in at most a point, so the `τ_i` are distinct; `T` has finitely many triangles, so the
construction stops, which happens only through the contradiction. Hence (B).

(B) ⇒ (A): every face lies in a triangle (F3), and a sphere through a triangle passes through
its subsets. (D) ⇒ (A) is (D) ⇒ (B) ⇒ (A).

**Check.** On `V = {(0,0), (4,0), (2,1), (2,−1), (2,3)}`, the triangulation with triangles
`{(0,0),(4,0),(2,1)}`, `{(0,0),(4,0),(2,−1)}`, `{(0,0),(2,1),(2,3)}`, `{(4,0),(2,1),(2,3)}` has the
edge `{(0,0),(4,0)}` not locally Delaunay, and the triangle `{(0,0),(4,0),(2,1)}` (circumcentre
`(2, −3/2)`, radius `5/2`) has `(2, −1)` strictly inside: (B) and (D) fail together.

### 2.3 The flip lemma

**Theorem** (`exists_isFlip_of_not_isLocallyDelaunay`). Let `E` be a Euclidean plane, `T` a
triangulation of `V`, `{a, b, c}` and `{a, b, d}` triangles of `T` with `c ≠ d`, and suppose
`{a, b}` is not locally Delaunay. Then some `T'` satisfies `IsFlip T T' a b c d`, is a
triangulation of `V`, and has `{c, d}` locally Delaunay.

*Needs:* §2.2 (facts F1, F3); Mathlib `Geometry.SimplicialComplex.convexHull_inter_convexHull`.

*Route (Shewchuk, Lemma 4, with the convexity and complex conditions written out).* By (F3) `c`
and `d` are on opposite sides of the line `ab` and `{a, b, c}`, `{a, b, d}` are the only triangles
containing `{a, b}`. If `d` were not strictly inside the circumcircle `C` of `{a, b, c}`, then `C`
would witness that `{a, b}` is locally Delaunay; so `d` is strictly inside `C` (centre `O`,
radius `r`). The segment `[c, d]` minus `c` lies in the open disc, and it crosses the line `ab`
(opposite sides) in a point `x` of the open disc on that line, that is of the open segment
`(a, b)` (pencil computation (ii)); `x` is also in the open segment `(c, d)`. Hence:

- the triangles `{a, c, d}` and `{b, c, d}` are affinely independent (if `a` were on the line
  `cd = xd`, that line would be the line `ab`, containing `d`);
- `conv{a,b,c} ∪ conv{a,b,d} = conv{a,c,d} ∪ conv{b,c,d}`: cutting each triangle at `x` gives
  `conv{a,c,d} = conv{a,c,x} ∪ conv{a,x,d}` with `conv{a,c,x} ⊆ conv{a,b,c}` and
  `conv{a,x,d} ⊆ conv{a,b,d}`, similarly for `{b,c,d}` and in the other direction;
- `conv{a,c,d} ∩ conv{b,c,d} = conv{c,d}`, as `a` and `b` lie strictly on opposite sides of the
  line `cd`;
- for a face `ρ` of `T` other than the three removed ones, `ρ ⊉ {a, b}` (F3), so
  `conv ρ ∩ conv{a,b,c}` is the hull of `ρ ∩ {a,b,c}`, one of `∅`, `{a}`, `{b}`, `{c}`, `{a,c}`,
  `{b,c}`, and similarly with `d`. Intersecting with `conv{a,c,d}` (the segment `[b, c]` meets it
  only in `c`, and `[b, d]` only in `d`) leaves a subset of `conv(ρ ∩ {a,c,d})`; similarly for
  `{b,c,d}`. The new edge `{c, d}` is not a face of `T`, since `conv{c,d} ∩ conv{a,b} ∋ x` while
  `{c,d} ∩ {a,b} = ∅`.

So the faces of `IsFlip` form a simplicial complex `T'` (downward closed: the new triangles' edges
other than `{c, d}` are edges of the old ones) with the same vertices and the same space. Its only
triangles containing `{c, d}` are `{a,c,d}` and `{b,c,d}`. Put
`λ = ‖d − c‖²/(2⟪d − c, O − c⟫)`. From `‖d − O‖ < r = ‖c − O‖` follows
`2⟪d − c, O − c⟫ > ‖d − c‖² > 0`, so `0 < λ < 1`. The sphere with centre `O' = c + λ(O − c)` and
radius `λ r` passes through `c` and, by expanding `‖d − O'‖²`, through `d`; and for `a` on `C`,
`‖a − O'‖ ≥ ‖a − O‖ − ‖O − O'‖ = r − (1 − λ) r = λ r`, so `a` and likewise `b` are not strictly
inside it. Hence `{c, d}` is locally Delaunay in `T'`.

### 2.4 Lawson flips terminate

**Theorem** (`lawsonFlip_chain_length_le`). In a Euclidean plane, if `T 0` is a triangulation of
`V` and `T (i + 1)` arises from `T i` by a Lawson flip for every `i < m`, then
`m ≤ (#V).choose 2`.

*Needs:* §2.3, §1.1.

*Route (Shewchuk, Theorem 5, with the lifted triangulation written as a function).* By §2.3 and
induction every `T i` with `i ≤ m` is a triangulation of `V` (the complex of `IsFlip` is
determined by its faces, `Geometry.SimplicialComplex.ext`). For a triangulation `T` of `V` define
`g_T : conv V → ℝ` by `g_T(y) = ∑_{v ∈ ρ} λ_v ‖v‖²`, where `y = ∑ λ_v v` is the barycentric
expression of `y` in a face `ρ` containing it; this does not depend on `ρ`, since two such faces
meet in the hull of their common points and barycentric coordinates in an independent set are
unique. Let `T'` arise from `T` by flipping `{a, b}` with apexes `c`, `d`, and let `x` be the
crossing point of 2.3, `x = (1 − s) a + s b = (1 − u) c + u d` with `s, u ∈ (0, 1)`.

Let `L` be the affine function equal to `‖·‖²` at `a`, `b`, `c` (the computation of §1.1 with
the circumcircle `(O, r)`: `L(y) = 2⟪O, y⟫ − ‖O‖² + r²`), so `‖d‖² < L(d)` as `d` is strictly
inside. Let `M` be the affine function equal to `‖·‖²` at `a`, `b`, `d`. Then `M − L` vanishes on
the line `ab`, is negative at `d`, hence positive on `c`'s side. On `Q = conv{a,b,c} ∪ conv{a,b,d}`
the function `g_T` equals `L` on the first triangle, where `L ≤ M`, and `M` on the second, where
`M ≤ L`: `g_T = min(L, M)` on `Q`, a concave function. On `conv{a,c,d}`, `g_{T'}` is the affine
function with the values `‖a‖², ‖c‖², ‖d‖²`, which are the values of `g_T` at those points; by
concavity `g_T ≥ g_{T'}` there, and likewise on `conv{b,c,d}`. Off `Q` the two functions agree
(the face of a point outside `Q` is not removed). At `x`:
`g_{T'}(x) = (1 − u)‖c‖² + u‖d‖² < (1 − u) L(c) + u L(d) = L(x) = g_T(x)`.

So `g_{T 0} ≥ g_{T 1} ≥ ⋯` pointwise. Let `e_i` be the edge removed at step `i` and `x_i` its
crossing point. If `e_i = e_j` with `i < j`, then `e_j` is an edge of `T j`, so on it `g_{T j}`
is the linear interpolation of the end values, which is also `g_{T i}` there; at `x_i`,
`g_{T j}(x_i) ≤ g_{T (i+1)}(x_i) < g_{T i}(x_i) = g_{T j}(x_i)`, a contradiction. So the `m`
removed edges are distinct two-point subsets of `V`.

**Check.** On `V = {(0,0), (4,0), (5,3), (2,5), (−1,3)}`, a convex pentagon with five
triangulations, the longest sequence of Lawson flips has two steps, below `(5).choose 2 = 10`.

### 2.5 Existence of Delaunay triangulations

**Theorem** (`exists_isDelaunayTriangulation`). Every finite subset of a Euclidean plane has a
Delaunay triangulation.

*Needs:* §§2.1–2.4.

*Route (Shewchuk, Corollary 6).* Start from a triangulation (2.1). As long as some edge `e` is not
locally Delaunay, two distinct triangles contain it, of the form `insert c e` and `insert d e` with
`c ≠ d`, and 2.3 gives a Lawson flip to a triangulation. By 2.4 this stops after at most
`(#V).choose 2` flips, at a triangulation all of whose edges are locally Delaunay, which is
Delaunay by 2.2.

### 2.6 Uniqueness for points without four on an empty circle

**Theorem** (`eq_of_isDelaunayTriangulation`). In a Euclidean plane, if no four-point subset of `V`
is Delaunay with respect to `V`, then any two Delaunay triangulations of `V` are equal.

*Needs:* §1.3; Mathlib `EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two`,
`Geometry.SimplicialComplex.ext`.

*Route (Shewchuk, Corollary 11; the case of edges proved here).* Every face `ρ` of a Delaunay
triangulation `T₁` is Delaunay, nonempty and affinely independent, with at most three points; we
show it is strongly Delaunay, and then `ρ ∈ T₂.faces` by 1.3, so by symmetry the faces agree. A
vertex is strongly Delaunay. A triangle's sphere is its circumcircle; a further point of `V` on it
would make four points of `V` on an empty circle. For an edge `{a, b}` with empty circle `C_{t₀}`
(pencil computation), at most one point `w` of `V \ {a, b}` lies on `C_{t₀}`, by the hypothesis,
and it is off the line `ab` (a line meets a circle in at most two points). Take `n` pointing to
`w`'s side and `t = t₀ − ε`. Then `w` (with `σ(w) > 0`, `φ(w) = t₀ > t`) is strictly outside
`C_t`; points of `V` on the line `ab` other than `a`, `b` are outside `[a, b]` (they were not
strictly inside `C_{t₀}`) and so strictly outside every `C_t`; the finitely many other points were
strictly outside `C_{t₀}` and stay so for small `ε`, as `‖x − c_t‖² − r_t²` is continuous in `t`.
So `C_t` shows that `{a, b}` is strongly Delaunay.

**Check.** The hypothesis is needed: for the corners of the unit square the four-point set is
Delaunay and both diagonal triangulations are Delaunay. For `V` the square with its centre the
hypothesis holds (the only circle through the four corners has the centre inside, and a
four-point subset containing the centre contains two opposite corners, collinear with the centre,
so it lies on no circle) and the Delaunay triangulation is the fan.

### Examples

- Six points on the unit circle, `(±1, 0)`, `(0, ±1)`, `±(3/5, 4/5)`: all fourteen triangulations
  are Delaunay.
- In the triangulation of the check of 2.2, one Lawson flip of `{(0,0),(4,0)}` gives the Delaunay
  triangulation of that set.

### Dependencies

§2.1 uses Layer 0 and the Tau Ceti carrier lemma, cones and gluing; §§2.2–2.6 use §2.1, Layer 1
(2.4 uses §1.1, 2.6 uses §1.3) and the pencil computation.

## Layer 3: the angle optimality of Delaunay triangulations

### 3.1 A Lawson flip raises the smallest angle

**Theorem** (`exists_lt_cornerAngle_of_isFlip`). In a Euclidean plane, let `T` triangulate `V`,
`IsFlip T T' a b c d`, and `{a, b}` not locally Delaunay in `T`. Then some angle of the triangles
`{a,b,c}`, `{a,b,d}` is smaller than every angle of the triangles `{a,c,d}`, `{b,c,d}`.

*Needs:* §2.3; Mathlib `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
`EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi`,
`InnerProductGeometry.angle_smul_right_of_pos`.

*Route (Shewchuk, Lemma 8, first half, with the Thales comparisons done by the pencil
computation).* As in 2.3, `d` is strictly inside the circumcircle of `{a,b,c}` and the diagonals
cross at `x ∈ (a, b) ∩ (c, d)`. By the pencil computation for the chord `ab` (with `n` towards
`c`), `d` strictly inside the circumcircle of `{a,b,c}` means `t_c < φ(d)`, where `t_c = φ(c)` and
`t_d = φ(d)` are the parameters of the two circumcircles; this is also the condition for `c` to be
strictly inside the circumcircle of `{a,b,d}`. Each of the six new angles exceeds an old one:

- `∠ c a d = ∠ c a b + ∠ b a d > ∠ c a b`. The ray from `a` through `b` passes through `x`
  (`∠ c a x = ∠ c a b` by `InnerProductGeometry.angle_smul_right_of_pos`), and in the triangle
  `a c d` with `x` on `(c, d)`
  the angle sums of the triangles `a c x`, `a x d`, `a c d` and `∠ a x c + ∠ a x d = π` give
  `∠ c a x + ∠ x a d = ∠ c a d`; `∠ b a d > 0` as `a`, `b`, `d` are not collinear. Likewise
  `∠ c b d > ∠ c b a`.
- `∠ a d c > ∠ a b c`: `b` and `d` lie strictly on the same side of the line `ac` (both on the
  side of `x`), `b` is on the circumcircle of `{a,b,c}` and `d` strictly inside, so for the chord
  `ac` `φ(d) < φ(b)`, and by (iii) the angle subtending `ac` is larger at `d`. Likewise
  `∠ b d c > ∠ b a c` (chord `bc`), `∠ a c d > ∠ a b d` (chord `ad`, `c` strictly inside the
  circumcircle of `{a,b,d}`) and `∠ b c d > ∠ b a d` (chord `bd`).

The smallest of the six old angles is therefore below every new angle, and `cornerAngle` returns
these angles (0.6).

### 3.2 A Lawson flip increases the angle vector

**Theorem** (`angleVector_lt_of_isLawsonFlip`). In a Euclidean plane, if `T` triangulates `V` and
`IsLawsonFlip T T'`, then `angleVector V T` is lexicographically smaller than
`angleVector V T'`.

*Needs:* §3.1, §2.3.

*Route (proved here).* By 2.3, `triangles V T'` is `triangles V T` with `{a,b,c}`, `{a,b,d}`
replaced by `{a,c,d}`, `{b,c,d}`, so `angleMultiset V T = R + A` and `angleMultiset V T' = R + B`
with `A`, `B` the six old and six new angles. By 3.1 the minimum `μ` of `A` is below every element
of `B`. Let `k` be the number of elements of `R` below `μ` and `j` the number equal to `μ`. The two
sorted lists agree in their first `k + j` entries (the elements of `R` below `μ`, then `j` copies of
`μ`). At position `k + j` the first list has `μ` (it has at least `j + 1` copies) and the second
the least element of `R` above `μ` or of `B`, which is larger than `μ`; the second list has an
entry there because it has the same length as the first. So the first list is lexicographically
smaller.

### 3.3 Lexicographic maximisers are Delaunay

**Theorems** (`isDelaunayTriangulation_of_angleVector_maximal`,
`exists_isDelaunayTriangulation_angleVector_maximal`). In a Euclidean plane, a triangulation of
`V` whose angle vector is not lexicographically smaller than that of any triangulation of `V` is a
Delaunay triangulation; and such a triangulation exists.

Since the first entry of a nonempty angle vector is the smallest angle, a lexicographic maximiser
also has the largest smallest angle among triangulations with at least one triangle.

*Needs:* §§2.1–2.3, §3.2; Mathlib `List.Lex.asymm`, `List.lt_iff_lex_lt`.

*Route (Shewchuk, Theorem 7, in lexicographic form).* If `T` were not Delaunay, by 2.2 some edge
would not be locally Delaunay; as in 2.5, 2.3 gives a Lawson flip to a triangulation `T'`, and by
3.2 the angle vector of `T'` is larger, against maximality. For existence: a triangulation of `V`
is determined by its faces, which are subsets of `V`, so `V` has finitely many triangulations, and
at least one (2.1). The relation `List.Lex (· < ·)` on lists of reals is irreflexive and transitive
(it is the strict order of Mathlib's linear order on `List ℝ`, `List.lt_iff_lex_lt`), so a finite
nonempty family has a maximal element, which is Delaunay by the first part.

**Check.** The converse fails: for the six cocircular points of the examples of Layer 2, all
fourteen triangulations are Delaunay but only two have a maximal angle vector.

### 3.4 The Delaunay triangulation is the strict maximiser

**Theorem** (`angleVector_lt_of_ne`). In a Euclidean plane, if `D` is a Delaunay triangulation of
`V`, `T` a triangulation of `V` with `T ≠ D`, and no four-point subset of `V` is Delaunay with
respect to `V`, then `angleVector V T` is lexicographically smaller than `angleVector V D`.

*Needs:* §2.6, §3.3; Mathlib `List.Lex.trichotomous`.

*Route (proved here).* The order `List.Lex (· < ·)` on lists of reals is total
(`List.Lex.trichotomous`). By 3.3 the finitely many triangulations have a maximal one, which is
Delaunay, hence equal to `D` by 2.6; by totality every angle vector is at most that of `D`. If
`angleVector V T = angleVector V D`, then `T` is also maximal, hence Delaunay by 3.3 and equal to
`D` by 2.6, against `T ≠ D`. So the angle vector of `T` is strictly smaller.

**Check.** For the unit square the hypothesis fails and the two triangulations have equal angle
vectors `[π/4, π/4, π/4, π/4, π/2, π/2]`.

### Examples

- In the triangulation of the check of 2.2, the two triangles on the edge `{(0,0),(4,0)}` have
  base angles with tangent `1/2` and apex angles `π − 2 arctan(1/2)`. After the flip the new
  edge is `{(2,1),(2,−1)}`; the new triangles have the angle `2 arctan(1/2)` at `(0,0)` and at
  `(4,0)` and the angle `π/2 − arctan(1/2)` at `(2,±1)`, all larger than `arctan(1/2)`.

### Dependencies

Layer 2 (§§2.1–2.3, 2.6) and the pencil computation.

## Scope and ownership

**Owned here.** Triangulations of finite point sets (0.1) and their existence in any real normed
space (2.1); Delaunay and strongly Delaunay sets, Delaunay triangulations, locally Delaunay edges,
flips and angle vectors (Layer 0); the lifting criterion (1.1) and the two statements on strongly
Delaunay sets in any dimension (1.2, 1.3); in the plane, the Delaunay lemma (2.2), the flip lemma
(2.3), termination of Lawson flips (2.4), existence and uniqueness of Delaunay triangulations
(2.5, 2.6), and angle optimality (Layer 3).

**From the libraries.** Simplicial complexes, convex hulls, spheres and angles are Mathlib's; the
carrier lemma (`Geometry.SimplicialComplex.existsUnique_mem_intrinsicInterior`), the cone on a
complex from a cone apex (`Geometry.SimplicialComplex.cone`) and the gluing of compatible complexes
(`Geometry.SimplicialComplex.glue`) are Tau Ceti's, and 2.1 assembles its triangulation from them.
Tau Ceti's subdivision theorems triangulate compact convex cells but may add vertices, so they do
not give 2.1.

**Carriers and generality.** The definitions and Layer 1 live in any real inner product space,
2.1 in any real normed space, and the rest in a Euclidean plane,
`Module.finrank ℝ E = 2`. The source states the Delaunay lemma and the uniqueness of Delaunay
triangulations of generic sets in every dimension (Shewchuk, Theorem 23 and Corollary 26) and
omits the proofs; this roadmap states them in the plane, where its routes are complete, and
states 1.2 and 1.3, on which uniqueness rests, in every dimension. Flips and angles are planar
notions here.

**Neighbouring proposal.** The roadmap proposal UnimodularTriangulationsAndKnudsenMumfordWaterman,
not on main, plans regular triangulations of a lattice polytope in `Fin d → ℝ` whose vertices are
all its lattice points; for `V` the lattice points of such a polytope these are triangulations of
`V` in the sense of 0.1 that are moreover regular. Here 2.1 treats an arbitrary finite set in a
real normed space and asks for no regularity; nothing here is stated about lattice points.

**Not treated.** Polygons and polygon triangulation (by diagonals, ears), the art gallery theorem
and visibility in polygons: they concern triangulations of polygonal regions, a different object
from the point-set triangulations here. Constrained Delaunay triangulations; the circumradius and
min-containment optimality of Delaunay triangulations; Voronoi diagrams and the duality with
them; counts of edges and triangles; algorithms and their running times; random point sets.

**What the layers are for.** No consumer of these statements is declared. Layer 1 is the
dimension-free core: the lifting criterion connects Delaunay sets with lower supporting
hyperplanes of the lifted points, and 1.3 is the form in which uniqueness questions are decided.
Layer 2 gives the existence and the local characterisation of planar Delaunay triangulations, and
Layer 3 their extremal property for angles.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe6`, Apache-2.0)
defines strict Delaunay edges and triangles and proves the planar edge bound
(`PaperLib/Geometry/Euclidean/DelaunayEdges.lean`: `IsDelaunayEdge`,
`card_delaunayEdges_le_three_mul`, in the root namespace; `EnclosedDelaunay.lean`:
`PaperLib.EuclideanGeometry.IsDelaunayTriangle`, `PaperLib.EuclideanGeometry.IsDelaunayGeneric`);
it has combinatorial triangulations with diagonal flips and Euler counts
(`StrictTriangulation.lean`), the Delaunay nerve of a point set in `ℝᵈ` with the upper bound
theorem (`DelaunayUpperBound.lean`), and the parabolic lifting map (`ParaboloidLifting.lean`). It
has no Delaunay lemma, geometric flip lemma, termination, existence, uniqueness or angle
optimality. The 2024 volume of formal-papers (commit `cd973309`, `arxiv/2412.02551`,
`RajanOptimality.lean`) proves Rajan's theorems that Delaunay meshes in `ℝᵈ` minimise the largest
min-containment radius and Rajan's weighted edge-length functional
(`Papers.arxiv_2412_02551.sup_minContainmentRadius_le_of_isStandardDelaunayMesh`,
`Papers.arxiv_2412_02551.rajanFunctional_le_of_isStandardDelaunayMesh`), optimality criteria not
treated here. facebookresearch/atlas-lean (commit `3641e5ca`) proves the in-circle test for one
triangle as a lifted orientation test
(`CSLibExt/Algorithms/Lean/Geometry/InCircleLift.lean`,
`Cslib.Algorithms.Lean.Geometry.inside_circumcircle_iff_below_paraboloid_plane`), the one-point
form of the lifting identity behind 1.1, and, for a convex quadrilateral with the fourth point off
the circumcircle, that a flip raises the smallest of the six angles exactly when that point is
inside the circumcircle (`MathlibExt/Geometry/IllegalEdgeFlip.lean`,
`EuclideanGeometry.diagonalMinAngle_lt_flip_iff_inside_circumcircle`), which contains 3.1 for a
single quadrilateral; it defines triangulations of point sets as graphs, with flips, for a
complexity statement (`CSLibExt/Complexity/NPComplete/FlipDistancePointSetTriangulationDefs.lean`,
definitions only), and lists existence of Delaunay triangulations for points in general position
as wanted, without proof (`WantedExt/ComputerScience/DelaunayTriangulationWanted.lean`). Dufourd
and Bertot verified a flip algorithm for plane Delaunay triangulations in Coq, on hypermaps. None
of these is a dependency of Tau Ceti, so the statements are made here in their own shape.

## Exact supplier contracts

### From Mathlib

- `Geometry.SimplicialComplex ℝ E` (`faces`, `vertices`, `space`, `indep`,
  `inter_subset_convexHull`), `Geometry.SimplicialComplex.mem_space_iff`,
  `Geometry.SimplicialComplex.down_closed` (nonempty subsets of faces are faces),
  `Geometry.SimplicialComplex.convexHull_inter_convexHull`, `Geometry.SimplicialComplex.ext`,
  `Mathlib/Analysis/Convex/SimplicialComplex/Basic.lean`.
- `EuclideanGeometry.Sphere` (`center`, `radius`, radius not required positive),
  `Mathlib/Geometry/Euclidean/Sphere/Basic.lean`;
  `EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two` (in a plane, two circles with
  distinct centres meet in at most two points).
- `EuclideanGeometry.angle`, `EuclideanGeometry.angle_add_angle_add_angle_eq_pi` (`p₂ ≠ p₁`),
  `EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi`,
  `InnerProductGeometry.angle_smul_right_of_pos` (`0 < r`).
- `InnerProductSpace.toDual` (complete space), `FiniteDimensional.complete`,
  `FiniteDimensional.span_finset`, `LinearMap.toContinuousLinearMap` (finite dimension).
- `Finset.centroid_mem_convexHull` (nonempty `s`), `AffineIndependent.eq_of_sum_eq_sum_subtype`,
  `convexHull_insert` (nonempty `s`), `convexHull_mono`, `Finset.centerMass_mem_convexHull`.
- `IsCompact.extremePoints_nonempty`, `Set.Finite.isCompact_convexHull`,
  `extremePoints_convexHull_subset`, `Convex.mem_extremePoints_iff_convex_sdiff`.
- `interior_convexHull_nonempty_iff_affineSpan_eq_top` (finite dimension).
- `Multiset.sort`; `List.Lex`, `List.Lex.asymm`, `List.Lex.trichotomous` (Lean core);
  `List.lt_iff_lex_lt`, `Mathlib/Data/List/Lex.lean`.

### From Tau Ceti

- `Geometry.SimplicialComplex.existsUnique_mem_intrinsicInterior` (every point of the space of a
  simplicial complex in a real normed space lies in the relative interior of exactly one face),
  `TauCeti/Analysis/Convex/SimplicialComplex/Carrier.lean`. Used in 2.1.
- `Geometry.SimplicialComplex.IsConeApex` (`p` outside the space, and every segment from `p` to a
  point of the space meets the space only at that point), `Geometry.SimplicialComplex.cone`,
  `Geometry.SimplicialComplex.space_cone`, `Geometry.SimplicialComplex.vertices_cone`,
  `TauCeti/Analysis/Convex/SimplicialComplex/Cone.lean`; `Geometry.SimplicialComplex.glue`
  (hypothesis: any two faces of the family meet in the hull of their common points),
  `Geometry.SimplicialComplex.mem_glue_faces`, `Geometry.SimplicialComplex.space_glue`,
  `Geometry.SimplicialComplex.vertices_glue`, `TauCeti/Analysis/Convex/SimplicialComplex/Glue.lean`.
  Used in 2.1.

## References

- J. R. Shewchuk, *Lecture Notes on Delaunay Mesh Generation*, University of California at
  Berkeley, version of February 5, 2012,
  https://people.eecs.berkeley.edu/~jrs/meshpapers/delnotes.pdf:
  §2.1 (Definition 26, the lexicographic triangulation), §2.2 (Definitions 27–29), §2.3 (Lemma 1,
  Theorem 2), §2.4 (Definition 30, Theorem 3), §2.5 (Lemma 4, Theorem 5, Corollary 6), §2.6
  (Theorem 7, Lemma 8), §2.7 (Theorems 9, 10, Corollary 11), §4.3 (Theorems 23–26).
- C. L. Lawson, *Software for C¹ surface interpolation*, in J. R. Rice (ed.), Mathematical
  Software III, Academic Press, 1977, pp. 161–194 (the flip algorithm and the max–min angle
  property, as cited by Shewchuk).
- B. Delaunay, *Sur la sphère vide*, Bulletin de l'Académie des Sciences de l'URSS, Classe des
  Sciences Mathématiques et Naturelles 6 (1934) 793–800 (as cited by Shewchuk).
- J.-F. Dufourd, Y. Bertot, *Formal study of plane Delaunay triangulation*, ITP 2010,
  arXiv:1007.3350v1.
