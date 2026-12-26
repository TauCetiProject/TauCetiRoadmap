# Roadmap: discrete and Euclidean geometry, a dictionary

**Summary.** The theorems this dictionary serves are the main results of recent papers in
discrete and Euclidean geometry: that Euclidean triangles have no hot spots, that the periodic
tiling conjecture fails, that every five-dimensional parallelohedron is an affine image of the
Voronoi cell of a lattice, that the local–global conjecture for integral Apollonian circle packings
is false, and others on inscribed polygons, Kakeya-type maximal operators, minimal graphs,
conformal welding, Fourier quasicrystals, generic rigidity and ionic crystals. Later roadmaps on
those subjects state them and take the definitions their statements need from the sections here.

This roadmap defines those notions at the generality the papers use, each with the elementary
facts and Checks that show the formal definition is the intended one; it proves no theorem of the
papers. The deepest facts proved here are these.

- *Generic rigidity.* For a simple graph on a finite vertex set and every dimension d, a set of
  rows of the rigidity matrix is linearly independent at a placement whose coordinates are
  algebraically independent over ℚ exactly when it is independent at some placement. So the
  generic rigidity matroid is well defined. In dimension one, at every placement with distinct
  points, a set of rows is independent exactly when its edges form a forest.
- *Descartes configurations.* Four oriented circles of the Riemann sphere, pairwise tangent with
  disjoint interiors and no point on three of them, have bends with (Σbᵢ)² = 2Σbᵢ² and Σbᵢ > 0
  (Descartes' circle theorem), and every real quadruple with these two properties is the bend
  quadruple of such four circles. The Apollonian group preserves the Descartes form and these
  quadruples, and the bend quadruples of the configurations reached from one configuration by
  swaps form exactly its orbit under the Apollonian group.
- *Hypocycloids.* For n ≥ 3 the map z ↦ z + z¹⁻ⁿ/(n − 1) is injective on |z| ≥ 1, the
  hypocycloid it makes of the unit circle is a Jordan curve, and the complement of the image of
  |z| > 1 is the filled hull of that curve.
- *Ionic crystals.* For a lattice in ℝᵈ, a periodic charge distribution on it and an interaction,
  the energy per site does not depend on the period used to compute it. If moreover the inner sums
  converge absolutely and a positive measure ν on [0, ∞) represents the interaction as a Laplace
  transform on (0, ∞), as Bernstein's theorem gives for every completely monotone interaction, the
  energy is the ν-mixture of the Gaussian energies.

The roadmap stands on Mathlib's Euclidean geometry, Riemann sphere, matroids and tempered
distributions and on Tau Ceti's convex polyhedra, Jordan curves, point measures and completely
monotone functions. LatticePackingsAndPerfectForms supplies the Voronoi cells that parallelohedra
are compared with; SpatialPointProcessFoundations the point measures and vague topology behind
autocorrelations; ThetaSeries the Poisson summation behind lattice diffraction; and
TuttePolynomialAndArrangements and GradedPosetsAndGeometricLattices the cycle and linear matroids
that the rigidity matroid is compared with and built from.

In the layers below, Layer 1 treats triangles, polygons, the hypocycloid and the ellipse. Layer 2
treats translational tilings and periodicity, and Layer 3 parallelohedra. Layer 4 treats density,
autocorrelation, diffraction and hyperuniformity of point sets. Layer 5 treats Descartes
configurations and Apollonian packings, Layer 6 frameworks and generic rigidity, and Layer 7
periodic charge distributions and their energy.

## Conventions

- **Euclidean spaces.** P is a Euclidean affine space over a finite-dimensional real inner
  product space V (Mathlib `NormedAddTorsor` over a real `InnerProductSpace`); a Euclidean plane is
  the case dim V = 2, and ℂ with its real inner product is the plane used for complex coordinates.
  ∠ x y z is Mathlib's unoriented angle `EuclideanGeometry.angle`, with values in [0, π]. Witness:
  ∠ (1, 0) (0, 0) (−1, 1) = 3π/4.
- **ℝᵈ and balls.** ℝᵈ is Mathlib's `EuclideanSpace` on Fin d, B_R(x) is the open ball (Mathlib
  `Metric.ball`) and vol is Lebesgue measure. Witness: vol B_R(0) = 2R in ℝ¹ and πR² in ℝ².
- **Lattices.** A lattice of ℝᵈ is a submodule L over ℤ that is discrete and spans ℝᵈ (Mathlib
  `DiscreteTopology` and `IsZLattice`); covol(L) is Mathlib's `ZLattice.covolume`, and the dual
  lattice L* = {y : ⟨y, x⟩ ∈ ℤ for all x ∈ L} is Tau Ceti's `ZLattice.dual`. Witness:
  (2ℤ)* = (1/2)ℤ and covol(2ℤ) = 2.
- **Fourier transform.** 𝓕φ(ξ) = ∫ φ(x) exp(−2πi⟨x, ξ⟩) dx, Mathlib's convention; tempered
  distributions are Mathlib's `TemperedDistribution`, with ⟨𝓕T, φ⟩ = ⟨T, 𝓕φ⟩. Witness: the
  Gaussian exp(−π‖x‖²) is its own transform.
- **Point sets.** A point set is a locally finite Λ ⊆ ℝᵈ, meeting every bounded set in finitely
  many points; it is identified with its simple point measure `Σ_{x∈Λ} δ_x`, a Tau Ceti
  `TauCeti.PointMeasure`. Λ is translation bounded when sup_x #(Λ ∩ B_1(x)) < ∞. Witness: ℤ is a
  translation-bounded point set; {1/n : n ≥ 1} is not a point set, accumulating at 0. Delone sets,
  uniformly discrete and relatively dense, are Mathlib's `Delone.DeloneSet`: ℤ ⊆ ℝ is one, while
  ℕ ⊆ ℝ is a point set that is not relatively dense.
- **Riemann sphere.** ℂ̂ is Mathlib's one-point compactification `OnePoint` of ℂ, with its
  topology, and GL₂(ℂ) acts on it by Möbius maps (`OnePoint.instGLAction`). Witness: the matrix
  [[0, 1], [1, 0]] acts as z ↦ 1/z and exchanges 0 and ∞.
- **Graphs and placements.** A graph is a Mathlib `SimpleGraph V` on a finite type V, with edge set
  E(G); K_V is the complete graph on V. A placement in dimension d ≥ 1 is a map p : V → ℝᵈ. Witness:
  K₃ has the three edges 01, 12, 02.
- **Matroid ranks.** Ranks are Mathlib's `Matroid.eRk`, with values in ℕ∞, the rank function
  that MatroidOptimization (Conventions) also uses; every matroid here is finite, so ranks are
  natural numbers.

## Layer 1: Triangles, polygons and plane curves

### 1.1 Isosceles triangle

Let t be a triangle in P, a Mathlib `Affine.Triangle` over ℝ: three affinely independent points t₀,
t₁, t₂, in a space of any dimension. For an index i, let j and k be the other two. The triangle is
isosceles with apex i if dist(t_i, t_j) = dist(t_i, t_k), and isosceles if it is isosceles with
some apex. When t is isosceles and not equilateral, its apex is unique. Then the apex angle is
∠ t_j t_i t_k, the base is the segment [t_j, t_k] and the legs are [t_i, t_j] and [t_i, t_k]. The
symmetry axis is the line through t_i and the midpoint of the base, which is perpendicular to the
base (CGY26, §1.1, p. 3, where an isosceles triangle is described by its apex angle).

*Needs:* Mathlib `Affine.Triangle`, `Affine.Simplex.Equilateral`, `EuclideanGeometry.angle`,
`EuclideanGeometry.angle_eq_angle_of_dist_eq`, `AffineSubspace.perpBisector`,
`EuclideanGeometry.reflection`.

API, proved here:

- *Base angles.* If t is isosceles with apex i, then ∠ t_i t_j t_k = ∠ t_i t_k t_j. This is Mathlib
  `EuclideanGeometry.angle_eq_angle_of_dist_eq` applied to dist(t_i, t_j) = dist(t_i, t_k), a
  theorem that needs no nondegeneracy, so nothing beyond the application is proved here.
- *Symmetry.* If t is isosceles with apex i, the reflection in the perpendicular bisector of
  [t_j, t_k] (Mathlib `AffineSubspace.perpBisector`, `EuclideanGeometry.reflection`) fixes t_i and
  exchanges t_j and t_k. The symmetry axis lies in that bisector and passes through the midpoint of
  the base.
- *Equilateral case.* t is isosceles with two different apexes exactly when it is equilateral
  (Mathlib `Affine.Simplex.Equilateral`), and then every vertex is an apex.
- *Invariance.* Being isosceles with apex i is preserved by similarities and by relabelling the
  vertices along with i.

**Checks.**

- The triangle (0, 0), (2, 0), (1, 3) is isosceles with apex (1, 3), legs of length √10, base from
  (0, 0) to (2, 0) and symmetry axis x = 1.
- An equilateral triangle is isosceles with every vertex as apex, so it has no distinguished apex;
  the 3-4-5 triangle (0, 0), (3, 0), (0, 4) is not isosceles.
- The reflection (x, y) ↦ (2 − x, y) in the symmetry axis maps (0, 0), (2, 0), (1, 3) to itself,
  exchanging the base vertices; the axis passes through the midpoint (1, 0) of the base.

### 1.2 Obtuse triangle

A triangle t (1.1) is obtuse at the vertex i if ∠ t_j t_i t_k > π/2, right at i if this angle is
π/2, and obtuse if it is obtuse at some vertex (JM20, §1, p. 1, and Theorem 13.4, p. 27, where
obtuse triangles have no critical point of a second Neumann eigenfunction).

*Needs:* §1.1; Mathlib `EuclideanGeometry.angle`, `EuclideanGeometry.law_cos`,
`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`, `Affine.Simplex.AcuteAngled`,
`Affine.Simplex.Equilateral.acuteAngled`.

API, proved here:

- *Law of cosines.* t is obtuse at i exactly when
  dist(t_j, t_k)² > dist(t_i, t_j)² + dist(t_i, t_k)² (Mathlib `EuclideanGeometry.law_cos`).
- *Uniqueness.* At most one angle of a triangle is at least π/2, since the three angles are
  positive and sum to π (Mathlib `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`).
- *Trichotomy.* Every triangle is exactly one of: acute (Mathlib `Affine.Simplex.AcuteAngled`, all
  angles less than π/2), right at exactly one vertex, or obtuse at exactly one vertex.

**Checks.**

- The triangle (0, 0), (1, 0), (−1, 1) is obtuse at (0, 0), its angle there being 3π/4.
- The triangle with sides 2, 3, 4 is obtuse at the vertex opposite the side 4, as 4 + 9 < 16.
- The 3-4-5 triangle is right, not obtuse, and the equilateral triangle is acute (Mathlib
  `Affine.Simplex.Equilateral.acuteAngled`); no triangle has two obtuse angles.

### 1.3 Subequilateral and superequilateral triangles

A triangle that is isosceles with apex i (1.1) and not equilateral is subequilateral if its apex
angle is less than π/3 and superequilateral if its apex angle is greater than π/3; equivalently,
its base is shorter, respectively longer, than its legs. The equilateral triangle is neither
(CGY26, §1.1, p. 3; JM20, Conjecture 13.6, p. 28, which singles out the isosceles triangles with
apex angle greater than π/3).

*Needs:* §§1.1 and 1.2; Mathlib `EuclideanGeometry.law_cos`.

API, proved here:

- *Two formulations.* With legs of length ℓ and apex angle θ, the base b satisfies
  b² = 2ℓ²(1 − cos θ). Hence θ > π/3 exactly when b > ℓ, θ < π/3 exactly when b < ℓ, and θ = π/3
  exactly when the triangle is equilateral.
- *Dichotomy.* Every isosceles triangle that is not equilateral is exactly one of
  subequilateral and superequilateral, and both notions are invariant under similarities.

**Checks.**

- The right isosceles triangle (0, 0), (1, 0), (0, 1) is superequilateral: apex (0, 0), apex angle
  π/2, base √2 > 1.
- The triangle (0, 0), (2, 0), (1, 3) is subequilateral: its legs √10 exceed its base 2.
- An obtuse isosceles triangle is superequilateral: its two base angles are equal, so neither is
  obtuse (1.2), and its obtuse angle, greater than π/2 > π/3, is the apex angle.

### 1.4 Regular polygon

Let n ≥ 2, ω = exp(2πi/n), c ∈ ℂ, r > 0 and φ ∈ ℝ. The regular n-gon with centre c, circumradius r
and phase φ is the vertex family j ↦ c + r exp(iφ) ω^j of the plane ℂ, indexed by j ∈ Fin n read
cyclically, that is a Mathlib `Polygon` in ℂ with n vertices. Its vertex set is the orbit of
c + r exp(iφ) under the rotations about c through multiples of 2π/n; for n = 2 it is the antipodal
pair c ± r exp(iφ). For n ≥ 3 the polygon is the closed polygonal curve through the vertices in
cyclic order (Mathlib `Polygon.boundary`) or its convex hull (GL26, abstract, p. 1, and §1, p. 2,
where the vertices of a regular (d + 1)-gon, d ≥ 1, and of a copy turned about its centre form a
pinwheel).

*Needs:* Mathlib `Polygon`, `Polygon.boundary`, `Complex.exp`, `IsPrimitiveRoot`,
`Affine.Simplex.Equilateral`.

API, proved here:

- *Data.* The vertex set determines c (the mean of the vertices) and r (their common distance from
  c), and determines φ modulo 2π/n. The reversed family j ↦ c + r exp(iφ) ω⁻ʲ has the same
  vertex set.
- *Side length.* Consecutive vertices are at distance 2r sin(π/n).
- *Similarities.* The map z ↦ az + b with a ≠ 0 sends the regular n-gon with data (c, r, φ) to the
  one with data (ac + b, |a| r, φ + arg a).
- *Triangles.* A vertex family of length 3 is an equilateral triangle (Mathlib
  `Affine.Simplex.Equilateral`) exactly when it or its reversal is a regular 3-gon.
- *Agreement.* BodiesOfConstantWidth (Conventions) writes `regularReuleauxVertex n w k` for
  ρ exp(2πik/n) with ρ = w/(2 cos(π/(2n))), for every real w. For n ≥ 2 and w > 0, with k read
  modulo n, this is the regular n-gon with c = 0, φ = 0 and r = ρ, which is positive because
  cos(π/(2n)) > 0. For w = 0 every vertex is 0, and no regular polygon has that vertex family.

**Checks.**

- n = 4, c = 0, r = 1, φ = π/4 gives the vertices (±1 ± i)/√2, a square of side √2.
- The side length 2r sin(π/n) is r for n = 6 and r√3 for n = 3; for n = 2 it is the diameter 2r.
- The vertices of a non-square rectangle are not the vertex set of a regular 4-gon: the rotation by
  π/2 about the centre does not preserve them.

### 1.5 Rectangle

In a Euclidean plane, a rectangle is given by a centre c ∈ P, an orthonormal pair (e, e⊥) of V
(Mathlib `Orthonormal`) and side lengths a ≥ b > 0. The open rectangle is
{c + s e + t e⊥ : |s| < a/2, |t| < b/2}, and the closed rectangle uses ≤. Its orientation is the
direction ±e of its long sides, ambiguous for squares, and its eccentricity, or aspect ratio, is
a/b ≥ 1. All aspect ratios, centres and directions are allowed (Hag26, §2, p. 3, where the open
rectangles whose long side points in a given direction define a directional maximal operator).

*Needs:* Mathlib `Orthonormal`, `AffineIsometryEquiv`, `convexHull`,
`EuclideanGeometry.Concyclic`, `Complex.Rectangle`.

