# Roadmap: total curvature and the Fáry–Milnor theorem

**Summary.** The total curvature of a closed polygon in a real inner product space is the sum of
its turning angles, the angles in `[0, π]` between consecutive edge vectors; for a regular closed
curve of class `C²` it is `∫ κ ds`, the length of the path of its unit tangent. This roadmap
builds Milnor's integral geometry of total curvature for polygons and smooth closed curves, and
proves the Fáry–Milnor theorem: a knot of total curvature less than `4π` is unknotted. Polygons
are assumed to have nondegenerate edges (consecutive vertices distinct), since the angle with a
zero vector has no geometric meaning; averages over directions use the uniform law on the unit
sphere of a finite-dimensional space.

The headline theorems are these.

- **Milnor's formula.** In a finite-dimensional space, the total curvature of a closed polygon
  with nondegenerate edges is `2π` times the mean number of strict local maxima of the height
  `⟪u, ·⟫` along it, for a uniformly random unit vector `u`. In dimension at least two it is also
  the mean total curvature of the projections onto the hyperplanes `u⊥` (Fáry).
- **Fenchel's theorem for polygons.** A closed polygon with at least one vertex and
  nondegenerate edges has total curvature at least `2π`; a simple closed polygon has total
  curvature exactly `2π` if and only if it lies in a plane and every edge line leaves all
  vertices on one side.
- **Fáry–Milnor for polygonal knots.** In a finite-dimensional space, a simple closed polygon of
  total curvature less than `4π` is combinatorially equivalent (by Δ-moves, subdivisions and
  relabellings) to a triangle.
- **Fáry–Milnor for smooth knots.** In a finite-dimensional space, a `C^k` embedding of the
  circle, `k ≥ 2`, whose total curvature `∫ κ ds` is less than `4π` is carried by an ambient
  isotopy onto a triangle.

Along the way the roadmap proves that inserting a vertex does not decrease total curvature,
Fáry's bound of the angle subtended by a polygon at a point off it, the DNA inequality (a closed
polygon with at least one vertex, inside the unit ball, is shorter than its total curvature),
the hemisphere lemma for closed spherical curves of length less than `2π`, and that the total
curvature of the inscribed
polygons of a regular `C²` closed curve is at most `∫ κ ds` and converges to it as the mesh goes
to zero. Fenchel's theorem `∫ κ ds ≥ 2π` for regular `C²` closed curves is the case of two
vertices of the last bound.

The polygonal knots, their combinatorial equivalence, the inscribed polygons of a smooth knot,
the tameness of smooth knots and ambient isotopy are Tau Ceti's, the carriers that the
GeometricTopology roadmap also uses.

Layer 1 treats polygons by elementary angle geometry; Layer 2 is the integral geometry of
heights and projections, with Fenchel's theorem; Layer 3 is polygonal knots; Layer 4 passes to
smooth closed curves and smooth knots.

## Conventions

- `E` is a real inner product space; from Layer 2 on it is finite-dimensional where a statement
  averages over directions, with a Borel σ-algebra. A polygon is Mathlib's `Polygon E n`, vertices
  `p i` for `i : Fin n`, read cyclically: the next vertex is `p (finRotate n i)` and the previous
  one `p ((finRotate n).symm i)`. Nondegenerate edges is Mathlib's
  `Polygon.HasNondegenerateEdges`. A closed polygon with nondegenerate edges and `n ≥ 1` has
  `n ≥ 2`.
- `turningAngle p i` is `InnerProductGeometry.angle (p i - p prev) (p next - p i)`, and
  `totalCurvature p` is the sum over `i`. With nondegenerate edges no zero vector enters; every
  polygon theorem below except the limit 4.3 assumes them, or simplicity, which implies them.
- A polygonal knot is Tau Ceti's `TauCeti.SimplePolygon ℝ E`: a simple polygon (edges meet only
  at shared endpoints of consecutive edges). It is trivial when it is
  `TauCeti.SimplePolygon.CombinatoriallyEquivalent` to some simple polygon with three vertices,
  which is Petrunin–Stadler's "isotopic to a triangle" by triangular isotopies.
- The uniform law on directions is `TauCeti.Probability.uniformSphereMeasure E` on
  `Metric.sphere (0 : E) 1`, the normalized surface measure; it is invariant under linear
  isometries (`LinearIsometryEquiv.map_uniformSphereMeasure`).
- `heightMaxCount p u` counts the indices `i` with `⟪u, p prev⟫ < ⟪u, p i⟫` and
  `⟪u, p next⟫ < ⟪u, p i⟫`. `IsConvexPlanar p` says: some affine plane `A` (direction of
  dimension `2`) contains all vertices, and for every `i` some nonzero `w` in the direction of
  `A`, orthogonal to `p next - p i`, has `⟪w, p j - p i⟫ ≥ 0` for all `j`.
- A closed curve is an `L`-periodic `γ : ℝ → E`, regular `C²` when `ContDiff ℝ 2 γ` and
  `deriv γ t ≠ 0` for all `t`. Its unit tangent is `unitTangent γ t = ‖γ' t‖⁻¹ • γ' t` and
  `curveTotalCurvature γ L = ∫ t in 0..L, ‖(unitTangent γ)' t‖`, which is `∫ κ ds` over a period.
  The inscribed polygon with `m` equally spaced vertices is Tau Ceti's `Polygon.inscribed γ L m`,
  with vertices `γ (k * (L / m))`. A smooth knot is a Tau Ceti
  `SmoothEmbedding (𝓡 1) 𝓘(ℝ, E) k Circle E`, read as the `2π`-periodic curve `K ∘ Circle.exp`.

## Layer 1: total curvature of polygons

### 1.1 Inserting a vertex

Define `turningAngle` and `totalCurvature` as in the Conventions.

Prove `totalCurvature_le_insertVertex`: if `p` has nondegenerate edges and so does
`p.insertVertex i c` (the polygon with `c` inserted after vertex `i`), then
`totalCurvature p ≤ totalCurvature (p.insertVertex i c)`. Equivalently, deleting a vertex never
increases total curvature as long as the edges stay nondegenerate (Sullivan, Lemma 2.1, p. 6,
after Milnor 1950, Lemma 1.1).

