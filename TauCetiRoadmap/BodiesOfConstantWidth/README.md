# Roadmap: bodies of constant width

**Summary.** A compact convex set `K` in a Euclidean space has constant width `w` when every two
parallel supporting hyperplanes of `K` are `w` apart: its width `h_K(u) + h_K(−u)` is `w` for
every unit vector `u`, where `h_K(u)` is the largest value of `⟪x, u⟫` on `K`. Discs and the
Reuleaux triangle are the standard examples. This roadmap builds the basic theory of these bodies
in a finite-dimensional real inner product space, and the extremal theory in the plane. The
bodies are nonempty and compact throughout, and convex wherever the statement needs it.

The headline theorems are these.

- **Characterizations.** In a nontrivial finite-dimensional space, a nonempty compact convex `K`
  has constant width `w` if and only if `K − K` is the closed ball of radius `w` about `0`, if and
  only if `K` is the intersection of the closed balls of radius `w` centred at its points, if and
  only if `K` has diameter at most `w` and every point outside `K` is farther than `w` from some
  point of `K` (no point can be added without raising the diameter above `w`).
- **Completion.** Every bounded set of diameter at most `w` lies in a nonempty compact convex set
  of constant width `w`.
- **Concentric balls.** For a nonempty compact convex `K` of constant width `w` in a nontrivial
  finite-dimensional space,
  the centre `c` of a smallest ball containing `K`, of radius `R`, is also the centre of a ball of
  radius `w − R` inside `K`, and no larger ball fits inside `K`.
- **Blaschke–Lebesgue.** A nonempty compact convex plane set of constant width `w` has area at
  least `(π − √3) w² / 2`, the area of the Reuleaux triangle of width `w`.

Along the way: support points `x_u`, `x_{−u}` in opposite unit directions satisfy
`x_u − x_{−u} = w u`, and support points in unit directions `u`, `v` satisfy
`‖x_u − x_v‖ ≤ w ‖u − v‖`; for `w > 0` the body has interior points and is strictly convex;
and for odd `n ≥ 3` the regular Reuleaux `n`-gon has constant width `w` and area
`(w² / 2)(π − n tan(π / (2n)))`.

The support function and the width are those of MeanWidthAndCauchyFormulas, which proves Barbier's
theorem (perimeter `π w` in the plane) and names the Blaschke–Lebesgue theorem as outside its
scope; this roadmap takes it up. The upper bound `π w² / 4` for the area, with equality only for
discs, is the isodiametric inequality of the pinned Tau Ceti and is not restated.

Layer 1 is the theory in any dimension: support points (1.1), strict convexity (1.2), the
characterizations (1.3), completion (1.4) and the concentric balls (1.5). Layer 2 is the plane:
Reuleaux polygons (2.1, 2.2) and the Blaschke–Lebesgue theorem (2.3).

## Conventions

- `E` is a real inner product space with inner product `⟪x, u⟫`; from 1.2 on it is
  finite-dimensional. Sets are added pointwise, `K − K = {x − y | x, y ∈ K}`.
- **Support function and width.** `realSupportFunction K u`, written `h_K(u)`, and
  `widthFunction K u = h_K(u) + h_K(−u)`, written `w_K(u)`, are copied verbatim from
  MeanWidthAndCauchyFormulas §§1.1–1.2, together with the support function of
  ConvexAnalysisAndDuality §2.1 they are built on. `h_K(u)` is the real value of the supremum of
  `⟪x, u⟫` over `K`; it is `0` for the empty set and in directions where `K` is unbounded, so the
  statements assume `K` nonempty and compact.
- **Constant width.** `HasConstantWidth K w` says that `w_K(u) = w` for every `u` in the unit
  sphere. In the zero space the sphere is empty and every set has every constant width, so
  statements that would fail there assume `E` nontrivial.
- **Support point.** A support point of `K` in a direction `u` is a point `x ∈ K` with
  `⟪x, u⟫ = h_K(u)`.
- **Diameter and balls.** `diam` is Mathlib's `Metric.diam` (`0` for unbounded sets, hence the
  boundedness hypothesis of 1.4); `closedBall c r` is empty for `r < 0`.
- **Plane.** Layer 2 works in `ℂ` with its real inner product and its Lebesgue measure `volume`.
  For `n ≥ 1` and `w ∈ ℝ`, `regularReuleauxVertex n w k = ρ e^{2πik/n}` with
  `ρ = w / (2 cos(π/(2n)))`, the vertices of the regular `n`-gon whose longest diagonals have
  length `w` when `n` is odd, and `reuleauxPolygon n w` is the intersection over `k < n` of the
  closed discs of radius `w` about these vertices.

## Layer 1: bodies of constant width in a Euclidean space

### 1.1 Support points and double normals

Prove `HasConstantWidth.supportPoint_spec`: let `K ⊆ E` be nonempty, compact, of constant width
`w`. Then for all unit vectors `u`, `v`:

- if `x ∈ K` is a support point in the direction `u` and `y ∈ K` one in the direction `−u`, then
  `x − y = w u`;
- if `x` and `y` are support points in the directions `u` and `v`, then `‖x − y‖ ≤ w ‖u − v‖`.

(Proved here; for plane sets of width `1` the last bound appears in the weaker form
`|γ(θ₁) − γ(θ₂)| ≤ |θ₁ − θ₂|` in Hynd, Proposition 2.14 (v), p. 11.) *Route.* If a unit vector
exists, `E` is nontrivial and MeanWidthAndCauchyFormulas 1.2 (`widthFunction_spec`) says that
`diam K` is the greatest width over the unit sphere, so `diam K = w`; otherwise every clause is
vacuous. Support points exist by MeanWidthAndCauchyFormulas 1.1 (`realSupportFunction_spec`, the
greatest value is attained).