API, proved here:

- *Data.* The set determines c, a and b, and for a > b the line ℝe; the data (c, ±e, ±e⊥, a, b)
  give the same set, and for a = b so does the exchange of e and e⊥.
- *Isometries.* An affine isometry (Mathlib `AffineIsometryEquiv`) maps rectangles to rectangles
  with the same side lengths and eccentricity.
- *Vertices.* The closed rectangle is the convex hull of its vertices c ± (a/2)e ± (b/2)e⊥, which
  lie on the circle of radius √(a² + b²)/2 about c.
- *Axis-parallel rectangles.* In ℂ, a closed rectangle with e ∈ {±1, ±i} is Mathlib's
  `Complex.Rectangle z w` for two opposite vertices z and w, the product of the closed intervals
  between their real parts and between their imaginary parts. Conversely `Complex.Rectangle z w`
  is a closed rectangle when Re z ≠ Re w and Im z ≠ Im w, with side lengths |Re z − Re w| and
  |Im z − Im w|; otherwise it is a segment or a point, which is not a rectangle here.

**Checks.**

- c = 0, e = (1, 0), a = 2, b = 1 gives (−1, 1) × (−1/2, 1/2), of area 2 and eccentricity 2.
- Replacing e by −e, or for a = b by e⊥, gives the same set: the orientation is defined up to sign
  and is ambiguous for squares.
- The linear map diag(2, 1) sends the square with e = (1, 1)/√2 and a = b = √2, whose vertices are
  (±1, 0) and (0, ±1), to the rhombus with vertices (±2, 0) and (0, ±1): a parallelogram that is
  not a rectangle.
- The four vertices of the rectangle of the first Check are concyclic (Mathlib
  `EuclideanGeometry.Concyclic`), on the circle of radius √5/2 about 0.
- `Complex.Rectangle 0 (2 + i)` is the closed rectangle with c = 1 + i/2, e = 1, a = 2 and b = 1,
  while `Complex.Rectangle 0 2` is the segment [0, 2], with empty interior.

### 1.6 Convex polygon (supporting)

In a Euclidean plane, a convex polygon is the convex hull K of a finite set with nonempty
interior. Equivalently, it is a bounded convex polyhedron with nonempty interior (Tau Ceti
`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`). Its vertices are its extreme points
(Mathlib `Set.extremePoints`), a finite set of n ≥ 3 points, and K is a convex n-gon. Its sides are
its facets, the exposed faces (Mathlib `IsExposed`) of dimension one, and their union is the
frontier of K (Tau Ceti `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`, which
gives the intrinsic frontier, equal to the frontier since K has nonempty interior). A convex
quadrilateral is a convex 4-gon (KM26, Definition 1.3, p. 2). The notion belongs in Layer 2 of
CombinatorialConvexPolytopes, with its angle sum of a convex polygon, and is stated here in a
section of its own.

*Needs:* Mathlib `convexHull`, `interior`, `Set.extremePoints`, `IsExposed`, `Polygon`,
`Polygon.boundary`; Tau Ceti `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`,
`TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`, `Polygon.IsSimple`,
`TauCeti.SimplePolygon`; MathematicalBilliards §7.1.

API, proved here:

- *Sides.* A convex n-gon has n sides. Each side is the segment between two vertices, each vertex
  lies on exactly two sides, and the line of a side meets K exactly in that side, with K in one
  closed half-plane of the line.
- *Boundary polygon.* Listing the vertices in their angular order about an interior point gives a
  vertex family v (Mathlib `Polygon P n`) whose edges are the sides. It is simple (Tau Ceti
  `Polygon.IsSimple`), and its boundary (`Polygon.boundary`) is the frontier of K. For P = ℂ, and
  for another plane after an affine isometry of P onto ℂ, the simple polygon `TauCeti.SimplePolygon`
  it defines is a polygonal table of MathematicalBilliards §7.1 without holes, whose region is K.
- *Agreement.* CombinatorialConvexPolytopes (Conventions and §2.4) treats a convex polygon as an
  `IsConvexPolytope` of face dimension two whose facets (`IsFacet`) are its sides; for a set in a
  Euclidean plane that notion and this one agree.

**Checks.**

- The unit square [0, 1]² is a convex quadrilateral; the listing (0, 0), (1, 0), (1, 1), (0, 1)
  is its boundary polygon, while (0, 0), (1, 1), (1, 0), (0, 1) is a self-crossing polygon on the
  same vertices.
- The points (0, 0), (2, 1), (0, 2), (1, 1) are not the vertices of a convex quadrilateral: their
  convex hull is the triangle (0, 0), (2, 1), (0, 2), and (1, 1) lies inside it.
- Three affinely independent points span a convex 3-gon whose sides are the three segments, while
  the convex hull of three collinear points is a segment, with empty interior.

### 1.7 Incircle and tangential polygon

Let K be a convex polygon (1.6). A circle s (Mathlib `EuclideanGeometry.Sphere P`, of positive
radius) is inscribed in K, an incircle of K, if s ⊆ K and s is tangent to the line of every side
(Mathlib `EuclideanGeometry.Sphere.IsTangent`). K is tangential if it has an incircle (KM26,
Definition 1.3, p. 2, for convex quadrilaterals).

*Needs:* §1.6; Mathlib `EuclideanGeometry.Sphere`, `EuclideanGeometry.Sphere.IsTangent`,
`Affine.Simplex.insphere`, `Affine.Simplex.inradius`.

API, proved here:

- *Points of tangency.* An incircle meets the line of each side in exactly one point, which lies on
  the side, since K meets that line only in the side.
- *Uniqueness.* A convex polygon has at most one incircle: its centre is at distance equal to the
  radius from the lines of two adjacent sides and on their inner side, so it lies on the internal
  bisector at their common vertex, and the bisectors at two adjacent vertices meet in one point.
- *Triangles.* The incircle of a triangle is Mathlib's insphere (`Affine.Simplex.insphere`, of
  radius `Affine.Simplex.inradius`), so every triangle is tangential.
- *Pitot's condition.* In a tangential quadrilateral the two tangent lengths from each vertex are
  equal, so the sums of opposite sides are equal. That this condition is also sufficient for a
  convex quadrilateral is a theorem and is not stated here.

**Checks.**

- The 3-4-5 triangle has inradius (3 + 4 − 5)/2 = 1.
- A square of side s has the incircle of radius s/2 about its centre. The non-square rhombus with
  vertices (±2, 0) and (0, ±1) is tangential: its centre 0 is at distance 2/√5 from each of its four
  side lines, and the circle of that radius about 0 is its incircle.
- The 1 × 2 rectangle has opposite sides summing to 1 + 1 and 2 + 2, so it has no incircle.

### 1.8 Cyclic and bicentric polygons

A convex polygon (1.6) is cyclic if its vertices are concyclic (Mathlib
`EuclideanGeometry.Concyclic`); the circle through them is its circumcircle. It is bicentric if it
is both cyclic and tangential (1.7), and a bicentric quadrilateral is a bicentric convex 4-gon
(KM26, Definition 1.3, p. 2).

*Needs:* §§1.4–1.7; Mathlib `EuclideanGeometry.Concyclic`,
`Affine.Simplex.circumsphere`.

API, proved here:

- *Circumcircle.* The circumcircle of a cyclic polygon is unique, three of its vertices being
  affinely independent; for a triangle it is Mathlib's `Affine.Simplex.circumsphere`.
- *Triangles.* Every triangle is bicentric.
- *Regular polygons.* For n ≥ 3 the convex hull of a regular n-gon (1.4) is bicentric, with
  circumcircle of radius r and incircle of radius r cos(π/n), both centred at c.

**Checks.**

- A square is a bicentric quadrilateral; a non-square rectangle is cyclic (1.5) but not tangential,
  and a non-square rhombus is tangential but not cyclic.
- The kite with vertices (0, 1), (√3/2, 1/2), (0, −1), (−√3/2, 1/2) is bicentric and not a square.
  Its vertices lie on the unit circle in this cyclic order, its sides are 1, √3, √3, 1, and like
  every convex kite it is tangential (1 + √3 = √3 + 1).
- The regular hexagon with vertices exp(ikπ/3) has circumradius 1 and inradius √3/2 = cos(π/6).

### 1.9 Hypocycloid

Let n ≥ 3 and Φ_n(z) = z + z¹⁻ⁿ/(n − 1) on ℂ ∖ {0}, extended by Φ_n(∞) = ∞; on ℂ it is
`hypocycloidMap n`. The standard hypocycloid with n cusps is H_n = Φ_n({|z| = 1}), written
`hypocycloid n`. The closed region it bounds is P_n, the complement in ℂ̂ of Φ_n(ℂ̂ ∖ closed unit
disc), which equals ℂ ∖ Φ_n({|z| > 1}), written `hypocycloidRegion n`. Its cusps are the points
Φ_n(ω) with ω^n = 1. A hypocycloid with n cusps is a similar image c + λH_n, with c ∈ ℂ and
λ ∈ ℂ ∖ {0}, and its region is c + λP_n. Up to similarity, H_n is the curve traced by a point of a
circle of radius r rolling without slipping inside a circle of radius nr (McM26, where the
hypocycloid with n cusps is used; the description is classical).

*Needs:* Mathlib `Complex.exp`, `IsPrimitiveRoot`, `deriv`, `OnePoint`; Tau Ceti
`TauCeti.IsJordanCurve`, `TauCeti.filledHull`; ConformalMapping §5.3.

API, proved here:

- *Derivative.* Φ_n′(z) = 1 − z⁻ⁿ, which vanishes on the unit circle exactly at the n-th roots
  of unity.
- *Injectivity* (`hypocycloidMap_injOn`). For n ≥ 3, Φ_n is injective on {|z| ≥ 1}. If
  Φ_n(z) = Φ_n(w) with z ≠ w, then `1 = (n − 1)^{−1} Σ_{k=0}^{n−2} z^{k−n+1} w^{−k−1}`. This is a
  mean of n − 1 terms of modulus at most 1, all of modulus 1 only when |z| = |w| = 1, and then all
  equal to 1 only when z = w.
- *Jordan curve* (`hypocycloid_isJordanCurve`). For n ≥ 3, H_n is a Jordan curve (Tau Ceti
  `TauCeti.IsJordanCurve`), the image of the compact circle under a continuous injection into the
  Hausdorff space ℂ.
- *Region.* |Φ_n(z)| > (n − 2)/(n − 1) for |z| > 1. The image U = Φ_n({|z| > 1}) is open,
  connected, unbounded and disjoint from H_n, with frontier in H_n, so it is the unbounded
  component of ℂ ∖ H_n. Hence, for n ≥ 3, P_n is the filled hull of H_n (Tau Ceti
  `TauCeti.filledHull`; `hypocycloidRegion_eq_filledHull`). By the Jordan curve theorem
  (ConformalMapping §5.3), the interior of P_n is the bounded component of ℂ ∖ H_n, a Jordan domain
  with frontier H_n, and it contains the open disc of radius (n − 2)/(n − 1) about 0.
- *Rolling circle.* A point of a circle of radius r rolling without slipping inside the circle of
  radius nr about 0, starting at nr, traces
  t ↦ (n − 1)r exp(it) + r exp(−i(n−1)t) = (n − 1)r Φ_n(exp(it)).

**Checks.**

- n = 3 (the deltoid): Φ₃(exp(it)) = exp(it) + exp(−2it)/2, with cusps Φ₃(ω) = 3ω/2 for ω³ = 1.
- n = 4 (the astroid): (3/4)Φ₄(exp(it)) = cos³ t + i sin³ t, the curve `x^{2/3} + y^{2/3} = 1` with
  cusps ±1, ±i; it is the hypocycloid of a circle of radius 1/4 rolling inside the unit circle.
- At a cusp, |Φ_n(ω)| = 1 + 1/(n − 1) = n/(n − 1), since ω¹⁻ⁿ = ω.
- 0 lies in the interior of P_n for every n ≥ 3, while the cusps lie on its frontier.

### 1.10 Eccentricity of an ellipse

In a Euclidean plane, an ellipse with semi-axes a ≥ b > 0 is the image under an affine isometry
from ℝ² (Mathlib `AffineIsometryEquiv`) of {(x, y) : x²/a² + y²/b² = 1}. Its eccentricity is
e = √(1 − b²/a²) ∈ [0, 1). Its linear eccentricity is c = √(a² − b²) = ea, half the distance
between its foci, the images of (±c, 0) (DLMF, §19.30(i), equation 19.30.4 and the paragraph after
equation 19.30.5, where k = √(1 − b²/a²) is called the eccentricity of the ellipse).

*Needs:* EllipticIntegrals §8.1; Mathlib `AffineIsometryEquiv`, `Real.sqrt`, `EuclideanSpace`.

API, proved here:

- *Well defined.* The set determines a and b: 2a is its diameter and 2b is the least distance
  between two parallel lines enclosing it. So e, c and the foci depend only on the ellipse.
- *Foci.* A point z lies on the ellipse exactly when |z − F₁| + |z − F₂| = 2a. Conversely, for
  F₁ ≠ F₂ and 2a > |F₁ − F₂| the set {z : |z − F₁| + |z − F₂| = 2a} is an ellipse with eccentricity
  |F₁ − F₂|/(2a), and for F₁ = F₂ it is the circle of radius a.
- *Similarity.* e is invariant under similarities: scaling both semi-axes by k > 0 leaves b/a
  unchanged.
- *Agreement.* The curve γ(t) = a cos t + i b sin t, 0 < b ≤ a, of EllipticIntegrals §8.1
  parametrises the ellipse with semi-axes a and b, and that section's modulus √(1 − b²/a²) is its
  eccentricity.

**Checks.**

- e = 0 exactly for circles.
- x²/4 + y²/3 = 1 has a = 2, b = √3, c = 1 and e = 1/2, with foci (±1, 0); it is the set
  {z : |z − 1| + |z + 1| = 4}.
- The meridian section of the spheroid with semi-axes R, R and R√(1 − e²), for e ∈ [0, 1), is an
  ellipse with a = R and b = R√(1 − e²), whose eccentricity is e. So the meridional eccentricity of
  that spheroid is the eccentricity defined here.

### Examples

Equilateral, right isosceles, 3-4-5 and obtuse triangles; squares, rectangles, rhombi and kites;
regular polygons of every order, with the Reuleaux vertex families of constant width; the deltoid
and the astroid; the ellipse x²/4 + y²/3 = 1.

### Dependencies

1.1–1.3 use Mathlib's triangles, angles, the law of cosines, perpendicular bisectors and
reflections; 1.2 uses 1.1, and 1.3 uses 1.1 and 1.2. 1.4 uses Mathlib's polygons and complex
exponentials. 1.5 uses orthonormal pairs and affine isometries, with Mathlib's axis-parallel
rectangles in ℂ for comparison. 1.6 uses Tau Ceti's convex polyhedra, facets and simple polygons,
and the polygonal tables of MathematicalBilliards §7.1. 1.7 uses 1.6, and 1.8 uses 1.4–1.7, the
rectangles of 1.5 in a Check, with Mathlib's spheres, tangency, inspheres and concyclic sets. 1.9
uses Tau Ceti's Jordan curves and filled hulls and the Jordan curve theorem of ConformalMapping
§5.3. 1.10 uses EllipticIntegrals §8.1.

## Layer 2: Translational tilings and periodicity

### 2.1 Translational tiling