*Route.* Write `a = p i`, `b = p next`, `u = a - p prev`, `x = p (next of next) - b`,
`v₁ = c - a`, `v₂ = b - c`; so `b - a = v₁ + v₂ ≠ 0`. Only the angles at `a` and `b` change, plus
the new one at `c`: the claim is
`∠(u, v₁ + v₂) + ∠(v₁ + v₂, x) ≤ ∠(u, v₁) + ∠(v₁, v₂) + ∠(v₂, x)`. The triangle inequality for
angles (`InnerProductGeometry.angle_le_angle_add_angle`) gives
`∠(u, v₁ + v₂) ≤ ∠(u, v₁) + ∠(v₁, v₁ + v₂)` and
`∠(v₁ + v₂, x) ≤ ∠(v₁ + v₂, v₂) + ∠(v₂, x)`, and since `v₁ + v₂` is a nonzero nonnegative
combination of `v₁` and `v₂`, `∠(v₁, v₂) = ∠(v₁, v₁ + v₂) + ∠(v₁ + v₂, v₂)`
(`InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span`). For `n = 2` the previous
vertex and the vertex after `b` coincide; the same three inequalities apply with `u = x = a - b`.

**Checks.**
- The 2-gon `(0, e₁)` in `ℝ²` has turning angles `π, π`, total `2π`; inserting `e₂` after `0`
  gives the triangle `(0, e₂, e₁)`, of total curvature `2π` (turning angles `π/2, 3π/4, 3π/4`).

*Needs:* Mathlib `InnerProductGeometry.angle_le_angle_add_angle`,
`InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span`; Tau Ceti
`Polygon.insertVertex`.

### 1.2 Fáry's angle inequality

Prove `sum_angle_le_totalCurvature`: if `p` has nondegenerate edges and `o` is not on the
polygon (`o ∉ p.boundary ℝ`), then `∑ i, ∠ (p i) o (p next) ≤ totalCurvature p`
(Petrunin–Stadler, Proposition 3, pp. 3–4, for simple polygons in `ℝ³`; the proof uses neither
simplicity nor the dimension).

*Route.* Put `ψ_i = ∠ p_{i-1} o p_i`, `θ_i = ∠ o p_i p_{i+1}` and `φ_i` the turning angle at
`p_i`. Since `o ≠ p_i` and `p_{i-1} ≠ p_i`, the angle sum in the triangle `p_{i-1} p_i o`
(`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`, valid also when it is flat) shows that the
angle between `p_i - p_{i-1}` and `o - p_i` is `π - ∠ p_{i-1} p_i o = ψ_i + θ_{i-1}`. The
triangle inequality for angles at `p_i` then gives `φ_i ≥ ψ_i + θ_{i-1} - θ_i`; summing over `i`
the `θ` terms cancel.

**Checks.**
- Equality: the square with vertices `0, e₁, e₁ + e₂, e₂` and `o = (e₁ + e₂)/2`: each subtended
  angle is `π/2`, total `2π`, and each turning angle is `π/2`.
- The 2-gon `(-e₁, e₁)` with `o = e₂`: two angles `π/2`, total `π ≤ 2π`.