1. *Double normals.* For `x`, `y` as in the first clause,
   `⟪x − y, u⟫ = h_K(u) + h_K(−u) = w`, while `⟪x − y, u⟫ ≤ ‖x − y‖ ≤ diam K = w`
   (`real_inner_le_norm`, `Metric.dist_le_diam_of_mem`). So `⟪x − y, u⟫ = ‖x − y‖ ‖u‖`, and the
   equality case of Cauchy–Schwarz (`inner_eq_norm_mul_iff_real`) gives `x − y = ‖x − y‖ u = w u`.
2. *Lipschitz bound.* Let `x' = x − w u` and `y' = y − w v`. A support point in the direction `−u`
   exists, and by step 1 it equals `x − w u`, so `x' ∈ K`; likewise `y' ∈ K`. Since `x, y' ∈ K`,
   `‖x − y + w v‖ = ‖x − y'‖ ≤ w`, which expands (`norm_add_sq_real`, `‖v‖ = 1`) to
   `‖x − y‖² + 2w ⟪x − y, v⟫ ≤ 0`; likewise `‖y − x'‖ ≤ w` gives `‖x − y‖² − 2w ⟪x − y, u⟫ ≤ 0`.
   Adding, `‖x − y‖² ≤ w ⟪x − y, u − v⟫ ≤ w ‖x − y‖ ‖u − v‖`, and dividing by `‖x − y‖`
   (when it is not `0`) gives the claim.

**Checks.**
- The disc of radius `w/2` about `c` in the plane has `x_u = c + (w/2) u`, so
  `‖x_u − x_v‖ = (w/2) ‖u − v‖`. The Reuleaux triangle of 2.1 attains the constant `w`: for `u`, `v`
  in the arc of directions of one vertex `p` (see the route of 2.1) the support points are
  `p + w u` and `p + w v`, at distance exactly `w ‖u − v‖`.
- Constant width is needed: in the square `[0, 1]²`, `(1, 1)` is a support point in the direction
  `(0, 1)` and `(0, 0)` one in the direction `(0, −1)`, and their difference `(1, 1)` is not a
  multiple of `(0, 1)`.

*Needs:* MeanWidthAndCauchyFormulas 1.1 (`realSupportFunction_spec`), 1.2 (`widthFunction_spec`);
Mathlib `real_inner_le_norm`, `inner_eq_norm_mul_iff_real`, `Metric.dist_le_diam_of_mem`,
`norm_add_sq_real`.

### 1.2 Interior points and strict convexity

Prove `HasConstantWidth.strictConvex`: if `E` is finite-dimensional and `K` is nonempty, compact,
convex, of constant width `w > 0`, then `K` has nonempty interior and is strictly convex: for
distinct `x, y ∈ K`, every point of the open segment between them is an interior point of `K`.

(Proved here; Hynd, §2.1, p. 7, uses strict convexity in the plane and refers to Martini,
Montejano and Oliveros for it.) *Route.* If `E` is the zero space, `K = E` and both claims hold.
Otherwise:

1. *Interior.* If `K` had empty interior, its affine span would be a proper affine subspace
   (`Convex.interior_nonempty_iff_affineSpan_eq_top`); a unit vector `u` orthogonal to its
   direction has `⟪x, u⟫` constant on `K`, so `w_K(u) = 0 ≠ w`.
2. *Strict convexity.* Let `x ≠ y` in `K`, `a, b > 0`, `a + b = 1`, `z = a x + b y ∈ K`, and
   suppose `z` is not interior. The interior of `K` is open, convex and nonempty, so
   `geometric_hahn_banach_open_point` gives a continuous linear functional, represented by a
   vector `g ≠ 0` (`InnerProductSpace.toDual`), with `⟪p, g⟫ < ⟪z, g⟫` on the interior; since
   `K` is the closure of its interior (`Convex.closure_interior_eq_closure_of_nonempty_interior`,
   `K` closed), `⟪p, g⟫ ≤ ⟪z, g⟫` on `K`. With `u = g / ‖g‖`, `z` is a support point in the
   direction `u`, and `⟪x, u⟫, ⟪y, u⟫ ≤ ⟪z, u⟫ = a ⟪x, u⟫ + b ⟪y, u⟫` forces equality in both, so
   `x` and `y` are support points in the direction `u`. With a support point `y'` in the direction
   `−u`, 1.1 gives `x − y' = w u = y − y'`, so `x = y`, a contradiction.

**Checks.**
- `w > 0` is needed for the interior: a point has constant width `0` and empty interior in `ℝ²`.
- Convexity is needed: the boundary circle of a disc of radius `w/2` has the widths of the disc,
  constant `w`, and no interior point.

*Needs:* 1.1; MeanWidthAndCauchyFormulas 1.1 (`realSupportFunction_spec`); Mathlib
`Convex.interior_nonempty_iff_affineSpan_eq_top`,
`geometric_hahn_banach_open_point`, `InnerProductSpace.toDual`,
`Convex.closure_interior_eq_closure_of_nonempty_interior`.

### 1.3 Characterizations of constant width

Prove `hasConstantWidth_tfae`: let `E` be nontrivial and finite-dimensional, `K ⊆ E` nonempty,
compact and convex, and `w ∈ ℝ`. The following are equivalent:

