# Roadmap: bodies of constant width

**Summary.** A compact convex set `K` in a Euclidean space has constant width `w` when every two
parallel supporting hyperplanes of `K` are `w` apart: its width `h_K(u) + h_K(−u)` is `w` for
every unit vector `u`, where `h_K(u)` is the largest value of `⟪x, u⟫` on `K`. Discs and the
Reuleaux triangle are the standard examples. This roadmap builds the theory of these bodies in a
finite-dimensional real inner product space, and the extremal theory in the plane. The bodies
are nonempty and compact throughout, and convex where needed. The headline theorems:

- **Characterizations.** In a nontrivial finite-dimensional space, a nonempty compact convex `K`
  has constant width `w` if and only if `K − K` is the closed ball of radius `w` about `0`, if and
  only if `K` is the intersection of the closed balls of radius `w` centred at its points, if and
  only if `K` has diameter at most `w` and every point outside `K` is farther than `w` from some
  point of `K`.
- **Completion.** Every bounded set of diameter at most `w` lies in a nonempty compact convex set
  of constant width `w`.
- **Concentric balls.** For a nonempty compact convex `K` of constant width `w` in a nontrivial
  finite-dimensional space,
  the centre `c` of a smallest ball containing `K`, of radius `R`, is also the centre of a ball of
  radius `w − R` inside `K`, and no larger ball fits inside `K`.
- **Blaschke–Lebesgue.** A nonempty compact convex plane set of constant width `w` has area at
  least `(π − √3) w² / 2`, the area of the Reuleaux triangle of width `w`.

Along the way: support points in opposite unit directions satisfy `x_u − x_{−u} = w u`, and
`‖x_u − x_v‖ ≤ w ‖u − v‖`; for `w > 0` the body is strictly convex; the regular Reuleaux
`n`-gon (`n ≥ 3` odd) has area `(w² / 2)(π − n tan(π / (2n)))`; the support function of a
nonempty compact plane set of constant width `w` is `C¹` with Lipschitz derivative, and
conversely a `C¹` function `h` with Lipschitz derivative, `h(θ + π) + h(θ) = w` and `h″ + h ≥ 0`
almost everywhere is such a support function; and every nonempty compact convex plane set of
constant width `w` is arbitrarily close to a Reuleaux polygon of width `w` (finitely many discs
of radius `w`), among which the Reuleaux triangle has the least area.

The support function and the width are Tau Ceti's, whose calculus there (support points exist,
the diameter is the greatest width) gives the support-point bounds of 1.1 directly.
MeanWidthAndCauchyFormulas proves Barbier's theorem for these bodies and leaves the
Blaschke–Lebesgue theorem to this roadmap. The upper bound `π w² / 4`, attained only by discs, is
Tau Ceti's isodiametric inequality.

Layer 1 is the theory in any dimension: support points (1.1, not a target), strict convexity
(1.2), the characterizations (1.3), completion (1.4) and the concentric balls (1.5). Layer 2 is
the plane: regular Reuleaux polygons (2.1, 2.2), the Blaschke–Lebesgue theorem (2.3), and its
inputs (2.4–2.7).

## Conventions

- `E` is a real inner product space with inner product `⟪x, u⟫`; from 1.2 on it is
  finite-dimensional. Sets are added pointwise, `K − K = {x − y | x, y ∈ K}`.
- **Support function and width.** `Set.realSupportFunction K u`, written `h_K(u)`, and
  `Set.widthFunction K u = h_K(u) + h_K(−u)`, written `w_K(u)`, are the pinned Tau Ceti's
  (`TauCeti/Analysis/Convex/SupportFunction.lean`, `TauCeti/Analysis/Convex/Width.lean`), built on
  its `TauCeti.supportFunction` for the inner product pairing. `h_K(u)` is the real value of the
  supremum of `⟪x, u⟫` over `K`; it is `0` for the empty set and in directions where `K` is
  unbounded, so the statements assume `K` nonempty and compact.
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
- **Angular support function.** `angularSupportFunction K θ = h_K(e^{iθ})`, written `h(θ)` when
  `K` is fixed; `u(θ) = e^{iθ}` and `u′(θ) = i e^{iθ}`. Derivatives are Mathlib's `deriv` (`0`
  where the function is not differentiable), so `h″ = deriv (deriv h)`.
- **Reuleaux polygon.** `IsReuleauxPolygon P w` says that `P ⊆ ℂ` is nonempty, has constant
  width `w`, and is `⋂ v ∈ V, closedBall v w` for a nonempty finite set `V`. Its boundary lies
  in the finitely many circles of radius `w` about the points of `V`, so it consists of finitely
  many arcs of radius `w`; for `w = 1` it is a Reuleaux polygon in the sense of Hynd, p. 2. A
  point is the Reuleaux polygon of width `0`, and there is none of width `w < 0` (the discs are
  empty). Without nonemptiness, `closedBall 0 0 ∩ closedBall 1 0 = ∅` would be one of width `0`.
- **Hausdorff distance.** `hausdorffDist` is Mathlib's `Metric.hausdorffDist`.

## Layer 1: bodies of constant width in a Euclidean space

### 1.1 Support points and double normals

`HasConstantWidth.supportPoint_spec`: let `K ⊆ E` be nonempty, compact, of constant width `w`.
Then for all unit vectors `u`, `v`:

- if `x ∈ K` is a support point in the direction `u` and `y ∈ K` one in the direction `−u`, then
  `x − y = w u`;
- if `x` and `y` are support points in the directions `u` and `v`, then `‖x − y‖ ≤ w ‖u − v‖`.

This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it from Tau Ceti's
`IsCompact.isGreatest_widthFunction_sphere` and `IsCompact.isGreatest_realSupportFunction`, by the
argument below. (For plane sets of width `1` the last bound appears in the weaker form
`|γ(θ₁) − γ(θ₂)| ≤ |θ₁ − θ₂|` in Hynd, Proposition 2.14 (v), p. 11.) *Route.* If a unit vector
exists, `E` is nontrivial and `IsCompact.isGreatest_widthFunction_sphere` says that `diam K` is
the greatest width over the unit sphere, so `diam K = w`; otherwise every clause is vacuous.
Support points exist by `IsCompact.isGreatest_realSupportFunction` (the greatest value is
attained).