*Needs:* Mathlib `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
`InnerProductGeometry.angle_le_angle_add_angle`, `Polygon.boundary`.

### 1.3 The DNA inequality

Prove `perimeter_lt_totalCurvature`: if `n ≥ 1`, `p` has nondegenerate edges and `‖p i‖ ≤ 1`
for all `i`, then `∑ i, dist (p i) (p next) < totalCurvature p` (Petrunin–Zamora Barrera,
Theorem 4.9, p. 45, for polygons in `ℝ³`).

*Route.* Take `o = 0`. Lay the triangles `(p_i, p_{i+1}, o)` out in a plane, `i = 0, …, n`
(indices mod `n`), as triangles `(q_i, q_{i+1}, s_i)` congruent to them, with `q_0, q_1, …`
in this order on a line and every `s_i` in the same closed half-plane. The first and last
triangles are congruent copies of one triangle, translated by `q_n - q_0`, so
`‖s_n - s_0‖ = ‖q_n - q_0‖ = ∑ ‖p_{i+1} - p_i‖`, hence `∑_{i=1}^{n} ‖s_i - s_{i-1}‖` is at
least the perimeter. Fix `i`. If `p_i = o` then `s_{i-1} = q_i = s_i`. Otherwise
`‖q_i - s_{i-1}‖ = ‖q_i - s_i‖ = ‖p_i‖ ≤ 1`, so `‖s_i - s_{i-1}‖ = 2‖p_i‖ sin(ω/2) ≤ ω` where
`ω` is the angle at `q_i` between `s_{i-1}` and `s_i`. With `α = ∠ o p_i p_{i-1}`,
`β = ∠ o p_i p_{i+1}` and `γ = ∠ p_{i-1} p_i p_{i+1}`, `ω = |π - α - β|`, and the turning angle is
`φ_i = π - γ`. Now `γ ≤ α + β` (triangle inequality) gives `π - α - β ≤ φ_i`, and
`α + β + γ ≤ 2π` (for three vectors `x, y, z`,
`∠(x, y) + ∠(y, z) = 2π - ∠(x, -y) - ∠(-y, z) ≤ 2π - ∠(x, z)`) gives `α + β - π ≤ φ_i`. So
`‖s_i - s_{i-1}‖ ≤ φ_i` for every `i`. Strictness: not all `φ_i` vanish (otherwise all edge
vectors point the same way and cannot sum to `0`); at an `i` with `φ_i > 0`, either `ω = 0 < φ_i`
or `ω > 0` and `2 sin(ω/2) < ω`.

**Checks.**
- The regular `m`-gon inscribed in the unit circle: perimeter `2m sin(π/m) < 2π`, total curvature
  `2π`; for `m = 2`, `4 < 2π`.
- The ball cannot be enlarged freely: the 2-gon `(0, 4e₁)` has perimeter `8 > 2π`.

*Needs:* Mathlib `InnerProductGeometry.angle_le_angle_add_angle`,
`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`.

### Examples

- A closed polygon in a line (`E = ℝ`) with nondegenerate edges has turning angles `0` or `π`,
  so its total curvature is `π` times the number of reversals of direction: `(0, 1, 0, 1)` has
  total curvature `4π`.

### Dependencies

1.1: Mathlib and Tau Ceti `Polygon.insertVertex`. 1.2, 1.3: Mathlib only.

## Layer 2: heights, projections and Fenchel's theorem

### 2.1 Milnor's formula

Define `heightMaxCount` as in the Conventions.

Prove `totalCurvature_eq_two_pi_mul_integral_heightMaxCount`: for `E` finite-dimensional and `p`
with nondegenerate edges,
`totalCurvature p = 2 * π * ∫ u, (heightMaxCount p u : ℝ) ∂(uniformSphereMeasure E)`
(Sullivan, Proposition 4.1 with `k = 1`, p. 10, and the remark after it on loops in a line;
Petrunin–Stadler, §1, pp. 2–3, which computes the same areas in `ℝ³`; Milnor 1950).

*Route.* Write `a_i = p_i - p_{i-1}` and `b_i = p_{i+1} - p_i`, both nonzero. Vertex `i` is a
strict local maximum for `u` exactly when `⟪u, a_i⟫ > 0` and `⟪u, b_i⟫ < 0`, so by linearity of
the integral it suffices to show `σ{u : ⟪u, a⟫ > 0, ⟪u, b⟫ < 0} = ∠(a, b) / (2π)` for nonzero
`a, b`, where `σ` is the uniform law (a probability measure: `E ≠ 0` because `a ≠ 0`).
If `a` and `b` are parallel the set is empty (`∠ = 0`) or the open half-sphere `⟪u, a⟫ > 0`
(`∠ = π`), of measure `1/2` because `u ↦ -u` preserves `σ` and the great sphere `⟪u, a⟫ = 0` is
null. Otherwise let `W = span {a, b}`, a plane. A great sphere `{u : ⟪u, v⟫ = 0}`, `v ≠ 0`, is
`σ`-null: by `Measure.toSphere_apply'` its measure is a multiple of the Lebesgue measure of a
subset of the hyperplane `(ℝ ∙ v)ᗮ` (`Measure.addHaar_submodule`); so is `W⊥ ∩ sphere`, which lies
in one. Off it, the orthogonal projection of `u` to `W` is nonzero; let `θ(u)` be its angle in
`W`. Rotating `W` and fixing `W⊥` is a linear isometry, which preserves `σ`
(`LinearIsometryEquiv.map_uniformSphereMeasure`), so the law of `θ` is rotation invariant; an
invariant probability on the circle gives an arc a mass proportional to its length (the mass of
an arc of length `2π/q` is `1/q` by invariance, then monotonicity). The set in question is the
open sector of `W` cut out by `⟪x, a⟫ > 0` and `⟪x, -b⟫ > 0`, of opening
`π - ∠(a, -b) = ∠(a, b)`. In particular `heightMaxCount p u ≥ 1` for `σ`-almost every `u`: off
the null great spheres orthogonal to the nonzero differences of vertices, a vertex of maximal
height is a strict local maximum.

**Checks.**
- The 2-gon `(0, e₁)`: total curvature `2π`; `heightMaxCount = 1` off the great sphere
  `u₁ = 0`, so the right side is `2π`. A variant with `π` in place of `2π` (the mean of the number
  of maxima times `π`) gives `π` here and is wrong.
- In `E = ℝ` the sphere is `{1, -1}` with mass `1/2` each: for `(0, 1, 0, 1)`, two maxima for
  each `u`, and `2π · 2 = 4π`, the total curvature.

*Needs:* 1.1 is not used. Mathlib `Measure.toSphere_apply'`, `Measure.addHaar_submodule`;
Tau Ceti `LinearIsometryEquiv.map_uniformSphereMeasure`,
`TauCeti.Probability.isProbabilityMeasure_uniformSphereMeasure`.

### 2.2 Fenchel's theorem for polygons and its equality case

Define `IsConvexPlanar` as in the Conventions.

Prove `two_pi_le_totalCurvature_and_eq_iff`: if `n ≥ 1` and `p` has nondegenerate edges, then
`2π ≤ totalCurvature p`, and if moreover `p` is simple, `totalCurvature p = 2π` if and only if
`IsConvexPlanar p` (Sullivan, Theorem 2.4, p. 8; Petrunin–Zamora Barrera, Proposition 4.8,
p. 44, for curves in `ℝ³`, whose argument is used here for polygons; Fenchel 1929, Borsuk 1947
for `ℝⁿ`, through Sullivan).

*Route.* The vertices lie in a finite-dimensional subspace `F` (the span of the differences
`p_i - p_0`) translated by `p_0`; turning angles are computed in `F`, so assume `E`
finite-dimensional. *Inequality:* by 2.1 and `heightMaxCount ≥ 1` almost everywhere.
*If:* in the plane `A`, translated to its direction `V` (dimension `2`), apply 2.1 in `V`.
Let `u ∈ V` be a unit vector not orthogonal to any nonzero difference of vertices and `i` a
strict local maximum. The supporting conditions at the edges `p_{i-1} p_i` and `p_i p_{i+1}`
put every vertex in the wedge `{p_i + s(p_{i-1} - p_i) + t(p_{i+1} - p_i) : s, t ≥ 0}`. (If
`p_{i-1}, p_i, p_{i+1}` are collinear, either `p_i` lies between them and is not a strict
maximum, or the two edges at `p_i` overlap, which simplicity excludes.) On that wedge the height is
at most `⟪u, p_i⟫`, with equality only at
`p_i`; as the vertices of a simple polygon are pairwise distinct, `i` is the unique index of
maximal height. So `heightMaxCount = 1` almost everywhere and the total curvature is `2π`.
*Only if:* for indices `i < j < k < l`, deleting the other vertices one at a time keeps the
edges nondegenerate (the vertices are distinct), so by 1.1 the quadrangle
`(p_i, p_j, p_k, p_l)` has total curvature at most `2π`. For a closed quadrangle `abcd` with
distinct vertices, the angle sums of the triangles `abd` and `bcd` and the triangle inequality
for angles give total curvature `≥ 2π`, with equality only if `d` lies in the angle `abc` and `b`
in the angle `cda`, which makes `abcd` a convex planar quadrangle (Petrunin–Zamora Barrera, proof
of 4.8). So every such quadrangle is convex and planar. A simple polygon has three non-collinear
vertices (all-collinear vertices force overlapping edges); their plane `A` contains every other
vertex, by the quadrangles through those three. For an edge `p_i p_{i+1}` and vertices `p_j`,
`p_k`, the quadrangle `(p_i, p_{i+1}, p_j, p_k)` puts `p_j` and `p_k` on one closed side of the
line of the edge in `A`; so all vertices lie on one side, which gives `w`. For `n = 3` the
triangle is convex and planar and has total curvature `2π` (angle sum).