- (a) `K` has constant width `w`;
- (b) `K − K = closedBall 0 w`;
- (c) `K = ⋂ x ∈ K, closedBall x w` (the spherical intersection property);
- (d) `diam K ≤ w`, and for every `z ∉ K` some `x ∈ K` has `dist z x > w` (`K` is complete).

(Proved here.) *Route.* Two facts are used repeatedly. First, the support function is positively
homogeneous in the direction: `⟪x, c u⟫ = c ⟪x, u⟫`, so for `c ≥ 0` the greatest value on `K`
(MeanWidthAndCauchyFormulas 1.1) scales by `c`. Second, *separation*: if `S` is closed and convex
and `z ∉ S`, then `geometric_hahn_banach_point_closed` and `InnerProductSpace.toDual` give a unit
vector `u` with `⟪z, u⟫ > ⟪s, u⟫` for all `s ∈ S`.

1. *(a) ⇒ (b).* `K − K` is compact (the image of `K ×ˢ K` under subtraction), convex and
   nonempty. By MeanWidthAndCauchyFormulas 1.2, `h_{K−K}(u) = w_K(u)`, which is `w ‖u‖` for every
   `u` by (a) and homogeneity (and `0` at `u = 0`). If `z ∈ K − K` and `‖z‖ > w`, then
   `u = z / ‖z‖` gives `⟪z, u⟫ = ‖z‖ > w = h_{K−K}(u)`, impossible. If `‖z‖ ≤ w` and `z ∉ K − K`,
   separation gives a unit `u` with `⟪z, u⟫ > h_{K−K}(u) = w ≥ ‖z‖`, impossible.
2. *(b) ⇒ (a).* The ball `closedBall 0 w` is nonempty, so `w ≥ 0`, and its greatest value of
   `⟪·, u⟫` is `w` for a unit `u` (at `w u`). So `w_K(u) = h_{K−K}(u) = w`.
3. *(a) ⇒ (c).* By MeanWidthAndCauchyFormulas 1.2 (the diameter is the greatest width),
   `diam K = w`, so `K ⊆ closedBall x w` for every
   `x ∈ K`. If `z ∉ K`, separation gives a unit `u` with `⟪z, u⟫ > h_K(u)`; let `y` be a support
   point in the direction `−u`, so `⟪y, u⟫ = −h_K(−u)`. Then
   `dist z y ≥ ⟪z − y, u⟫ > h_K(u) + h_K(−u) = w`, so `z ∉ closedBall y w`.
4. *(c) ⇔ (d).* Under (c), every `x ∈ K` lies in `closedBall y w` for all `y ∈ K`, so
   `dist x y ≤ w`; as `K` is nonempty, `w ≥ 0` and `diam K ≤ w`
   (`Metric.diam_le_of_forall_dist_le`), and a point `z ∉ K` lies outside some `closedBall x w`
   with `x ∈ K`, which is the second clause of (d). Under (d), `dist x y ≤ diam K ≤ w` for
   `x, y ∈ K` (`Metric.dist_le_diam_of_mem`), so `K ⊆ ⋂ x ∈ K, closedBall x w`, and the second
   clause gives the reverse inclusion.
5. *(c) ⇒ (a).* By (c) and step 4, `w ≥ 0` and `diam K ≤ w`, so `w_K(u) ≤ diam K ≤ w` for unit
   `u` (MeanWidthAndCauchyFormulas 1.2). If `w = 0`, (c) makes `K` a single point, of width `0`.
   Let `w > 0`, fix a unit `u`, and let `l ∈ K` minimize `⟪·, u⟫` (`IsCompact.exists_isMinOn`),
   so `⟪l, u⟫ = −h_K(−u)`. It suffices to show `p = l + w u ∈ K`, since then
   `w_K(u) ≥ ⟪p, u⟫ − ⟪l, u⟫ = w`. By (c) this means `‖y − p‖ ≤ w` for every `y ∈ K`.

   Let `A = {x ∈ K | ‖l − x‖ = w}`, compact. If `A` is empty, `‖l − x‖ ≤ w − η` on `K` for some
   `η > 0` (compactness), so by (c) the ball of radius `η` about `l` lies in `K`, and `l − η u ∈ K`
   contradicts the choice of `l`. Fix `x₀ ∈ A` and put `v = x₀ − l`. For `x ∈ A`,
   `⟪v, x − l⟫ = (‖x₀ − l‖² + ‖x − l‖² − ‖x − x₀‖²) / 2 ≥ w² / 2`, since `‖x − x₀‖ ≤ diam K ≤ w`.
   Let `N = {(l − x) / w | x ∈ A}`, a compact subset of the unit sphere with `⟪v, m⟫ ≤ −w/2` on
   `N`, and `C` the closure of its convex hull: compact (closed, inside `closedBall 0 1` by
   `convexHull_min`), convex, with `⟪v, m⟫ ≤ −w/2` on `C` (a closed half-space). The cone
   `D = {t m | t ≥ 0, m ∈ C}` is convex and closed: if `t_k m_k → z`, then
   `t_k w/2 ≤ −⟪v, t_k m_k⟫ ≤ ‖v‖ ‖t_k m_k‖` bounds `t_k`, and a convergent subsequence of
   `(t_k, m_k)` gives `z ∈ D`.

   *Claim: `−u ∈ D`.* Otherwise separation of `−u` from `D` (a cone, so the separating value can
   be taken `0`) gives `g` with `⟪g, −u⟫ > 0 ≥ ⟪g, m⟫` for `m ∈ C`. Choose `t > 0` with
   `⟪g + t v, −u⟫ > 0` and put `g' = g + t v`, so `⟪g', m⟫ ≤ −t w/2` on `N`. Then
   `‖l + ε g' − x‖² − w² = (‖l − x‖² − w²) + 2ε ⟪g', l − x⟫ + ε² ‖g'‖²`. On the open set
   `U = {x | ⟪g', l − x⟫ < −t w²/4}`, which contains `A`, the first term is `≤ 0` and the rest is
   negative for `ε < t w² / (2 ‖g'‖²)`; on the compact set `K \ U` the first term is at most some
   `−η' < 0` (there `‖l − x‖ < w`), and the rest is below `η'` for small `ε`. So for small
   `ε > 0`, `l + ε g' ∈ ⋂ x ∈ K, closedBall x w = K`, while `⟪l + ε g', u⟫ < ⟪l, u⟫`,
   contradicting the choice of `l`.

   So `−u = λ m` with `λ ≥ 0` and `m ∈ C`; as `‖m‖ ≤ 1 = ‖u‖`, `λ ≥ 1`. For `y ∈ K` and `x ∈ A`,
   `‖y − x‖ ≤ w = ‖l − x‖` expands to `‖y − l‖² + 2 ⟪y − l, l − x⟫ ≤ 0`, that is
   `⟪y − l, m'⟫ ≤ −‖y − l‖² / (2w)` for `m' ∈ N`, hence for `m' ∈ C`. So
   `⟪y − l, u⟫ = −λ ⟪y − l, m⟫ ≥ ‖y − l‖² / (2w)`, and
   `‖y − p‖² = ‖y − l‖² − 2w ⟪y − l, u⟫ + w² ≤ w²`.