(a) *Discrete form.* Let G be an abelian group and A, F ⊆ G. A tiles G by F, written A ⊕ F = G,
if every x ∈ G is a + f for exactly one pair (a, f) ∈ A × F; that is, the translates a + F for
a ∈ A partition G. F tiles G, or is a translational tile, if A ⊕ F = G for some A. Mathlib has
prototiles and placed tiles for a group acting on a set (`DiscreteTiling.Prototile`,
`DiscreteTiling.PlacedTile`) but no notion of a tiling; in its language, A ⊕ F = G says that the
placed copies a + F, a ∈ A, of the one prototile F under translations partition G.

(b) *Measurable form.* Let G be a locally compact abelian group with a Haar measure μ (Mathlib
`MeasureTheory.Measure.IsAddHaarMeasure`), Σ ⊆ G measurable with 0 < μ(Σ) < ∞, and Λ ⊆ G. Σ tiles
G with Λ, written Λ ⊕ Σ = G almost everywhere, if for μ-almost every x exactly one λ ∈ Λ has
x − λ ∈ Σ; equivalently `Σ_{λ∈Λ} 1_Σ(x − λ) = 1` almost everywhere. Only translations are allowed
(GT24, §1.1, pp. 1–2, for finitely generated abelian groups and for bounded measurable tiles of
ℝᵈ; Gar25, Definition 2.1, p. 5, for convex polytopes).

*Needs:* Mathlib `AddCommGroup`, `MeasureTheory.Measure.IsAddHaarMeasure`, `MeasureTheory.ae`,
`Set.indicator`.

API, proved here:

- *Covariance.* If A ⊕ F = G then (A + x) ⊕ F = G, A ⊕ (F + x) = G, and
  α(A) ⊕ α(F) = G for every automorphism α of G; similarly in form (b) for automorphisms
  preserving μ up to a scalar.
- *Discrete groups.* In a discrete group with counting measure, form (b) is form (a) for a finite
  nonempty tile, the tiles of finite positive counting measure.
- *Convex bodies.* For a compact convex Σ ⊆ ℝᵈ with nonempty interior, Λ ⊕ Σ = ℝᵈ almost
  everywhere exactly when the translates λ + Σ cover ℝᵈ and have pairwise disjoint interiors. The
  frontier of Σ is a null set, and in either case Λ meets every bounded set in finitely many
  points, since the translates are essentially disjoint and each has volume vol(Σ).

**Checks.**

- In ℤ, 2ℤ ⊕ {0, 1} = ℤ and ({0, 1} + 4ℤ) ⊕ {0, 2} = ℤ.
- {0, 1, 3} does not tile ℤ. If A ⊕ {0, 1, 3} = ℤ, translate A so that 0 ∈ A. The point 2 lies in
  a + {0, 1, 3} for some a ∈ {−1, 1, 2}, and each of these translates meets {0, 1, 3}.
- The half-open cube [0, 1)ᵈ tiles ℝᵈ with ℤᵈ exactly, in form (a) for the group ℝᵈ, while the
  closed cube [0, 1]ᵈ tiles with ℤᵈ only almost everywhere, neighbouring cubes sharing faces.

### 2.2 Periodic, one-periodic and weakly periodic sets

Let G be an abelian group and A ⊆ G.

- (a) A is periodic if A + H = A for a subgroup H of finite index (Mathlib
  `AddSubgroup.FiniteIndex`); equivalently, A is a finite union of cosets of such an H.
- (b) A is one-periodic if A + h = A for some h ≠ 0, a stabiliser of infinite index being allowed.
- (c) A is weakly periodic if it is the disjoint union of finitely many one-periodic sets.
- (d) In ℝᵈ, a periodic (crystallographic) point set is a finite union of cosets λ_i + L of one
  lattice L.

A tiling A ⊕ F = G, or Λ ⊕ Σ = ℝᵈ, is periodic when its set of translations is periodic in the
sense (a), respectively (d) (GT24, §1.1, p. 1, Remark 1.1, pp. 1–2, and p. 2, for (a)–(c) and for
finite unions of cosets of a lattice; AKKV25, Corollary 6.10 and its proof, p. 27, for (d)).

*Needs:* §2.1; Mathlib `AddSubgroup.FiniteIndex`, `IsZLattice`.

API, proved here:

- *Cosets.* A + H = A exactly when A is a union of cosets of H, finitely many when H has finite
  index.
- *Implications.* In an infinite group every periodic set is one-periodic, a subgroup of finite
  index having a nonzero element, and every one-periodic set is weakly periodic.
- *Point sets.* A point set A ⊆ ℝᵈ with A + L = A for a lattice L is a finite union of cosets of L,
  and conversely.
- *Why (d).* ℝᵈ is divisible, so it has no proper subgroup of finite index, and the only subsets of
  ℝᵈ periodic in the sense (a) are ∅ and ℝᵈ.

**Checks.**

- 2ℤ ∪ (5 + 6ℤ) ⊆ ℤ is periodic with H = 6ℤ, as 2ℤ = 6ℤ ∪ (2 + 6ℤ) ∪ (4 + 6ℤ).
- ℕ ⊆ ℤ is not weakly periodic. A one-periodic subset of ℤ is invariant under ±h, so if nonempty
  it is unbounded below; a finite union of one-periodic sets covering ℕ has a nonempty member, so
  it is unbounded below too.
- ℤ × {0} ⊆ ℤ² is one-periodic, invariant under ℤ × {0}, but not periodic: a subgroup of finite
  index contains some (0, m) with m ≠ 0, which moves (0, 0) out of the set.
- ℤᵈ ∪ (ℤᵈ + (1/2, …, 1/2)) ⊆ ℝᵈ is a periodic point set, the union of two cosets of ℤᵈ.
- In a finite group every subset is periodic, with H = {0}.

### 2.3 Aperiodic tile

A finite subset F of an abelian group G, taken as a discrete group, is an aperiodic tile if
A ⊕ F = G for some A ⊆ G (2.1(a)) and no A with A ⊕ F = G is periodic (2.2(a); GT24, §1.1,
p. 1). The periodic tiling conjecture takes F nonempty and G finitely generated (GT24,
Conjecture 1.2, p. 2). A measurable Σ ⊆ ℝᵈ of positive finite measure is an aperiodic tile if
Λ ⊕ Σ = ℝᵈ almost everywhere for some Λ (2.1(b)) and for no periodic point set Λ (2.2(d)). A
finite set is a null set, so no set falls under both definitions. Aperiodicity is a property of the
tile, not of one tiling. Aperiodic tiles exist: a finite nonempty one in ℤ² × G₀ for some finite
abelian group G₀ and in ℤᵈ for d large, and a bounded measurable one of positive measure in ℝᵈ for
d large (GT24, Theorem 1.4 and Corollaries 1.6 and 1.7, p. 3).

*Needs:* §§2.1 and 2.2.

API, proved here:

- *Covariance.* F is an aperiodic tile exactly when F + x is, and exactly when α(F) is, for x ∈ G
  and an automorphism α of G.
- *Finite groups.* A finite group has no aperiodic tile, every subset being periodic.

**Checks.**

- {0, 1} ⊆ ℤ tiles with the periodic set 2ℤ, so it is not aperiodic.
- The square {0, 1}² ⊆ ℤ² is not aperiodic, since it tiles with 2ℤ². It also has tilings that are
  not periodic: A = {(2m + s_k, 2k) : m, k ∈ ℤ} with s_k = 1 for k ≥ 0 and s_k = 0 for k < 0.
- The half-open cube [0, 1)ᵈ ⊆ ℝᵈ is not an aperiodic tile: it is infinite, so only the measurable
  definition applies, and it tiles with the periodic point set ℤᵈ. Read in the group ℝᵈ with the
  periodicity of 2.2(a), it would have no periodic tiling set, the only such sets of ℝᵈ being ∅ and
  ℝᵈ (2.2, *Why (d)*); this is why the first definition asks F finite.
- {0, 1/2} ⊆ ℚ is an aperiodic tile of ℚ. It tiles with `A = ⋃_{k∈ℤ} ([k, k + 1/2) ∩ ℚ)`. ℚ is
  divisible, so its only periodic subsets are ∅ and ℚ, and neither tiles ℚ by a two-point set. A is
  one-periodic, A + 1 = A, but ℤ has infinite index in ℚ.

### Examples

Tilings of ℤ by {0, 1} and {0, 2}; cubes and half-open cubes in ℝᵈ; periodic, one-periodic and
weakly periodic subsets of ℤ and ℤ²; periodic point sets in ℝᵈ.

### Dependencies

2.1 uses Mathlib's abelian groups and Haar measure. 2.2 uses 2.1, subgroups of finite index and
lattices. 2.3 uses 2.1 and 2.2.

## Layer 3: Parallelohedra

Throughout, ℝᵈ is the coordinate space with d ≥ 1. A convex polytope is the convex hull of a
finite set, equivalently a bounded convex polyhedron (Tau Ceti
`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`); it is full-dimensional when its
interior is nonempty.

### 3.1 Facets, vertex barycentres and central symmetry (supporting)

Let P ⊆ ℝᵈ be a full-dimensional convex polytope. Its vertices are its extreme points (Mathlib
`Set.extremePoints`), a finite set. Its faces are its nonempty exposed subsets (Mathlib
`IsExposed`), finitely many (Tau Ceti `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`). Its
facets are the faces whose affine span has dimension d − 1, and the frontier of P is their union
(Tau Ceti `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`). The vertex barycentre
b(Q) of a nonempty convex polytope Q is the average of its vertices. P is centrally symmetric about
c if the point reflection x ↦ 2c − x (Mathlib `AffineEquiv.pointReflection`) maps P onto P, and
centrally symmetric if it is so about some c. The Minkowski sum P + Q is the pointwise sum (Gar25,
Definition 2.1 and the Minkowski–Venkov conditions after it, p. 5, where P and its facets are
centrally symmetric).

*Needs:* Mathlib `convexHull`, `convexHull_add`, `Set.extremePoints`, `IsExposed`, `affineSpan`,
`AffineEquiv.pointReflection`; Tau Ceti `TauCeti.IsConvexPolyhedron`,
`TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`,
`TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`,
`TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`.

API, proved here:

- *Centre.* If P is centrally symmetric about c, then c = b(P), since the point reflection
  permutes the vertices; so the centre is unique. Its facets then come in pairs F and 2c − F, with
  b(2c − F) = 2c − b(F).
- *Affine covariance.* For an affine bijection α, the vertices, faces and facets of α(P) are the
  images of those of P, b(α(Q)) = α(b(Q)), and α(P) is centrally symmetric about α(c) when P is
  centrally symmetric about c.
- *Minkowski sums.* convexHull S + convexHull T = convexHull (S + T) (Mathlib `convexHull_add`), so
  the Minkowski sum of two convex polytopes is a convex polytope. It is full-dimensional when one
  summand P is full-dimensional and the other summand Q is nonempty, since P + Q then contains the
  translate P + q for any q ∈ Q.
- *Agreement.* CombinatorialConvexPolytopes (Conventions) defines `IsConvexPolytope` as the convex
  hull of a finite set, faces as exposed sets and `IsFacet` by dimension, as here.

**Checks.**

- [−1, 1]ᵈ has 2ᵈ vertices and the 2d facets {x_i = ±1}, and it is centrally symmetric about its
  vertex barycentre 0.
- The facets of [−1, 1]² are its four sides, with vertex barycentres ±e₁ and ±e₂.
- A triangle is centrally symmetric about no point: a point reflection preserving it permutes its
  three vertices, so it fixes one of them, which is then the centre b(P), an interior point and not
  a vertex.
- [0, 1]² + {q} is the unit square translated by q, of area 1, while [0, 1]² + convexHull ∅ is
  empty and has empty interior: a full-dimensional summand gives a full-dimensional sum only when
  the other summand is nonempty.

### 3.2 Parallelohedron

A full-dimensional convex polytope P ⊆ ℝᵈ is a parallelohedron if it tiles ℝᵈ by translations:
some T ⊆ ℝᵈ has `⋃_{t∈T} (P + t) = ℝᵈ`, with the interiors of P + t and P + t′ disjoint for t ≠ t′.
The tiling need not be face-to-face. The Minkowski–Venkov–McMullen characterisation (P and its
facets are centrally symmetric, with the belt condition on faces of dimension d − 2) and the
existence of a face-to-face lattice tiling are theorems and are not part of the definition (Gar25,
Definition 2.1 and the conditions after it, p. 5).

*Needs:* §§2.1 and 3.1; LatticePackingsAndPerfectForms §3.1.

API, proved here:

- *Tilings.* P is a parallelohedron with translations T exactly when T ⊕ P = ℝᵈ almost everywhere
  (2.1(b)), by the convex-body statement of 2.1; T then meets every bounded set in finitely many
  points.
- *Affine covariance.* If P tiles with T and α(x) = α₀x + β is an affine bijection, then α(P) tiles
  with α₀(T).

**Checks.**

- The cube [0, 1]ᵈ is a parallelohedron with T = ℤᵈ. So is `voronoiCell A` for every positive
  definite A (LatticePackingsAndPerfectForms §3.1), a convex polytope with 0 in its interior whose
  ℤⁿ-translates cover the space and overlap only in their frontiers.
- The regular hexagon with vertices exp(ikπ/3) tiles ℝ² with T the lattice spanned by √3·exp(iπ/6) and
  √3·exp(iπ/2).
- The L-tromino [0, 2] × [0, 1] ∪ [0, 1] × [1, 2] tiles ℝ² by the translations
  {(x, y) ∈ ℤ² : x + 2y ≡ 0 mod 3}, but it is not convex, so it is not a parallelohedron.

### 3.3 Affinely Voronoi parallelohedron

