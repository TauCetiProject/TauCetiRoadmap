# Roadmap: length spaces and pointed limits, a dictionary

**Summary.** Recent work on noncollapsed Ricci limit spaces, gravitational instantons, the
stability of the positive mass theorem, Kähler–Ricci shrinkers, sub-Riemannian geometry and
quantitative topology states its theorems with a common vocabulary of metric geometry: pointed
Gromov–Hausdorff limits of noncompact spaces, tangent cones and asymptotic cones, Euclidean cones
over metric spaces, the length metric of a piecewise Riemannian complex, and the
Carnot–Carathéodory distance of a family of vector fields. This roadmap is a dictionary of those
notions. It defines each one at the generality that this work needs and proves the elementary
facts and examples that show the formal definition is the intended one. It proves no theorem of
the papers that use them. Metric spaces are arbitrary unless a statement says otherwise; a limit
space is required to be proper where uniqueness of limits is used and where a limit is compared
with an ultralimit. Beside these limits the roadmap defines the ultralimit of a family of pointed
pseudometric spaces along an ultrafilter, which exists for arbitrary spaces.

The headline statements are these.

- *Uniqueness of pointed limits.* If a sequence of pointed metric spaces converges in the pointed
  Gromov–Hausdorff sense to two proper pointed metric spaces, then the two limits are isometric by
  an isometry that matches the base points. In particular, if the rescalings `(X, t⁻¹d, x)` of a
  metric space converge to a proper space as `t → 0⁺`, that space is the unique tangent cone of
  `X` at `x`.
- *Balls and the capped distance.* If the limit is a length space, pointed convergence is the
  convergence of the closed balls of every radius about the base points; and the distance of
  Sun–Zhang, with values in `[0, 1/2]`, is a pseudometric on pointed metric spaces whose
  convergence is pointed Gromov–Hausdorff convergence.
- *Ultralimits.* Along every ultrafilter on every index set a family of pointed pseudometric
  spaces has an ultralimit, a pointed metric space that is complete when the spaces are, and for
  arbitrary spaces when the ultrafilter is countably incomplete. If a family of pointed metric
  spaces converges to a proper pointed space along a filter, that space is the ultralimit along
  every countably incomplete ultrafilter finer than the filter, for a sequence along every
  ultrafilter on `ℕ` that is not principal.
- *Euclidean cones.* For every metric space `Z` the formula
  `d((r,z),(s,w))² = r² + s² − 2rs·cos(min(π, d_Z(z,w)))` is a metric on the cone `C(Z)`, which is
  proper exactly when `Z` is compact. Over the unit sphere `S^(n−1)` of `ℝⁿ` with its angle
  metric, the map `[r, u] ↦ r·u` is an isometry of the cone onto `ℝⁿ`. A pointed metric space
  `(Y, y)` is isometric to a cone `C(Z)`, `y` going to the vertex, exactly when it has maps `δ_c`,
  `c ≥ 0`, with `⟪δ_c x, x′⟫ = c ⟪x, x′⟫` for `⟪x, x′⟫ = (d(x, y)² + d(x′, y)² − d(x, x′)²)/2`; and
  an ultralimit of cones `C(Z_i)` is the cone over the ultralimit of the spaces `(Z_i, min(π, d))`.
- *Piecewise Riemannian complexes and Carnot–Carathéodory distances.* On a connected finite
  simplicial complex every piecewise Riemannian metric gives a compact geodesic metric inducing the
  topology of the realization, and any two such metrics are bi-Lipschitz equivalent; on a
  disconnected one the distance is infinite between components and makes each component such a
  space. On a Hausdorff manifold of finite dimension, for every smooth Euclidean bundle of finite
  rank with a bundle map to the tangent bundle, bracket-generating or not, the
  Carnot–Carathéodory distance is positive between distinct points; when the structure is
  bracket-generating and the manifold is connected and boundaryless, the distance is finite and
  induces the manifold topology (the Rashevskii–Chow theorem).

The roadmap sits on Mathlib's Gromov–Hausdorff space, ultrafilters, dilations, `ℓ²` products, polar
coordinates and Riemannian distance, and on Tau Ceti's length spaces, correspondences, metric
couplings and metric measure spaces. GromovHausdorffProkhorov treats compact measured spaces and
supplies the coupling built from a correspondence; this roadmap is its pointed, noncompact
counterpart. The completed HopfRinow roadmap fixes the conventions of the Riemannian distance that
the Checks compare with, and GeometricTopology describes the realizations of simplicial complexes
on which the piecewise Riemannian metrics live. The guide to the five layers follows below.

## How to read the build

Layer 1 defines pointed Gromov–Hausdorff convergence, its equivalent forms, the uniqueness of
proper limits, the ball criterion, the capped distance, the measured version and the ultralimit of
pointed pseudometric spaces along an ultrafilter, with its comparison with these limits. Layer 2
defines rescaled spaces, tangent cones (also along moving base points and measured) and asymptotic
cones, and shows that each such cone is the ultralimit of the rescalings that converge to it.
Layer 3 builds the Euclidean cone, its cross-sections, its products with Euclidean factors, its
measures (over the round sphere `S^(n−1)`, `n ≥ 1`, with its surface measure `σ`, the isometry onto
`ℝⁿ` carries the cone measure `r^(n−1) dr ⊗ σ` to Lebesgue measure), its flat examples and the
ultralimits of cones. Layer 4
builds piecewise Riemannian metrics on simplicial complexes and their length pseudometric. Layer 5
defines bracket-generating families, sub-Riemannian structures and the Carnot–Carathéodory distance,
and proves the Rashevskii–Chow theorem, which makes a sub-Riemannian manifold a metric space to
which Layers 1 and 2 apply.

## Conventions

- **Spaces and balls.** A metric space is Mathlib's `MetricSpace`; a pointed space is a pair
  `(X, p)`. Balls are closed balls `B̄(p, R)` (Mathlib `Metric.closedBall`), and the
  `ε`-neighbourhood of a set is its closed thickening (Mathlib `Metric.cthickening`). Replacing
  closed balls by open ones, or `≤ ε` by `< ε`, changes neither pointed nor pointed measured
  Gromov–Hausdorff convergence, hence no tangent or asymptotic cone, but it changes two
  statements. In 1.4, when the limit is not a length space: the rescalings of 2.2, Check 4,
  converge to `({0, 1}, 0)` and their closed unit balls converge to `{0}`, not to `{0, 1}`, while
  for every `D > 0` their open balls of radius `D` converge to that of the limit (`{0}` for
  `D ≤ 1`, `{0, 1}` for `D > 1`). In 2.3, the normalizing masses: for `m = Σ_k 2^(−k) δ_(4^(−k))`
  on `{0} ∪ {4^(−k) : k ≥ 0}`, the closed ball of radius `4^(−n)` about `0` has twice the mass of
  the open one.
- **Distortion.** The distortion of a map `f` on a set `A` is the supremum of
  `|d(f x, f x′) − d(x, x′)|` over `x, x′ ∈ A`, and the distortion of a relation is Tau Ceti's
  `TauCeti.distortion`. Neither is halved: a map from `{0, 2} ⊂ ℝ` to a point has distortion `2`,
  while the Gromov–Hausdorff distance of the two spaces is `1` (Tau Ceti
  `TauCeti.ghDist_eq_iInf_distortion`).
- **Limits along filters.** Convergence of a family of pointed spaces is along a filter on its
  index type: sequences use `atTop`, and the limit of rescalings as `t → 0⁺` uses the filter of
  right neighbourhoods of `0`; for rescalings indexed by the scale factor `c = t⁻¹` (next bullet)
  this is the same limit, along the filter of `c → ∞` on the positive reals. The approximating
  spaces are arbitrary metric spaces. Ultralimits (1.7, 3.6) are along an ultrafilter `𝒰` on an
  arbitrary index set, principal or not; "for `𝒰`-almost all `i`" means on a set of `𝒰`, and a
  statement that needs `𝒰` countably incomplete says so. Witness: along the principal ultrafilter
  at `i₀` the ultralimit of the `(X_i, p_i)` is `(X_(i₀), p_(i₀))`.
- **Rescaling.** For `c > 0`, `(X, c·d)` is the rescaled space (2.1), indexed by the scale factor
  `c`. Tangent cones use `c = t⁻¹` with `t → 0⁺`, that is `c → ∞`, which blows up: the rescalings
  of `[0, 1]` at `0` by `t = 1/n` are `[0, n]`. Asymptotic cones use `t → ∞`, that is `c → 0⁺`.
- **Cones.** `C(Z)` is `[0, ∞) × Z` with `{0} × Z` collapsed to the vertex `o`, carried by the
  vertex together with `(0, ∞) × Z`; the cone distance truncates `d_Z` at `π`. Witness: for two
  points at distance `4`, the points at radius `1` are at distance `2`, not
  `√(2 − 2cos 4) ≈ 1.819`. `⟪x, x′⟫ = (d(x, y)² + d(x′, y)² − d(x, x′)²)/2` is the inner product of
  a pointed metric space `(Y, y)` at its base point (3.2), defined from distances alone; `⟨u, v⟩`
  is kept for inner product spaces, where the two agree at `0`.
- **Cone measures.** The exponent `N` is the dimension of the cone: the measure is
  `r^(N−1) dr ⊗ m_Z`, as in Mathlib's polar decomposition
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`, whose radial factor is
  `MeasureTheory.Measure.volumeIoiPow (dim E − 1)`. Ketterer's `(0, N)`-cone uses `r^N dr ⊗ m_Z`,
  so his `N` is this roadmap's `N − 1`. Witness: over a circle of length `2π` with `N = 2` the unit
  ball about the vertex has mass `π`.
- **Products with Euclidean factors** carry the `ℓ²` product metric, Mathlib's `WithLp 2 (_ × _)`
  (`WithLp.prod_dist_eq_of_L2`). Mathlib's plain product metric is the sup metric and is never
  used for `ℝ^k × C(Z)`.
- **Spheres.** `S^(n−1)` is the unit sphere of `ℝⁿ` with the angle metric
  `InnerProductGeometry.angle u v = arccos⟨u, v⟩`, which for `n ≥ 2` is the intrinsic metric of the
  chordal sphere; for `n = 1` it makes `S⁰ = {±1}` the two-point space of diameter `π`, while the
  intrinsic distance of `S⁰` is `∞`. Mathlib's `Metric.sphere 0 1` carries the chordal metric
  `|u − v|`, and for `n ≥ 1` the cone over the chordal sphere is not `ℝⁿ` (3.1 and 3.2, Checks).
- **Simplicial complexes** are Mathlib's `AbstractSimplicialComplex ι`, realized by Tau Ceti's
  `AbstractSimplicialComplex.Realization` in `ι →₀ ℝ` with the weak topology; closed simplices are
  `AbstractSimplicialComplex.StandardSimplex` in barycentric coordinates.
- **Vector fields and brackets.** Vector fields are sections of the tangent bundle and brackets are
  Mathlib's `VectorField.mlieBracket`, with `[X, Y]f = X(Yf) − Y(Xf)`. Witness: on `ℝ³` the
  Heisenberg fields `X₁ = ∂_x − (y/2)∂_z` and `X₂ = ∂_y + (x/2)∂_z` have `[X₁, X₂] = ∂_z`.
- **Values.** Lengths and the distances of Layers 4 and 5 are extended: they take values in
  `[0, ∞]` and are `∞` between points that no admissible path joins. They are finite on a connected
  finite complex (4.3) and on a sub-Riemannian manifold (5.4), where they are metrics.
- **Sources.** GMS is Gigli–Mondino–Savaré, ABB is Agrachev–Barilari–Boscain, BBI is
  Burago–Burago–Ivanov, BPS is Bruè–Pigati–Semola, DSS is Deruelle–Schulze–Simon, BGM is
  Berdnikov–Guth–Manin; numbering is that of the versions named under References.

## Layer 1: Pointed Gromov–Hausdorff convergence

### 1.1 Pointed approximations and convergence

Let `(X, p)` and `(Y, q)` be pointed metric spaces, `R ≥ 0` and `ε > 0`. An `(R, ε)`-approximation
from `(X, p)` to `(Y, q)`, `IsPointedApprox p q R ε f`, is a map `f : X → Y` such that `f(p) = q`,
the distortion of `f` on
`B̄(p, R)` is at most `ε`, and every point of `B̄(q, R − ε)` lies within `ε` of `f(B̄(p, R))`; the
values of `f` off `B̄(p, R)` play no role. A family `(X_i, p_i)` converges to `(Y, q)` along a
filter `l` in the pointed Gromov–Hausdorff sense, `PointedGHConverges l X p Y q`, if for every
`R > 0` and `ε > 0`, for
`l`-eventually every `i`, there is an `(R, ε)`-approximation from `(X_i, p_i)` to `(Y, q)` (GMS,
Definition 3.24, without its measure clause, adapted there from BBI, Definition 8.1.1). The `X_i`
and `Y` are arbitrary metric spaces. *Needs:* Mathlib `Metric.closedBall`, `Metric.cthickening`,
`Filter.Eventually`; for the comparison with Dong–Song below, Tau Ceti `TauCeti.IsLengthSpace`,
`TauCeti.IsLengthSpace.exists_eVariationOn_lt`.

API, proved here:

- An `(R, ε)`-approximation restricts to an `(R′, 3ε)`-approximation for every `R′ ≤ R`: every
  point of `B̄(q, R′ − 3ε)` is within `2ε` of some `f(x)` with `x ∈ B̄(p, R)` (within `2ε`, not `ε`,
  because the closed thickening is an infimum), and this forces `d(x, p) ≤ R′`.
- Dong–Song's `ε`-pointed approximations take `R = 1/ε` and ask that the whole ball `B(q, 1/ε)`
  lie within `ε` of the image of `B(p, 1/ε)` (Dong–Song, §2.3). Convergence in their sense implies
  convergence in the sense of 1.1, and the converse holds when `Y` is a length space: a point of
  `B(q, 1/ε)` near its boundary is first moved inward along an almost minimizing curve from `q`.
  Convergence passes to finer filters, in particular to subsequences.
- A constant family converges to itself; convergence is invariant under pointed isometries of the
  limit and of each `X_i`.
- If `(X_i, p_i)` converges to `(Y, q)`, it converges to `(A, q)` for every dense subset `A ∋ q`
  of `Y` and to the completion of `Y`: limits are determined only up to completion, which is why
  1.3 assumes properness.

**Checks.**

- `([−i, i], 0)` converges to `(ℝ, 0)`, while `([−i, i], i)` converges to `([0, ∞), 0)`: the base
  point decides the limit.
- The round `n`-spheres of radius `R → ∞` in `ℝ^(n+1)`, pointed at the north pole, converge to
  `(ℝⁿ, 0)` both with the chordal metric of Mathlib's `Metric.sphere` and, for `n ≥ 1`, with the
  intrinsic metric (for `n = 0` the two points are at intrinsic distance `∞`):
  vertical projection to the tangent plane has distortion at most `ρ²/R` on the chordal `ρ`-ball,
  and the intrinsic metric exceeds the chordal one by `O(ρ³/R²)` there.
- For compact spaces `X_i` and `Y` of uniformly bounded diameter, pointed convergence implies
  convergence of `GromovHausdorff.toGHSpace X_i` to `GromovHausdorff.toGHSpace Y` in Mathlib's
  `GromovHausdorff.GHSpace`: for `R − ε` above all the diameters, the pairs `(x, y)` with
  `d(f(x), y) ≤ 2ε` form a correspondence of distortion at most `5ε`, and Tau Ceti
  `TauCeti.ghDist_le_toReal_distortion_div_two` applies. The factor `2` is needed because the
  closed thickening is an infimum: for `X = [0, 1]`, `Y = [0, 1 + ε]` and `f(x) = x` for `x < 1`,
  `f(1) = 1 − ε/2`, no `x` has `d(f(x), 1 + ε) ≤ ε`. The bound on the diameters is needed:
  `([0, 1] ∪ {i}, 0)` converges to `([0, 1], 0)` while its Gromov–Hausdorff distance to `[0, 1]`
  is at least `(i − 1)/2`. The converse fails: the constant sequence `([0, 1], 1/2)` converges to
  `[0, 1]` in `GHSpace` but not to `([0, 1], 0)` (by 1.3).

### 1.2 Common-space and correspondence forms

Prove that the following are equivalent for pointed metric spaces `(X_i, p_i)` and `(Y, q)`.

- (a) Convergence in the sense of 1.1.
- (b) For every `R, ε > 0`, eventually there is a metric coupling `φ` of `X_i` with `Y` (Tau Ceti
  `TauCeti.IsMetricCoupling`: cross distances extending both metrics to a pseudometric on
  `X_i ⊕ Y`) with `φ(p_i, q) < ε`, every point of `B̄(p_i, R)` at cross distance less than `ε` from
  some point of `Y`, and every point of `B̄(q, R)` at cross distance less than `ε` from some point
  of `X_i`. This is the common-space form; no universe of ambient spaces is quantified over.
- (c) For every `R, ε > 0`, eventually there is a relation `C ⊆ X_i × Y` containing `(p_i, q)`,
  with `TauCeti.distortion C < ε`, relating every point of `B̄(p_i, R)` to a point of `Y` and every
  point of `B̄(q, R)` to a point of `X_i`.

**The coupling of a relation** (proved here). Let `X` and `Y` be metric spaces in any universes,
`η ≥ 0`, and `C ⊆ X × Y` a relation with `|d(x′, x‴) − d(y′, y‴)| ≤ 2η` for all pairs `(x′, y′)` and
`(x‴, y‴)` of `C`, that is, `TauCeti.distortion C ≤ 2η`. Then the cross distances
`φ(x, y) = inf over (x′, y′) ∈ C of d(x, x′) + η + d(y′, y)`, with values in `[0, ∞]`, form a metric
coupling of `X` with `Y` (`TauCeti.IsMetricCoupling`), and `φ(x′, y′) ≤ η` for every `(x′, y′) ∈ C`.
The two inequalities that move one point are triangle inequalities inside the infimum; the two that
bound `d(x, x″)` or `d(y, y″)` by two cross distances use the distortion bound on pairs of `C`. For
the empty relation `φ` is `∞` everywhere. GromovHausdorffProkhorov §1.4 is the case of a
correspondence between carriers in `Type`.

Route, proved here: (a) gives (c) through the graph of an `(R + ε, ε)`-approximation `f` on its
ball together with one approximate preimage `x_y` of each point `y` of `B̄(q, R)`, chosen with
`d(f(x_y), y) ≤ 2ε` (preimages within `ε` need not exist, because the closed thickening is an
infimum: 1.1, third Check). The relation has distortion at most `5ε`: at most `ε` between two
pairs of the graph, `3ε` between a pair of the graph and a pair `(x_y, y)`, and `5ε` between two
pairs `(x_y, y)`, `(x_y′, y′)`; taking `ε/6` in place of `ε` gives the bound `< ε` of (c). (c)
gives (b) through the coupling of a relation (above), applied to `C` with `η = ε/2`:
`φ(p_i, q) ≤ η`, and related points are at cross distance at most `η`. (b) gives (a) by
sending `x` to a point at cross distance less than `ε`: the triangle inequality in the glued space
bounds the distortion by `2ε`, and a point of `B̄(q, R − 3ε)` is within `2ε` of the image of a
point of `B̄(p_i, R)`. *Needs:* 1.1; GromovHausdorffProkhorov §1.4 (the formula); Tau Ceti
`TauCeti.IsMetricCoupling`, `TauCeti.IsMetricCoupling.pseudoEMetricSpace`, `TauCeti.distortion`.

**Checks.**

- For compact `X_i` and `Y` and `R` above all diameters, (c) is a correspondence in the sense of
  Tau Ceti's `TauCeti.IsCorrespondence` that also pairs the base points.
- The one-pair relation `{(p_i, q)}` has distortion `0` between any two pointed spaces, so the
  covering clauses of (c) cannot be dropped.

### 1.3 Uniqueness of proper limits

Prove (`PointedGHConverges.exists_isometryEquiv`): if `l` is a nontrivial filter and `(X_i, p_i)`
converges along `l` both to `(Y, q)` and to
`(Y′, q′)`, with `Y` and `Y′` proper, then there is an isometry `e : Y ≃ Y′` with `e(q) = q′`
(proved here; Sun–Zhang §2.1 and Mohsen's introduction use it to speak of the tangent cone). Route:
because `l` is nontrivial, for each `n ≥ 1` some index `i_n` has `(n, 1/n)`-approximations `f_n` to
`(Y, q)` and `f′_n` to `(Y′, q′)`. Sending `y ∈ B̄(q, n − 1/n)` to a point `x_y ∈ B̄(p_(i_n), n)`
with `d(f_n(x_y), y) ≤ 2/n` (with `x_q = p_(i_n)`; the factor `2` as in the third Check of 1.1) and
then applying `f′_n` gives maps `h_n` fixing the base points, of distortion at most `6/n` on
`B̄(q, n − 1/n)` (`5/n` for the first step, `1/n` for the second). On `B̄(q, R)` their values lie,
for large `n`, in the compact ball `B̄(q′, R + 1)`. Tau Ceti
`TauCeti.exists_isometric_ultrafilter_limit` takes maps from one pseudometric space into one compact
metric space whose distances converge along a nontrivial filter, and returns an ultrafilter finer
than that filter along which the maps converge pointwise to an isometric embedding. Apply it to the
`h_n` from `A = B̄(q, k)` to `B = B̄(q′, k + 1)` (the constant map `q′` for the finitely many `n` at
which `h_n` is not defined on `A` or does not map it into `B`), for `k = 1, 2, …`, the first time
along `atTop` and each later time along the ultrafilter of the previous step: an ultrafilter has no
strictly finer nontrivial filter, so the ultrafilter stays the same and the limits agree on the
smaller balls. Together they form an isometric embedding `f : Y → Y′` with `f(q) = q′`, and
symmetrically `g : Y′ → Y`. The composite `g ∘ f` maps each compact ball `B̄(q, R)` isometrically
into itself, hence onto it (Tau Ceti `Isometry.surjective_of_compactSpace`), so `g` and likewise `f`
are onto.
*Needs:* 1.1; Tau Ceti `TauCeti.exists_isometric_ultrafilter_limit`,
`Isometry.surjective_of_compactSpace`; Mathlib `ProperSpace`, `IsometryEquiv`.

**Checks.**

- Properness cannot be dropped: without it a limit need not even be complete, since the constant
  sequence `(ℝ, 0)` converges both to `(ℝ, 0)` and to `(ℚ, 0)` (1.1, API), and `ℚ` is not isometric
  to `ℝ`.
- The base points matter: `([0, 1], 0)` and `([0, 1], 1/2)` are isometric spaces but not
  pointed-isometric, so no sequence converges to both.

### 1.4 The ball criterion for length limits

Prove (`pointedGHConverges_iff_closedBall`): if `Y` is a length space (Tau Ceti
`TauCeti.IsLengthSpace`), then `(X_i, p_i)` converges to
`(Y, q)` exactly when, for every `D > 0`, the closed balls `(B̄(p_i, D), p_i)` with the restricted
metrics converge to `(B̄(q, D), q)` in the sense of 1.1, that is, for every `ε > 0` there are
eventually maps `B̄(p_i, D) → B̄(q, D)` fixing the base points, of distortion at most `ε`, whose
images are `ε`-dense in `B̄(q, D)` (Dong–Song, §2.3, stated there for length spaces `X_i`). The
convergence of balls implies pointed convergence for arbitrary `Y`; only the converse uses the
length structure, and only that of the limit. Route: a point of `Y` at distance between `D` and
`D + δ` from `q` is within `2δ` of `B̄(q, D)`, and a point of `B̄(q, D)` is within `4δ` of
`B̄(q, D − 3δ)`, along almost minimizing curves (`TauCeti.IsLengthSpace.exists_eVariationOn_lt`);
the first moves images into the ball, the second keeps preimages inside `B̄(p_i, D)`.
*Needs:* 1.1; Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsLengthSpace.exists_eVariationOn_lt`;
for the first Check only, the example of 2.2.