**Checks.**
- Convexity is needed: the circle `S` of radius `w/2` about `0` in the plane (compact, not convex)
  satisfies (a), since its widths are those of the disc, and (b), since every `z` with `‖z‖ ≤ w`
  is `a − b` for points `a, b ∈ S`; but the intersection in (c) is the whole disc, not `S`.
- Nontriviality is needed: in the zero space, `K = {0}` satisfies (a) for `w = −1` (the sphere is
  empty), while `closedBall 0 (−1) = ∅` and (b) fails.
- A point `{p}` satisfies all four exactly for `w = 0`. The equilateral triangle with side `1`
  has diameter `1` but widths down to `√3/2`, and is not complete: the Reuleaux triangle on it
  (2.1) is within distance `1` of all three vertices.

*Needs:* MeanWidthAndCauchyFormulas 1.1 (`realSupportFunction_spec`), 1.2
(`widthFunction_spec`); Mathlib `geometric_hahn_banach_point_closed`, `InnerProductSpace.toDual`,
`IsCompact.exists_isMinOn`, `Metric.diam_le_of_forall_dist_le`, `convexHull_min`,
`convex_closedBall`, `Metric.isCompact_of_isClosed_isBounded`, `norm_sub_sq_real`.

### 1.4 Completion

Prove `exists_hasConstantWidth_superset`: if `E` is finite-dimensional and `A ⊆ E` is bounded with
`diam A ≤ w`, then some nonempty compact convex `K ⊇ A` has constant width `w`.

(Proved here.) *Route.* If `E` is the zero space, take `K = E = {0}`. Otherwise let `𝒮` be the
family of sets `S ⊇ A` with `dist x y ≤ w` for all `x, y ∈ S`; it contains `A`
(`Metric.dist_le_diam_of_mem`), and the union of a nonempty chain in `𝒮` lies in `𝒮`. By Zorn's
lemma (`zorn_subset_nonempty`) there is a maximal `M ∈ 𝒮` containing `A`. Since
`0 ≤ diam A ≤ w` (`Metric.diam_nonneg`), adding one point to the empty set stays in `𝒮`, so `M`
is nonempty. The closure of `M` and its convex hull (`convexHull_diam`) are in `𝒮`, so by
maximality `M` is closed and convex; it is bounded, hence compact
(`Metric.isCompact_of_isClosed_isBounded`). Its diameter is at most `w`, and if `z ∉ M` had
`dist z x ≤ w` for all `x ∈ M`, then `M ∪ {z} ∈ 𝒮` would contradict maximality. So `M` satisfies
(d) of 1.3, hence (a).

**Checks.**
- Boundedness is needed: a line `A` in `ℝ²` has `diam A = 0` in Mathlib, and no compact set
  contains it.
- The segment `[0, e₁]` in `ℝ²` (diameter `1`) lies in the Reuleaux triangle of width `1` built on
  the triangle `0, e₁, (1/2, √3/2)`, and also in the disc of radius `1/2` about `e₁/2`: the
  completion is not unique.

*Needs:* 1.3; Mathlib `zorn_subset_nonempty`, `Metric.dist_le_diam_of_mem`, `Metric.diam_nonneg`,
`convexHull_diam`, `Metric.isCompact_of_isClosed_isBounded`.

### 1.5 Concentric insphere and circumsphere

Prove `HasConstantWidth.exists_circumball_inball`: let `E` be nontrivial and finite-dimensional
and `K` nonempty, compact, convex, of constant width `w`. There are `c ∈ E` and `R ∈ ℝ` with
`K ⊆ closedBall c R`, `closedBall c (w − R) ⊆ K`, `R ≤ R'` whenever `K ⊆ closedBall c' R'`, and
`r ≤ w − R` whenever `closedBall c' r ⊆ K`. So the inradius `r` and the circumradius `R` satisfy
`r + R = w`, with a common centre.

