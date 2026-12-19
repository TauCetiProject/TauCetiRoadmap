# Roadmap: the cotangent Laplacian of planar triangulations

**Summary.** Let `V` be a finite set in a Euclidean plane `E` and `T` a triangulation of `V`: a
geometric simplicial complex with vertex set `V` whose underlying space is the convex hull of `V`.
A function `f` on `V` has a piecewise linear interpolant `g` on `T`, affine on every triangle, and
its Dirichlet energy is `∫ ‖∇g‖²` over the convex hull of `V`. This roadmap proves the classical
facts that tie this energy to the angles of `T` and to Delaunay triangulations.

- **The cotangent formula.** The energy is `(1/2) ∑_{a, b ∈ V} w(a, b) (f a − f b)²`, where the
  cotangent weight `w(a, b)` is half the sum of the cotangents of the angles opposite the edge
  `ab` in the one or two triangles containing it; its bilinear form is
  `∫ ⟪∇g, ∇k⟫ = ∑_a h(a) (L f)(a)` for the cotangent Laplacian `L`.
- **Weights and Delaunay triangulations.** `T` is a Delaunay triangulation exactly when every edge
  shared by two triangles has a nonnegative weight; weights of edges on the boundary of the
  convex hull may be negative in a Delaunay triangulation. All Delaunay triangulations of `V` have
  the same weights, also when four points of `V` lie on a circle with no point of `V` strictly
  inside.
- **Rippa's theorem.** Flipping an edge so that the new edge is locally Delaunay does not raise the
  energy; an exact identity gives the change. So for every `f` every Delaunay triangulation
  minimises the energy over all triangulations.
- **Musin's harmonic index.** `∑_t (sum of squared sides of t)/(area of t)` equals four times the
  sum of the energies of the interpolated indicator functions of the points; every Lawson flip
  lowers it strictly, and every Delaunay triangulation has the smallest harmonic index, strictly
  smaller than that of every triangulation that is not Delaunay.

The roadmap DelaunayTriangulations supplies the triangulations, Delaunay and locally Delaunay
edges, flips, the existence of triangulations, the Delaunay lemma, the flip lemma, termination of
Lawson flips and the presence of strongly Delaunay edges in every Delaunay triangulation; this
roadmap adds the analytic side.
The integrals use Mathlib's volume of a finite-dimensional inner product space and its Fréchet
derivative and gradient.

Layer 0 fixes the objects. Layer 1 proves the cotangent formulas. Layer 2 relates the sign of the
weights to Delaunay edges and shows that the weights do not depend on the Delaunay triangulation.
Layer 3 proves the chord criterion, the flip identity and Rippa's
theorem. Layer 4 treats the harmonic index.

## Conventions