**Checks.**
- The square `0, e₁, e₁ + e₂, e₂` in `ℝ³`: total curvature `2π`, convex and planar.
- Simplicity is needed for the converse: the triangle `0, e₁, e₂` traversed twice (`n = 6`) has
  nondegenerate edges, is convex and planar in the sense of `IsConvexPlanar`, and has total
  curvature `4π`.
- The 2-gon `(0, e₁)` is not simple, is convex and planar, and has total curvature `2π`.

*Needs:* 1.1, 2.1; Mathlib `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
`InnerProductGeometry.angle_le_angle_add_angle`; Tau Ceti `Polygon.IsSimple`.

### 2.3 Fáry's projection formula

Prove `totalCurvature_eq_integral_totalCurvature_map_starProjection`: if `E` is
finite-dimensional with `2 ≤ finrank ℝ E` and `p` has nondegenerate edges, then
`totalCurvature p = ∫ u, totalCurvature (p.map (ℝ ∙ u)ᗮ.starProjection) ∂(uniformSphereMeasure E)`
(Sullivan, Proposition 4.1 with `k = d - 1`, p. 10; Petrunin–Stadler, Crofton-type formula 2,
p. 3, in `ℝ³`; Fáry 1949, through Sullivan).

*Route.* A projected edge is degenerate only when `u` is parallel to the edge, a finite set of
`u`; off it the projected polygon has nondegenerate edges. Since total curvature is a sum over
vertices of terms depending on the two edge vectors there, it suffices to show
`f(a, b) := ∫ ∠(πᵤ a, πᵤ b) dσ(u) = ∠(a, b)` for nonzero `a, b`, where `πᵤ` is the projection.
By invariance of `σ` under linear isometries, `f` depends only on `θ = ∠(a, b)`; write `f(θ)`.
It is continuous in `θ` (dominated convergence: the integrand is bounded by `π` and continuous
off a null set). It is additive: for `α, β ≥ 0` with `α + β ≤ π`, a planar arc with two convex
corners of turning angles `α` and `β` projects, for almost every `u`, to a planar convex arc
whose turning angles add up to the angle between its first and last edges, so
`f(α + β) = f(α) + f(β)`. Hence `f(θ) = cθ`, and `f(π) = π`, because a cusp (`b = -a`) projects
to a cusp unless `u` is parallel to `a`. In dimension `1` the hyperplane is `0`, which is why
`2 ≤ finrank ℝ E` is assumed.

**Checks.**
- In `E = ℝ` the projection is `0`: for the 2-gon `(0, 1)` every projected edge is zero, each
  projected turning angle is the junk value `π/2`, and the right side is `π ≠ 2π`.
- In `ℝ²`, the square `0, e₁, e₁ + e₂, e₂` projects onto a line, for `u` not parallel to a side,
  as a closed polygon in a line with two reversals: total curvature `2π`.

*Needs:* 2.1 (the null great spheres); Mathlib `Submodule.starProjection`; Tau Ceti
`Polygon.map`, `LinearIsometryEquiv.map_uniformSphereMeasure`.

### Examples

- For the square of the Checks in `ℝ²`, `heightMaxCount` is `1` for every `u` not orthogonal to
  a side and `0` for `u = ±e₁, ±e₂` (two vertices share the top height), a null set: Milnor's
  formula gives `2π`.

### Dependencies

2.1: Tau Ceti uniform law. 2.2: 1.1, 2.1. 2.3: 2.1.

## Layer 3: polygonal knots

### 3.1 Milnor's unknotting criterion

Prove `exists_combinatoriallyEquivalent_triangle_of_heightMaxCount_eq_one`: if `p` is a
polygonal knot, the heights `⟪u, p i⟫` are pairwise distinct and `heightMaxCount p u = 1`, then
`p` is combinatorially equivalent to a simple polygon with three vertices (Petrunin–Stadler,
Proposition 1, p. 2, in `ℝ³`; the proof is dimension-free; Milnor 1950).

*Route.* Induction on `n ≥ 3` (Tau Ceti `Polygon.IsSimple.three_le`). For `n = 3` take `q = p`.
Let `n ≥ 4`. With distinct heights and one strict local maximum there is one strict local
minimum, and the two arcs between them are strictly monotone. So the second highest vertex is a
neighbour of the highest, and the third highest is a neighbour of one of them: the three highest
vertices are consecutive, `x, y, z`, and every other vertex is lower than all three. The height
is affine, so on the triangle `D = xyz` it is at least the least of the three heights. An edge
with both ends among the other vertices lies below `D` and misses it. Consider the edge `[z, v]`
leaving the run (the edge `[w, x]` is symmetric). Its intersection with the convex set `D` is a
segment `[z, m]`; suppose `m ≠ z`. Since `v` is below `D`, the edge leaves `D` at `m`, a point of
a side of `D`. If `m` lies on `[x, y]`, the edges `[z, v]` and `[x, y]`, which are not
consecutive as `n ≥ 4`, meet: excluded by simplicity. If `m` lies on `[y, z]` or `[x, z]`, the
edge runs along that side from `z`: along `[y, z]` it overlaps the edge `[y, z]`, and along
`[x, z]` it reaches `x` (heights are monotone on the line, `x` is the end of the side and `v` is
lower), so it passes through the vertex `x` of the non-consecutive edge `[x, y]`; both are
excluded. So every edge other than `[x, y]`, `[y, z]` meets `D` only at `x` or `z`. Hence `p` is
obtained from the polygon `p'` without `y` by the Δ-move of Tau Ceti's `Polygon.IsDeltaMove` at
the edge `[x, z]` with `c = y` (a subdivision if `x, y, z` are collinear); `p'` is simple, its new
edge `[x, z]` lying in `D`, and it still has distinct heights and a single strict local maximum.
The induction hypothesis and the fact that `TauCeti.SimplePolygon.CombinatoriallyEquivalent` is
the equivalence relation generated by the moves conclude.