A set P ⊆ ℝᵈ, with points written in coordinates as in LatticePackingsAndPerfectForms §3.1, is
affinely Voronoi if α(P) = `voronoiCell A` for some positive definite d × d matrix A (Mathlib
`Matrix.PosDef`) and some affine bijection α of ℝᵈ (Mathlib `AffineEquiv`). Voronoi's conjecture,
that every parallelohedron is affinely Voronoi, is not part of the definition (Gar25, §1, p. 3,
which states the conjecture with the Dirichlet–Voronoi cell of a lattice and says that a
parallelohedron with this property satisfies the Voronoi conjecture; the name affinely Voronoi is
this roadmap's).

*Needs:* §3.2; LatticePackingsAndPerfectForms §3.1; Mathlib `Matrix.PosDef`, `AffineEquiv`,
`IsZLattice`.

API, proved here:

- *Dirichlet–Voronoi cells.* For a lattice L ⊆ ℝᵈ let DV₀(L) = {x : ‖x‖ ≤ ‖x − λ‖ for all λ ∈ L}.
  If B is a basis matrix of L and A = BᵀB, the linear map B carries `voronoiCell A` onto DV₀(L);
  every positive definite A is BᵀB for an invertible B. So P is affinely Voronoi exactly when
  α(P) = DV₀(L) for some lattice L and affine bijection α.
- *Other inner products.* α(P) = DV₀(L) for the standard inner product exactly when P − α⁻¹(0) is
  the Voronoi cell of α₀⁻¹L for the inner product ⟨α₀ ·, α₀ ·⟩, α₀ the linear part of α. So, up to
  translation, P is the Voronoi cell of a lattice for some Euclidean inner product.
- *Parallelohedra.* An affinely Voronoi set is a parallelohedron (3.2).

**Checks.**

- Every parallelogram is affinely Voronoi, as an affine image of the square [−1/2, 1/2]², which is
  `voronoiCell` of the identity matrix (LatticePackingsAndPerfectForms §3.1).
- The regular hexagon with vertices exp(ikπ/3) is DV₀(L) for the lattice L spanned by
  b₁ = √3·exp(iπ/6) and b₂ = √3·exp(iπ/2), of Gram matrix [[3, 3/2], [3/2, 3]]. The six vectors of norm
  √3 in L have perpendicular bisectors at distance √3/2 from 0, which cut out that hexagon.
- The L-tromino of 3.2 is not affinely Voronoi, not being convex.

### 3.4 Lattice of a parallelohedron

Let P ⊆ ℝᵈ be a full-dimensional convex polytope (3.1). Each facet F gives the facet vector
t_F = 2(b(F) − b(P)). The lattice Λ_P is the subgroup of ℝᵈ generated by the facet vectors (Mathlib
`AddSubgroup.closure`), and its tiling is T_P = {P + x : x ∈ Λ_P}. For a parallelohedron centred at
the origin whose facets are centrally symmetric, t_F is twice the centre of F. That Λ_P is then a
lattice and T_P the unique face-to-face tiling of ℝᵈ by translates of P containing P, two tiles
meeting in a face of both, is the Venkov–McMullen theorem and is not part of the definition (Gar25,
Definitions 2.2 and 2.3, pp. 5–6).

*Needs:* §§3.1 and 3.2; Mathlib `AddSubgroup.closure`.

API, proved here:

- *Centres.* If P is centrally symmetric about c and its facet F is centrally symmetric about c_F,
  then t_F = 2(c_F − c) (3.1). When P is centrally symmetric, the facets F and 2c − F have
  opposite facet vectors.
- *Covariance.* `Λ_{P+x} = Λ_P`, and `Λ_{α(P)} = α₀(Λ_P)` for an affine bijection α with linear part
  α₀.

**Checks.**

- For P = [−1, 1]² the facet vectors are ±2e₁ and ±2e₂, so Λ_P = 2ℤ² and T_P is the grid of
  squares of side 2.
- For the regular hexagon with vertices exp(ikπ/3), the facet barycentres are
  (√3/2)·exp(i(π/6 + kπ/3)), so Λ_P is the lattice spanned by √3·exp(iπ/6) and √3·exp(iπ/2).
- The brick tiling by translates of [−1, 1] × [−1/2, 1/2], with the translations
  (2m + (k mod 2), k), tiles ℝ² but is not face-to-face; T_P is the grid 2ℤ × ℤ instead.

### 3.5 Free direction of a parallelohedron

A nonzero vector v is a free direction of a parallelohedron P ⊆ ℝᵈ (3.2) if the Minkowski sum
P + [0, sv] is a parallelohedron for some s > 0, that is P + I for some nondegenerate segment I
parallel to v, up to translation. That this does not depend on s, and the combinatorial criterion
for free directions of Grishukhin and of Dutour Sikirić–Grishukhin–Magazinov, are theorems (Gar25,
Definition 2.13 and the remark after it, p. 9, and Lemma 2.14, p. 10).

*Needs:* §§3.1, 3.2 and 3.4.

API, proved here:

- *Sign and scale.* v is free exactly when −v is, since P + [0, −sv] = P + [0, sv] − sv; and v is
  free exactly when cv is, for c > 0.
- *Affine covariance.* v is free for P exactly when α₀v is free for α(P), for an affine bijection α
  with linear part α₀.
- *Shape.* P + [0, sv] is a full-dimensional convex polytope (3.1).

**Checks.**

- Every coordinate vector e_i is free for [0, 1]ᵈ, the sum being a box.
- Every nonzero direction is free for the unit square. The sum with [0, sv] is a rectangle when v is
  parallel to a side, and otherwise a centrally symmetric hexagon, which tiles the plane with the
  lattice spanned by two of its facet vectors (3.4).
- For the regular hexagon with vertices exp(ikπ/3), every direction parallel to a side is free. For
  the side direction 1, P + [0, s] is a centrally symmetric hexagon of area 3√3/2 + s√3, which
  tiles with the lattice spanned by (0, √3) and (3/2 + s, √3/2), of covolume √3(3/2 + s). The
  rotation through π/3 preserves P and permutes the three side directions, so the other two follow
  by affine covariance.

### Examples

Cubes, boxes and centrally symmetric hexagons; Voronoi cells of positive definite forms; the
hexagonal lattice; the brick tiling; the L-tromino as a non-example.

### Dependencies

3.1 uses Mathlib's convex hulls, exposed sets and point reflections and Tau Ceti's convex polyhedra
and facets. 3.2 uses 2.1 and 3.1, with the Voronoi cells of LatticePackingsAndPerfectForms §3.1 in
its Checks. 3.3 uses 3.2 and LatticePackingsAndPerfectForms §3.1. 3.4 uses 3.1 and 3.2, and 3.5
uses 3.1, 3.2 and 3.4.

## Layer 4: Density, autocorrelation and diffraction of point sets

Throughout, Λ is a point set in ℝᵈ, d ≥ 1 (Conventions).

### 4.1 Asymptotic density of a point set

The asymptotic density of Λ is `D(Λ) = lim_{R→∞} #(Λ ∩ B_R(0))/vol(B_R(0))` when the limit over
real R exists. The upper and lower densities D⁺(Λ), D⁻(Λ) ∈ [0, ∞] use limsup and liminf. Λ has
uniform density D if #(Λ ∩ B_R(x))/vol(B_R(x)) → D as R → ∞ uniformly in x ∈ ℝᵈ, which is strictly
stronger. The counts are the counts of the point measure of Λ (SpatialPointProcessFoundations §1.1,
Tau Ceti `TauCeti.PointMeasure.count`) (AKKV25, Theorem 2.6(1), p. 6, and Definition 2.8(1), p. 7).

*Needs:* SpatialPointProcessFoundations §1.1; Tau Ceti `TauCeti.PointMeasure`,
`TauCeti.PointMeasure.count`; Mathlib `MeasureTheory.volume`, `Metric.ball`, `Metric.closedBall`,
`Filter.limsup`, `Filter.liminf`, `ZLattice.covolume.tendsto_card_div_pow''`.

API, proved here:

- *Open or closed balls.* Closed balls give the same density, upper density and lower density as
  open balls, since #(Λ ∩ B_R) ≤ #(Λ ∩ closed ball of radius R) ≤ `#(Λ ∩ B_{R′})` for R′ > R.
- *Invariance.* D(Λ + x) = D(Λ), D(UΛ) = D(Λ) for orthogonal U, and D(cΛ) = c⁻ᵈD(Λ) for c > 0,
  and the same for upper and lower densities.
- *Uniform density.* A uniform density D is a density D. Finite sets have density 0, and densities
  add over disjoint unions of sets that have densities.
- *Lattices.* A lattice L has uniform density 1/covol(L). For the centre 0 and integer radii this
  is Mathlib's lattice-point count (`ZLattice.covolume.tendsto_card_div_pow''`). In general, fix a
  bounded measurable fundamental domain D of L containing 0, of diameter δ and volume covol(L).
  For every x and R > δ, the disjoint translates ℓ + D, ℓ ∈ L ∩ B_R(x), lie in `B_{R+δ}(x)` and
  cover `B_{R−δ}(x)`, so `vol(B_{R−δ}) ≤ covol(L)·#(L ∩ B_R(x)) ≤ vol(B_{R+δ})`; divided by
  vol(B_R), both bounds tend to 1, uniformly in x.

**Checks.**

- D(ℤ) = 1: #(ℤ ∩ B_R(0)) = 2⌈R⌉ − 1 for the open ball and 2⌊R⌋ + 1 for the closed ball, and both
  divided by 2R tend to 1. ℕ ⊆ ℝ has density 1/2.
- Λ = ⋃_k ([4^k, 2·4^k) ∩ ℤ) has no density: the ratio is about 1/3 at R = 2·4^k and about 1/6 at
  R = 4ᵏ⁺¹.
- ℕ has density 1/2 for balls centred at 0 but no uniform density: balls of radius R centred far to
  the right contain about 2R of its points, ratio 1, and those far to the left none.

### 4.2 Autocorrelation measure

For R > 0 the truncated autocorrelation of Λ is the finite measure
`γ_R = vol(B_R(0))⁻¹ Σ_{x,y∈Λ∩B_R(0)} δ_{x−y}`, both points being cut off in the same centred ball.
A locally finite measure γ on ℝᵈ is the autocorrelation of Λ if γ_R → γ vaguely as R → ∞ through
the reals, in the vague topology of SpatialPointProcessFoundations §1.2. Equivalently,
∫ φ dγ_R → ∫ φ dγ for every continuous compactly supported φ (Tau Ceti
`TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`). Replacing the reals by a
sequence of radii R_k → ∞ gives the autocorrelation along (R_k) (AKKV25, Definition 2.8(2), p. 7).
More generally, a van Hove sequence is a sequence of compact sets A_k of positive volume (finite,
by compactness) with vol(∂^r A_k)/vol(A_k) → 0 for every r > 0, where ∂^r A is the set of points at
distance at most r from the frontier of A. The autocorrelation along (A_k) is the vague limit of
`γ_{A_k} = vol(A_k)⁻¹ Σ_{x,y∈Λ∩A_k} δ_{x−y}`.

*Needs:* §4.1; SpatialPointProcessFoundations §1.2; Tau Ceti `TauCeti.LocallyFiniteMeasure`,
`TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`; Mathlib
`MeasureTheory.Measure.dirac`, `HasCompactSupport`, `Metric.closedBall`.

API, proved here:

- *Uniqueness.* The vague topology is Hausdorff, so the autocorrelation is unique when it exists,
  and it is then the autocorrelation along every sequence of radii tending to ∞.
- *Positivity and symmetry.* γ is a positive measure with γ(−E) = γ(E), each γ_R being symmetric.
- *Rotations and dilations.* UΛ has autocorrelation U_*γ for orthogonal U. cΛ has autocorrelation
  c⁻ᵈ(x ↦ cx)_*γ for c > 0.
- *Translations.* If Λ has autocorrelation γ, then so does Λ + x, with the same γ, for every
  x ∈ ℝᵈ. A pair of points counted for one set and not the other lies in `B_{R+‖x‖}(0)` and not in
  `B_{R−‖x‖}(0)`. Take φ continuous with compact support and φ′ ≥ 0 continuous with compact support,
  equal to 1 on the support of φ, and write S(R) = vol(B_R(0)) γ_R(φ′). The pair sums of φ for the
  two sets then differ by at most ‖φ‖_∞ (S(R + ‖x‖) − S(R − ‖x‖)), which is o(vol B_R(0)) because
  γ_R(φ′) → γ(φ′) as R runs through the reals.
- *Balls.* Closed balls `B̄_{R_k}(0)` (Mathlib `Metric.closedBall`) with R_k > 0 and R_k → ∞ form a
  van Hove sequence. The set ∂^r of the closed ball of radius R > r is the shell
  R − r ≤ ‖x‖ ≤ R + r, and its volume divided by vol(B_R(0)) is (1 + r/R)^d − (1 − r/R)^d → 0. If
  Λ has autocorrelation γ, its autocorrelation along these closed balls is γ. For φ ≥ 0 continuous
  with compact support and δ > 0, the pair sums Σ φ(x − y) over Λ ∩ B_R(0), over Λ ∩ B̄_R(0) and
  over Λ ∩ `B_{R+δ}(0)` increase in that order. The open and the closed ball of radius R have the same
  volume, and `vol(B_{R+δ}(0))/vol(B_R(0)) → 1`. Divided by vol(B_R(0)), the outer two sums
  therefore tend to γ(φ) as R runs through the reals, and a general φ is the difference of its
  positive and negative parts.

**Checks.**

- For Λ = ℤ the autocorrelation is `δ_ℤ = Σ_{k∈ℤ} δ_k`: the number of pairs in (−R, R) with
  difference k is max(2⌈R⌉ − 1 − |k|, 0), and divided by 2R it tends to 1.
- For a lattice L, γ = covol(L)⁻¹ δ_L, by lattice-point counting in balls (4.1).
- A finite set has γ = 0.
- The rectangles [0, k] × [0, 1] ⊆ ℝ² do not form a van Hove sequence: for r ≥ 1/2 every point of
  [0, k] × [0, 1] is within r of its frontier, so the ratio in the definition is at least 1.
- The intervals [−k, k] ⊆ ℝ form a van Hove sequence: for k > r, ∂^r [−k, k] is
  [−k − r, −k + r] ∪ [k − r, k + r], of length 4r, and the ratio 4r/(2k) = 2r/k tends to 0. The
  constant sequence of empty sets is not one: its ratio would be 0/0 and its normalisation 1/0, and
  the condition of positive volume excludes it.
- The real-radius hypothesis in the comparison of closed and open balls is needed. In ℝ², let Λ be
  ℤ² together with, for each k ≥ 1, `⌈R_k^{3/2}⌉` equally spaced points on the circle of radius
  `R_k = 2^{2^k}`. Along the open balls of radii R_k the truncated autocorrelations tend to `δ_{ℤ²}`:
  the earlier circles add `O(R_{k−1}²) = O(R_k)` pairs at bounded distance. The closed balls also
  hold the circle of radius R_k, which has at least `R_k²/π − O(R_k^{3/2})` ordered pairs at
  distance less than 1. So for φ ≥ 0 equal to 1 on B_1(0) the closed-ball value exceeds the
  open-ball value by at least 1/π² − o(1). This Λ has no autocorrelation over the reals.

### 4.3 Diffraction measure

Let Λ have autocorrelation γ (4.2), of temperate growth (Mathlib
`MeasureTheory.Measure.HasTemperateGrowth`). A locally finite positive measure μ of temperate
growth is the diffraction measure of Λ if μ is the Fourier transform of γ as tempered
distributions (Mathlib `MeasureTheory.Measure.toTemperedDistribution`, `TemperedDistribution`):
∫ φ dμ = ∫ 𝓕φ dγ for every Schwartz function φ (Mathlib `SchwartzMap`). Its support (Mathlib
`MeasureTheory.Measure.support`) is the diffraction spectrum, and its atoms are the Bragg peaks, k
being a Bragg peak of intensity μ({k}) > 0. That the Fourier transform of γ is a positive
translation-bounded measure, γ being positive definite, is a theorem and is not part of the
definition (AKKV25, Definition 2.8(2), p. 7).

*Needs:* §4.2; ThetaSeries §1.1; Mathlib `SchwartzMap`, `TemperedDistribution`,
`MeasureTheory.Measure.toTemperedDistribution`, `MeasureTheory.Measure.HasTemperateGrowth`,
`MeasureTheory.Measure.support`; Tau Ceti `ZLattice.dual`, `SchwartzMap.tsum_eq_tsum_dual_fourier`.

API, proved here:

- *Uniqueness.* Two locally finite measures of temperate growth that agree on Schwartz functions
  are equal, so the diffraction measure is unique.
- *Symmetry.* μ(−E) = μ(E), since γ is symmetric.
- *Rotations, dilations and translations.* UΛ has diffraction U_*μ, cΛ has diffraction
  c⁻²ᵈ(k ↦ k/c)_*μ, and Λ + x has diffraction μ, its autocorrelation being γ (4.2).
- *Translation-bounded sets.* If Λ is translation bounded (Conventions), with
  M = sup_x #(Λ ∩ B_1(x)), then γ_R(B_1(z)) is bounded uniformly in R ≥ 1 and z ∈ ℝᵈ. For each
  x ∈ Λ ∩ B_R(0) at most M points y ∈ Λ have x − y ∈ B_1(z), all of them in B_1(x − z), and
  #(Λ ∩ B_R(0)) is at most M times the number of unit balls covering B_R(0), which is O(R^d) for
  R ≥ 1. So γ(B_1(z)) is bounded in z, γ(B_R(0)) = O(R^d) as R → ∞, and γ has temperate growth. No
  bound holds uniformly for small R (Checks).

**Checks.**

- For Λ = ℤ, μ = δ_ℤ by Poisson summation (ThetaSeries §1.1, Tau Ceti
  `SchwartzMap.tsum_eq_tsum_dual_fourier`): pure point diffraction with a Bragg peak of intensity 1
  at each integer.
- For a lattice L, `μ = covol(L)⁻² δ_{L*}`, by the same formula
  `Σ_{x∈L} f(x) = covol(L)⁻¹ Σ_{m∈L*} 𝓕f(m)`.
- For a finite set, γ = 0, so μ = 0 and the diffraction spectrum is empty.
- For Λ = ℤ and 0 < R < 1 only the point 0 lies in B_R(0), so γ_R = δ_0/(2R) and
  γ_R(B_1(0)) = 1/(2R), which is 1, 2 and 4 at R = 1/2, 1/4 and 1/8: the bound of the
  translation-bounded case needs R bounded below. For R ≥ 1, γ_R(B_1(0)) = (2⌈R⌉ − 1)/(2R) ≤ 3/2.

### 4.4 Hyperuniform point set (supporting)

A point set Λ with diffraction measure μ (4.3) is hyperuniform if
μ(B_ε(0) ∖ {0})/vol(B_ε(0)) → 0 as ε → 0⁺ (AKKV25, Definition 2.8(2), p. 7; BH24, §1.1,
pp. 1–2, and Definition 3.1, p. 11, for invariant point processes in terms of the centred
diffraction, which for an ergodic process is the diffraction without its atom at 0 by BH24,
Proposition 2.5, p. 9). In physical space, hyperuniformity is a number variance of balls of
radius R that is o(R^d) (TS03, §II, equation (41), where the volume coefficient of the
variance vanishes, and §I, equation (3), the stronger growth of order R^(d−1); BH24,
Definition 3.2, pp. 11–12). The equivalence of the two forms for point processes is BH24,
Theorem 1.1, p. 2, and is not stated here.

*Needs:* §§4.1 and 4.3; Mathlib `MeasureTheory.volume`, `Metric.ball`.

API, proved here:

- *Invariance.* Hyperuniformity is preserved by rotations, by dilations Λ ↦ cΛ and by
  translations (4.3).
- *Lattices.* If μ is supported on a lattice, Λ is hyperuniform.

**Checks.**

- A lattice L is hyperuniform: μ is supported on L*, so μ(B_ε(0) ∖ {0}) = 0 when ε is at most the
  least norm of a nonzero vector of L*.
- A finite set is hyperuniform, its diffraction being 0.
- Every set with a uniform density C (4.1) satisfies the physical-space condition as printed in
  AKKV25, Definition 2.8(1): the mean over x ∈ B_R(0) of |#(Λ ∩ B_R(x))/vol(B_R) − C|² tends to 0,
  since the ratio tends to C uniformly. So that printed condition does not test hyperuniformity,
  and the spectral form is the definition.
- The comparison with processes needs ergodicity. The invariant process that is ℤ + U or
  2ℤ + 2U with probability 1/2 each, U uniform on [0, 1), is not ergodic. Its intensity is 3/4 and
  its diffraction `(1/2)δ_ℤ + (1/8)δ_{(1/2)ℤ}` has the atom 5/8 at 0, so its centred diffraction
  keeps the atom 5/8 − (3/4)² = 1/16 there, and the number variance of an interval of length ℓ
  grows like ℓ²/16. Deleting the atom at 0 instead would leave no mass near 0 and call this
  process hyperuniform. For the ergodic process ℤ + U the atom at 0 is 1 = 1², and the two agree.

### 4.5 Stealthy hyperuniform point set

A hyperuniform point set Λ (4.4) with diffraction measure μ is stealthy if 0 is an isolated point
of the support of μ: μ({0}) > 0 and μ(B_ε(0) ∖ {0}) = 0 for some ε > 0. Hyperuniformity is a
hypothesis, as the name stealthy hyperuniform says. A diffraction that merely vanishes near 0
does not make a set stealthy (AKKV25, p. 7, after Definition 2.8, and Theorem 2.9, p. 8, where
discrete Fourier quasicrystals are stealthy hyperuniform).

*Needs:* §§4.3 and 4.4; Mathlib `MeasureTheory.Measure.support`; Tau Ceti `ZLattice.dual`.

API, proved here:

- *Two formulations.* 0 is an isolated point of the support of μ (Mathlib
  `MeasureTheory.Measure.support`) exactly when μ({0}) > 0 and μ(B_ε(0) ∖ {0}) = 0 for some ε > 0.
- *Hypothesis.* The second condition implies hyperuniformity (4.4), so a point set whose
  diffraction has 0 as an isolated point of its support is stealthy hyperuniform.
- *Invariance.* Stealthiness is preserved by translations and rotations (4.3), and by dilations
  Λ ↦ cΛ, which replace the admissible ε by ε/c.

**Checks.**

- Every lattice L is stealthy, for every ε below the least norm of a nonzero vector of L*, with
  μ({0}) = covol(L)⁻².
- A union of m ≥ 1 distinct cosets t_i + L of one lattice has
  `μ = covol(L)⁻² Σ_{k∈L*} |Σ_i e^{−2πi⟨k, t_i⟩}|² δ_k`, supported on L* with
  μ({0}) = (m/covol(L))² > 0, so it is stealthy; ℤ = 2ℤ ∪ (2ℤ + 1) gives μ = δ_ℤ again. For m = 0
  the union is empty, μ = 0 and μ({0}) = 0: it is not stealthy, as the next Check says of every
  finite set.
- A finite set has μ = 0, so 0 is not in the support: it is hyperuniform but not stealthy, although
  μ vanishes near 0.

### Examples

ℤ, ℕ and lattices; finite unions of cosets of a lattice; finite sets; the set ⋃_k [4^k, 2·4^k) ∩ ℤ
without density.

### Dependencies

4.1 uses the point measures of SpatialPointProcessFoundations §1.1 and Mathlib's lattice-point
counting. 4.2 uses 4.1 and the vague topology of SpatialPointProcessFoundations §1.2. 4.3 uses 4.2,
Mathlib's tempered distributions and Poisson summation (ThetaSeries §1.1). 4.4 uses 4.1 and 4.3,
and 4.5 uses 4.3 and 4.4.

## Layer 5: Descartes configurations and Apollonian circle packings

### 5.1 Oriented generalised circle and its bend

A generalised circle is a circle {|z − a| = r} with r > 0, or a line together with ∞, in the
Riemann sphere ℂ̂ (Mathlib `OnePoint`). An oriented generalised circle is a generalised circle with
one of the two components of its complement chosen as its interior. Equivalently, it is given by
its interior: an open disc {|z − a| < r}, an open disc exterior {|z − a| > r} ∪ {∞}, or an open
half-plane {z : Re(ū z) > c} with |u| = 1 and c ∈ ℝ, the circle being the frontier of the
interior in ℂ̂. Its oriented curvature, or bend, is 1/r, −1/r or 0 in these three cases. Two
oriented generalised circles are tangent with disjoint interiors if their circles meet in exactly
one point of ℂ̂ and their interiors are disjoint (LMW02, §1, p. 2; HKRS24, §1.1, p. 3).

The type `OrientedCircle` has one constructor for each kind of interior, `OrientedCircle.disc`,
`OrientedCircle.exterior` and `OrientedCircle.halfPlane`, carrying (a, r) with r > 0, or (u, c)
with |u| = 1. `OrientedCircle.interior`, `OrientedCircle.circle` and `OrientedCircle.bend` are the
interior, the circle and the bend, and `OrientedCircle.IsTangentDisjoint` is tangency with
disjoint interiors.

*Needs:* Mathlib `OnePoint`, `OnePoint.instGLAction`, `Metric.ball`, `frontier`.

API, proved here:

- *Data.* The interior determines the constructor and its data: the centre and radius of a disc
  or of a disc exterior, and the unit normal u and the constant c of a half-plane. So two oriented
  generalised circles are equal exactly when their interiors are.
- *Orientation.* Reversing the orientation of a circle negates its bend; a line has bend 0 with
  either orientation.
- *Tangency.* Two circles with their discs as interiors are tangent with disjoint interiors exactly
  when the distance of their centres is r₁ + r₂. The disc of radius r₁ and the exterior of the
  circle of radius r₂ > r₁ are so exactly when that distance is r₂ − r₁.
- *Möbius maps.* Each element of GL₂(ℂ) (Mathlib `OnePoint.instGLAction`) maps generalised circles
  to generalised circles and the two components of the complement of one onto those of the other.
  So it acts on oriented generalised circles and preserves tangency with disjoint interiors; bends
  are not preserved.

**Checks.**

- The unit circle has bend 1 with the unit disc as interior and −1 with the exterior; the real line
  with the upper half-plane as interior has bend 0.
- The lines Im z = 0 and Im z = 1, with interiors {Im z < 0} and {Im z > 1}, are tangent with
  disjoint interiors, meeting only at ∞.
- The circles |z| = 1 and |z − 3| = 2, with their discs as interiors, are tangent at 1 with disjoint
  interiors and bends 1 and 1/2.
- z ↦ 1/z, the matrix [[0, 1], [1, 0]], maps the circle |z − 1| = 1 to the line Re w = 1/2
  together with ∞, sending 0 to ∞, 2 to 1/2 and 1 + i to (1 − i)/2.

### 5.2 Descartes quadruple

A Descartes quadruple is (a, b, c, d) ∈ ℝ⁴ with (a + b + c + d)² = 2(a² + b² + c² + d²) and
a + b + c + d > 0 (`IsDescartesQuadruple`). Equivalently Q_D(a, b, c, d) = 0 and a + b + c + d > 0
for the Descartes form Q_D(w) = (Σ w_i)² − 2 Σ w_i² (`descartesForm`, over any commutative
ring). It is integral if it lies in ℤ⁴, and primitive if moreover
gcd(a, b, c, d) = 1. That the Descartes quadruples are exactly the bend quadruples of the Descartes
configurations of 5.3 is the Descartes circle theorem and its converse, both stated in 5.3, and not
part of the definition (HKRS24, §1.1,
p. 3; GLMWY03, Definition 2.1, p. 7, which imposes no sign and writes Q_D with the opposite sign;
LMW02, Theorem 1.1, p. 1, for the relation, and Theorem 3.1, p. 7, for the converse, where the
sign of the sum, proved in 5.3, selects the orientation with disjoint interiors).

*Needs:* Mathlib `Finset.gcd`.

API, proved here:

- *Swaps.* Replacing a by 2(b + c + d) − a preserves Q_D = 0, the two values being the roots of
  Q_D as a quadratic in its first entry. It also preserves the sign of the sum: with t = b + c + d,
  the two sums have product 2t² + 2(b² + c² + d²) > 0. So swaps map Descartes quadruples to
  Descartes quadruples, and the same holds in every entry.
- *Sign.* (a, b, c, d) ↦ (−a, −b, −c, −d) preserves Q_D and negates the sum, so exactly one of a
  solution of Q_D = 0 with nonzero sum and its negative is a Descartes quadruple.

**Checks.**

- (−1, 2, 2, 3) is a primitive integral Descartes quadruple: 6² = 36 = 2(1 + 4 + 4 + 9).
- (0, 0, 1, 1) is one, as 2² = 4 = 2(0 + 0 + 1 + 1); (1, 1, 1, 1) is not, as 16 ≠ 8.
- (1, −2, −2, −3) satisfies the quadratic equation but has negative sum, so it is excluded.
- Replacing a by 2(b + c + d) − a sends (−1, 2, 2, 3) to (15, 2, 2, 3), with
  22² = 484 = 2(225 + 4 + 4 + 9).

### 5.3 Descartes configuration (supporting)

A Descartes configuration is an ordered quadruple (C₁, C₂, C₃, C₄) of oriented generalised circles
(5.1) that are pairwise tangent with disjoint interiors, no point of ℂ̂ lying on three of them, so
that the six points of tangency are distinct (`IsDescartesConfiguration`, for a family indexed by
Fin 4). Its bend quadruple is (bend C₁, …, bend C₄) (`bendQuadruple`) (LMW02, §1, pp. 1–2;
HKRS24, §1.1, p. 3). The condition on three circles follows from the others: a Möbius map (5.1)
sending a common point of three of them to ∞ would make their interiors three pairwise disjoint
open half-planes, which do not exist (see the sign of the sum below).

*Needs:* §§5.1 and 5.2.

API, proved here:

- *Descartes circle theorem* (`isDescartesQuadruple_bendQuadruple`). The bend quadruple of a
  Descartes configuration is a Descartes quadruple. The relation Q_D = 0 is LMW02, Theorem 1.1,
  p. 1, a classical theorem, with signed bends by the remark on oriented curvatures on p. 2 (route:
  the curvature-centre coordinates of LMW02, §3). The relation also holds after reversing all four
  orientations, so the sign of the sum is a separate step. Two disc exteriors both contain ∞, so at
  most one C_i is an exterior. If one is, of radius R, its interior meets every half-plane, so the
  other three are discs in the closed disc of radius R, with bends at least 1/R, and the sum is at
  least 3/R − 1/R > 0. Otherwise every bend is at least 0, and the sum vanishes only for four
  half-planes; but two disjoint open half-planes have opposite unit normals, so no three are
  pairwise disjoint.
- *Swap.* For each i there is exactly one oriented generalised circle C_i′ ≠ C_i such that replacing
  C_i by C_i′ gives a Descartes configuration. Its bend is `2Σ_{j≠i} bend C_j − bend C_i` (LMW02,
  equation (2.1), p. 3; GLMWY03, equation (2.2), p. 7). C_i′ is the image of C_i under the
  inversion in the circle through the three points of tangency that do not lie on C_i (GLMWY05,
  (4.2), p. 18).
- *Existence* (`exists_isDescartesConfiguration_bendQuadruple`). Conversely, every Descartes
  quadruple (5.2) is the bend quadruple of a Descartes configuration (LMW02, Theorem 3.1, p. 7,
  which gives four circles whose interiors are disjoint either with the given orientations or with
  all four reversed, the positive sum excluding the second case by the sign step above; HKRS24,
  §1.1, p. 3). Route: let b be a Descartes quadruple. If two entries, say b₁ and b₂, are at
  most 0, both are 0. Indeed, b₃ and b₄ being real, Q_D(b) = 0 gives
  `(b₁ − b₂)² ≤ 2(b₁ + b₂)(b₃ + b₄)`, and if b₁ + b₂ < 0 the positive sum makes b₃ + b₄ > 0 and
  the right side negative. In that case the other two entries are equal and positive, and a
  rescaled and reordered strip configuration of the Checks below realises b. Otherwise three
  entries, say b₁, b₂, b₃, are positive, and discs with these bends are pairwise externally
  tangent when their centres form the triangle with sides r_i + r_j. A Möbius map sending the
  point of tangency of the first two to ∞ turns them into parallel lines with the image of the
  third tangent to both between them, so some oriented circle completes the three discs to a
  Descartes configuration, and the swap at 4 gives a second. By the Descartes circle theorem both
  bends are roots of Q_D as a quadratic in the fourth entry. The roots
  `b₁ + b₂ + b₃ ± 2√(b₁b₂ + b₂b₃ + b₃b₁)` are distinct and the swap formula exchanges them, so the
  two circles have the two roots as bends, and b₄ is one of them.
- *Congruence.* Two Descartes configurations with the same ordered bend quadruple are congruent by
  an isometry of the plane, possibly reversing orientation (LMW02, Theorem 3.1, p. 7, which
  includes lines). The radii fix the distances between the centres of tangent circles, a circle of
  radius r tangent to a line has its centre at distance r from it, and two lines of a configuration
  are parallel, so C₁, C₂, C₃ are determined up to isometry. C₄ is one of the two circles of the
  swap at 4. When the two bends 2(b₁ + b₂ + b₃) − b₄ and b₄ are equal, the
  circle through the three points of tangency of C₁, C₂, C₃ is a line, and the reflection in it
  exchanges the two circles.
- *Symmetries.* Möbius maps (5.1) and reflections send Descartes configurations to Descartes
  configurations, and permuting a configuration gives a configuration.

**Checks.**

- The unit circle with the exterior as interior, the circles |z ∓ 1/2| = 1/2 and the circle
  |z − 2i/3| = 1/3, the last three with their discs as interiors, form a Descartes configuration
  with bend quadruple (−1, 2, 2, 3); for instance |1/2 − 2i/3| = 5/6 = 1/2 + 1/3.
- The lines Im z = 0 and Im z = 2, with interiors {Im z < 0} and {Im z > 2}, and the unit circles
  about i and 2 + i with their discs, form a configuration with bend quadruple (0, 0, 1, 1).
- Reversing all four orientations in the first Check gives bends (1, −2, −2, −3) and interiors
  that are not disjoint, so the result is not a Descartes configuration.

### 5.4 Apollonian circle packing

Let 𝒟 be a Descartes configuration (5.3). A swap at i replaces C_i by the circle C_i′ of 5.3. The
configurations reachable from 𝒟 form the smallest set containing 𝒟 and closed under swaps. In
Lean, `IsDescartesSwap 𝒟 𝒟′` says that 𝒟′ is a Descartes configuration differing from 𝒟 at exactly
one index, so that by 5.3 it is the swap of 𝒟 there, and the configurations reachable from 𝒟 are
the 𝒟′ with `Relation.ReflTransGen IsDescartesSwap 𝒟 𝒟′`. The
Apollonian circle packing 𝒫(𝒟) is the set of oriented generalised circles occurring in them, with
its curvature multiset, the bends of its circles each counted once. Repeatedly, for each triple of
mutually tangent circles present, it adds the circles tangent to all three. The Apollonian gasket is
the closure in ℂ̂ of the union of its circles, also called its residual set (HKRS24, §1.1, p. 3, and
§3, p. 6; GLMWY03, §1, p. 2; GLMWY05, (4.1), p. 18, and the definition of the residual set,
p. 19).

*Needs:* §5.3; Mathlib `closure`, `OnePoint`, `Relation.ReflTransGen`.

API, proved here:

- *Independence of the start.* Swaps are involutions, so every configuration reachable from 𝒟
  generates the same packing.
- *Euclidean motions.* Packings generated by configurations with the same ordered bend quadruple
  are congruent by an isometry of the plane (5.3), so up to isometry the packing is determined by
  its initial curvature quadruple. Every Descartes quadruple is the bend quadruple of some
  configuration (5.3, *Existence*), so the packing generated by a Descartes quadruple, that of any
  configuration with that bend quadruple, is well defined up to isometry (HKRS24, §1.1, p. 3).
- *Invariance.* The packing and its gasket are invariant under the four inversions of 5.3 and the
  group they generate, and Möbius maps carry packings to packings.

The following facts on the gasket are cited with their sources and are not targets here. The
gasket is the complement in ℂ̂ of the union of the interiors of the circles, and it has Lebesgue
measure zero (GLMWY05, Theorem 4.2(1) and (2), p. 20). For the packing of (−1, 2, 2, 3) of 5.3,
which lies in the closed unit disc, the gasket is the limit set of the Schottky group generated by
the parabolic maps P₁ = [[1 − i, 1], [1, 1 + i]] and P₂ = [[1, 0], [−2i, 1]], whose commutator is
parabolic too (GLMWY05, Appendix B, Proposition 8.1, p. 36). The orientation-preserving maps among
the products of the four inversions form the group generated by three parabolic maps (GLMWY05,
equation (8.3), p. 37). Limit sets of groups of Möbius maps of ℂ̂ have no carrier in the libraries:
Tau Ceti's limit sets are those of subgroups of PSL₂(ℝ) acting on the extended real line.

**Checks.**

- The four swaps of the configuration (−1, 2, 2, 3) of 5.3 give new circles of bends 15, 6, 6 and
  3, the last being |z + 2i/3| = 1/3.
- In the strip configuration (0, 0, 1, 1) of 5.3, swapping the line Im z = 0 gives the circle of
  bend 2(0 + 1 + 1) − 0 = 4, about 1 + 7i/4, in the gap between the two unit circles and the line
  Im z = 2.
- Every curvature of the packing of (−1, 2, 2, 3) is an integer, since the swap formula preserves
  integrality.
- The traces of P₁ and P₂ are 2, and the trace of P₁P₂P₁⁻¹P₂⁻¹ is −2, so all three are parabolic.

### 5.5 Apollonian group

The Apollonian group 𝒜 is the subgroup of GL₄(ℤ) (Mathlib `Matrix.GeneralLinearGroup` on Fin 4
over ℤ) generated by the four involutions S₁, …, S₄, where S_i replaces the i-th entry a_i of a
quadruple by `2Σ_{j≠i} a_j − a_i` and fixes the others (Mathlib `Subgroup.closure`). It acts on ℝ⁴
and ℤ⁴ by matrix multiplication on column vectors (GLMWY03, Definition 3.1, pp. 12–13; HKRS24, §3,
p. 6). With the entries indexed by Fin 4, the matrix of S_i is `apollonianReflection` at the index
of the i-th entry, `apollonianGenerator` is the same matrix as a unit of GL₄(ℤ), and
`apollonianGroup` is 𝒜.

*Needs:* §§5.2 and 5.4; Mathlib `Matrix.GeneralLinearGroup`, `Subgroup.closure`, `Matrix.mulVec`.

API, proved here:

- *Descartes form.* S_i² = 1 and Q_D(S_i a) = Q_D(a), so every element of 𝒜 preserves Q_D on ℝ⁴
  (`descartesForm_mulVec_of_mem_apollonianGroup`). 𝒜 maps Descartes quadruples to Descartes
  quadruples (5.2; `isDescartesQuadruple_mulVec_of_mem_apollonianGroup`), and it preserves ℤ⁴ and
  the gcd of the entries, each S_i being invertible over ℤ.
- *Orbits* (`bendQuadruple_reachable_eq_orbit`). For a Descartes configuration 𝒟, the ordered bend
  quadruples of the configurations reachable from 𝒟 by swaps in place form exactly the orbit 𝒜·b(𝒟)
  of its bend quadruple (5.3, swap formula). The entries of the quadruples in the orbit are exactly
  the curvatures of the packing 𝒫(𝒟). Reordering a configuration permutes the entries, so the
  unordered quadruples of a packing form one orbit up to permutation (HKRS24, §3, p. 6).

**Checks.**

- S_i² = 1 and Q_D(S_i a) = Q_D(a): as a function of a_i, Q_D is a quadratic symmetric about
  `a_i = Σ_{j≠i} a_j`, and S_i is the reflection in that value.
- S₁(−1, 2, 2, 3) = (15, 2, 2, 3), again a Descartes quadruple: 22² = 2(225 + 4 + 4 + 9).
- The orbit of an integral quadruple consists of integral quadruples, so a packing with one integral
  Descartes quadruple is integral.
- S₄ fixes (−1, 2, 2, 3). The permuted quadruple (2, −1, 2, 3) is not in 𝒜·(−1, 2, 2, 3): every
  other element of that orbit has largest entry at least 6, while (2, −1, 2, 3) has largest
  entry 3. So the orbit statement is one for swaps in place.

### 5.6 Integral and primitive packings and the root quadruple

An Apollonian circle packing (5.4) is integral when one, equivalently every, Descartes quadruple
of curvatures of a configuration in it consists of integers, so that all its curvatures are
integers. It is primitive when moreover the gcd of a quadruple's entries, which is the same for
every quadruple of the packing, is 1. The root quadruple of an integral packing is the quadruple
(a, b, c, d), a ≤ b ≤ c ≤ d, of its four smallest curvatures counted with multiplicity, the outer
circle's negative curvature first (HKRS24, §1.1, p. 3; GLMWY03, §1, p. 2).

*Needs:* §5.5; Mathlib `Finset.gcd`.

API, proved here:

- *One or every.* A packing with one integral, respectively primitive, quadruple has only such
  quadruples, by the orbit statement of 5.5.
- *Root quadruple.* The curvatures of an integral packing are integers bounded below, so the four
  smallest counted with multiplicity are well defined, even when a value has infinitely many
  circles. They are the bends of a configuration of the packing. They form the root quadruple of
  GLMWY03, Definition 3.2, p. 15: a ≤ 0 ≤ b ≤ c ≤ d and a + b + c ≥ d. That quadruple is unique in
  its orbit up to order (GLMWY03, Theorem 3.2, p. 16), and every other curvature is at least d
  (GLMWY03, Lemma 3.1, pp. 14–15, and Theorem 3.3, p. 17).

**Checks.**

- (−1, 2, 2, 3) is the root quadruple of the packing of 5.3, which is primitive: −1 ≤ 0 ≤ 2 ≤ 2 ≤ 3
  and −1 + 2 + 2 ≥ 3. Its curvatures up to 30 are −1, 2, 2, 3, 3, 6 (four times), 11, 14 (four
  times each), 15 (twice), 18, 23, 26, 27, 30 (four times each).
- The reflections of the Apollonian group preserve integrality and the gcd:
  (−1, 2, 2, 3) ↦ (−1, 2, 6, 3) ↦ (−1, 2, 6, 11), by S₃ and then S₄.
- Halving all radii of that packing gives the quadruple (−2, 4, 4, 6): integral but not primitive.
- The strip packing of (0, 0, 1, 1) is integral and primitive, with root quadruple (0, 0, 1, 1),
  although it has infinitely many circles of bend 1.

### 5.7 Missing curvature of an Apollonian packing

Let 𝒫 be a primitive integral Apollonian packing (5.6). A positive integer c is admissible for 𝒫
when it is congruent modulo 24 to the curvature of some circle of 𝒫, and missing when it is
admissible but no circle of 𝒫 has curvature c (HKRS24, §1.2, p. 3, and Proposition 2.1, p. 4,
where the possible sets of admissible residues are listed).

*Needs:* §5.6; Mathlib `ZMod`.

API, proved here:

- *Residues.* The admissible residues are the reductions modulo 24 of the entries of the quadruples
  in the orbit of the root quadruple under 𝒜 acting on (ℤ/24)⁴ (5.5), a finite computation.
- *Basic facts.* Every positive curvature of 𝒫 is admissible, and admissibility depends only on c
  modulo 24.

**Checks.**

- In the packing with root quadruple (−1, 2, 2, 3) the curvatures modulo 24 are exactly 2, 3, 6,
  11, 14, 15, 18, 23, the entries of its orbit of 40 ordered quadruples modulo 24. So 1, 5 and 7 are
  not admissible.
- All of 2, 3, 6, 11, 14, 15, 18, 23, 26, 27, 30 occur as curvatures in that packing (5.6), so none
  of them is missing; no admissible curvature up to 60 is missing.
- The packing with root quadruple (−3, 5, 8, 8) has admissible residues 0, 5, 8, 12, 20, 21, and its
  missing curvatures up to 60 are 24, 36 and 60. 36 is a square, in line with HKRS24, Theorem 1.6,
  p. 3, by which that packing has no square curvature.

### Examples

The bounded packing (−1, 2, 2, 3) in the unit disc and its mirror images, the strip packing
(0, 0, 1, 1), the packings (−2, 3, 6, 7) and (−3, 5, 8, 8), and the non-primitive (−2, 4, 4, 6).

### Dependencies

5.1 uses Mathlib's Riemann sphere, its topology and its GL₂(ℂ) action. 5.2 is arithmetic in ℝ⁴ and
ℤ⁴. 5.3 uses 5.1 and 5.2, 5.4 uses 5.3 and Mathlib's reflexive transitive closure of a relation,
5.5 uses 5.2, 5.4 and Mathlib's general linear groups, 5.6 uses 5.5, and 5.7 uses 5.6.

## Layer 6: Bar-joint frameworks and generic rigidity

Throughout, G is a simple graph on a finite type V, d ≥ 1, and p : V → ℝᵈ is a placement
(Conventions).

### 6.1 Edge function of a framework

The edge function, or measurement map, of G in dimension d is `m_{d,G} : (V → ℝᵈ) → (E(G) → ℝ)`,
sending p to the squared edge lengths `m_{d,G}(p)(uv) = ‖p(u) − p(v)‖²`. It is well defined on
unordered edges and polynomial in the coordinates of p (GJKV25, §2.1, p. 4).

*Needs:* Mathlib `SimpleGraph`, `SimpleGraph.edgeSet`, `Sym2`, `EuclideanSpace`.

API, proved here:

- *Invariance.* `m_{d,G}(Ap + b) = m_{d,G}(p)` for every orthogonal A and translation b, and
  `m_{d,G}(tp) = t² m_{d,G}(p)` for t ∈ ℝ.
- *Agreement.* SwitchingGamesForestCountsAndBracedGrids (Conventions and §4.0) treats planar
  frameworks, families of points of ℝ × ℝ indexed by a type ι with a relation `bar`; they are the
  case d = 2, with the bars as edges.

**Checks.**

- For K₃ with p = (0, 0), (1, 0), (0, 1) the edge function is (1, 2, 1) on the edges 01, 12, 02.
- Rotating that placement by π/2 and translating it leaves (1, 2, 1) unchanged; doubling it gives
  (4, 8, 4).

### 6.2 Rigidity matrix

The rigidity matrix R(G, p) is the real matrix with rows indexed by E(G) and columns by V × Fin d.
Its entry at (e, (w, k)) is the k-th coordinate of p(w) − p(w′) if w is an endpoint of e with other
endpoint w′ (Mathlib `Sym2.Mem.other`), and 0 otherwise. So the row of uv has p(u) − p(v) in the
columns of u, p(v) − p(u) in those of v and zeros elsewhere, whichever endpoint is named first
(`rigidityMatrix G p`; GJKV25, §2.1, p. 4, where R(G, p) is the Jacobian of `m_{d,G}` at p, twice
this matrix).

*Needs:* §6.1; Mathlib `Matrix`, `Matrix.rank`, `Sym2.Mem.other`, `fderiv`.

API, proved here:

- *Jacobian.* R(G, p) is one half of the Jacobian of `m_{d,G}` at p (Mathlib `fderiv`).
- *Flexes.* The kernel of R(G, p) is the space of infinitesimal flexes, the q : V → ℝᵈ with
  ⟨p(u) − p(v), q(u) − q(v)⟩ = 0 for every edge uv. It contains the infinitesimal rigid motions
  q(v) = Sp(v) + b with S skew-symmetric, a space of dimension (d+1 choose 2) when p(V) affinely
  spans ℝᵈ. Hence rank R(G, p) ≤ d#V − (d+1 choose 2) in that case.
- *Agreement.* For d = 2 the kernel is `infFlexes p bar` of SwitchingGamesForestCountsAndBracedGrids
  (Conventions), whose defining condition is the row condition above.

**Checks.**

- For K₂ in ℝ¹ with p = (0, 1) the matrix is [−1, 1], with kernel the equal velocities, the
  translations.
- For K₃ with affinely independent vertices in ℝ², R is a 3 × 6 matrix of rank 3, and its kernel is
  the 3-dimensional space of infinitesimal rigid motions.

### 6.3 Row matroid of a real matrix (supporting)

Let M be a real matrix with rows indexed by a finite type ι and columns by a finite type κ. Its
row matroid is the linear matroid of GradedPosetsAndGeometricLattices §2.4 (`IsLinearMatroid`) for
the field ℝ, the vector space κ → ℝ and the family of rows i ↦ M i: the matroid on ι whose
independent sets are the I ⊆ ι whose rows `(M i)_{i∈I}` are linearly independent (Mathlib
`LinearIndependent`), with the existence and uniqueness of the linear matroid (GJKV25, §2.1, p. 4,
which uses the row matroid of R(G, p)).

*Needs:* GradedPosetsAndGeometricLattices §2.4; Mathlib `Matroid`, `Matroid.eRk`,
`Matroid.restrict`, `LinearIndependent`, `Matrix.rank`, `Matrix.finrank_span_range_row`.

API, proved here:

- *Rank function.* The rank of a set A of rows is the rank of the submatrix of the rows in A
  (Mathlib `Matrix.rank`). The rank formula of GradedPosetsAndGeometricLattices §2.4 gives the
  dimension of the span of those rows, and that dimension is the rank of the submatrix (Mathlib
  `Matrix.finrank_span_range_row`).
- *Operations.* Multiplying rows by nonzero scalars, or multiplying M on the right by an invertible
  matrix, does not change the row matroid; restricting to a set of rows is matroid restriction
  (Mathlib `Matroid.restrict`).

**Checks.**

- The rows of the n × n identity matrix form the free matroid: every set is independent.
- For M = [[1, 0], [0, 1], [1, 1]] every two rows are independent and the three are not: the row
  matroid is the uniform matroid of rank 2 on three elements.
- A zero row is a loop, and the row matroids of M and 2M are equal.

### 6.4 Generic rigidity matroid

A placement p is generic if its d·#V coordinates are algebraically independent over ℚ (Mathlib
`AlgebraicIndependent`; `IsGenericPlacement p`). The d-dimensional rigidity matroid R_d(G) is the
row matroid (6.3), on E(G), of R(G, p) for a generic placement p, as a Mathlib matroid; r_d is its
rank function. It does not depend on the generic p, since a minor of R(G, p) vanishes at one generic
point exactly when it vanishes as a polynomial with rational coefficients (GJKV25, §2.1, p. 4).