(Proved here.) *Route.* Let `f(c') = max over x ∈ K of ‖x − c'‖`, which is `1`-Lipschitz and tends
to infinity; it attains its minimum `R` at some `c` (`Continuous.exists_forall_le`), which gives
the first and third clauses. By MeanWidthAndCauchyFormulas 1.2, `diam K = w`, and
`R ≤ f(x₀) ≤ w` for any `x₀ ∈ K`.

1. *Inner ball.* If `‖z − c‖ ≤ w − R`, then `‖z − x‖ ≤ (w − R) + R = w` for every `x ∈ K`, so
   `z ∈ K` by (c) of 1.3.
2. *No larger ball.* Let `closedBall c' r ⊆ K`; if `r < 0`, then `r < 0 ≤ w − R`. Otherwise pick
   `x ∈ K` with `‖x − c'‖ = f(c') ≥ R`. If `x = c'`, then `R = 0`, `K = {c}`, `w = 0`, and the
   ball `closedBall c' r ∋ c'` inside `K` forces `r = 0`. Otherwise
   `q = c' + r (c' − x) / ‖c' − x‖` lies in `closedBall c' r ⊆ K` and
   `‖q − x‖ = ‖c' − x‖ + r ≥ R + r`, while `‖q − x‖ ≤ diam K = w`.

**Checks.**
- The Reuleaux triangle of width `w` (2.1, with `ρ = w/√3`) has circumradius `w/√3` about `0`
  (the vertices) and inradius `w − w/√3` about `0`: the point of the arc about the vertex `ρ`
  at angle `φ` has squared distance `ρ² + w² + 2ρw cos φ` from `0`, equal to `ρ²` at the ends
  `φ = 5π/6, 7π/6` and `(w − ρ)²` at `φ = π`. The disc of diameter `w` has `R = r = w/2`.
- Nontriviality is needed: in the zero space, `K = {0}` has every width, say `w = −1`; then
  `R = 0` and the ball `closedBall 0 0 = {0} ⊆ K` has radius `0 > w − R = −1`.
- Constant width is needed: the square `[−1, 1]²` has `R = √2` and `r = 1`, but its widths range
  over `[2, 2√2]`.

*Needs:* 1.3; MeanWidthAndCauchyFormulas 1.2 (`widthFunction_spec`); Mathlib
`Continuous.exists_forall_le`, `Metric.dist_le_diam_of_mem`.

### Examples

- Uniqueness of support points: if `x`, `x'` are support points in a unit direction `u` and `y` is
  one in the direction `−u` (it exists by MeanWidthAndCauchyFormulas 1.1), then 1.1 gives
  `x − y = w u = x' − y`, so `x = x'`: each unit direction has exactly one support point `x_u`.
- For `w ≥ 0` the ball `closedBall c (w/2)` has constant width `w`: in a unit direction `u` the
  greatest value of `⟪·, u⟫` on it is `⟪c, u⟫ + w/2`, at `c + (w/2) u`.
- With Jung's theorem (`R ≤ w √(n / (2(n + 1)))` in dimension `n ≥ 1`; see Scope), 1.5 gives
  `r ≥ w (1 − √(n / (2(n + 1))))` for a nonempty compact convex `K` of constant width `w`.

### Dependencies

1.1: MeanWidthAndCauchyFormulas 1.1, 1.2; Mathlib. 1.2: 1.1, MeanWidthAndCauchyFormulas 1.1,
Mathlib. 1.3: MeanWidthAndCauchyFormulas 1.1, 1.2, Mathlib. 1.4: 1.3, Mathlib. 1.5: 1.3,
MeanWidthAndCauchyFormulas 1.2, Mathlib. Examples: 1.1, 1.5, MeanWidthAndCauchyFormulas 1.1.

## Layer 2: Reuleaux polygons and the Blaschke–Lebesgue theorem

### 2.1 Regular Reuleaux polygons

Prove `reuleauxPolygon_spec`: for odd `n ≥ 3` and `w ≥ 0`, `reuleauxPolygon n w` is a nonempty
compact convex set of constant width `w`.

(Proved here; Hynd, Example 2.10, p. 9, gives the support function for `w = 1`, and the
introduction, p. 2, the argument for the triangle.) *Route.* Write `n = 2m + 1`,
`v_k = regularReuleauxVertex n w k` with indices modulo `n`, `θ_k = 2πk/n`. If `w = 0` all
vertices are `0` and the set is `{0}`, of width `0`. Let `w > 0`.

1. *Vertices.* `|v_j − v_k| = 2ρ sin(π d / n)` with `d = |j − k|`, at most
   `2ρ sin(πm/n) = 2ρ cos(π/(2n)) = w`, attained for `d = m, m + 1`. So every vertex lies in
   every disc, the set is nonempty, and it is compact and convex as a finite intersection of
   closed discs (`isClosed_biInter`, `convex_iInter`, `convex_closedBall`).
2. *Directions.* Let `a_k`, `b_k` be the unit vectors from `v_k` to `v_{k+m}` and `v_{k+m+1}`, at
   angles `θ_k + π/2 + πm/n` and `θ_k + π/2 + π(m+1)/n`, and `I_k` the closed arc of directions
   between them, of length `π/n`. The arcs `I_k` start at the angles `θ_k + π/2 + πm/n`, spaced
   `2π/n`, and `−I_k` starts at `θ_{k+m} + π/2 + πm/n + π/n`, so the `2n` arcs `±I_k` cover the
   circle. As `w_K(−u) = w_K(u)`, it suffices to treat `u ∈ I_k`.