**Checks.**

- The length hypothesis on the limit cannot be dropped: in 2.2, Check 4, the rescalings converge
  to `{0, 1}`, while their closed unit balls converge to `{0}`, not to the unit ball `{0, 1}` of the
  limit.
- The approximating spaces need not be length spaces: `((1/i)ℤ, 0)` converges to `(ℝ, 0)`, and so
  do its closed balls.

### 1.5 The capped pointed distance

For pointed metric spaces `(X, p)` and `(Y, q)`, call `ε ∈ (0, 1/2)` admissible
(`IsCappedAdmissible p q ε`) if there is a metric
coupling `φ` of `X` with `Y` such that `φ(p, q) ≤ ε`, every point of `X` at distance less than
`1/ε` from `p` is at cross distance less than `ε` from `Y`, and every point of `Y` at distance less
than `1/ε` from `q` is at cross distance less than `ε` from `X`. The pointed distance
`cappedPointedDist p q` is
`min(1/2, inf of the admissible ε)`, which is `1/2` when no `ε` is admissible (Sun–Zhang,
Definition 2.1, stated there with a metric on the disjoint union and for pointed proper length
spaces; adding `δ > 0` to all cross distances of a coupling gives such a metric and changes no
infimum). Prove, for all pointed metric spaces (proved here):

- the distance takes values in `[0, 1/2]`, is symmetric (`TauCeti.IsMetricCoupling.swap`) and
  vanishes between pointed-isometric spaces;
- the triangle inequality (`cappedPointedDist_triangle`): admissible `ε₁` for `(X, Y)` and `ε₂` for
  `(Y, Z)` with
  `ε₁ + ε₂ < 1/2` make `ε₁ + ε₂` admissible for `(X, Z)`, through the glued coupling of
  `TauCeti.IsMetricCoupling.comp`; the radii fit because `ε₂(ε₁ + ε₂) ≤ 1/2` gives
  `1/(ε₁ + ε₂) + 2ε₁ ≤ 1/ε₂`, and admissibility is upward closed;
- `(X_i, p_i)` converges to `(Y, q)` in the sense of 1.1 exactly when the distance tends to `0`
  (`pointedGHConverges_iff_tendsto_cappedPointedDist`, through 1.2 (b), with `R = 1/ε`);
- between proper pointed spaces the distance is `0` exactly when they are pointed-isometric (1.3,
  applied to a constant sequence).

*Needs:* 1.1, 1.2, 1.3; Tau Ceti `TauCeti.IsMetricCoupling`, `TauCeti.IsMetricCoupling.comp`,
`TauCeti.IsMetricCoupling.swap`.

**Checks.**

- For `a > 0`, the distance between `({0, a}, 0)` and a point is `min(1/2, a/2, 1/a)`: gluing the
  point at the midpoint of the segment makes every `ε > a/2` admissible, keeping `a` outside the
  `1/ε`-ball makes every `ε ≥ 1/a` admissible, and no other `ε` is. For `a = 4` the value is `1/4`:
  distant points fade.
- The distance between a point and `(ℝ, 0)` is the cap `1/2`: an admissible `ε` would place the
  interval `(−1/ε, 1/ε)` within cross distance `ε` of one point, so `2/ε ≤ 2ε`.

### 1.6 Pointed measured convergence

A pointed metric measure space is a complete separable metric space `X` with its Borel σ-algebra,
a reference measure finite on bounded sets (Tau Ceti `TauCeti.MetricMeasureSpace`), nonzero, and a
base point in its support `TauCeti.MetricMeasureSpace.support` (GMS, (3.1a,b)). A sequence
`(X_n, m_n, p_n)` converges to `(Y, m, q)` in the pointed measured Gromov–Hausdorff (pmGH) sense if
for every `ε > 0` and almost every `R > 0` there are, for all large `n`, Borel
`(R, ε)`-approximations `f_n` from `(X_n, p_n)` to `(Y, q)` such that the push-forwards by `f_n` of
the restrictions of `m_n` to `B̄(p_n, R)` converge weakly to the restriction of `m` to `B̄(q, R)`
(GMS, Definition 3.24). Weak convergence of measures finite on bounded sets is tested on bounded
continuous functions with bounded support (GMS, §2.1, (2.1)). The whole carriers enter, not only
the supports (GMS, Remark 3.25), and properness of the spaces is not assumed (GMS, Remark 3.27).
*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.MetricMeasureSpace`, `TauCeti.MetricMeasureSpace.support`;
Mathlib `MeasureTheory.Measure.map`, `MeasureTheory.Measure.restrict`, `BorelSpace`,
`MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported`.

API, proved here:

- *One sequence of maps.* Convergence holds exactly when there are `R_n → ∞`, `ε_n → 0` and Borel
  `(R_n, ε_n)`-approximations `f_n` such that `∫ φ ∘ f_n dm_n` over `B̄(p_n, R_n)` tends to
  `∫ φ dm` for every bounded continuous `φ` with bounded support (GMS, Proposition 3.28, with the
  integral taken over the ball; its item B4 as printed integrates over all of `X_n`, where `f_n` is
  arbitrary off the ball, and the third Check below shows that form is not meant). The
  implication from the single sequence uses that only countably many spheres about `q` carry
  `m`-mass, and the portmanteau theorem on the other radii.
- pmGH convergence implies pointed convergence of the underlying spaces (1.1).
- *Uniqueness of proper limits.* If `(X_n, m_n, p_n)` converges in the pmGH sense to `(Y, m, q)`
  and to `(Y′, m′, q′)` with `Y` and `Y′` proper, there is an isometry `e : Y ≃ Y′` with
  `e(q) = q′` and `e_* m = m′`. Route: take single sequences of approximations as in the first
  bullet, `f_n` to `Y` and `f′_n` to `Y′`, with common `R_n → ∞` and `ε_n → 0` (restricting as in
  1.1, API), and build `e` from them as in 1.3, the limit along an ultrafilter `𝒰` on `ℕ` of the
  maps `h_n`. For `x ∈ B̄(p_n, R_n)` with `f_n(x)` in the domain of `h_n`,
  `d(h_n(f_n(x)), f′_n(x)) ≤ 4ε_n`, and on each compact ball the `h_n` converge to `e` uniformly
  along `𝒰`, because their distortion tends to `0`; so `d(e ∘ f_n, f′_n)` tends to `0` uniformly
  on `B̄(p_n, R)` along `𝒰`, for every `R`. For `φ` continuous with bounded support on `Y′`, `φ ∘ e`
  is such a function on `Y`; both `φ ∘ e ∘ f_n` and `φ ∘ f′_n` vanish off a ball `B̄(p_n, S)` whose
  `m_n`-mass stays bounded (the first bullet, tested on a bump function), and `φ` is uniformly
  continuous, so `∫ φ ∘ e dm = ∫ φ dm′`. Both measures are finite on compact sets of a proper
  space, hence regular, and regular measures with the same integrals of continuous functions with
  compact support are equal (Mathlib
  `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported`), so `e_* m = m′`.

**Checks.**

- `([−i, i], Lebesgue, 0)` converges to `(ℝ, Lebesgue, 0)`. Testing on all bounded continuous
  functions would be meaningless: `φ = 1` has infinite integral against Lebesgue measure on `ℝ`.
- On the constant carrier `[0, 1]` with base point `0`, the measures `Leb/i + (1 − 1/i)δ₀` converge
  to `([0, 1], δ₀, 0)`: the limit measure does not have full support. The limit is not the
  one-point space `({0}, δ₀, 0)`, which is the limit in the Gromov–Prokhorov distance of
  OptimalTransport §15.6, a distance that sees only the supports.
- The integral is over the ball: `X_n = [0, 1] ∪ {n} ⊂ ℝ` with `m_n = Leb|[0,1] + δ_n` and base
  point `0` converges to `([0, 1], Leb, 0)`, yet for every Borel `f_n : X_n → [0, 1]` the integral
  of `φ = 1` over all of `X_n` is `2`, not `1`.

### 1.7 Ultralimits of pointed metric spaces

Let `𝒰` be an ultrafilter on a set `I` (Mathlib `Ultrafilter`; every ultrafilter is allowed, the
principal ones included) and `(X_i, p_i)`, `i ∈ I`, pointed pseudometric spaces (Mathlib
`PseudoMetricSpace`), metric spaces in particular. A statement holds for
`𝒰`-almost all `i` if the set of the `i` at which it holds belongs to `𝒰`. A real family that is
bounded for `𝒰`-almost all `i` has exactly one limit along `𝒰`, written `lim_𝒰`, because closed
bounded intervals are compact (Mathlib `IsCompact.ultrafilter_le_nhds'`). A family `x = (x_i)`,
`x_i ∈ X_i` for every `i`, is bounded if for some `R`, `d(x_i, p_i) ≤ R` for `𝒰`-almost all `i`;
the bounded families form the type `BoundedFamily 𝒰 X p`. On the bounded families
`d_𝒰(x, x′) = lim_𝒰 d(x_i, x′_i)` is a pseudometric with finite values, and the ultralimit
`(X_𝒰, p_𝒰)` is its metric quotient, the set of classes of bounded families for the relation
`d_𝒰(x, x′) = 0` with the distance induced by `d_𝒰` (Mathlib `SeparationQuotient`), pointed at the
class `p_𝒰` of `(p_i)` (Kleiner–Leeb, §2.4.2, p. 131, for a sequence of pointed metric spaces
along an ultrafilter on `ℕ` that is not principal, with the families bounded at every index, which
give the same space by the second bullet below). `[x]` is the class of a bounded family `x`, and
`x` represents `ξ ∈ X_𝒰` if `x` is bounded and `[x] = ξ`. The ultralimit of a constant family
`(X, p)` is the ultrapower of `(X, p)` along `𝒰`. The `X_i` are arbitrary pseudometric spaces:
neither properness nor completeness is assumed, and no convergence is asked.