*Needs:* §§6.2 and 6.3; TuttePolynomialAndArrangements §4.1; Mathlib `AlgebraicIndependent`,
`MvPolynomial`, `LinearIndepOn`, `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsAcyclic`.

API, proved here:

- *Generic placements.* Generic placements exist, ℝ having infinite transcendence degree over ℚ.
- *Independence of p* (`linearIndepOn_rigidityMatrix_iff`). For F ⊆ E(G) the following are
  equivalent: the rows indexed by F are independent at some generic p; at every generic p; at some
  placement p. This holds for every d ≥ 0; for d = 0 the matrix has no columns, and a set of rows
  is independent exactly when it is empty. A nonzero minor is a polynomial with integer
  coefficients in the coordinates that is nonzero somewhere, and such a polynomial does not vanish
  at an algebraically independent point. So R_d(G) is well defined, and r_d(F) is the largest rank
  of the rows F over all placements.
- *Subgraphs and isomorphisms.* For a subgraph H of G, R_d(H) is the restriction of R_d(G) to E(H),
  and isomorphic graphs have isomorphic rigidity matroids.
- *Dimension one* (`linearIndepOn_rigidityMatrix_one_iff`). In ℝ¹, at every placement with
  pairwise distinct points, in particular at a generic one, a set F of rows is independent exactly
  when the graph with edge set F is acyclic (Mathlib `SimpleGraph.fromEdgeSet`,
  `SimpleGraph.IsAcyclic`), that is, when F is a forest: the row of uv is p(u) − p(v) ≠ 0 times the
  row of uv in the signed incidence matrix. So R_1(G) is the cycle matroid of G
  (TuttePolynomialAndArrangements §4.1, `IsGraphicMatroid`).