3. *Width at most `w`.* `K ⊆ closedBall v_k w` gives `h_K(u) ≤ ⟪v_k, u⟫ + w`. For `x ∈ K`,
   `|x − v_{k+m}| ≤ w = |v_k − v_{k+m}|` expands to `⟪x − v_k, v_{k+m} − v_k⟫ ≥ |x − v_k|² / 2 ≥ 0`,
   and likewise for `v_{k+m+1}`; since `u = α a_k + β b_k` with `α, β ≥ 0`, `⟪x − v_k, u⟫ ≥ 0`,
   so `h_K(−u) ≤ −⟪v_k, u⟫`. Hence `w_K(u) ≤ w`.
4. *Width at least `w`.* The point `p = v_k + w u` lies on the arc `Γ` of the circle of radius `w`
   about `v_k` from `v_{k+m}` to `v_{k+m+1}`, of angle `π/n`. For `j ≠ k`, with
   `d = |v_j − v_k| ∈ (0, w]`, the points of that circle in `closedBall v_j w` form the closed arc
   of half-angle `arccos(d / (2w)) ∈ [π/3, π/2)` about the direction of `v_j − v_k`, of length at
   most `π`; it contains both ends of `Γ` (step 1), and, being shorter than the long arc between
   them (length `2π − π/n > π`), it contains `Γ`. For `j = k` the whole circle lies in the disc.
   So `p ∈ K`, and `w_K(u) ≥ ⟪p − v_k, u⟫ = w`.

**Checks.**
- `n = 3`: `ρ = w/√3`, the vertices form an equilateral triangle of side `w`, and the set is the
  Reuleaux triangle of width `w`.
- Oddness is needed: for `n = 4` and `w = 1`, `ρ² = 1 − √2/2`; the set is symmetric under both
  coordinate reflections and the diagonal reflection, its width along `(1, 0)` is
  `2 − 2√(1 − √2/2) ≈ 0.9176` and along `(1, 1)/√2` it is `√(4 − 2√2) ≈ 1.0824`.
- `n ≥ 3` is needed: `n = 1` gives `cos(π/2) = 0`, so `ρ = 0` (real division) and the set is the
  disc of radius `w` about `0`, of width `2w`.
- `w ≥ 0` is needed: for `w < 0` every disc is empty.

*Needs:* Mathlib `isClosed_biInter`, `convex_iInter`, `convex_closedBall`, `norm_sub_sq_real`.

### 2.2 The area of a regular Reuleaux polygon

Prove `volume_reuleauxPolygon`: for odd `n ≥ 3` and `w ≥ 0`, the area of `reuleauxPolygon n w` is
`(w² / 2)(π − n tan(π/(2n)))`; for `n = 3` this is `(π − √3) w² / 2`.

(Hynd, Example 2.19, p. 13, for `w = 1`, computed from the support function: the value
`(π/2)(1 − (N/π)(1 − cos(π/N)) / sin(π/N))`, which is the same since
`(1 − cos x) / sin x = tan(x/2)`.) *Route.* With the notation of 2.1 and `w > 0` (for `w = 0` both
sides are `0`), `K` is the union of the convex polygon `P` with vertices `v_k` and the `n`
circular segments `S_k = closedBall v_k w ∩ H_k`, where `H_k` is the closed half-plane beyond the
edge `[v_{k+m}, v_{k+m+1}]` of `P`. Indeed `P ⊆ K` (step 1 of 2.1 and convexity), `S_k ⊆ K`
(`S_k` is the convex hull of the arc `Γ` of 2.1 step 4, which lies in `K`), and a point of
`K \ P` lies beyond some edge, hence in the corresponding `S_k`. The segment `S_k` lies over its
edge (its angle `π/n` is less than `π`), so the pieces meet only in segments, which are null
(`Measure.addHaar_affineSubspace`). `P` is the union of `n` isosceles triangles with apex `0`,
legs `ρ` and apex angle `2π/n`, each of area `(ρ²/2) sin(2π/n)`, and `S_k` has area
`(w²/2)(π/n − sin(π/n))`, a sector minus a triangle. Both are integrals of regions between graphs
after a rotation (`volume_regionBetween_eq_integral`, `LinearIsometryEquiv.measurePreserving`).
With `ρ² = w² / (4 cos²(π/(2n)))`, `sin(2π/n) = 2 sin(π/n) cos(π/n)` and
`1 + cos(π/n) = 2 cos²(π/(2n))`, the total is
`(w²/2)(π − n sin(π/n) / (1 + cos(π/n))) = (w²/2)(π − n tan(π/(2n)))`.

**Checks.**
- `n = 3`: `3 tan(π/6) = √3`. `n = 5`: `5 tan(π/10) = √(25 − 10√5)`.
- The values `n tan(π/(2n))` for `n = 3, 5, 7, 9` are `1.7321, 1.6246, 1.5977, 1.5869` and
  decrease to `π/2`, so the areas increase to `π w² / 4`, the area of the disc of diameter `w`.
- `w ≥ 0` is needed: for `w < 0` the set is empty and the formula gives a positive value.

*Needs:* 2.1; Mathlib `Measure.addHaar_affineSubspace`, `volume_regionBetween_eq_integral`,
`LinearIsometryEquiv.measurePreserving`, `Real.sin_two_mul`, `Real.tan_eq_sin_div_cos`.

### 2.3 The Blaschke–Lebesgue theorem

Prove `volume_reuleauxPolygon_three_le`: if `K ⊆ ℂ` is nonempty, compact, convex, of constant
width `w`, then `volume (reuleauxPolygon 3 w) ≤ volume K`.