1. *Double normals.* For `x`, `y` as in the first clause,
   `⟪x − y, u⟫ = h_K(u) + h_K(−u) = w`, while `⟪x − y, u⟫ ≤ ‖x − y‖ ≤ diam K = w`
   (`real_inner_le_norm`, `Metric.dist_le_diam_of_mem`). So
   `‖x − y − w u‖² = ‖x − y‖² − 2w ⟪x − y, u⟫ + w² ≤ w² − 2w² + w² = 0` (`norm_sub_sq_real`),
   and `x − y = w u`.
2. *Lipschitz bound.* Let `x' = x − w u` and `y' = y − w v`. A support point in the direction `−u`
   exists, and by step 1 it equals `x − w u`, so `x' ∈ K`; likewise `y' ∈ K`. Since `x, y' ∈ K`,
   `‖x − y + w v‖ = ‖x − y'‖ ≤ w`, which expands (`norm_add_sq_real`, `‖v‖ = 1`) to
   `‖x − y‖² + 2w ⟪x − y, v⟫ ≤ 0`; likewise `‖y − x'‖ ≤ w` gives `‖x − y‖² − 2w ⟪x − y, u⟫ ≤ 0`.
   Adding, `‖x − y‖² ≤ w ⟪x − y, u − v⟫ ≤ w ‖x − y‖ ‖u − v‖`, and dividing by `‖x − y‖`
   (when it is not `0`) gives the claim; when it is `0`, the claim is `0 ≤ w ‖u − v‖`, and
   `w = w_K(u) ≥ 0` by `Set.widthFunction_nonneg`.

**Checks.**
- The disc of radius `w/2` about `c` in the plane has `x_u = c + (w/2) u`, so
  `‖x_u − x_v‖ = (w/2) ‖u − v‖`. The Reuleaux triangle of 2.1 attains the constant `w`: for `u`, `v`
  in the arc of directions of one vertex `p` (see the route of 2.1) the support points are
  `p + w u` and `p + w v`, at distance exactly `w ‖u − v‖`.
- Constant width is needed: in the square `[0, 1]²`, `(1, 1)` is a support point in the direction
  `(0, 1)` and `(0, 0)` one in the direction `(0, −1)`, and their difference `(1, 1)` is not a
  multiple of `(0, 1)`.

*Needs:* Tau Ceti `IsCompact.isGreatest_realSupportFunction`,
`IsCompact.isGreatest_widthFunction_sphere`, `Set.widthFunction_nonneg`; Mathlib
`real_inner_le_norm`, `Metric.dist_le_diam_of_mem`, `norm_add_sq_real`, `norm_sub_sq_real`.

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

*Needs:* 1.1; Tau Ceti `IsCompact.isGreatest_realSupportFunction`; Mathlib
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
(`IsCompact.isGreatest_realSupportFunction`) scales by `c`. Second, *separation*: if `S` is
closed and convex and `z ∉ S`, then `geometric_hahn_banach_point_closed` and
`InnerProductSpace.toDual` give a unit vector `u` with `⟪z, u⟫ > ⟪s, u⟫` for all `s ∈ S`.

1. *(a) ⇒ (b).* `K − K` is compact (the image of `K ×ˢ K` under subtraction), convex and
   nonempty. By `Set.widthFunction_eq_realSupportFunction_sub`, `h_{K−K}(u) = w_K(u)`, which is
   `w ‖u‖` for every
   `u` by (a) and homogeneity (and `0` at `u = 0`). If `z ∈ K − K` and `‖z‖ > w`, then
   `u = z / ‖z‖` gives `⟪z, u⟫ = ‖z‖ > w = h_{K−K}(u)`, impossible. If `‖z‖ ≤ w` and `z ∉ K − K`,
   separation gives a unit `u` with `⟪z, u⟫ > h_{K−K}(u) = w ≥ ‖z‖`, impossible.
2. *(b) ⇒ (a).* The ball `closedBall 0 w` is nonempty, so `w ≥ 0`, and its greatest value of
   `⟪·, u⟫` is `w` for a unit `u` (at `w u`). So `w_K(u) = h_{K−K}(u) = w`.
3. *(a) ⇒ (c).* By `IsCompact.isGreatest_widthFunction_sphere` (the diameter is the greatest
   width), `diam K = w`, so `K ⊆ closedBall x w` for every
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
   `u` (`IsCompact.isGreatest_widthFunction_sphere`). If `w = 0`, (c) makes `K` a single point, of
   width `0`. Let `w > 0`, fix a unit `u`, and let `l ∈ K` minimize `⟪·, u⟫`
   (`IsCompact.exists_isMinOn`), so `⟪l, u⟫ = −h_K(−u)`. It suffices to show `p = l + w u ∈ K`,
   since then `w_K(u) ≥ ⟪p, u⟫ − ⟪l, u⟫ = w`. By (c) this means `‖y − p‖ ≤ w` for every `y ∈ K`.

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

*Needs:* Tau Ceti `IsCompact.isGreatest_realSupportFunction`,
`Set.widthFunction_eq_realSupportFunction_sub`, `IsCompact.isGreatest_widthFunction_sphere`;
Mathlib `geometric_hahn_banach_point_closed`, `InnerProductSpace.toDual`,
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
the first and third clauses. By `IsCompact.isGreatest_widthFunction_sphere`, `diam K = w`, and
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

*Needs:* 1.3; Tau Ceti `IsCompact.isGreatest_widthFunction_sphere`; Mathlib
`Continuous.exists_forall_le`, `Metric.dist_le_diam_of_mem`.

### Examples

