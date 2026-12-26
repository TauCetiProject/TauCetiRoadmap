# Roadmap: distinct distances in the plane

**Summary.** This roadmap proves the theorem of Guth and Katz on the number of distinct
distances determined by a finite set of points in the Euclidean plane. Its objects are the set
of distances of a finite subset of a metric space, the quadruples of points with two equal
distances, the orientation-preserving rigid motions of the plane with the lines in `ℝ³` that
Elekes and Sharir attach to pairs of points, and the points of `ℝ³` lying on many lines of a
finite family. Its headline theorems are these.

- The reduction of Elekes and Sharir: for a set `P` of `N` points of the plane, the number of
  quadruples `(p, q, r, s)` of points of `P` with `|p − q| = |r − s| ≠ 0` is at most `N³` plus
  `∑_{k=2}^{N} (2k − 2) · #P_k`, where `P_k` is the set of points of `ℝ³` on at least `k` of the
  `N²` lines attached to the pairs of points of `P`. At most `N` of these lines lie in a plane
  and at most `6N` in the zero set of an irreducible polynomial of degree `2`.
- Degree reduction: if each of `L` lines in `K³`, `K` an infinite field, contains at least `A`
  points lying on other lines of the family, then a nonzero polynomial of degree at most
  `C L / A` vanishes on all of them.
- Three incidence theorems for a family of `L` lines in `ℝ³`. If at most `B ≥ √L` lines lie in
  any plane or in the zero set of any irreducible polynomial of degree `2`, at most `C B L`
  points lie on two lines. If at most `B ≥ √L` lines lie in any plane, at most `C B L` points
  lie on three lines. If at most `B` lines lie in any plane, then for every `k ≥ 3` at most
  `C (L^(3/2) k⁻² + L B k⁻³ + L k⁻¹)` points lie on `k` lines.
- The theorem of Guth and Katz: there is `c > 0` such that every set of `N ≥ 2` points of the
  Euclidean plane determines at least `c N / log N` distinct distances.

The roadmap takes the partitioning theorem and the incidence bound for lines in the plane from
PolynomialPartitioningAndIncidences, and from LinesOnSurfacesInThreeSpace the Bézout bound for
lines and the two structure theorems for the lines in the zero set of a polynomial in three
variables. The count of sums of two squares in AnalyticNumberTheoryPartI gives the upper bound
for the square grid, and PolynomialMethodInCombinatorics, through Tau Ceti, the vanishing of a
polynomial along a line.

Layer 1 defines the set of distances and the distance quadruples and proves the elementary
bounds. Layer 2 carries out the reduction of Elekes and Sharir. Layer 3 treats lines in `ℝ³`:
incidences by projection, degree reduction and the three incidence theorems. Layer 4 bounds the
number of quadruples and proves the theorem.

## Conventions

- For a finite subset `P` of a metric space, distances are values of `dist`. The plane is
  `E = EuclideanSpace ℝ (Fin 2)`; Layer 2 computes in `ℂ` with `dist z w = ‖z − w‖`, and the
  linear isometry `Complex.orthonormalBasisOneI.repr` between `ℂ` and `E` transports every
  statement.
- `ℝ³` is `Fin 3 → ℝ`, and more generally `K³` is `Fin 3 → K`, with polynomials, zero sets
  `Z(f)` and lines as in LinesOnSurfacesInThreeSpace: a line is an `AffineSubspace` whose
  direction has dimension `1`, a plane one whose direction has dimension `2`. A point
  `(c, t) ∈ ℂ × ℝ` is identified with `(Re c, Im c, t) ∈ ℝ³`.
- For a finite set `𝔏` of lines and `k ≥ 2`, `richPoints 𝔏 k`, written `P_k(𝔏)`, is the set of
  points lying on at least `k` lines of `𝔏`; it is finite.
- `incidences` is the count of PolynomialPartitioningAndIncidences, applied to a finite set of
  points and the carriers of a finite set of lines.
- `log` is `Real.log`. Constants called `C`, `c`, `K₀` are positive reals; they are absolute
  unless a dependence is stated, and "there is `C` such that for all …" quantifies `C` first.

## Layer 1: distances and distance quadruples

### 1.1 The set of distances

For a finite subset `P` of a metric space define

- `distinctDistances P`, the finite set `{dist p q | p, q ∈ P, p ≠ q}`, the image of
  `P.offDiag` under `dist`.

Prove:

- it is empty if and only if `#P ≤ 1`;
  `pos_of_mem_distinctDistances`; `distinctDistances P ⊆ distinctDistances P'` for `P ⊆ P'`;
  `card_distinctDistances_le`: `#(distinctDistances P) ≤ (#P choose 2)`.
- an isometry preserves `distinctDistances`.
- `card_sub_two_le_two_mul_sq`: for a finite `P ⊆ E` with `N = #P ≥ 2`,
  `N − 2 ≤ 2 · #(distinctDistances P)²` (Erdős).

Route for the last: fix distinct `p, q ∈ P`. Every other point `x` of `P` lies on a circle
around `p` and on a circle around `q` with radii in `distinctDistances P`, and two circles with
distinct centres meet in at most two points.

*Needs:* Mathlib `Finset.offDiag`, `Finset.image`, `dist`, `Isometry`, `EuclideanSpace`,
`Metric.sphere`.

**Checks.**
- `N` equally spaced points on a line determine `N − 1` distances; the vertices of a regular
  `N`-gon determine `⌊N/2⌋`; the vertices of an equilateral triangle determine `1`.
- The four vertices of a unit square determine `2` distances, `1` and `√2`, and
  `4 − 2 ≤ 2 · 2²`.
- The image is taken over pairs of distinct points: with `p = q` allowed, `0` would be a
  distance of every nonempty set.

### 1.2 Distance quadruples

For a finite subset `P` of a metric space define

- `distanceQuadruples P`, the set of `(p, q, r, s) ∈ P⁴` with `p ≠ q` and
  `dist p q = dist r s`; written `Q(P)`.