**Checks.**
- A triangle with distinct heights has exactly one strict local maximum, and is its own `q`.

*Needs:* Tau Ceti `Polygon.IsDeltaMove`, `TauCeti.SimplePolygon.CombinatoriallyEquivalent`,
`Polygon.IsSimple.three_le`.

### 3.2 The Fáry–Milnor theorem for polygonal knots

Prove `exists_combinatoriallyEquivalent_triangle_of_totalCurvature_lt`: if `E` is
finite-dimensional and the polygonal knot `p` has `totalCurvature p < 4π`, then `p` is
combinatorially equivalent to a simple polygon with three vertices (Petrunin–Stadler, Main
theorem, §1, pp. 2–3, in `ℝ³`; Sullivan, Corollary 4.4, p. 12; Milnor 1950 and Fáry 1949).

*Route.* Give `E` its Borel σ-algebra. The vertices of a simple polygon are pairwise distinct,
so the set of `u` for which two heights coincide is a finite union of great spheres, null as in
2.1. By 2.1, `∫ heightMaxCount p u dσ < 2`, and `heightMaxCount ≥ 1` almost everywhere, so the
set where it equals `1` has positive measure and contains a `u` with distinct heights. Apply 3.1.

**Checks.**
- A convex planar polygon has total curvature `2π < 4π` (2.2) and is trivial, by 3.1 with a
  direction in its plane.

*Needs:* 2.1, 3.1; Mathlib `Measure.addHaar_submodule`.

### Examples

- A polygonal trefoil (Petrunin–Stadler, Figure 1) has total curvature at least `4π` by 3.2 and
  its nontriviality.

### Dependencies

3.1: Tau Ceti polygons. 3.2: 2.1, 3.1.

## Layer 4: closed curves and smooth knots

### 4.1 The hemisphere lemma

Define `unitTangent` and `curveTotalCurvature` as in the Conventions.

Prove `exists_forall_inner_pos_of_eVariationOn_lt`: if `γ` is continuous on `[a, b]`,
`γ a = γ b`, `‖γ t‖ = 1` on `[a, b]` and `eVariationOn γ [a, b] < 2π`, then some `z` has
`⟪z, γ t⟫ > 0` for all `t ∈ [a, b]` (Petrunin–Zamora Barrera, Lemma 2.23, pp. 25–26, in `S²`).

*Route.* If `a > b` there is nothing to prove. First, a curve on the sphere from `x` to `y` has
variation at least `∠(x, y)`: for fine partitions all consecutive angles are small (uniform
continuity), and an angle `θ` and its chord `2 sin(θ/2)` have ratio tending to `1`, so the sum of
the angles, which is at least `∠(x, y)` by the triangle inequality for angles, is at most
`(1 + ε)` times a sum bounded by the variation. Let `2ℓ` be the variation. The variation from
`a` is continuous along `[a, b]` (`BoundedVariationOn.continuousWithinAt_variationOnFromTo_iff`),
so some `s` splits the curve into arcs `γ₁`, `γ₂` of variation `ℓ` each, from `x = γ a` to
`y = γ s` and back. Then `∠(x, y) ≤ ℓ < π`; let `z` be the midpoint of the short great arc from
`x` to `y`. If `γ` met the equator `⟪z, ·⟫ = 0` at `r`, say on `γ₁`, the half-turn about `z`,
`ρ(v) = 2⟪v, z⟫z - v`, a linear isometry fixing `z` and swapping `x` and `y`, carries `γ₁` to an
arc from `y` to `x` of the same variation; together they form a closed curve of variation `2ℓ`
through `r` and `ρ(r) = -r`, so `ℓ ≥ ∠(r, -r) = π`, a contradiction. So `⟪z, γ⟫` does not vanish
on `[a, b]` and is positive at `x` (`∠(x, z) < π/2`), hence positive throughout by connectedness.

**Checks.**
- Sharpness: the unit circle of a plane, traversed once, has length `2π` and lies in no open
  hemisphere.
- Closedness is needed: the half great circle from `e₁` through `e₂` to `-e₁` has length `π` but
  no `z` has `⟪z, e₁⟫ > 0` and `⟪z, -e₁⟫ > 0`.

*Needs:* Mathlib `eVariationOn`, `eVariationOn.Icc_add_Icc`,
`BoundedVariationOn.continuousWithinAt_variationOnFromTo_iff`,
`InnerProductGeometry.angle_le_angle_add_angle`.

### 4.2 Inscribed polygons

Prove `totalCurvature_le_curveTotalCurvature`: if `γ` is a regular `C²` closed curve of period
`L`, `t : Fin n → ℝ` is strictly increasing with `t i < t 0 + L` for all `i` (`n ≥ 1`), and the
polygon with vertices `γ (t i)` has nondegenerate edges, then its total curvature is at most
`curveTotalCurvature γ L` (Petrunin–Zamora Barrera, Proposition 4.5, p. 43, in `ℝ³`).