- Uniqueness of support points: if `x`, `x'` are support points in a unit direction `u` and `y` is
  one in the direction `−u` (it exists by `IsCompact.isGreatest_realSupportFunction`), then 1.1
  gives `x − y = w u = x' − y`, so `x = x'`: each unit direction has exactly one support point
  `x_u`.
- For `w ≥ 0` the ball `closedBall c (w/2)` has constant width `w`: in a unit direction `u` the
  greatest value of `⟪·, u⟫` on it is `⟪c, u⟫ + w/2`, at `c + (w/2) u`.
- Let `E` have dimension `n ≥ 1`, `K` be nonempty, compact, convex, of constant width `w`, and
  `ρ = w √(n / (2(n + 1)))`. Jung's theorem for finite sets, Tau Ceti's
  `TauCeti.exists_mem_convexHull_dist_le_mul_sqrt_finrank`
  (`TauCeti/Analysis/InnerProductSpace/Jung.lean`), puts a nonempty finite set whose points are
  pairwise at most `δ` apart within `δ √(n / (2(n + 1)))` of one point. It extends to `K`: the
  points of a nonempty finite `F ⊆ K` are pairwise at most `diam K = w` apart, so some point lies
  within `ρ` of every point of `F`, that is, the compact balls
  `closedBall x ρ`, `x ∈ K`, have the finite intersection property; a point `c` common to all of
  them gives `K ⊆ closedBall c ρ`. So `R ≤ ρ` in 1.5, and `closedBall c' (w − ρ) ⊆ K` for the
  centre `c'` of 1.5: the inradius is at least `w (1 − √(n / (2(n + 1))))`.

### Dependencies

1.1: Tau Ceti, Mathlib. 1.2: 1.1, Tau Ceti, Mathlib. 1.3: Tau Ceti, Mathlib. 1.4: 1.3, Mathlib.
1.5: 1.3, Tau Ceti, Mathlib. Examples: 1.1, 1.5, Tau Ceti.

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
(`MeasureTheory.Measure.addHaar_affineSubspace`). `P` is the union of `n` isosceles triangles with
apex `0`, legs `ρ` and apex angle `2π/n`, each of area `(ρ²/2) sin(2π/n)`, and `S_k` has area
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

*Needs:* 2.1; Mathlib `MeasureTheory.Measure.addHaar_affineSubspace`,
`volume_regionBetween_eq_integral`,
`LinearIsometryEquiv.measurePreserving`, `Real.sin_two_mul`, `Real.tan_eq_sin_div_cos`.

### 2.3 The Blaschke–Lebesgue theorem

Prove `volume_reuleauxPolygon_three_le`: if `K ⊆ ℂ` is nonempty, compact, convex, of constant
width `w`, then `volume (reuleauxPolygon 3 w) ≤ volume K`.

(Blaschke 1915, Lebesgue 1914; the reduction to Reuleaux polygons is that of Hynd, §3, proof of
the Blaschke–Lebesgue theorem, p. 19, where the area formula of Hynd, Proposition 2.17, is used
instead of the limit below.) *Route.* Let `ε > 0`. By 2.6 there is a Reuleaux polygon `P` of
width `w` with `hausdorffDist P K ≤ ε`. Both sets are nonempty and bounded, so their Hausdorff
edistance is finite (`Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded`), and every `x ∈ P`
has `infDist x K ≤ ε` (`Metric.infDist_le_hausdorffDist_of_mem`); as `K` is compact, some
`y ∈ K` has `dist x y ≤ ε` (`IsCompact.exists_infDist_eq_dist`), so
`P ⊆ cthickening ε K` (`Metric.mem_cthickening_of_dist_le`). By 2.7,
`volume (reuleauxPolygon 3 w) ≤ volume P ≤ volume (cthickening ε K)`. As `ε → 0`,
`volume (cthickening ε K) → volume K` (`tendsto_measure_cthickening_of_isCompact`), and the
inequality passes to the limit along `ε → 0⁺` (`ge_of_tendsto`).

**Checks.**
- Discs: `π w²/4 ≥ (π − √3) w²/2` because `π < 2√3 ≈ 3.464` (Mathlib `Real.pi_lt_d2`).
- Reuleaux polygons: by 2.2 the regular Reuleaux pentagon of width `1` has area
  `(π − √(25 − 10√5))/2 ≈ 0.7585 > (π − √3)/2 ≈ 0.7048`.
- Convexity is needed: the boundary of the Reuleaux triangle (the frontier of a convex set with
  interior points) is compact, has the same widths, and has area `0`.

*Needs:* 2.6, 2.7; Mathlib `Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded`,
`Metric.infDist_le_hausdorffDist_of_mem`, `IsCompact.exists_infDist_eq_dist`,
`Metric.mem_cthickening_of_dist_le`, `tendsto_measure_cthickening_of_isCompact`, `ge_of_tendsto`.

### 2.4 Regularity of the support function

Prove `HasConstantWidth.angularSupportFunction_regular`: let `K ⊆ ℂ` be nonempty, compact, of
constant width `w`, and `h = angularSupportFunction K`. Then

- `h(θ + π) + h(θ) = w` for all `θ`;
- `h` is `C¹`, and `h′(θ) = ⟪x, i e^{iθ}⟫` for every support point `x` of `K` in the direction
  `e^{iθ}`;
- `h′` is Lipschitz;
- `0 ≤ h″(θ) + h(θ) ≤ w` for almost every `θ`.

(Hynd, Lemma 2.4, p. 7, and Proposition 2.5, p. 8, for compact convex `K` and `w = 1`; the route
below does not use convexity.) *Route.* By `Set.widthFunction_nonneg`, `w ≥ 0`.

1. `e^{i(θ + π)} = −e^{iθ}`, so the first clause is the constant width at the unit vector
   `u(θ) = e^{iθ}`.
2. Each direction has a support point (`IsCompact.isGreatest_realSupportFunction`), and only one
   (Examples of Layer 1); call it `γ(θ)`. By 1.1, `‖γ(θ) − γ(φ)‖ ≤ w ‖u(θ) − u(φ)‖ ≤ w |θ − φ|`.