**Spaces without base points.** Let `Z_i`, `i ∈ I`, be metric spaces, some of which may be empty,
such that for some `D` all distances of `Z_i` are at most `D` for `𝒰`-almost all `i`. Their
ultralimit `Z_𝒰` is formed in the same way from the families `z = (z_i)` that are defined for
`𝒰`-almost all `i`, that is, with `z_i ∈ Z_i` for the `i` of some set of `𝒰` (the type
`PartialFamily 𝒰 Z`, whose families take values `z_i` in `Option Z_i` and are defined where the
value is not `none`): `d_𝒰(z, z′) = lim_𝒰 d(z_i, z′_i) ≤ D`, taken over the indices at which both
families are defined, is a pseudometric on them, and `Z_𝒰` is its metric quotient. Families
defined at every index would not do: there is none as soon as one `Z_i` is empty.

**Countably incomplete ultrafilters.** `𝒰` is countably incomplete if some sequence of sets of `𝒰`
has empty intersection. Equivalently, some `n : I → ℕ` tends to infinity along `𝒰`
(`Filter.Tendsto n 𝒰 Filter.atTop`): take for `n(i)` the largest `k` such that `i` lies in each of
the first `k` sets, and conversely the sets `{i : n(i) ≥ k}`. Equivalently, `𝒰` is not closed
under countable intersections (it is not a `CountableInterFilter` of Mathlib). A principal
ultrafilter is not countably incomplete; every other ultrafilter on a countable set is, in
particular every ultrafilter on `ℕ` finer than `atTop`, such as Mathlib's `Filter.hyperfilter ℕ`.

Prove (proved here), for every ultrafilter `𝒰` unless a statement puts a condition on it:

- *The pseudometric* (`exists_pseudoMetricSpace_boundedFamily`). For bounded `x, x′`,
  `d(x_i, x′_i) ≤ d(x_i, p_i) + d(p_i, x′_i)` is bounded for `𝒰`-almost all `i`, so `d_𝒰` has
  finite values; `d_𝒰(x, x) = 0`, the symmetry and the triangle inequality are limits along `𝒰`
  of the same statements at every index. The same holds
  for the families of the second paragraph, at the indices at which the families are defined.
