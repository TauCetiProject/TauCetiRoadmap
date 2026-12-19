# Roadmap: planar linkages and polygon spaces

**Summary.** A planar linkage is a chain or cycle of rigid bars joined by revolving joints. A closed
planar polygon with side lengths `ℓ_1, …, ℓ_n` is recorded by the directions of its sides: unit
complex numbers `u_1, …, u_n` with `ℓ_1 u_1 + ⋯ + ℓ_n u_n = 0`. This roadmap builds the elementary
geometry and topology of these configuration spaces and the two classical linkages that draw an
exact straight line.

Headline theorems:

- **Reach of an arm.** For lengths `ℓ_i ≥ 0`, the endpoints `∑ ℓ_i u_i` fill exactly the closed
  annulus with outer radius `∑ ℓ_i` and inner radius `max(0, 2ℓ_k − ∑ ℓ_i)` over `k`. In
  particular a closed polygon exists if and only if no side is longer than the others together.
- **Generic smoothness.** For any real lengths, `0` is a regular value of the map
  `z ↦ ((|z_i|² − 1)_i, ∑ ℓ_i z_i)` on `ℂⁿ` if and only if no signed sum `∑ ±ℓ_i` vanishes. With
  the regular-level theorem of the Tau Ceti library, the closed polygons then form a compact smooth
  manifold of dimension `n − 2`.
- **Grashof's theorem.** For a quadrilateral with lengths `ℓ_k ≥ 0`, shortest length `s` and
  longest `l`, two sides turn fully relative to each other if and only if one of them has length
  `s` and `s + l` is at most the sum of the other two lengths.
- **Components of a four-bar.** For positive lengths, the closed quadrilaterals form an empty set
  if some side is longer than the others together, two connected components if
  `s + l` is strictly less than the sum of the other two, and one component otherwise.
- **Exact straight lines.** In a Euclidean plane, Peaucellier's cell (arms `b`, rhombus `a`,
  `a < b`) is an inversion of radius `√(b² − a²)`, and the pen of the Peaucellier–Lipkin linkage
  traces exactly the points of a line whose distance from the cell's pivot lies in an open
  interval: one open segment, two, or none, depending on the position of the crank's pivot. Hart's
  antiparallelogram gives a signed inversion, and Hart's five-bar linkage traces exactly a set of
  the same kind.

The infinitesimal flexes of a framework are the ones defined in
SwitchingGamesForestCountsAndBracedGrids (4.0); here they are computed for the closed polygon.
The smooth-manifold consequence of 1.2 uses the Tau Ceti theory of regular levels; inversion is
Mathlib's.

Layer 1 treats arms and closed polygons: their reach, regular values and infinitesimal flexes.
Layer 2 treats quadrilaterals: Grashof's criterion and the number of components. Layer 3 treats
the inversors of Peaucellier and Hart and the exact straight-line motion they produce.

## Conventions

- **Sides.** Side directions are elements of Mathlib's `Circle`, the unit complex numbers; a
  family `u : ι → Circle` over a finite type `ι` is a polygon with side vectors `ℓ i * u i`. It is
  closed when `∑ i, ℓ i * u i = 0`; `closedPolygons ℓ` is the set of closed ones, a subset of the
  product of circles with the product topology. Rotations act on it diagonally; this roadmap works
  with the closed polygons themselves, not with their quotient by rotations.
- **Generic.** A finite family of reals `ℓ` is generic when no subset `J` of the indices is
  median, that is, `∑_{i ∈ J} ℓ_i ≠ ∑_{i ∉ J} ℓ_i`; equivalently no signed sum `∑ ±ℓ_i` is `0`.
  The empty family is not generic (`J = ∅` is median).
- **Quadrilaterals.** Lengths `ℓ : Fin 4 → ℝ`; `s` and `l` are `univ.inf' univ_nonempty ℓ` and
  `univ.sup' univ_nonempty ℓ`, and "Grashof" means `2(s + l) ≤ ∑ ℓ`, that is, `s + l` is at most
  the sum of the other two lengths. A side `k` is long when `∑ ℓ < 2 ℓ_k`.
- **Full turn.** Sides `i`, `j` turn fully relative to each other (`FullTurn ℓ i j`) when for
  every `θ ∈ Circle` some closed polygon has `u_j = θ u_i`. The cyclic order of the sides does not
  enter: the closing equation is symmetric in the indices.
- **Plane.** Layer 3 works in a Euclidean affine space `Pt` over an inner product space `V` with
  `finrank ℝ V = 2` (a `Fact`); `⟪·, ·⟫` is the real inner product of `V`. `lineMap A B t` is the
  point `A + t (B − A)`, for every real `t`. `inversion O R x = O + (R / dist x O)² (x − O)` is
  Mathlib's inversion; it sends `O` to `O`.
- **Linkage traces.** The Peaucellier–Lipkin linkage has fixed pivots `O` and `X`, arms `O A`,
  `O B` of length `b`, rhombus `A P B Q` of side `a` and crank `X P` of length `dist X O`; its pen
  is `Q`. Hart's linkage has an antiparallelogram `A B C D`, a real `t`, fixed pivots `O` and
  `X`, the point of `A B` with parameter `t` held at `O`, the point of `A D` with parameter `t` on
  the crank `X P` of length `dist X O`, and the pen at the point of `C B` with parameter `t`.

## Layer 1: arms, closed polygons and their regular points

### 1.0 Definitions

`closedPolygons ℓ`, `IsGeneric ℓ`, `closureMap ℓ` (1.2) and `cycleBar n` (1.3) as in the
conventions and below; `infFlexes p bar` is copied from SwitchingGamesForestCountsAndBracedGrids
4.0.

### 1.1 The reach of a planar arm

**Theorem** (`range_sum_mul_circle`). Let `ι` be finite and `ℓ i ≥ 0`. Then
`{∑ i, ℓ i * u i | u : ι → Circle} = {z | ‖z‖ ≤ ∑ ℓ ∧ ∀ k, 2ℓ_k − ∑ ℓ ≤ ‖z‖}`.

In particular `closedPolygons ℓ` is nonempty if and only if `2ℓ_k ≤ ∑ ℓ` for every `k` (the
polygon inequality).

*Needs:* Mathlib `Finset.induction_on`, `norm_add_le`, `norm_sub_norm_le`,
`intermediate_value_Icc`.

