# Roadmap: Borsuk's partition problem

**Summary.** Borsuk asked in 1933 whether every set of diameter `1` in `ℝᵈ` can be divided into
`d + 1` sets of diameter smaller than `1`. This roadmap defines the Borsuk number `f(d)`, the least
number of parts of smaller diameter into which every bounded subset of `ℝᵈ` with at least two
points can be divided, and proves the classical facts about it on both sides of the conjecture.
Parts are colour classes: the set is divided by a colouring, and a class may be empty.

The headline theorems are these.

- *Lower bounds.* For `d ≥ 1`, the vertices of a regular simplex show `f(d) ≥ d + 1`, and the
  closed unit ball of `ℝᵈ` cannot be divided into `d` parts of smaller diameter (Borsuk's theorem
  on the ball, through the Borsuk–Ulam theorem). In the other direction, a grid of cubes divides
  every set of positive diameter into `(d + 1)ᵈ` parts, so `f(d)` is finite.
- *The plane.* Every bounded planar set with at least two points can be divided into three parts
  of smaller diameter, so `f(2) = 3`. The route encloses the set in a disc of radius `1/√3` times
  its diameter (Jung's theorem in the plane, proved in the route) and cuts the disc into three
  sectors in a well-chosen direction.
- *Kahn and Kalai.* For a prime `p`, the cut vectors of the `(2p − 1)`-element subsets of a
  `4p`-element set, points of `ℝᵈ` with `d = C(4p, 2) − 1`, cannot be divided into fewer than
  `C(4p, 2p − 1) / (C(4p, 0) + ⋯ + C(4p, p − 1))` parts of smaller diameter. For `p = 13` this
  gives `f(1325) ≥ 1663`, so Borsuk's conjecture fails in dimension `1325`; for large `d` it
  gives `f(d) ≥ c^√d` for some constant `c > 1`.

The roadmap builds on two roadmaps on main. LinearAlgebraMethodInCombinatorics supplies the
forbidden-intersection theorem of Frankl–Wilson type that bounds each part of the Kahn–Kalai set,
and TopologicalCombinatorics supplies the Borsuk–Ulam theorem behind the ball. From Mathlib it uses
Helly's theorem for compact convex sets and Bertrand's postulate.

Layer 1 defines the splitting predicate and the Borsuk number, with the upper bound by cubes and
the two lower bounds `d + 1`. Layer 2 is the plane: `f(2) = 3`. Layer 3 is the
Kahn–Kalai construction: the set, its diameter, the bound on its parts, the bound in dimension
`C(4p, 2) − 1`, dimension `1325`, and the asymptotic bound.

## Conventions

- **Euclidean space.** `ℝᵈ` is `EuclideanSpace ℝ (Fin d)` with its Euclidean distance; `ℝ⁰` is a
  single point. For a finite type `ι`, `EuclideanSpace ℝ ι` is the Euclidean space with
  coordinates indexed by `ι`, of dimension the number of elements of `ι`.
- **Diameter.** `diam S` is Mathlib's `Metric.diam`, the supremum of the distances between points
  of `S` when `S` is bounded, and `0` when `S` is unbounded. In a metric space such as `ℝᵈ`, `0 < diam S`
  holds exactly when `S` is bounded and has at least two points; "a set of positive diameter" means such a set.
- **Splitting.** `SplitsIntoSmaller S m` (1.1) says that some map `c` from the whole space to
  `Fin m` makes every colour class `{x ∈ S | c x = i}`, `i < m`, of diameter strictly smaller than
  `diam S`. Classes may be empty (diameter `0`). A set with `diam S = 0` (unbounded, empty or a
  single point) never splits, and since the space is nonempty no set splits into `0` parts.
- **Binomial sums.** `C(n, i)` is `n.choose i`. The sum `C(n, 0) + ⋯ + C(n, p − 1)` is
  `∑ i ∈ range p, n.choose i`, as in LinearAlgebraMethodInCombinatorics.
- **Pairs.** For `m : ℕ`, the pairs of `{0, …, m − 1}` are the elements of the subtype
  `{q : Fin m × Fin m // q.1 < q.2}`; there are `C(m, 2)` of them.

## Layer 1: the Borsuk number

### 1.1 Splitting into parts of smaller diameter

Define `SplitsIntoSmaller S m` for a set `S` of a pseudometric space and `m : ℕ`, as in the
Conventions. The parts are the colour classes of `S` under a map `c` to `Fin m`, so they are
pairwise disjoint and cover `S`.

**Checks.**
- A set `{x, y}` with `x ≠ y` splits into `2` parts (two classes of one point each, of diameter
  `0 < dist x y`) and not into `1` part (the only class is the whole set). A variant with `≤` in
  place of `<` would let every set split into one part.
- The whole real line `Set.univ : Set ℝ` splits into no number of parts: its diameter is `0` in
  Mathlib's convention, and no diameter is negative.

### 1.2 The Borsuk number

Define `borsukNumber d` as the least `m` such that every set of positive diameter in `ℝᵈ` splits
into `m` parts of smaller diameter (`sInf` of a set of natural numbers, which is nonempty by 1.3).

**Checks.**
- `borsukNumber 0 = 0`: every subset of `ℝ⁰` has diameter `0`, so the condition holds for `m = 0`.
- `borsukNumber 1 = 2`: by 1.5 it is at least `2`; a bounded set `S ⊆ ℝ` with at least two points
  lies in `[a, b]` with `a = inf S`, `b = sup S`, `b − a = diam S`, and the classes
  `S ∩ [a, (a + b)/2)` and `S ∩ [(a + b)/2, b]` have diameter at most `(b − a)/2`, so by 1.4
  it is at most `2`.

### 1.3 The upper bound by cubes

Prove `splitsIntoSmaller_pow`: every set `S` of positive diameter in `ℝᵈ` splits into `(d + 1)ᵈ`
parts of smaller diameter. With 1.4 this gives `borsukNumber d ≤ (d + 1)ᵈ`. (Proved here.)

*Route.* For `d = 0` there is no such `S`. Let `d ≥ 1`, `D = diam S > 0` and `k = d + 1`. For each
coordinate `j` let `aⱼ` be the infimum of `xⱼ` over `x ∈ S`; since `|xⱼ − yⱼ| ≤ dist x y ≤ D` for
`x, y ∈ S`, every `x ∈ S` has `0 ≤ xⱼ − aⱼ ≤ D`. Colour `x` by the vector of the numbers
`min(⌊k (xⱼ − aⱼ)/D⌋₊, k − 1) ∈ Fin k`, `j < d`, read as an element of `Fin (kᵈ)` through
Mathlib's `finFunctionFinEquiv`. Two points of `S` with the same colour have `|xⱼ − yⱼ| ≤ D/k` for
every `j`, hence distance at most `√d · D/(d + 1)`, and `√d < d + 1`. So each class has diameter at
most `√d · D/(d + 1) < D`.

### 1.4 The Borsuk number as a threshold

Prove `borsukNumber_le_iff`: `borsukNumber d ≤ m` holds exactly when every set of positive
diameter in `ℝᵈ` splits into `m` parts of smaller diameter. (Proved here.)

*Route.* If every such set splits into `m` parts, `Nat.sInf_le` gives `borsukNumber d ≤ m`.
Conversely, by 1.3 the set in the definition contains `(d + 1)ᵈ`, so `Nat.sInf_mem` puts
`borsukNumber d` in it: every set of positive diameter splits into `borsukNumber d` parts. A
splitting into `k ≤ m` parts is a splitting into `m` parts (compose the colouring with
`Fin.castLE`; the new classes are the old ones and empty sets, and an empty class has diameter
`0 < diam S`).

*Needs:* 1.3.

### 1.5 The regular simplex

Prove `succ_le_borsukNumber`: for `d ≥ 1`, `d + 1 ≤ borsukNumber d` (Kahn–Kalai, §1, p. 60;
Pak, §3.5, p. 29: no part of smaller diameter contains two vertices of a regular simplex).
(Proved here.)

*Route.* Let `e₁, …, e_d` be the standard basis of `ℝᵈ` and `v = t (1, …, 1)` with
`t = (1 − √(d + 1))/d`. Then `dist(eᵢ, eⱼ)² = 2` for `i ≠ j` and
`dist(eᵢ, v)² = (1 − t)² + (d − 1) t² = 1 − 2t + d t² = 2`, since `d t² − 2t − 1 = 0`. The set `T`
of these `d + 1` points has diameter `√2` and all its distances equal `√2`. Any map to `Fin d`
gives two of the `d + 1` points the same colour, and that class has diameter `√2 = diam T`. So `T`
does not split into `d` parts, and 1.4 gives `borsukNumber d > d`.

*Needs:* 1.4.

### 1.6 The ball

Prove `not_splitsIntoSmaller_closedBall`: for `d ≥ 1`, the closed unit ball of `ℝᵈ` does not
split into `d` parts of smaller diameter (Kahn–Kalai, §1, p. 60, as a consequence of the
Borsuk–Ulam theorem). (Proved here.)

*Route.* The ball `B` has diameter `2` (Mathlib `Metric.diam_closedBall_eq`; `ℝᵈ` is nontrivial for
`d ≥ 1`). Suppose `c : ℝᵈ → Fin d` makes every class `Bᵢ = {x ∈ B | c x = i}` of diameter less than
`2`. On the unit sphere `Σ` let `Fᵢ` be the closure of `Bᵢ ∩ Σ`; it is closed and has diameter at
most `diam Bᵢ < 2` (Mathlib `Metric.diam_closure`, `Metric.diam_mono`), so it contains no pair
`x, −x` of `Σ` (their distance is `2`). Define `g : Σ → ℝᵈ⁻¹` by `g(x)ⱼ = infDist x Fⱼ` for the
indices `j < d − 1` with `Fⱼ` nonempty and `g(x)ⱼ = 0` for the others; `g` is continuous
(`Metric.lipschitz_infDist_pt`). By the Borsuk–Ulam theorem (TopologicalCombinatorics 4.1, with
`E = ℝᵈ`, `F = ℝᵈ⁻¹`, whose dimension `d − 1` is less than `d`, and radius `1`) there is `x ∈ Σ`
with `g(−x) = g(x)`. If `g(x)ⱼ = 0` for some `j < d − 1` with `Fⱼ` nonempty, then `x` and `−x` both
lie in the closed set `Fⱼ` (`Metric.mem_closure_iff_infDist_zero`), which is impossible. Otherwise
neither `x` nor `−x` lies in any `Fⱼ` with `j < d − 1` (for empty `Fⱼ` trivially), so
`c x = c (−x) = d − 1`, and `B_{d−1}` contains two points at distance `2`: a contradiction. For
`d = 1` the target `ℝ⁰` is a point and only the second case occurs.

*Needs:* TopologicalCombinatorics 4.1; Mathlib `Metric.diam_closedBall_eq`, `Metric.diam_closure`,
`Metric.mem_closure_iff_infDist_zero`, `Metric.lipschitz_infDist_pt`.

### Examples

- `borsukNumber 1 = 2` (the Checks of 1.2), and for `d ≥ 1` the bounds of 1.3 and 1.5 give
  `d + 1 ≤ borsukNumber d ≤ (d + 1)ᵈ`; for `d = 2` this is `3 ≤ borsukNumber 2 ≤ 9`.
- With 1.4, 1.6 is a second proof of 1.5 with a convex body in place of a finite set.
- For `d = 2` the simplex of 1.5 has vertices `(1, 0)`, `(0, 1)` and `t (1, 1)` with
  `t = (1 − √3)/2`; the squared distance from `(1, 0)` to `t (1, 1)` is `1 − 2t + 2t² = 2`.

### Dependencies

1.1, 1.2: Mathlib. 1.3: 1.1, Mathlib. 1.4: 1.2, 1.3. 1.5: 1.4. 1.6: 1.1, TopologicalCombinatorics
4.1, Mathlib.

## Layer 2: the plane

### 2.1 Borsuk's theorem in the plane

Prove `borsukNumber_two`: `borsukNumber 2 = 3`. Equivalently (1.4, 1.5), every set of positive
diameter in the plane splits into three parts of smaller diameter (Pak, Theorem 3.2, p. 27,
for convex bodies; the route below makes Pak's choice of the subdivision explicit). (Proved here.)

*Route.* The lower bound is 1.5 with `d = 2`; for the upper bound, by 1.4 it suffices to split a
set `S` of positive diameter `D` into three parts. Let `R = D/√3`.
0. *Jung's theorem in the plane* (Pak, Corollary 1.8, pp. 14–15, for finitely many points; the
   extension to infinite sets by Helly's theorem for infinitely many sets is suggested there,
   §3.3, p. 27). There is a point `c` with `S ⊆ closedBall c R`.
   *Three points.* Any three points `z₁, z₂, z₃` (not necessarily distinct) with pairwise
   distances at most `D` lie in a closed disc of radius `R`. If at some vertex, say `z₃`, the
   inner product `⟪z₁ − z₃, z₂ − z₃⟫` is at most `0`, take the midpoint `m` of `z₁ z₂`: the
   identity `|z₃ − m|² = |z₁ − z₂|²/4 + ⟪z₁ − z₃, z₂ − z₃⟫` gives `|z₃ − m| ≤ |z₁ − z₂|/2`, and
   `|zᵢ − m| = |z₁ − z₂|/2` for `i = 1, 2`, so the radius `D/2 ≤ R` suffices. Otherwise all three
   inner products are positive; then the points are distinct and not collinear (two equal points
   give the inner product `0` at one of them, and for three collinear points the inner product at
   the middle one is at most `0`), so they form a triangle whose angles are all acute. Its
   circumcentre `O` is at distance its circumradius `ρ` from the three points (Mathlib
   `Affine.Simplex.dist_circumcenter_eq_circumradius`). The angles add up to `π`
   (`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`), so the largest one, `α`, opposite the
   side of length `a`, has `π/3 ≤ α < π/2`, hence `sin α ≥ √3/2`. The law of sines in the form
   `a / |sin ∡| = 2ρ` (`Affine.Triangle.dist_div_sin_oangle_eq_two_mul_circumradius`, for an
   orientation of the plane, with `EuclideanGeometry.angle_eq_abs_oangle_toReal` relating the
   oriented angle to `α`) gives `ρ = a/(2 sin α) ≤ a/√3 ≤ R`.
   *Helly.* The closed discs `closedBall x R`, `x ∈ S`, are compact and convex, and by the
   three-point case any at most three of them have a common point (a point of `S` may be
   repeated, and the intersection of no disc is the whole plane). Mathlib's
   `Convex.helly_theorem_compact'` in the plane (dimension `2`, so subfamilies of at most `3`
   sets) gives a point `c` common to all of them, and then `S ⊆ closedBall c R`.

Write points as `c + r (cos φ, sin φ)` around this centre `c`. Let `K` be the closure of `S`:
it is compact, `diam K = D` (`Metric.diam_closure`) and `K ⊆ closedBall c R`. Let `U` be the set of
angles `φ` (modulo `2π`) with `c + R (cos φ, sin φ) ∈ K`; it is closed. Two points of `K` on the
circle at angular distance `δ ∈ [0, π]` are at distance `2R sin(δ/2)`, which is at most
`D = 2R sin(π/3)` only if `δ ≤ 2π/3`. So any two angles of `U` are at angular distance at most
`2π/3`.
1. *Choice of the direction.* There is an angle `θ` such that at most one of `θ`, `θ + 2π/3`,
   `θ + 4π/3` lies in `U`. If `U` is empty take `θ = 0`. If `U` contains two angles `ψ` and
   `ψ + 2π/3`, every angle of `U` is within `2π/3` of both, so `U` lies in the arc
   `[ψ, ψ + 2π/3]` together with the point `ψ + 4π/3`; and if `ψ + 4π/3 ∈ U`, no angle of `U` lies
   strictly inside that arc (it would be farther than `2π/3` from `ψ + 4π/3`), so
   `U ⊆ {ψ, ψ + 2π/3, ψ + 4π/3}` and `θ = ψ + π/3` works. If no two angles of `U` are at angular
   distance exactly `2π/3`, then by compactness the largest angular distance `δ*` in `U` is less
   than `2π/3`; fixing `ψ ∈ U` and writing the angles of `U` as `ψ + φ` with `|φ| ≤ δ*`, the least
   and the greatest `φ` differ by less than `4π/3`, hence by their angular distance, at most
   `δ*`. In both remaining cases `U` lies in an arc `[α, α + 2π/3]`, and `θ = α + π` works: of
   `α + π`, `α + 5π/3`, `α + π/3` only the last lies in that arc.
2. *Sectors.* For `j = 0, 1, 2` let `Σⱼ` be the closed sector of points `c + r (cos φ, sin φ)` with
   `0 ≤ r ≤ R` and `φ ∈ [θ + 2πj/3, θ + 2π(j + 1)/3]`. The three sectors cover the closed disc;
   colour a point by the least `j` with the point in `Σⱼ` (and by `0` outside the disc). For two
   points `c + s (cos α, sin α)` and `c + t (cos β, sin β)` of one sector, `cos(α − β) ≥ −1/2`, so
   the squared distance `s² + t² − 2 s t cos(α − β)` is at most `s² + t² + s t ≤ 3R² = D²`, with
   equality only for `s = t = R` and `|α − β| = 2π/3`, that is, for the two corners of the sector
   on the circle. By step 1 these two corners do not both lie in `K`, so every distance in the
   compact set `K ∩ Σⱼ` is less than `D`, and its largest distance is attained
   (`IsCompact.exists_isMaxOn`): `diam (K ∩ Σⱼ) < D`. Each class of `S` lies in some `K ∩ Σⱼ`.

*Needs:* 1.4, 1.5; Mathlib `Convex.helly_theorem_compact'`, `Metric.dist_le_diam_of_mem`,
`Affine.Simplex.dist_circumcenter_eq_circumradius`,
`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`,
`Affine.Triangle.dist_div_sin_oangle_eq_two_mul_circumradius`,
`EuclideanGeometry.angle_eq_abs_oangle_toReal`, `Metric.diam_closure`, `Metric.diam_mono`,
`IsCompact.exists_isMaxOn`.

**Checks.**
- The radius `R = D/√3` of step 0 cannot be smaller: the three vertices of an equilateral
  triangle of side `1` have diameter `1` and lie in no closed disc of radius less than `1/√3`, the
  radius of their circumcircle (the triangle is acute).
- The choice of `θ` matters. For `D = 1`, `R = 1/√3`, a point `c` and `S` the two points
  `c + R (1, 0)` and `c + R (cos 2π/3, sin 2π/3)`, at distance `1`, if step 0 returns this `c`
  then the direction `θ = 0` puts both points in the
  sector `Σ₀`, whose class then has diameter `1 = diam S`; step 1 gives instead `θ = π`, and each
  point is alone in its class.
- For the three vertices of an equilateral triangle of side `1`, step 0 can only return their
  centre `c`, and step 1 gives a `θ`
  for which the three vertices lie in three different sectors, in the interiors of their arcs.

### Examples

- A disc of diameter `1` splits into the three classes of the sectors of step 2 around its centre
  `c`, when step 0 returns that centre: its radius `1/2` is less than `1/√3`, `U` is empty, and
  every class has diameter at most
  `√3/2` (the chord of an arc of angle `2π/3` of a circle of radius `1/2`).

### Dependencies

2.1: 1.4, 1.5, Mathlib.

## Layer 3: the construction of Kahn and Kalai

### 3.1 Cut vectors

Define `cutVector A` for `A : Finset (Fin m)`: the point of `EuclideanSpace ℝ` indexed by the
pairs `u < v` of `{0, …, m − 1}` whose coordinate at `(u, v)` is `1` if exactly one of `u`, `v`
lies in `A`, and `0` otherwise. It is the indicator vector of the edge set of the complete
bipartite graph between `A` and its complement, the set `S(A, B)` of Kahn–Kalai, §2, p. 61.

- *Distance formula.* For `A, B ⊆ {0, …, m − 1}` with `s = |A Δ B|`,
  `dist(cutVector A, cutVector B)² = s (m − s)`. Indeed, "exactly one of `u`, `v` in `A`" is
  `[u ∈ A] + [v ∈ A]` modulo `2`, so the two cut vectors differ at `(u, v)` exactly when
  `[u ∈ A Δ B] + [v ∈ A Δ B]` is odd, that is, for the `s (m − s)` pairs with exactly one end in
  `A Δ B`, and they differ there by `1`. (Proved here.)
- *Coordinate sum.* The coordinates of `cutVector A` add up to `|A| (m − |A|)`.

**Checks.**
- The cut vectors of `A` and of its complement coincide (`s = m` gives distance `0`).
- For `m = 3`, `A = {0}` and `B = {1}`: the coordinates at `(0, 1), (0, 2), (1, 2)` are
  `(1, 1, 0)` and `(1, 0, 1)`, which differ in two places, and `s = 2`, `s (m − s) = 2`.

### 3.2 The Kahn–Kalai set

Define `kahnKalaiSet p` as the set of the cut vectors of the `(2p − 1)`-element subsets of
`{0, …, 4p − 1}`, in the Euclidean space of dimension `C(4p, 2)`. Kahn and Kalai use the
`2p`-element subsets (§2); the subsets of size `2p − 1` are those to which the forbidden
intersection theorem LinearAlgebraMethodInCombinatorics 2.4 applies.

**Checks.**
- The map `A ↦ cutVector A` is injective on `(2p − 1)`-element subsets: two subsets have the same
  cut vector only if they are equal or complementary, and the complement has `2p + 1` elements.
  So `kahnKalaiSet p` has `C(4p, 2p − 1)` points: `4` for `p = 1`, `56` for `p = 2`, `792` for
  `p = 3`.

### 3.3 The diameter

Prove `diam_kahnKalaiSet`: `diam (kahnKalaiSet p) = 2p` for every `p`. Two of its points are at
distance `2p`, for `p ≥ 1`, exactly when their subsets meet in `p − 1` elements. (Proved here.)

*Route.* For `p = 0` the set is the single point `cutVector ∅` of a space of dimension `0`. Let
`p ≥ 1`, `|A| = |B| = 2p − 1` and `t = |A ∩ B|`. Then `s = |A Δ B| = 2(2p − 1 − t)` is even, and
by the distance formula of 3.1 the squared distance is `s (4p − s) = 4p² − (s − 2p)²`. It equals
`4p²` when `s = 2p`, that is `t = p − 1`, and otherwise, `s` being even, it is at most
`4p² − 4`. The subsets `A = {0, …, 2p − 2}` and `B = {0, …, p − 2} ∪ {2p − 1, …, 3p − 2}` meet in
`p − 1` elements, so the largest distance `2p` is attained.

*Needs:* 3.2.

**Checks.**
- For `p = 1, 2, 3` the largest squared distance over all pairs is `4, 16, 36`, attained exactly by
  the pairs meeting in `p − 1` elements.

### 3.4 Each part is small

Prove `choose_le_mul_sum_choose`: for a prime `p`, if `kahnKalaiSet p` splits into `m` parts of
smaller diameter, then `C(4p, 2p − 1) ≤ m (C(4p, 0) + C(4p, 1) + ⋯ + C(4p, p − 1))` (Kahn–Kalai,
§2, p. 61, there with `2p`-element subsets and the forbidden intersection theorem in the form
of their Theorem 2). (Proved here.)

*Route.* Let `c` split the set. For each colour `i` let `𝒜ᵢ` be the family of `(2p − 1)`-element
subsets `A` with `c (cutVector A) = i`. Its cut vectors lie in a class of diameter less than `2p`
(3.3), so by 3.3 no two distinct members of `𝒜ᵢ` meet in `p − 1` elements, and
LinearAlgebraMethodInCombinatorics 2.4 (with ground set `Fin (4p)`) gives
`|𝒜ᵢ| ≤ C(4p, 0) + ⋯ + C(4p, p − 1)`. The `m` families together contain all `C(4p, 2p − 1)`
subsets of size `2p − 1`.

*Needs:* 3.2, 3.3; LinearAlgebraMethodInCombinatorics 2.4.

**Checks.**
- For `p = 2`: `C(8, 3) = 56` and `C(8, 0) + C(8, 1) = 9`, so the set needs at least
  `⌈56/9⌉ = 7` parts.

### 3.5 The bound in dimension `C(4p, 2) − 1`

Prove `choose_le_borsukNumber_mul`: for a prime `p` and `d = C(4p, 2) − 1`,
`C(4p, 2p − 1) ≤ f(d) (C(4p, 0) + ⋯ + C(4p, p − 1))` (Kahn–Kalai, §2, p. 61, where the dimension
is `C(m, 2) − 1` for `m = 4p`). (Proved here.)

*Route.* Write `n = C(4p, 2)` and `W` for the space of dimension `n` of 3.1. By 3.1 every point of
`kahnKalaiSet p` has coordinate sum `(2p − 1)(2p + 1)`, so the set lies in the affine hyperplane
`H = v₀ + H₀`, where `v₀` is any point of the set and `H₀` is the kernel of the coordinate sum, a
subspace of dimension `n − 1` (rank–nullity, `LinearMap.finrank_range_add_finrank_ker`, as the
coordinate sum is onto `ℝ`). An orthonormal basis of `H₀` gives a linear isometry
`e : H₀ → ℝⁿ⁻¹` (Mathlib `stdOrthonormalBasis`, `OrthonormalBasis.repr`,
`finrank_euclideanSpace`), and `φ (x) = e (x − v₀)` maps the set isometrically onto a set `K'` of
`ℝⁿ⁻¹` of diameter `2p > 0` (3.3). By 1.4, `K'` splits into `f(n − 1)` parts with a colouring
`c'`. The colouring `x ↦ c' (e (P (x − v₀)))` of `W`, with `P` the orthogonal projection onto `H₀`
(Mathlib `Submodule.orthogonalProjectionOnto`),
agrees with `c' ∘ φ` on the set, and its classes are carried by `φ` isometrically onto the
classes of `K'`, so it splits `kahnKalaiSet p` into `f(n − 1)` parts. Then 3.4 applies.

*Needs:* 1.4, 3.1, 3.3, 3.4; Mathlib `stdOrthonormalBasis`, `OrthonormalBasis.repr`,
`finrank_euclideanSpace`, `LinearMap.finrank_range_add_finrank_ker`,
`Submodule.orthogonalProjectionOnto`.

### 3.6 Dimension `1325`

Prove `le_borsukNumber_1325`: `1663 ≤ f(1325)`. In particular Borsuk's conjecture fails in
dimension `1325` (Kahn–Kalai, §3, Remark 1, p. 62). (Proved here.)

*Route.* Take `p = 13` in 3.5: `C(52, 2) − 1 = 1325`, `N = C(52, 25) = 477551179875952` and
`B = C(52, 0) + ⋯ + C(52, 12) = 287191809724`. Since `1662 B = 477312787761288 < N`, the bound
`N ≤ f(1325) B` forces `f(1325) ≥ 1663`.

*Needs:* 3.5.

**Checks.**
- `1663 B = 477599979571012 ≥ N`, so `1663` is the best bound 3.5 gives for `p = 13`.
- For the primes `p = 2, 3, 5, 7, 11` (dimensions `27, 65, 189, 377, 945`) the bound of 3.5 is
  `7, 11, 28, 76, 590`, below `d + 2`: `p = 13` is the least prime for which 3.5 contradicts the
  conjecture.

### 3.7 The asymptotic bound

Prove `exists_rpow_sqrt_le_borsukNumber`: there are `c > 1` and `d₀` with `c ^ √d ≤ f(d)` for all
`d ≥ d₀` (Kahn–Kalai, Theorem 1, p. 61, there with `c = 1.2`, through the prime number theorem
and prime powers; Bertrand's postulate gives a smaller constant). (Proved here.)

*Route.* Write `N_p = C(4p, 2p − 1)`, `B_p = C(4p, 0) + ⋯ + C(4p, p − 1)` and `k = ⌊p/2⌋ + 1`.
1. *Binomial estimate.* For `p ≥ 1`, `3 N_p > 2 (5/3)ᵏ B_p`. For `i ≤ p − 2`,
   `C(4p, i)/C(4p, i + 1) = (i + 1)/(4p − i) ≤ 1/3`, so `B_p < (3/2) C(4p, p − 1)`. And
   `N_p / C(4p, p − 1)` is the product of the `p` factors `(4p − i)/(i + 1)`,
   `p − 1 ≤ i ≤ 2p − 2`; each is at least `1`, and the `k` factors with `i ≤ p − 1 + ⌊p/2⌋` are at
   least `5/3`, because `8i ≤ 12p − 8`. So `N_p ≥ (5/3)ᵏ C(4p, p − 1)`.
2. *Monotonicity.* `f(d) ≤ f(d')` for `d ≤ d'`: the map `ℝᵈ → ℝᵈ'` that extends a vector by zeros is
   an isometry, so a set of positive diameter in `ℝᵈ` has an image of the same diameter, which
   splits into `f(d')` parts (1.4); pulling the colouring back splits the set, and 1.4 gives the
   claim.
3. *Choice of `p`.* Let `d ≥ 64` and `n = ⌊√d/6⌋ ≥ 1`. Bertrand's postulate
   (`Nat.exists_prime_lt_and_le_two_mul`) gives a prime `p` with `n < p ≤ 2n`, so
   `C(4p, 2) − 1 < 8p² ≤ 32 n² < d` and `p ≥ n + 1 > √d/6`. By steps 2, 3.5 and 1,
   `f(d) ≥ N_p/B_p > (2/3)(5/3)ᵏ ≥ (2/3)(5/3)^((p + 1)/2) > (2/3)(5/3)^(1/2) (5/3)^(√d/12)`.
   With `c = (5/3)^(1/24)` the last term is `(2/3)(5/3)^(1/2) c^√d · c^√d`, and for `√d ≥ 8` the
   factor `(2/3)(5/3)^(1/2) c^√d` is at least `0.86 · c⁸ > 1`. So `c = (5/3)^(1/24)` and `d₀ = 64`
   work.

*Needs:* 1.4, 3.5; Mathlib `Nat.exists_prime_lt_and_le_two_mul`.

**Checks.**
- The estimate of step 1 holds with exact integers, `3 · 3ᵏ N_p > 2 · 5ᵏ B_p`, for
  `1 ≤ p ≤ 400`; for `p = 1`, `N_1 = 4`, `B_1 = 1`, `k = 1`: `36 > 10`.
- For every `d` from `64` to `200000`, the least prime `p > ⌊√d/6⌋` satisfies `p ≤ 2⌊√d/6⌋` and
  `8p² ≤ d`, and `(2/3)(5/3)ᵏ > ((5/3)^(1/24))^√d`.

### Examples

- `kahnKalaiSet 1` is the set of the four cut vectors of the singletons of `{0, 1, 2, 3}`, in
  dimension `6`; any two of them are at distance `2` (`s = 2`, `s (4 − s) = 4`), so no part of
  smaller diameter contains two of them and this set of diameter `2` needs `4` parts. Here `1` is
  not prime and 3.4 does not apply, but its bound has the same value,
  `C(4, 1)/C(4, 0) = 4`.

### Dependencies

3.1, 3.2: Mathlib. 3.3: 3.1, 3.2. 3.4: 3.3, LinearAlgebraMethodInCombinatorics 2.4. 3.5: 1.4,
3.4, Mathlib. 3.6: 3.5. 3.7: 1.4, 3.5, Mathlib.

## Scope and ownership

This roadmap owns the splitting predicate, the Borsuk number of `ℝᵈ`, and the statements above.
It uses, without restating them, the forbidden-intersection theorem
LinearAlgebraMethodInCombinatorics 2.4 (for a prime `p`, a family of `(2p − 1)`-element subsets of
an `n`-element set no two distinct members of which meet in `p − 1` elements has at most
`C(n, 0) + ⋯ + C(n, p − 1)` members), whose Scope names the Kahn–Kalai counterexample as an
application it leaves out, and the Borsuk–Ulam theorem TopologicalCombinatorics 4.1, whose Scope
leaves out the Lusternik–Schnirelmann–Borsuk covering theorem; the route of 1.6 is the case of
that covering theorem it needs. Jung's theorem for finite sets in every dimension is part of the
route of the Vietoris–Rips lemma of TopologicalDataAnalysis (§6.1); the plane case for bounded
sets, which atlas-lean proves (below), is step 0 of the route of 2.1 and is not a target here. Helly's theorem and Bertrand's postulate are Mathlib's. The
pinned Tau Ceti has no partition of sets into parts of smaller diameter.

Not treated: Hadwiger's theorem that smooth convex bodies split into `d + 1` parts (Pak,
Theorem 3.3), which needs smooth convex bodies and their Gauss map; Borsuk's conjecture in
dimension `3` (Eggleston); Lassak's bound `2ᵈ⁻¹ + 1` and Schramm's `((3/2)^(1/2) + ε)ᵈ`; the
constant `1.2` and the other dimensions in which Kahn and Kalai's remarks assert failure, which rest on the
forbidden intersection theorem for prime powers; and the later counterexamples in dimensions
below `1325`.

**Prior formalization.** Several public Lean developments contain Borsuk material; none treats the
Kahn–Kalai construction or the asymptotic bound.

- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Google DeepMind,
  Apache-2.0; read at commit 32b7067). `FormalConjectures/Wikipedia/BorsukConjecture.lean`
  defines a cover by `k` sets of smaller extended diameter (`Borsuk.HasBorsukCover`) and
  `Borsuk.BorsukConjecture n`, and states with `sorry` the cases `n ≤ 3`, the failure of the
  conjecture in general and in dimensions `9`, `63`, `64`, `65`, and Lassak's bound in
  dimension `4`.