**Checks.**

- In R_2 the triangle is independent, of rank 3, and K₄ has rank 5 = 2·4 − 3, so its six edges
  contain a circuit.
- A single edge is independent in every dimension d ≥ 1, its row being nonzero when p(u) ≠ p(v).
- In ℝ¹ the placement p = (0, 0, 1) of the path 0–1–2 makes the row of the edge 01 zero, so that
  forest is dependent there: the dimension-one statement needs distinct points.
- In R_1 the 4-cycle C₄ has rank 3 = 4 − 1, its four edges forming a circuit.

### 6.5 Generically rigid graph

A graph G on V is generically rigid in ℝᵈ if r_d(E(G)) = r_d(E(K_V)), r_d computed in R_d(K_V)
(6.4): its edges span the d-dimensional rigidity matroid of the complete graph on V. This spanning
form is the definition, valid for every vertex set. For #V ≥ d + 1 the rank of the complete graph
is d#V − (d+1 choose 2), and the condition says that generic frameworks (G, p) are infinitesimally
rigid, their flexes being the infinitesimal rigid motions (GJKV25, §2.1, p. 4, with the rank of
complete graphs as property (a)).

*Needs:* §6.4; TuttePolynomialAndArrangements §4.1.

API, proved here:

- *Complete graphs.* r_d(E(K_n)) = dn − (d+1 choose 2) for n ≥ d (GJKV25, property (a)). For
  n = d this is (d choose 2), all the edges, while for n = d − 1 the formula is one less than the
  true rank (d−1 choose 2).