*Route (proved here).* Write `Ann(r, R) = {z | r ≤ ‖z‖ ≤ R}`.

(a) *Annulus plus circle.* For `0 ≤ r ≤ R` and `c ≥ 0`,
`{z + c u | z ∈ Ann(r, R), u ∈ Circle} = Ann(max(0, r − c, c − R), R + c)`. The inclusion `⊆` is
the triangle inequality: `‖z + cu‖ ≤ R + c`, `‖z + cu‖ ≥ ‖z‖ − c ≥ r − c` and
`‖z + cu‖ ≥ c − ‖z‖ ≥ c − R`. For `⊇`, let `ρ = ‖w‖` lie in the right-hand range; we need `z` with
`‖w − z‖ = c` and `r ≤ ‖z‖ ≤ R`. If `w ≠ 0`, the points `z(β) = w − c (w/ρ) e^{iβ}` have
`‖z(β)‖² = ρ² + c² − 2ρc cos β`, which runs continuously over `[(ρ − c)², (ρ + c)²]`; this interval
meets `[r², R²]` because `|ρ − c| ≤ R` (from `ρ ≤ R + c` and `ρ ≥ c − R`) and `r ≤ ρ + c`, so the
intermediate value theorem gives `β`. If `w = 0`, then `0` in the range means `c ≤ R` and
`r ≤ c`, and `z = −c` works.

(b) *Induction.* Over the empty family the set of endpoints is `{0} = Ann(0, 0)`, which is the
claim (both conditions reduce to `‖z‖ ≤ 0`). Adding an index `k` with length `c = ℓ_k` to a family
with sum `S` and inner radius `r = max(0, max_i (2ℓ_i − S))` gives, by (a), the annulus with outer
radius `S + c` and inner radius `max(0, r − c, c − S)`. Since `r − c = max(−c, max_i(2ℓ_i − S) − c)`
and `−c ≤ 0`, this equals `max(0, max_i (2ℓ_i − (S + c)), 2c − (S + c))`, the inner radius for
the enlarged family. The polygon inequality is the case `z = 0`.

**Check.** Nonnegativity of the lengths is needed for the formula: for `ℓ = (−1)` the endpoints are
the unit circle, while the formula gives `{z | ‖z‖ ≤ −1 ∧ −1 ≤ ‖z‖} = ∅`.

### 1.2 Generic smoothness

**Definition** (`closureMap`). `closureMap ℓ z = ((‖z i‖² − 1)_i, ∑ i, ℓ i * z i)`, a map
`(ι → ℂ) → (ι → ℝ) × ℂ`. Its zero set is `closedPolygons ℓ`, viewed in `ι → ℂ`.

**Theorem** (`isRegularValue_closureMap_iff`). For every `ℓ : ι → ℝ`, `0` is a regular value of
`closureMap ℓ` (Tau Ceti `TauCeti.IsRegularValue` for the models `𝓘(ℝ, ι → ℂ)` and
`𝓘(ℝ, (ι → ℝ) × ℂ)`) if and only if `ℓ` is generic.

*Consequence* (not stated separately in `Suggested.lean`: one application of the pinned
theorem). For generic `ℓ`, Tau Ceti's `TauCeti.isManifold_regularLevel` (with `m = ∞`; the
map is polynomial, hence smooth) makes the level `{z // closureMap ℓ z = 0}` a smooth manifold for
the atlas `TauCeti.regularLevelChartedSpace`, modelled on `Fin (2n − (n + 2)) → ℝ`, `n = card ι`:
a manifold of dimension `n − 2`. It is compact, being closed and bounded in `ι → ℂ`.

*Needs:* Tau Ceti `TauCeti.IsRegularValue`; Mathlib `mfderiv_eq_fderiv`,
`hasStrictFDerivAt_norm_sq`; 1.0.

*Route (proved here).* On normed spaces `mfderiv` is `fderiv` composed on both sides with
continuous linear equivalences (`mfderiv_eq_fderiv`), so one is surjective exactly when the
other is. At `z` the derivative is
`D(h) = ((2 Re(conj(z_i) h_i))_i, ∑ ℓ_i h_i)`. Let `z` be a zero, so `|z_i| = 1`, and write
`h_i = (a_i + i t_i) z_i` with real `a_i, t_i` (every `h_i` has this form). Then
`D(h) = ((2a_i)_i, ∑ ℓ_i a_i z_i + i ∑ ℓ_i t_i z_i)`. Given a target `(c, w)`, the choice
`a_i = c_i/2` is forced, and the second component can be made `w` for every `w` exactly when the
vectors `ℓ_i z_i` span `ℂ` over `ℝ`. So `z` is a regular point if and only if the `ℓ_i z_i` do not
all lie on one real line `ℝ v` with `|v| = 1`.
If `ℓ` is not generic, with median `J`, put `z_i = 1` on `J` and `z_i = −1` off `J`: then
`∑ ℓ_i z_i = 0`, so `z` is a zero, and all `ℓ_i z_i` are real, so `z` is not regular.
If some zero `z` is not regular, then `ℓ_i z_i = σ_i v` with real `σ_i`, and `|σ_i| = |ℓ_i|`, so
`σ_i = ε_i ℓ_i` with `ε_i = ±1` (any sign where `ℓ_i = 0`). Then `0 = ∑ ℓ_i z_i = v ∑ ε_i ℓ_i`
gives `∑ ε_i ℓ_i = 0`, and `J = {i | ε_i = 1}` is median: `ℓ` is not generic. This covers the
empty `ι` (the level is one point, `D` maps into `0 × ℂ` and is not onto; `J = ∅` is median).

**Checks.** `ℓ = (1, 1, 1)` is generic (every subset sum is an integer and the total `3` is odd),
so the closed equilateral triangles form a compact `1`-manifold. `ℓ = (1, 1, 1, 1)` is not:
`z = (1, 1, −1, −1)` is a zero at which every `ℓ_i z_i` is real, and there `D` misses
`(0, 1)`. For `ι` with one element, `ℓ = (0)` is not generic and the level is the whole circle,
on which `D` has second component `0`.

### 1.3 Infinitesimal flexes of a closed polygon

**Definition** (`cycleBar`). On `Fin n` (`n ≠ 0`), `cycleBar n i j` says `j = i + 1`, indices mod
`n`: the bars of the `n`-gon.