*Route.* (a) On an interval, `unitTangent γ` is `C¹` and its variation is
`∫ ‖(unitTangent γ)'‖` (Tau Ceti `TauCeti.eVariationOn_eq_lintegral_enorm_derivWithin`).
(b) *Fenchel for piecewise curves* (Petrunin–Zamora Barrera, Theorem 4.1, p. 41): for a closed
curve made of finitely many regular `C²` arcs (segments allowed), the sum of the integrals over
the arcs and of the corner angles between consecutive arcs is at least `2π`. Join the unit
tangent of each arc to that of the next by a short great arc (any half great circle at a cusp),
of length the corner angle: this is a closed curve on the sphere. If it lay in an open
hemisphere `⟪z, ·⟫ > 0`, the height `⟪z, ·⟫` would strictly increase along every arc and hence
around the closed curve, which is absurd; so by 4.1 and (a) its length is at least `2π`.
(c) *Chord lemma* (Petrunin–Zamora Barrera, Lemma 4.2, p. 42): for an arc from `γ s` to `γ s'`
with `w = γ s' - γ s ≠ 0`, `∫_s^{s'} ‖(unitTangent γ)'‖ ≥ ∠(w, γ' s) + ∠(w, γ' s')`: close the
arc with the segment back to `γ s` and apply (b); the two corners are `π - ∠(w, γ' s')` and
`π - ∠(w, γ' s)`. (d) With `w_i = γ t_{i+1} - γ t_i` (indices mod `n`, `t_n = t_0 + L`) and
`v_i = γ' t_i`, the turning angle `∠(w_{i-1}, w_i)` is at most
`∠(w_{i-1}, v_i) + ∠(v_i, w_i)`; summing and regrouping by arcs, (c) bounds the total by
`∫_{t_0}^{t_0 + L} ‖(unitTangent γ)'‖`, which is the integral over `[0, L]` by periodicity.
With two vertices `γ s ≠ γ s'` (they exist: `γ` is not constant) this gives Fenchel's theorem
`curveTotalCurvature γ L ≥ 2π`.

**Checks.**
- The circle `γ t = r(cos t, sin t)` in `ℝ²`, `L = 2π`: `unitTangent γ t = (-sin t, cos t)`,
  `curveTotalCurvature γ L = 2π` for every `r > 0`; its inscribed regular polygons have total
  curvature `2π`. The variant `∫ ‖γ''‖ dt` gives `2πr`, wrong for `r ≠ 1`.

*Needs:* 4.1; Tau Ceti `TauCeti.eVariationOn_eq_lintegral_enorm_derivWithin`; Mathlib
`InnerProductGeometry.angle_le_angle_add_angle`, `eVariationOn.Icc_add_Icc`.

### 4.3 Total curvature as a limit of inscribed polygons

Prove `tendsto_totalCurvature_inscribed`: if `L > 0` and `γ` is a regular `C²` closed curve of
period `L`, then `totalCurvature (Polygon.inscribed γ L m)` tends to `curveTotalCurvature γ L` as
`m → ∞` (Sullivan, Proposition 3.1, p. 8, and Petrunin–Zamora Barrera, Exercise 4.11, p. 46,
state it; Milnor 1950. Proved here.)

*Route.* Let `h = L/m`, `t_k = kh`, `c_k = γ t_{k+1} - γ t_k`, `d_k = c_k/‖c_k‖` and `T` the unit
tangent. On `[0, L]`, `‖γ'‖ ≥ v₀ > 0`, and `γ''` has a modulus of continuity `ω` with
`ω(h) → 0`. Since `γ` is regular and periodic, it is injective on intervals of length below some
`δ > 0` (`⟪γ s - γ t, γ' t⟫ ≥ (s - t)‖γ' t‖(v₀ - (s - t)‖γ''‖_∞)` for `s > t`), so for `h < δ` the
inscribed polygon has nondegenerate edges and 4.2 gives the upper
bound. Lower bound: with `μ_k = t_k + h/2`,
`c_k - hγ'(μ_k) = ∫₀^h (γ'(t_k + s) - γ'(μ_k)) ds`, and `γ'(t_k + s) - γ'(μ_k)` differs from
`(s - h/2)γ''(μ_k)` by at most `|s - h/2| ω(h)`; the term `(s - h/2)γ''(μ_k)` integrates to `0`,
so `‖c_k - hγ'(μ_k)‖ ≤ h² ω(h)`. For nonzero `x, y`,
`‖x/‖x‖ - y/‖y‖‖ ≤ 2‖x - y‖/‖y‖`, so `‖d_k - T(μ_k)‖ ≤ 2hω(h)/v₀`. The turning angle at vertex
`k + 1` is `∠(d_k, d_{k+1}) ≥ ‖d_{k+1} - d_k‖` (an arc is longer than its chord), so
`totalCurvature ≥ ∑_k ‖T(μ_{k+1}) - T(μ_k)‖ - 4Lω(h)/v₀`. Finally
`|‖T(μ_{k+1}) - T(μ_k)‖ - h‖T'(μ_k)‖| ≤ h ω_T(h)` with `ω_T` a modulus of continuity of the
continuous `T'`, and `∑_k h‖T'(μ_k)‖` is a Riemann sum of the continuous periodic function
`‖T'‖`, converging to `∫₀^L ‖T'‖`. So the lower limit is at least `curveTotalCurvature γ L`.

**Checks.**
- For the circle of 4.2 every inscribed regular polygon with `m ≥ 2` vertices has total
  curvature `2π`; for `m = 1` the single edge is degenerate and the value is the junk `π/2`,
  which does not affect the limit.

*Needs:* 4.2; Tau Ceti `Polygon.inscribed`; Mathlib `intervalIntegral`, uniform continuity on
compact sets.

### 4.4 The Fáry–Milnor theorem for smooth knots

Prove `exists_ambientIsotopy_image_eq_triangle_of_curveTotalCurvature_lt`: if `E` is
finite-dimensional, `K` is a `C^k` embedding of the circle in `E` with `k ≥ 2`, and
`curveTotalCurvature (K ∘ Circle.exp) (2π) < 4π`, then some Tau Ceti ambient isotopy `Φ` of `E`
and some simple polygon `q` with three vertices have `Φ.final '' range K = q.boundary`
(Milnor 1950 and Fáry 1949, through Sullivan, §4, and Petrunin–Stadler, introduction).