(Blaschke 1915, Lebesgue 1914; Hynd, §3, proof of the Blaschke–Lebesgue theorem, pp. 19–21, for
width `1`.) *Route.* `w ≥ 0` because widths are nonnegative (MeanWidthAndCauchyFormulas 1.2). If
`w = 0`, `K` is a point and the Reuleaux triangle is `{0}`, both of area `0`. For `w > 0`,
replace `K` by `w⁻¹ K`, of constant width `1`; areas scale by `w²` (`Measure.addHaar_smul`) and
`reuleauxPolygon 3 w = w • reuleauxPolygon 3 1`. For width `1`, Hynd's argument runs as follows.

1. The support function `h(θ) = h_K(e^{iθ})` satisfies `h(θ) + h(θ + π) = 1`, is `C¹` with
   Lipschitz derivative, and `0 ≤ h″ + h ≤ 1` almost everywhere (Proposition 2.5, p. 8); the area
   is `(1/2) ∫₀^{2π} (h² − h′²) dθ` (Proposition 2.17 and Remark 2.18, pp. 12–13). Hynd derives
   the area formula from Green's theorem for the Lipschitz parametrization of the boundary by
   support points (proof of Proposition 2.17); an implementer has to supply that step for
   `volume`.
2. Every constant-width set is approximated by Reuleaux polygons of width `1` (finitely many arcs
   of radius `1`) with support functions and their derivatives uniformly within `ε`
   (Proposition 3.1, p. 13), so by step 1 their areas are within `O(ε)` of that of `K`.
3. A Reuleaux polygon with `N > 3` arcs is replaced by one with `N − 2` arcs and no larger area
   (Lemmas 3.2 and 3.3, pp. 17–18, and the proof, pp. 19–21), so the Reuleaux triangle has the
   least area among Reuleaux polygons; letting `ε → 0` gives the theorem.

**Checks.**
- Discs: `π w²/4 ≥ (π − √3) w²/2` because `π < 2√3 ≈ 3.464` (Mathlib `Real.pi_lt_d2`).
- Reuleaux polygons: by 2.2 the regular Reuleaux pentagon of width `1` has area
  `(π − √(25 − 10√5))/2 ≈ 0.7585 > (π − √3)/2 ≈ 0.7048`.
- Convexity is needed: the boundary of the Reuleaux triangle (the frontier of a convex set with
  interior points) is compact, has the same widths, and has area `0`.

*Needs:* MeanWidthAndCauchyFormulas 1.2; Mathlib `Measure.addHaar_smul`; Hynd, §§2–3 (as cited).

### Examples

- The upper bound: by MeanWidthAndCauchyFormulas 1.2, `diam K = w`, so Tau Ceti's isodiametric
  inequality `TauCeti.volume_le_volume_closedBall_diam_div_two` gives `volume K ≤ π w² / 4`
  (`Complex.volume_closedBall`), with equality only for discs of radius `w/2`
  (`TauCeti.volume_eq_volume_closedBall_diam_div_two_iff_exists_eq`). With 2.3, every plane set of
  constant width `w` has area in `[(π − √3) w²/2, π w²/4]`.
- Barbier's theorem (MeanWidthAndCauchyFormulas 4.4) gives the regular Reuleaux `n`-gon of width
  `w` the perimeter `π w`: `n` arcs of radius `w` and angle `π/n`.

### Dependencies

2.1: Mathlib. 2.2: 2.1, Mathlib. 2.3: MeanWidthAndCauchyFormulas 1.2, Mathlib, Hynd. Examples:
MeanWidthAndCauchyFormulas 1.2 and 4.4, Tau Ceti.

## Scope and ownership

Owned here: the predicate of constant width on top of the width function, its support-point
calculus, strict convexity, the four characterizations, completion, the concentric balls, the
regular Reuleaux polygons with their width and area, and the Blaschke–Lebesgue inequality.

Left to other roadmaps and the libraries:
- MeanWidthAndCauchyFormulas owns the support function and the width (§§1.1–1.2, copied verbatim
  in `Suggested.lean`), their calculus, and Barbier's theorem (§4.4); none of these is restated.
  ConvexAnalysisAndDuality §2.1 owns `supportFunction` (copied verbatim).
- The pinned Tau Ceti proves the isodiametric inequality with its equality case, which is the
  upper area bound for constant width (Examples of Layer 2).
- The intrinsic volumes, Steiner's formula and Kubota's formulas of convex bodies are not treated
  here; no constant-width statement of that theory is used.

Not treated: the equality case of the Blaschke–Lebesgue theorem (only Reuleaux triangles), the
approximation of plane constant-width sets by Reuleaux polygons as a statement of its own, bodies
of constant width in dimension `3` and the open minimal-volume problem there, sets of
constant width in normed spaces, Jung's theorem, Borsuk's problem, and universal covers.