- *Monotonicity.* Adding edges to a rigid graph keeps it rigid, and complete graphs are rigid.
- *Infinitesimal rigidity.* For #V ≥ d + 1, G is rigid exactly when, at a generic p, the kernel of
  R(G, p) consists of the infinitesimal rigid motions (6.2).

**Checks.**

- The triangle is rigid in ℝ², while the 4-cycle C₄ is not: its rank is 4 < 5 = r_2(E(K₄)).
- K₂ is rigid in ℝ³, its edge spanning R_3(K₂), although d#V − (d+1 choose 2) = 6 − 6 = 0 ≠ 1: the
  count formula applies only for #V ≥ d.
- For a nonempty vertex set V, a graph is rigid in ℝ¹ exactly when it is connected:
  r_1(E(G)) = #V − c(G) and r_1(E(K_V)) = #V − 1 (TuttePolynomialAndArrangements §4.1).

### Examples

Triangles, 4-cycles and complete graphs in dimensions 1, 2 and 3; the uniform matroid of rank 2 on
three elements as a row matroid.

### Dependencies

6.1 uses Mathlib's simple graphs and Euclidean spaces. 6.2 uses 6.1 and Mathlib's matrices. 6.3
uses the linear matroid of GradedPosetsAndGeometricLattices §2.4 and Mathlib's matrix rank.
6.4 uses 6.2, 6.3, algebraic independence, Mathlib's acyclic graphs and the cycle matroid of
TuttePolynomialAndArrangements §4.1. 6.5 uses 6.4 and TuttePolynomialAndArrangements §4.1.

## Layer 7: Periodic charge distributions and the energy of ionic crystals

Throughout, L is a lattice of ℝᵈ (Conventions) with a basis b₁, …, b_d (Mathlib `Module.Basis`),
d ≥ 1, and N ≥ 1 is an integer.

### 7.1 Periodic charge distribution

An N-periodic charge distribution on L is a function ε : L → ℝ with ε(x + Nb_i) = ε(x) for all x
and i; that is, a function on the quotient L/NL, which has N^d elements. It is admissible, neutral
and normalised, if `Σ_{x∈K_N} ε(x) = 0` and `Σ_{x∈K_N} ε(x)² = N^d`, over the period cell
K_N = {Σ m_i b_i : 0 ≤ m_i < N} (`periodCell L b N`) (BFS26, Appendix A.4, p. 47).

*Needs:* Mathlib `IsZLattice`, `Module.Basis`, `Finset.sum`, `QuotientAddGroup.mk`.

API, proved here:

- *Basis independence.* ε is N-periodic exactly when ε(x + Ny) = ε(x) for all x, y ∈ L
  (`IsPeriodicCharge L N ε`), so the notion does not depend on the basis.
- *Representatives.* K_N is a set of representatives of L/NL, and any set of representatives gives
  the same two sums.
- *Multiples of the period.* An N-periodic distribution is kN-periodic for every k ≥ 1, and
  admissibility is preserved: the sums over `K_{kN}` are k^d times those over K_N.

**Checks.**

- On L = ℤ² with N = 2, the rock-salt pattern ε(x) = (−1)^(x₁+x₂) is admissible: its sum over K₂ is
  0 and its square sum is 4 = 2².
- For N = 1 no distribution is admissible: a constant with sum 0 is 0, whose square sum is 0 ≠ 1.
- On L = ℤ, ε(x) = (−1)^x is admissible with N = 2, and also with N = 4, where the sums are 0 and
  4 = 4¹.

### 7.2 Ionic crystal energy

Let ε be an admissible N-periodic charge distribution on L (7.1) and p : (0, ∞) → ℝ an interaction
of the squared distance, with `Σ_{x∈L, x≠y} |ε(x) ε(y) p(‖x − y‖²)| < ∞` for every y ∈ L. The energy
per site is `C_{p,L}(ε) = N^{−d} Σ_{y∈K_N} Σ_{x∈L, x≠y} ε(x) ε(y) p(‖x − y‖²)`. Born's problem asks
for its minimum over all periods N and all admissible ε, and it is not part of the definition. The
papers' case is d = 2 with p completely monotone (BFS26, Corollary 1.5, p. 2, and Appendix A.4,
equation (A.3), p. 48). The same expression, `ionicEnergy L b N p ε` for p extended to ℝ in any
way, makes sense for every N-periodic ε, and the *Period* and *Laplace mixtures* statements below
hold in that generality.

*Needs:* §7.1; SpecialFunctionsTheta §1.1; Tau Ceti `TauCeti.IsCompletelyMonotoneOnIoi`,
`TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`,
`TauCeti.RepresentsLaplaceOnIoi`, `TauCeti.IsCompletelyMonotone`,
`TauCeti.exists_representsLaplace_of_isCompletelyMonotone`; Mathlib `Summable`, `tsum`,
`MeasureTheory.integral`.

API, proved here:

- *Period* (`ionicEnergy_mul_period`). `C_{p,L}(ε)` does not depend on the period used: for N ≥ 1
  and k ≥ 1, viewing ε as kN-periodic gives the same value, the inner sum being N-periodic in y,
  and any set of representatives of L/NL can replace K_N. This needs no convergence of the inner
  sums, each read as 0 when it does not converge absolutely (Mathlib `tsum`): the translation
  x ↦ x + Nz maps {x ≠ y} onto {x ≠ y + Nz} and preserves every term.
- *Symmetries.* `C_{p,L}(ε(· + z)) = C_{p,L}(ε)` for z ∈ L, and `C_{p,L}(−ε) = C_{p,L}(ε)`.
- *Linearity.* C is linear in p on the absolutely summable interactions.
- *Diagonal.* When p is defined and finite at 0, the energy of BFS26 (A.3), which sums over all
  x ∈ L, is `C_{p,L}(ε) + p(0)`, the diagonal contributing `N^{−d} Σ_{y∈K_N} ε(y)² p(0) = p(0)`. So the
  two energies have the same minimisers.
- *Completely monotone interactions.* p is completely monotone on (0, ∞) when it is smooth there
  with (−1)ⁿ p⁽ⁿ⁾ ≥ 0 for every n (Tau Ceti `TauCeti.IsCompletelyMonotoneOnIoi`); the inverse
  powers r⁻ˢ, s > 0, are examples. Equivalently, r ↦ p(r + δ) is completely monotone on [0, ∞)
  (Tau Ceti `TauCeti.IsCompletelyMonotone`) for every δ > 0 (Tau Ceti
  `TauCeti.IsCompletelyMonotoneOnIoi.isCompletelyMonotone_comp_add_const`, and conversely
  `TauCeti.IsCompletelyMonotone.isCompletelyMonotoneOnIoi` with
  `TauCeti.isCompletelyMonotoneOnIoi_of_forall_comp_add_const`). Bernstein's theorem on the open
  half-line (Tau Ceti `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`) gives a
  positive measure ν on [0, ∞), possibly infinite, with t ↦ exp(−ts) ν-integrable and
  p(s) = ∫ exp(−ts) dν(t) for every s > 0 (Tau Ceti `TauCeti.RepresentsLaplaceOnIoi`).
- *Laplace mixtures* (`ionicEnergy_eq_integral`). If a positive measure ν on [0, ∞) represents p
  on (0, ∞) in this sense, then `C_p(ε) = ∫ C_{e^{−t·}}(ε) dν(t)` for every N-periodic ε, N ≥ 1,
  whose p-sums converge absolutely as above. By Tonelli, Σ_x ∫ |ε(x) ε(y)| exp(−t‖x−y‖²) dν(t) is
  Σ_x |ε(x) ε(y)| p(‖x − y‖²) < ∞, so the double sum and the integral converge absolutely together.
  For d ≥ 1 and ε ≠ 0 the hypothesis also forces ν({0}) = 0: otherwise p ≥ ν({0}) > 0 on (0, ∞),
  while Σ_x |ε(x)| diverges for a periodic ε ≠ 0. For t > 0, `C_{e^{−t·}}(ε)` is an absolutely
  convergent Gaussian sum over L.
- *Shifted representation.* Every squared distance in the energy is at least the least squared
  norm m > 0 of a nonzero vector of L. Applied to the shift by m, Bernstein's theorem gives the
  finite measure exp(−tm) dν(t), of mass p(m), that represents r ↦ p(r + m) on [0, ∞) (Tau Ceti
  `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`).

**Checks.**

- On L = ℤ with p(r) = exp(−tr), t > 0, and ε(x) = (−1)^x (N = 2),
  `C = Σ_{k≠0} (−1)^k e^{−tk²} = θ₄(0 | it/π) − 1` in the notation of SpecialFunctionsTheta §1.1,
  with q = exp(−t); the energy of BFS26 (A.3) is θ₄(0 | it/π).
- On L = ℤ² with p(r) = exp(−tr) and the rock-salt pattern of 7.1, C = θ₄(0 | it/π)² − 1, the double
  sum factorising.
- The first Check gives the same value with N = 4, the distribution being 4-periodic too.
- With p(r) = 1/r, represented by Lebesgue measure on [0, ∞), and ε(x) = (−1)^x on ℤ,
  `C_p = Σ_{k≠0} (−1)^k/k² = −π²/6`, and `∫_0^∞ (θ₄(0 | is/π) − 1) ds = Σ_{k≠0} (−1)^k/k²` is the same
  value, the absolute sums on both sides being π²/3. Mixing against exp(−t) dt instead represents
  p(r) = 1/(r + 1) and gives `Σ_{k≠0} (−1)^k/(k² + 1) = π/sinh π − 1` ≈ −0.728. For this finite
  measure, keeping the diagonal term k = 0 adds `∫_0^∞ e^{−t} dt = 1 = p(0)`, as the *Diagonal*
  bullet says, and gives π/sinh π ≈ 0.272; for the Lebesgue measure representing 1/r, keeping
  k = 0 adds `∫_0^∞ 1 ds` instead and the integral diverges, 1/r having no finite value at 0.

### Examples

The alternating distribution on ℤ, the rock-salt distribution on ℤ², and Gaussian interactions
exp(−tr).

### Dependencies

7.1 uses Mathlib's lattices, bases and quotients. 7.2 uses 7.1, Jacobi's θ₄ from
SpecialFunctionsTheta §1.1, Tau Ceti's completely monotone functions with Bernstein's theorem, on
the closed and on the open half-line, and Tau Ceti's Laplace representations on the open
half-line.

## Downstream consumers

Research roadmaps stating the theorems of the following works would use this dictionary; none of
them supplies anything to it.