3. For `τ ≠ 0`, `h(θ + τ) ≥ ⟪γ(θ), u(θ + τ)⟫` and `h(θ) ≥ ⟪γ(θ + τ), u(θ)⟫`, with equality in
   `h(θ) = ⟪γ(θ), u(θ)⟫` and `h(θ + τ) = ⟪γ(θ + τ), u(θ + τ)⟫`. So the difference quotient
   `(h(θ + τ) − h(θ)) / τ` lies between `⟪γ(θ), (u(θ + τ) − u(θ)) / τ⟫` and
   `⟪γ(θ + τ), (u(θ + τ) − u(θ)) / τ⟫`, and both tend to `⟪γ(θ), u′(θ)⟫` by step 2. Hence
   `h′(θ) = ⟪γ(θ), u′(θ)⟫`, which is continuous, and `h` is `C¹` (`contDiff_one_iff_deriv`).
4. `h′(θ) − h′(φ) = ⟪γ(θ) − γ(φ), u′(θ)⟫ + ⟪γ(φ), u′(θ) − u′(φ)⟫`, of absolute value at most
   `(w + M) |θ − φ|` with `M` the largest norm of a point of `K`.
5. Fix `θ` at which `h′` is differentiable; this holds almost everywhere
   (`LipschitzWith.ae_differentiableAt_real`). Put `g(φ) = h(φ) − ⟪γ(θ), u(φ)⟫ ≥ 0`. Then
   `g(θ) = g′(θ) = 0`, `g′` is differentiable at `θ`, and `g″(θ) = h″(θ) + h(θ)` since
   `u″ = −u`. If `g″(θ) < 0`, then `g′(θ + τ) < 0 < g′(θ − τ)` for small `τ > 0`, and `g` would
   decrease from `g(θ) = 0` on `[θ, θ + τ]`, contradicting `g ≥ 0`. So `h″(θ) + h(θ) ≥ 0`.
   By the first clause, `h′(φ + π) = −h′(φ)` for all `φ`, so `h′` is differentiable at `θ + π`
   with `h″(θ + π) = −h″(θ)`, and
   `h″(θ) + h(θ) = w − (h″(θ + π) + h(θ + π)) ≤ w`.

**Checks.**
- Reuleaux triangle of width `1` (2.1, vertices `v_k = e^{2πik/3} / √3`): for
  `θ ∈ [−π/6, π/6]` the support point is `v_0`, `h(θ) = cos(θ) / √3` and `h″ + h = 0`; for
  `θ ∈ [π/6, π/2]` it is `v_2 + u(θ)`, `h(θ) = 1 + ⟪v_2, u(θ)⟫` and `h″ + h = 1`, so both bounds
  are attained. At `θ = π/6` both formulas give `h = 1/2` and `h′ = −1/(2√3)`. Also
  `h(0) + h(π) = 1/√3 + (1 − 1/√3) = 1`.
- The constant width is needed: the square `[−1, 1]²` has `h(θ) = |cos θ| + |sin θ|`, whose
  one-sided derivatives at `0` are `−1` and `1`.
- A point `{p}` (`w = 0`) has `h(θ) = ⟪p, u(θ)⟫` and `h″ + h = 0`.

*Needs:* 1.1 and its Examples; Tau Ceti `IsCompact.isGreatest_realSupportFunction`,
`Set.widthFunction_nonneg`; Mathlib `contDiff_one_iff_deriv`,
`LipschitzWith.ae_differentiableAt_real`.

### 2.5 Support functions of constant width

Prove `hasConstantWidth_of_angularSupport`: let `h : ℝ → ℝ` be `C¹` with Lipschitz derivative,
`h(θ + π) + h(θ) = w` for all `θ`, and `h″(θ) + h(θ) ≥ 0` for almost every `θ`. Then
`K = {z | ⟪z, e^{iθ}⟫ ≤ h(θ) for all θ}` is nonempty, compact, convex, of constant width `w`,
and `angularSupportFunction K = h`.

(Hynd, Proposition 2.7, p. 8, for `w = 1`, proved there through the characterization of
Proposition 2.1 by mollification; the route below is direct.) *Route.* `h` is `2π`-periodic:
`h(θ + 2π) = w − h(θ + π) = h(θ)`.

1. Fix `θ`, put `p = h(θ) u(θ) + h′(θ) u′(θ)` and `f(φ) = h(φ) − ⟪p, u(φ)⟫`. Then `f` is `C¹`,
   `2π`-periodic, with Lipschitz derivative, `f(θ) = f′(θ) = 0`, and `f″ + f = h″ + h ≥ 0`
   almost everywhere, since `φ ↦ ⟪p, u(φ)⟫` is a combination of `cos` and `sin`.
2. For every `φ`, `f(φ) = ∫_θ^φ sin(φ − s) (f″(s) + f(s)) ds`. Indeed `f′` and `s ↦ sin(φ − s)`
   are Lipschitz, hence absolutely continuous on `[θ, φ]`
   (`LipschitzOnWith.absolutelyContinuousOnInterval`), and integrating by parts twice
   (`AbsolutelyContinuousOnInterval.integral_mul_deriv_eq_deriv_mul`), with `f(θ) = f′(θ) = 0`:
   `∫_θ^φ sin(φ − s) f″(s) ds = ∫_θ^φ cos(φ − s) f′(s) ds = f(φ) − ∫_θ^φ sin(φ − s) f(s) ds`.
3. For `φ ∈ [θ, θ + π]` the kernel `sin(φ − s)` is `≥ 0` on `[θ, φ]`, so `f(φ) ≥ 0`; for
   `φ ∈ [θ − π, θ]`, `f(φ) = ∫_φ^θ sin(s − φ) (f″(s) + f(s)) ds ≥ 0`. By periodicity `f ≥ 0`,
   that is `⟪p, u(φ)⟫ ≤ h(φ)` for all `φ`: `p ∈ K` and `⟪p, u(θ)⟫ = h(θ)`.
