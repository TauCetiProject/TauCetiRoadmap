# Roadmap: incidence geometry and the crossing lemma

**Summary.** This roadmap builds the crossing lemma for straight-line drawings of graphs in the
plane and derives from it the classical incidence theorems for points and lines in the real plane,
all with explicit constants. A straight-line drawing of a finite simple graph places the vertices
at distinct points so that no vertex lies on the segment of an edge it is not an end of; its
crossings are the unordered pairs of edges with no common end whose segments meet. Everything is
elementary: the topological input (Euler's formula, the Jordan curve theorem) is replaced by a
sweep of a vertical line across the drawing.

The headline theorems:

- *Edge bound.* A straight-line drawing with no crossing of a simple graph on `n ≥ 3` vertices
  has at most `3n − 6` edges.
- *Crossing lemma.* Every straight-line drawing of a simple graph with `n` vertices and `e ≥ 4n`
  edges has at least `e³/(64n²)` crossings. The complete graph drawn on points of a parabola has
  exactly `C(n, 4)` crossings, so the order `e³/n²` is attained for dense graphs.
- *Szemerédi–Trotter theorem.* `m` points and `n` lines of the plane have at most
  `4(mn)^{2/3} + 4m + n` incidences, and a grid with `2k³` points and `k³` lines has exactly `k⁴`.
- *Beck's theorem and Elekes's sum–product estimate.* For some absolute `β, c > 0`, every set of
  `n` points has a line containing at least `βn` of them, or spans at least `cn²` lines. Every
  finite set `A` of reals has `|A|⁵ ≤ 8192 max(|A + A|, |A·A|)⁴`.

The roadmap rests on Mathlib alone: simple graphs and their edge sets, segments in real vector
spaces, cardinalities of finite sets, real powers and pointwise operations on finite sets.

Layer 1 defines straight-line drawings and their crossing count and proves the edge bound, the
linear crossing bound, the crossing lemma and the parabola count. Layer 2 defines lines and
incidences and derives the Szemerédi–Trotter theorem (by Székely's graph), its sharpness, Beck's
theorem and Elekes's estimate.

## Conventions

- Points are elements of `ℝ × ℝ`, with first coordinate `x` and second `y`. Segments are Mathlib's
  closed segments `segment ℝ a b`.
- Graphs are `SimpleGraph V`. In theorems `V` is a `Fintype`, `n = Fintype.card V` and
  `e = G.edgeFinset.card`.
- A *straight-line drawing* `D : StraightLineDrawing G` is an injective map `D.pos : V → ℝ × ℝ`
  such that for every edge `uv` and every vertex `w ∉ {u, v}`, `D.pos w` is not on the segment
  from `D.pos u` to `D.pos v`.
- The *crossing count* `D.crossingCount` is the number of unordered pairs `{uv, wz}` of edges with
  `{u, v} ∩ {w, z} = ∅` whose segments have a common point.
- A *line* is a set `{p | a·p.1 + b·p.2 = c}` with `a ≠ 0` or `b ≠ 0` (`IsLine`). Sets of lines are
  `Finset (Set (ℝ × ℝ))`, so equal lines are never counted twice. For a finite set `P` of points
  and a finite set `L` of lines, `incidences P L` is the number of pairs `(p, ℓ) ∈ P × L` with
  `p ∈ ℓ`.
- `|X|` is the cardinality of a finite set. `A + A` and `A·A` are the pointwise sum and product
  sets of a `Finset ℝ`.

## Layer 1: straight-line drawings and the crossing lemma

### 1.0 Definitions

`StraightLineDrawing G` (a structure with the fields `pos`, `injective`, `not_mem_segment`) and
`StraightLineDrawing.crossingCount`, as in the Conventions. The crossing count is half the
cardinality of the set of ordered pairs `(s(a, b), s(c, d))` with `ab` and `cd` edges,
`{a, b} ∩ {c, d} = ∅` and meeting segments. The set is symmetric and contains no pair `(f, f)`,
since an edge shares its ends with itself.

Two facts about drawings are used throughout.

- *(D1)* Two edges with a common end `u` have segments meeting only at `D.pos u`. If they met at
  another point, the two segments would lie on one ray from `D.pos u`, and the end of the
  shorter would lie on the longer segment, which a drawing excludes (segments of equal length
  would put two vertices at one point).
- *(D2)* Hence `D.crossingCount = 0` exactly when the segments of any two distinct edges meet
  only at the image of a common end.

**Checks.**

- The complete graph on four vertices drawn at `(0, 0)`, `(1, 0)`, `(1, 1)`, `(0, 1)` has one
  crossing: the two diagonals meet at `(1/2, 1/2)`, and the three pairs of vertex-disjoint edges
  are the two pairs of opposite sides, which are disjoint, and the diagonals. A count that also
  took pairs of edges with a common end would give `13`.
- Placing the path `0 − 1 − 2` at `(0, 0)`, `(1, 0)`, `(2, 0)` with the extra edge `02` is not a
  drawing, since `(1, 0)` lies on the segment of `02`.

### 1.1 Edge bound for crossing-free drawings

**Statement.** If `V` has at least three elements and `D` is a straight-line drawing of `G` with
`D.crossingCount = 0`, then `e + 6 ≤ 3n`.

```lean
theorem card_edgeFinset_add_six_le_of_crossingCount_eq_zero (hV : 3 ≤ Fintype.card V)
    (D : StraightLineDrawing G) (hD : D.crossingCount = 0) :
    G.edgeFinset.card + 6 ≤ 3 * Fintype.card V
```

**Checks.**

- For `n = 2` the graph with one edge, drawn at two points, has no crossing and `e + 6 = 7 > 6`,
  so the hypothesis `3 ≤ n` is needed.
- The complete graph on four vertices drawn at `(0, 0)`, `(4, 0)`, `(0, 4)`, `(1, 1)` has no
  crossing and `e = 6 = 3 · 4 − 6`: the bound is attained.
- Vertices drawn on one line carry at most `n − 1` edges, the pairs of consecutive points.

*Needs:* Mathlib `segment`, `Finset.card_le_card_of_injOn`. (Proved here.)

*Route.* (A sweep of a vertical line; no Jordan curve theorem.)

1. *Shear.* For `t ∈ ℝ`, the linear bijection `σ_t (x, y) = (x + t y, y)` maps segments onto
   segments, so `σ_t ∘ D.pos` is again a straight-line drawing of `G` with no crossing. Two
   vertices `u ≠ v` have equal sheared first coordinates only if `y_u ≠ y_v` and
   `t = (x_v − x_u)/(y_u − y_v)`, or `y_u = y_v` and `x_u = x_v`, which injectivity excludes. Avoid
   the finitely many such `t`; from now on all vertices have distinct first coordinates, so no
   edge is vertical.
2. *Right and left edges.* For a vertex `v`, its right edges go to neighbours with larger `x`,
   its left edges to neighbours with smaller `x`; write `k_v` and `l_v` for their numbers, so
   `Σ k_v = Σ l_v = e`. Two right edges `vu`, `vw` of `v` have different slopes: equal slopes
   put both segments on one ray from `D.pos v`, which (D1) excludes. A *gap* of `v` is a pair of
   right edges `va`, `vb` with consecutive slopes; `v` has `max(k_v − 1, 0)` gaps, so there are
   `e − n + z` gaps in all, where `z` is the number of vertices with `k_v = 0`.
3. *The vertex charged by a gap.* For a gap `(v; a, b)` let `T` be the closed triangle with
   corners `D.pos v`, `D.pos a`, `D.pos b`, and `w` the vertex of least `x` among the vertices
   drawn in `T` other than `v`; it exists because `a` and `b` are drawn in `T`. Let `R` be the
   part of `T` with `x_v < x < x_w`, without the two segments `va` and `vb`. No vertex lies in
   `R` (minimality of `w`), and no edge meets `R`: follow an edge from a point of `R` to the left.
   It stays in `R` until its left end, unless it leaves through `va` or `vb`, which it can do
   only at a common end (D2), that is at `v`; a segment through `D.pos v` ends there, so it would
   be a right edge of `v` with slope strictly between those of `va` and `vb`, which is
   impossible. Its left end cannot lie in `R` either. Hence on every vertical line with abscissa
   in `(x', x_w)`, where `x'` is the largest vertex abscissa below `x_w`, the segments of `va`
   and `vb` are consecutive among the edge segments crossing that line, and `D.pos w` lies
   between their heights at `x_w` or is an end of one of them.
4. *Each vertex is charged at most twice, once if it has no left edge.* On a vertical line with
   abscissa in `(x', x_w)` the edge segments crossing it are disjoint and ordered by height, in
   the same order across the interval since no two of them meet there, and their heights at
   `x_w` are in the same weak order. If `l_w = 0`, every such segment passes `x_w` at a height
   different from `y_w`, so at most one consecutive pair encloses `D.pos w`. If `l_w ≥ 1`, the
   left edges of `w` are consecutive in the order (a segment between two of them would pass
   through `D.pos w`), and a consecutive pair enclosing `D.pos w` or ending at it is the pair
   just below the lowest of them, the pair just above the highest, or a pair of two left edges
   of `w`; the last kind is never a gap, since its two edges would join the same two vertices.
   Different gaps have different pairs of edges, so the map from gaps to charged vertices takes
   each `w` at most twice, at most once if `l_w = 0`.
5. *Three vertices are charged less.* The leftmost vertex is never charged, since `x_w > x_v`
   for a charged `w`. The rightmost vertex `r` is never charged: the segments crossing a
   vertical line with abscissa in `(x', x_r)` have their right ends at `r`, so all of them are
   left edges of `r`: no segment lies below or above the block of left edges, and a pair of two
   left edges is never a gap. If the drawn points are not
   collinear, let `h(x, y) = (x_r − x_s)(y − y_s) − (y_r − y_s)(x − x_s)`, where `s` is the
   leftmost vertex; `h` is affine, increasing in `y` and zero at `D.pos s` and `D.pos r`.
   Reflecting in the first axis if needed, some vertex has `h < 0`; let `u` be a vertex at which
   `h` is least. Then `u` is neither `s` nor `r`, and every point of every edge segment has
   `h ≥ h(D.pos u)`, so no segment passes `x_u` strictly below `D.pos u`. Hence no pair of
   step 4 lies below `D.pos u`: `u` is charged at most once if `l_u ≥ 1` and never if `l_u = 0`.
6. *Counting.* If the drawn points are collinear, every vertex has at most one right edge, so
   there is no gap and `e = n − z ≤ n − 1 ≤ 3n − 6`. Otherwise steps 4 and 5 give
   `e − n + z ≤ 2(n − 3) + 1`, so `e ≤ 3n − 5 − z`, and `z ≥ 1` since the rightmost vertex has
   no right edge.

### 1.2 The linear crossing bound

**Statement.** Every straight-line drawing satisfies `e ≤ D.crossingCount + 3n`.

```lean
theorem card_edgeFinset_le_crossingCount_add (D : StraightLineDrawing G) :
    G.edgeFinset.card ≤ D.crossingCount + 3 * Fintype.card V
```

**Checks.** The four-vertex complete graph on the square has `e = 6`, one crossing and `n = 4`:
`6 ≤ 13`.

*Needs:* 1.1; Mathlib `SimpleGraph.deleteEdges`, `SimpleGraph.card_edgeFinset_le_card_choose_two`.
Source: Dvir, Claim 2.1.4, which states
`cr(G) > |E| − 3|V|` for the crossing number of a graph, from Euler's formula. (Route proved here.)

*Route.* Induction on `D.crossingCount`. If the count is `0`, 1.1 gives `e ≤ 3n − 6` when `n ≥ 3`,
and `e ≤ n(n − 1)/2 ≤ 3n` when `n ≤ 2`. Otherwise take a crossing pair and delete one of its edges,
`f`. The same placement is a straight-line drawing of `G.deleteEdges {f}` (fewer edges, same
condition on the rest), its crossing pairs are those of `D` not involving `f`, so its count is at
most `D.crossingCount − 1`; it has `e − 1` edges. The induction hypothesis gives
`e − 1 ≤ D.crossingCount − 1 + 3n`.

### 1.3 The crossing lemma

**Statement.** If `4n ≤ e`, every straight-line drawing satisfies
`e³/(64n²) ≤ D.crossingCount`.

```lean
theorem crossing_lemma (D : StraightLineDrawing G)
    (he : 4 * Fintype.card V ≤ G.edgeFinset.card) :
    (G.edgeFinset.card : ℝ) ^ 3 / (64 * (Fintype.card V : ℝ) ^ 2) ≤ D.crossingCount
```

**Checks.**

- Without `4n ≤ e` the inequality fails: a triangle has no crossing, while `e³/(64n²) = 27/576`.
- When `n = 0` there is no edge, and the left side is `0/0`, which is `0` in Lean's division.
- The complete graph on nine vertices of the parabola (1.4) has `e = 36 = 4n` and
  `126 ≥ 36³/(64 · 81) = 9` crossings.

*Needs:* 1.2; Mathlib `SimpleGraph.induce`, `Finset.sum_pow_mul_eq_add_pow`. Source: Dvir,
Theorem 2.1.5 (Leighton; Ajtai, Chvátal, Newborn and Szemerédi), with the random-subgraph proof
given there. (Route written out here.)

*Route.* If `n = 0` then `e = 0`. Otherwise put `p = 4n/e ∈ (0, 1]`. For `S ⊆ V` let
`w(S) = p^{|S|}(1 − p)^{n − |S|}`. For a fixed set `T` of `t` vertices,
`Σ_{S ⊇ T} w(S) = p^t`: write `S = T ∪ S'` with `S' ⊆ V \ T` and apply
`Finset.sum_pow_mul_eq_add_pow` with `a = p`, `b = 1 − p`. Restrict `D` to the induced subgraph
`G.induce S` (the placement composed with the inclusion; a drawing). Its edges are the edges of
`G` with both ends in `S`, and its crossing pairs are the crossing pairs of `D` with all four
(distinct) ends in `S`. Apply 1.2 to each restriction, multiply by `w(S)` and sum over `S`:
`p²e ≤ p⁴ D.crossingCount + 3pn`. Divide by `p⁴` and substitute `p = 4n/e`:
`D.crossingCount ≥ e³/(16n²) − 3e³/(64n²) = e³/(64n²)`.

### 1.4 The complete graph on a parabola

**Statement.** For every `n`, placing vertex `i` of the complete graph on `Fin n` at `(i, i²)` is
a straight-line drawing with exactly `C(n, 4)` crossings.

```lean
theorem exists_parabola_drawing_crossingCount_eq (n : ℕ) :
    ∃ D : StraightLineDrawing (⊤ : SimpleGraph (Fin n)),
      (∀ i, D.pos i = ((i : ℝ), (i : ℝ) ^ 2)) ∧ D.crossingCount = n.choose 4
```

**Checks.** For `n = 4, …, 10` the crossing count is `1, 5, 15, 35, 70, 126, 210`, and it is
`0` for `n ≤ 3`. With `e = C(n, 2)`, `C(n, 4)` is about `e³/(3n²)` for large `n`, against the
`e³/(64n²)` of 1.3.

*Needs:* nothing beyond Mathlib `segment`. (Proved here.)

*Route.* Write `P_t = (t, t²)` and `o(P, Q, R)` for the orientation determinant
`(Q − P) × (R − P)`. Then `o(P_i, P_j, P_k) = (j − i)(k − i)(k − j)`, which is positive for
`i < j < k`; in particular no three of the points are collinear, so no `P_k` lies on a segment
`P_i P_j` with `k ∉ {i, j}`, and the placement is a drawing. For four points no three collinear,
the segments `PQ` and `RS` meet exactly when `o(P, Q, R)` and `o(P, Q, S)` have opposite signs and
`o(R, S, P)` and `o(R, S, Q)` have opposite signs: if `R` and `S` are on one open side of the line
`PQ`, so is the whole segment `RS`; if both pairs straddle, the segment `RS` meets the line `PQ`
and the segment `PQ` meets the line `RS`, and the two lines (distinct, as no three points are
collinear) meet in one point, which therefore lies on both segments. Given four indices
`w < x < y < z`, the three ways to split them into two pairs give: `{wx, yz}`, with
`o(w, x, y), o(w, x, z) > 0`, disjoint; `{wz, xy}`, with `o(w, z, x), o(w, z, y) < 0`, disjoint;
`{wy, xz}`, with `o(w, y, x) < 0 < o(w, y, z)` and `o(x, z, w) > 0 > o(x, z, y)`, crossing. So the
map from crossing pairs to the four-element sets of their ends is a bijection onto the
four-element subsets of `Fin n`.

### Examples

- The empty graph on any finite vertex set, at any injective placement, is a drawing with no
  crossing, and 1.1 reads `6 ≤ 3n` for `n ≥ 3`.
- The complete graph on nine parabola points has `e = 4n = 36` and `126` crossings (1.4), against
  the lower bound `9` of 1.3.

### Dependencies

Mathlib only: `segment`, `SimpleGraph.edgeFinset`, `SimpleGraph.deleteEdges`,
`SimpleGraph.induce`, `SimpleGraph.card_edgeFinset_le_card_choose_two`, `Set.ncard`,
`Finset.sum_pow_mul_eq_add_pow`, `Finset.card_le_card_of_injOn`.

## Layer 2: incidences of points and lines

### 2.0 Definitions

`IsLine` and `incidences`, as in the Conventions. Two facts are used: two distinct points lie on
exactly one line, and two distinct lines have at most one common point (linear algebra on the
equations `a x + b y = c`).

**Checks.** `incidences ∅ ∅ = 0`. With `P` the four corners of the unit square and `L` the four
lines of its sides, `incidences P L = 8`.

### 2.1 The Szemerédi–Trotter theorem

**Statement.** For a finite set `P` of `m` points and a finite set `L` of `n` lines,
`incidences P L ≤ 4(mn)^{2/3} + 4m + n`, the power being the real power.

```lean
theorem szemeredi_trotter (P : Finset (ℝ × ℝ)) (L : Finset (Set (ℝ × ℝ)))
    (hL : ∀ ℓ ∈ L, IsLine ℓ) :
    (incidences P L : ℝ) ≤
      4 * ((P.card : ℝ) * L.card) ^ ((2 : ℝ) / 3) + 4 * P.card + L.card
```

**Checks.** On the grids of 2.2 with `k ≤ 5` the incidences are `k⁴`, about `0.63 (mn)^{2/3}`,
and the bound holds. Four points on one line `ℓ` and `L = {ℓ}` give `4` incidences against
`4 · 4^{2/3} + 16 + 1 ≈ 27.1`.

*Needs:* 1.3; 2.0. Source: Dvir, Theorem 2.1.1 (Szemerédi and Trotter), with Székely's proof in
§2.1.2. (Constants derived here.)

*Route.* If `m = 0` there are no incidences. Otherwise let `G` be the graph on the points of `P`
(the subtype of `P`) in which `p ~ q` when `p ≠ q`, some `ℓ ∈ L` contains both, and no point of
`P` lies in the open segment between them. The inclusion is a straight-line drawing: a point of `P`
on the closed segment of an edge, other than its ends, would lie in the open segment.

- *Edges.* An edge lies on exactly one line of `L` (the line through its ends). On a line `ℓ` with
  `j_ℓ ≥ 1` points of `P`, the edges are the `j_ℓ − 1` pairs of points consecutive along `ℓ`. So
  `e = Σ (j_ℓ − 1)` over the lines with `j_ℓ ≥ 1`, and `incidences P L ≤ e + n`.
- *Crossings.* Two vertex-disjoint edges on one line are pairs of consecutive points with disjoint
  closed segments, so a crossing pair lies on two distinct lines `ℓ, ℓ'` and meets at their unique
  common point `X`. If `X ∈ P`, it is an end of both edges (a point of `P` is not inside an edge's
  segment), so the edges share an end; hence `X ∉ P`, and `X` lies on the closed segment of at most
  one edge on `ℓ` and one on `ℓ'`. The map from crossing pairs to pairs of distinct lines of `L` is
  therefore injective, and `D.crossingCount ≤ n(n − 1)/2 ≤ n²/2`.
- *Conclusion.* If `e ≥ 4m`, 1.3 gives `e³/(64m²) ≤ n²/2`, so `e³ ≤ 32 m²n²` and
  `e ≤ 32^{1/3}(mn)^{2/3} ≤ 4(mn)^{2/3}`. Otherwise `e < 4m`. In both cases
  `incidences P L ≤ e + n ≤ 4(mn)^{2/3} + 4m + n`.

### 2.2 Sharpness of the exponent

**Statement.** For every `k` there are `2k³` points and `k³` lines with exactly `k⁴` incidences.

```lean
theorem exists_incidences_eq (k : ℕ) :
    ∃ (P : Finset (ℝ × ℝ)) (L : Finset (Set (ℝ × ℝ))), (∀ ℓ ∈ L, IsLine ℓ) ∧
      P.card = 2 * k ^ 3 ∧ L.card = k ^ 3 ∧ incidences P L = k ^ 4
```

Since `(2k³ · k³)^{2/3} = 2^{2/3} k⁴`, these configurations have `2^{−2/3}(mn)^{2/3}` incidences,
so the exponent `2/3` in 2.1 cannot be lowered.

**Checks.** For `k = 1, 2, 3` the grid below has `2, 16, 54` points, `1, 8, 27` lines and
`1, 16, 81` incidences; for `k = 0` both sets are empty.

*Needs:* 2.0. Source: Dvir, the example after Theorem 2.1.1 (it states at least `M` points per
line; exactly `k` is shown here).

*Route.* `P = {1, …, k} × {1, …, 2k²}` and `L` the lines `y = a x + b` (that is
`a x − y = −b`) for `a ∈ {1, …, k}`, `b ∈ {1, …, k²}`. Distinct pairs `(a, b)` give distinct lines,
which differ at `x = 0` or `x = 1`. The points of `P` on `y = a x + b` are the `(x, a x + b)` with
`x ∈ {1, …, k}`, since `2 ≤ a x + b ≤ k² + k² = 2k²`: exactly `k` of them. So the incidences are
`k · k³`.

### 2.3 Beck's theorem

**Statement.** There are `β > 0` and `c > 0` such that for every finite set `P` of `n` points,
some line contains at least `βn` points of `P`, or at least `cn²` lines contain two or more points
of `P`.

```lean
theorem beck : ∃ β : ℝ, 0 < β ∧ ∃ c : ℝ, 0 < c ∧ ∀ P : Finset (ℝ × ℝ),
    (∃ ℓ, IsLine ℓ ∧ β * P.card ≤ ((P : Set (ℝ × ℝ)) ∩ ℓ).ncard) ∨
      c * (P.card : ℝ) ^ 2 ≤ {ℓ | IsLine ℓ ∧ 2 ≤ ((P : Set (ℝ × ℝ)) ∩ ℓ).ncard}.ncard
```

**Checks.** The route's constants: `32768/2^{17} = 1/4` and `128 · 2^{−10} = 1/8`, so the pairs on
lines with at least `2^{17}` points number less than `3n²/8`.

*Needs:* 2.1; 2.0. Source: Dvir, Theorem 2.2.4 (Beck), and Corollary 2.2.3 for the rich-line
bound. (Constants derived here: `β = 2^{−10}`, `c = 3 · 2^{−37}`.)

*Route.* Write `j_ℓ = |P ∩ ℓ|`.

1. *Rich lines (Corollary 2.2.3, proved inline).* Let `k ≥ 2` and let `L'` be a finite set of `N`
   lines each containing at least `k` points of `P`. By 2.1, `kN ≤ 4(nN)^{2/3} + 4n + N`, so,
   with `k − 1 ≥ k/2`, `(k/2)N ≤ 4(nN)^{2/3} + 4n`. If `(nN)^{2/3} ≥ n`, then
   `(k/2)N ≤ 8(nN)^{2/3}`, so `N ≤ 4096 n²/k³`; otherwise `(k/2)N < 8n`, so `N < 16n/k`. In both
   cases `N ≤ 4096 n²/k³ + 16n/k`.
2. If some line has at least `n/1024` points of `P`, the first alternative holds. This covers
   `n = 0` (any line) and `1 ≤ n ≤ 1024` (a line through a point of `P`). Assume from now on that
   every line has fewer than `n/1024` points, so `n > 1024`.
3. *Pairs.* Each of the `n(n − 1)` ordered pairs of distinct points lies on exactly one line with
   `j_ℓ ≥ 2`, so `Σ j_ℓ(j_ℓ − 1) = n(n − 1)` over the spanned lines, a finite set.
4. *Large lines.* For `i ≥ 17` the lines with `2^i ≤ j_ℓ < 2^{i+1}` are at most
   `4096 n²/8^i + 16n/2^i` by step 1, and each carries fewer than `4^{i+1}` ordered pairs. Summing,
   the lines with `j_ℓ ≥ 2^{17}` carry fewer than
   `Σ_{i ≥ 17} 16384 n²/2^i + Σ_{2^i < n/1024} 64 n 2^i ≤ n²/4 + 128 n · n/1024 = 3n²/8` pairs.
5. *Small lines.* The lines with `2 ≤ j_ℓ < 2^{17}` carry more than `n(n − 1) − 3n²/8 ≥ 3n²/8`
   pairs (as `n ≥ 4`), and each carries fewer than `2^{34}`, so there are more than `3n²/2^{37}`
   of them.

### 2.4 Elekes's sum–product estimate

**Statement.** For every finite set `A` of reals, `|A|⁵ ≤ 8192 max(|A + A|, |A·A|)⁴`. Hence
`max(|A + A|, |A·A|) ≥ 8192^{−1/4} |A|^{5/4}`.

```lean
theorem elekes_sum_product (A : Finset ℝ) :
    (A.card : ℝ) ^ 5 ≤ 8192 * ((max (A + A).card (A * A).card : ℕ) : ℝ) ^ 4
```

**Checks.**

- `A = ∅` gives `0 ≤ 0`; a single point gives `1 ≤ 8192`. Since `|A + A| ≥ |A|`, the inequality
  holds trivially when `|A| ≤ 8192`: its content is for larger sets.
- For `A = {1, 2, 3, 5}` each of the `16` lines `y = c(x − d)`, `c, d ∈ A`, contains at least `4`
  points of `(A + A) × (A·A)`.
- For `A = {1, 2, 4, 8}`, `|A + A| = 10` and `|A·A| = 7`: `1024 ≤ 8192 · 10⁴`.

*Needs:* 2.1; 2.0. Source: Dvir, Theorem 2.2.5 (Elekes), whose proof uses the lines
`y = a x + b` with `a ∈ A⁻¹`, `b ∈ A`. (Route with a different family of lines and the constant
proved here.)

*Route.* Let `N = |A|` and `M = max(|A + A|, |A·A|)`. If `N ≤ 1` the inequality holds
(`M ≥ N`). Let `N ≥ 2` and `A' = A \ {0}`, so `N' = |A'| ≥ N − 1 ≥ N/2`. Take
`P = (A + A) × (A·A)`, with `m ≤ M²` points, and the `N'N` lines `y = c(x − d)` for `c ∈ A'`,
`d ∈ A`; they are distinct (slope `c`, zero at `x = d`). Each contains the `N` points
`(b + d, cb)`, `b ∈ A`. By 2.1 and monotonicity in `m`,
`N'N² ≤ 4(M² N'N)^{2/3} + 4M² + N'N`, and `N'N ≤ N'N²/2`, so
`N'N²/2 ≤ 4(M² N'N)^{2/3} + 4M²`. If `N'N²/4 ≤ 4(M² N'N)^{2/3}`, cubing gives
`N'N⁴ ≤ 4096 M⁴`, hence `N⁵ ≤ 8192 M⁴`. Otherwise `N'N²/4 ≤ 4M²`, so `N³ ≤ 32M²`,
`N⁵ ≤ N⁶ ≤ 1024 M⁴`.

### Examples

- The `3 × 3` grid with its eight lines through three points (three rows, three columns, two
  diagonals) has `24` incidences; 2.1 allows `4 · 72^{2/3} + 36 + 8 ≈ 113`.
- The grid of 2.2 with `k = 2` has `16` points, `8` lines and `16` incidences.

### Dependencies

Layer 1 (1.3); Mathlib `Set.ncard`, `Real.rpow`, the pointwise `Finset` sum and product.

## Scope and ownership

This roadmap owns straight-line drawings, their crossing count, the edge bound 1.1 for them, the
crossing lemma and its linear form, lines and incidences in `ℝ²`, the Szemerédi–Trotter theorem
over `ℝ` with the constants of 2.1, its sharpness, Beck's theorem and Elekes's estimate. Mathlib
has no planar graphs, drawings, crossing numbers or incidence bounds at the pin, and the pinned Tau
Ceti library has none of them. No roadmap on main states any of these results; the sum–product
theorem of SieveMethodsAndPrimePatterns is a different statement, over `ℤ/qℤ` for squarefree `q`.

SurfaceTopology (an open roadmap, not on main) states, in its Layer 10, the bound `e ≤ 3n − 6`
for simple graphs on at least three vertices that are planar in its combinatorial sense, through
rotation systems and plane maps. 1.1 is the same inequality under a different hypothesis, a
straight-line drawing with no crossing, proved by a sweep with no passage through rotation systems;
the crossing lemma needs it in exactly that form. This roadmap does not depend on that one.

Not treated here: Euler's formula and the faces of a plane drawing; drawings with curved edges and
the crossing number of a graph as a minimum over all drawings; incidences with circles and other
curves, and with them the unit-distance and distinct-distance problems, whose incidence bounds
need curves in place of lines; polynomial partitioning and Szemerédi–Trotter over other fields;
the Sylvester–Gallai theorem.

**Prior formalization.** Public Lean developments contain related work; the definitions here (a
structure with a no-vertex-on-edge condition, a crossing count of ordered pairs halved, lines as
zero sets of linear equations, incidences as a sum of `Set.ncard`) are in their own shape, and
nothing is taken from them.

- [szemeredi-trotter-lean](https://github.com/mrklwk/szemeredi-trotter-lean) by mrklwk (AGPL-3.0;
  read at commit 844228b). `IncidenceBounds.arbitrary_charZero` in `Solution.lean` proves, without
  `sorry`, for every field `K` of characteristic zero, a finite set of `m` points of `K × K` and a
  finite set of `n` affine subspaces of `K × K` with one-dimensional direction, that the
  incidences, counted as the filtered product of the two sets, are at most
  `3(mn)^{2/3} + m + n`. The same file proves variants in positive characteristic
  (`arbitrary_charP`, `subcritical`, `prime_field`). The proof is a polynomial method, not the
  crossing lemma. This is sharper than 2.1 and more general (every field of characteristic zero);
  2.1 is kept as the consequence of the crossing lemma. The repository has no drawings, crossing
  lemma, sharpness example, Beck or Elekes theorem.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) by Meta (Apache-2.0 with a notice
  that the code is not intended for developing machine-learning models; read at commit f99a5a5dc):
  - `MathlibExt/Combinatorics/SimpleGraph/Planarity.lean`, `SimpleGraph.IsPlanar`: an injective
    placement in which segments of distinct edges meet only at common ends.
  - `MathlibExt/Combinatorics/Graph/FiveColorTheorem.lean`, `exists_small_degree`: such a graph has
    a vertex of degree at most five, proved by a sweep charging gaps between consecutive rightward
    edges, the idea of the route of 1.1 (whose statement is not a declaration there).
  - `v1/Atlas/ProbabilisticMethodsInCombinatorics/code/Chapter2/CrossingNumber.lean`,
    `CrossingNumber.crossing_number_inequality`: the inequality for numbers, with planarity a
    placeholder.
  - `v1/Atlas/ProjectionTheory/code/SzemerediTrotter.lean`,
    `SzemerediTrotter.szemeredi_trotter`: stated on a lemma left as `sorry`.
  - `v1/Atlas/ProjectionTheory/code/BeckTheorem.lean`, `BeckTheorem.beck_theorem`:
    stated with `sorry`.
  - `WantedExt/Combinatorics/RealSumProductExponentWanted.lean`: the real sum–product exponent as
    an open target.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) by Google DeepMind
  (read at commit 32b7067): `ErdosProblems/52.lean`, `erdos_52`, the sum–product conjecture over
  the integers, and `ErdosProblems/105.lean`, `erdos_105.variants.beck_szemeredi_trotter`, a
  consequence of Beck's theorem; both stated with `sorry`.