*Route.* `γ = K ∘ Circle.exp` is `C²` (`contMDiff_iff_contDiff`, `contMDiff_circleExp`),
`2π`-periodic, and regular (`TauCeti.deriv_comp_circleExp_ne_zero_and_range_mfderiv`, with the
injectivity of the differential of an embedding). By
`TauCeti.SmoothEmbedding.eventually_isSimple_inscribed` and
`TauCeti.SmoothEmbedding.eventually_exists_ambientIsotopy_image_inscribed`, for some `m` the
inscribed polygon `P = Polygon.inscribed γ (2π) m` is simple and an ambient isotopy `Φ₁` carries
`range K` onto its boundary. By 4.2 with `t_k = k · 2π/m`, `totalCurvature P < 4π`; by 3.2, `P` is
combinatorially equivalent to a triangle `q`; by
`TauCeti.SimplePolygon.CombinatoriallyEquivalent.exists_ambientIsotopy_image_boundary` an ambient
isotopy `Φ₂` carries the boundary of `P` onto that of `q`. Take `Φ₁.trans Φ₂`
(`TauCeti.AmbientIsotopy.final_trans`).

*Needs:* 3.2, 4.2; Tau Ceti `TauCeti.SmoothEmbedding.eventually_isSimple_inscribed`,
`TauCeti.SmoothEmbedding.eventually_exists_ambientIsotopy_image_inscribed`,
`TauCeti.SimplePolygon.CombinatoriallyEquivalent.exists_ambientIsotopy_image_boundary`,
`TauCeti.AmbientIsotopy.trans`, `TauCeti.AmbientIsotopy.final_trans`,
`TauCeti.deriv_comp_circleExp_ne_zero_and_range_mfderiv`; Mathlib `contMDiff_iff_contDiff`,
`contMDiff_circleExp`.

### Examples

- The `(2, 3)` torus knot `t ↦ ((2 + cos 3t) cos 2t, (2 + cos 3t) sin 2t, sin 3t)` is a trefoil;
  by 4.4 its total curvature is at least `4π`.

### Dependencies

4.1: Mathlib. 4.2: 4.1. 4.3: 4.2. 4.4: 3.2, 4.2.

## Scope and ownership

Owned here: the total curvature of polygons and of regular `C²` closed curves, the count of
strict local maxima of heights, Milnor's and Fáry's integral formulas, Fenchel's theorem for
polygons with its equality case, the hemisphere lemma, the comparison with inscribed polygons and
the limit theorem, and the Fáry–Milnor theorem for polygonal and smooth knots in any
finite-dimensional space (in dimension `3` the classical statement; in other dimensions the
same proof applies).

Already in the libraries, and therefore not targets: polygons, nondegenerate edges, simple
polygons, insertion of vertices and inscribed polygons (Mathlib and Tau Ceti); Δ-moves and
combinatorial equivalence of polygonal knots, the ambient isotopy realizing a combinatorial
equivalence, and the tameness of smooth knots (fine inscribed polygons are simple and ambient
isotopic to the knot) (Tau Ceti); the uniform law on the sphere and its invariance (Tau Ceti);
the variation of a `C¹` curve as the integral of its speed (Tau Ceti); the triangle inequality
for angles and the angle sum of a triangle (Mathlib).

Left to other roadmaps: knots as smooth embeddings, ambient isotopy, invariants and the
nontriviality of particular knots are GeometricTopology's; this roadmap states its smooth result
through Tau Ceti's ambient isotopies and inscribed polygons and says nothing about knot
invariants. Crofton's formula for the length of a curve (by projections to lines) is
MeanWidthAndCauchyFormulas 4.1; the formulas here are its analogues for curvature and do not use
it. RiemannianGeometry R4.9.6a owns, inside its route, Fenchel's inequality `∫ κ ds ≥ 2π` for
regular closed curves in `ℝ³` and an endpoint-tangent turning bound on an arc; neither is a target
here. The remark after 4.2 notes that Fenchel's inequality is the two-vertex case of 4.2, and the
chord lemma in the route of 4.2 is a route step, not a target.

Not treated: the strict inequality of Fáry–Milnor (a knotted curve has total curvature greater
than `4π`), Milnor's identity of the infimal total curvature of a knot type with `2π` times its
bridge number, Schur's comparison theorem, curves of finite total curvature that are neither
polygons nor `C²`, the planar turning number, and knots in hyperbolic space or Hadamard
manifolds.