4. `K` is an intersection of closed half-planes, hence closed and convex, and nonempty by step 3.
   It is bounded: `z ≠ 0` is `‖z‖ u(φ)` with `φ = arg z`, and `‖z‖ = ⟪z, u(φ)⟫ ≤ max h`. So `K`
   is compact, and by step 3 the greatest value of `⟪·, u(θ)⟫` on `K` is `h(θ)`
   (`IsCompact.isGreatest_realSupportFunction`). Every unit vector is some `u(θ)`, and
   `−u(θ) = u(θ + π)`, so the width in that direction is `h(θ) + h(θ + π) = w`.

**Checks.**
- `h(θ) = w/2 + ⟪c, u(θ)⟫` with `w ≥ 0` has `h″ + h = w/2` and gives `K = closedBall c (w/2)`.
- `h″ + h ≥ 0` is needed: `h(θ) = 1/2 + cos(3θ)/4` is smooth with `h(θ + π) + h(θ) = 1`, and
  `h″ + h = 1/2 − 2 cos(3θ) < 0` near `0`. For `z ∈ K` the conditions at `θ = ±π/6`, where
  `h = 1/2`, add up to `2 Re z cos(π/6) ≤ 1`, so `Re z ≤ 1/√3 ≈ 0.577 < 3/4 = h(0)`: the support
  function of `K` is not `h`.
- `w = 0`: `h(θ) = ⟪p, u(θ)⟫` gives `K = {p}`.

*Needs:* Tau Ceti `IsCompact.isGreatest_realSupportFunction`; Mathlib
`LipschitzOnWith.absolutelyContinuousOnInterval`,
`AbsolutelyContinuousOnInterval.integral_mul_deriv_eq_deriv_mul`.

### 2.6 Approximation by Reuleaux polygons

Prove `HasConstantWidth.exists_isReuleauxPolygon_hausdorffDist_le`: if `K ⊆ ℂ` is nonempty,
compact, convex, of constant width `w`, and `ε > 0`, then some Reuleaux polygon `P` of width `w`
has `hausdorffDist P K ≤ ε`.

(Hynd, Proposition 3.1, pp. 13–16, for `w = 1`, with support functions within `ε`; Hynd
attributes it to Blaschke.) *Route.* By `Set.widthFunction_nonneg` and
`IsCompact.isGreatest_widthFunction_sphere`, `w ≥ 0` and `diam K = w`. If `w = 0`, `K = {p}` is
itself a Reuleaux polygon (`V = {p}`). Let `w > 0`.

1. *Support functions bound the Hausdorff distance.* Let `A`, `B ⊆ ℂ` be nonempty, compact,
   convex, `η ≥ 0`, and `|h_A(u) − h_B(u)| ≤ η` for unit `u`. The set `cthickening η B` is closed
   and convex (`Metric.isClosed_cthickening`, `Convex.cthickening`), and each of its points is
   within `η` of a point of `B` (`IsCompact.exists_infDist_eq_dist`), so `⟪z, u⟫ ≤ h_B(u) + η` on
   it. A point `a ∈ A` outside it would be separated from it as in 1.3 by a unit `u` with
   `⟪a, u⟫ > h_B(u) + η ≥ h_A(u)`, impossible. With the symmetric statement,
   `Metric.hausdorffDist_le_of_mem_dist` gives `hausdorffDist A B ≤ η`.
2. *Regularization* (Hynd, step 1). Let `h = angularSupportFunction K`, `M = max |h|`, and for
   `δ > 0`, `h_δ = (h + δ w) / (1 + 2δ)`. By 2.4, `h_δ` is `C¹` with Lipschitz derivative,
   `h_δ(θ + π) + h_δ(θ) = w`, and `h_δ″ + h_δ ≥ δ w / (1 + 2δ) > 0` almost everywhere. By 2.5
   it is the support function of a nonempty compact convex `K_δ` of constant width `w`, and
   `|h − h_δ| = δ |2h − w| / (1 + 2δ) ≤ δ (2M + w)`; by step 1, `hausdorffDist K_δ K ≤ ε/2` for
   `δ` small. Below `h` stands for `h_δ`; by 2.4 the support point of `K_δ` in the direction
   `u(θ)` is `γ(θ) = h(θ) u(θ) + h′(θ) u′(θ)` (its coordinates in the basis `u(θ)`, `u′(θ)`).
3. *Injectivity* (Hynd, Proposition 2.14 (iv), p. 11). Let `γ(φ₀) = γ(φ₁) = x` with
   `u(φ₀) ≠ u(φ₁)`. If `u(φ₁) = −u(φ₀)`, the width in that direction is
   `⟪x, u(φ₀)⟫ − ⟪x, u(φ₀)⟫ = 0 ≠ w`. Otherwise the shorter interval `J` of angles between them
   has length `< π`, each `u(θ)`, `θ ∈ J`, is a nonnegative combination of `u(φ₀)` and `u(φ₁)`,
   so `h(θ) = ⟪x, u(θ)⟫` on `J` and `h″ + h = 0` there, contradicting `h″ + h > 0` almost
   everywhere. So `γ` is injective on `[0, 2π)`.