## Exact supplier contracts

### From Mathlib

- `segment ℝ a b` (`Mathlib/Analysis/Convex/Segment.lean`): the closed segment, the points
  `θ a + (1 − θ) b` with `0 ≤ θ ≤ 1`.
- `SimpleGraph.edgeFinset` (`Mathlib/Combinatorics/SimpleGraph/Finite.lean`), with
  `[Fintype V] [DecidableRel G.Adj]`.
- `SimpleGraph.deleteEdges G s : SimpleGraph V` and `SimpleGraph.induce s G : SimpleGraph s`
  (`Mathlib/Combinatorics/SimpleGraph/DeleteEdges.lean`,
  `Mathlib/Combinatorics/SimpleGraph/Maps.lean`).
- `Finset.sum_pow_mul_eq_add_pow (a b : R) (s : Finset ι)`
  (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`), in a commutative semiring:
  `∑ t ∈ s.powerset, a ^ t.card * b ^ (s.card - t.card) = (a + b) ^ s.card`.
- `Finset.card_le_card_of_injOn (f : α → β)` (`Mathlib/Data/Finset/Card.lean`):
  `Set.MapsTo f s t → Set.InjOn f s → s.card ≤ t.card`.
- `Set.ncard` and `Set.ncard_coe_finset (s : Finset α) : (↑s).ncard = s.card`
  (`Mathlib/Data/Set/Card.lean`).
- `Real.rpow` and `Real.rpow_natCast (x : ℝ) (n : ℕ) : x ^ (n : ℝ) = x ^ n`.
- The pointwise `Finset` sum and product (`open Pointwise`).

### From Tau Ceti

Nothing is used: the pinned library has no drawings, planarity, crossings, incidences or
sum–product sets.

## References

- Z. Dvir, *Incidence theorems and their applications*, arXiv:1208.5073v2 (2013): Theorem 2.1.1
  and the grid example after it (p. 9), Claim 2.1.4 and Theorem 2.1.5 (p. 13), §2.1.2 (Székely's
  proof, pp. 12–14), Corollary 2.2.3 and Theorem 2.2.4 (p. 15), Theorem 2.2.5 (pp. 16–17).
- L. A. Székely, Crossing numbers and hard Erdős problems in discrete geometry, *Combin. Probab.
  Comput.* 6 (1997), 353–358 (cited through Dvir).
- E. Szemerédi and W. T. Trotter, Extremal problems in discrete geometry, *Combinatorica* 3
  (1983), 381–392 (cited through Dvir).
- J. Beck, On the lattice property of the plane and some problems of Dirac, Motzkin and Erdős in
  combinatorial geometry, *Combinatorica* 3 (1983), 281–297 (cited through Dvir).
- G. Elekes, On the number of sums and products, *Acta Arith.* 81 (1997), 365–367 (cited through
  Dvir).