**Theorem** (`finrank_infFlexes_cycleBar`). Let `n ≠ 0` and `p : Fin n → ℝ × ℝ` with
`p (i + 1) ≠ p i` for every `i`. The space `infFlexes p (cycleBar n)` has dimension `n + 1` if the
points `p i` are collinear and `n` if they are not. (For `n = 1` the hypothesis fails, since
`0 + 1 = 0` in `Fin 1`; the content is for `n ≥ 2`.)

*Needs:* SwitchingGamesForestCountsAndBracedGrids 4.0 (`infFlexes`, copied); Mathlib
`LinearMap.finrank_range_add_finrank_ker`, `Collinear`, `collinear_iff_of_mem`.

*Route (proved here).* Let `e_i = p i − p (i + 1) ≠ 0` and let
`T : (Fin n → ℝ × ℝ) → (Fin n → ℝ)`, `(T u)_i = ⟨u i − u (i + 1), e_i⟩`. The bar `i, j` with
`j = i + 1` imposes exactly `(T u)_i = 0`, so `infFlexes p (cycleBar n) = ker T` and its dimension
is `2n − rank T`. A linear form `ω` on `ℝ^n` vanishes on the range of `T` iff
`∑ ω_i ⟨u i − u (i + 1), e_i⟩ = 0` for all `u`; the coefficient of `u v` is
`ω_v e_v − ω_{v−1} e_{v−1}`, so this holds iff all vectors `ω_i e_i` equal one vector `c`. Since
`e_i ≠ 0`, `ω` is determined by `c`, and `c` must lie on every line `ℝ e_i`. So the annihilator of
the range has dimension `1` if all `e_i` are parallel and `0` otherwise, and
`rank T = n − 1` or `n`. All `e_i` are parallel iff the points are collinear: each
`p i = p 0 − (e_0 + ⋯ + e_{i−1})` lies on `p 0 + ℝ e_0` when they are parallel, and conversely
collinear points have every nonzero difference along the line. Hence the dimension is
`2n − (n − 1) = n + 1` or `2n − n = n`. For `n = 2` the two bars coincide and the count `3` agrees.

**Checks.** The unit square `(0,0), (1,0), (1,1), (0,1)` has a `4`-dimensional space of flexes:
the three infinitesimal rigid motions and one shear. A triangle with non-collinear vertices has
exactly the `3`-dimensional space of rigid motions. The hypothesis on the sides is needed: with
`p 0 = p 1 = (0, 0)`, `p 2 = (1, 0)`, `p 3 = (0, 1)` (`n = 4`, not collinear) the bar `0 1` imposes
nothing, the other three bars are independent, and the dimension is `8 − 3 = 5 ≠ 4`.

### Examples

- `ℓ = (1, 1, 3)`: the endpoints fill `1 ≤ ‖z‖ ≤ 5` and there is no closed polygon.
  `ℓ = (1, 2, 3)`: the inner radius is `max(0, 6 − 6) = 0`; the closed polygons are the flat ones
  `u = (v, v, −v)`, and `ℓ` is not generic (`J = {1, 2}`).
- `ℓ = (2, 3, 4, 4)` is generic (total `13` is odd): its closed polygons form a compact smooth
  surface in `ℂ⁴` (dimension `4 − 2 = 2`).

### Dependencies

Mathlib (complex numbers, `Circle`, intermediate value theorem, linear algebra); Tau Ceti regular
values (`TauCeti.IsRegularValue`) and, for the consequence of 1.2, regular levels
(`TauCeti.isManifold_regularLevel`); SwitchingGamesForestCountsAndBracedGrids 4.0 (`infFlexes`).

## Layer 2: quadrilaterals

### 2.0 Definitions

`FullTurn ℓ i j`: `∀ θ : Circle, ∃ u ∈ closedPolygons ℓ, u j = θ * u i`.

### 2.1 Grashof's theorem

**Theorem** (`fullTurn_iff_grashof`). Let `ℓ : Fin 4 → ℝ` with `ℓ_k ≥ 0` and `i ≠ j`. Then sides
`i` and `j` turn fully relative to each other if and only if `min(ℓ_i, ℓ_j) = s` and
`2(s + l) ≤ ∑ ℓ`.

He and Guest (Proposition 8) state the direction "⇐" for a shortest side and a neighbouring side;
the converse and the form for every pair of sides are proved here.

Consequently some pair of sides turns fully iff `2(s + l) ≤ ∑ ℓ`, and then every pair containing a
shortest side does.

*Needs:* 1.1 (for two lengths: `{ℓ_k u_k + ℓ_r u_r} = {z | |ℓ_k − ℓ_r| ≤ ‖z‖ ≤ ℓ_k + ℓ_r}`).

*Route (proved here).* Let `k, r` be the other two indices and `I = [|ℓ_k − ℓ_r|, ℓ_k + ℓ_r]`.
Multiplying a closed polygon by `conj(u_i)` keeps it closed, so `FullTurn ℓ i j` holds iff for
every `θ` there are `u_k, u_r` with `ℓ_k u_k + ℓ_r u_r = −(ℓ_i + ℓ_j θ)`, iff (1.1 for `k, r`)
`|ℓ_i + ℓ_j θ| ∈ I` for every `θ`. By 1.1 for `i, j`, `|ℓ_i + ℓ_j θ|` takes exactly the values in
`[|ℓ_i − ℓ_j|, ℓ_i + ℓ_j]`. So `FullTurn ℓ i j` iff
(★) `ℓ_i + ℓ_j ≤ ℓ_k + ℓ_r` and `|ℓ_k − ℓ_r| ≤ |ℓ_i − ℓ_j|`.
(★) is symmetric under `i ↔ j` and `k ↔ r`, so assume `ℓ_i ≥ ℓ_j` and `ℓ_k ≥ ℓ_r`.
(⇒) Subtracting `ℓ_i − ℓ_j ≥ ℓ_k − ℓ_r` from `ℓ_i + ℓ_j ≤ ℓ_k + ℓ_r` gives `ℓ_j ≤ ℓ_r ≤ ℓ_k`, so
`ℓ_j = s`, and `l ∈ {ℓ_i, ℓ_k}`. If `l = ℓ_i`, then `s + l = ℓ_j + ℓ_i ≤ ℓ_k + ℓ_r`; if `l = ℓ_k`,
then `s + l = ℓ_j + ℓ_k ≤ ℓ_i + ℓ_r` by the second inequality. Either way `2(s + l) ≤ ∑ ℓ`.
(⇐) Let `ℓ_j = s` and `2(s + l) ≤ ∑ ℓ`. If `ℓ_i = l`, then `ℓ_i + ℓ_j = s + l ≤ ℓ_k + ℓ_r`, and
`ℓ_k − ℓ_r ≤ l − s = ℓ_i − ℓ_j` since `ℓ_k, ℓ_r ∈ [s, l]`. Otherwise `ℓ_k = l` (as
`ℓ_k ≥ ℓ_r`), so `ℓ_i + ℓ_j ≤ ℓ_k + ℓ_r` (`ℓ_i ≤ l`, `s ≤ ℓ_r`) and
`ℓ_k − ℓ_r = l − ℓ_r ≤ ℓ_i − s` is `s + l ≤ ℓ_i + ℓ_r`, the hypothesis.