Prove `sq_le_card_distinctDistances_mul_card_distanceQuadruples`: with `N = #P`,
`(N² − N)² ≤ #(distinctDistances P) · #Q(P)` (Guth–Katz, Lemma 2.1).

Route. The `N² − N` ordered pairs of distinct points are divided according to their distance
into classes of sizes `n_δ`, `δ ∈ distinctDistances P`, and `#Q(P) = ∑_δ n_δ²`; apply the
Cauchy–Schwarz inequality.

*Needs:* §1.1; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`, `Finset.card_eq_sum_card_fiberwise`.

**Checks.**
- Equilateral triangle: `6` ordered pairs, one distance, `#Q = 36`, and `36 ≤ 1 · 36`.
- Unit square: `8` ordered pairs at distance `1` and `4` at distance `√2`, `#Q = 64 + 16 = 80`,
  and `12² = 144 ≤ 2 · 80`.
- In a quadruple `r ≠ s` follows from `p ≠ q`; the condition `dist p q = dist r s ≠ 0` is the
  one of the source.

### 1.3 The square grid

Prove `card_distinctDistances_grid_le`: there is `C` such that for every `n ≥ 2` the grid
`{0, …, n − 1}² ⊆ E`, of `N = n²` points, has at most `C N / √(log N)` distinct distances
(Erdős; Guth–Katz, the introduction).

Route. The squares of the distances are integers in `[1, 2n²]` that are sums of two squares. By
the Landau–Ramanujan asymptotic their number up to `X` is at most `C' X / √(log X)` for all
`X ≥ 2`: the asymptotic gives this for large `X`, and the count is at most `X` on the remaining
bounded range.

*Needs:* §1.1; AnalyticNumberTheoryPartI §3.13; Mathlib `Real.log`, `Real.sqrt`.

**Checks.**
- `n = 2`: the unit square, with squared distances `1, 2`, both sums of two squares.
- `n = 3`: squared distances `1, 2, 4, 5, 8`; the integers `3, 6, 7` up to `8` are not sums of
  two squares and do not occur.
- The bound shows that the theorem of Layer 4 is sharp up to the factor `√(log N)`.

### Examples

The vertices of a regular `N`-gon and `N` equally spaced points on a line both have about `N`
distances up to a constant; the grid has fewer, by §1.3.

### Dependencies

§1.3 uses AnalyticNumberTheoryPartI §3.13. §§1.1–1.2 use Mathlib only.

## Layer 2: the reduction of Elekes and Sharir

In this layer `P` is a finite subset of `ℂ` with `N` points.

### 2.1 Rigid motions and quadruples

A rigid motion is a map `g_{a,b} : z ↦ a z + b` of `ℂ` with `‖a‖ = 1`; it is a translation if
`a = 1` and a rotation otherwise. Define, for a rigid motion `g`,

- `motionCount P g = #{p ∈ P | g p ∈ P}`;
- `richMotions P k`, the set of rigid motions with `motionCount P g ≥ k`.

Prove:

- `exists_unique_motion`: for `(p, q, r, s)` with `p ≠ q` and `‖p − q‖ = ‖r − s‖` there is
  exactly one rigid motion `g` with `g p = r` and `g q = s`, namely `a = (s − r)/(q − p)`,
  `b = r − a p` (Guth–Katz, Proposition 2.3). This defines `motionOf : Q(P) → rigid motions`.
- `card_fiber_motionOf`: for a rigid motion `g` with `m = motionCount P g`, exactly `m (m − 1)`
  quadruples of `Q(P)` are mapped to `g` (Guth–Katz, Lemma 2.4).
- `finite_richMotions`: `richMotions P k` is finite for `k ≥ 2`, and empty for `k > N`.
- `card_distanceQuadruples_eq_sum`:
  `#Q(P) = ∑_{k=2}^{N} (2k − 2) · #(richMotions P k)` (the identity behind Guth–Katz,
  Proposition 2.5; Guth, lecture of 5 October 2012, Lemmas 4 and 5).
- `card_translation_quadruples_le`: at most `N³` quadruples of `Q(P)` are mapped to a
  translation (Guth–Katz, Lemma 2.12).

Routes. A quadruple is mapped to `g` exactly when `p ≠ q` both lie in `{p ∈ P | g p ∈ P}`,
`r = g p` and `s = g q`. A motion of count at least `2` is determined by one of finitely many
quadruples. For the sum write `m (m − 1) = ∑_{k=2}^{m} (2k − 2)` and exchange the summations. A
quadruple mapped to a translation satisfies `s = r + q − p` and is determined by `(p, q, r)`.

*Needs:* §1.2; Mathlib `norm_mul`, `Finset.sum_comm'`, `Finset.sum_range_id_mul_two`.

**Checks.**
- `P = {0, 1}`: `Q(P)` has `4` elements, `(0,1,0,1), (0,1,1,0), (1,0,1,0), (1,0,0,1)`. The motions
  are the identity, with count `2`, and `z ↦ 1 − z`, with count `2`; `2 · 1 + 2 · 1 = 4`, and
  the sum is `(2 · 2 − 2) · 2 = 4`.
- The identity has count `N` and contributes the `N (N − 1)` quadruples `(p, q, p, q)`.
- Orientation-reversing isometries are not used: for `p ≠ q` the pair `(r, s)` at the same
  distance is the image of `(p, q)` under exactly one orientation-preserving motion.

### 2.2 Coordinates on the rotations

For a rotation `g = g_{a,b}`, `a ≠ 1`, define

- `rotationCoord g = (c, t) ∈ ℂ × ℝ` with `c = b/(1 − a)`, the fixed point, and
  `t = i (a + 1)/(a − 1)`, a real number, equal to `cot (θ/2)` when `a = e^{iθ}`;
- for `p, q ∈ ℂ`, the line `esLine p q = {((p + q)/2 + t · i (q − p)/2, t) | t ∈ ℝ}` of `ℝ³`,
  through `((p + q)/2, 0)` with direction `(i (q − p)/2, 1)`;