**Prior formalization.** Two public Lean collections and one benchmark statement contain
neighbouring material; none states a theorem of this roadmap.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; Apache-2.0 with a
  notice restricting use for model training; read at commit dfe9b203c). In
  `WantedExt/Geometry/LebesgueUniversalCoveringConstantWanted.lean` it defines a planar directional
  width as `sSup − sInf` of `⟪u, x⟫` over `K` and a predicate for nonempty compact convex plane
  sets of constant width `1`, used only to state, as a wanted (unproved) entry, Vrećica's
  reduction of the Lebesgue universal-cover problem to sets of constant width.
  `MathlibExt/Geometry/Euclidean/Jung.lean` proves Jung's theorem (`jung`: a bounded set in
  `ℝⁿ`, `n ≥ 1`, lies in a closed ball of radius `√(n / (2(n + 1))) diam`), which combines with 1.5
  as in the Examples of Layer 1; `MathlibExt/Geometry/LebesgueUniversalCovering*.lean` prove
  bounds for the universal-cover constant. No support points, characterization, completion,
  Reuleaux polygon or Blaschke–Lebesgue statement is there.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit 9f6270bf). In
  `LeanPool/NandakumarRamanaRao/NRR/Geometry/ConvexBody/` (author Arseniy Akopyan) it defines the
  support and width functions of Mathlib's `ConvexBody` with their elementary properties
  (`Width.lean`, `WidthIdentities.lean`) and a planar perimeter by Cauchy's formula
  (`PlanarPerimeter.lean`); there is no constant-width notion. Its
  `LeanPool/KLS/FunctionalInequalities/Analysis/Hausdorff/Isodiametric.lean` proves the
  isodiametric inequality (`isodiametric`, a bounded set in a finite-dimensional inner product
  space), the upper area bound of the Examples of Layer 2, which cite Tau Ceti's version.
- The MathArena ArXivLean benchmark (June 2026 release, problem 5, from A. Nishioka,
  arXiv:2606.01754) states, with `sorry`, the lower bound `volume K ≥ (4π/33) d³` for a compact
  convex body with interior points and constant width `d` in `EuclideanSpace ℝ (Fin 3)`, width
  written as `sSup − sInf` of `⟪u, x⟫` over `K`; the Maestro paper (arXiv:2610.25920) reports a
  machine-found Lean proof of it (Appendix D.3; the files are listed, not published).
  Bodies of constant width in dimension `3` are not treated here.

An implementer may reuse Jung's theorem from atlas-lean for the corollary in the Examples of
Layer 1; the definitions here are those of MeanWidthAndCauchyFormulas, not of any of these
developments.

## Exact supplier contracts

### From Mathlib

- Inner products and norms: `real_inner_le_norm`, `inner_eq_norm_mul_iff_real` (equality in
  Cauchy–Schwarz), `norm_add_sq_real`, `norm_sub_sq_real`, `InnerProductSpace.toDual`.
- Metric: `Metric.dist_le_diam_of_mem` (bounded set), `Metric.diam_le_of_forall_dist_le`
  (nonnegative bound), `Metric.diam_nonneg`, `Metric.isCompact_of_isClosed_isBounded` (proper
  space), `IsCompact.exists_isMinOn`, `Continuous.exists_forall_le` (tends to infinity along
  cocompact), `isClosed_biInter`.
- Convexity and separation: `geometric_hahn_banach_point_closed` (closed convex set, point
  outside), `geometric_hahn_banach_open_point` (open convex set, point outside),
  `Convex.interior_nonempty_iff_affineSpan_eq_top` (finite dimension),
  `Convex.closure_interior_eq_closure_of_nonempty_interior`, `convexHull_min`, `convexHull_diam`,
  `convex_closedBall`, `convex_iInter`.
- Order: `zorn_subset_nonempty`.
- Measure: `Measure.addHaar_smul`, `Measure.addHaar_affineSubspace` (proper affine subspace),
  `volume_regionBetween_eq_integral` (integrable bounds, measurable base),
  `LinearIsometryEquiv.measurePreserving`, `Complex.volume_closedBall`.
- Trigonometry: `Real.sin_two_mul`, `Real.tan_eq_sin_div_cos`, `Real.pi_lt_d2`.

### From Tau Ceti

- `TauCeti.volume_le_volume_closedBall_diam_div_two` (bounded set) and
  `TauCeti.volume_eq_volume_closedBall_diam_div_two_iff_exists_eq` (closed, bounded, nonempty), in
  `TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean`; Examples of Layer 2 only.

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

- §1.1 `realSupportFunction` (definition, copied verbatim) and `realSupportFunction_spec`: for
  nonempty compact `K`, `h_K(u)` is the greatest value of `⟪x, u⟫` on `K`.
- §1.2 `widthFunction` (definition, copied verbatim) and `widthFunction_spec`: for nontrivial `E`
  and nonempty compact `K`, `w_K = h_{K−K}`, `w_K ≥ 0`, and `diam K` is the greatest width over
  the unit sphere.
- §4.4 `euclideanHausdorffMeasure_frontier_eq_of_constant_width` (Barbier), in an Example only.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §2.1 `supportFunction` (definition, copied verbatim through MeanWidthAndCauchyFormulas). No
  theorem of that roadmap is used.

## References

- R. Hynd, *The Blaschke–Lebesgue theorem revisited*, arXiv:2303.04359v2 (2024): Proposition 2.5,
  p. 8; Example 2.10, p. 9; Proposition 2.14, p. 11; Proposition 2.17 and Remark 2.18,
  pp. 12–13; Example 2.19, p. 13; Proposition 3.1, p. 13; Lemmas 3.2–3.3, pp. 17–18; proof of
  the Blaschke–Lebesgue theorem, pp. 19–21.
- E. M. Harrell II, *A direct proof of a theorem of Blaschke and Lebesgue*, arXiv:math/0009137v1
  (2000), Corollary 2, p. 6 (a variational proof).
- W. Blaschke, *Konvexe Bereiche gegebener konstanter Breite und kleinsten Inhalts*, Math. Ann.
  76 (1915) 504–513.
- H. Lebesgue, *Sur le problème des isopérimètres et sur les domaines de largeur constante*,
  Bull. Soc. Math. France C. R. 7 (1914) 72–76.