**Checks.** `ℓ = (2, 3, 4, 4)`: `2(2 + 4) = 12 ≤ 13`; sides `1, 3` turn fully
(`2 + 4 ≤ 3 + 4`, `|3 − 4| ≤ |2 − 4|`), sides `2, 3` do not (`3 + 4 > 2 + 4`).
`ℓ = (3, 3, 4, 5)`: `2(3 + 5) = 16 > 15`, no pair turns fully. Ties: `ℓ = (1, 2, 1, 2)` (a
parallelogram linkage) has `2(1 + 2) = 6 = ∑ ℓ`, and sides `1, 2` turn fully. The pair condition
is not "`i` or `j` is shortest" alone: in `(1, 1, 1, 4)` side `1` is shortest but there is no
closed polygon at all (`2(1 + 4) = 10 > 7`).

### 2.2 The components of the space of quadrilaterals

**Theorem** (`card_connectedComponents_quadrilaterals`). Let `ℓ : Fin 4 → ℝ` with every `ℓ_k > 0`.
The number of connected components of `closedPolygons ℓ` is `0` if some side is long
(`∑ ℓ < 2ℓ_k`), otherwise `2` if `2(s + l) < ∑ ℓ`, and `1` otherwise.

Rotations act freely, and `u ↦ (u_1, conj(u_1) u)` identifies `closedPolygons ℓ` with
`Circle × M`, where `M` is the set of closed polygons with `u_1 = 1`, a copy of the polygon space
`M_ℓ` of Farber and Schütz; so the count is that of `M_ℓ`, which Farber and Schütz (Example 2)
derive for every `n` from their Theorem 1. The proof below is elementary and does not use it.

*Needs:* 1.1, 2.1; Mathlib `IsPreconnected.image`, `IsPreconnected.union`,
`isPreconnected_iUnion`, `ConnectedComponents`, `Real.continuous_sqrt`.

*Route (proved here).* If some side is long, the set is empty by 1.1. Otherwise fix `m` with
`ℓ_m = s` and choose `j ≠ m` with `ℓ_j ≠ ℓ_m` if there is one; let `k, r` be the other two
indices, `I = [|ℓ_k − ℓ_r|, ℓ_k + ℓ_r]`.

(a) *The equilateral case* (all `ℓ_k = s`; here `2(s + l) = ∑ ℓ`). Scaling, `u_1 + u_2 + u_3 +
u_4 = 0`. If `u_1 + u_2 = 0` then `u_3 + u_4 = 0`. Otherwise `w = u_1 + u_2 ≠ 0`, and the unit
vectors with sum `w` are exactly `u_1, u_2` (both satisfy `|w − x| = 1`, `|x| = 1`, which has two
solutions symmetric about `ℝw`), so `{u_3, u_4} = {−u_1, −u_2}`. Thus the set is the union of the
three tori `u_a = −u_b`, `u_c = −u_d` over the three pairings; each is connected, and
`(1, −1, −1, 1)` and `(1, −1, 1, −1)` lie in two of them each, joining all three. One component.

(b) *Otherwise* `ℓ_j ≠ ℓ_m`, so `w = ℓ_m u_m + ℓ_j u_j` has `|w| ≥ |ℓ_j − ℓ_m| > 0`. Let
`θ = u_j conj(u_m)` and `A = {θ ∈ Circle | |ℓ_m + ℓ_j θ| ∈ I}`. Since
`|ℓ_m + ℓ_j θ|² = ℓ_m² + ℓ_j² + 2ℓ_m ℓ_j Re θ` is increasing in `Re θ`, `A` is the set of `θ`
with `Re θ` in a closed interval. It is nonempty (no side is long, so
`[|ℓ_m − ℓ_j|, ℓ_m + ℓ_j]` meets `I`), and it contains `1` or `−1`: otherwise
`|ℓ_m − ℓ_j| < |ℓ_k − ℓ_r|` and `ℓ_k + ℓ_r < ℓ_m + ℓ_j`, and adding these (with `ℓ_j ≥ ℓ_m`,
`ℓ_k ≥ ℓ_r` after renaming) gives `ℓ_m > ℓ_r`, against `ℓ_m = s`. Hence `A` is a closed arc
symmetric about `ℝ`, or the whole circle. For `(u_m, u_j)` in
`Dom = {(u_m, u_j) | u_j conj(u_m) ∈ A}`, which is homeomorphic to `Circle × A` and connected,
and `σ = ±1`, put `e = −w/|w|`, `c = (ℓ_k² + |w|² − ℓ_r²)/(2ℓ_k |w|) ∈ [−1, 1]`,
`u_k = e (c + iσ√(1 − c²))`, `u_r = (−w − ℓ_k u_k)/ℓ_r`. This gives continuous maps
`Φ_σ : Dom → closedPolygons ℓ` (law of cosines: `|u_r| = 1`), and every closed polygon is
`Φ_σ(u_m, u_j)` for some `σ`, since the solutions of `ℓ_k x + ℓ_r y = −w` in unit vectors are the
two values of `u_k` (one when `c = ±1`). The function `g(u) = Im(conj(u_k) u_r)` equals
`−σ √(1 − c²) |w| / ℓ_r` on `Φ_σ(Dom)`.
If `2(s + l) < ∑ ℓ`: by 2.1 the pair `m, j` turns fully, so `A` is the circle, and the
inequalities (★) of 2.1 for `m, j` are strict: in the (⇐) argument of 2.1 an equality in either
one forces `∑ ℓ = 2(s + l)`. So `|w| ∈ (|ℓ_k − ℓ_r|, ℓ_k + ℓ_r)`, `|c| < 1`, and `g ≠ 0` everywhere.
The sets `{g > 0} = Φ_{−1}(Dom)` and `{g < 0} = Φ_1(Dom)` are disjoint, open, nonempty and
connected: two components.
If `2(s + l) ≥ ∑ ℓ`: either `A` is not the whole circle, or `A` is the circle and one inequality
of (★) is an equality (were both strict, the (⇒) argument of 2.1 would give `2(s + l) < ∑ ℓ`).
In the first case `A` has a boundary point `θ₀` in `A`, where
`|ℓ_m + ℓ_j θ₀|` is an endpoint of `I` by continuity; in the second case `θ₀ = 1` or `−1` has this
property. There `c = ±1`, so `Φ_1` and `Φ_{−1}` agree over `θ₀`. Thus the two connected sets
`Φ_1(Dom)` and `Φ_{−1}(Dom)` meet, and their union, the whole space, is connected: one component.