4. *Construction* (Hynd, steps 2–3). Take `n ≥ 3` with `2πw/n ≤ ε/2`, `θ_i = iπ/n` and
   `a_i = γ(θ_i)` for `0 ≤ i ≤ n`. For `1 ≤ i ≤ n`, `0 < ‖a_i − a_{i−1}‖ ≤ wπ/n < 2w` (step 3
   and 1.1), and `z_i` is the one of the two points at distance `w` from `a_{i−1}` and `a_i` that
   lies within `w` of `γ(θ_i + π)` and `γ(θ_{i−1} + π)`; then `a_{i−1} − z_i = w u(φ_i)` and
   `a_i − z_i = w u(ψ_i)` with `θ_{i−1} ≤ φ_i ≤ ψ_i ≤ θ_i` (Hynd, (3.1), p. 14). Hynd asserts
   this ordering; it follows from `diam K_δ = w`. With `d = (φ_i − θ_{i−1})/2` and
   `γ(θ_{i−1} + π) = a_{i−1} − w u(θ_{i−1})` (1.1),
   `‖z_i + w u(t) − γ(θ_{i−1} + π)‖² = w² (1 + 4 sin d (sin d − sin(t − φ_i + d)))`, which exceeds
   `w²` for `φ_i < t < φ_i + π − 2d` when `d < 0`; as `0 < ψ_i − φ_i < π`, `φ_i < θ_{i−1}` would
   put `a_i` farther than `w` from a point of `K_δ`. Symmetrically `ψ_i ≤ θ_i`. Let `h_P` be
   `⟪a_{i−1}, u(θ)⟫` on `[θ_{i−1}, φ_i]`, `w + ⟪z_i, u(θ)⟫` on `[φ_i, ψ_i]`, `⟪a_i, u(θ)⟫` on
   `[ψ_i, θ_i]`, and `h_P(θ + π) = w − h_P(θ)` for `θ ∈ [0, π]`. Adjacent pieces agree with
   their derivatives at `φ_i`, `ψ_i` (because `a_{i−1} − z_i = w u(φ_i)`, `a_i − z_i = w u(ψ_i)`
   and `⟪u, u′⟫ = 0`) and at `π`, `2π` (because `a_n = a_0 − w u(0)` by 1.1). So `h_P` is `C¹`
   with Lipschitz derivative, `h_P″ + h_P ∈ {0, w}` off the finitely many break points, and by
   2.5 it is the support function of a nonempty compact convex `P` of constant width `w`.
   As in Hynd, pp. 15–16, with the bound `‖γ(θ) − γ(φ)‖ ≤ w |θ − φ|` of 1.1:
   on `[θ_{i−1}, φ_i]`, `|h − h_P| ≤ ‖γ(θ) − a_{i−1}‖ ≤ wπ/n`, likewise on `[ψ_i, θ_i]`, and on
   `[φ_i, ψ_i]`, `|h − h_P| ≤ ‖γ(θ) − a_i‖ + w ‖u(ψ_i) − u(θ)‖ ≤ 2wπ/n`; by symmetry the same
   holds on `[π, 2π]`. By step 1, `hausdorffDist P K_δ ≤ ε/2`, so `hausdorffDist P K ≤ ε`
   (`Metric.hausdorffDist_triangle`).
5. *`P` is a Reuleaux polygon.* Let `V = {a_0, …, a_n, z_1, …, z_n}`. The break points cut the
   angles into *arc intervals*, where `h_P(θ) = w + ⟪c, u(θ)⟫` with `c ∈ V` (about `z_i` on
   `[φ_i, ψ_i]`, about `a_{i−1}` on `[θ_{i−1} + π, φ_i + π]`, about `a_i` on
   `[ψ_i + π, θ_i + π]`), and *vertex intervals*, where `h_P(θ) = ⟪v, u(θ)⟫` with `v ∈ V`
   (`a_i` on `[ψ_i, φ_{i+1}]`, `a_0` on `[0, φ_1]`, `a_n` on `[ψ_n, π]`, `z_i` on
   `[φ_i + π, ψ_i + π]`), each of length at most `2π/n < π`; the two kinds alternate. Each
   `v ∈ V` is a support point of `P`, so `v ∈ P` and `P ⊆ closedBall v w` (`diam P = w`,
   `IsCompact.isGreatest_widthFunction_sphere`). Conversely let `z` lie in every `closedBall v w`,
   `v ∈ V`. On an arc interval about `c`, `⟪z, u(θ)⟫ ≤ w + ⟪c, u(θ)⟫ = h_P(θ)`. On a vertex interval
   `[α, β]` of `v`, the ends belong to arc intervals, so `⟪z, u(α)⟫ ≤ ⟪v, u(α)⟫` and
   `⟪z, u(β)⟫ ≤ ⟪v, u(β)⟫`; as `β − α < π`, each `u(θ)` with `θ ∈ [α, β]` is a nonnegative
   combination of `u(α)` and `u(β)`, so `⟪z, u(θ)⟫ ≤ ⟪v, u(θ)⟫ = h_P(θ)`. By 2.5, `z ∈ P`. So
   `P = ⋂ v ∈ V, closedBall v w`.

**Checks.**
- For the disc of radius `1/2` and `n = 4, 8, 16`, steps 4–5 (no regularization is needed, as
  `h″ + h = 1/2`) give `V` with `9, 17, 33` points; the intersection of the discs of radius `1`
  about them has width `1` in every direction and support function within `0.0196, 0.0048,
  0.0012` of `1/2`, inside the bound `2π/n`.
- Convexity is needed: the circle `S` of radius `w/2` about `0` is compact with constant width
  `w`. A Reuleaux polygon `P` either contains `0`, at distance `w/2` from `S`, or misses it and
  lies in a closed half-plane bounded by a line through `0`; then the point of `S` at distance
  `w/2` from that line on the other side is at distance at least `w/2` from `P`. So
  `hausdorffDist P S ≥ w/2`, and the statement fails for `w > 0`, `ε < w/2`.

*Needs:* 1.1, 1.3 (its separation step), 2.4, 2.5; Tau Ceti `Set.widthFunction_nonneg`,
`IsCompact.isGreatest_widthFunction_sphere`; Mathlib `Metric.isClosed_cthickening`,
`Convex.cthickening`, `IsCompact.exists_infDist_eq_dist`, `Metric.hausdorffDist_le_of_mem_dist`,
`Metric.hausdorffDist_triangle`, `geometric_hahn_banach_point_closed`.

### 2.7 The least area among Reuleaux polygons

Prove `IsReuleauxPolygon.volume_reuleauxPolygon_three_le`: if `P` is a Reuleaux polygon of width
`w`, then `volume (reuleauxPolygon 3 w) ≤ volume P`.