| Work | Locators | Sections used here |
|---|---|---|
| CGY26 | §1.1, p. 3 | 1.1, 1.3 |
| JM20 | §1, p. 1; Theorem 13.4, p. 27; Conjecture 13.6, p. 28 | 1.1–1.3 |
| GL26 | abstract, p. 1; §1, p. 2 | 1.4 |
| Hag26 | §2, p. 3 | 1.5 |
| KM26 | Definition 1.3, p. 2 | 1.6–1.8 |
| McM26 | the hypocycloid with n cusps | 1.9 |
| GT24 | §1.1, pp. 1–2; Conjecture 1.2, p. 2; Theorem 1.4 and Corollaries 1.6 and 1.7, p. 3 | 2.1–2.3 |
| Gar25 | §1, p. 3; §2, pp. 5–10 | 2.1, 3.1–3.5 |
| AKKV25 | Theorems 2.6 and 2.9 and Definition 2.8, pp. 6–8; Corollary 6.10, p. 27 | 2.2, 4.1–4.5 |
| HKRS24 | §§1.1–1.2, p. 3; Proposition 2.1, p. 4; §3, p. 6 | 5.1–5.7 |
| GJKV25 | §2.1, p. 4 | 6.1–6.5 |
| BFS26 | Corollary 1.5, p. 2; Appendix A.4, pp. 47–48 | 7.1, 7.2 |

A roadmap on Fourier quasicrystals would take Delone sets from Mathlib (`Delone.DeloneSet`) and
define Fourier quasicrystals from 4.2 and 4.3. A roadmap on the local–global problem for Apollonian
packings would cite Layer 5, and one on Laman's theorem and global rigidity would cite Layer 6.

## Scope and ownership

This roadmap owns the following:

- isosceles, obtuse, subequilateral and superequilateral triangles; regular polygons; rectangles;
  convex polygons with their sides and boundary polygon; incircles, tangential, cyclic and bicentric
  polygons; hypocycloids; the eccentricity of an ellipse;
- translational tilings of abelian groups and of locally compact abelian groups; periodic,
  one-periodic and weakly periodic sets, periodic point sets and periodic tilings; aperiodic tiles;
- the vertex barycentre, central symmetry and facet vectors of convex polytopes; parallelohedra,
  affinely Voronoi parallelohedra, the lattice of a parallelohedron and free directions;
- the asymptotic, upper, lower and uniform densities, the autocorrelation and diffraction measures,
  hyperuniform and stealthy hyperuniform point sets;
- oriented generalised circles and bends, Descartes quadruples and configurations, Apollonian
  packings and gaskets, the Apollonian group, integral and primitive packings, root quadruples and
  missing curvatures;
- the edge function, the rigidity matrix, the row matroid of a real matrix, the generic rigidity
  matroid and generically rigid graphs;
- periodic charge distributions and the energy per site of ionic crystals.

It states no theorem of the papers. It leaves out Fuss's and Poncelet's relations and Pitot's
converse, the periodic tiling conjecture, Fuglede's and Voronoi's conjectures, the
Minkowski–Venkov–McMullen theorem, Meyer's theorems, the local–global and counting theorems for
packings, Laman's theorem and global rigidity, the solution of Born's problem and lattice-energy
minimisation. Laman's count, the combinatorial condition of Laman's theorem, is the case k = 2 of
SwitchingGamesForestCountsAndBracedGrids §1.1.

1.6, convex polygons with their sides and boundary polygon, belongs in Layer 2 of
CombinatorialConvexPolytopes (whose Conventions and §2.4 treat convex polygons) and is stated here
in a section of its own. The
linear matroid of a family of vectors is stated by GradedPosetsAndGeometricLattices (§2.4); 6.3
specialises it to the rows of a real matrix and constructs no matroid of its own.

Convex polytopes, faces and facets as such are Tau Ceti's convex polyhedra.
CombinatorialConvexPolytopes states the same notions (Conventions) and defines no central symmetry,
so 3.1 states it. Polygonal billiards stay in MathematicalBilliards, random point processes in
SpatialPointProcessFoundations, lattices and Voronoi cells in LatticePackingsAndPerfectForms, and
planar frameworks in SwitchingGamesForestCountsAndBracedGrids. Coulomb gases stay in
CoulombAndRieszGases and theta series in ThetaSeries. The action of PSL₂(ℂ) on hyperbolic 3-space is
KleinianGroups §0.1. No section here needs it, the circles of Layer 5 using Mathlib's action of
GL₂(ℂ) on ℂ̂, and the limit sets of 5.4 are recorded with their sources only. Almost periodic
functions (AlmostPeriodicityAndBohrSets, Layer 8) and Hausdorff distance are used by no definition
here.

Mathlib already has three neighbouring notions, which this roadmap uses and does not restate:
Delone sets (`Delone.DeloneSet`), a subclass of the point sets of Layer 4; prototiles and placed
tiles for a group acting on a set (`DiscreteTiling.Prototile`, `DiscreteTiling.PlacedTile`), of
which 2.1(a) is the case of one prototile under translations, Mathlib naming no tilings; and closed
axis-parallel rectangles in ℂ (`Complex.Rectangle`), the case e ∈ {±1, ±i} of the closed rectangles
of 1.5. The constructibility of regular polygons by ruler and compass is
RulerAndCompassConstructions §2.2; 1.4 defines the regular polygon itself.

## Exact supplier contracts

### From Mathlib

- Euclidean geometry: `Affine.Triangle`, `Affine.Simplex.Equilateral`,
  `Affine.Simplex.AcuteAngled`, `Affine.Simplex.Equilateral.acuteAngled`, `Affine.Simplex.insphere`,
  `Affine.Simplex.inradius`, `Affine.Simplex.circumsphere`, `EuclideanGeometry.angle`,
  `EuclideanGeometry.law_cos`, `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
  `EuclideanGeometry.angle_eq_angle_of_dist_eq`, `AffineSubspace.perpBisector`,
  `EuclideanGeometry.reflection`, `EuclideanGeometry.Sphere`, `EuclideanGeometry.Sphere.IsTangent`,
  `EuclideanGeometry.Concyclic`, `Orthonormal`, `AffineIsometryEquiv`, `AffineEquiv`,
  `AffineEquiv.pointReflection`, `EuclideanSpace`.
- Polygons and convexity: `Polygon`, `Polygon.boundary`, `Complex.Rectangle` (closed and
  axis-parallel, degenerate when two corners share a coordinate), `convexHull`, `convexHull_add`,
  `Set.extremePoints`, `IsExposed`, `affineSpan`, `interior`, `frontier`.
- Complex numbers and the Riemann sphere: `Complex.exp`, `IsPrimitiveRoot`, `deriv`, `Set.InjOn`,
  `Metric.sphere`, `OnePoint` with its topology (the frontiers of 5.1 are taken there),
  `OnePoint.instGLAction`, `Real.sqrt`.
- Point sets and tiles: `Delone.DeloneSet` (a set with packing and covering radii, bundled as
  data), `DiscreteTiling.Prototile` and `DiscreteTiling.PlacedTile` (copies of prototiles under a
  group action; no tilings).
- Groups, lattices and measure: `AddCommGroup`, `AddSubgroup.FiniteIndex`, `AddSubgroup.closure`,
  `QuotientAddGroup.mk`, `IsZLattice`, `ZLattice.covolume`,
  `ZLattice.covolume.tendsto_card_div_pow''`, `Module.Basis`, `Matrix.PosDef`,
  `MeasureTheory.Measure.IsAddHaarMeasure`, `MeasureTheory.ae`, `MeasureTheory.volume`,
  `MeasureTheory.Measure.dirac`, `MeasureTheory.Measure.support`,
  `MeasureTheory.Measure.HasTemperateGrowth`, `Set.indicator`, `Metric.ball`, `Metric.closedBall`,
  `Filter.limsup`, `Filter.liminf`, `HasCompactSupport`, `closure`.
- Analysis: `SchwartzMap`, `TemperedDistribution`,
  `MeasureTheory.Measure.toTemperedDistribution`, `Summable`, `tsum` (the energies of 7.2 are
  `tsum`s, which read a sum that does not converge absolutely as 0), `MeasureTheory.integral`.
- Algebra and combinatorics: `Matrix.GeneralLinearGroup`, `Subgroup.closure`, `Matrix.mulVec`,
  `Matrix.map`, `Finset.gcd`, `ZMod`, `Relation.ReflTransGen`, `Set.ncard`, `SimpleGraph`,
  `SimpleGraph.edgeSet`, `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsAcyclic`, `Sym2`,
  `Sym2.Mem.other`, `Matrix`, `Matrix.rank`, `fderiv`, `Matrix.finrank_span_range_row`, `Matroid`,
  `Matroid.eRk`, `Matroid.restrict`, `LinearIndependent`, `LinearIndepOn`, `AlgebraicIndependent`,
  `MvPolynomial`, `Finset.sum`, `DiscreteTopology`.

### From Tau Ceti

- Polygons and polyhedra: `Polygon.IsSimple`, `TauCeti.SimplePolygon`, `TauCeti.IsConvexPolyhedron`,
  `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`,
  `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed`,
  `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`.
- Plane topology: `TauCeti.IsJordanCurve`, `TauCeti.filledHull`.
- Lattices and Fourier analysis: `ZLattice.dual`, `SchwartzMap.tsum_eq_tsum_dual_fourier`.
- Measures: `TauCeti.LocallyFiniteMeasure`,
  `TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`, `TauCeti.PointMeasure`,
  `TauCeti.PointMeasure.count`.
- Completely monotone functions: `TauCeti.IsCompletelyMonotone`,
  `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`, the completely monotone functions and
  Bernstein's theorem of OneParameterSemigroups (Part B). On the open half-line:
  `TauCeti.IsCompletelyMonotoneOnIoi`, smoothness on (0, ∞) with alternating derivatives there;
  `TauCeti.IsCompletelyMonotoneOnIoi.isCompletelyMonotone_comp_add_const`,
  `TauCeti.IsCompletelyMonotone.isCompletelyMonotoneOnIoi` and
  `TauCeti.isCompletelyMonotoneOnIoi_of_forall_comp_add_const`, which identify it with complete
  monotonicity of every positive shift on [0, ∞); and
  `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`, a positive, possibly
  infinite, measure `TauCeti.RepresentsLaplaceOnIoi` representing such a function on (0, ∞) (7.2).

### From TauCetiRoadmap.LatticePackingsAndPerfectForms

- §3.1: `voronoiCell A` for a positive definite form A, a compact convex polytope with 0 in its
  interior whose ℤⁿ-translates cover the space with overlaps in their frontiers (3.2, 3.3).

### From TauCetiRoadmap.SpatialPointProcessFoundations

- §1.1: locally finite measures, point measures and their counts (4.1).
- §1.2: the vague topology on locally finite measures (4.2).

### From TauCetiRoadmap.ThetaSeries

- §1.1: Poisson summation over a lattice, `SchwartzMap.tsum_eq_tsum_dual_fourier` (4.3).

### From TauCetiRoadmap.SpecialFunctionsTheta

- §1.1: Jacobi's θ₄(z | τ), with θ₄(0 | τ) = Σ_n (−1)^n q^(n²) and q = exp(iπτ) (7.2).

### From TauCetiRoadmap.TuttePolynomialAndArrangements

- §4.1: the cycle matroid `IsGraphicMatroid` and its rank #V − c(A) (6.4, 6.5).

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

- §2.4: the linear matroid `IsLinearMatroid` of a family of vectors on a finite type over a
  division ring, its existence and uniqueness, and its rank formula, the dimension of the span of
  the vectors of a set (6.3).

### From TauCetiRoadmap.EllipticIntegrals

- §8.1: the ellipse γ(t) = a cos t + i b sin t and its modulus √(1 − b²/a²) (1.10).

### From TauCetiRoadmap.ConformalMapping

- §5.3: the Jordan curve theorem, with the bounded component the filled hull minus the curve (1.9).

### From TauCetiRoadmap.MathematicalBilliards

- §7.1: polygonal tables over simple polygons (1.6).

## References

The theorem, section, equation and page numbers cited from a work listed with an arXiv identifier
refer to that arXiv version, whose pagination and numbering may differ from the journal version.

- [CGY26] H. Chen, C. Gui, R. Yao, *Uniqueness of critical points of the second Neumann
  eigenfunctions on triangles*, Invent. Math. 244 (2026); arXiv:2311.12659v2.
- [JM20] C. Judge, S. Mondal, *Euclidean triangles have no hot spots*, Ann. of Math. 191 (2020);
  arXiv:1802.01800v4.
- [GL26] J. E. Greene, A. Lobb, *Polynomial inscriptions*, Duke Math. J. 175 (2026);
  arXiv:2412.09546v1.
- [Hag26] P. Hagelstein, B. Radillo-Murguia, A. Stokolos, *Probabilistic construction of Kakeya-type
  sets in ℝ² associated to separated sets of directions*, Duke Math. J. 175 (2026);
  arXiv:2405.17674v2.
- [KM26] D. Kalaj, P. Melentijević, *Gaussian curvature conjecture for minimal graphs*, Duke Math.
  J. 175 (2026); arXiv:2111.14687v4.
- [McM26] C. T. McMullen, *The question mark function, welding, and complex dynamics*, Invent. Math.
  244 (2026); doi:10.1007/s00222-026-01405-9.
- [DLMF] NIST Digital Library of Mathematical Functions, §19.30, Lengths of plane curves.
- [GT24] R. Greenfeld, T. Tao, *A counterexample to the periodic tiling conjecture*, Ann. of Math.
  200 (2024); arXiv:2211.15847v3.
- [Gar25] A. Garber, *Voronoi conjecture for five-dimensional parallelohedra*, Invent. Math. 240
  (2025); arXiv:1906.05193v6.
- [AKKV25] L. Alon, M. Kummer, P. Kurasov, C. Vinzant, *Higher dimensional Fourier quasicrystals
  from Lee–Yang varieties*, Invent. Math. 239 (2025); arXiv:2407.11184v1.
- [BH24] M. Björklund, T. Hartnick, *Hyperuniformity and non-hyperuniformity of quasicrystals*,
  Math. Ann. 389 (2024); arXiv:2210.02151v1.
- [TS03] S. Torquato, F. H. Stillinger, *Local density fluctuations, hyperuniformity, and order
  metrics*, Phys. Rev. E 68 (2003); arXiv:cond-mat/0311532v1.
- [HKRS24] S. Haag, C. Kertzer, J. Rickards, K. E. Stange, *The local-global conjecture for
  Apollonian circle packings is false*, Ann. of Math. 200 (2024); arXiv:2307.02749v3.
- [GLMWY03] R. L. Graham, J. C. Lagarias, C. L. Mallows, A. R. Wilks, C. H. Yan, *Apollonian
  circle packings: number theory*, J. Number Theory 100 (2003); arXiv:math/0009113v2.
- [GLMWY05] R. L. Graham, J. C. Lagarias, C. L. Mallows, A. R. Wilks, C. H. Yan, *Apollonian
  circle packings: geometry and group theory I. The Apollonian group*, Discrete Comput. Geom. 34
  (2005); arXiv:math/0010298v5.
- [LMW02] J. C. Lagarias, C. L. Mallows, A. R. Wilks, *Beyond the Descartes circle theorem*, Amer.
  Math. Monthly 109 (2002); arXiv:math/0101066v1.
- [GJKV25] D. Garamvölgyi, T. Jordán, Cs. Király, S. Villányi, *Highly connected orientations from
  edge-disjoint rigid subgraphs*, Forum Math. Pi 13 (2025); arXiv:2401.12670v3.
- [BFS26] L. Bétermin, M. Faulhuber, S. Steinerberger, *A variational principle for Gaussian
  lattice sums*, Forum Math. Pi 14 (2026); arXiv:2110.06008v2.