**Checks.** `(2, 3, 4, 4)`: no long side, `12 < 13`, two components. `(3, 3, 4, 5)`:
`16 > 15`, one component. `(1, 1, 1, 4)`: `7 < 8`, empty.
`(1, 1, 1, 1)` and `(1, 2, 1, 2)`: `2(s + l) = ∑ ℓ`, one component. `(1, 1, 1, 3)`: `{4}` is median,
the polygons are the rotations of one flat shape, one component.

### Examples

- The four-bar with ground `2`, crank `1`, coupler `3` and rocker `3/2` has no long side
  (`3 < 9/2`) and `s + l = 4 > 2 + 3/2`: no two sides turn fully, and its configuration space is
  connected.
- For `2(s + l) < ∑ ℓ`, the two components are exchanged by complex conjugation
  `u ↦ conj ∘ u`, which reverses `g`.

### Dependencies

Layer 1 (1.1); Mathlib topology of `Circle`, connectedness and continuous images.

## Layer 3: inversors and exact straight-line motion

### 3.0 Definitions

`IsPeaucellierCell a b O A B P Q`: `dist O A = dist O B = b`, `dist A P = dist P B = dist B Q =
dist Q A = a`, `A ≠ B`, and `midpoint A B = midpoint P Q` (the rhombus `A P B Q` is not folded).
`IsAntiparallelogram a b A B C D`: `dist A B = dist C D = a`, `dist B C = dist D A = b`, and
`midpoint A C ≠ midpoint B D` (not a parallelogram). `peaucellierTrace a b O X` and
`hartTrace a b t O X` are the sets of pen positions described in the conventions.

### 3.1 Peaucellier's cell is an inversor

**Theorem** (`IsPeaucellierCell.eq_inversion`). In a Euclidean plane, if `A P B Q` with arms
`O A`, `O B` is a Peaucellier cell with `a < b` and `R² = b² − a²`, then
`Q = inversion O R P`.

*Needs:* Mathlib `EuclideanGeometry.inversion` (definition), `inner_add_left`,
`Collinear`; the plane hypothesis `finrank ℝ V = 2`.

*Route (proved here; Kempe, Fig. 7).* Let `M = midpoint A B = midpoint P Q`, `m = A − M`, so
`B − M = −m`, `Q − M = −(P − M)`. From `‖O − A‖ = ‖O − B‖`, `⟨M − O, m⟩ = 0` and
`‖M − O‖² = b² − ‖m‖²`; likewise `⟨P − M, m⟩ = 0` and `‖P − M‖² = a² − ‖m‖²`. Hence
`⟨P − O, Q − O⟩ = ‖M − O‖² − ‖P − M‖² = b² − a² > 0` (as `0 ≤ a < b`), so `P ≠ O`. Both `P − O`
and `Q − O` are orthogonal to `m ≠ 0`; in the plane the orthogonal complement of `m` is a line, so
`Q − O = λ (P − O)` and `λ ‖P − O‖² = b² − a² = R²`, which is `Q = inversion O R P`.

**Check.** Both nondegeneracy conditions are needed. Folded rhombus: `O = (−√3, 0)`,
`A = (0, 1)`, `B = (0, −1)`, `P = Q = (1, 0)`, `a = √2`, `b = 2` satisfies every condition except
the midpoint one, and `‖OP‖ ‖OQ‖ = (1 + √3)² ≠ 2`. Coincident arms: `O = (0, 0)`,
`A = B = (2, 0)`, `P = (2, 1)`, `Q = (2, −1)`, `a = 1`, `b = 2` satisfies all but `A ≠ B`, and
`inversion O √3 P = (6/5, 3/5) ≠ Q`.

### 3.2 The Peaucellier–Lipkin linkage

**Theorem** (`peaucellierTrace_eq`). In a Euclidean plane, for `a < b` and any points `O`, `X`,
the pen of the Peaucellier–Lipkin linkage traces exactly
`{Q | 2⟪Q − O, X − O⟫ = b² − a² ∧ b − a < dist O Q < b + a}`.

For `X ≠ O` and `0 < a` this is the part of the line perpendicular to `O X` at distance
`h = (b² − a²)/(2 dist O X)` from `O` lying strictly between the circles of radii `b − a` and
`b + a` about `O`: one open segment if `b − a < h < b + a`, two open segments symmetric about the
foot of the perpendicular if `h ≤ b − a` (that is, `2 dist O X ≥ b + a`), and empty if
`h ≥ b + a`. For `X = O`, and for `a ≤ 0`, it is empty.

*Needs:* 3.1; Mathlib `EuclideanGeometry.inversion_inversion`,
`EuclideanGeometry.dist_inversion_center`; the plane hypothesis.