- Moritz Firsching's fork [mo271/formal-conjectures](https://github.com/mo271/formal-conjectures)
  (Apache-2.0; read at commit 07a6d25f) proves several of these in
  `FormalConjectures/Wikipedia/Borsuk/`: Jung's inequality for compact sets in dimension at most
  `2` (`Plane/Jung.lean`, `exists_jung_center`), Borsuk's conjecture in the plane by a sector
  argument (`Plane/BorsukTwo.lean`, `Borsuk.borsukConjecture_two`), which is the upper bound of 2.1,
  in dimension `3` (`Space/BorsukThree.lean`), in dimensions `0` and `1` (`LowDimensions.lean`),
  and its failure in dimensions `63`, `64`, `65` from the `G₂(4)` graph (`Counterexamples.lean`).
  It has no Borsuk number, no simplex or ball bound in general dimension, and no Kahn–Kalai set.
- [openai/math](https://github.com/openai/math) (Apache-2.0; read at commit adc7f124):
  `lean/OAI/Geometry/Borsuk/Main.lean`, `euclidean_nine_counterexample`, a compact set of
  diameter `√2` in `ℝ⁹` not covered by `10` sets of smaller diameter.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; Apache-2.0 with a
  notice restricting use for model training; read at commit f99a5a5dc).
  `MathlibExt/Geometry/Euclidean/BorsukNumber.lean` defines Borsuk covers and Borsuk numbers with
  values in `ℕ∞` (`setBorsukNumber`, `dimensionBorsukNumber`) with elementary properties;
  `MathlibExt/Geometry/Euclidean/Jung.lean` proves Jung's theorem for bounded sets of `ℝⁿ`,
  `n ≥ 1` (`jung`), which contains step 0 of the route of 2.1; `WantedExt/Geometry/BorsukAsymptoticBoundsWanted.lean`
  and `BorsukCatalogueBoundsWanted.lean` state the Kahn–Kalai bounds as wanted, unproved entries.