- *Representatives.* The distance of two points of `X_𝒰` is the limit along `𝒰` of the distances
  of any representatives, `d(ξ, ξ′) = lim_𝒰 d(x_i, x′_i)`; in particular
  `d(ξ, p_𝒰) = lim_𝒰 d(x_i, p_i)`, and two bounded families represent the same point exactly when
  `d(x_i, x′_i) → 0` along `𝒰`. If `x` represents `ξ`, `x′` is a family, `ε_i → c` along `𝒰` and
  `d(x_i, x′_i) ≤ ε_i` for `𝒰`-almost all `i`, then `x′` is bounded and `d(ξ, [x′]) ≤ c`; for
  `c = 0` this says that a family within `ε_i → 0` of a representative of `ξ` is a representative
  of `ξ`. Hence families that agree for `𝒰`-almost all `i` represent the same point (they are one
  element of Mathlib's `Filter.Product`); a family that is given only for `𝒰`-almost all `i`, and
  bounded there, has one class whatever values complete it (`p_i` will do); and every point has a
  representative with `d(x_i, p_i) ≤ R` at every index, so that the families bounded at every
  index, with the same relation, give the same space.
- *Near representatives.* If `x` represents `ξ` and `d(ξ, ξ′) < ε`, then `ξ′` has a representative
  `x′` with `d(x_i, x′_i) < ε` at every index `i`: take a representative of `ξ′` and replace its
  term by `x_i` at the indices, forming a set outside `𝒰`, where it is not within `ε` of `x_i`.
- *Completeness* (`completeSpace_separationQuotient_boundedFamily`). If `X_i` is complete for
  `𝒰`-almost all `i`, then `X_𝒰` is complete. Route: a sequence with `d(ξ_n, ξ_(n+1)) < 2^(−n)`
  has, by the previous bullet, representatives `x^n` with `d(x^n_i, x^(n+1)_i) < 2^(−n)` at every
  index; at the indices where `X_i` is complete the
  sequence `(x^n_i)_n` has a limit `x_i`, with `d(x^n_i, x_i) ≤ 2^(1−n)`, so `x` is bounded and
  `d(ξ_n, [x]) ≤ 2^(1−n)` (Mathlib `Metric.complete_of_convergent_controlled_sequences`). If `𝒰` is
  countably incomplete, `X_𝒰` is complete whatever the `X_i` are (Kleiner–Leeb, Lemma 2.4.2,
  p. 132, for an ultrafilter on `ℕ` that is not principal): for `n : I → ℕ` tending to
  infinity along `𝒰`, the family `x_i = x^(n(i))_i` has `d(x^k_i, x_i) ≤ 2^(1−k)` at the indices
  with `n(i) ≥ k`.
- *Induced maps.* Let `(Y_i, q_i)` be pointed pseudometric spaces, `f_i : X_i → Y_i` maps such that,
  for one `K ≥ 0` and for `𝒰`-almost all `i`, `f_i` is `K`-Lipschitz (Mathlib `LipschitzWith`) and
  `f_i(p_i) = q_i`. Then `f_𝒰([x]) = [(f_i(x_i))]` is a well defined `K`-Lipschitz map
  `X_𝒰 → Y_𝒰` with `f_𝒰(p_𝒰) = q_𝒰`: `d(f_i(x_i), q_i) ≤ K·d(x_i, p_i)` bounds the family, and
  `d(f_i(x_i), f_i(x′_i)) ≤ K·d(x_i, x′_i)` passes to the limit. Composites induce composites and
  identities the identity; if the `f_i` preserve distances, so does `f_𝒰`; so isometries
  `X_i ≃ Y_i` that match the base points induce such an isometry `X_𝒰 ≃ Y_𝒰`.
- *Actions.* Let a monoid `G` act on every `X_i` (Mathlib `MulAction`) by maps that preserve
  distances (Mathlib `IsIsometricSMul`) and fix `p_i`.
  Then `g · [x] = [(g · x_i)]` is well defined, and it is an action of `G` on `X_𝒰` by maps that
  preserve distances and fix `p_𝒰`: these are the induced maps of `x ↦ g · x`, and
  `1 · x_i = x_i`, `(gh) · x_i = g · (h · x_i)` hold at every index.
- *Principal ultrafilters.* If `𝒰` is the principal ultrafilter at `i₀` (Mathlib's
  `pure i₀ : Ultrafilter I`), then every family is bounded, `lim_𝒰` is the value at `i₀`, and
  `[x] ↦ x_(i₀)` is an isometry of `X_𝒰` onto `X_(i₀)` that sends `p_𝒰` to `p_(i₀)` when `X_(i₀)` is
  a metric space; in general, sending `[x]` to the class of `x_(i₀)` is such an isometry onto the
  metric quotient of `X_(i₀)`.
- *Constant families.* In the ultrapower of `(X, p)` write `[a]` for the class of the constant
  family with value `a ∈ X`. The map `a ↦ [a]` from `X` to `X_𝒰` preserves distances, sends `p`
  to `p_𝒰`, and satisfies `[g · a] = g · [a]` for an action as above. It is onto when `X` is
  proper: a bounded family lies in a compact ball for `𝒰`-almost all `i`, so it converges along
  `𝒰` to some `a ∈ X`, and then it represents `[a]`. When `𝒰` is countably incomplete it is onto
  only then: if a ball contains a sequence `(a_k)` without convergent subsequence and `n : I → ℕ`
  tends to infinity along `𝒰`, the family `(a_(n(i)))` represents no `[a]`.
- *Limits of sets.* For subsets `S_i ⊆ X_i` let `S_𝒰 ⊆ X_𝒰` be the set of the points that have a
  representative `x` with `x_i ∈ S_i` for `𝒰`-almost all `i`; when no `S_i` is empty these are the
  points with a representative in `∏ S_i`. If `𝒰` is countably incomplete, `S_𝒰` is closed; and
  for every `𝒰`, `S_𝒰` is closed if `S_i` is closed for `𝒰`-almost all `i`. Route: let `x`
  represent a point `ξ` of the closure of `S_𝒰`, and let `r_i` be the distance from `x_i` to
  `S_i`, which is nonempty for `𝒰`-almost all `i`. For `ε > 0` a point of `S_𝒰` within `ε` of `ξ`
  has a representative in the `S_i` whose terms are within `ε` of `x_i` for `𝒰`-almost all `i`,
  so `r_i → 0` along `𝒰`. If `n : I → ℕ` tends to infinity along `𝒰`, points `s_i ∈ S_i` with
  `d(x_i, s_i) < r_i + 1/(n(i) + 1)` form a representative of `ξ`. If `𝒰` is not countably
  incomplete, the sets `{i : r_i < 1/k}` of `𝒰` have their intersection in `𝒰`; there `r_i = 0`,
  so `x_i ∈ S_i` at the indices where moreover `S_i` is closed.
- *Spaces without base points.* For the `Z_i` of the second paragraph, the distance of two points
  of `Z_𝒰` is the limit of the distances of any representatives; `Z_𝒰` is empty exactly when `Z_i`
  is empty for `𝒰`-almost all `i`; and for the principal ultrafilter at `i₀` it is `Z_(i₀)`. If
  `b = (b_i)` is a family defined for `𝒰`-almost all `i`, let `(Z′_i, b′_i)` be `(Z_i, b_i)` at
  the indices at which `b` is defined and a one-point space at the others: every family of the
  `Z′_i` is bounded, and restricting families to those indices is an isometry of the ultralimit
  of the pointed spaces `(Z′_i, b′_i)` onto `Z_𝒰`. So the statements above hold for `Z_𝒰`, which
  does not depend on base points.
- *Rescaled ultralimits.* For real numbers `s_i`, any of which may vanish, the rescaled ultralimit
  of the `(X_i, p_i)` with the scales `s_i` is the ultralimit of the pointed pseudometric spaces
  `(X_i, |s_i|·d, p_i)`: its bounded families are those with `|s_i|·d(x_i, p_i)` bounded for
  `𝒰`-almost all `i`, its distance is `lim_𝒰 |s_i|·d(x_i, x′_i)`, and the statements above apply
  to it. `(X_i, |s_i|·d)` is complete when `X_i` is complete or `s_i = 0`, so the rescaled
  ultralimit is complete if `X_i` is complete for `𝒰`-almost all `i`; it is a point if `s_i = 0`
  for `𝒰`-almost all `i`. Where `s_i > 0` and `X_i` is a metric space, `(X_i, s_i·d)` is the
  rescaled space of 2.1.
- *Comparison with 1.1.* Let the `X_i` be metric spaces. (i) If `X_𝒰` is proper, then
  `(X_i, p_i)` converges to `(X_𝒰, p_𝒰)` along `𝒰` in the sense of 1.1. (ii) If `(X_i, p_i)`
  converges in the sense of 1.1, along a filter `l` on `I`, to a proper `(Y, q)`, and `𝒰` is a
  countably incomplete ultrafilter finer than `l` (`𝒰 ≤ l`), then there is an isometry of `X_𝒰`
  onto `Y` that sends `p_𝒰` to `q` (`PointedGHConverges.exists_isometryEquiv_ultralimit`; compare
  Kleiner–Leeb, Lemma 2.4.3, p. 132, where for a precompact sequence the ultralimit is a limit
  point of the sequence in the pointed Gromov–Hausdorff topology). In particular a proper limit of
  a sequence is its ultralimit along every ultrafilter on `ℕ` that is not principal. Route.
  (i) For `R, ε > 0` choose finitely many points
  `ξ^1 = p_𝒰, …, ξ^m` such that every point of the compact ball `B̄(p_𝒰, R + 1)` is within `ε/6`
  of one of them, and representatives `x^a`, with `x^1 = (p_i)`. For `𝒰`-almost all `i` the
  distances `d(x^a_i, x^b_i)` are within `ε/6` of `d(ξ^a, ξ^b)`, and every point of `B̄(p_i, R)`
  is at distance less than `ε/3` from some `x^a_i`: otherwise points `z_i ∈ B̄(p_i, R)` at distance
  at least `ε/3` from all the `x^a_i`, for `𝒰`-almost all `i`, would represent a point of
  `B̄(p_𝒰, R)` at distance at least `ε/3` from every `ξ^a`. At such an `i` send `p_i` to `p_𝒰` and
  every other `z ∈ B̄(p_i, R)` to a `ξ^a` with `d(z, x^a_i) < ε/3`: the distortion on the ball is
  at most `5ε/6`, and a point of `B̄(p_𝒰, R − ε)` is within `ε/6` of a `ξ^a` with
  `x^a_i ∈ B̄(p_i, R)`, whose image is within `ε/2` of `ξ^a`. (ii) Let `E_k`, a set of `l`, consist
  of the indices with a `(k, 1/k)`-approximation to `(Y, q)`, let `n : I → ℕ` tend to infinity
  along `𝒰`, and let `m(i)` be the largest `k ≤ n(i)` with `i ∈ E_1 ∩ … ∩ E_k`; it tends to
  infinity along `𝒰`. Where `m(i) ≥ 1` let `f_i` be an `(m(i), 1/m(i))`-approximation. For a
  bounded family `x` the points `f_i(x_i)` lie in one compact ball of `Y` for `𝒰`-almost all `i`,
  so they converge along `𝒰`; as `|d(f_i(x_i), f_i(x′_i)) − d(x_i, x′_i)| ≤ 1/m(i)`, the limit
  `Φ([x])` depends only on the class and `Φ` preserves distances, and `Φ(p_𝒰) = q`. `Φ` is onto:
  for `y ∈ Y` and the indices with `m(i) − 1/m(i) ≥ d(y, q)` choose `x_i ∈ B̄(p_i, m(i))` with
  `d(f_i(x_i), y) ≤ 2/m(i)` (the factor `2` as in the third Check of 1.1); then
  `d(x_i, p_i) ≤ d(y, q) + 3/m(i)`, so `x` is bounded, and `Φ([x]) = y`.

*Needs:* 1.1 (for the comparison); Mathlib `PseudoMetricSpace`, `Ultrafilter`, `Filter.Tendsto`,
`Filter.Eventually`, `Filter.IsBoundedUnder`, `Filter.limUnder`, `Filter.Product`,
`IsCompact.ultrafilter_le_nhds'`, `SeparationQuotient`, `SeparationQuotient.instMetricSpace`,
`LipschitzWith`, `Isometry`, `IsometryEquiv`, `MulAction`, `IsIsometricSMul`, `CompleteSpace`,
`Metric.complete_of_convergent_controlled_sequences`,
`ProperSpace`, `CountableInterFilter`, `Filter.hyperfilter`, `Ultrafilter.eq_pure_of_finite`.

**Checks.**

- On a finite index set every ultrafilter is principal (Mathlib `Ultrafilter.eq_pure_of_finite`),
  and the ultralimit is one of the spaces. For `I = {0, 1, 2}` and spaces of `3`, `2` and `4`
  points, the `24` families fall into `3`, `2` and `4` classes for the principal ultrafilters at
  `0`, `1` and `2`.
- The ultrapower of `(ℚ, 0)` along a principal ultrafilter is `ℚ`, which is not complete. Along an
  ultrafilter on `ℕ` that is not principal it is `(ℝ, 0)`, through `[x] ↦ lim_𝒰 x_i`: every real is
  the limit of a sequence of rationals. The constant family `(ℚ, 0)` converges both to `(ℚ, 0)`
  and to `(ℝ, 0)`, along every filter (1.1, API): the ultralimit is the proper one of the two
  limits, as (ii) says, and (ii) fails for a principal ultrafilter, which is finer than itself.
- Along every ultrafilter on `ℕ` that is not principal, `([−i, i], 0)` has the ultralimit `(ℝ, 0)`
  and `([−i, i], i)` the ultralimit `([0, ∞), 0)` (1.1, first Check): in the second the bounded
  families are the `x_i = i − a_i` with `(a_i)` bounded, `a_i ≥ 0`, and `[x] ↦ lim_𝒰 a_i`.
- Properness cannot be dropped in (ii), nor for the constant families: let `X = ℕ` with distance
  `1` between distinct points, complete and not proper, and `𝒰` an ultrafilter on `ℕ` that is not
  principal. The constant sequence `(X, 0)` converges to `(X, 0)`, but the ultrapower is
  uncountable: the sequences `n ↦ ⌊r·2ⁿ⌋`, `0 ≤ r < 1`, differ from one another at all large `n`,
  so they represent different points.
- Limits of sets: in the ultrapower of `(ℝ, 0)`, which is `ℝ`, the sets `S_i = (0, 1]` give
  `S_𝒰 = (0, 1]`, not closed, for a principal ultrafilter and for every ultrafilter that is not
  countably incomplete. Along an ultrafilter on `ℕ` that is not principal `S_𝒰 = [0, 1]`: the
  family `(1/(i + 1))` represents `[0]`.
- One Lipschitz constant is needed: for `f_i(x) = i·x` on `ℝ`, `i ≥ 1`, the families `(1/i)` and
  `(0)` represent the same point of the ultrapower of `(ℝ, 0)` along an ultrafilter on `ℕ` that
  is not principal, and their images `(1)` and `(0)` do not.

### Examples

Intervals `[−i, i]` with central or end base points; round spheres of growing radius; the scaled
lattices `(1/i)ℤ`; finite spaces `{0, a}`; Lebesgue measure on growing intervals; the measures
`Leb/i + (1 − 1/i)δ₀` on `[0, 1]`; the ultrapowers of `ℚ`, of `ℝ` and of a countable discrete
space.

### Dependencies

1.1 uses Mathlib's balls and thickenings and, for the comparison with Dong–Song, Tau Ceti's length
spaces. 1.2 uses 1.1, Tau Ceti's metric couplings and
distortion, and the formula of GromovHausdorffProkhorov §1.4. 1.3 uses 1.1 and Tau Ceti's ultrafilter
limits and compact isometries. 1.4 uses 1.1 and Tau Ceti's length spaces, and its first Check the
example of 2.2. 1.5 uses 1.1–1.3 and Tau Ceti's
couplings. 1.6 uses 1.1, 1.3, Tau Ceti's metric measure spaces and, for the uniqueness of proper
limits, Mathlib's determination of regular measures by their integrals. 1.7 uses Mathlib's
ultrafilters and metric quotient, and 1.1 for the comparison and in its Checks.

## Layer 2: Rescaled spaces, tangent cones and asymptotic cones

### 2.1 Rescaled spaces

For `c > 0` define the rescaled space `Rescaled c X` of a metric space `X` as a copy of `X`, whose
point `⟨x⟩` stands for `x`, carrying the metric `c·d` (`Rescaled.instMetricSpace`); under the
identification it has the same topology, uniformity and Borel sets as `X`. For a measure `m` on `X`
and `a > 0`, the rescaled metric measure space carries `a·m`. No pinned library has rescaling of
noncompact spaces; GromovHausdorffProkhorov §3.7 scales compact classes. Prove (proved here):

- the identification `x ↦ ⟨x⟩` is a dilation of ratio `c` (Mathlib `Dilation`), and rescaling by
  `c` and then by `c′` is rescaling by `cc′`;
- the rescaled space is proper, complete or a length space exactly when `X` is (Tau Ceti
  `TauCeti.IsLengthSpace`: lengths of curves scale by `c`);
- rescaling commutes with convergence: if `(X_i, p_i)` converges to `(Y, q)`, then the rescalings
  by `c` converge to the rescaling of `Y` by `c`, since an `(R, ε)`-approximation for `d` is a
  `(cR, cε)`-approximation for `c·d`; likewise for pmGH convergence with the measures scaled by any
  `a_n → a > 0`.

*Needs:* 1.1, 1.6; Mathlib `Dilation`, `ProperSpace`, `CompleteSpace`; Tau Ceti
`TauCeti.IsLengthSpace`.

**Checks.**

- The rescaling of `ℝ` by `c` is isometric to `ℝ` by `x ↦ cx`, and so is the rescaling of any
  normed space; the rescaling of `{0, 1}` by `2` is `{0, 2}`, which is not isometric to `{0, 1}`.

### 2.2 Tangent cones

A tangent cone of a metric space `X` at `x`, `IsTangentCone x y`, is a proper pointed metric space
`(Y, y)` such that, for some sequence `t_n → 0⁺`, that is for the scale factors `c_n = t_n⁻¹ → ∞`,
the rescalings `(X, t_n⁻¹d, x)` converge to `(Y, y)` (Mohsen, introduction, after Gromov;
Sun–Zhang §2.1). A tangent cone along base points `x_n → x` uses
`(X, t_n⁻¹d, x_n)` (Mohsen, Theorem A). `X` has a unique tangent cone at `x` if it has one and all
its tangent cones at `x` are pointed-isometric. A point `x` is regular of dimension `n` if `(ℝⁿ, 0)`
is the unique tangent cone of `X` at `x`, and singular if it is regular of no dimension (BPS, §1,
after (1.3); DSS, condition (1.3); Székelyhidi, Theorem 36). *Needs:* 1.1, 1.3, 2.1; Mathlib
`ProperSpace`.

API, proved here:

- If the rescalings converge as `t → 0⁺` to a proper `(Y, y)`, then `(Y, y)` is the unique tangent
  cone at `x` (`isTangentCone_unique_of_tendsto`, from 1.3); the convergence as `t → 0⁺` holds
  exactly when it holds along every sequence `t_n → 0⁺`.
- The tangent cones at `x` form a set invariant under rescaling: if `(Y, d_Y, y)` is one, so is
  `(Y, c·d_Y, y)` for every `c > 0`, along `t_n/c` (2.1).
- Tangent cones are local: an open neighbourhood `U` of `x` with the restricted metric has the same
  tangent cones at `x` as `X`, since the balls `B̄(x, R t_n)` eventually lie in `U`. Hence a point
  with a neighbourhood isometric to an open subset of `ℝⁿ` is regular of dimension `n`.
- A pointed isometry between neighbourhoods carries tangent cones to tangent cones.

**Checks.**

- In `[0, 1]` the unique tangent cone at an interior point is `(ℝ, 0)` and at `0` it is
  `([0, ∞), 0)`.
- A proper pointed space `(Y, y)` with, for every `c > 0`, a surjective dilation of ratio `c` fixing
  `y` is its own unique tangent cone at `y`: every rescaling is pointed-isometric to `(Y, y)`.
  Finite-dimensional normed spaces are examples.
- Tangent cones need not be unique: `X = {0} ∪ {4^(−k) : k ≥ 0} ⊂ ℝ` has the tangent cones
  `({0} ∪ 4^ℤ, 0)` along `t_k = 4^(−k)` and `({0} ∪ 2·4^ℤ, 0)` along `t_k = 2·4^(−k)`, which are not
  pointed-isometric: `1` is a distance from the base point in the first and not in the second.
- `X = {0} ∪ {2^(−2^j) : j ≥ 1}` with `t_j = 2^(−2^j)/(1 + 1/j)` has the tangent cone `({0, 1}, 0)`:
  the point `2^(−2^j)` rescales to `1 + 1/j`, larger points escape to infinity and smaller ones
  collapse to `0`. The closed unit balls of the rescalings are `{0}` together with points below
  `2^(1−2^j)` and converge to `{0}`: this is why 1.1 covers only `B̄(q, R − ε)`.
- A connected, finite-dimensional, boundaryless smooth Riemannian manifold `M` whose distance is
  its Riemannian distance (Mathlib `IsRiemannianManifold`) has at every point `x` the unique
  tangent cone `(T_xM, g_x)`, isometric to `(ℝⁿ, 0)`. Route: in a chart whose differential at `x`
  is an isometry, the metric is within a factor `1 ± δ` of `g_x` on a small convex ball, so the
  Riemannian distance is within that factor of the chart distance there (Tau Ceti
  `TauCeti.Manifold.riemannianEDist_le_mul` and
  `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`, with the restriction to open
  submanifolds of Completed/HopfRinow Layer 0).
- Along moving base points the limits need not be tangent cones at `x`: in `[0, 1]` at `x = 0`,
  the base points `x_n = t_n` give `([0, ∞), 1)`, the base points `x_n = √t_n` give `(ℝ, 0)`, and
  `x_n = 0` gives `([0, ∞), 0)`.

### 2.3 Measured tangent cones

For a pointed metric measure space `(X, m, x)` (1.6), a measured tangent cone at `x` is a pointed
metric measure space `(Y, m_Y, y)` with `Y` proper such that, for some `t_n → 0⁺`, the rescaled
spaces `(X, t_n⁻¹d, m(B̄(x, t_n))⁻¹ m, x)` converge to it in the pmGH sense (1.6). The
normalization gives the unit ball of each rescaled space mass `1`, the renormalization of
Sun–Zhang §2.2 applied to rescalings; `m(B̄(x, t)) > 0` because `x` lies in the support. Prove
(proved here):

- two measured tangent cones at `x` along the same sequence `t_n` are isometric by an isometry
  that matches the base points and carries one measure to the other (1.6, uniqueness of proper
  limits); if the normalized rescalings converge to a proper `(Y, m_Y, y)` along every sequence
  `t_n → 0⁺`, every measured tangent cone at `x` is isometric to it in this way, and it is called
  the measured tangent cone at `x`;
- if `m(B̄(x, t))/t^N → θ ∈ (0, ∞)`, the rescalings normalized by `t^(−N)` converge along the same
  sequence to `(Y, θ·m_Y, y)` (2.1).

*Needs:* 1.6, 2.1, 2.2; Tau Ceti `TauCeti.MetricMeasureSpace`.

**Checks.**

- `(ℝⁿ, Lebesgue)` has at every point the measured tangent cone `(ℝⁿ, Leb/ω_n, 0)`, `ω_n` the volume
  of the unit ball: for every `t`, `y ↦ (y − x)/t` is an isometry of the normalized rescaling onto
  it, carrying `(ω_n tⁿ)⁻¹ Leb` to `Leb/ω_n`. With the normalization `t^(−n)` the limit is
  `(ℝⁿ, Leb, 0)` (`θ = ω_n`).
- `([0, ∞), Lebesgue)` at `0`: the unit ball has mass `1`, and the measured tangent cone is
  `([0, ∞), Leb, 0)`, through the isometries `y ↦ y/t`.

### 2.4 Asymptotic cones

An asymptotic cone of a metric space `X` is a proper pointed space `(Y, y)` such that, for some base
point `p` and some `t_n → ∞`, the rescalings `(X, t_n⁻¹d, p)` converge to `(Y, y)` (Sun–Zhang §2.1).
Prove (proved here): the convergence does not depend on the base point, with the same limit base
point `y`, since `d(p, p′)/t_n → 0` (Sun–Zhang §2.1, the remark before Lemma 2.3); the set of
asymptotic cones is invariant under rescaling (Sun–Zhang, Lemma 2.3, second statement); `X` has a
unique asymptotic cone if it has one and all are pointed-isometric. *Needs:* 1.1, 1.3, 2.1.

**Checks.**

- A nonempty compact space has the one-point space as unique asymptotic cone.
- `ℤ ⊂ ℝ` has the unique asymptotic cone `(ℝ, 0)` at every base point.
- `[0, ∞)` with base point `5` has the asymptotic cone `([0, ∞), 0)`: the limit base point is the
  end, not a point at distance `5` from it.
- `{0} ∪ {4^k : k ≥ 0} ⊂ ℝ` has the two asymptotic cones `({0} ∪ 4^ℤ, 0)` and `({0} ∪ 2·4^ℤ, 0)`, as
  in 2.2.

### 2.5 Tangent and asymptotic cones as ultralimits

Prove (proved here): let `X` be a metric space, `x ∈ X`, `t_n > 0` with `t_n → 0⁺` or `t_n → ∞`,
and `𝒰` an ultrafilter on `ℕ` that is not principal. If the rescalings `(X, t_n⁻¹d, x)` converge
to a proper `(Y, y)`, that is, if `(Y, y)` is a tangent cone of `X` at `x` (2.2) or an asymptotic
cone of `X` (2.4) along `t_n`, then there is an isometry onto `Y` of the ultralimit along `𝒰` of
the rescalings (1.7) that sends its base point to `y` (1.7, comparison (ii), for the filter
`atTop`). For `t_n → ∞` that ultralimit is the asymptotic cone of Kleiner–Leeb, §2.4.3, p. 133,
with the scale factors `t_n` and the constant base point `x`. That ultralimit exists for every
`X`, `x` and `t_n`, also where the rescalings converge to no proper space (Check). *Needs:* 1.3,
1.7, 2.1, 2.2, 2.4.

**Checks.**

- The ultralimit exists where no limit does. For `X = {0} ∪ {4^(−k) : k ≥ 0}` (2.2, third Check)
  let `t_n = 4^(−n)` for even `n` and `t_n = 2·4^(−n)` for odd `n`. The rescalings `(X, t_n⁻¹d, 0)`
  converge to no proper space, since by 1.3 it would be both of the tangent cones found there.
  Their ultralimit along an ultrafilter `𝒰` on `ℕ` that is not principal is `({0} ∪ 4^ℤ, 0)` if the
  even numbers form a set of `𝒰` and `({0} ∪ 2·4^ℤ, 0)` if not, by 1.7, comparison (ii), for the
  filter of the subsets of `ℕ` that contain all large even, respectively odd, numbers.

### Examples

Tangent cones of intervals, of Riemannian manifolds and of the lacunary sets `{0} ∪ {4^(−k)}` and
`{0} ∪ {2^(−2^j)}`; limits along moving base points in `[0, 1]`; Lebesgue measure; asymptotic
cones of compact spaces, of `ℤ`, of a half-line and of `{0} ∪ {4^k}`; the rescalings of
`{0} ∪ {4^(−k)}` along an alternating sequence of scales.

### Dependencies

2.1 uses 1.1, 1.6, Mathlib's dilations and Tau Ceti's length spaces. 2.2 uses 1.1, 1.3 and 2.1;
its Riemannian Check uses Tau Ceti's distance comparisons and Completed/HopfRinow Layer 0. 2.3
uses 1.6, 2.1 and 2.2. 2.4 uses 1.1, 1.3 and 2.1. 2.5 uses 1.3, 1.7, 2.1, 2.2 and 2.4.

## Layer 3: The Euclidean cone over a metric space

### 3.1 The cone metric

For a metric space `Z`, the Euclidean cone `C(Z)` is `[0, ∞) × Z` with `{0} × Z` collapsed to the
vertex `o`, written `[r, z]`; its carrier `EuclideanCone Z` consists of the vertex and the points
with `r > 0`. Its distance `coneDist` is `d(o, o) = 0`, `d(o, [r, z]) = r` and
`d([r,z],[s,w])² = r² + s² − 2rs·cos(min(π, d_Z(z,w)))` (Ketterer, introduction and Definition 5.1
with `K = 0`; BBI, Chapter 3, as used in BPS §3.2). Prove that it is a metric (proved here,
`exists_metricSpace_euclideanCone`: some metric structure on `EuclideanCone Z` has `coneDist` as its
distance): positivity holds because `min(π, d_Z)` is a metric and the formula is the Euclidean distance of the points `r·e^{i0}`
and `s·e^{iθ}` of the plane with `θ = min(π, d_Z(z,w))`;
the triangle inequality follows by placing three points in the plane with angles
`θ₁₂, θ₂₃` and comparing with `θ₁₃ ≤ θ₁₂ + θ₂₃`, and, when `θ₁₂ + θ₂₃ ≥ π`, from
`d(1,2) + d(2,3) ≥ r₁ + r₃ ≥ d(1,3)`. *Needs:* Mathlib `Real.cos`, `MetricSpace`; for the API
below, Mathlib `Dilation`, `EuclideanSpace`, `Metric.sphere`, `InnerProductGeometry.angle`,
`InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq`,
`InnerProductGeometry.angle_le_angle_add_angle` and Tau Ceti `TauCeti.intrinsicEDist`.

API, proved here:

- The radius `[r, z] ↦ r` is the distance to `o`; for `c > 0` the map `[r, z] ↦ [cr, z]` is a
  surjective dilation of ratio `c` fixing `o` (Mathlib `Dilation`).
- The unit sphere `S^(n−1)` of `ℝⁿ` with the angle metric is a metric space (`AngleSphere n`, with
  the instance `AngleSphere.instMetricSpace`: the triangle inequality is
  `InnerProductGeometry.angle_le_angle_add_angle`, and two unit vectors at angle `0` are equal by
  `InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq`), its chord is `2 sin(angle/2)`, and for
  `n ≥ 2` the angle metric is the intrinsic metric `TauCeti.intrinsicEDist` of the chordal sphere:
  chord and angle give the same lengths of curves, and an arc of a great circle has length the
  angle. For `n = 1` the angle metric makes `S⁰ = {±1}` the two-point space of diameter `π`, which
  the isometry below needs, while no path joins the two points and their intrinsic distance is `∞`.
- For every `n ≥ 0`, the map sending `o` to `0` and `[r, u]` to `r·u` is a bijection of
  `C(S^(n−1))` onto `ℝⁿ` that carries `coneDist` to the Euclidean distance
  (`exists_equiv_euclideanCone_angleSphere`): an isometry, since
  `|ru − sv|² = r² + s² − 2rs⟨u, v⟩` and angles lie in `[0, π]`, and onto, since every `x ≠ 0` is
  `‖x‖·(x/‖x‖)`. For `n = 0` both spaces are a point.

**Checks.**

- With the chordal metric of `Metric.sphere 0 1` the map `[r, u] ↦ r·u` is not an isometry of the
  cone onto `ℝⁿ` for `n ≥ 1` (for `n = 0` the sphere is empty and both cones are a point): for
  antipodal `u, −u`, at chordal distance `2 < π`, the points `[1, u]` and `[1, −u]` are at distance
  `√(2 − 2cos 2) = 2 sin 1 ≈ 1.683`, not `2`.
- Two points at distance `π`, or at distance `4`, give the line `ℝ`; without the truncation at `π`
  the second would put `[1, a]` and `[1, b]` at distance `2|sin 2| ≈ 1.819` instead of `2`.
- The cone over a point is `[0, ∞)`, and the cone over the empty space is the vertex alone.
- For `β = 1/k`, the cone over a circle of length `2πβ` is `ℝ²/(ℤ/k)`, the quotient of the plane by
  the rotations of order `k` with the quotient metric: both distances are
  `√(r² + s² − 2rs·cos θ)` with `θ` the distance of the angles on the circle of length `2π/k`.

### 3.2 Cross-sections, properness and length structure

A cross-section of a pointed metric space `(Y, y)` is a metric space `Z` all of whose distances
are at most `π`, together with an isometry of `C(Z)` onto `Y` sending `o` to `y`. The bound is the
normalization that makes `Z` determined: the cone distance sees only `min(π, d_Z)`, so `d_Z` and
`min(π, d_Z)` give the same cone (3.1, second Check). The bound is on every distance, not on
Mathlib's `Metric.diam`, which is `0` for an unbounded space and would admit `ℝ` as a cross-section
of `C(ℝ)` beside `(ℝ, min(π, d))`.

Prove (proved here unless cited):

- The unit sphere about `o` is isometric to `Z` with the metric `2 sin(min(π, d_Z)/2)`, not `d_Z`;
  this metric has the same topology and the same Cauchy sequences as `d_Z`.
- Every `C(Z)` has the cross-section `(Z, min(π, d_Z))`, through the identity of carriers, and any
  two cross-sections of `(Y, y)` are isometric: an isometry of cones matching the vertices maps
  the unit sphere about one vertex onto the unit sphere about the other, and on distances in
  `[0, π]` the metric `2 sin(d_Z/2)` of the previous bullet determines `d_Z`, since `2 sin(θ/2)` is
  increasing on `[0, π]`.
- *Recognition from dilations.* For a pointed metric space `(Y, y)` write
  `⟪x, x′⟫ = (d(x, y)² + d(x′, y)² − d(x, x′)²)/2`, the inner product at `y`; for a cone at its
  vertex, `⟪[r, z], [s, w]⟫ = rs·cos(min(π, d_Z(z, w)))` and `⟪o, x⟫ = 0`. Then `(Y, y)` has a
  cross-section exactly when there are maps `δ_c : Y → Y`, one for every real `c ≥ 0`, with
  `⟪δ_c x, x′⟫ = c ⟪x, x′⟫` for all `x, x′ ∈ Y` (`exists_crossSection_iff`). When there are, the
  `δ_c` are unique, `δ_0` is the constant `y`, `δ_1` is the identity and `δ_a ∘ δ_b = δ_(ab)`; the
  isometry of every cross-section of `(Y, y)` carries the dilations `[r, z] ↦ [cr, z]` of 3.1 to
  the `δ_c` with `c > 0`, which are therefore called the dilations of `(Y, y)`; and the unit sphere
  `S(y, 1)` with the metric `arccos ⟪u, u′⟫`, which is `2 arcsin(d(u, u′)/2)`, is a cross-section,
  through `[r, u] ↦ δ_r u`. This criterion is the roadmap's own; no source cited here states it,
  and the route proves it in full. Route: in `C(Z)` the dilations, with the constant `o` for
  `c = 0`, satisfy the identity by the formula for `⟪·, ·⟫`. Conversely a point is determined by
  its inner products: if `⟪x, x′⟫ = ⟪x″, x′⟫` for `x′ = x` and for `x′ = x″`, then
  `d(x, x″)² = ⟪x, x⟫ − 2⟪x, x″⟫ + ⟪x″, x″⟫ = 0`. This gives the uniqueness and the three laws, and
  with them `d(δ_a x, δ_b x′)² = a² d(x, y)² + b² d(x′, y)² − 2ab ⟪x, x′⟫`. On the unit sphere
  `⟪u, u′⟫ = 1 − d(u, u′)²/2` lies in `[−1, 1]`, as `d(u, u′) ≤ 2`, so `θ(u, u′) = arccos ⟪u, u′⟫`
  lies in `[0, π]` and vanishes only for `u = u′`. The triangle inequality at `u, v, w` needs a
  proof only when `α = θ(u, v)` and `β = θ(v, w)` are positive with `α + β < π`. Then let
  `t = sin(α + β)/(sin α + sin β)`: by the distance formula `d(u, δ_t v)` and `d(δ_t v, w)` are the
  distances from `t·e^(iα)` to `1` and to `e^(i(α+β))` in the plane, and `t·e^(iα)` lies on the
  segment between these two points, so
  `2 sin(θ(u, w)/2) = d(u, w) ≤ d(u, δ_t v) + d(δ_t v, w) = 2 sin((α + β)/2)`. By the distance
  formula again, `o ↦ y`, `[r, u] ↦ δ_r u` preserves distances, and it is onto because
  `x = δ_r(δ_(1/r) x)` for `r = d(x, y) > 0`. For `Y = {y}` the unit sphere is empty and
  `C(∅) = {o}`.
- `C(Z)` is complete exactly when `Z` is, separable exactly when `Z` is, and proper exactly when
  `Z` is compact (the last is `properSpace_euclideanCone_iff`, for every metric structure on
  `EuclideanCone Z` whose distance is `coneDist`): closed balls about `o` are images of
  `[0, R] × Z`, and the unit sphere is a closed subset of a closed ball.
- For compact `Z`, `(C(Z), o)` is its own unique tangent cone at `o` and its own unique asymptotic
  cone at every base point (2.2 and 2.4, through the dilations of 3.1).
- `C(Z)` is a length space exactly when every two points of `Z` at distance less than `π` are at
  distance equal to the infimum of the lengths of the curves joining them (BBI, Theorem 3.6.17, as
  cited by Ketterer, Remark 5.2).
- *Compatibility with the smooth cone.* If `Z` is a connected, finite-dimensional, boundaryless
  smooth Riemannian manifold whose distance is its Riemannian distance, then the Riemannian
  distance of Tau Ceti's warped metric `Bundle.ContMDiffRiemannianMetric.cone` on
  `TauCeti.Manifold.Cone.radiusDomain × Z` equals the cone distance between `[r, z]` and `[s, w]`.
  Route: a curve `(r(t), z(t))` has speed `√(r′² + r²|z′|²)` for the warped metric, which is also
  its metric speed in `C(Z)`, so its length is at least the cone distance of its endpoints and the
  Riemannian distance is at least the cone distance; for `d_Z(z, w) < π` almost minimizing curves of
  `Z` developed into the plane give the upper bound, and for `d_Z(z, w) ≥ π` curves through small
  radii approach `r + s`.

*Needs:* 2.2, 2.4, 3.1; Tau Ceti `Bundle.ContMDiffRiemannianMetric.cone`,
`TauCeti.Manifold.Cone.radiusDomain`, `TauCeti.IsLengthSpace`; Mathlib `ProperSpace`,
`CompleteSpace`, `Manifold.riemannianEDist`, `IsRiemannianManifold`, `Real.arccos`.

**Checks.**

- `Z = {a, b}` with `d(a, b) = 1` is not a length space at distances less than `π`, and `C(Z)`, two
  rays at angle `1`, is not a length space: `[1, a]` and `[1, b]` are at distance
  `2 sin(1/2) ≈ 0.959`, while every curve between them passes through `o` and has length at least
  `2`.
- The hypothesis that the distance of `Z` is its Riemannian distance cannot be weakened to holding
  on each component: let `Z` be two disjoint unit circles, with the Riemannian distance on each and
  distance `π` between them. Points at radius `1` over different circles are at cone distance `2`
  but at infinite Riemannian distance in the smooth cone, whose positive-radius part is disconnected.
- In the plane at `0`, the half-line at `0` and the tripod at its centre (the cone over three
  points at mutual distance `π`, at its vertex), `δ_c` multiplies by `c` along every ray from the
  base point; the unit spheres with `arccos ⟪u, u′⟫` are the circle with its angle metric, a
  point, and three points at mutual distance `π`. `[0, 1]`
  pointed at `0` has the maps `δ_c x = cx` for `c ≤ 1` and no `δ_c` for `c > 1`: `δ_c(1)` would
  be at distance `c` from `0`. The closed quarter plane pointed at `p = (1, 1)` has no `δ_2`
  either: there `⟪x, x′⟫ = (x − p)·(x′ − p)`, which forces `δ_2 x = 2x − p`, and `2·(0, 0) − p`
  lies outside; pointed at `(0, 0)` it is the cone over an arc of length `π/2`.
- The `δ_c` with `c > 0` are particular dilations (Mathlib `Dilation`) fixing `y`, and to have
  dilations is not enough. In the plane a rotation about `0` followed by `x ↦ cx` is a surjective
  dilation of ratio `c` fixing `0` that is not `δ_c`. The plane with the sup norm has the
  surjective dilations
  `x ↦ cx` of every ratio, so that it is its own tangent cone at `0` (2.2, second Check), and no
  cross-section at `0`: its unit points `(1, 1)`, `(1, 0)`, `(1, −1)` have the inner products
  `1/2`, `1/2`, `−1`, so `arccos ⟪·, ·⟫` takes the values `π/3`, `π/3`, `π` and violates the
  triangle inequality, which it satisfies on the unit sphere of every space with a cross-section;
  and `⟪2u, e⟫ = 1/2`, while `2⟪u, e⟫ = 1`, for `u = (1, 1)`, `e = (1, 0)`.
- The cone over the chordal sphere `Metric.sphere 0 1` of `ℝⁿ`, `n ≥ 1`, is not isometric to `ℝⁿ`
  by any map, `[r, u] ↦ r·u` (3.1, first Check) or another: every curve joining two distinct
  points of the chordal sphere is longer than their chord, which is less than `π` (for `n = 1` no
  curve joins them), so by the length criterion the cone is not a length space, while `ℝⁿ` is.

### 3.3 Cones with Euclidean factors

For `k ≥ 0` a pointed metric space is `k`-symmetric if it is isometric, with base points matched,
to `ℝ^k × C(Z)` with the `ℓ²` product metric (`WithLp 2`) and base point `(0, o)`, for some metric
space `Z` (BPS, Theorem 1.4 (ii) and Lemma 12.16). The space `Z` is not part of the data: `ℝⁿ` is
`k`-symmetric for several `k` with different `Z` (first Check), and nothing here asserts or uses
that `Z` is determined by the pointed space and `k`. Prove (proved here): `ℝ^k × C(Z)` is proper
exactly when `Z` is compact; the maps `(v, [r, z]) ↦ (cv, [cr, z])` are surjective dilations of ratio
`c`, so for compact `Z` it is its own unique tangent cone at `(0, o)`. *Needs:* 2.2, 3.1, 3.2;
Mathlib `WithLp`, `WithLp.prod_dist_eq_of_L2`, `EuclideanSpace`.

**Checks.**

- `ℝⁿ` is `k`-symmetric for every `0 ≤ k ≤ n`, with `Z = S^(n−k−1)`; for `k = n` this uses
  `C(∅) = {o}`.
- With Mathlib's plain product metric, `ℝ × C(S⁰)` is the plane with the sup metric: `(0, 0)` and
  `(1, 1)` are at distance `1` instead of `√2`.

### 3.4 Cone measures

For a complete separable metric space `Z` with a finite Borel measure `m_Z` and a real `N > 0`, the
cone measure on `C(Z)` is the push-forward of `r^(N−1) dr ⊗ m_Z` on `(0, ∞) × Z` by `(r, z) ↦ [r, z]`;
the vertex is null (Ketterer, introduction and Definition 5.1 with `K = 0`, whose exponent `N` is
this `N − 1`; the exponents `n` and `n − 1` of BPS §3.2). Prove (proved here): it is finite on
bounded sets, so `C(Z)` with it is a metric measure space (Tau Ceti `TauCeti.MetricMeasureSpace`);
the ball about the vertex has mass `m_Z(Z)·R^N/N`; and the dilation `δ_c([r, z]) = [cr, z]` of 3.1
multiplies the mass of every Borel set by `c^N`, `μ(δ_c(A)) = c^N μ(A)`, so that the push-forward
of the cone measure `μ` by `δ_c` is `c^(−N) μ`.
*Needs:* 3.1, 3.2; Tau Ceti `TauCeti.MetricMeasureSpace`; Mathlib `MeasureTheory.Measure.prod`,
`MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.map`; for the first Check only, Mathlib
`MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`
and `homeomorphUnitSphereProd`.

**Checks.**

- Over `S^(n−1)`, `n ≥ 1`, with the measure `MeasureTheory.Measure.toSphere` of Lebesgue measure and
  `N = n`, the isometry of 3.1 carries the cone measure to Lebesgue measure on `ℝⁿ`
  (`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` and
  `homeomorphUnitSphereProd`); for `n = 1` the sphere is two points of mass `1`.
- Over a circle of length `2π` with arc length and `N = 2` the unit ball has mass `π`, the area of
  the unit disc; with Ketterer's exponent read as this `N` it would be `2π/3`.

### 3.5 Locally Euclidean points and flat cones

A point of a metric space is locally Euclidean of dimension `n` if it has a neighbourhood that is
isometric, with the restricted metrics, to an open subset of `ℝⁿ`. A flat metric cone of dimension
`n` is a cone `C(Z)` over a nonempty `Z` such that `C(Z)` is a length space (Tau Ceti
`TauCeti.IsLengthSpace`) and all its points other than `o` are locally Euclidean of dimension
`n` (Sun–Zhang, Theorem 1.2 and Example 3.12; the cones with no cone points outside the apex of
DSS, §1). This is the roadmap's reading of a term that those passages use without defining it;
nonemptiness and the length condition exclude the degenerate cones of the last
Check. *Needs:* 2.2, 3.1, 3.2; Mathlib
`EuclideanSpace`, `IsOpen`, `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`; Tau Ceti
`TauCeti.IsLengthSpace`.

API, proved here: every point other than `o` of a flat metric cone of dimension `n` is regular of
dimension `n` (2.2), so `n` is determined by the cone, since `Z` is nonempty and a pointed isometry
of `ℝⁿ` onto `ℝᵐ` is linear (Mathlib `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`), forcing
`n = m`; and for compact `Z` the vertex is regular of dimension `n` exactly when `C(Z)` is isometric
to `ℝⁿ`.

**Checks.**

- The cone `C_β` over a circle of length `2πβ`, `β > 0`, is flat of dimension `2`; its vertex is
  locally Euclidean exactly when `β = 1`. An isometry of a neighbourhood of `o` onto an open subset
  of the plane would carry each small sphere `S(o, ε)` onto a circle of radius `ε`. For `β < 1`,
  `S(o, ε)` has diameter `2ε sin(πβ/2) < 2ε`; for `β > 1`, it holds six points pairwise more than
  `ε` apart, which no circle of radius `ε` does.
- For `n ≥ 1` and a finite group `Γ ⊂ O(n)` acting freely on `S^(n−1)`, `ℝⁿ/Γ` is the cone over
  `S^(n−1)/Γ` and is flat of dimension `n`; for `Γ ≠ 1` the vertex is not locally Euclidean,
  because `S^(n−1)/Γ` has diameter less than `π`. For `n = 0` the quotient is `C(∅) = {o}`, which
  is not a flat cone (last Check).
- The closed half-plane is the cone over an arc of length `π` and is locally Euclidean off its
  boundary line, but it is not a flat cone. At a boundary point `x` with inward unit normal `ν`,
  the point `x + εν` of the circle `S(x, ε)` has no point of that circle at distance `2ε`, since
  `x − εν` lies outside the half-plane; on a circle of the plane every point has one.
- The half-line `C(point)` and the tripod over three points at mutual distance `π` are flat of
  dimension `1`, with a vertex that is not locally Euclidean: `S(o, ε)` has one point, respectively
  three points pairwise `2ε` apart, instead of two.
- Nonemptiness and the length condition are both needed. Without the first, `C(∅) = {o}` would be
  flat of every dimension. Without the second, the two rays at angle `1` over two points at
  distance `1` would be flat of dimension `1`: a ball of radius less than `r sin 1` about a point at
  radius `r` stays on its ray and is an open interval, but the cone is not a length space (3.2,
  first Check).

### 3.6 Ultralimits of cones

Let `𝒰` be an ultrafilter on a set `I` and `Z_i`, `i ∈ I`, metric spaces, some of which may be
empty. Write `o_i` for the vertex of `C(Z_i)`, `δ^i_c` for its dilations (3.1; `δ^i_0` is the
constant `o_i`), `(C_𝒰, o_𝒰)` for the ultralimit of the pointed spaces `(C(Z_i), o_i)` (1.7), and
`Z_𝒰` for the ultralimit of the spaces `(Z_i, min(π, d_(Z_i)))` (1.7, spaces without base points):
its points are the classes of the families `(z_i)` defined for `𝒰`-almost all `i`, and its
distance is `lim_𝒰 min(π, d(z_i, z′_i)) ≤ π`. Prove (proved here), for every ultrafilter:

- *Termwise structure.* If `x, x′` represent `ξ, ξ′ ∈ C_𝒰`, then `⟪x_i, x′_i⟫ → ⟪ξ, ξ′⟫` along `𝒰`,
  for the inner products at `o_i` and at `o_𝒰` (3.2), which are polynomials in three distances
  (1.7). For `c ≥ 0` the family `(δ^i_c x_i)` represents a point `δ_c ξ` that depends only on `ξ`
  (1.7, induced maps: `δ^i_c` is `c`-Lipschitz and fixes `o_i`), and `⟪δ_c ξ, ξ′⟫ = c ⟪ξ, ξ′⟫`.
- *The ultralimit is a cone.* `(C_𝒰, o_𝒰)` has a cross-section, and the maps `δ_c` with `c > 0`
  are its dilations (3.2, recognition). `Z_𝒰` is a cross-section
  (`exists_equiv_euclideanCone_ultralimit`): `o ↦ o_𝒰`,
  `[r, [z]] ↦ [([r, z_i])]` is an isometry of `C(Z_𝒰)` onto `C_𝒰`, where the family `([r, z_i])`
  is completed by `o_i` at the indices at which `z_i` is not defined. Route: the squared distance
  of `[r, z_i]` and `[s, z′_i]` is `r² + s² − 2rs·cos(min(π, d(z_i, z′_i)))`, which tends along
  `𝒰` to the squared cone distance of `[r, [z]]` and `[s, [z′]]`, so the map is well defined and
  preserves distances. It is onto: a representative `x` of a point at distance `r > 0` from `o_𝒰`
  has `x_i = [r_i, z_i]` with `r_i → r` for `𝒰`-almost all `i`, and `([r, z_i])`, at distance
  `|r_i − r|` from it, represents the same point (1.7).
- *Consequences.* `C_𝒰` is the vertex alone exactly when `Z_i` is empty for `𝒰`-almost all `i`;
  for the principal ultrafilter at `i₀` it is `C(Z_(i₀))`, with the cross-section
  `(Z_(i₀), min(π, d))` of 3.2; and `C_𝒰` is complete if `Z_i` is complete for `𝒰`-almost all `i`
  or `𝒰` is countably incomplete (1.7, with 3.2).
- *Rescaling.* Let `x` represent `ξ`, let `t_i > 0` for `𝒰`-almost all `i`, and let
  `y_i ∈ C(Z_i)` be such that `d(δ^i_(t_i) x_i, y_i)/t_i → 0` along `𝒰`; this holds when
  `t_i → ∞` along `𝒰` and, for some `B`, `d(δ^i_(t_i) x_i, y_i) ≤ B` for `𝒰`-almost all `i`. Then
  the family `(δ^i_(1/t_i) y_i)`, with any values at the indices where `t_i ≤ 0`, represents `ξ`:
  `d(x_i, δ^i_(1/t_i) y_i) = d(δ^i_(t_i) x_i, y_i)/t_i` (1.7, representatives).

*Needs:* 1.7, 3.1, 3.2; Mathlib `Real.cos`; for the second Check only, the flat cones of 3.5.

**Checks.**

- An empty term: let `I = ℕ`, `Z_0 = ∅` and, for `i ≥ 1`, `Z_i` two points at distance `π`, so
  that `C(Z_0) = {o}` and `C(Z_i) = ℝ` (3.1, Checks). For an ultrafilter that is not principal,
  and for the principal one at any `i₀ ≥ 1`, `C_𝒰 = ℝ` and `Z_𝒰` is two points at distance `π`,
  although no family `(z_i)` is defined at every index; for the principal ultrafilter at `0`,
  `Z_𝒰 = ∅` and `C_𝒰` is a point.
- Collapse: for `Z_i = {a, b}` with `d(a, b) = 1/i`, `i ≥ 1`, and an ultrafilter on `ℕ` that is
  not principal, `Z_𝒰` is a point and `C_𝒰` is the half-line: the distance of `[r, a]` and
  `[s, b]` in `C(Z_i)`, `√(r² + s² − 2rs·cos(1/i))`, tends to `|r − s|`. Likewise for `Z_i` the
  circle of length `2π/i`, whose distances are at most `π/i`: the cones `C(Z_i)` are flat of
  dimension `2` (3.5, first Check), and their ultralimit, the half-line, is flat of dimension `1`
  (3.5, fourth Check).
- For a constant family `Z` and an ultrafilter on `ℕ` that is not principal: if `Z` is compact,
  `Z_𝒰` is `(Z, min(π, d))` and `C_𝒰` is `C(Z)` (1.7, constant families), in agreement with the
  statement of 3.2 that `C(Z)` is then its own tangent cone at `o`: the rescalings of `C(Z)` at
  `o` are isometric to `C(Z)` by its dilations, and isometries induce isometries of ultralimits.
  If `Z = ℕ` with distance `π` between distinct points, `C(Z)` is a union of countably many rays
  from `o`, while `Z_𝒰` is uncountable (1.7, fourth Check), so `C_𝒰` has uncountably many rays and
  is not `C(Z)`.
- Rescaling on the half-line `C(point) = [0, ∞)`, along an ultrafilter on `ℕ` that is not
  principal: for `x_i = 1`, `t_i = i`, `y_i = i + 5` the distance `d(t_i x_i, y_i) = 5` is bounded
  and `(y_i/t_i) = (1 + 5/i)` represents `[1]`; for `y_i = 2i` the quotient `d(t_i x_i, y_i)/t_i`
  is `1`, and `(y_i/t_i) = (2)` represents another point.

### Examples

Cones over spheres with the angle and the chordal metric, over finite spaces, over circles of
length `2πβ` and over arcs; `ℝ^k × C(Z)`; the cone measures over spheres and circles; the flat
cones `C_β`, `ℝⁿ/Γ` and the half-line; `[0, 1]`, a quarter plane and the plane with the sup norm,
which are not cones at the points named; ultralimits of cones over two points, over shrinking
circles and over a countable discrete space.

### Dependencies

3.1 uses Mathlib's angles, Euclidean spaces and dilations, and Tau Ceti's intrinsic distance.
3.2 uses 2.2, 2.4,
3.1, Tau Ceti's smooth cone metric and Mathlib's Riemannian distance. 3.3 uses 2.2, 3.1, 3.2 and
Mathlib's `WithLp` products. 3.4 uses 3.1, 3.2, Tau Ceti's metric measure spaces and Mathlib's
polar decomposition. 3.5 uses 2.2, 3.1, 3.2, Tau Ceti's length spaces and Mathlib's Mazur–Ulam
theorem. 3.6 uses 1.7, 3.1 and 3.2, and its second Check the flat cones of 3.5.

## Layer 4: Piecewise Riemannian metrics on simplicial complexes

### 4.1 Piecewise Riemannian metrics

Let `K` be an abstract simplicial complex on a vertex type `ι` (Mathlib `AbstractSimplicialComplex`),
with no finiteness or local finiteness, and `|K|` its realization (Tau Ceti
`AbstractSimplicialComplex.Realization`). For a face `σ`, the closed simplex `Δ_σ`
(`AbstractSimplicialComplex.StandardSimplex`) lies in the affine space of barycentric
combinations supported on `σ`, whose direction `T_σ` consists of the finitely supported functions
on `σ` with sum `0`. A piecewise Riemannian metric is a family `g = (g_σ)` of Riemannian metrics on
the closed simplices, each `g_σ` a positive definite inner product on `T_σ` at every point of `Δ_σ`
that is the restriction of a smooth family on an open neighbourhood of `Δ_σ` in its affine span,
such that for faces `τ ⊆ σ` and points of `Δ_τ` the restriction of `g_σ` to `T_τ` is `g_τ`. These
are the simplexwise Riemannian metrics of BGM, §3.3, which names them in the remark before
Proposition 3.5 without a definition; this is the roadmap's reading of that term. The metric is flat
when every `g_σ` is constant; a flat metric is the piecewise Euclidean structure given by the edge
lengths, through `⟨e_u − e_w, e_v − e_w⟩ = (ℓ_uw² + ℓ_vw² − ℓ_uv²)/2`. *Needs:* Mathlib
`AbstractSimplicialComplex`, `ContDiffOn`, `Matrix.PosDef`; Tau Ceti
`AbstractSimplicialComplex.Realization`, `AbstractSimplicialComplex.StandardSimplex`,
`AbstractSimplicialComplex.faceInclusion`.

**Checks.**

- A triangle with edge lengths `3, 4, 5` carries a flat metric, with `⟨e_a − e_c, e_b − e_c⟩ = 0` at
  the vertex `c` opposite the edge of length `5`; the lengths `1, 1, 3` give the form with Gram
  determinant `1 − 49/4 < 0`, not a metric: for a triangle, flat metrics correspond to edge lengths
  satisfying the strict triangle inequalities.
- Compatibility on faces cannot be dropped: two triangles sharing an edge, whose metrics give that
  edge lengths `1` and `2`, do not define a length on paths along the shared edge.

### 4.2 The length pseudometric

A simplexwise `C¹` path in `|K|` is a path with a partition of its parameter interval such that each
piece is a `C¹` path in one closed simplex `Δ_σ`; its length is the sum of the `g_σ`-lengths of the
pieces, independent of the simplex chosen for a piece because the intersection of two closed
simplices is the closed simplex of the common face (Mathlib
`Geometry.SimplicialComplex.convexHull_inter_convexHull`, for Tau Ceti's
`AbstractSimplicialComplex.standardGeometricComplex`) and the metrics agree there. The length
distance `d_g(x, y) ∈ [0, ∞]` is the infimum of the lengths of simplexwise `C¹` paths from `x` to
`y`. Prove (proved here):

- `d_g` is an extended pseudometric (reversal and concatenation of paths), and `(|K|, d_g)` is a
  length space (Tau Ceti `TauCeti.IsLengthSpace`);
- `d_g(x, y) < ∞` exactly when a vertex of the carrier of `x` and a vertex of the carrier of `y` are
  joined by an edge path of `K`;
- the identity from `|K|` with the weak topology to `(|K|, d_g)` is continuous: on each closed
  simplex `d_g` is at most a constant times the coordinate distance
  (`AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`).

*Needs:* 4.1; Tau Ceti `AbstractSimplicialComplex.standardGeometricComplex`,
`AbstractSimplicialComplex.carrier`, `AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`,
`TauCeti.IsLengthSpace`; Mathlib `Geometry.SimplicialComplex.convexHull_inter_convexHull`.

**Checks.**

- The boundary of the unit square, triangulated by its four edges with the flat metric of length
  `1` each, has opposite corners at distance `2`, not the `√2` of the plane: the distance is
  intrinsic, not induced from an embedding.
- A finite Euclidean triangulation of a convex polygon `P ⊂ ℝ²`, with each triangle carrying the
  metric of the plane through Tau Ceti `Geometry.SimplicialComplex.realizationToAmbient`, recovers
  the Euclidean distance of `P`: a segment meets each closed triangle in a segment, and every piece
  of a path is at least as long as the segment between its ends.
- Two isolated vertices are at distance `∞`.
- Two vertices `a, b` joined, for every `n ≥ 1`, by a path `a – m_n – b` of two edges of length `1/n`
  are distinct points at distance `0`: `d_g` is only a pseudometric.
- A ray of edges `[v_n, v_(n+1)]` of lengths `2^(−n)` gives a metric that is not complete: `(v_n)`
  is Cauchy, and every point of the edge `[v_m, v_(m+1)]` is at distance at least `2^(−m−1)` from
  `v_n` for `n ≥ m + 2`.

### 4.3 Finite complexes

Prove, for a complex with finitely many faces (proved here):

- `d_g` is an extended metric, at least a positive constant times the `ℓ²` distance of
  barycentric coordinates; it induces the weak topology, which is the coordinate topology (Tau Ceti
  `AbstractSimplicialComplex.compactSpace_realization_of_finite_faces`); and `(|K|, d_g)` is
  compact, hence complete;
- `d_g` is finite exactly between points of the same connected component of `|K|`, the realization
  of the faces whose vertices lie in one class of vertices joined by edge paths (4.2), and each
  component with the restriction of `d_g` is a compact geodesic metric space (Mathlib
  `EMetricSpace.toMetricSpace`; Tau Ceti `TauCeti.isGeodesicSpace_of_properSpace`): a component is
  open and closed, so the almost minimizing curves of 4.2 between two of its points stay in it and
  it is a length space. When `K` is connected, that is, any two vertices are joined by an edge
  path, `d_g` is a metric and `(|K|, d_g)` is a compact geodesic space;
- any two piecewise Riemannian metrics `g, g′` on `K` satisfy `d_g′ ≤ C·d_g` for a constant
  `C > 0`, both sides being infinite for the same pairs (4.2), since on each compact simplex
  `g′_σ ≤ C²·g_σ`; so all of them are bi-Lipschitz equivalent, and
  Lipschitz constants of maps from a finite simplicial complex, as in BGM, Theorem B, change by
  bounded factors with the metric (BGM, §3.3, the remark before Proposition 3.5 that simplexwise
  Riemannian metrics make a complex nearly Euclidean).

*Needs:* 4.2; Tau Ceti `AbstractSimplicialComplex.compactSpace_realization_of_finite_faces`,
`TauCeti.isGeodesicSpace_of_properSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsLengthSpace`;
Mathlib `CompactSpace`, `connectedComponent`, `EMetricSpace.toMetricSpace`, `LipschitzWith`.

**Checks.**

- A finite complex is complete, while the infinite ray of 4.2 is not.
- Connectedness is needed for a metric: on the complex of two isolated vertices `d_g` is `∞`
  between them (4.2, Checks), so it is not a metric and no geodesic joins them, while each vertex is
  a one-point compact geodesic component.
- The bound `C` depends on the metrics: on the edge `[0, 1]` with lengths `1` and `L`, the best
  constants are `L` and `1/L`.

### Examples

Edges and triangles with flat metrics; the boundary of the square; triangulated convex polygons;
graphs with infinitely many short paths; rays of shrinking edges; finite complexes.

### Dependencies

4.1 uses Mathlib's simplicial complexes and Tau Ceti's realizations. 4.2 uses 4.1, Mathlib's
intersections of faces, and Tau Ceti's carriers, quotient presentation and length spaces. 4.3 uses
4.2, Mathlib's connected components and Tau Ceti's compactness of finite realizations and geodesics
in proper length spaces.

## Layer 5: Bracket-generating families and Carnot–Carathéodory distances

### 5.1 Bracket-generating families

Let `M` be a smooth manifold and `𝒳` a family of smooth vector fields. The brackets of length `1`
are the fields of `𝒳`, and those of length `j + 1` are `[X, Y]` with `X ∈ 𝒳` and `Y` of length `j`
(Mathlib `VectorField.mlieBracket`); the brackets of length `j + 1` form the set
`iteratedBrackets I 𝒳 j`. `Lie^s_q(𝒳)` is the span of the values at `q` of the brackets of
length at most `s`, and `Lie_q(𝒳)` their union. `𝒳` is bracket-generating (satisfies Hörmander's
condition) at `q` if `Lie_q(𝒳) = T_qM`; its step at `q` is the least such `s`; `𝒳` is
bracket-generating (`IsBracketGenerating I 𝒳`) if it is so at every point, and of step at most `N`
if `Lie^N_q(𝒳) = T_qM` for
every `q` (ABB, Definition 3.1; Mohsen, introduction, with uniform depth `N`). *Needs:* Mathlib
`VectorField.mlieBracket`, `Submodule.span`, `ContMDiff`; for the Checks only, Tau Ceti
`TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`.

API, proved here: for smooth functions `a, b`,
`[aX, bY] = ab[X, Y] + a·X(b)·Y − b·Y(a)·X`, so the family of `C^∞(M)`-combinations of `𝒳` has the
same `Lie^s_q` as `𝒳` for every `s` and `q`; fields tangent to an embedded submanifold `N` have
`Lie_q(𝒳) ⊆ T_qN` at points of `N` (ABB, Lemma 3.32).

**Checks.**

- The Heisenberg fields on `ℝ³` have `[X₁, X₂] = ∂_z` (Conventions) and step `2` everywhere.
- `∂_x` and `x^k ∂_y` on `ℝ²` have step `k + 1` on `{x = 0}`, through the bracket of `k` copies of
  `∂_x` with `x^k ∂_y`, which is `k!·∂_y`, and step `1` elsewhere.
- A family of smooth fields tangent to a distribution of rank `k < dim M` that is involutive (Tau
  Ceti `TauCeti.IsInvolutiveDistribution`, `TauCeti.IsContMDiffDistribution`) is not
  bracket-generating: all its brackets stay tangent to the distribution.
- `∂_x` and `φ(x)∂_y`, with `φ = 0` on `x ≤ 0` and `φ(x) = e^(−1/x)` for `x > 0`, are not
  bracket-generating at the points with `x ≤ 0`, where every derivative of `φ` vanishes (ABB,
  Exercise 3.38).
- The step of a bracket-generating family need not be bounded on `M` (ABB, remark after
  Definition 3.1): take `∂_x` and `ψ(x)∂_y` on `ℝ²` with `ψ` smooth, vanishing exactly at the
  integers `m ≥ 1`, to order exactly `m` at `m` (glue `±(x − m)^m` near each `m` by a partition of
  unity, with signs making `ψ` nonzero in between). Every bracket of length `j + 1 ≥ 2` is `0` or
  `±ψ^(j)∂_y`, so the step is `m + 1` on `{x = m}` and `1` elsewhere.

### 5.2 Sub-Riemannian structures

A sub-Riemannian structure on a smooth manifold `M` (`SubRiemannianStructure I M F U`) is a pair
`(U, f)` of a smooth real vector bundle `U` over `M`, with model fibre `F` and a smooth fibre inner
product (Mathlib `Bundle.ContMDiffRiemannianMetric`), and a smooth morphism of vector bundles
`f : U → TM` over the identity, fibrewise linear, smooth as a section of the bundle of linear maps
from `U` to `TM` (ABB, Definition 3.2 (i)–(ii)). The definitions of 5.2 and 5.3 make sense for every
model; every statement of 5.2–5.4 takes `M` of finite dimension and `U` of finite rank, as ABB do.
Its horizontal fields (`SubRiemannianStructure.horizontalFields`) are the `f ∘ σ` for smooth
sections `σ` of `U`; it is bracket-generating when they are (5.1), and `M` with it is a
sub-Riemannian manifold when moreover `M` is connected, Hausdorff, boundaryless and of finite
dimension and `U` is of finite rank (ABB, Definition 3.2 and the paragraph after it). Mathlib's
manifolds need be neither Hausdorff nor boundaryless, and on the line with two origins `d_CC` is not
a metric (5.3, Checks). The
distribution is `D_q = f(U_q)`, whose rank may vary with `q` and is at most `min(rank U, dim M)`
(ABB, Definition 3.3, (3.4)). The norm
of `v ∈ D_q` is the least `|u|` with `f(q, u) = v`, attained at a unique `u` and induced by an inner
product on `D_q` (ABB, Definition 3.8 and Exercise 3.9; the quotient norm of Mohsen §8). The
structure is free when `U = M × ℝ^d`, `f(q, u) = Σ u_i X_i(q)` (ABB §3.1.3, Example 4; Mohsen,
introduction and §8). *Needs:* 5.1; Mathlib `Bundle.ContMDiffRiemannianMetric`, `VectorBundle`,
`ContMDiffVectorBundle`.

API, proved here: a free structure is bracket-generating exactly when `X₁, …, X_d` are, with the
same step (5.1, API); scaling the fibre inner product by `t⁻²` divides every norm by `t`.

**Checks.**

- `TM` with a Riemannian metric and `f` the identity is a sub-Riemannian structure whose norm is the
  Riemannian norm (ABB §3.1.3, Example 1).
- The Grushin structure `X₁ = ∂_x`, `X₂ = x∂_y` on `ℝ²` has rank `1` on `{x = 0}` and `2` elsewhere;
  the norm of `∂_y` at `(x, y)` is `1/|x|` for `x ≠ 0`, and `∂_y` is not horizontal on `{x = 0}`.

### 5.3 Admissible curves and the Carnot–Carathéodory distance

A curve `γ : [0, 1] → M` is Lipschitz in charts if every `t` has a neighbourhood in `[0, 1]` that
`γ` maps into the domain of the chart at `γ(t)` and on which `γ`, read in the extended chart at
`γ(t)`, is Lipschitz. It is admissible, or horizontal (`SubRiemannianStructure.IsAdmissible`), if it
is Lipschitz in charts and there is a control `u(t) ∈ U_γ(t)`, measurable as a map to the total
space of `U` and essentially bounded for the fibre metric, with `γ̇(t) = f(γ(t), u(t))` for almost
every `t` (ABB, Definition 3.4, there on intervals `[0, T]`: an affine change of parameter changes
neither admissibility nor length). Its length is `∫ ‖γ̇(t)‖ dt`, the integral of the norm of its
minimal control (ABB, Definitions 3.11 and 3.14, with Lemma 3.12). The Carnot–Carathéodory distance
`d_CC(x, y) ∈ [0, ∞]` (`SubRiemannianStructure.ccEDist`) is the infimum of the lengths of
admissible curves from `x` to `y`, equivalently of `∫ |u(t)| dt` over admissible pairs `(γ, u)`, and
is defined for every structure, bracket-generating or not (ABB, Definition 3.30 and §3.2.2).
*Needs:* 5.2; 2.1, for the third API bullet only; Mathlib `LipschitzOnWith`, `extChartAt`,
`HasMFDerivWithinAt`, `MeasureTheory.AEStronglyMeasurable`, `MeasureTheory.lintegral`,
`AbsolutelyContinuousOnInterval`, `T2Space`; for the first Check only, 2.2 and Completed/HopfRinow
Layer 0.

API, proved here unless cited:

- `d_CC` is symmetric and satisfies the triangle inequality, by reversal and concatenation (ABB,
  §3.2.1, (3.25)).
- On a Hausdorff `M`, `d_CC(x, y) > 0` for `x ≠ y`, without bracket generation
  (`SubRiemannianStructure.ccEDist_pos`): in a chart, an admissible curve from `x` of length at
  most `δ_K` stays in a compact neighbourhood `K` of `x` with
  `y ∉ K`, which is closed because `M` is Hausdorff, and moves at most `C_K` times its length (ABB,
  Lemma 3.36 and Step 3 of the proof of Theorem 3.31). So `d_CC` is an extended metric.
- Absolutely continuous admissible curves with integrable controls give the same distance (ABB,
  Definition 3.69 and Proposition 3.72); in particular for a free structure `d_CC` is Mohsen's
  distance of §8, and scaling the fibre inner product by `t⁻²` gives `t⁻¹·d_CC`, the rescaling of
  2.1 (Mohsen, (32)).

**Checks.**

- For `U = TM` with a Riemannian metric and `f` the identity, `d_CC` is Mathlib's
  `Manifold.riemannianEDist`: `C¹` paths are admissible, and a Lipschitz curve has length at least
  the Riemannian distance of its endpoints, by the chart comparison of 2.2 and the piecewise `C¹`
  comparison of Completed/HopfRinow Layer 0.
- On the Heisenberg structure, `d_CC((0,0,0), (a,b,c)) ≥ √(a² + b²)`, since `(x, y)` moves at the
  speed of the control; horizontal curves satisfy `z′ = (xy′ − yx′)/2`, so a horizontal lift of a
  circle of area `|c|` gives `d_CC((0,0,0), (0,0,c)) ≤ 2√(π|c|)`; `d_CC` is invariant under the left
  translations of the Heisenberg group and `(x, y, z) ↦ (λx, λy, λ²z)` multiplies it by `λ`.
- For `∂_x, ∂_y` on `ℝ³`, `d_CC = ∞` between points with different `z`: `z` is constant along
  admissible curves.
- For the structure of 5.1, Check 4 (ABB, Exercise 3.38), `d_CC` is finite, through the half-plane
  `x > 0`, but not continuous for the Euclidean topology: `d_CC((−1, 0), (−1, δ)) ≥ 2` for every
  `δ ≠ 0`. Hörmander's condition is sufficient for finiteness, not necessary.
- Admissibility needs a bounded control, not only `γ̇ ∈ D`: for `f(x, y, u₁, u₂) = (u₁, x²u₂)` on
  `ℝ²` the curve `(t, t²)` has velocity in the distribution everywhere but its control `2/t` is
  unbounded (ABB, Remark 3.6).
- Admissibility needs the Lipschitz condition: for `∂_x, ∂_y` on `ℝ²`, the curve `(c(t), 0)` with
  `c` the Cantor function satisfies `γ̇ = 0` almost everywhere with the control `0`; accepting it
  would give `d_CC((0, 0), (1, 0)) = 0` instead of `1`.
- Hausdorffness cannot be dropped from positivity: on the line with two origins `0₁, 0₂` and the
  field `∂_x`, the curve that runs from `0₁` to `−δ` and back to `0₂` is admissible of length `2δ`,
  so `d_CC(0₁, 0₂) = 0`.

### 5.4 The Rashevskii–Chow theorem

Prove (`SubRiemannianStructure.rashevskii_chow`; ABB, Theorem 3.31): let `M` be a connected,
Hausdorff, boundaryless smooth manifold of finite dimension `n` with a bracket-generating
sub-Riemannian structure `(U, f)`, `U` of finite rank, that is, a sub-Riemannian manifold (5.2).
Then `d_CC(x, y) < ∞` for all `x, y ∈ M`, and the topology of `d_CC` is the manifold topology: the
sets `{y : d_CC(x, y) < ε}`, `ε > 0`, form a basis of the neighbourhoods of `x`. Hence `d_CC` is a
metric on `M` (5.3), continuous on `M × M`, and `M` with `d_CC` is a metric space to which Layers 1
and 2 apply: its rescalings `(M, t⁻¹d_CC, x)` (2.1), which for a free structure come from the fibre
inner products scaled by `t⁻²` (5.3), and its tangent cones at `x` (2.2), also along base points
`x_n → x` in the manifold topology.

Route (ABB, §3.2.1: Lemma 3.33 and Steps 1–3 of the proof of Theorem 3.31): near `q₀ ∈ M`, read
everything in one chart. A horizontal field `X = f ∘ σ` has a local flow `e^{sX}`, jointly smooth in
the point and the time (Tau Ceti `ODE.exists_contDiffOn_localFlow`, in the chart); its trajectories
are admissible with the control `σ`, of length at most `|s|` times the maximum of `|σ|` near `q₀`. In
every neighbourhood of `0 ∈ ℝⁿ` there are a point `ŝ` and horizontal fields `X_1, …, X_n`,
repetitions allowed, such that `ψ(s) = e^{s_n X_n} ∘ ⋯ ∘ e^{s_1 X_1}(q₀)` has invertible differential
at `ŝ` (ABB, Lemma 3.33): the fields are chosen one at a time, and if every horizontal field were
tangent to the `k`-dimensional image of the first `k` flows near the point reached, `k < n`, their
brackets would stay tangent to it (5.1, API), against bracket generation there. Following `ψ` by the
reversed flows `e^{−ŝ_1 X_1} ∘ ⋯ ∘ e^{−ŝ_n X_n}` gives a local diffeomorphism from a neighbourhood
of `ŝ` onto a neighbourhood of `q₀` (Mathlib `ContDiffAt.toOpenPartialHomeomorph`), whose points are
joined to `q₀` by `2n` trajectories of total length at most a constant times `Σ|s_i| + Σ|ŝ_i|`; so
`d_CC(q₀, ·)` is finite near `q₀` and small on small neighbourhoods of `q₀`. The classes of points at
finite distance are therefore open, and `M` is connected, so there is one class; with the triangle
inequality (ABB, Remark 3.35) `d_CC` is continuous for the manifold topology. Conversely the chart
estimate of 5.3 (ABB, Lemma 3.36) bounds the coordinate distance from `q₀` by a constant times
`d_CC` on a small `d_CC`-ball, so every neighbourhood of `q₀` contains a `d_CC`-ball. *Needs:* 5.1,
5.2, 5.3; 2.1 and 2.2 (the closing sentence of the statement); Tau Ceti
`ODE.exists_contDiffOn_localFlow`; Mathlib `ContDiffAt.toOpenPartialHomeomorph`, `ConnectedSpace`,
`T2Space`, `EMetricSpace.toMetricSpace`; for the first Check only, the Checks of 2.2.

API, proved here: on a Hausdorff `M`, a structure whose `d_CC` is finite, bracket-generating or not,
makes `M` a metric space (5.3), whose topology may then be finer than the manifold topology (5.3,
Checks).

**Checks.**

- The Heisenberg structure (5.1 and 5.3, Checks) is bracket-generating, so `d_CC` is a metric
  inducing the topology of `ℝ³`. Along a horizontal curve of length `L` from the origin,
  `|(x, y)| ≤ L` and, by `z′ = (xy′ − yx′)/2`, `|z| ≤ L²/2`; so closed balls about the origin, closed
  in `ℝ³`, are compact, and by the left translations so is every closed ball: the Heisenberg group
  with `d_CC` is proper. The dilations `(x, y, z) ↦ (λx, λy, λ²z)`, `λ > 0`, are surjective
  dilations of ratio `λ` fixing the origin, so it is its own unique tangent cone at the origin
  (2.2, Checks), and by the left translations at every point.
- Connectedness is needed for finiteness: on two disjoint planes, each with `∂_x, ∂_y`, the
  structure is bracket-generating and points of different planes are at distance `∞`.
- Without bracket generation a finite `d_CC` need not induce the manifold topology: for the
  structure of ABB, Exercise 3.38 (5.1 and 5.3, Checks), `d_CC` is finite, hence a metric, while
  `d_CC((−1, 0), (−1, δ)) ≥ 2` for every `δ ≠ 0`. Nor is bracket generation necessary for the
  conclusions of the theorem: for `∂_x` and `φ(x)∂_y` on `ℝ²` with `φ(x) = e^(−1/x²)` and
  `φ(0) = 0`, it fails on `{x = 0}`, yet going out to `|x| = a` with `1/a² = ½ ln(1/δ)` joins
  `(0, y)` to `(0, y + δ)` by a curve of length `2a + √δ`, which tends to `0`, and `d_CC` is finite
  and induces the topology of `ℝ²`.

### Examples

The Heisenberg and Grushin structures; `∂_x, x^k∂_y`; `∂_x, ψ(x)∂_y`, of unbounded step; involutive
distributions; the flat-function structure of ABB, Exercise 3.38; Riemannian structures; the line
with two origins; the Heisenberg group as a proper metric space and its own tangent cone; two
disjoint planes.

### Dependencies

5.1 uses Mathlib's Lie brackets of vector fields and, in its Checks, Tau Ceti's distributions. 5.2
uses 5.1 and Mathlib's fibre metrics and vector bundles. 5.3 uses 5.2, Mathlib's charts, Lipschitz
functions and integrals, 2.1, and, in its Checks, 2.2 and Completed/HopfRinow Layer 0. 5.4 uses
5.1–5.3, 2.1, 2.2, Tau Ceti's local flows and Mathlib's inverse function theorem.

## Downstream consumers

Roadmaps on noncollapsed Ricci limit spaces and RCD spaces (BPS, Theorems 1.1, 1.4, 1.6;
Székelyhidi, Theorems 4 and 36; DSS, condition (1.3) and Theorem 1.3) would use Layers 1–3;
roadmaps on gravitational instantons and hyperkähler collapse (Sun–Zhang, Definition 2.1 and
Theorem 1.2; Chen–Viaclovsky–Zhang, Theorem 1.13), on the stability of the positive mass theorem
(Dong–Song, Theorem 1.3) and on Kähler–Ricci shrinkers (Li–Wang, Definition 3.7 and Theorem 1.3)
would use Layers 1 and 2; sub-Riemannian geometry (Mohsen, Theorem A) would use Layers 2 and 5,
Layer 2 applied to the metric space of 5.4; quantitative homotopy theory (BGM, Theorem B) would use
Layer 4. A dictionary of polyhedral complexes would cite Layer 4 for the length pseudometric of its
simplicial case, and a CAT(κ) theory of cones would cite Layer 3, with the recognition of 3.2 for
cones given by an inner product at the vertex and 1.7 and 3.6 for their ultralimits; neither
supplies anything to this roadmap.

## Scope and ownership

This roadmap owns: pointed approximations and pointed Gromov–Hausdorff convergence of arbitrary
metric spaces, their equivalent forms, the uniqueness of proper limits, the ball criterion and the
capped pointed distance; pointed measured Gromov–Hausdorff convergence and the uniqueness of its
proper limits; ultralimits of pointed pseudometric spaces along an arbitrary ultrafilter on an
arbitrary index set, at arbitrary scales, with their completeness and their comparison with
pointed Gromov–Hausdorff limits; rescaled spaces, tangent cones (also along moving base points and
measured), regular points and asymptotic cones, with the description of these cones as
ultralimits of rescalings; the Euclidean cone over a metric space with its
cross-sections and their recognition from dilations, the angle metric of the round sphere, cones
with Euclidean factors, cone measures, locally Euclidean points, flat cones and ultralimits of
cones; piecewise Riemannian metrics on simplicial complexes and their length
pseudometric; bracket-generating families, sub-Riemannian structures, admissible curves, the
Carnot–Carathéodory distance and the Rashevskii–Chow theorem.

The ultralimit of 1.7 is the general carrier of ultralimits of pointed pseudometric spaces: a
rescaled ultralimit with scales `s_i` is the ultralimit of 1.7 of the spaces `(X_i, |s_i|·d)` (1.7,
rescaled ultralimits), which are the rescaled spaces of 2.1 where `s_i > 0` and `X_i` is a metric
space, and an ultralimit of spaces with more structure is this carrier with that structure passed
to the limit. The rescaled ultralimits of pointed pseudometric spaces on which
ContinuousRankLatticesAndFiltrationsPartII forms ultralimits of CAT(0) spaces and of cone
structures are of this kind.

DifferentialGeometry Layer 4 owns smooth distributions of constant rank, involutivity, the
Frobenius theorem and leaves. The sub-Riemannian notions are owned here: the bracket-generating
(Hörmander) condition (5.1), sub-Riemannian structures (5.2), whose distributions `f(U_q)` may
change rank and are then not distributions in that layer's sense, horizontal (admissible) curves
and the Carnot–Carathéodory distance (5.3), and the Rashevskii–Chow theorem (5.4). Layer 5 takes
from DifferentialGeometry only the distributions and involutivity used in a Check of 5.1.

Stated elsewhere and used here, not restated:

- length spaces, geodesic spaces and the intrinsic distance: Tau Ceti `TauCeti.IsLengthSpace`,
  `TauCeti.IsGeodesicSpace` (Completed/HopfRinow Layer 4) and `TauCeti.intrinsicEDist`. The induced
  length metric on `M ∖ Z` of Dong–Song, Theorem 1.3, is `TauCeti.intrinsicEDist` on a subtype,
  and the metric of Székelyhidi, (3), is the Riemannian distance of an open submanifold followed
  by Mathlib's completion;
- correspondences, distortion and `ghDist = ½·inf distortion`: Tau Ceti (TopologicalDataAnalysis
  §5.4); metric couplings and their gluing: Tau Ceti; the coupling of a correspondence:
  GromovHausdorffProkhorov §1.4, whose formula 1.2 verifies for relations between carriers in any
  universe;
- compact spaces up to isometry and the Gromov–Hausdorff distance: Mathlib's `GromovHausdorff`;
  compact measured spaces, their Polish class space and scaling: GromovHausdorffProkhorov, whose
  scope excludes the noncompact and pointed locally finite case owned here;
- metric measure spaces with a reference measure finite on bounded sets: Tau Ceti
  `TauCeti.MetricMeasureSpace` (OptimalTransport §3.9);
- the Riemannian distance and its piecewise `C¹` comparison: Mathlib `Manifold.riemannianEDist`
  and Completed/HopfRinow Layer 0; the smooth warped cone metric: Tau Ceti
  `Bundle.ContMDiffRiemannianMetric.cone`, compared with in 3.2;
- realizations of simplicial complexes: Tau Ceti, described in GeometricTopology §11.1;
- distributions and involutivity: Tau Ceti `TauCeti.IsContMDiffDistribution`,
  `TauCeti.IsInvolutiveDistribution` (DifferentialGeometry Layer 4); local flows of smooth vector
  fields with smooth dependence on the initial point: Tau Ceti `ODE.exists_contDiffOn_localFlow`.

Compared, not consumed: the measured Gromov–Hausdorff convergence on supports of OptimalTransport
§15.6 and GromovHausdorffProkhorov §6.3 (1.6, Checks), and the pointed measured Gromov convergence
used by OptimalTransport §14.5.

Not treated here: Gromov's precompactness theorem and the compactness and connectedness of sets of
tangent cones (Sun–Zhang, Lemmas 2.2 and 2.3); the Polish structure of pointed classes and the
pointed Gromov–Hausdorff–Prokhorov metric of locally finite measures; the ball-box theorem and the
computation of sub-Riemannian tangent cones (Mohsen, Theorem A); "volume cone implies metric cone";
curvature-dimension and RCD conditions (OptimalTransport Layer 14); smooth Cheeger–Gromov
convergence; CAT(0) spaces, owned by CATZeroSpaces, and CAT(κ) spaces for `κ ≠ 0`, and with them
every curvature condition on an ultralimit (1.7 and 3.6 state none); `M_κ`-polyhedral
complexes, complexes of simplices with self-gluings and cube complexes, and the completeness theorem
for `M_κ`-complexes with finitely many shapes (Bridson–Haefliger, Theorem I.7.50, as used by
Lafont–Ruffoni §2.1.4); and measurable (`L^∞`) Riemannian metrics and the rectifiable Riemannian
spaces of Lee–Naber–Neumayer, Definition 2.2.

## Exact supplier contracts

### From Mathlib

- `Topology/MetricSpace/GromovHausdorff.lean`: `GromovHausdorff.GHSpace`, `GromovHausdorff.toGHSpace`,
  `GromovHausdorff.ghDist`.
- `Topology/MetricSpace/Dilation.lean`: `Dilation`; `Topology/MetricSpace/Isometry.lean`:
  `Isometry`, `IsometryEquiv`; `Topology/MetricSpace/ProperSpace.lean`: `ProperSpace`;
  `Topology/MetricSpace/IsometricSMul.lean`: `IsIsometricSMul` (an action by maps that preserve
  distances); `PseudoMetricSpace`, `MulAction`, `Metric.closedBall`, `Metric.cthickening`,
  `CompleteSpace`.
- `Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`, with `pure` for the principal ones;
  `Order/Filter/Ultrafilter/Basic.lean`: `Filter.hyperfilter` (an ultrafilter that contains the
  cofinite sets), `Ultrafilter.eq_pure_of_finite`; `Order/Filter/CountableInter.lean`:
  `CountableInterFilter` (an ultrafilter is countably incomplete when it is not one);
  `Order/Filter/Germ/Basic.lean`: `Filter.Product` (families up to equality on a set of the
  filter); `Filter.Tendsto`, `Filter.Eventually`, `Filter.IsBoundedUnder`.
- `Topology/Compactness/Compact.lean`: `IsCompact.ultrafilter_le_nhds'` (an ultrafilter that
  contains a compact set converges to a point of it); `Topology/Defs/Filter.lean`:
  `SeparationQuotient`, `Filter.limUnder`; `Topology/MetricSpace/Basic.lean`:
  `SeparationQuotient.instMetricSpace` (the metric quotient of a pseudometric space);
  `Topology/MetricSpace/Cauchy.lean`: `Metric.complete_of_convergent_controlled_sequences`;
  `Analysis/SpecialFunctions/Trigonometric/Inverse.lean`: `Real.arccos`.
- `Analysis/Normed/Lp/ProdLp.lean`: `WithLp`, `WithLp.prod_dist_eq_of_L2` (the `ℓ²` product
  metric); `EuclideanSpace`; `Analysis/Normed/Affine/MazurUlam.lean`:
  `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (an isometry of real normed spaces fixing `0`
  is linear).
- `Geometry/Euclidean/Angle/Unoriented/TriangleInequality.lean`:
  `InnerProductGeometry.angle_le_angle_add_angle`; `Geometry/Euclidean/Angle/Unoriented/Basic.lean`:
  `InnerProductGeometry.angle`, `InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq` (unit vectors
  at angle `0` are equal).
- `Analysis/Normed/Module/Ball/RadialEquiv.lean`: `homeomorphUnitSphereProd`;
  `MeasureTheory/Constructions/HaarToSphere.lean`: `MeasureTheory.Measure.toSphere`,
  `MeasureTheory.Measure.volumeIoiPow`,
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` (Lebesgue measure off the
  origin is `toSphere ⊗ r^(n−1) dr`).
- `MeasureTheory.Measure.map`, `MeasureTheory.Measure.restrict`, `MeasureTheory.Measure.prod`,
  `MeasureTheory.Measure.withDensity`, `MeasureTheory.lintegral`, `BorelSpace`;
  `MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`:
  `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported` (regular Borel measures on a
  locally compact Hausdorff space with the same integrals of continuous functions with compact
  support are equal).
- `Geometry/Manifold/Riemannian/PathELength.lean`: `Manifold.riemannianEDist` (infimum over `C¹`
  paths); `Geometry/Manifold/Riemannian/Basic.lean`: `IsRiemannianManifold`;
  `Bundle.ContMDiffRiemannianMetric`; `VectorBundle`, `ContMDiffVectorBundle`, `extChartAt`,
  `HasMFDerivAt`, `ContMDiff`, `ContDiffOn`.
- `Geometry/Manifold/VectorField/LieBracket.lean`: `VectorField.mlieBracket`.
- `AlgebraicTopology/SimplicialComplex/Basic.lean`: `AbstractSimplicialComplex`;
  `Analysis/Convex/SimplicialComplex/Basic.lean`:
  `Geometry.SimplicialComplex.convexHull_inter_convexHull` (closed simplices meet in the closed
  simplex of the common face).
- `MeasureTheory/Function/AbsolutelyContinuous.lean`: `AbsolutelyContinuousOnInterval`;
  `LipschitzOnWith`, `LipschitzWith`, `Matrix.PosDef`, `Submodule.span`.
- `Geometry/Manifold/MFDeriv/Defs.lean`: `HasMFDerivWithinAt` (the velocity of an admissible curve);
  `MeasureTheory/Function/StronglyMeasurable/AEStronglyMeasurable.lean`:
  `MeasureTheory.AEStronglyMeasurable` (measurability of controls in the total space of `U`);
  `Geometry/Manifold/VectorBundle/Hom.lean`: the bundle of continuous linear maps between two
  vector bundles and its smooth structure, through which the bundle map `U → TM` of 5.2 is
  smooth.
- `Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean`: `ContDiffAt.toOpenPartialHomeomorph`
  (the inverse function theorem for `C^r` maps); `Topology/MetricSpace/Basic.lean`:
  `EMetricSpace.toMetricSpace` (an extended metric with finite values as a metric);
  `connectedComponent`, `ConnectedSpace`, `T2Space`.

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/GromovHausdorff/Correspondence.lean`: `TauCeti.IsCorrespondence`,
  `TauCeti.distortion` (relations between pseudometric spaces, not halved),
  `TauCeti.ghDist_eq_iInf_distortion`, `TauCeti.ghDist_le_toReal_distortion_div_two`.
- `TauCeti/Topology/EMetricSpace/MetricCoupling.lean`: `TauCeti.IsMetricCoupling`,
  `TauCeti.IsMetricCoupling.pseudoEMetricSpace`,
  `TauCeti.IsMetricCoupling.comp` (cross distance `⨅ y, f x y + g y z`),
  `TauCeti.IsMetricCoupling.swap`.
- `TauCeti/Topology/MetricSpace/Isometry/CompactLimit.lean`:
  `TauCeti.exists_isometric_ultrafilter_limit` (an isometric limit along an ultrafilter of maps
  into a compact space whose distances converge); `TauCeti/Topology/MetricSpace/Isometry/Group.lean`:
  `Isometry.surjective_of_compactSpace`.
- `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsLengthSpace`,
  `TauCeti.IsLengthSpace.exists_eVariationOn_lt`, `TauCeti.IsGeodesicSpace`;
  `TauCeti/Topology/MetricSpace/Length/Proper.lean`: `TauCeti.isGeodesicSpace_of_properSpace`;
  `TauCeti/Topology/MetricSpace/Intrinsic/Basic.lean`: `TauCeti.intrinsicEDist`.
- `TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/Basic.lean`: `TauCeti.MetricMeasureSpace`
  (complete separable carrier, reference measure finite on bounded sets, no full-support
  assumption), `TauCeti.MetricMeasureSpace.support`.
- `TauCeti/Geometry/Manifold/Riemannian/Cone.lean`: `Bundle.ContMDiffRiemannianMetric.cone` (the
  warped metric `dr² + r²g` on `TauCeti.Manifold.Cone.radiusDomain × M`).
- `TauCeti/Geometry/Manifold/Riemannian/Distance.lean`: `TauCeti.Manifold.riemannianEDist_le_mul`,
  `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`.
- `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`:
  `AbstractSimplicialComplex.Realization` (weak topology),
  `AbstractSimplicialComplex.standardGeometricComplex`, `AbstractSimplicialComplex.StandardSimplex`,
  `AbstractSimplicialComplex.faceInclusion`, `AbstractSimplicialComplex.carrier`,
  `AbstractSimplicialComplex.isQuotientMap_sigma_faceInclusion`;
  `Realization/Finite.lean`: `AbstractSimplicialComplex.compactSpace_realization_of_finite_faces`;
  `Realization/Geometric.lean`: `Geometry.SimplicialComplex.realizationToAmbient`.
- `TauCeti/Geometry/Manifold/Distribution.lean`: `TauCeti.IsContMDiffDistribution`,
  `TauCeti.IsInvolutiveDistribution`.
- `TauCeti/Analysis/ODE/LocalFlow.lean`: `ODE.exists_contDiffOn_localFlow` (a vector field on a
  Banach space that is `C^(n+1)` near a point has a flow jointly `C^(n+1)` in the point and the
  time on an open neighbourhood of `(a, 0)`, solving the equation near it).

### From TauCetiRoadmap.GromovHausdorffProkhorov

- 1.4: a correspondence of distortion at most `2η` gives the metric coupling
  `x, y ↦ inf over (x′, y′) ∈ C of d(x, x′) + η + d(y′, y)`, with cross distance at most `η` on `C`,
  for carriers in `Type`. Used in 1.2, which applies the same formula to a relation of distortion
  at most `2η` between metric spaces in any universe and verifies its four inequalities there.

### From TauCetiRoadmap.DifferentialGeometry

- Layer 4: smooth distributions of constant rank with local frames and their involutivity,
  delivered as `TauCeti.IsContMDiffDistribution` and `TauCeti.IsInvolutiveDistribution`; used in
  the third Check of 5.1, that a family tangent to an involutive distribution of rank `k < dim M`
  is not bracket-generating.

### From [HopfRinow](../../Completed/HopfRinow/README.md) (completed)

- Layer 0: the piecewise `C¹` comparison (do Carmo's piecewise `C¹` infimum is
  `Manifold.riemannianEDist`) and the restriction of Riemannian distances to open submanifolds;
  used in the Checks of 2.2 and 5.3.
- Layer 4: the metric length-space API, delivered as `TauCeti.IsLengthSpace` and
  `TauCeti.IsGeodesicSpace`.

## References

- [GMS] N. Gigli, A. Mondino, G. Savaré, *Convergence of pointed non-compact metric measure spaces
  and stability of Ricci curvature bounds and heat flows*, Proc. London Math. Soc. 111 (2015);
  arXiv:1311.4907v1, whose numbering is used.
- [Sun–Zhang] S. Sun, R. Zhang, *Collapsing geometry of hyperkähler 4-manifolds and applications*,
  Acta Math. 232 (2024); arXiv:2108.12991v2, whose numbering is used.
- [Dong–Song] C. Dong, A. Song, *Stability of Euclidean 3-space for the positive mass theorem*,
  Invent. Math. 239 (2025); arXiv:2302.07414.
- [Mohsen] O. Mohsen, *Tangent groupoid and tangent cones in sub-Riemannian geometry*, Duke Math.
  J. 173 (2024); arXiv:2212.01652v2, whose numbering is used.
- [BPS] E. Bruè, A. Pigati, D. Semola, *Topological regularity and stability of noncollapsed spaces
  with Ricci curvature bounded below*, Duke Math. J. (2026); arXiv:2405.03839v1, whose numbering is
  used.
- [Székelyhidi] G. Székelyhidi, *Singular Kähler–Einstein metrics and RCD spaces*, Forum Math. Pi 13
  (2025); arXiv:2408.10747v2.
- [DSS] A. Deruelle, F. Schulze, M. Simon, *Initial stability estimates for Ricci flow and three
  dimensional Ricci-pinched manifolds*, Duke Math. J. 174 (2025); arXiv:2203.15313v2.
- [Chen–Viaclovsky–Zhang] G. Chen, J. Viaclovsky, R. Zhang, *Torelli-type theorems for gravitational
  instantons with quadratic volume growth*, Duke Math. J. 173 (2024); arXiv:2112.07504v2.
- [Li–Wang] Y. Li, B. Wang, *On Kähler Ricci shrinker surfaces*, Acta Math. 236 (2026);
  arXiv:2301.09784.
- [BGM] A. Berdnikov, L. Guth, F. Manin, *Degrees of maps and multiscale geometry*, Forum Math. Pi 12
  (2024); arXiv:2207.12347v2.
- [Ketterer] C. Ketterer, *Cones over metric measure spaces and the maximal diameter theorem*,
  J. Math. Pures Appl. (2015); arXiv:1311.1307v3, whose numbering is used.
- [ABB] A. Agrachev, D. Barilari, U. Boscain, *A Comprehensive Introduction to Sub-Riemannian
  Geometry*, Cambridge Studies in Advanced Mathematics 181 (2020); the numbering is that of the
  authors' draft of 6 February 2019.
- [Lafont–Ruffoni] J.-F. Lafont, L. Ruffoni, *Special cubulation of strict hyperbolization*, Invent.
  Math. 236 (2024); arXiv:2206.03620.
- [Lee–Naber–Neumayer] M.-C. Lee, A. Naber, R. Neumayer, *d_p convergence and ε-regularity theorems
  for entropy and scalar curvature lower bounds*, Geom. Topol. (2023); arXiv:2010.15663v2.
- [BBI] D. Burago, Y. Burago, S. Ivanov, *A Course in Metric Geometry*, Graduate Studies in
  Mathematics 33, AMS, 2001.
- [Kleiner–Leeb] B. Kleiner, B. Leeb, *Rigidity of quasi-isometries for symmetric spaces and
  Euclidean buildings*, Publ. Math. IHÉS 86 (1997), 115–197.
- [Bridson–Haefliger] M. R. Bridson, A. Haefliger, *Metric Spaces of Non-Positive Curvature*,
  Grundlehren 319, Springer, 1999.