*Route (proved here; Kempe, Figs. 5–7).* Put `κ = b² − a² > 0`. The crank condition
`‖P − X‖ = ‖O − X‖` is `‖P − O‖² = 2⟨P − O, X − O⟩`.
(⊆) Let a cell and `P` on the crank circle be given. By 3.1, `Q − O = κ (P − O)/‖P − O‖²`, so
`⟨Q − O, X − O⟩ = κ ⟨P − O, X − O⟩ / ‖P − O‖² = κ/2`. `A ≠ B` are two points at distance `b` from
`O` and `a` from `P`; two circles in the plane with distinct centres meet in two distinct points
only if `|b − a| < ‖P − O‖ < a + b`. So `‖Q − O‖ = κ/‖P − O‖ ∈ (b − a, b + a)`.
(⊇) Let `Q` satisfy the conditions (then `a > 0`, since `b − a < b + a`). Put
`P = inversion O R Q`, `R² = κ`; then `Q = inversion O R P`, `‖P − O‖ = κ/‖Q − O‖ ∈ (b − a, b + a)`,
and `‖P − O‖² = 2⟨P − O, X − O⟩` by the computation above read backwards. Let `δ = ‖P − O‖`,
`v = (P − O)/δ` and `n` a unit vector orthogonal to `v` (the plane hypothesis). With
`x = (b² − a² + δ²)/(2δ)` and `y = √(b² − x²) > 0` (positive by the strict inequalities), put
`A = O + x v + y n` and `B = O + x v − y n`. Then `dist O A = dist O B = b`,
`dist P A = dist P B = a`, `A ≠ B`. Put `Q' = A + B − P`, the reflection of `P` in `M`: it is at
distance `a` from `A` and `B`, and `midpoint A B = midpoint P Q'`; by 3.1
`Q' = inversion O R P = Q`.

**Check.** `a = 1`, `b = 2`, `O = (0, 0)`, `X = (1, 0)`: the pen moves on the line `x = 3/2` with
`1 < ‖Q‖ < 3`, the open segment from `(3/2, −3√3/2)` to `(3/2, 3√3/2)`; the endpoints are the
positions with `dist O P = b − a = 1`, where the arms coincide (`A = B`), which the cell excludes.
The midpoint `(3/2, 0)` is reached with `P = inversion O √3 (3/2, 0) = (2, 0)`, on the crank
circle `dist X P = 1`. With `X = (2, 0)` instead (`h = 3/4 < 1`) the trace is the two open
segments of the line `x = 3/4` with `√7/4 < |y| < √135/4`: the crank positions with
`3 ≤ dist O P ≤ 4` would need `dist O P ≥ b + a`, where the circles about `O` and `P` no longer
meet in two points. With `X = (3/2, 0)` (`h = 1 = b − a`) the trace is
`{(1, y) | 0 < |y| < 2√2}`, two open segments: the foot `(1, 0)` would need
`P = inversion O √3 (1, 0) = (3, 0)`, at distance `b + a` from `O`.

### 3.3 Hart's inversor

**Theorem** (`IsAntiparallelogram.hart`). In a Euclidean plane, let `A B C D` be an
antiparallelogram with `dist A B = dist C D = a`, `dist B C = dist D A = b`, and let `t` be real.
With `O = lineMap A B t`, `P = lineMap A D t`, `Q = lineMap C B t`, the points `O`, `P`, `Q` are
collinear and `⟪P − O, Q − O⟫ = t (1 − t) (b² − a²)`.

*Needs:* Mathlib `AffineMap.lineMap` (definition), `inner_sub_left`, `Collinear`; the plane
hypothesis.

*Route (proved here; Kempe, Figs. 11–12).* `P − O = t (D − B)` and `Q − O = (1 − t)(C − A)`.
Polarization gives
`2⟨D − B, C − A⟩ = ‖D − A‖² + ‖B − C‖² − ‖D − C‖² − ‖B − A‖² = 2b² − 2a²`, which is the inner
product identity. For collinearity, let `w = (A + C) − (B + D) ≠ 0`. From
`‖B − A‖² − ‖D − A‖² = ‖D − C‖² − ‖B − C‖²`, expanding, `⟨B − D, w⟩ = 0`; from
`‖B − A‖² − ‖B − C‖² = ‖D − C‖² − ‖D − A‖²`, `⟨A − C, w⟩ = 0`. In the plane both `D − B` and
`C − A` lie on the line orthogonal to `w`, so `P − O` and `Q − O` are parallel.

**Check.** The inner product identity holds for every quadrilateral with these side lengths, but
collinearity needs the antiparallelogram: the parallelogram `A = (0, 0)`, `B = (2, 0)`,
`C = (2, 1)`, `D = (0, 1)` (`a = 2`, `b = 1`, `t = 1/2`) gives `O = (1, 0)`, `P = (0, 1/2)`,
`Q = (2, 1/2)`, not collinear, with `⟨P − O, Q − O⟩ = −1 + 1/4 = −3/4 = (1/4)(1 − 4)`.

### 3.4 Hart's straight-line linkage

**Theorem** (`hartTrace_eq`). In a Euclidean plane, for `a ≠ b`, `t ≠ 0`, `t ≠ 1` and any points
`O`, `X`, the pen of Hart's linkage traces exactly the points `Q` with
`2⟪Q − O, X − O⟫ = t (1 − t)(b² − a²)` and `|1 − t| |a − b| < dist O Q < |1 − t| (a + b)`.
For `X ≠ O` and `a, b > 0` this is, as in 3.2, the part of a line perpendicular to `O X` at
distance `h = |t (1 − t)(b² − a²)|/(2 dist O X)` from `O` lying strictly between the circles of
radii `|1 − t| |a − b|` and `|1 − t| (a + b)` about `O`: one open segment if
`|1 − t| |a − b| < h < |1 − t| (a + b)`, two open segments symmetric about the foot of the
perpendicular if `h ≤ |1 − t| |a − b|` (that is, `2 dist O X ≥ |t| (a + b)`), and empty if
`h ≥ |1 − t| (a + b)`. For `X = O`, and when `a ≤ 0` or `b ≤ 0`, it is empty
(then `|a − b| ≥ a + b`).

*Needs:* 3.3; the plane hypothesis.