(Hynd, Lemmas 3.2 and 3.3, pp. 17–18, and the proof of the Blaschke–Lebesgue theorem,
pp. 19–21, for `w = 1`.) *Route.* `P` is nonempty, so `w ≥ 0`. If `w = 0`, `P` is a point and
`reuleauxPolygon 3 0 = {0}`; both have area `0`. Let `w > 0`. Multiplication by `w⁻¹` maps `P` to
a Reuleaux polygon of width `1` and `reuleauxPolygon 3 w` to `reuleauxPolygon 3 1` (the vertices
are linear in `w`), and areas scale by `w²` (`MeasureTheory.Measure.addHaar_smul`). For `w = 1`,
take `V` with no disc superfluous; its points are the vertices of `P`, the boundary consists of
`N = |V|` arcs, each centred at a vertex and joining two vertices at distance `1` from it, and `N`
is odd (Hynd, p. 2). If `N > 3`, choose neighbouring vertices `c`, `d` at the least distance and let
`q` be the opposite vertex; Hynd's construction (pp. 19–21) replaces the arc from `c` to `d` by
two arcs through a new vertex `p`, and the two arcs of the boundary that end at `q` by one arc
about `p`. The result is a Reuleaux polygon `P′` in which `c`, `d`, `q` are no longer vertices,
so it has `N − 2` vertices, and Lemmas 3.2 and 3.3 give the area comparison (3.2):
`volume P′ ≤ volume P`. After finitely many steps `N = 3`: the three vertices are pairwise at
distance `1`, so the polygon is the image of `reuleauxPolygon 3 1` under an isometry of `ℂ`,
which preserves `volume` (`LinearIsometryEquiv.measurePreserving` and translation invariance).

**Checks.**
- By 2.2, the regular Reuleaux pentagon and heptagon of width `1` have areas
  `(π − √(25 − 10√5))/2 ≈ 0.7585` and `(π − 7 tan(π/14))/2 ≈ 0.7719`, above
  `(π − √3)/2 ≈ 0.7048`; the Reuleaux `9`-gon of the first Check of 2.6 (`n = 4`) has area
  `≈ 0.7755`.
- The constant width is needed: `closedBall 0 w ∩ closedBall (2w) w = {w}` is a nonempty finite
  intersection of closed discs of radius `w`, of area `0 < (π − √3) w²/2` for `w > 0`, and of
  width `0`.

*Needs:* 2.1 (the triangle case); Mathlib `MeasureTheory.Measure.addHaar_smul`,
`LinearIsometryEquiv.measurePreserving`; Hynd, Lemmas 3.2–3.3 and pp. 19–21 (the reduction step).

### Examples