The definitions here are a colouring of the whole space with `Metric.diam`, and a Borsuk number
in `ℕ`; they are not those of these developments.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/MetricSpace/Bounded.lean`: `Metric.diam`, `Metric.dist_le_diam_of_mem`
  (bounded set), `Metric.diam_mono` (subset of a bounded set).
- `Mathlib/Topology/Instances/ENNReal/Lemmas.lean`: `Metric.diam_closure`.
- `Mathlib/Analysis/Normed/Module/Basic.lean`: `Metric.diam_closedBall_eq` (nontrivial real normed
  space, radius `r ≥ 0`: diameter `2r`).
- `Mathlib/Topology/MetricSpace/HausdorffDistance.lean`: `Metric.mem_closure_iff_infDist_zero`
  (nonempty set), `Metric.lipschitz_infDist_pt`.
- `Mathlib/Analysis/Convex/Radon.lean`: `Convex.helly_theorem_compact'` (a family of compact convex
  sets in a space of finite dimension `n` any at most `n + 1` of which meet has a common point).
- `Mathlib/NumberTheory/Bertrand.lean`: `Nat.exists_prime_lt_and_le_two_mul` (for `n ≠ 0` a prime
  `p` with `n < p ≤ 2n`).
- `Mathlib/Order/Lattice/Nat.lean`: `Nat.sInf_le`, `Nat.sInf_mem` (nonempty set).
- `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `stdOrthonormalBasis`, `OrthonormalBasis.repr`,
  `finrank_euclideanSpace`. `Mathlib/Analysis/Normed/Lp/WithLp.lean`: `WithLp.toLp`.
- `Mathlib/Geometry/Euclidean/Circumcenter.lean`: `Affine.Simplex.dist_circumcenter_eq_circumradius`.
  `Mathlib/Geometry/Euclidean/Triangle.lean`: `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`.
  `Mathlib/Geometry/Euclidean/Angle/Sphere.lean`:
  `Affine.Triangle.dist_div_sin_oangle_eq_two_mul_circumradius` (oriented plane).
  `Mathlib/Geometry/Euclidean/Angle/Oriented/Affine.lean`: `EuclideanGeometry.angle_eq_abs_oangle_toReal`.
- `Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`: `Submodule.orthogonalProjectionOnto`.
  `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`: `LinearMap.finrank_range_add_finrank_ker`
  (rank–nullity).
- `Mathlib/Algebra/BigOperators/Fin.lean`: `finFunctionFinEquiv`.
  `Mathlib/Topology/Order/Compact.lean`: `IsCompact.exists_isMaxOn`.

### From TauCetiRoadmap.LinearAlgebraMethodInCombinatorics

- 2.4, `card_le_sum_choose_of_inter_ne`: for a prime `p` and a family `F` of `(2p − 1)`-element
  subsets of a finite type `α` with no two distinct members meeting in exactly `p − 1` elements,
  `#F ≤ ∑ i ∈ range p, (Fintype.card α).choose i`. Used in 3.4 with `α = Fin (4p)`.

### From TauCetiRoadmap.TopologicalCombinatorics

- 4.1, `borsuk_ulam`: for real normed spaces `E` and `F` with `F` finite-dimensional and
  `finrank F < finrank E` when `E` is finite-dimensional, `r ≥ 0`, and a continuous map `f` from
  the sphere of radius `r` about `0` in `E` to `F`, some `x` has `f (−x) = f x`. Used in 1.6 with
  `E = ℝᵈ`, `F = ℝᵈ⁻¹`, `r = 1`.

## References

- J. Kahn and G. Kalai, *A counterexample to Borsuk's conjecture*, Bull. Amer. Math. Soc. 29
  (1993), 60–62; arXiv:math/9307229v1. §1 (the simplex and the ball), §2 (the construction,
  Theorem 1), §3 Remark 1 (dimension `1325`).
- I. Pak, *Lectures on Discrete and Polyhedral Geometry*, author's version of April 20, 2010.
  §1.2, Corollary 1.8, pp. 14–15 (three points of diameter `1` in a disc of radius `1/√3`);
  §3.3, Theorem 3.2, p. 27 (Borsuk's theorem in the plane); §3.5, p. 29 (the simplex).