*Route (proved here).* Put `κ = t (1 − t)(b² − a²) ≠ 0`.
(⊆) By 3.3 (and `κ ≠ 0`, so `P ≠ O`), `Q − O = κ (P − O)/‖P − O‖²`, and the crank condition gives
`2⟨Q − O, X − O⟩ = κ` as in 3.2. For the distance, `‖Q − O‖ = |1 − t| ‖C − A‖`, and
`‖C − A‖ ∈ (|a − b|, a + b)` by the triangle inequality in the triangles `A B C` and `A D C`,
with strict inequalities: if `‖C − A‖ = a + b` or `|a − b|`, then `B` and `D` both lie on the line
`A C` at the uniquely determined positions, and `A + C = B + D`, a parallelogram.
(⊇) Given `Q`, put `P = O + κ (Q − O)/‖Q − O‖²`; it lies on the crank circle (the computation of
3.2 backwards). Let `d₁ = ‖P − O‖/|t|`, `d₂ = ‖Q − O‖/|1 − t|`, so `d₁ d₂ = |b² − a²|`,
`d₂ ∈ (|a − b|, a + b)` and hence `d₁ ∈ (|a − b|, a + b)`. Let `σ = 1` if `a > b` and `−1` if
`a < b`, and `h = √(a² − ((σ d₂ + d₁)/2)²)`, positive because `|σ d₂ + d₁| < 2a`. In coordinates
with orthonormal `v, n` and origin `Z`, put `B = Z − (d₁/2) v`, `D = Z + (d₁/2) v`,
`A = Z + (σ d₂/2) v + h n`, `C = Z − (σ d₂/2) v + h n`. Then `dist A B = dist C D = a`,
`dist B C = dist D A = b` (since `σ d₁ d₂ = a² − b²`), and `A + C − B − D = 2h n ≠ 0`. Choose `v` as
the direction of `(P − O)/t` and `Z` so that `lineMap A B t = O`; then `lineMap A D t = P` and
`lineMap C B t = Q` because `D − B = (P − O)/t` and `C − A = −σ d₂ v = (Q − O)/(1 − t)`, the last
equality from `⟨P − O, Q − O⟩ = κ`.

**Checks.** `a = b` is excluded for a reason: `A = (0, 0)`, `B = (1, 0)`, `C = (0, 0)`,
`D = (0, 1)` is an antiparallelogram with `a = b = 1`; for `t = 1/2` the pen is
`Q = (1/2, 0) = O`, and with `X = (0, 0)` the crank condition holds (`dist X P = 1/2 = dist X O`),
so `O` is a pen position, while the right-hand side requires `dist O Q > 0`.

### Examples

- Kempe's lettering: in his Fig. 7 the cell's pivot is `O`, the crank-driven vertex `C` and the pen
  `P`; here they are `O`, `P` and `Q`.
- For `0 < t < 1` and `a > b` the constant `κ` is negative: `P` and `Q` lie on opposite sides of
  `O`, and `Q` is the image of `P` under inversion followed by the point reflection in `O`.

### Dependencies

Mathlib Euclidean geometry (`EuclideanGeometry.inversion`, `midpoint`, `AffineMap.lineMap`,
`Collinear`, inner product spaces of dimension `2`).

## Scope and ownership

**Owned here.** The reach of a planar arm and the polygon inequality (1.1); regular values of the
closure map (1.2); the dimension of the infinitesimal flexes of a closed polygon (1.3); Grashof's
criterion (2.1) and the component count of the space of quadrilaterals (2.2); Peaucellier's and
Hart's inversors and the exact traces of their straight-line linkages (3.1–3.4).

**Used from other roadmaps.** SwitchingGamesForestCountsAndBracedGrids owns bar frameworks in the
plane, their infinitesimal flexes `infFlexes` and infinitesimal rigidity (4.0), and the Bolker–Crapo
theorem for braced grids (4.1). Its definition `infFlexes` is copied verbatim; 1.3 computes it for
the `n`-gon. Nothing else of that roadmap is used.

**From the libraries.** Regular values, regular levels and their charts are Tau Ceti's
(`TauCeti.IsRegularValue`, `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`);
1.2 supplies the regularity those statements need. Inversion and its basic properties are
Mathlib's.

**Carriers and generality.** Polygons live in `ℂ` through `Circle`; frameworks in `ℝ × ℝ`, as in
SwitchingGamesForestCountsAndBracedGrids; the linkages of Layer 3 in any Euclidean affine plane.
1.1 and 2.1 are stated for nonnegative lengths; 1.2 for all real lengths; 2.2 for positive
lengths, generic or not. The quotient of the closed polygons by rotations, which Farber and
Schütz call the polygon space `M_ℓ` and state to be a closed smooth `(n − 3)`-manifold for generic
`ℓ`, is not formed here; the closed polygons themselves form the `(n − 2)`-manifold of 1.2.

**Not treated.** The Betti numbers of polygon spaces (Farber–Schütz, Theorem 1, by Morse theory on
manifolds with an involution) and with them the component count for `n ≥ 5`; the structure of
disconnected polygon spaces; polygon spaces in `ℝ³`; Kempe's universality theorem (every bounded
piece of a real plane algebraic curve is traced by a linkage; Kapovich–Millson, Theorem E, from
their Theorem A on functional linkages) and its
functional-linkage gadgets; the carpenter's rule theorem and expansive motions (Connelly,
Demaine and Rote); coupler curves of the four-bar. Each needs a large body of theory that no
statement here uses.