**Prior formalization.** Among the repositories listed below, the only Lean statement of the
Fáry–Milnor theorem found is a benchmark statement without proof.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; the file carries
  the Apache-2.0 notice; read at commit cdbb4b9),
  `WantedExt/Geometry/FaryMilnorWanted.lean`: a `theorem_wanted` taken from the Lean FRO's
  lean-eval problem `fary_milnor` (submitted by Kim Morrison). Its setting is `ℝ³` with
  analytic (`ContDiff ℝ ⊤`), `2π`-periodic, regular curves injective on a period (the problem
  is also listed at [lean-eval](https://lean-lang.org/eval/problems/fary_milnor/)); curvature is
  `‖r' × r''‖ / ‖r'‖³` and total curvature its arc-length integral over a period; unknottedness
  is an analytic isotopy through such knots to the unit circle of a coordinate plane. It states
  that total curvature at most `4π` implies unknotted, with no proof. Here the curves are `C²` in
  any finite-dimensional inner product space, total curvature is the speed of the unit tangent,
  unknottedness is an ambient isotopy onto a triangle, and the hypothesis is `< 4π`; neither
  statement is derived from the other here.
- The same repository proves Hopf's Umlaufsatz for positively oriented simple closed unit-speed
  plane curves (`MathlibExt/Geometry/HopfUmlaufsatz.lean`, total signed curvature `2π`) and, in
  `v1/Atlas/DifferentialGeometry/code/ClosedCurves.lean`, the identity of total signed curvature
  with `2π` times the degree of the tangent map for plane curves; `math-proof/lemma` carries a copy
  of the latter (`Theorem/Real/Atlas/v1/DifferentialGeometry/code/ClosedCurves.lean`). These are
  signed, planar statements; nothing here uses them.
- The repositories `LeanPool/lean-pool`, `math-proof/lemma`, `Arthur742Ramos/Math-Formalization`,
  `bjbraams/lean-CA`, `bjbraams/lean-CKMA`, `bjbraams/lean-NASC`, `leanprover/cslib`,
  `cslib-community/cslib-frontier`, `leanprover-community/physlib`,
  `google-deepmind/formal-conjectures`, `or4nge19/MCMC` and `or4nge19/SpinGlass`, read at their
  default branches, contain no total curvature of space curves, Fenchel or Fáry–Milnor theorem
  beyond what is named above.

An implementer may reuse the analytic lemmas of the Umlaufsatz development; the definitions here
are designed on Mathlib's `Polygon`, `InnerProductGeometry.angle` and Tau Ceti's knot carriers.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Geometry/Polygon/Basic.lean`: `Polygon P n` (vertices `Fin n → P`),
  `Polygon.HasNondegenerateEdges` (`p i ≠ p (finRotate n i)` for all `i`), `Polygon.edgeSet`,
  `Polygon.boundary` (the union of the edges).
- `Mathlib/Geometry/Euclidean/Angle/Unoriented/TriangleInequality.lean`:
  `InnerProductGeometry.angle_le_angle_add_angle` (`∠(x, z) ≤ ∠(x, y) + ∠(y, z)`, no
  hypotheses), `InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span` (`y ≠ 0` in the
  `ℝ≥0`-span of `x, z` gives equality).
- `Mathlib/Geometry/Euclidean/Triangle.lean`: `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`
  (angle sum `π`, given `p₂ ≠ p₁`).
- `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`: `Measure.toSphere_apply'` (measurable
  `s`: `μ.toSphere s = dim E · μ (Ioo 0 1 • s)`).
- `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`: `Measure.addHaar_submodule` (a proper
  subspace is null for an additive Haar measure, finite dimension).
- `Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`: `Submodule.starProjection`.
- `Mathlib/Topology/EMetricSpace/BoundedVariation.lean` and `VariationOnFromTo.lean`:
  `eVariationOn`, `eVariationOn.Icc_add_Icc`,
  `BoundedVariationOn.continuousWithinAt_variationOnFromTo_iff` (the variation from a point is
  continuous where the function is).
- `Mathlib/Geometry/Manifold/Instances/Sphere.lean` and `ContMDiff` API: `contMDiff_circleExp`,
  `contMDiff_iff_contDiff`.

### From Tau Ceti

- `TauCeti/Geometry/Polygon/Basic.lean`, `Simple.lean`: `Polygon.insertVertex`,
  `Polygon.map`, `Polygon.IsSimple` (nondegenerate edges, distinct edges meet
  only at the shared vertex of consecutive edges), `Polygon.IsSimple.three_le`,
  `TauCeti.SimplePolygon`.
- `TauCeti/Geometry/Polygon/DeltaMove.lean`: `Polygon.IsDeltaMove`,
  `TauCeti.SimplePolygon.CombinatoriallyEquivalent` (equivalence relation generated by Δ-moves,
  subdivisions and cyclic relabellings).
- `TauCeti/Geometry/Polygon/AmbientIsotopy.lean`:
  `TauCeti.SimplePolygon.CombinatoriallyEquivalent.exists_ambientIsotopy_image_boundary`.
- `TauCeti/Geometry/Polygon/Inscribed.lean`: `Polygon.inscribed γ T n` (vertices
  `γ (k * (T / n))`).
- `TauCeti/KnotTheory/InscribedPolygon.lean`:
  `TauCeti.SmoothEmbedding.eventually_isSimple_inscribed`,
  `TauCeti.SmoothEmbedding.eventually_exists_ambientIsotopy_image_inscribed` (both for a `C^n`
  embedding of the circle in a real normed space, `1 ≤ n`). Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/Instances/Sphere.lean`:
  `TauCeti.deriv_comp_circleExp_ne_zero_and_range_mfderiv` (`C¹` map with injective differential:
  `deriv (f ∘ Circle.exp) t ≠ 0`).
- `TauCeti/Topology/Homotopy/Isotopy/Basic.lean`: `TauCeti.AmbientIsotopy`, `final`, `trans`,
  `TauCeti.AmbientIsotopy.final_trans`.
- `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean`:
  `TauCeti.Probability.uniformSphereMeasure`,
  `TauCeti.Probability.isProbabilityMeasure_uniformSphereMeasure` (`[Nontrivial E]`),
  `LinearIsometryEquiv.map_uniformSphereMeasure`. Imported by `Suggested.lean`.
- `TauCeti/Analysis/Calculus/MetricVariation.lean`:
  `TauCeti.eVariationOn_eq_lintegral_enorm_derivWithin` (`C¹` on `[a, b]`).

## References

- J. M. Sullivan, *Curves of finite total curvature*, in *Discrete Differential Geometry*,
  Oberwolfach Seminars 38, Birkhäuser (2008), 137–161; arXiv:math/0606007v2: Lemma 2.1 p. 6,
  Theorem 2.4 and Proposition 3.1 p. 8, Proposition 4.1 p. 10, Lemma 4.2 p. 11, Corollary 4.4
  p. 12.
- A. Petrunin and S. Zamora Barrera, *What is differential geometry: curves and surfaces*,
  arXiv:2012.11814v7: Lemma 2.23 pp. 25–26, Observation 3.10 and Theorem 3.11 p. 31, Theorem 4.1
  p. 41, Lemma 4.2 p. 42, Proposition 4.5 p. 43, Proposition 4.8 p. 44, Theorem 4.9 p. 45,
  Exercise 4.11 p. 46.
- A. Petrunin and S. Stadler, *Six proofs of the Fáry–Milnor theorem*, Amer. Math. Monthly;
  arXiv:2203.15137v2: Proposition 1 p. 2, §1 pp. 2–3, Crofton-type formula 2 p. 3,
  Proposition 3 pp. 3–4, Figure 1 p. 1.
- J. W. Milnor, *On the total curvature of knots*, Ann. of Math. 52 (1950), 248–257; I. Fáry,
  *Sur la courbure totale d'une courbe gauche faisant un nœud*, Bull. Soc. Math. France 77
  (1949), 128–138; W. Fenchel, *Über Krümmung und Windung geschlossener Raumkurven*, Math. Ann.
  101 (1929), 238–252; K. Borsuk, *Sur la courbure totale des courbes fermées*, Ann. Soc. Polon.
  Math. 20 (1947), 251–265: attributed through Sullivan and Petrunin–Stadler.