- **Carriers.** `E` is a real inner product space with `[FiniteDimensional ℝ E]`,
  `[MeasurableSpace E]`, `[BorelSpace E]` and `[DecidableEq E]` where the statements need them;
  a Euclidean plane is written `Module.finrank ℝ E = 2`. The measure is the volume of the inner
  product space (Mathlib's `measureSpaceOfInnerProductSpace`): an orthonormal parallelogram has
  area `1`. In 0.2 the carrier is any real vector space `F`.
- **Triangulations and flips.** `IsTriangulation`, `IsDelaunay`, `IsDelaunayTriangulation`,
  `IsLocallyDelaunay`, `IsFlip`, `IsLawsonFlip` and `triangles` are those of the roadmap
  DelaunayTriangulations (§§0.1–0.6). A triangle is a face with three points, an edge a face with
  two. `IsFlip T T' a b c d` says that `{a, b, c}` and `{a, b, d}` are triangles of `T`, `c ≠ d`,
  and that the faces of `T'` are those of `T` with `{a, b}`, `{a, b, c}`, `{a, b, d}` replaced by
  `{c, d}`, `{a, c, d}`, `{b, c, d}`.
- **Angles and cotangents.** `∠ p q r` is `EuclideanGeometry.angle`, in `[0, π]`; it is `π/2` when
  `p = q` or `r = q`. `Real.cot x = cos x / sin x`, so with Lean's division `cot 0 = cot π = 0`
  and `cot (π/2) = 0`.
- **Interpolants (0.2).** `IsPLInterpolant T f g` says that for every face `t` some affine
  `A : F →ᵃ[ℝ] ℝ` has `A v = f v` for `v ∈ t` and `g x = A x` for `x` in the convex hull of `t`.
  Only the values of `f` at vertices matter, and `g` is unconstrained off the underlying space.
- **Energy (0.3).** `dirichletEnergy S g = ∫ x in S, ‖fderiv ℝ g x‖ ^ 2`. The norm of the
  derivative is the length of the gradient. For an interpolant on a triangulation of `V` the
  integrand is the squared gradient of the affine piece in the interior of each triangle; the
  remaining points of the convex hull form a null set, where the derivative takes whatever value
  Mathlib's `fderiv` gives. Throughout, `E(g)` abbreviates `dirichletEnergy (convexHull ℝ V) g`.
- **Weights (0.4).** `cotWeight V T a b` is half the sum, over the triangles `t` of `T` with
  points in `V` containing `a` and `b`, of `cot ∠ a c b` for the points `c` of `t` other than `a`,
  `b`. It is `0` when no triangle contains both, and it is symmetric in `a`, `b`. For an edge of
  two triangles `{a, b, c}`, `{a, b, d}` it is `(cot ∠ a c b + cot ∠ a d b)/2`; for an edge of one
  triangle `{a, b, c}` it is `(cot ∠ a c b)/2`. The value at `a = b` is multiplied by `0` wherever
  it is used. `cotLaplacian V T f a = ∑ b ∈ V, w(a, b) (f a − f b)`.
- **Harmonic index (0.5).** `harmonicIndex V T` is the sum over `t ∈ triangles V T` of
  `(∑ p ∈ t, ∑ q ∈ t, dist p q ²) / (2 · area t)`, that is, the sum of the squared side lengths
  over the area; the area is the volume of the convex hull of `t`.
- **Hinges.** For a flip of `{a, b}` to `{c, d}`, the point `x₀` is the crossing of the open
  segments `(a, b)` and `(c, d)`, and `r_p = dist x₀ p` for `p ∈ {a, b, c, d}`.
- **Empty circles.** "Four points of `V` on an empty circle" means a four-point subset of `V` that
  is Delaunay with respect to `V`.

## Layer 0: definitions

### 0.1 Triangulations, Delaunay edges and flips

**Definitions** (`IsTriangulation`, `IsDelaunay`, `IsDelaunayTriangulation`,
`IsLocallyDelaunay`, `IsFlip`, `IsLawsonFlip`, `triangles`). Those of DelaunayTriangulations
§§0.1–0.6, unchanged.

*Needs:* DelaunayTriangulations §§0.1–0.6.

### 0.2 Piecewise linear interpolants

**Definition** (`IsPLInterpolant`). As in the conventions.

*Needs:* Mathlib `Geometry.SimplicialComplex`, `AffineMap`, `convexHull`.

### 0.3 Dirichlet energy

**Definition** (`dirichletEnergy`). As in the conventions.

*Needs:* Mathlib `measureSpaceOfInnerProductSpace`, `fderiv`.

### 0.4 Cotangent weights and the cotangent Laplacian

**Definitions** (`cotWeight`, `cotLaplacian`). As in the conventions.

*Needs:* §0.1; Mathlib `EuclideanGeometry.angle`, `Real.cot`.

**Checks.**
- Unit square, `T` with triangles `{(0,0), (1,0), (1,1)}` and `{(0,0), (1,1), (0,1)}`: the
  diagonal `{(0,0), (1,1)}` has opposite angles `π/2` at `(1,0)` and `(0,1)`, so weight `0`; each
  side lies in one triangle with opposite angle `π/4`, so weight `1/2`.

### 0.5 The harmonic index

**Definition** (`harmonicIndex`). As in the conventions.

*Needs:* §0.1; Mathlib `measureSpaceOfInnerProductSpace`.

**Checks.**
- For the single triangle `{(0,0), (1,0), (0,1)}` the squared sides are `1, 1, 2` and the area is
  `1/2`, so the harmonic index is `8`.

### Dependencies

§0.1 uses DelaunayTriangulations §§0.1–0.6; §§0.2–0.5 use Mathlib, and §§0.4–0.5 use §0.1.

## Layer 1: the energy of piecewise linear interpolants

### 1.1 The cotangent formula for one triangle

**Theorem** (`dirichletEnergy_affineMap_triangle`). In a Euclidean plane, for any points `p`, `q`,
`r` and affine `A : E →ᵃ[ℝ] ℝ`, the integral of `‖DA‖²` over the triangle `conv{p, q, r}` is
`(cot ∠ q p r (A q − A r)² + cot ∠ p q r (A p − A r)² + cot ∠ p r q (A p − A q)²)/2`. (Stated as an
observation in Bobenko–Springborn, §1, where the
formula is attributed to Duffin; proved here.)

No nondegeneracy hypothesis is needed: for collinear or coincident points both sides are `0`.

*Needs:* §0.3; Mathlib `MeasureTheory.setIntegral_const`,
`MeasureTheory.Measure.addHaar_image_linearMap`,
`MeasureTheory.Measure.addHaar_affineSubspace`, `ContinuousLinearMap.fderiv`, `fderiv_add_const`,
`EuclideanGeometry.law_cos`, `Real.cos_pi_div_two`.

*Route.* The derivative of `A` is its linear part at every point, so the left side is
`area · ‖∇A‖²`. If `p`, `q`, `r` are collinear the triangle lies in a line, of volume `0`
(`addHaar_affineSubspace`), and every angle is `0`, `π` or `π/2`, whose cotangents are `0`.
Otherwise
let `S = area > 0`; the triangle is the image of the standard triangle of area `1/2` under an
affine map whose linear part has determinant `±2S` in an orthonormal basis
(`addHaar_image_linearMap`). Let `λ_p`, `λ_q`, `λ_r` be the barycentric coordinates, affine with
`λ_p + λ_q + λ_r = 1`, and `A = ∑ A(v) λ_v`. With `J` the rotation by `π/2` and `(p, q, r)`
counterclockwise, `∇λ_p = J(r − q)/(2S)`, and cyclically. Hence for `p ≠ q` (third vertex `r`),
`⟪∇λ_p, ∇λ_q⟫ = ⟪r − q, p − r⟫/(4S²) = −‖q − r‖ ‖p − r‖ cos ∠ p r q/(4S²)`, which is
`−cot ∠ p r q/(2S)`, using
`2S = ‖q − r‖ ‖p − r‖ sin ∠ p r q`. Since `∑ ∇λ_v = 0`, the matrix `M_{uv} = S ⟪∇λ_u, ∇λ_v⟫` has
zero row sums, so `S ‖∇A‖² = ∑_{u,v} A(u) A(v) M_{uv} = −∑_{u<v} M_{uv} (A u − A v)²`, which is
the right side.

**Checks.**
- `p = (0,0)`, `q = (1,0)`, `r = (0,1)`, `A(x, y) = x`: the left side is `(1/2) · 1 = 1/2`; on the
  right, `cot ∠ q p r = cot (π/2) = 0`, the term at `q` has `(A p − A r)² = 0`, and the term at `r`
  is `cot (π/4) · 1 = 1`, giving `1/2`.
- `p = (0,0)`, `q = (1,0)`, `r = (2,0)`, any `A`: the angles are `0`, `π`, `0`, both sides are
  `0`.

### 1.2 The bilinear cotangent formula

**Theorem** (`integral_inner_gradient_eq_sum_mul_cotLaplacian`). In a Euclidean plane, let `T`
triangulate `V` and let `g`, `k` be piecewise linear interpolants of `f`, `h` on `T`. Then
`∫_{conv V} ⟪∇g, ∇k⟫ = ∑_{a ∈ V} h(a) (L f)(a)`, where `L` is the cotangent Laplacian of 0.4 and
`∇` is Mathlib's `gradient`. In finite-element language: the P1 stiffness matrix of `T` is the
cotangent Laplacian. (Bobenko–Springborn, §1, the Laplacian as the gradient of the energy; proved
here.)

*Needs:* §§0.1–0.4, §1.1; Mathlib
`Geometry.SimplicialComplex.convexHull_inter_convexHull`, `Geometry.SimplicialComplex.down_closed`,
`MeasureTheory.Measure.addHaar_affineSubspace`, `InnerProductSpace.toDual`,
`EuclideanGeometry.angle_comm`.

*Route.* Every face of `T` is a subset of `V` (its points are vertices by `down_closed`), so the
triangles of `T` are `triangles V T`. The convex hull of `V` is the union of the hulls of the
faces; faces with at most two points, and the pairwise intersections of triangles (hulls of at
most two common points), lie in finitely many lines, a null set. In the interior of a triangle
`t`, `g` and `k` coincide near the point with affine maps `A_t`, `B_t`, so their gradients are
those of `A_t`, `B_t`. Hence the integral is `∑_t area(t) ⟪∇A_t, ∇B_t⟫`; by polarisation of 1.1
(applied to `A_t + B_t` and `A_t − B_t`) each term is
`∑_{edges {u, v} of t} (cot θ_t(u, v)/2) (f u − f v)(h u − h v)`, `θ_t(u, v)` the angle of `t`
opposite `uv`. Collecting edges, the sum is `∑_{unordered {u, v}} w(u, v) (f u − f v)(h u − h v)`,
that is `(1/2) ∑_{a, b ∈ V} w(a, b) (f a − f b)(h a − h b)`. Expanding and using
`w(a, b) = w(b, a)` (`angle_comm`) gives `∑_a h(a) ∑_b w(a, b)(f a − f b)`. If `V` lies on a line
there is
no triangle, the hull is null, and both sides are `0`.

### 1.3 The cotangent formula for a triangulation

**Theorem** (`dirichletEnergy_eq_sum_cotWeight`). In a Euclidean plane, for `T` a triangulation
of `V` and `g` a piecewise linear interpolant of `f`,
`E(g) = (1/2) ∑_{a ∈ V} ∑_{b ∈ V} w(a, b) (f a − f b)²`, that is, the sum over edges of
`w (f a − f b)²`. (Bobenko–Springborn, §1; Duffin. Proved here.)

*Needs:* §0.3, §1.2; Mathlib `InnerProductSpace.toDual`.

*Route.* Take `h = f`, `k = g` in 1.2: `⟪∇g, ∇g⟫ = ‖fderiv ℝ g‖²` because `toDual` is an
isometry, and `∑_a f(a) (L f)(a) = (1/2) ∑_{a,b} w(a, b) (f a − f b)²` by the symmetrisation of
1.2.

**Checks.**
- Unit square, `f = xy` at the corners (`f = 1` at `(1,1)`, `0` elsewhere). With the diagonal
  `{(0,0), (1,1)}` the interpolant is `y` on `{(0,0), (1,0), (1,1)}` and `x` on
  `{(0,0), (1,1), (0,1)}`, energy `1/2 + 1/2 = 1`; the weights of 0.4 give
  `(1/2)(1)² + (1/2)(1)² = 1` from the two sides at `(1,1)`, the diagonal contributing
  `0 · (1)²`. With the other diagonal the interpolant
  is `0` on `{(0,0), (1,0), (0,1)}` and `x + y − 1` on `{(1,0), (1,1), (0,1)}`, energy
  `(1/2) · 2 = 1`.

### Examples

- For `f` affine the energy is `area(conv V) · ‖∇f‖²` on every triangulation: the interpolant
  agrees with `f` on `conv V`.

### Dependencies

§1.1 uses §0.3; §1.2 uses §§0.1–0.4 and §1.1; §1.3 uses §0.3 and §1.2.

## Layer 2: the sign of the weights

### 2.1 The hinge lemma

**Theorem** (`sOppSide_and_eq_of_mem_faces`). In a Euclidean plane, if `{a, b, c}` and
`{a, b, d}` are triangles of a simplicial complex `T` with `c ≠ d`, then `c` and `d` lie strictly
on opposite sides of the line `ab`, and every triangle of `T` containing `a` and `b` is one of
the two. (Proved here.)

*Needs:* Mathlib `Geometry.SimplicialComplex.convexHull_inter_convexHull`,
`Geometry.SimplicialComplex.indep`.

*Route.* The two triangles are affinely independent and meet in the hull of `{a, b}`. Let `ℓ` be
a nonzero affine function vanishing on the line `ab` (it exists as `E` is a plane); `ℓ(c)` and
`ℓ(d)` are nonzero. Suppose they have the same sign. With `m` the midpoint of `ab`, the
barycentric coordinates of points near `m` with respect to `(a, b, c)` are near `(1/2, 1/2, 0)`,
and the third one is positive exactly on `c`'s side; so a small half-disc around `m` on `c`'s side
lies in the hull of `{a, b, c}`, and likewise in that of `{a, b, d}`. Its points off the line are
common points outside the hull of `{a, b}`, a contradiction. So `ℓ(c) ℓ(d) < 0`, and the point `z`
where the segment `[c, d]` meets the line gives `c − z` and `z − d` on the same ray, which is the
strict opposite-side relation. A third triangle `{a, b, e}` with `e ∉ {c, d}` would have `e` on
the side of `c` or of `d`, against the first part applied to that pair.

### 2.2 The sign lemma

**Theorem** (`cot_add_cot_nonneg_tfae`). In a real inner product space, let `c` and `d` lie
strictly on opposite sides of the line `ab`. The following are equivalent: (i)
`cot ∠ a c b + cot ∠ a d b ≥ 0`; (ii) `∠ a c b + ∠ a d b ≤ π`; (iii) `{a, b}` is Delaunay with
respect to `{a, b, c, d}`.
(Bobenko–Springborn, Lemma 9 and the identity before Proposition 17; proved here.)

*Needs:* §0.1; Mathlib `Real.cot_eq_cos_div_sin`, `Real.sin_add`,
`Real.sin_pos_of_pos_of_lt_pi`.

*Route.* If `a = b`, the hypothesis puts `a` strictly between `c` and `d`; the angles are `0`, so
(i) and (ii) hold, and the sphere of radius `0` at `a` gives (iii). Let `a ≠ b`. The segment
`[c, d]` meets the line `ab`, so the four points lie in a plane `P`. A sphere with centre `o` and
radius `ρ` through `a` meets `P` in the circle with centre the orthogonal projection `o'` of `o`
onto `P` and squared radius `ρ² − ‖o − o'‖²`; a point of `P` is strictly inside the one exactly
when it is strictly inside the other, and every circle of `P` is the trace of the sphere with the
same centre and radius. So (iii) may be read in `P`, where the rest of the argument takes place.
Let `m` be the midpoint of `a` and `b`, `h = ‖a − m‖ > 0`, `u` the unit vector along `b − a`, `n`
the unit vector of `P` orthogonal to `u` pointing to `c`'s side, `σ(x) = ⟪x − m, n⟫`, so
`σ(c) > 0 > σ(d)`. A circle of `P` through `a` and `b` has its centre on the line `m + ℝ n`:
centre `m + t n`, radius
`√(h² + t²)`. For any `x`, `‖x − m − t n‖² − (h² + t²) = ‖x − m‖² − h² − 2 t σ(x)`, so with
`φ(x) = (‖x − m‖² − h²)/(2σ(x))` a point with `σ > 0` is strictly inside exactly when `t > φ(x)`
and one with `σ < 0` exactly when `t < φ(x)`. Hence (iii) holds iff some `t` has
`φ(d) ≤ t ≤ φ(c)`, iff `φ(d) ≤ φ(c)`. On the other hand `⟪a − x, b − x⟫ = ‖x − m‖² − h²` and
`‖a − x‖ ‖b − x‖ sin ∠ a x b = 2h |σ(x)|` (twice the area of the triangle `a x b`), so
`cot ∠ a c b = φ(c)/h` and `cot ∠ a d b = −φ(d)/h`: (i) ⇔ (iii). Finally `α = ∠ a c b` and
`β = ∠ a d b` lie in `(0, π)`, and `cot α + cot β = sin(α + β)/(sin α sin β)` with
`α + β ∈ (0, 2π)`, which is `≥ 0` iff `α + β ≤ π`: (i) ⇔ (ii).

**Checks.**
- `a = (0,0)`, `b = (4,0)`, `c = (2,1)`, `d = (2,−1)`: the cotangent
  `cot ∠ a c b = ⟪a − c, b − c⟫/|det(a − c, b − c)|` is `−3/4`, likewise at `d`, so (i) fails; the
  circles through `a`, `b` have centres `(2, t)`, and
  `c` is strictly inside for `t > −3/2`, `d` for `t < 3/2`, so (iii) fails.
- Exchanging roles, `a = (2,1)`, `b = (2,−1)`, `c = (0,0)`, `d = (4,0)`: both cotangents are
  `3/4`, and the circle with centre `(2, 0)` and radius `1` has `c`, `d` outside: (i) and (iii)
  hold.

### 2.3 Nonnegative interior weights characterise Delaunay triangulations

**Theorem** (`isDelaunayTriangulation_iff_cotWeight_nonneg`). In a Euclidean plane, a
triangulation `T` of `V` is a Delaunay triangulation if and only if `w(a, b) ≥ 0` whenever
`{a, b, c}` and `{a, b, d}` are triangles of `T` with `c ≠ d`. (Bobenko–Springborn's
Proposition 17 states this for surfaces and for all weights; it holds for the weights of interior
edges only, see the first Check. Proved here.)

The restriction to edges of two triangles is needed: weights of boundary edges can be negative in a
Delaunay triangulation (Check below).

*Needs:* §0.1, §0.4, §§2.1–2.2; DelaunayTriangulations §2.2; Mathlib
`Geometry.SimplicialComplex.down_closed`.

*Route.* For such `a, b, c, d`, 2.1 shows that `{a, b, c}` and `{a, b, d}` are the only triangles
containing `a` and `b`, with `c`, `d` strictly on opposite sides of `ab`; they lie in
`triangles V T`, so `w(a, b) = (cot ∠ a c b + cot ∠ a d b)/2`, and `{a, b}` is an edge
(`down_closed`). Their union is `{a, b, c, d}`, so `{a, b}` is locally Delaunay iff `{a, b}` is
Delaunay with respect to `{a, b, c, d}`, iff `w(a, b) ≥ 0` by 2.2. An edge of fewer than two
triangles is locally Delaunay. So the right side says that every edge is locally Delaunay, which
is equivalent to `T` being Delaunay by the Delaunay lemma (DelaunayTriangulations §2.2).

**Checks.**
- `V = {(0,0), (2,0), (1, 1/2)}`, `T` the single triangle: it is Delaunay (its circumcircle
  contains no other point), and the right side holds vacuously; but the boundary edge
  `{(0,0), (2,0)}` has opposite angle with cosine `−3/5`, so its cotangent is `−3/4`
  and `w = −3/8`.
- The kite `V = {(0,0), (4,0), (2,1), (2,−1)}` with diagonal `{(0,0), (4,0)}` has interior weight
  `−3/4` (the first Check of 2.2) and is not Delaunay; the other diagonal has weight `3/4`.

### 2.4 Delaunay triangulations have the same weights

**Theorem** (`cotWeight_eq_of_isDelaunayTriangulation`). In a Euclidean plane, if `D` and `D'` are
Delaunay triangulations of `V`, then `w_D(a, b) = w_{D'}(a, b)` for all points `a`, `b`. Hence,
by 1.3, piecewise linear interpolants of the same `f` on `D` and on `D'` have the same energy.
No hypothesis on cocircular points is needed. (Bobenko–Springborn, Definition 16 and the remark
after it, through the Delaunay tessellation; proved here by another argument.)

*Needs:* §0.1, §0.4, §2.1, §2.3; DelaunayTriangulations §1.3; Mathlib
`Geometry.SimplicialComplex.convexHull_inter_convexHull`, `Geometry.SimplicialComplex.down_closed`,
`Geometry.SimplicialComplex.indep`, `Set.Finite.isClosed_convexHull`.

*Route (proved here).* Both weights are `0` when `a = b` (for `c ≠ a`, `∠ a c a = 0` and
`cot 0 = 0`) and when `a` or `b` is not in `V` (the triangles of `triangles V T` are subsets of
`V`). Let `a ≠ b` lie in `V`. Let `m` be their midpoint, `h = ‖a − m‖ > 0`, `n` a unit vector
orthogonal to `b − a`, `σ(x) = ⟪x − m, n⟫`, and `φ(x) = (‖x − m‖² − h²)/(2σ(x))` when
`σ(x) ≠ 0`. A circle through `a` and `b` has its centre on the perpendicular bisector `m + ℝ n`
(`E` is a plane), so it is the circle `C_t` with centre `m + t n` and radius `√(h² + t²)`, and
`‖x − m − t n‖² − (h² + t²) = ‖x − m‖² − h² − 2tσ(x)`, which is `2σ(x)(φ(x) − t)` when
`σ(x) ≠ 0`. Since `⟪a − x, b − x⟫ = ‖x − m‖² − h²` and
`‖a − x‖ ‖b − x‖ sin ∠ a x b = 2h |σ(x)|` (twice the area of the triangle `a x b`),
`cot ∠ a x b = φ(x)/h` when `σ(x) > 0` and `−φ(x)/h` when `σ(x) < 0`.
For a sign `s ∈ {+, −}` let `V_s` be the set of `x ∈ V` with `s σ(x) > 0`, call the
side `s` occupied when `V_s ≠ ∅`, and let then `μ_s` be the least value of `cot ∠ a x b` over
`x ∈ V_s`. Put `Ω = (1/2) ∑ μ_s` over the occupied sides; it depends on `V`, `a` and `b` only.
Let `T` be a Delaunay triangulation of `V`.

(a) *A triangle has the least cotangent of its side.* Let `{a, b, c}` be a triangle of `T` with
`c ∈ V_s`. It is Delaunay with respect to `V`; its sphere passes through `a` and `b`, so it is
some `C_t`, and through `c`, so `t = φ(c)`. No `x ∈ V_s` is strictly inside it:
`2σ(x)(φ(x) − φ(c)) ≥ 0`. For `s = +` this is `φ(x) ≥ φ(c)`, for `s = −` it is `φ(x) ≤ φ(c)`;
in both cases `cot ∠ a x b ≥ cot ∠ a c b`. So `cot ∠ a c b = μ_s`.

(b) *An edge has a triangle on each occupied side.* Let `{a, b}` be a face of `T` and `v ∈ V_s`.
The points `x_k = m + (v − m)/k`, `k ≥ 1`, lie in `conv V = T.space` and have
`s σ(x_k) = s σ(v)/k > 0`. As `T` has finitely many faces, one face `ρ` has infinitely many
`x_k` in its hull, which is closed (`Set.Finite.isClosed_convexHull`), so
`m ∈ conv ρ ∩ conv {a, b} = conv (ρ ∩ {a, b})` (`convexHull_inter_convexHull`). The midpoint
`m` is not in the hull of `∅`, `{a}` or `{b}`, so `{a, b} ⊆ ρ`. As `σ` is affine and
`s σ(x_k) > 0` for a point of `conv ρ`, some `c ∈ ρ` has `s σ(c) > 0`. The set `ρ` is affinely
independent (`indep`) in a plane, so it has at most three points: `ρ = {a, b, c}` is a triangle of
`T` with `c ∈ V_s`.

(c) *The weight.* If `{a, b}` is not a face of `T`, no face contains `a` and `b` (`down_closed`)
and `w_T(a, b) = 0`. If it is a face, the third point of a triangle of `T` containing `a` and `b`
is off the line `ab` (affine independence), so it lies in `V₊` or in `V₋`; two such triangles
with different third points lie on opposite sides (2.1), and each occupied side has one (b). By
(a), `w_T(a, b) = Ω`. So `w_T(a, b)` is `Ω` when `{a, b}` is a face of `T` and `0` otherwise.

(d) *An edge with `Ω ≠ 0` is strongly Delaunay.* Let `{a, b}` be a face of `T` with `Ω ≠ 0`. A
point `x ∈ V` on the line `ab` other than `a`, `b` is not in the segment `[a, b]` (else
`x ∈ conv {x} ∩ conv {a, b} = conv ({x} ∩ {a, b}) = ∅`), so `‖x − m‖ > h` and `x` is strictly
outside every `C_t`. If both sides are occupied, (b) gives triangles `{a, b, c}`, `{a, b, d}` of
`T` with `c ∈ V₊`, `d ∈ V₋`, and 2.3 gives `Ω = w_T(a, b) ≥ 0`, so `Ω > 0`. Since
`μ₊ = min_{V₊} φ/h` and `μ₋ = −max_{V₋} φ/h`, this says `max_{V₋} φ < min_{V₊} φ`; take `t`
strictly between. If only `V₊` is occupied take `t < min_{V₊} φ`, and if only `V₋`,
`t > max_{V₋} φ`. In each case `2σ(x)(φ(x) − t) > 0` for every `x ∈ V₊ ∪ V₋`, so `C_t` passes
through `a` and `b` and its closed disc contains no other point of `V`: `{a, b}` is strongly
Delaunay with respect to `V` (DelaunayTriangulations §0.2). If no side is occupied, `Ω = 0`.

(e) *Conclusion.* If `Ω = 0`, both weights are `0` by (c). If `Ω ≠ 0` and `{a, b}` is a face of
`D`, it is strongly Delaunay by (d), nonempty and affinely independent (`a ≠ b`), so it is a face
of `D'` (DelaunayTriangulations §1.3); by symmetry `{a, b}` is a face of both or of neither, and
(c) gives the same weight.

**Checks.**
- `V = {(0,0), (2,0), (2,2), (0,2), (3,1)}`: the four corners of the square lie on a circle with
  no point of `V` inside, and the two Delaunay triangulations are the two diagonals of the square
  together with the triangle `{(2,0), (2,2), (3,1)}`. Both give weight `1/2` to the four sides of
  the square (on `{(2,0), (2,2)}`: `(cot (π/4) + cot (π/2))/2`) and to `{(2,0), (3,1)}`,
  `{(2,2), (3,1)}`, and `0` to every other pair, the diagonal of each having opposite angles
  `π/2`.
- The hypothesis that `T` is Delaunay is needed: the triangulation of the same `V` with triangles
  `{(0,0), (2,0), (3,1)}`, `{(0,0), (3,1), (2,2)}`, `{(0,0), (2,2), (0,2)}` gives the edge
  `{(0,0), (3,1)}` weight `−1/2` (opposite angles with cotangents `−1` at `(2,0)` and `0` at
  `(2,2)`).

### Dependencies

§2.1 uses Mathlib only; §2.2 uses §0.1; §2.3 uses §0.1, §0.4, §§2.1–2.2 and
DelaunayTriangulations §2.2; §2.4 uses §0.1, §0.4, §2.1, §2.3 and DelaunayTriangulations §1.3.

## Layer 3: Rippa's theorem

### 3.1 The chord criterion

**Theorem** (`isDelaunay_iff_mul_dist_le`). In a real inner product space, let `a`, `b`, `c` be
not collinear and let `x₀` lie in the open segments `(a, b)` and `(c, d)`. Then `{c, d}` is
Delaunay with respect to `{a, b, c, d}` if and only if `r_c r_d ≤ r_a r_b`. (Proved here; it is the
intersecting chords theorem read as an inequality.)

*Needs:* §0.1; Mathlib `Affine.Simplex.circumsphere`, `Affine.Simplex.mem_circumsphere`.

*Route.* Since `c` is off the line `ab` and `x₀` is on it, `c ≠ d`, `x₀ ∉ {a, b, c, d}`, `d` is
off the line `ab`, and `b` is off the line `cd`. Write `c = x₀ − r_c w`, `d = x₀ + r_d w`,
`a = x₀ − r_a u`, `b = x₀ + r_b u` with unit `u`, `w`. For a sphere through `c` and `d` with
centre `o` and radius `ρ`, put `y = x₀ − o`; the two equations `‖y − r_c w‖² = ρ²`,
`‖y + r_d w‖² = ρ²`, multiplied by `r_d` and `r_c` and added, give `‖y‖² − ρ² = −r_c r_d`. So
`q(s) = ‖x₀ + s u − o‖² − ρ² = s² + 2 s ⟪u, y⟫ − r_c r_d` has roots `s₋ < 0 < s₊` with
`s₋ s₊ = −r_c r_d`, and the point `x₀ + s u` is strictly inside exactly when `s₋ < s < s₊`. (⇒) If
the sphere has `a` and `b` not strictly inside, then `r_a ≥ −s₋` and `r_b ≥ s₊`, so
`r_a r_b ≥ r_c r_d`. (⇐) The points `c`, `d`, `b` are affinely independent; take the sphere of
their circumsphere (`Affine.Simplex.circumsphere`). Its `q` vanishes at `r_b > 0`, so `s₊ = r_b`
and `s₋ = −r_c r_d/r_b ≥ −r_a`: neither `a` nor `b` is strictly inside, and `c`, `d` are on it.

**Checks.**
- The kite of 2.3: `x₀ = (2,0)`, `r_a = r_b = 2` for `a = (0,0)`, `b = (4,0)`, `r_c = r_d = 1` for
  `c = (2,1)`, `d = (2,−1)`. Since `1 ≤ 4`, `{c, d}` is Delaunay; since `4 ≤ 1` fails, `{a, b}` is
  not (2.2, first Check).
- The non-collinearity hypothesis is needed: `c = (−1,0)`, `d = (1,0)`, `a = (−2,0)`,
  `b = (1/2,0)`, `x₀ = (0,0)` satisfy the segment hypothesis and `r_c r_d = 1 ≤ 1 = r_a r_b`, but
  `b` lies on the open chord `(c, d)` and so strictly inside every circle through `c` and `d`:
  `{c, d}` is not Delaunay.

### 3.2 The flip comparison identity

**Theorem** (`dirichletEnergy_sub_dirichletEnergy_of_isFlip`). In a Euclidean plane, let `T`
triangulate `V`, let `IsFlip T T' a b c d`, let `x₀` lie in the open segments `(a, b)` and
`(c, d)`, and let `g`, `g'` be piecewise linear interpolants of the same `f` on `T`, `T'`. With
`θ = ∠ a x₀ c`,
`E(g) − E(g') = (g x₀ − g' x₀)² (r_a + r_b)(r_c + r_d)(r_a r_b − r_c r_d) / N`, where
`N = 2 sin θ · r_a r_b r_c r_d`.
(Bobenko–Springborn, the comparison formula before Proposition 14, and Glickenstein, Lemma 32
with zero weights, where the proof is a coefficient computation; the route below is a different
proof. The printed formula holds for the energy without the factor `1/2` that Bobenko–Springborn's
§1 puts in front of the integral, as the first Check shows.)

Here `g x₀ = (r_b f a + r_a f b)/(r_a + r_b)` and `g' x₀ = (r_d f c + r_c f d)/(r_c + r_d)`.

*Needs:* §0.1, §1.1, §1.3; Mathlib `EuclideanGeometry.law_cos`.

*Route (proved here).* (a) *`T'` triangulates `V`.* The flip leaves the one-point faces alone, so
the vertex sets agree. As `x₀ ∈ [c, d]`, the hull of `{a, c, d}` is the union of the hulls of
`{a, c, x₀}` and `{a, x₀, d}` (a point `α a + γ c + δ d` is written with `x₀` and `c`, or with
`x₀` and `d`, according to the sign of `γ u − δ(1 − u)`, where `x₀ = (1 − u) c + u d`), and as
`x₀ ∈ [a, b]` these lie in the hulls of `{a, b, c}` and `{a, b, d}`; the same holds for `{b, c, d}`
and in the other direction. So the quadrilateral `Q`, the union of the two old triangles, is the
union of the two new ones, and `T'.space = T.space`.
(b) *Localisation.* By 1.3 for `T` and for `T'`, and by writing each weight as its defining sum
over triangles, `E(g) − E(g')` is a sum of contributions of the triangles of `T` not in `T'`
minus those of `T'`
not in `T`, that is, by 1.1, `Q(f) = E_{abc} + E_{abd} − E_{acd} − E_{bcd}`, where `E_t` is the
energy on `t` of the affine interpolant of `f`. `Q` is a quadratic form in `(f a, f b, f c, f d)`.
(c) *Invariance.* For `t = (p, q, r)` counterclockwise, `area(t) ∇A_t = (1/2) ∑_cyc f(p) J(r − q)`,
since the barycentric coordinate `λ_p` has gradient `J(r − q)/(2 area(t))`: this vector is
orthogonal to `r − q` and `⟪J(r − q), p − q⟫ = det(r − q, p − q) = 2 area(t)`.
In the sum over the two triangles of a hinge at a vertex `p`, these vectors telescope to
`(1/2) J(p⁺ − p⁻)`, where `p⁻`, `p⁺` are the neighbours of `p` on the boundary of `Q`; this is the
same for both hinges. For affine `ℓ`, `E_t(f + ℓ) − E_t(f) = 2 area(t) ⟪∇A_t, ∇ℓ⟫ + E_t(ℓ)`, so
`Q(f + ℓ) − Q(f) = Q(ℓ) = 0` (for affine `ℓ` both hinges interpolate `ℓ` exactly and the energy
is `area(Q) ‖∇ℓ‖²`).
(d) *Factorisation.* The restrictions of affine functions to `{a, b, c, d}` form a
three-dimensional space `W` (the points are not collinear). `Q` is constant on cosets of `W` and
homogeneous of degree `2`, and `D(f) = g x₀ − g' x₀` is a linear form vanishing on `W` with
`D(1_c) = −r_d/(r_c + r_d) ≠ 0`, where `1_c` is the indicator of `c`. Hence `Q = κ D²` with
`κ = Q(1_c)/D(1_c)²`.
(e) *The constant.* By 1.1 the energy of the indicator of a vertex on a triangle is
`ℓ²/(4 · area)`, `ℓ` the opposite side. The distance from `p` to the line `cd` (or `ab`) is
`r_p sin θ`, and `∠ a x₀ d = π − θ`. So
`E_{abc}(1_c) = (r_a + r_b)/(2 r_c sin θ)`, `E_{abd}(1_c) = 0`, and, by `law_cos`,
`‖a − d‖² = r_a² + r_d² + 2 r_a r_d cos θ`, `‖b − d‖² = r_b² + r_d² − 2 r_b r_d cos θ`, whence
`E_{acd}(1_c) + E_{bcd}(1_c) = (r_a + r_b + r_d² (1/r_a + 1/r_b))/(2 (r_c + r_d) sin θ)`. The
difference is `(r_a + r_b) r_d (r_a r_b − r_c r_d)/(2 sin θ · r_a r_b r_c (r_c + r_d))`, and
dividing by `D(1_c)² = r_d²/(r_c + r_d)²` gives the stated `κ`.

**Checks.**
- The kite of 2.3 flipped from `{(0,0), (4,0)}` to `{(2,1), (2,−1)}`, `f` the indicator of `(0,0)`:
  `E(g) = 5/4`, `E(g') = 1/2`. Here `g x₀ = 1/2`, `g' x₀ = 0`, `sin θ = 1`, and the right side is
  `(1/4) · 4 · 2 · (4 − 1)/(2 · 4) = 3/4 = 5/4 − 1/2`.
- Unit square, `f = xy`: the two energies are both `1` (1.3, Check), and indeed all four `r_p`
  equal `√2/2`, so `r_a r_b − r_c r_d = 0`.

### 3.3 Rippa's theorem

**Theorem** (`dirichletEnergy_le_of_isFlip`). In a Euclidean plane, if `T` triangulates `V`,
`IsFlip T T' a b c d`, and `{c, d}` is locally Delaunay in `T'`, then `E(g') ≤ E(g)` for
piecewise linear interpolants `g`, `g'` of the same `f` on `T`, `T'`. (Rippa; Bobenko–Springborn,
"Rippa's Theorem" in §2; Glickenstein, Theorem 30.)

In particular a Lawson flip never raises the energy, since by DelaunayTriangulations §2.3 the new
edge is locally Delaunay.

*Needs:* §§2.1, 3.1–3.2.

*Route (proved here from 3.1 and 3.2).* By 2.1 for `T`, `c` and `d` are strictly on opposite
sides of the line `ab`; by 2.1 for the complex `T'` and its triangles `{c, d, a}`, `{c, d, b}`,
`a` and `b` are strictly on opposite sides of the line `cd`. The two lines are distinct (`c` is
off `ab`), so the segment `[c, d]` meets the line `ab` and the segment `[a, b]` meets the line
`cd` in their single common point `x₀`, which lies in both open segments. The two triangles of
`T'` on `{c, d}` are distinct with union `{a, b, c, d}`, so local Delaunayness gives that `{c, d}`
is Delaunay with respect to `{a, b, c, d}`, and 3.1 gives `r_c r_d ≤ r_a r_b`. In 3.2 the
denominator is positive (`θ ∈ (0, π)` as `a`, `x₀`, `c` are not collinear), so `E(g) − E(g') ≥ 0`.

### 3.4 A Delaunay triangulation minimises the energy

**Theorem** (`exists_isDelaunayTriangulation_dirichletEnergy_le`). In a Euclidean plane, for
every finite `V` and every `f`, some Delaunay triangulation `D` of `V` has `E(g_D) ≤ E(g_T)` for
every triangulation `T` of `V` and all piecewise linear interpolants `g_D`, `g_T` of `f` on `D`,
`T`. (Bobenko–Springborn, after Rippa's Theorem; Glickenstein, Theorem 30, last sentence.)

*Needs:* §3.3; DelaunayTriangulations §§2.1–2.4; Tau Ceti
`Geometry.SimplicialComplex.eqOn_of_simplexwise_affine`,
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`; Mathlib
`Geometry.SimplicialComplex.ext`, `Convex.addHaar_frontier`.

*Route (proved here).* The energy of an interpolant on a triangulation `T` of `V` does not depend
on the interpolant, which exists (Tau Ceti's
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`, the faces being finitely
many): two interpolants agree on `conv V` (`Geometry.SimplicialComplex.eqOn_of_simplexwise_affine`,
both being equal to `f` at the vertices), hence near every interior point,
and the frontier of the convex set `conv V` is null (`Convex.addHaar_frontier`). A triangulation is
determined by its faces (`ext`), which are subsets of `V`, so there are finitely many, and at least
one (DelaunayTriangulations §2.1). Let `T₀` minimise the energy. While `T_i` is not Delaunay, by
DelaunayTriangulations §2.2 some edge `{a, b}` is not locally Delaunay, so it lies in two triangles
`{a, b, c}`, `{a, b, d}` with `c ≠ d`, and DelaunayTriangulations §2.3 gives a triangulation
`T_{i+1}` with `IsFlip T_i T_{i+1} a b c d` and `{c, d}` locally Delaunay; by 3.3 it is again a
minimiser. These are Lawson flips, so by DelaunayTriangulations §2.4 there are at most
`(#V).choose 2` of them, and the last triangulation is a Delaunay minimiser.

### 3.5 The Delaunay triangulation minimises the energy

**Theorem** (`dirichletEnergy_le_of_isDelaunayTriangulation`). In a Euclidean plane, if `D` is a
Delaunay triangulation of `V`, then `E(g_D) ≤ E(g_T)` for every triangulation `T` of `V`, every
`f` and all piecewise linear interpolants `g_D`, `g_T` of `f` on `D`, `T`. (Bobenko–Springborn,
after Rippa's Theorem in §2; Glickenstein, Theorem 30.)

*Needs:* §1.3, §2.4, §3.4; Tau Ceti
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`.

*Route (proved here).* By 3.4 some Delaunay triangulation `D₀` of `V` has `E(g₀) ≤ E(g_T)` for
every piecewise linear interpolant `g₀` of `f` on `D₀`, and one exists (Tau Ceti's
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`, the faces being finitely
many). By 1.3, `E(g_D)` and `E(g₀)` are `(1/2) ∑_{a, b ∈ V} w(a, b) (f a − f b)²` for the weights
of `D` and of `D₀`, which agree by 2.4. So `E(g_D) = E(g₀) ≤ E(g_T)`.

**Checks.**
- Convex pentagon `V = {(0,0), (4,0), (5,3), (2,5), (−1,3)}`: the only four concyclic points are
  those other than `(2,5)`, on the circle with centre `(2, 7/3)` and squared radius `85/9`, which
  has `(2,5)` strictly inside. The five triangulations are the fans from the vertices, and only
  the fan from `(2,5)` is Delaunay. For `f` the indicator of `(0,0)`, that fan has the least
  energy among the five.
- `V = {(5,0), (3,4), (−3,4), (−4,−3), (0,−5)}`, five points on the circle of radius `5` about
  the origin: the five triangulations are the fans from the vertices, all Delaunay, and they
  have the same energy for every `f`.

### Dependencies

§3.1 uses §0.1; §3.2 uses §0.1, §1.1 and §1.3; §3.3 uses §§2.1, 3.1–3.2; §3.4 uses §3.3,
DelaunayTriangulations §§2.1–2.4 and Tau Ceti; §3.5 uses §1.3, §2.4, §3.4 and Tau Ceti.

## Layer 4: the harmonic index

### 4.1 The harmonic index as a sum of energies

**Theorem** (`harmonicIndex_eq_four_mul_sum_dirichletEnergy`). In a Euclidean plane, for `T` a
triangulation of `V` and, for each `x ∈ V`, `g_x` a piecewise linear interpolant on `T` of the
indicator of `x`, `harmonicIndex V T = 4 ∑_{x ∈ V} E(g_x)`. (Bobenko–Springborn, proof of
Theorem 15, where the energy carries a factor `1/2`; proved here.)

*Needs:* §0.5, §1.3; Mathlib `EuclideanGeometry.law_cos`.

*Route.* For a triangle with sides `ℓ_p` opposite `p`, area `S` and angles `θ_p`,
`ℓ_q ℓ_r cos θ_p = (ℓ_q² + ℓ_r² − ℓ_p²)/2` (`law_cos`) and `ℓ_q ℓ_r sin θ_p = 2S`, so
`cot θ_p = (ℓ_q² + ℓ_r² − ℓ_p²)/(4S)` and `∑_p cot θ_p = (ℓ_p² + ℓ_q² + ℓ_r²)/(4S)`: the term of
the harmonic index of a triangle is `4 ∑ cot θ_p`. By 1.3,
`E(g_x) = ∑_{b ≠ x} w(x, b)`. Summing over `x` gives `∑_{a ≠ b} w(a, b)`, in which the cotangent
of each angle of each triangle appears once for each of the two orders of the opposite side, with
weight `1/2`: the sum is the sum of the cotangents of all angles of the triangles of `T`.

**Checks.**
- The single triangle `{(0,0), (1,0), (0,1)}`: `4 (cot (π/2) + cot (π/4) + cot (π/4)) = 8`, the
  value of 0.5.
- The kite of 2.3 with diagonal `{(0,0), (4,0)}`: the energies of the four indicators are `5/4`,
  `5/4`, `2`, `2`, and the harmonic index is `26 = 4 · 13/2`.

### 4.2 Lawson flips lower the harmonic index

**Theorem** (`harmonicIndex_lt_of_isLawsonFlip`). In a Euclidean plane, if `T` triangulates `V`
and `T'` arises from `T` by a Lawson flip, then `harmonicIndex V T' < harmonicIndex V T`.
(Bobenko–Springborn, Theorem 15, stated by Musin; proved here.)

*Needs:* §§2.1, 3.1–3.2, 4.1; DelaunayTriangulations §2.3; Tau Ceti
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`; Mathlib
`Geometry.SimplicialComplex.ext`.

*Route.* Let the flip be `IsFlip T T' a b c d` with `{a, b}` not locally Delaunay in `T`. By
DelaunayTriangulations §2.3 some triangulation has the faces of `T'`, so `T'` (determined by its
faces) triangulates `V`. As in 3.3, `x₀` exists. By 2.1 the two triangles of `T` on `{a, b}` are
`{a, b, c}` and `{a, b, d}`, so `{a, b}` is not Delaunay with respect to `{a, b, c, d}`, and 3.1
(for the points `c, d, a, b`) gives `r_c r_d < r_a r_b`: the constant of 3.2 is positive. By 4.1
for `T` and `T'` (interpolants exist by Tau Ceti's
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`, the faces being finitely
many), the difference of harmonic indices is
`4 ∑_x (E(g_x) − E(g'_x))`, a sum of terms `≥ 0` by 3.2; the term of `x = a` has
`g_a x₀ − g'_a x₀ = r_b/(r_a + r_b) > 0` and is positive.

**Checks.**
- The kite of 2.3 flipped to the diagonal `{(2,1), (2,−1)}`: the indicator energies become `1/2`,
  `1/2`, `5/4`, `5/4`, and the harmonic index drops from `26` to `14`.

### 4.3 The Delaunay triangulation minimises the harmonic index

**Theorem** (`harmonicIndex_le_of_isDelaunayTriangulation`). In a Euclidean plane, if `D` is a
Delaunay triangulation of `V` and `T` a triangulation of `V`, then
`harmonicIndex V D ≤ harmonicIndex V T`, and the inequality is strict when `T` is not a Delaunay
triangulation. (Bobenko–Springborn, Theorem 15; proved here.)

*Needs:* §1.3, §2.4, §§4.1–4.2; DelaunayTriangulations §§2.2–2.4; Tau Ceti
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`.

*Route.* For a triangulation `T` of `V` take piecewise linear interpolants `g_x` on `T` of the
indicators `1_x` of the points `x ∈ V` (Tau Ceti's
`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`). By 4.1 and 1.3,
`harmonicIndex V T = 2 ∑_{x ∈ V} ∑_{a, b ∈ V} w(a, b) (1_x(a) − 1_x(b))²`, which depends on the
weights of `T` only; by 2.4 all Delaunay triangulations of `V` have the same harmonic index. If
`T` is Delaunay this gives equality. Otherwise, by DelaunayTriangulations §2.2 some edge `{a, b}`
of `T` is not locally Delaunay, so it lies in two distinct triangles `{a, b, c}`, `{a, b, d}`,
`c ≠ d`, and DelaunayTriangulations §2.3 gives a triangulation `T₁` of `V` with
`IsFlip T T₁ a b c d`: a Lawson flip. Repeat while the triangulation is not Delaunay; by
DelaunayTriangulations §2.4 this stops after at most `(#V).choose 2` flips, at a Delaunay
triangulation `D₀`. There is at least one flip, and each lowers the harmonic index strictly
(4.2), so `harmonicIndex V D = harmonicIndex V D₀ < harmonicIndex V T`.

**Checks.**
- The pentagon of 3.5: the fan from `(2,5)` has harmonic index `1447/55`; the other fans have
  `302/11` (twice) and `263/9` (twice), all larger.
- The set of 2.4, `V = {(0,0), (2,0), (2,2), (0,2), (3,1)}`: the two Delaunay triangulations have
  harmonic index `24`, the other three `34`, `40` and `34`.
- Strictness needs `T` not Delaunay: for the unit square both triangulations are Delaunay and both
  have harmonic index `16`.

### Dependencies

§4.1 uses §1.3 and §0.5; §4.2 uses §§2.1, 3.1–3.2, 4.1, DelaunayTriangulations §2.3 and Tau Ceti;
§4.3 uses §1.3, §2.4, §§4.1–4.2, DelaunayTriangulations §§2.2–2.4 and Tau Ceti.

## Scope and ownership

**Owned here.** Piecewise linear interpolants on geometric simplicial complexes, the Dirichlet
energy, the cotangent weights, the cotangent Laplacian and the harmonic index of a planar
triangulation (Layer 0); the cotangent formulas (Layer 1); the hinge lemma, the sign lemma and
the characterisation of Delaunay triangulations by weights and the independence of the weights
from the Delaunay triangulation (Layer 2); the chord criterion, the
flip identity, Rippa's theorem and the energy minimality of Delaunay triangulations (Layer 3);
the harmonic index statements (Layer 4).

**Stated by DelaunayTriangulations.** Triangulations, Delaunay sets, Delaunay and locally Delaunay
triangulations, flips and Lawson flips (§§0.1–0.6; the definitions are those of
DelaunayTriangulations, repeated so that the statements elaborate); strongly Delaunay sets
(§0.2) and their presence in every Delaunay triangulation (§1.3); the Delaunay lemma (§2.2), the
flip lemma (§2.3), the termination of Lawson flips (§2.4) and the existence of triangulations
(§2.1). This roadmap uses them and restates none of them.

**From the library.** Measures, integrals, derivatives and gradients on inner product spaces,
angles, circumspheres and simplicial complexes are Mathlib's. The existence of piecewise linear
interpolants on a locally finite complex and their uniqueness on its underlying space are Tau
Ceti's (`Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`,
`Geometry.SimplicialComplex.eqOn_of_simplexwise_affine`). Tau Ceti's Riemannian Dirichlet energy
`TauCeti.Manifold.dirichletEnergyOn` integrates the squared manifold gradient against the
Riemannian volume and needs a continuous Riemannian bundle structure on the tangent spaces, which
the pinned libraries supply for an inner product space only as a local instance derived from the
smooth one; 0.3 is the flat energy, with the same normalisation (no factor `1/2`).

**Carriers and generality.** Everything is planar except 2.2 and 3.1 (any real inner product
space, where the four points lie in a plane). The sources work on piecewise flat
surfaces; the plane is the setting of the supplier roadmap. No statement assumes that no four
points lie on an empty circle: 2.4 makes the minimality statements 3.5 and 4.3 hold for every
Delaunay triangulation.

**Not treated.** Discrete maximum principles and Dirichlet problems for the cotangent Laplacian
(the weights of boundary edges can be negative, 2.3, Check); the P1 finite element method beyond
the identity 1.2, owned by GalerkinMethodsAndLagrangeFiniteElements on its own meshes; intrinsic
Delaunay triangulations of polyhedral surfaces; discrete Gauss–Bonnet; generalized barycentric
coordinates (mean value, Wachspress); Voronoi duality; algorithms.

**What the layers are for.** No consumer of these statements is declared. Layer 1 identifies the
energy of piecewise linear functions with a weighted edge sum, Layer 2 reads the Delaunay
condition off the weights, and Layers 3–4 give the extremal properties of Delaunay triangulations
for the energy and for the harmonic index.

**Prior formalization.** google-deepmind/formal-papers-2023 (Apache-2.0, commit `07aeb630`,
`arxiv/2311.18474/Papers/arxiv_2311_18474/CotangentLaplacian.lean`), defines cotangent weights and
the cotangent Laplacian of a triangulated surface in `EuclideanSpace ℝ (Fin 3)`
(`Papers.arxiv_2311_18474.cotWeight`, `Papers.arxiv_2311_18474.cotLaplacian_isSymm`,
`Papers.arxiv_2311_18474.cotLaplacian_mulVec_one`), with the
discrete energy defined as a quadratic form; it has no integral of a piecewise linear function, no
Delaunay characterisation and no flip comparison. PaperLib in google-deepmind/formal-papers
(Apache-2.0, commit `6fbdced1`,
`PaperLib/Geometry/DiscreteConformal/PolyhedralSurfaceEnergy.lean`) proves for
geodesic triangulations of polyhedral surfaces that a Delaunay hinge has a nonpositive
off-diagonal Hessian entry
(`DiscreteConformal.GeodesicTriangulation.surfaceHessian_offDiag_nonpos_of_isDelaunayAt`), one
direction of an intrinsic analogue of 2.2. google-deepmind/formal-papers-2022 (Apache-2.0, commit
`a21e8204`, `arxiv/2208.04304/Papers/arxiv_2208_04304/DiscreteDirichlet.lean`) proves positive
cotangent weights for a uniformly Delaunay metric on a surface with cyclic vertex links
(`Papers.arxiv_2208_04304.cotanWeight_pos_of_isUniformlyDelaunay`), a quantitative intrinsic
analogue of one direction of 2.3. None of them proves Rippa's theorem or the harmonic index
statements.

## Exact supplier contracts

### From Mathlib

- `measureSpaceOfInnerProductSpace` (`Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`):
  the volume of a finite-dimensional inner product space.
- `fderiv`, `gradient` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean`, needs `CompleteSpace`),
  `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`),
  `ContinuousLinearMap.fderiv`, `fderiv_add_const`.
- `MeasureTheory.setIntegral_const`; `MeasureTheory.Measure.addHaar_image_linearMap`
  (`μ (f '' s) = |det f| μ s`); `MeasureTheory.Measure.addHaar_affineSubspace` (a proper affine
  subspace is null); `Convex.addHaar_frontier` (the frontier of a convex set is null);
  `Set.Finite.isClosed_convexHull` (the convex hull of a finite set is closed).
- `Geometry.SimplicialComplex.convexHull_inter_convexHull`, `.down_closed`, `.indep`, `.ext`
  (`Mathlib/Analysis/Convex/SimplicialComplex/Basic.lean`).
- `EuclideanGeometry.angle`, `EuclideanGeometry.angle_comm`, `EuclideanGeometry.law_cos`;
  `Affine.Simplex.circumsphere`, `Affine.Simplex.mem_circumsphere`.
- `Real.cot_eq_cos_div_sin`, `Real.sin_add`, `Real.cos_pi_div_two`,
  `Real.sin_pos_of_pos_of_lt_pi`.

### From Tau Ceti

- `Geometry.SimplicialComplex.exists_continuousOn_simplexwise_affine`
  (`TauCeti/Analysis/Convex/SimplicialComplex/Interpolation.lean`): for a locally finite complex in
  a finite-dimensional real normed space, vertex values extend to a function equal on the hull of
  every face to a continuous affine map with those values on the face.
- `Geometry.SimplicialComplex.eqOn_of_simplexwise_affine` (same file): two functions affine on the
  hull of every face and equal at the vertices agree on the underlying space.

### From TauCetiRoadmap.DelaunayTriangulations

- §§0.1–0.6: `IsTriangulation`, `IsDelaunay`, `IsDelaunayTriangulation`, `IsLocallyDelaunay`,
  `IsFlip`, `IsLawsonFlip`, `triangles` (repeated so that the statements elaborate); §0.2
  `TauCetiRoadmap.DelaunayTriangulations.IsStronglyDelaunay`: some sphere passes through the
  points of the set and the only points of `V` in its closed ball are those of the set.
- §1.3 `TauCetiRoadmap.DelaunayTriangulations.mem_faces_of_isStronglyDelaunay`: every Delaunay
  triangulation of `V` contains every nonempty, affinely independent, strongly Delaunay set.
- §2.1 `TauCetiRoadmap.DelaunayTriangulations.exists_isTriangulation`:
  every finite set has a triangulation.
- §2.2 `TauCetiRoadmap.DelaunayTriangulations.isDelaunayTriangulation_tfae`:
  for a triangulation in a plane, Delaunay ⇔ every edge
  locally Delaunay.
- §2.3 `TauCetiRoadmap.DelaunayTriangulations.exists_isFlip_of_not_isLocallyDelaunay`:
  an edge `{a, b}` of triangles `{a, b, c}`,
  `{a, b, d}`, `c ≠ d`, not locally Delaunay, flips to a triangulation with `{c, d}` locally
  Delaunay.
- §2.4 `TauCetiRoadmap.DelaunayTriangulations.lawsonFlip_chain_length_le`:
  a chain of `m` Lawson flips from a triangulation of `V` has
  `m ≤ (#V).choose 2`.

## References

- A. I. Bobenko and B. A. Springborn, *A discrete Laplace–Beltrami operator for simplicial
  surfaces*, Discrete Comput. Geom. 38 (2007), 740–756; arXiv:math/0503219v3. §1 (the cotangent
  formula), Lemma 9, Proposition 17, "Rippa's Theorem" and the comparison formula in §2,
  Theorem 15.
- D. Glickenstein, *Geometric triangulations and discrete Laplacians on manifolds*,
  arXiv:math/0508188v1. Theorem 30, Lemma 32.
- R. J. Duffin, *Distributed and lumped networks*, J. Math. Mech. 8 (1959), 793–826 (cited second
  hand, through Bobenko–Springborn).
- S. Rippa, *Minimal roughness property of the Delaunay triangulation*, Comput. Aided Geom. Design
  7 (1990), 489–497 (cited second hand, through Bobenko–Springborn and Glickenstein).
- O. R. Musin, *Properties of the Delaunay triangulation*, Proc. 13th ACM Symposium on
  Computational Geometry (1997), 424–426 (cited second hand, through Bobenko–Springborn).