**What the layers are for.** No consumer of these statements is declared. Layer 1 is where the
topology of polygon spaces starts: the Betti numbers and the component count for `n ≥ 5` listed
above are statements about the polygon space, the quotient by rotations of the closed polygons
(a manifold by 1.2 when `ℓ` is generic), and the polygon inequality of 1.1 says when it is
nonempty. Layer 2 is the case `n = 4` of the component count, done by elementary means. Layer 3
stands alone: inversion by a linkage and the exact straight-line motion it produces.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0)
proves the planar realization of side lengths in vertex form for `k ≥ 3` sides:
`PaperLib.Polygon.exists_planar_edgeLength_eq_iff` in
`PaperLib/Geometry/Euclidean/PolygonalLinkage/Basic.lean`, the polygon-inequality case of 1.1; the
same folder has O'Rourke's extended Cauchy arm lemma. Its
`PaperLib/Geometry/Euclidean/Tensegrity/` proves the planar Maxwell–Calladine count
(`PaperLib.EuclideanGeometry.maxwell_calladine_index_finTwo`, `Basic.lean`) and that the unit
square as a `4`-cycle has no nonzero equilibrium stress
(`PaperLib.EuclideanGeometry.barEquilibriumStressSubmodule_cycleGraph_four_unitSquareConfig_eq_bot`,
`Duality.lean`), a special case of the stress computation in 1.3; and
`PaperLib/Geometry/Euclidean/RigidMotion.lean` proves that this square is not infinitesimally
rigid (`PaperLib.EuclideanGeometry.not_isInfinitesimallyRigid_cycleGraph_four_unitSquareConfig`),
a consequence of the count `4 > 3` in 1.3. jpbald93/LEAN-verification
(commit `b8b9b4a4`, CC-BY-4.0), `PaperI/layer15/L15_compare_inversion.lean`, proves for a
Peaucellier cell in `EuclideanSpace ℝ (Fin 2)` with `A ≠ B` and `P ≠ Q` that `O`, `P`, `Q` are
collinear (`L15CmpInversion.cov_classical_I3a`), that `dist O P * dist O Q = b² − a²`
(`L15CmpInversion.cov_classical_I3b`), and that the pen stays on a line
(`L15CmpInversion.cov_classical_I3c`), the inclusion `⊆` of 3.2 without the distance bounds.
facebookresearch/atlas-lean (commit `9b10bd32`), `PhyslibExt/Mechanics/MachineElements.lean`,
proves local branches of a four-bar at regular configurations
(`Mechanics.MachineElements.FourBar.exists_local_branch`) and that a ground link longer than the
other three together admits no closed configuration
(`Mechanics.MachineElements.FourBar.not_isClosed_of_lt_ground`); it has no Grashof theorem. None of
these libraries is a dependency of Tau Ceti, so the statements are made here in their own shape.

## Exact supplier contracts

### From Mathlib

- `Circle` (unit complex numbers, a topological group), `Mathlib/Analysis/Complex/Circle.lean`.
- `mfderiv_eq_fderiv` (`mfderiv% f x` is `fderiv 𝕜 f x` composed on the right with
  `NormedSpace.fromTangentSpace x` and on the left with
  `(NormedSpace.fromTangentSpace (f x)).symm`),
  `Mathlib/Geometry/Manifold/MFDeriv/NormedSpace.lean`; `NormedSpace.fromTangentSpace v`
  (`TangentSpace 𝓘(𝕜, E) v ≃L[𝕜] E`),
  `Mathlib/Geometry/Manifold/IsManifold/Basic.lean`; `hasStrictFDerivAt_norm_sq`,
  `Mathlib/Analysis/InnerProductSpace/Calculus.lean`.
- `intermediate_value_Icc`, `Mathlib/Topology/Order/IntermediateValue.lean`; `norm_add_le`,
  `norm_sub_norm_le`; `Finset.induction_on`.
- `IsPreconnected.image`, `IsPreconnected.union`, `isPreconnected_iUnion`,
  `Mathlib/Topology/Connected/Basic.lean`; `ConnectedComponents`,
  `Mathlib/Topology/Connected/Clopen.lean`; `Real.continuous_sqrt`,
  `Mathlib/Analysis/Real/Sqrt.lean`.
- `LinearMap.finrank_range_add_finrank_ker` (finite-dimensional domain),
  `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`.
- `Collinear`, `collinear_iff_of_mem`, `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`.
- `EuclideanGeometry.inversion` (`inversion c R x = (R / dist x c) ^ 2 • (x -ᵥ c) +ᵥ c`),
  `EuclideanGeometry.inversion_inversion` (`R ≠ 0`), `EuclideanGeometry.dist_inversion_center`
  (`dist (inversion c R x) c = R ^ 2 / dist x c`),
  `Mathlib/Geometry/Euclidean/Inversion/Basic.lean`.
- `inner_add_left`, `inner_sub_left`, `Mathlib/Analysis/InnerProductSpace/Basic.lean`;
  `midpoint`, `AffineMap.lineMap`.

### From Tau Ceti

- `TauCeti.IsRegularValue I J f y` (every point of `f ⁻¹' {y}` is a regular point, that is,
  `mfderiv I J f x` is surjective), `TauCeti/Geometry/Manifold/RegularValue.lean`.
- `TauCeti.regularLevelChartedSpace` and `TauCeti.isManifold_regularLevel` (boundaryless `M`,
  finite-dimensional `E` and `F`, `f` of class `C^m` at the points of the level, `1 ≤ m`,
  `IsRegularValue I 𝓘(ℝ, F) f c`, `finrank ℝ E − finrank ℝ F = n`; the level
  `{x // f x = c}` is a `C^m` manifold modelled on `Fin n → ℝ`),
  `TauCeti/Geometry/Manifold/RegularValue/Level.lean`. Used in the consequence of 1.2.

### From TauCetiRoadmap.SwitchingGamesForestCountsAndBracedGrids

- 4.0, `infFlexes (p : ι → ℝ × ℝ) (bar : ι → ι → Prop) : Submodule ℝ (ι → ℝ × ℝ)`, the velocity
  fields `u` with `((u i).1 − (u j).1)((p i).1 − (p j).1) + ((u i).2 − (u j).2)((p i).2 − (p j).2)
  = 0` for every bar `i j`. Copied verbatim; used in 1.3.

## References

- M. Farber, D. Schütz, *Homology of planar polygon spaces*, arXiv:math/0609140v1 (2006), §1: the
  space `M_ℓ`, generic length vectors, short, long and median subsets, smoothness for generic `ℓ`,
  Theorem 1 and Example 2 (components).
- A. B. Kempe, *How to Draw a Straight Line: A Lecture on Linkages*, Macmillan, London, 1877;
  Figs. 5–7 (Peaucellier's cell and linkage, with the computation `OA² − AP² = OC·OP`) and
  Figs. 11–12 (Hart's contra-parallelogram).
- Z. He, S. D. Guest, *Real and complexified configuration spaces for planar 4-bar linkages*,
  arXiv:2307.12203v3 (2024), Proposition 1 (lengths of a planar 4-bar) and §24, Proposition 8
  (the Grashof condition).
- M. Kapovich, J. J. Millson, *Universality theorems for configuration spaces of planar
  linkages*, arXiv:math/9803150v1 (1998), Theorems A and E.
- R. Connelly, E. D. Demaine, G. Rote, *Straightening polygonal arcs and convexifying polygonal
  cycles*, Discrete Comput. Geom. 30 (2003) 205–239.