- `esLines P`, the set of the lines `esLine p q` with `p, q ∈ P`.

Prove:

- `rotationCoord_bijective`: `rotationCoord` is a bijection from the rotations onto `ℂ × ℝ`,
  with inverse `(c, t) ↦ g_{a,b}`, `a = (t + i)/(t − i)`, `b = c (1 − a)`.
- `rotationCoord_mem_esLine_iff`: for a rotation `g`, `rotationCoord g ∈ esLine p q` if and only
  if `g p = q` (Guth–Katz, Proposition 2.7; Guth, lecture of 5 October 2012, Propositions 1 and
  2, whose parametrization is the one used here).
- `(p, q) ↦ esLine p q` is injective; `card_esLines`:
  `#(esLines P) = N²`.
- `motionCount_eq_card_lines`: for a rotation `g`, `motionCount P g` is the number of lines of
  `esLines P` through `rotationCoord g`; hence `rotationCoord` maps the rotations in
  `richMotions P k` bijectively onto `richPoints (esLines P) k` (Guth–Katz, Lemma 2.6).
- `card_distanceQuadruples_le`:
  `#Q(P) ≤ N³ + ∑_{k=2}^{N} (2k − 2) · #(richPoints (esLines P) k)`.

Routes. `g p = q` reads `c (1 − a) = q − a p`; with `a = (t + i)/(t − i)`,
`1 − a = −2i/(t − i)` and `q − a p = (q (t − i) − p (t + i))/(t − i)`, so
`c = (p + q)/2 + t · i (q − p)/2`. The line determines `(p + q)/2` and `q − p`. Through a point
there is at most one line `esLine p q` for each `p`, since a motion maps `p` to one point. The
last statement is §2.1 with the translations bounded by `N³`.

*Needs:* §2.1; Mathlib `Complex.I`, `Complex.ofReal`, `AffineSubspace`.

**Checks.**
- `p = 0`, `c = 1`, `t = 0`: `a = −1`, the half turn about `1`, which maps `0` to `2`; and
  `esLine 0 2 = {(1 + t i, t)}` contains `(1, 0)`.
- `p = 0`, `c = 1`, `t = 1`: `a = i`, the quarter turn about `1`, which maps `0` to `1 − i`;
  and `esLine 0 (1 − i)` at `t = 1` is `(1 − i)/2 + i (1 − i)/2 = 1`.
- `esLine p p` is the vertical line `{(p, t)}`: the rotations about `p`.
- Guth–Katz print the direction `((q_y − p_y)/2, (p_x − q_x)/2, 1)`, the negative of the one
  here in the first two coordinates, which corresponds to the opposite orientation of the angle;
  the second Check distinguishes the two: with that direction the point of the line at `t = 1`
  is `−i`, and the rotation about `−i` taking `0` to `1 − i` has `a = −i` and `t = −1`.

### 2.3 Planes and quadrics

Prove:

- for `q ≠ q'` the lines `esLine p q` and `esLine p q'` are disjoint and not
  parallel (Guth–Katz, the proof of Proposition 2.8; Guth, lecture of 5 October 2012, Lemma 8).
- `card_esLines_in_plane_le`: at most `N` lines of `esLines P` lie in any plane (Guth–Katz,
  Proposition 2.8).
- `esField_tangent`: for `p = p₁ + i p₂` let `V_p` be the vector of polynomials
  `((x − p₁) t − (y − p₂), (x − p₁) + (y − p₂) t, t² + 1)` in the coordinates `(x, y, t)`. For
  every point `X = (c, t)` of `ℝ³` there is exactly one `q` with `X ∈ esLine p q`, and `V_p(X)`
  is `(t² + 1)` times the direction `(i (q − p)/2, 1)` of that line.
- `card_esLines_in_quadric_le`: for every irreducible `f ∈ ℝ[x, y, t]` of degree `2`, at most
  `6N` lines of `esLines P` lie in `Z(f)` (Guth–Katz, Proposition 2.8 and Lemma 2.9, for a
  regulus).

Routes. Disjointness: a rotation maps `p` to one point. The directions `(i (q − p)/2, 1)` differ
for different `q`. So no plane contains two lines `esLine p q` with the same `p`. For the field:
`q = c + a (p − c)` gives `i (q − p)/2 = (c − p)(t + i)/(t² + 1)`.

Quadric. Call `p` bad if at least five lines `esLine p q`, `q ∈ P`, lie in `Z(f)`. For a bad `p`
put `g = V_p · ∇f − 2 t f`. The part of degree `3` of `V_p · ∇f` is `t (x, y, t) · ∇f₂ = 2 t f₂`
for the part `f₂` of degree `2` of `f`, by Euler's identity, so `deg g ≤ 2`. On a line
`esLine p q ⊆ Z(f)` the field `V_p` is parallel to the line, so `V_p · ∇f = 0` there, and `g`
vanishes on five lines of `Z(f)`; by the Bézout bound for lines `f ∣ g`, so `g = λ f` with `λ`
constant and `V_p · ∇f = (2t + λ) f`. Let `X ∈ Z(f)` and let `h(s) = f(X + s v)` be the
restriction of `f` to the line of the family through `X`, with `v` its direction normalized to
have third coordinate `1`. Then `((t₀ + s)² + 1) h'(s) = (2 (t₀ + s) + λ) h(s)` and `h(0) = 0`; if
`h ≠ 0` vanishes to order `m ≥ 1` at `0`, the left side vanishes to order `m − 1` and the right
side to order at least `m`. So `h = 0`: the line of the family of `p` through every point of
`Z(f)` lies in `Z(f)`. If there were three bad points, every point of `Z(f)` would lie on three
distinct lines of `Z(f)` and would be critical or flat. A regular flat point `X` of a quadric
has `f(X + v) = 0` for all `v` in its tangent plane, which then lies in `Z(f)` and gives a
factor of degree `1`. So every point of `Z(f)` is critical; the three components of `∇f` have
degree at most `1` and vanish on two disjoint non-parallel lines, hence everywhere, and `f` is
constant, which is absurd. With at most two bad points, `Z(f)` contains at most
`2N + 4 (N − 2) ≤ 6N` lines of `esLines P`.