- The upper bound: let `K ⊆ ℂ` be nonempty, compact, convex, of constant width `w`. By
  `IsCompact.isGreatest_widthFunction_sphere`, `diam K = w`, so Tau Ceti's isodiametric inequality
  `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (bounded set, any additive
  Haar measure) gives `volume K ≤ π w² / 4` (`Complex.volume_closedBall`), with equality only for
  discs of radius `w/2`
  (`MeasureTheory.Measure.addHaar_eq_addHaar_closedBall_diam_div_two_iff_exists_eq`, closed,
  bounded, nonempty set), both in `TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean`. With
  2.3, every such `K` has area in `[(π − √3) w²/2, π w²/4]`.
- Barbier's theorem (MeanWidthAndCauchyFormulas 4.4) gives the regular Reuleaux `n`-gon of width
  `w` the perimeter `π w`: `n` arcs of radius `w` and angle `π/n`.

### Dependencies

2.1: Mathlib. 2.2: 2.1, Mathlib. 2.3: 2.6, 2.7, Mathlib. 2.4: 1.1, Tau Ceti, Mathlib. 2.5: Tau
Ceti, Mathlib. 2.6: 1.1, 1.3, 2.4, 2.5, Tau Ceti, Mathlib. 2.7: 2.1, Mathlib, Hynd. Examples:
MeanWidthAndCauchyFormulas 4.4, Tau Ceti.

## Scope and ownership

Owned here: the predicate of constant width on top of the width function, strict convexity, the four
characterizations, completion, the concentric balls, the regular Reuleaux polygons with their width
and area, the regularity of the support function of a plane set of constant width and its converse,
Reuleaux polygons and the approximation by them, the least area among them, and the
Blaschke–Lebesgue inequality.

Left to other roadmaps and the libraries:
- The pinned Tau Ceti has the support function and the width with their calculus:
  `TauCeti.supportFunction` and `Set.realSupportFunction` in
  `TauCeti/Analysis/Convex/SupportFunction.lean`, with `IsCompact.isGreatest_realSupportFunction`
  (support points exist); `Set.widthFunction` in `TauCeti/Analysis/Convex/Width.lean`, with
  `Set.widthFunction_nonneg`, `Set.widthFunction_eq_realSupportFunction_sub` and
  `IsCompact.isGreatest_widthFunction_sphere` (the diameter of a compact set is its greatest width).
  The support-point calculus of 1.1 follows from these; `Suggested.lean` proves it, and it is not a
  target.
- The pinned Tau Ceti proves Jung's theorem for finite sets,
  `TauCeti.exists_mem_convexHull_dist_le_mul_sqrt_finrank`
  (`TauCeti/Analysis/InnerProductSpace/Jung.lean`), used in the Examples of Layer 1, and the
  isodiametric inequality with its equality case,
  `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` and
  `MeasureTheory.Measure.addHaar_eq_addHaar_closedBall_diam_div_two_iff_exists_eq`
  (`TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean`), the upper area bound for constant
  width (Examples of Layer 2).
- MeanWidthAndCauchyFormulas owns Barbier's theorem (§4.4), used in an Example and not restated.
- IntegralGeometryOfConvexBodies owns the intrinsic volumes, Steiner's formula and Kubota's
  formulas of convex bodies; no statement of that theory is used here.

Not treated: the equality case of the Blaschke–Lebesgue theorem (only Reuleaux triangles), the
area formula `(1/2) ∫₀^{2π} (h² − h′²) dθ` of Hynd, Proposition 2.17 and Remark 2.18, which the
route of 2.3 replaces by a limit of parallel sets, bodies of constant width in dimension `3` and
the open minimal-volume problem there, sets of constant width in normed spaces, Borsuk's problem,
and universal covers. Jung's theorem for finite sets is Tau Ceti's (above); the Examples of
Layer 1 extend it to compact sets by the finite intersection property.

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

The corollary in the Examples of Layer 1 uses Tau Ceti's Jung theorem for finite sets and writes
out its extension to compact sets. The support function and the width here are Tau Ceti's, not
those of any of these developments.

## Exact supplier contracts

### From Mathlib

- Inner products and norms: `real_inner_le_norm`, `norm_add_sq_real`, `norm_sub_sq_real`,
  `InnerProductSpace.toDual`.
- Metric: `Metric.dist_le_diam_of_mem` (bounded set), `Metric.diam_le_of_forall_dist_le`
  (nonnegative bound), `Metric.diam_nonneg`, `Metric.isCompact_of_isClosed_isBounded` (proper
  space), `IsCompact.exists_isMinOn`, `Continuous.exists_forall_le` (tends to infinity along
  cocompact), `isClosed_biInter`.
- Hausdorff distance and parallel sets: `Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded`,
  `Metric.infDist_le_hausdorffDist_of_mem` (finite Hausdorff edistance),
  `Metric.hausdorffDist_le_of_mem_dist` (nonnegative bound), `Metric.hausdorffDist_triangle`
  (finite Hausdorff edistance), `IsCompact.exists_infDist_eq_dist` (nonempty compact set),
  `Metric.mem_cthickening_of_dist_le`, `Metric.isClosed_cthickening`, `Convex.cthickening`.
- Calculus: `contDiff_one_iff_deriv`, `LipschitzWith.ae_differentiableAt_real`,
  `LipschitzOnWith.absolutelyContinuousOnInterval`,
  `AbsolutelyContinuousOnInterval.integral_mul_deriv_eq_deriv_mul` (both factors absolutely
  continuous on the interval).
- Convexity and separation: `geometric_hahn_banach_point_closed` (closed convex set, point
  outside), `geometric_hahn_banach_open_point` (open convex set, point outside),
  `Convex.interior_nonempty_iff_affineSpan_eq_top` (finite dimension),
  `Convex.closure_interior_eq_closure_of_nonempty_interior`, `convexHull_min`, `convexHull_diam`,
  `convex_closedBall`, `convex_iInter`.
- Order: `zorn_subset_nonempty`.
- Measure: `MeasureTheory.Measure.addHaar_smul`, `MeasureTheory.Measure.addHaar_affineSubspace`
  (proper affine subspace), `volume_regionBetween_eq_integral` (integrable bounds, measurable base),
  `LinearIsometryEquiv.measurePreserving`, `Complex.volume_closedBall`,
  `tendsto_measure_cthickening_of_isCompact` (measure finite on compacts), `ge_of_tendsto`.
- Trigonometry: `Real.sin_two_mul`, `Real.tan_eq_sin_div_cos`, `Real.pi_lt_d2`.

### From Tau Ceti

- `TauCeti.supportFunction` and `Set.realSupportFunction` (definitions), with
  `IsCompact.isGreatest_realSupportFunction` (nonempty compact `K`: `h_K(u)` is the greatest value
  of `⟪x, u⟫` on `K`), in `TauCeti/Analysis/Convex/SupportFunction.lean`.
- `Set.widthFunction` (definition), with `Set.widthFunction_nonneg` (bounded `K`: `w_K ≥ 0`),
  `Set.widthFunction_eq_realSupportFunction_sub` (bounded `K`: `w_K = h_{K−K}`), in
  `TauCeti/Analysis/Convex/Width.lean`, and `IsCompact.isGreatest_widthFunction_sphere` (nontrivial
  `E`, compact `K`: `diam K` is the greatest width over the unit sphere), in the same file.
- `TauCeti.exists_mem_convexHull_dist_le_mul_sqrt_finrank` (finite-dimensional `E`, nonempty
  finite set with pairwise distances at most `δ`), in
  `TauCeti/Analysis/InnerProductSpace/Jung.lean`; Examples of Layer 1 only.
- `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (bounded set, additive Haar
  measure) and `MeasureTheory.Measure.addHaar_eq_addHaar_closedBall_diam_div_two_iff_exists_eq`
  (closed, bounded, nonempty set), in `TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean`;
  Examples of Layer 2 only.

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

- §4.4 `euclideanHausdorffMeasure_frontier_eq_of_constant_width` (Barbier), in an Example only.

## References

- R. Hynd, *The Blaschke–Lebesgue theorem revisited*, arXiv:2303.04359v2 (2024): Lemma 2.4,
  p. 7; Propositions 2.5 and 2.7, p. 8; Example 2.10, p. 9; Proposition 2.14, p. 11;
  Proposition 2.17 and Remark 2.18, pp. 12–13; Example 2.19, p. 13; Proposition 3.1 and its
  proof, pp. 13–16; Lemmas 3.2–3.3, pp. 17–18; proof of the Blaschke–Lebesgue theorem,
  pp. 19–21.
- E. M. Harrell II, *A direct proof of a theorem of Blaschke and Lebesgue*, arXiv:math/0009137v1
  (2000), Corollary 2, p. 6 (a variational proof).
- W. Blaschke, *Konvexe Bereiche gegebener konstanter Breite und kleinsten Inhalts*, Math. Ann.
  76 (1915) 504–513.
- H. Lebesgue, *Sur le problème des isopérimètres et sur les domaines de largeur constante*,
  Bull. Soc. Math. France C. R. 7 (1914) 72–76.