The source's proof of its Lemma 2.9 uses `V · ∇f` itself, asserted to have degree `2`; it has
degree `3`, with leading part `2 t f₂`, and the subtraction of `2 t f` supplies the missing step.

*Needs:* §2.2; LinesOnSurfacesInThreeSpace §1.1, §1.2, §1.3, §2.1; Mathlib `MvPolynomial.pderiv`,
`MvPolynomial.IsHomogeneous`, `Polynomial.rootMultiplicity`.

**Checks.**
- `p = 0`: `V₀ = (x t − y, x + y t, t² + 1)`. At `X = (1, 0, 0)` it is `(0, 1, 1)`, the direction
  `(i, 1)` of `esLine 0 2` found in §2.2.
- `p = 0` and `f = x² + y² − t² − 1`, irreducible of degree `2`: `∇f = (2x, 2y, −2t)`,
  `V₀ · ∇f = 2 t (x² + y²) − 2 t (t² + 1) = 2 t f`, so `g = 0`: all lines of the family of `0`
  through points of this hyperboloid lie in it. They are the lines `esLine 0 q` with `|q| = 2`,
  which parametrize the rotations taking `0` to the circle of radius `2`.
- For `P` on a circle of radius `2` around `0` together with `0`, the hyperboloid above contains
  the `N − 1` lines `esLine 0 q`: a bound of the order of `N` cannot be improved.

### Examples

For `P = {0, 1, i, 1 + i}` the family `esLines P` has `16` lines. The quarter turn about
`(1 + i)/2` preserves `P`; its coordinate `((1 + i)/2, 1)` lies on the four lines
`esLine 0 1`, `esLine 1 (1 + i)`, `esLine (1 + i) i` and `esLine i 0`.

### Dependencies

Layer 1; LinesOnSurfacesInThreeSpace §1.1, §1.2, §1.3 and §2.1 for §2.3.

## Layer 3: lines in three-space

### 3.1 Incidences and rich points by projection

Prove, for finite sets `S` of points and `𝔏` of lines in `ℝ³`, with `L = #𝔏`:

- `incidences_lines_le`: there is `C` with
  `incidences S 𝔏 ≤ C (#S^(2/3) L^(2/3) + #S + L)` (by the generic projection described after
  Guth–Katz, Theorem 4.6).
- `card_richPoints_le`: there is `C` with `#P_k(𝔏) ≤ C (L²/k³ + L/k)` for all `k ≥ 2`
  (Guth–Katz, Theorem 4.6, in `ℝⁿ`).
- `card_richPoints_succ`: for a line `ℓ ∈ 𝔏` and `k ≥ 2`,
  `#P_k(𝔏) ≤ #P_k(𝔏 ∖ {ℓ}) + #(ℓ ∩ P_k(𝔏))`; also `P_{k+1}(𝔏) ⊆ P_k(𝔏)` and
  `P_k(𝔏') ⊆ P_k(𝔏)` for `𝔏' ⊆ 𝔏`.

Route. Choose a linear map `π : ℝ³ → E` whose kernel is spanned by a vector `w` that is not a
direction of a line of `𝔏`, not a multiple of a difference of two points of `S`, and not in the
direction plane of any plane containing two lines of `𝔏`; finitely many proper subspaces do not
cover `ℝ³`. Then `π` is injective on `S` and maps the lines of `𝔏` to distinct lines of `E`;
every incidence of `S` and `𝔏` gives an incidence of `π(S)` and `π(𝔏)`, so incidences do not
decrease, and a point on `k` lines of `𝔏` maps to a point on `k` lines of `π(𝔏)` (for rich
points take `S = P_k(𝔏)`, which is finite). Apply the incidence theorem and the bound for rich points of
PolynomialPartitioningAndIncidences to lines, a family with `HasDegreesOfFreedom Γ 2 1`.

*Needs:* PolynomialPartitioningAndIncidences §3.1, §3.2, §3.3; Mathlib `LinearMap.ker`,
`Subspace.biUnion_ne_univ_of_top_notMem`.

**Checks.**
- `L` lines through one point: `P_k = {that point}` for `2 ≤ k ≤ L`, within `C (L²/k³ + L/k)`.
- The lines `{x₁ = a, x₃ = 0}` and `{x₂ = b, x₃ = 0}` for `1 ≤ a, b ≤ m` are `L = 2m` lines with
  `m² = L²/4` points on two lines, the order of the bound for `k = 2`.
- A projection along the direction of a line of `𝔏` would map that line to a point, and one
  along a direction of a plane containing two lines would identify them; both are excluded.

### 3.2 Degree reduction

Let `K` be an infinite field. Prove:

- `exists_polynomial_vanishing_on_lines_sqrt`: every set of `L ≥ 1` lines of `K³` lies in the
  zero set of a nonzero polynomial of degree at most `4 √L` (Guth, lecture "Algebraic structure
  and degree reduction", Proposition 0.1).
- `exists_polynomial_vanishing_on_lines` (degree reduction): there is an absolute `C` such that
  for every finite set `𝔏` of `L` lines of `K³` and every real `A ≥ 1` such that each line of
  `𝔏` contains at least `A` points lying on other lines of `𝔏`, there is a nonzero polynomial of
  degree at most `C L / A` vanishing on every line of `𝔏` (Guth–Katz, the proof of Theorem 2.10
  in §3; Guth, the same lecture, Proposition 1.1, where the last step is sketched; the induction
  below completes it).

Routes. For the first: a nonzero polynomial of degree at most `D` vanishing at `D + 1` points on
each line exists if `(D + 1) L < (D + 3 choose 3)`, that is if `(D + 2)(D + 3) > 6L`; take
`D = ⌈√(6L)⌉ ≤ 4 √L`, and use PolynomialMethodInCombinatorics §3.1 and §3.3.

Degree reduction, with `C = 80`, by induction on `L`. If `A ≤ 20 √L` the first statement
suffices. Let `A > 20 √L`; note `A < L`. For each `ℓ ∈ 𝔏` fix `m = ⌈A⌉` points of `ℓ` lying on
other lines and, for each, one other line through it; these `m` lines are distinct. Choose a
random subset `𝔏₀ ⊆ 𝔏`, each line independently with probability `p = 144 L / A² < 1`.

- `#𝔏₀` has mean `p L`, so `#𝔏₀ < 4 p L` with probability at least `3/4` (Markov).
- For `ℓ ∈ 𝔏` the number `Y_ℓ` of its `m` chosen lines that fall in `𝔏₀` is binomial with mean
  `μ = p m ≥ 144 L / A` and variance at most `μ`, so `Y_ℓ ≤ μ/2` has probability at most
  `4/μ ≤ 1/36` (Chebyshev). The expected number of such lines is at most `L/36`, so fewer than
  `L/9` lines have `Y_ℓ ≤ μ/2` with probability at least `3/4` (Markov).

Fix an outcome with both properties. Let `D₁ = ⌈√(24 p L)⌉ ≤ 60 L / A`. Since
`(D₁ + 2)(D₁ + 3) > 6 #𝔏₀`, there is a nonzero `P₁` of degree at most `D₁` vanishing on the lines
of `𝔏₀`. A line with `Y_ℓ > μ/2 ≥ 72 L / A` contains more than `D₁` zeros of `P₁`, so `P₁`
vanishes on it. Let `𝔏''` be the set of lines of `𝔏` on which `P₁` does not vanish; `#𝔏'' < L/9`.
A line `ℓ ∈ 𝔏''` contains at most `D₁ ≤ 60 L / A < A/2` zeros of `P₁`, so at least `A/2` of its
points on other lines lie on no line where `P₁` vanishes, hence on another line of `𝔏''`. By
induction there is a nonzero `P₂` of degree at most `80 (L/9) / (A/2) ≤ 18 L / A` vanishing on
the lines of `𝔏''`, and `P₁ P₂` has degree at most `78 L / A`.

*Needs:* PolynomialMethodInCombinatorics §3.1, §3.3; LinesOnSurfacesInThreeSpace §1.1; Mathlib
`ProbabilityTheory.meas_ge_le_variance_div_sq`, `ProbabilityTheory.IndepFun.variance_sum`,
`MeasureTheory.mul_meas_ge_le_integral_of_nonneg`; Tau Ceti
`TauCeti.finrank_restrictTotalDegree`,
`MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`.

**Checks.**
- The `2m` lines `{x₁ = a, x₃ = a x₂}` and `{x₂ = b, x₃ = b x₁}`, `1 ≤ a, b ≤ m`, of
  `Z(x₁ x₂ − x₃)`: `L = 2m`, each line meets `m` others, `A = m`, and the polynomial
  `x₁ x₂ − x₃` of degree `2 = L/A` vanishes on all of them.
- `L` lines through one point in general directions: each contains one point on other lines,
  `A = 1`, and the bound `C L` is weaker than the bound `4 √L` of the first statement, which is
  the correct order: `L` general lines through a point lie on no surface of degree less than
  about `√(2L)`.
- The hypothesis counts points, not lines: a line meeting `A` others at one common point
  contains one point on other lines.

### 3.3 Points on two lines and on three lines

Prove:

- `card_richPoints_two_le`: there is `K₀` such that for every finite set `𝔏` of `L` lines of
  `ℝ³` and every real `B ≥ √L` such that at most `B` lines of `𝔏` lie in any plane and at most
  `B` in `Z(Q)` for any irreducible `Q ∈ ℝ[x₁, x₂, x₃]` of degree `2`,
  `#P₂(𝔏) ≤ K₀ B L` (Guth–Katz, Theorem 2.10, for `L = N²` and `B = N`; Guth, lecture "The
  regulus detection lemma", Theorem 1.1).
- `card_richPoints_three_le`: there is `K₀` such that for every finite set `𝔏` of `L` lines of
  `ℝ³` and every real `B ≥ √L` such that at most `B` lines of `𝔏` lie in any plane,
  `#P₃(𝔏) ≤ K₀ B L` (Elekes–Kaplan–Sharir; Guth, lecture "Application to incidence theory of
  lines in space", Theorem 0.2 and Lemma 0.3).

Route for the first, by induction on `L`. By `card_richPoints_succ` it suffices to find a line
of `𝔏` containing at most `K₀ B` points of `P₂(𝔏)`; the hypotheses pass to subfamilies. Suppose
every line contains more than `K₀ B` points of `P₂(𝔏)`, each of which lies on another line of
`𝔏`. Degree reduction with `A = K₀ B` gives a nonzero `P` of degree `d ≤ 80 L / (K₀ B) ≤ 80 B / K₀`
vanishing on all lines, using `L ≤ B²`. Apply LinesOnSurfacesInThreeSpace §5.3 to `P`. For
`K₀² > 720` no line of `𝔏` is in its case 3, since `9d < K₀ B`. The lines in case 1 lie in at
most `d` planes and those in case 2 in at most `d/2` zero sets of irreducible polynomials of
degree `2`, each with at most `B` lines of `𝔏`; at most `13 d²` lines are exceptional. So
`L ≤ (3/2) d B + 13 d² ≤ (120/K₀ + 83200/K₀²) L`, which is false for `K₀ = 400`.

Route for the second: the same with `P₃`, where each point of `P₃(𝔏)` on a line lies on two
further lines, with LinesOnSurfacesInThreeSpace §5.2 in the place of §5.3: no line is in its
case 2 when `3d < K₀ B`, and `L ≤ d B + 5 d² ≤ (80/K₀ + 32000/K₀²) L` is false for `K₀ = 400`.

*Needs:* §3.1, §3.2; LinesOnSurfacesInThreeSpace §5.2, §5.3.

**Checks.**
- `L = 2m` lines of the two rulings of `Z(x₁ x₂ − x₃)` as in §3.2: `m² = L²/4` points on two
  lines. All `L` lines lie in one irreducible quadric, so `B ≥ L` and the bound holds. Without
  the hypothesis on quadrics the first statement would be false: no plane contains more than
  two of these lines, and `B = √L` would give `K₀ L^(3/2)`.
- `L = 2m` lines in a plane, in two parallel classes: `m²` points on two lines, and `B ≥ L`.
- The points `{1, …, m}³` and the `L = 3m²` axis-parallel lines through them: every point lies
  on three lines, each plane contains at most `2m` of the lines, and with `B = 2m ≥ √L` the
  bound `K₀ B L = 6 K₀ m³` of the second statement is of the order of the number `m³` of points.

### 3.4 Points on many lines

Prove `card_richPoints_le_of_plane_bound`: there is `C` such that for every finite set `𝔏` of
`L` lines of `ℝ³`, every real `B ≥ 1` such that at most `B` lines of `𝔏` lie in any plane, and
every `k ≥ 3`,

`#P_k(𝔏) ≤ C (L^(3/2) k⁻² + L B k⁻³ + L k⁻¹)`

(Guth–Katz, Theorem 4.5, with Propositions 4.7 and 4.22; Guth, lecture of 2 November 2012,
Theorem 0.1 and Claims 1 to 3, in the form of an incidence bound. The induction below follows
the plan of that lecture, with the points on many exceptional lines treated by the inductive
hypothesis for half the richness).

Route. Let `C₁` and `C₂` be the constants of `incidences_lines_le` and `card_richPoints_le`,
`K₀` that of `card_richPoints_three_le`, and `k₀ = 16 (2C₁ + 2)`. Write
`Φ = L^(3/2) k⁻² + L B k⁻³ + L k⁻¹`. Strong induction on `L`.

- `3 ≤ k < 2k₀`: `#P_k ≤ #P₃ ≤ K₀ max(B, √L) L ≤ K₀ (2k₀)³ Φ`.
- `k ≥ 2k₀` and `k > √L / 18`: `#P_k ≤ C₂ (L²/k³ + L/k) ≤ 18 C₂ Φ`.
- `k ≥ 2k₀` and `k ≤ √L / 18`. Let `J ≥ 0` be the largest integer with
  `D = 18 · 2^(J/3) ≤ √L / k`, so `D > √L / (2^(1/3) k)`. Apply the partitioning theorem in `ℝ³`
  to `S = P_k(𝔏)`: nonzero `f₁, …, f_J` with product `g` of degree `d ≤ D` and at most
  `#S / 2^J = #S (18/D)³` points of `S` in each sign class. Apply LinesOnSurfacesInThreeSpace
  §5.2 to `g`, and let `𝓔` consist of its exceptional lines in `𝔏` and of the lines of `𝔏` lying
  in two distinct planes `Z(M)` with `M ∣ g` of degree `1`; `#𝓔 ≤ 6 D² ≤ 6 L / k²`.

  Let `S_a` be the set of points of `S` on at least `k/2` lines of `𝓔`, and `S_b = S ∖ S_a`. By
  the inductive hypothesis for `𝓔` and `⌈k/2⌉ ≥ k₀`, `#S_a ≤ C Φ / 4`. If `#S_a ≥ #S/2` then
  `#S ≤ C Φ / 2`. Otherwise each point of `S_b` lies on more than `k/2` lines of `𝔏 ∖ 𝓔`, so
  `(k/4) #S < incidences S_b (𝔏 ∖ 𝓔)`, and the incidences are bounded in four parts.

  1. Points off `Z(g)`. A line not in `Z(g)` meets at most `d + 1 ≤ 2D` sign classes
     (PolynomialPartitioningAndIncidences §2.4) and a line in `Z(g)` none. With `S_σ` and `L_σ`
     the numbers of points and of lines meeting the class `σ`, `∑ L_σ ≤ 2 D L`, and
     `incidences_lines_le` with Hölder's inequality gives at most
     `C₁ ((#S (18/D)³)^(1/3) (∑ S_σ)^(1/3) (∑ L_σ)^(2/3) + #S + 2 D L)
     ≤ C₁ (29 D^(−1/3) #S^(2/3) L^(2/3) + #S + 2 D L)`.
  2. Points on `Z(g)` and lines not in `Z(g)`: at most `d` on each line, in all at most `D L`.
  3. Lines of case 1 of §5.2. Each lies in exactly one plane `Z(M)`, `M ∣ g`, being outside
     `𝓔`; there are at most `d` such planes. A line has at most `d` points in the other planes,
     in all at most `D L`. For a plane `Π`, with `S_Π` the points of `S_b` in `Π` and in no other
     of the planes and `𝔏_Π` the at most `B` lines assigned to `Π`, `incidences_lines_le` and
     Hölder's inequality give in total at most `C₁ (B^(1/3) #S^(2/3) L^(1/3) + #S + L)`.
  4. Lines of case 2 of §5.2: at most `3d` points on such a line lie on two further lines
     contained in `Z(g)`, in all at most `3 D L`; a point of `Z(g)` not of this kind lies on at
     most two lines of `𝔏` contained in `Z(g)`, in all at most `2 #S`.

  Since `(2C₁ + 2) #S ≤ (k/16) #S`, the sum of the four parts gives
  `(3k/16) #S ≤ 29 C₁ D^(−1/3) #S^(2/3) L^(2/3) + C₁ B^(1/3) #S^(2/3) L^(1/3)
  + (2C₁ + 5) D L + C₁ L`. One of the four terms is at least `(3k/64) #S`, which gives
  respectively `#S ≤ c L² / (D k³) ≤ 2c L^(3/2) k⁻²`, `#S ≤ c L B k⁻³`,
  `#S ≤ c D L / k ≤ c L^(3/2) k⁻²` and `#S ≤ c L / k`, with `c` depending on `C₁` only.

Take `C` at least `8 K₀ k₀³`, `18 C₂` and `2c`.

*Needs:* §3.1, §3.3; PolynomialPartitioningAndIncidences §2.2, §2.4;
LinesOnSurfacesInThreeSpace §5.2; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`.

**Checks.**
- The points `{1, …, m}³` and the `L = 3m²` axis-parallel lines, with `k = 3` and `B = 2m`:
  `L^(3/2) k⁻²` and `L B k⁻³` are both of the order of `m³`, the number of points on three
  lines.
- `L` lines through one point and `k = L`: one point, and the term `L k⁻¹ = 1` is the only one
  that does not tend to `0` as `L` grows with `B` fixed.
- For `k = 2` the statement would be false: the two rulings of a quadric give `L²/4` points on
  two lines with at most two lines in any plane.

### Examples

For the `16` lines of the unit square in Layer 2, the three nontrivial rotations preserving the
square have coordinates `((1 + i)/2, t)` with `t = 1, 0, −1`, three points each on `4` lines.

### Dependencies

§3.1 uses PolynomialPartitioningAndIncidences Layer 3. §3.2 uses PolynomialMethodInCombinatorics
§3.1 and §3.3. §§3.3–3.4 use LinesOnSurfacesInThreeSpace Layer 5, and §3.4 uses
PolynomialPartitioningAndIncidences Layer 2.

## Layer 4: the theorem of Guth and Katz

### 4.1 The number of distance quadruples

Prove `card_distanceQuadruples_le_mul_log`: there is `C` such that every finite `P ⊆ ℂ` with
`N ≥ 2` points has `#Q(P) ≤ C N³ log N` (Guth–Katz, Proposition 2.2).

Route. Let `𝔏 = esLines P`, with `L = N²` lines. At most `N` of them lie in a plane and at most
`6N` in the zero set of an irreducible polynomial of degree `2` (§2.3). By
`card_richPoints_two_le` with `B = 6N ≥ √L`, `#P₂(𝔏) ≤ 6 K₀ N³`. By
`card_richPoints_le_of_plane_bound` with `B = N`, for `3 ≤ k ≤ N`,
`#P_k(𝔏) ≤ C (N³ k⁻² + N³ k⁻³ + N² k⁻¹) ≤ 3 C N³ k⁻²`. By `card_distanceQuadruples_le`,
`#Q(P) ≤ N³ + 12 K₀ N³ + ∑_{k=3}^{N} 2k · 3 C N³ k⁻² ≤ N³ + 12 K₀ N³ + 6 C N³ log N`.

*Needs:* §2.2, §2.3, §3.3, §3.4; Mathlib `harmonic_le_one_add_log`.

**Checks.**
- For `N` equally spaced points on a line, `#Q(P) = ∑_{δ=1}^{N−1} (2 (N − δ))²`, of the order of
  `N³`: the power of `N` cannot be lowered.
- For the square grid of §1.3, §1.2 gives `#Q(P) ≥ (N² − N)² √(log N) / (C N)`, which grows
  faster than `N³`; a factor growing with `N` is needed.

### 4.2 Distinct distances

Prove:

- `card_distinctDistances_ge_complex`: there is `c > 0` such that every finite `P ⊆ ℂ` with
  `N ≥ 2` points has `#(distinctDistances P) ≥ c N / log N` (Guth–Katz, Theorem 1.1).
- `card_distinctDistances_ge`, the same statement in Mathlib's Euclidean plane: there is
  `c > 0` such that for every `P : Finset (EuclideanSpace ℝ (Fin 2))` with `2 ≤ P.card`,
  `c * P.card / Real.log P.card ≤ (distinctDistances P).card`.

Route. By §1.2 and §4.1, `#(distinctDistances P) ≥ (N² − N)² / #Q(P) ≥ (N²/2)² / (C N³ log N)`.
The second statement follows by the invariance of `distinctDistances` under isometries (§1.1) for the isometry
`Complex.orthonormalBasisOneI.repr`.

*Needs:* §1.1, §1.2, §4.1; Mathlib `Complex.orthonormalBasisOneI`, `LinearIsometryEquiv`.

**Checks.**
- `N = 2`: one distance, and `c · 2 / log 2 ≤ 1` for `c ≤ (log 2)/2`.
- For `N = 1` the quotient `N / log N` is not defined, since `log 1 = 0`; the hypothesis
  `N ≥ 2` excludes it.
- By §1.3 the bound cannot be improved beyond `C N / √(log N)`.

### Examples

For the vertices of a regular `N`-gon the number of distances is `⌊N/2⌋`, and for the grid of
§1.3 it is at most `C N / √(log N)`; both are above `c N / log N`.

### Dependencies

Layers 1 to 3.

## Scope and ownership

This roadmap owns: the set of distinct distances of a finite subset of a metric space and its
elementary properties; distance quadruples and the Cauchy–Schwarz bound; the upper bound for
the square grid; rigid motions of `ℂ`, the count of quadruples through motions, the coordinates
on rotations, the lines of Elekes and Sharir and their bounds in planes and quadrics; incidences
and rich points of lines in `ℝ³` by projection; the two statements on polynomials vanishing on a
finite family of lines; the bounds for points on two, three and `k` lines of a family of lines
in `ℝ³`; the bound for distance quadruples and the theorem of Guth and Katz.

Already in the libraries and therefore not targets:

- Vanishing of a polynomial along a line and the dimension of the space of polynomials of
  bounded degree (`MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`,
  `TauCeti.finrank_restrictTotalDegree`).
- Chebyshev's inequality and the variance of a sum of independent variables
  (`ProbabilityTheory.meas_ge_le_variance_div_sq`, `ProbabilityTheory.IndepFun.variance_sum`).

Left to other roadmaps:

- PolynomialPartitioningAndIncidences owns the polynomial ham sandwich theorem, partitioning,
  incidences in the plane and the unit distance bound; unit distances are not treated here.
- LinesOnSurfacesInThreeSpace owns all statements about the lines in the zero set of one
  polynomial; this roadmap applies them to finite families of lines.
- PolynomialMethodInCombinatorics owns polynomials of low degree vanishing on a finite set of
  points and the joints theorem. The first statement of §3.2 is its 3.1 applied to points on
  lines; joints are not used here.
- AnalyticNumberTheoryPartI owns the count of sums of two squares, its 3.13.

Not treated here: distinct distances in dimension three and higher; distinct distances between
two sets or on curves; the structure of sets with few distances; the lower bound without the
logarithm, which is not known; the bound of §3.4 above, for lines in `ℝ³` with at most `B` in any
plane, in the form of a bound for the number of incidences rather than of rich points; lines in
`ℝ³` with a bound on the number of lines in a quadric replaced by other conditions; the bounds
over `ℂ` and over finite fields.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Data/Finset/Prod.lean`: `Finset.offDiag`. `Finset.image`, `dist`, `Isometry`,
  `EuclideanSpace`, `Metric.sphere`, `Real.log`, `Real.sqrt`.
- `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`:
  `Finset.sum_mul_sq_le_sq_mul_sq` (the Cauchy–Schwarz inequality for finite sums).
  `Finset.card_eq_sum_card_fiberwise`, `Finset.sum_comm'`, `Finset.sum_range_id_mul_two`.
- `Mathlib/Analysis/Complex/Basic.lean` and `Mathlib/Analysis/InnerProductSpace/PiL2.lean`:
  `norm_mul`, `Complex.I`, `Complex.orthonormalBasisOneI` (the orthonormal basis `1, i`
  of `ℂ`, whose coordinate map is a linear isometry onto `EuclideanSpace ℝ (Fin 2)`),
  `LinearIsometryEquiv`.
- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.meas_ge_le_variance_div_sq`
  (Chebyshev's inequality), `ProbabilityTheory.IndepFun.variance_sum` (the variance of a sum of
  pairwise independent variables is the sum of the variances).
  `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`:
  `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (Markov's inequality).
- `Mathlib/Analysis/MeanInequalities.lean`: `Real.inner_le_Lp_mul_Lq_of_nonneg` (Hölder's
  inequality for finite sums of nonnegative reals).
- `Mathlib/NumberTheory/Harmonic/Bounds.lean`: `harmonic_le_one_add_log`.
- `MvPolynomial.pderiv`, `MvPolynomial.IsHomogeneous`, `Polynomial.rootMultiplicity`,
  `AffineSubspace`, `LinearMap.ker`, `Subspace.biUnion_ne_univ_of_top_notMem` (a vector space over
  an infinite field is not a finite union of proper subspaces).

### From Tau Ceti

- `TauCeti/RingTheory/MvPolynomial/Finrank.lean`: `TauCeti.finrank_restrictTotalDegree`.
- `TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`:
  `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`.
- `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`:
  `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`,
  `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`.

### From PolynomialPartitioningAndIncidences

- 2.2, `exists_partitioning_polynomials_finset`, in dimension `3`: `J` nonzero polynomials with
  sum of degrees at most `18 · 2^(J/3)` and at most `#S / 2^J` points of `S` in each sign class.
- 2.4: a line not in the zero set of the product meets at most one
  more sign class than the sum of the degrees.
- 3.1, 3.2, 3.3: `incidences`, the incidence theorem for lines (`k = 2`, `s = 1`) and the bound
  `C (n²/r³ + n/r)` for points on `r` of `n` lines of the plane.

### From LinesOnSurfacesInThreeSpace

- 1.1 (lines in zero sets), 1.2 (a plane `Z(L)` lies in `Z(P)` if and only if `L ∣ P`), 1.3
  (`dvd_of_lines_subset`), 2.1 (a point on three lines of `Z(P)` is critical or flat).
- 5.2, `exists_exceptional_lines_triple`, and 5.3, `exists_exceptional_lines_double`, over
  `k = ℝ`.

### From PolynomialMethodInCombinatorics

- 3.1, a nonzero polynomial of degree at most `b` vanishing on fewer than `(b + n choose n)`
  points, and 3.3, vanishing along a line, which Tau Ceti has as
  `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` and
  `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`.

### From AnalyticNumberTheoryPartI

- 3.13, `landau_ramanujan`: the number of integers up to `X` that are sums of two squares is
  asymptotic to a positive constant times `X / √(log X)`.

## References

- Larry Guth and Nets Hawk Katz, *On the Erdős distinct distances problem in the plane*,
  arXiv:1011.4105, published in Ann. of Math. 181 (2015), 155–190; numbering of the arXiv
  version: Theorem 1.1; Lemma 2.1, Propositions 2.2 and 2.3, Lemma 2.4, Proposition 2.5,
  Lemma 2.6, Propositions 2.7 and 2.8, Lemma 2.9, Theorems 2.10 and 2.11, Lemma 2.12; §3 (the
  proof of Theorem 2.10); Theorems 4.5 and 4.6, Propositions 4.7 and 4.22.
- Larry Guth, *The polynomial method*, lecture notes for the course 18.S997 at MIT, Fall 2012,
  on the author's page at MIT. Lecture of 5 October 2012 (the Elekes–Sharir framework):
  Lemmas 1 to 8, Propositions 1 and 2. Lecture "Algebraic structure and degree reduction":
  Propositions 0.1 and 1.1. Lecture "Application to incidence theory of lines in space":
  Theorem 0.2, Lemma 0.3. Lecture of 2 November 2012 (notes by A. Hesterberg): Theorem 0.1,
  Claims 1 to 3. Lecture "The regulus detection lemma": Theorems 1.1 and 1.2.
- György Elekes and Micha Sharir, *Incidences in three dimensions and distinct distances in the
  plane*, arXiv:1005.0982, published in Combin. Probab. Comput. 20 (2011), 571–608, for the
  reduction of Layer 2; cited as a whole.
- P. Erdős (1946) is named for the problem, for the bound of §1.1 and for the grid, and
  Gy. Elekes, H. Kaplan and M. Sharir (2011) for the bound on points on three lines, as
  Guth–Katz attribute them; no locator into those papers is given.
