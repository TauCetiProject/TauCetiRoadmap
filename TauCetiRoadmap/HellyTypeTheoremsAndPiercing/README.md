# Roadmap: Helly-type theorems and piercing

**Summary.** Helly's theorem says that finitely many convex sets in a space of dimension `d`
have a common point as soon as every `d + 1` of them do. This roadmap builds the next layer of
the theory, the variations of Helly's theorem and the piercing problem they lead to, in a
finite-dimensional real inner product space of dimension `d` (and, for the integer theorem, in
`ℝ^d`). Families of convex sets and configurations of points are finite and indexed, so a
member may occur more than once. The headline theorems:

- **Colorful Helly theorem (Lovász).** If `F₀, …, F_d` are finite families of convex sets and
  every choice of one member from each family has a common point, then all members of one of the
  families have a common point.
- **Doignon–Bell–Scarf theorem.** If every `2^d` or fewer members of a finite family of convex
  sets in `ℝ^d` share a point with integer coordinates, then all members share one.
- **Fractional Helly theorem (Katchalski–Liu).** If at least a fraction `α` of the
  `(d + 1)`-element subfamilies of a family of `n ≥ d + 1` convex sets have a common point, then
  some point lies in at least `α n / (d + 1)` of the sets.
- **The `(p, q)` theorem (Alon–Kleitman).** For `d + 1 ≤ q ≤ p` there is a number `M` such that
  every finite family of nonempty convex sets in which every `p` members contain `q` with a
  common point can be pierced by `M` points. On the line, for `2 ≤ q ≤ p` and at least `p`
  members, `p − q + 1` points suffice (Hadwiger–Debrunner).

The route to the `(p, q)` theorem runs through four classical results that are targets here as
well: the colorful Carathéodory theorem of Bárány, Tverberg's theorem (by Sarkaria's argument
from the colorful Carathéodory theorem), and, from these two, the first selection lemma (some
point lies in a fixed positive fraction of the simplices spanned by `n` points) and the weak
`ε`-net theorem (a number of points depending only on `ε` and the space meets every convex set
containing a fraction `ε` of `n` given points). The `(p, q)` theorem then combines the fractional
Helly theorem, the minimax theorem and weak `ε`-nets.

Everything rests on Mathlib: Helly's and Carathéodory's theorems, separation, nearest points in
convex sets and Sion's minimax theorem. Layer 1 holds the colorful Carathéodory and
Tverberg theorems, Layer 2 the colorful, integer and fractional Helly theorems, Layer 3 the
selection lemma and weak `ε`-nets, Layer 4 the piercing theorems.

## Conventions

- `E` is a finite-dimensional real inner product space and `d = finrank ℝ E`. Theorem 2.2 works
  in `Fin d → ℝ`; its integer points are the vectors `fun k => (z k : ℝ)` for `z : Fin d → ℤ`.
- Families of sets are indexed, `C : ι → Set E`; a set may occur under several indices, and
  "every `k` members" means every `k` distinct indices. Point configurations are indexed,
  `X : Fin n → E`, so a point may occur several times; `X '' s` is the set of points with indices
  in `s`.
- A *colorful choice* from families `C i` (`i = 0, …, d`, indexed by `κ i`) is a function `s`
  with `s i ∈ κ i`; its members are the sets `C i (s i)`.
- **`(p, q)` property.** `HasPQProperty p q C` says that for every set `s` of exactly `p`
  indices there is a subset `t ⊆ s` of exactly `q` indices whose sets have a common point. If the
  family has fewer than `p` members the property holds vacuously.
- **Piercing.** A finite set `N` pierces the family when every member contains a point of `N`.
- **Lexicographic order** (used in routes only). Fix an orthonormal basis of `E` with coordinates
  `c₀, …, c_{d−1}`; `x ≺ y` means that `x ≠ y` and `c_k(x) < c_k(y)` at the first `k` where they
  differ. Two facts are proved inline where used: (L1) a nonempty compact set `K` has a unique
  lexicographically least point (minimize `c₀` on `K` by `IsCompact.exists_isMinOn`, then `c₁` on
  the compact set of minimizers, and so on; after `d` steps one point is left); (L2) for every
  `p`, the set `H_p = {x | x ≺ p}` is convex (for `x, y ≺ p` let `m` be the first coordinate
  where `x` or `y` differs from `p`; all earlier coordinates of `(1 − t) x + t y` equal those of
  `p`, and for `0 < t < 1` its `m`-th coordinate is below `c_m(p)`, since both terms are at most
  `c_m(p)` and one is below it).
- (L3), the *lexicographic Helly lemma*, also proved inline where used: if finitely many convex
  sets `K_i` (`i ∈ B`) have a nonempty compact intersection with least point `p`, then there is
  `A ⊆ B` with at most `d` elements such that `p ∈ ⋂_{i∈A} K_i` and no point of that intersection
  is `≺ p`. Proof: the sets `K_i` (`i ∈ B`) together with `H_p` have no common point, so by
  Mathlib's `Convex.helly_theorem'` some at most `d + 1` of them have none; as the `K_i` have a
  common point, `H_p` is among them, and the others form `A`.

## Layer 1: colorful Carathéodory and Tverberg

### 1.1 Colorful Carathéodory theorem

Prove `colorful_caratheodory`: if `S 0, …, S d` are subsets of `E` and a point `x` lies in the
convex hull of each `S i`, then there are points `y i ∈ S i` with `x` in the convex hull of
`{y 0, …, y d}`.

(Bárány, 1982; statement in Bárány–Kalai, §1, p. 1. Proved here.) *Route.*

1. By `convexHull_eq_union_convexHull_finite_subsets` choose finite `T i ⊆ S i` with
   `x ∈ convexHull ℝ (T i)`; each `T i` is nonempty, so there are finitely many choices
   `y ∈ ∏ T i`. Each `convexHull ℝ (range y)` is compact (`Set.Finite.isCompact_convexHull`), so
   the distance from `x` to it is attained (`IsCompact.exists_infDist_eq_dist`). Choose `y`
   for which this distance `δ` is least, and suppose `δ > 0`; let `z` be the nearest point and
   `u = x − z ≠ 0`.
2. By `norm_eq_iInf_iff_real_inner_le_zero`, `⟪u, w − z⟫ ≤ 0` for every `w` in the hull. By
   `eq_pos_convex_span_of_mem_convexHull`, `z = ∑ μ_k v_k` with `μ_k > 0`, `∑ μ_k = 1` and
   affinely independent `v_k` among the `y i`. Since `0 = ⟪u, z − z⟫ = ∑ μ_k ⟪u, v_k − z⟫` and
   every term is `≤ 0`, all `v_k` lie in the hyperplane `{w | ⟪u, w − z⟫ = 0}`, whose direction
   `(span {u})ᗮ` has dimension `d − 1` (`Submodule.finrank_orthogonal_span_singleton`). By
   `AffineIndependent.card_le_finrank_succ` and `Submodule.finrank_mono` there are at most `d`
   points `v_k`, so some color `i` is not needed: `z ∈ convexHull ℝ {y j | j ≠ i}`.
3. As `⟪u, x − z⟫ = ‖u‖² > 0` and `x ∈ convexHull ℝ (T i)`, some `s ∈ T i` has
   `⟪u, s − z⟫ > 0` (otherwise `T i` and its hull lie in the half-space `⟪u, · − z⟫ ≤ 0`). Put
   `y' = y` with `y' i = s`; its hull contains `z` and `s`, hence `z + t (s − z)` for `t ∈ [0, 1]`,
   and `‖x − z − t (s − z)‖² = ‖u‖² − 2t ⟪u, s − z⟫ + t² ‖s − z‖² < ‖u‖²` for small `t > 0`. This
   contradicts the choice of `y`, so `δ = 0` and `x ∈ convexHull ℝ (range y)`.

**Checks.**
- In `ℝ` (`d = 1`) with `S 0 = S 1 = {−1, 1}` and `x = 0`, the choice `y 0 = y 1 = 1` has hull
  `{1}`, and the choice `y 0 = −1`, `y 1 = 1` has hull `[−1, 1] ∋ 0`: the theorem asserts that
  some choice works, not every one.
- `d` classes are not enough: in `ℝ`, one point chosen from the single class `{−1, 1}` is never
  `0`.

*Needs:* Mathlib `convexHull_eq_union_convexHull_finite_subsets`,
`Set.Finite.isCompact_convexHull`, `IsCompact.exists_infDist_eq_dist`,
`norm_eq_iInf_iff_real_inner_le_zero`, `eq_pos_convex_span_of_mem_convexHull`,
`Submodule.finrank_orthogonal_span_singleton`, `AffineIndependent.card_le_finrank_succ`,
`Submodule.finrank_mono`.

### 1.2 Tverberg's theorem

Prove `tverberg`: for `r ≥ 1` and a finite family `X : ι → E` with at least
`(r − 1)(d + 1) + 1` members, there is `f : ι → Fin r` such that the convex hulls of the `r`
classes `X '' {i | f i = j}` have a common point.

(Tverberg, 1966; statement and the remark that Sarkaria derived it from the colorful
Carathéodory theorem in Bárány–Kalai, §1, p. 2. Proved here by Sarkaria's argument.) *Route.*
Write `N = (r − 1)(d + 1)`.

1. *Reduction.* Choose a subset `ι'` of `N + 1` indices; a partition of `ι'` with the property,
   extended by putting the other indices into class `0`, has it too (`convexHull_mono`).
2. *Lifting.* Let `W` be the inner product space `(E × ℝ)^{r−1}` (the `L²` product, e.g.
   `PiLp 2` of `WithLp 2 (E × ℝ)`), of dimension `(r − 1)(d + 1) = N` (`Module.finrank_pi_fintype`
   and `Module.finrank_prod`, through `WithLp.linearEquiv` and `LinearEquiv.finrank_eq`). Let
   `w_j ∈ ℝ^{r−1}` be the unit vector `e_j` for `j < r − 1` and
   `w_{r−1} = −(e_0 + ⋯ + e_{r−2})`, so `∑_j w_j = 0`. For `i ∈ ι'` and `j < r` let
   `P_{ij} ∈ W` have `b`-th component `w_j(b) • (X i, 1)`.
3. *Colorful step.* The `N + 1` classes `{P_{ij} | j < r}` (`i ∈ ι'`) each contain `0` in their
   convex hull (their average is `0`). By 1.1 in `W`, with `x = 0` and the classes indexed by
   `Fin (N + 1) ≃ ι'`, there are `f(i) < r` with `0 ∈ convexHull ℝ {P_{i f(i)} | i ∈ ι'}`; by
   `convexHull_range_eq_exists_affineCombination` this gives `λ_i ≥ 0`, `∑ λ_i = 1`,
   `∑_i λ_i P_{i f(i)} = 0`.
4. *Reading off the partition.* Put `V_j = ∑_{f(i) = j} λ_i (X i, 1) ∈ E × ℝ`. The `b`-th
   component of `∑_i λ_i P_{i f(i)}` is `∑_j w_j(b) V_j = V_b − V_{r−1}`, so all `V_j` are equal.
   Their last coordinates `Λ_j = ∑_{f(i) = j} λ_i` are therefore equal with sum `1`, so
   `Λ_j = 1/r > 0`, and the point `p = r ∑_{f(i) = j} λ_i X i` does not depend on `j` and is a
   convex combination of the points of class `j`. For `r = 1` the same steps apply with `W` the
   zero space.

**Checks.**
- The count is sharp: in `ℝ` (`d = 1`, `r = 2`), the two points `0` and `1` (`N = 2` points)
  cannot be split into two classes with a common point, while three points `0 < 1 < 2` split as
  `{1}`, `{0, 2}`.
- `r ≥ 1` is needed: for `r = 0` there is no `f : ι → Fin 0` once `ι` is nonempty, and the count
  hypothesis reads `0 · (d + 1) + 1 ≤ card ι` (natural subtraction), which forces `ι` nonempty.

*Needs:* 1.1; Mathlib `convexHull_mono`, `Module.finrank_pi_fintype`, `Module.finrank_prod`,
`WithLp.linearEquiv`, `LinearEquiv.finrank_eq`, `convexHull_range_eq_exists_affineCombination`.

### Examples

- 1.2 with `r = 2` is Radon's theorem (Mathlib's `Convex.radon_partition`).

### Dependencies

1.1 uses Mathlib only; 1.2 uses 1.1.

## Layer 2: colorful, integer and fractional Helly theorems

### 2.1 Colorful Helly theorem

Prove `colorful_helly`: let `C i` (`i = 0, …, d`) be finite families `κ i → Set E` of convex
sets. If every colorful choice `s` has `⋂ i, C i (s i)` nonempty, then for some `i` the
intersection `⋂ j, C i j` is nonempty.

(Lovász; Amenta–De Loera–Soberón, Theorem 2.12, p. 5, with Lovász's proof through a generic
direction and Radon's theorem; Bárány–Kalai, §2.8, p. 12. Proved here with lexicographic minima.)
*Route.*

1. If some `κ i` is empty, `⋂ j, C i j = E`. Otherwise, for each colorful choice `s` pick
   `x_s` in its intersection and replace `C i j` by `K i j = convexHull ℝ {x_s | s i = j}`, a
   compact convex subset of `C i j` (`Set.Finite.isCompact_convexHull`, `convexHull_min`); every
   colorful choice of the `K i j` still has the common point `x_s`. It suffices to treat the
   `K i j`.
2. A *colorful `d`-family* is a color `c` with one member `K i (t i)` for each `i ≠ c`. Its
   intersection contains `x_s` for any extension `s` of `t`, and is compact (for `d = 0` it is
   `E`, a point). Let `p(T)` be its least point (L1). There are finitely many colorful
   `d`-families; take one, `T` with missing color `c`, whose `p = p(T)` is lexicographically
   largest.
3. Let `j ∈ κ c` and `B = T ∪ {K c j}`, a colorful choice; its intersection is nonempty and
   compact, with least point `q`. As `⋂B ⊆ ⋂T`, `p ⪯ q`. By (L3) there is `A ⊆ B` with at most `d`
   members, `q ∈ ⋂A` and no point of `⋂A` below `q`. `A` misses some color `c'`; let `T'` be `B`
   without its member of color `c'`, a colorful `d`-family with `⋂B ⊆ ⋂T' ⊆ ⋂A`. Then
   `p(T') ∈ ⋂A` is not below `q`, and `q ∈ ⋂T'` is not below `p(T')`, so `p(T') = q`, and by the
   choice of `T`, `q ⪯ p`. Hence `q = p`, so `p ∈ K c j`. As `j` was arbitrary,
   `p ∈ ⋂ j, K c j`.

**Checks.**
- The conclusion holds for one family, not all: in `ℝ` with `F₀ = {[0, 1], [2, 3]}` and
  `F₁ = {[0, 3]}`, both colorful choices meet, `F₁` has a common point and `F₀` has none.
- Finiteness of the families is needed: in `ℝ`, `F₀ = F₁ = {[n, ∞) | n ∈ ℕ}` has every colorful
  pair meeting and neither family has a common point.

*Needs:* Mathlib `Set.Finite.isCompact_convexHull`, `convexHull_min`, `IsCompact.exists_isMinOn`
(for L1), `Convex.helly_theorem'` (for L3).

### 2.2 Doignon–Bell–Scarf theorem

Prove `doignon_bell_scarf`: let `C : ι → Set (Fin d → ℝ)` be a finite family of convex sets. If
every subfamily of at most `2^d` members has a common integer point, then the whole family has a
common integer point.

(Doignon, 1973, rediscovered by Bell and by Scarf; Amenta–De Loera–Soberón, Theorem 2.3, p. 3;
Bárány–Kalai, §2.5, p. 9. Proved here.) *Route.* Suppose not.

1. *Minimal counterexample.* Choose a set `I` of indices of least size with no common integer
   point; `m = |I| > 2^d` by hypothesis. For `i ∈ I` pick an integer point `z_i` common to the
   sets `C_k`, `k ∈ I ∖ {i}`. Then `z_i ∉ C_i`, and the `z_i` are distinct (if `z_i = z_k` with
   `i ≠ k`, then `z_i = z_k ∈ C_i`).
2. *Polytopes.* Let `D = convexHull ℝ {z_i | i ∈ I}` and `Q_i = convexHull ℝ {z_k | k ≠ i} ⊆ C_i`
   (`convexHull_min`), compact (`Set.Finite.isCompact_convexHull`). The set `L` of integer points
   of `D` is finite: it lies in a box of `Fin d → ℤ` (`Set.finite_Icc`). No point of `L` lies in
   every `Q_i`.
3. *Half-spaces.* For `i ∈ I` and `y ∈ L ∖ Q_i`, `geometric_hahn_banach_point_closed` gives a
   linear `φ` and `c` with `φ(v) < c` on `Q_i` and `φ(y) > c`; let `G_{i,y} = {v | φ(v) < c}`.
   The finite family of open half-spaces `G_{i,y}` has no common point in `L`.
4. *Half-space lemma.* Let `G_k = {v | φ_k(v) < c_k}` (`k ∈ K`, `K` finite) be open half-spaces
   with no common point in `L = ℤ^d ∩ D`, `D` convex. Then at most `2^d` of them have no common
   point in `L`. Proof: take a subfamily `K'` of least size without a common point of `L`, and
   suppose `|K'| > 2^d`. Treat the `k ∈ K'` one after another, replacing `c_k` by
   `c'_k = min {φ_k(v) | v ∈ L, v ∈ G_l for all l ∈ K' ∖ {k}}` (a finite nonempty set by
   minimality, whose points are not in `G_k`, so `c'_k ≥ c_k`). Each step keeps both properties:
   a point of `L` in all the new sets would have `φ_k(v) < c'_k`, against the definition of the
   minimum, and sets only grow. At the end each `k` has `z_k ∈ L` with `φ_k(z_k) = c'_k` and
   `z_k ∈ G_l` for `l ≠ k` (later steps only enlarge the `G_l`, `l ≠ k`). The `z_k` are distinct,
   so by pigeonhole on parities (`Finset.exists_ne_map_eq_of_card_lt_of_maps_to`, `2^d` classes)
   two of them, `z_a ≠ z_b`, are congruent mod `2`, and `w = (z_a + z_b)/2` is an integer point
   of `D`, so `w ∈ L`. For `l ≠ a, b`, `w ∈ G_l` by convexity;
   `φ_a(w) = (c'_a + φ_a(z_b))/2 < c'_a` because `z_b ∈ G_a`, and likewise for `b`. So `w` is a
   common point in `L`, a contradiction.
5. By 4 applied to the family of step 3, at most `2^d < m` of the `G_{i,y}` have no common point
   of `L`; some `i₀ ∈ I` is not among their first indices, and `z_{i₀} ∈ L` lies in `Q_i ⊆ G_{i,y}`
   for every `i ≠ i₀`, hence in all of them, a contradiction.

**Checks.**
- `2^d` is sharp: in `ℝ²`, the four triangles `convexHull ℝ ({0, 1}² ∖ {v})`, `v ∈ {0, 1}²`, have
  every three sharing an integer point (the missing vertex of the fourth) and no integer point
  common to all four (the only integer points of `[0, 1]²` are its vertices, and `v` is not in
  the triangle opposite it). The same construction in `ℝ^d` uses `2^d` sets.
- For `d = 0` the space is a point, which is an integer point, and every set of the family is
  that point by the hypothesis on single members.
- Finiteness of the family is needed: in `ℝ`, the sets `[k, ∞)` (`k ∈ ℕ`) have every finite
  subfamily sharing an integer point and no common point.

*Needs:* Mathlib `convexHull_min`, `Set.Finite.isCompact_convexHull`, `Set.finite_Icc`,
`geometric_hahn_banach_point_closed`, `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`.

### 2.3 Fractional Helly theorem

Prove `fractional_helly`: let `C : ι → Set E` be a family of `n ≥ d + 1` convex sets and
`α ∈ ℝ`. If at least `α · C(n, d + 1)` of the `(d + 1)`-element sets of indices have a common
point, then some point lies in at least `(α / (d + 1)) · n` of the sets.

(Katchalski–Liu, 1979; Amenta–De Loera–Soberón, Theorem 2.42, p. 14, whose proof gives the
constant `α / (d + 1)`; Bárány–Kalai, Theorem 2.2, p. 5, for the sharp constant, which is not a
target here. Proved here.) *Route.* If `α ≤ 0` any point works. Let `α > 0`; then the number `Z`
of intersecting `(d + 1)`-sets is positive, and `Z ≤ C(n, d + 1)` gives `α ≤ 1`.

1. *Compact reduction.* For each intersecting `(d + 1)`-set `B` pick `x_B ∈ ⋂B` and replace
   `C i` by `K i = convexHull ℝ {x_B | i ∈ B} ⊆ C i`, compact and convex; every intersecting `B`
   still intersects, and a point lying in many `K i` lies in as many `C i`.
2. *Assignment.* For an intersecting `B` with least point `p_B` of `⋂B` (L1), (L3) gives `A' ⊆ B`
   with at most `d` members, `p_B ∈ ⋂A'` and nothing in `⋂A'` below `p_B`; extend it to `A ⊆ B`
   with exactly `d` members (`Finset.exists_subsuperset_card_eq`). Then `p_B` is the least point
   of `⋂A` (it lies in `⋂B ⊆ ⋂A ⊆ ⋂A'`), so `p_B` depends only on `A`; write `g(B) = A`.
3. *Counting.* There are `C(n, d)` sets `A` and `Z ≥ α C(n, d + 1) = α C(n, d) (n − d)/(d + 1)`
   sets `B` (`Nat.choose_succ_right_eq`), so some `A` has at least `α (n − d)/(d + 1)` sets `B`
   with `g(B) = A` (`Finset.card_eq_sum_card_fiberwise`). These are `A ∪ {i}` for distinct
   `i ∉ A`, all with `p_A = p_B ∈ K i`. So `p_A` lies in at least `d + α (n − d)/(d + 1)` sets,
   and `d + α (n − d)/(d + 1) − α n/(d + 1) = d (1 − α/(d + 1)) ≥ 0`.

**Checks.**
- `n ≥ d + 1` is needed: with `d = 1`, one empty set and `α = 1`, the hypothesis reads
  `1 · C(1, 2) = 0 ≤ 0`, and no point lies in `1/2` of one set.
- `d = 1`: for `[0, 1]`, `[1, 2]`, `[2, 3]`, two of the three pairs meet, `α = 2/3` and
  `α n/(d + 1) = 1`; the point `1` lies in two of the intervals.
- The constant is not sharp: for `α = 1` every `d + 1` members meet, so by Helly's theorem a
  point lies in all `n` members, while the conclusion gives `n/(d + 1)`.

*Needs:* Mathlib `Set.Finite.isCompact_convexHull`, `convexHull_min`, `IsCompact.exists_isMinOn`
(L1), `Convex.helly_theorem'` (L3), `Finset.exists_subsuperset_card_eq`,
`Nat.choose_succ_right_eq`, `Finset.card_eq_sum_card_fiberwise`.

### Examples

- Families `C i = F` for all colors in 2.1 give Helly's theorem.
- In `ℝ` (`d = 1`, `2^d = 2`), 2.2 says that intervals of which every two share an integer
  point all share one. The intervals `[0, 1/2]` and `[1/2, 1]` meet but share no integer point,
  so the hypothesis asks for integer points in the pairwise intersections, not for meeting.

### Dependencies

2.1, 2.2 and 2.3 use Mathlib only.

## Layer 3: the first selection lemma and weak ε-nets

### 3.1 First selection lemma

Prove `first_selection_lemma`: there is `c > 0` such that for every `n ≥ d + 1` and every
`X : Fin n → E`, some point of `E` lies in `convexHull ℝ (X '' s)` for at least `c · C(n, d + 1)`
sets `s` of `d + 1` indices.

(Bárány, 1982; Bárány–Kalai, Theorem 7.1, p. 32, for sets of `n` points with
`c = (d + 1)^{−d}`. Proved here, for configurations with repetitions.) *Route.* Put
`c = min ((2(d + 1))^{−(d+1)}, 1 / C(2(d + 1)², d + 1))`.

1. *Tverberg.* Let `r = ⌊(n − 1)/(d + 1)⌋ + 1`, so `n ≥ (r − 1)(d + 1) + 1` and `r ≥ n/(d + 1)`.
   By 1.2 there are classes `P_0, …, P_{r−1}` of indices and a point `x` in every
   `convexHull ℝ (X '' P_j)`.
2. *Colorful step.* For every set `R` of `d + 1` classes apply 1.1 at `x` to the color classes
   `X '' P_j`, `j ∈ R`: one index from each class gives a set `s_R` of `d + 1` indices with
   `x ∈ convexHull ℝ (X '' s_R)`. The classes of the indices of `s_R` are exactly `R`, so
   `R ↦ s_R` is injective and `x` lies in at least `C(r, d + 1)` of the hulls
   (`Finset.card_le_card_of_injOn`, `Finset.card_powersetCard`).
3. *Constant.* For `d ≤ r ≤ n`, `C(r, d + 1)/C(n, d + 1) = ∏_{k ≤ d} (r − k)/(n − k)` and each
   factor is at least `(r − d)/n` (this is `d (n − k) ≥ k (n − r)`). If `n ≥ 2d(d + 1)`, then
   `r − d ≥ n/(d + 1) − d ≥ n/(2(d + 1))`, and the ratio is at least `(2(d + 1))^{−(d+1)}`. If
   `d + 1 ≤ n < 2d(d + 1)`, take any `s` of `d + 1` indices and `x = X i` with `i ∈ s`: one hull
   contains `x`, and `C(n, d + 1) ≤ C(2(d + 1)², d + 1)` (`Nat.choose_le_choose`).

**Checks.**
- For `d = 1` and the four points `0, 1, 2, 3` of `ℝ`, the point `3/2` lies in the `4` segments
  with one end in `{0, 1}` and the other in `{2, 3}`, out of `C(4, 2) = 6`.

*Needs:* 1.1, 1.2; Mathlib `Finset.card_le_card_of_injOn`, `Finset.card_powersetCard`,
`Nat.choose_le_choose`.

### 3.2 Weak ε-net theorem

Prove `weak_epsilon_net`: for every `ε > 0` there is `M` such that for every `n ≥ 1` and every
`X : Fin n → E` some set `N` of at most `M` points meets every convex set that contains `X i`
for at least `ε n` indices `i`.

(Alon–Bárány–Füredi–Kleitman, 1992; Bárány–Kalai, Theorem 7.3, p. 33, for sets of points.
Proved here from 3.1.) *Route.* Let `c` be the constant of 3.1 and
`M = max (⌊2(d + 1)/ε⌋, ⌊1/(c (ε/2)^{d+1})⌋)`.

1. If `ε n < 2(d + 1)`, take `N = X '' univ`: `|N| ≤ n ≤ ⌊2(d + 1)/ε⌋`, and a set containing
   `X i` for at least `ε n > 0` indices contains a point of `N`.
2. If `ε n ≥ 2(d + 1)`, build `N` greedily from `∅`. Call a set `s` of `d + 1` indices *hit* by
   `N` when `convexHull ℝ (X '' s)` meets `N`. While some convex `K` with
   `J = {i | X i ∈ K}`, `|J| ≥ ε n`, misses `N`, apply 3.1 to `X` restricted to `J` (reindexed by
   `Fin |J|`; `|J| ≥ d + 1`): a point `x` lies in the hulls of at least `c · C(|J|, d + 1)` sets
   `s ⊆ J`. Each such hull lies in `K` (`convexHull_min`), so `s` was not hit by `N`; add `x`.
   The number of hit sets grows by at least `c · C(⌈ε n⌉, d + 1)` (`Nat.choose_le_choose`), and
   is at most `C(n, d + 1)`.
3. As in 3.1, step 3, `C(⌈ε n⌉, d + 1)/C(n, d + 1) ≥ ((ε n − d)/n)^{d+1} ≥ (ε/2)^{d+1}`, because
   `ε n − d ≥ ε n/2`. So the process stops after at most `1/(c (ε/2)^{d+1})` additions, and then
   `N` meets every convex `K` containing `ε n` of the points.

**Checks.**
- `n ≥ 1` is needed: for `n = 0` the empty set `K = ∅` contains `0 ≥ ε · 0` of the points and no
  `N` meets it. `ε > 0` is needed for the same reason.
- For `d = 1` and the points `1, 2, 3, 4` with `ε = 1/2`, the convex sets `[1, 2]` and `[3, 4]`
  each contain two points, so no single point is a net, while `{2, 3}` is one: every interval
  with two of the points contains `2` or `3`.

*Needs:* 3.1; Mathlib `convexHull_min`, `Nat.choose_le_choose`.

### Examples

- For `d = 0` (`E` a point), 3.1 holds with `c = 1` and 3.2 with `M = 1`.

### Dependencies

3.1 uses 1.1 and 1.2; 3.2 uses 3.1.

## Layer 4: piercing

### 4.1 Hadwiger–Debrunner theorem on the line

Prove `hadwiger_debrunner_line`: let `2 ≤ q ≤ p` and let `C : ι → Set ℝ` be a finite family of at
least `p` nonempty convex sets with the `(p, q)` property. Then some set of at most `p − q + 1`
points pierces it.

(Hadwiger–Debrunner, 1957; Bárány–Kalai, Theorem 2.4, p. 11, whose condition
`(d − 1) p < (q − 1) d` reads `q ≥ 2` for `d = 1`. Proved here.) *Route.*

1. *Compact reduction.* For each set `J` of indices whose sets have a common point pick a point
   `z_J` (singletons qualify, the sets being nonempty) and replace `C i` by
   `K i = convexHull ℝ {z_J | i ∈ J}`, a nonempty compact interval `[a_i, b_i] ⊆ C i`. The
   `(p, q)` property passes to the `K i` (`z_t` is common to a meeting `q`-set `t`).
2. *Greedy points.* Let `r_1` be the least `b_i` and `I_1` a member with `b_i = r_1`; having
   `r_1 < ⋯ < r_k`, among the members containing none of them let `r_{k+1}` be the least right
   end and `I_{k+1}` such a member; stop when every member contains some `r_k`, after `t` steps.
   For `k < l`, `I_l` contained no `r_1, …, r_k`, so its right end is at least `r_k` and its left
   end exceeds `r_k`, while `I_k ⊆ (−∞, r_k]`: the `I_k` are pairwise disjoint and
   `{r_1, …, r_t}` pierces the family.
3. *Bound.* If `t ≥ p − q + 2`, take `p − q + 2` of the `I_k` and `q − 2` further members (there
   are at least `p` members). Among these `p` members some `q` have a common point; at most one
   of them is an `I_k`, as the `I_k` are pairwise disjoint and `q ≥ 2`, so at least `q − 1` are
   among the other `q − 2`, which is impossible. So `t ≤ p − q + 1`.

**Checks.**
- Sharp: the `p − q + 1` points `{1}, …, {p − q + 1}` together with `q − 1` further copies of
  `{1}` form `p` members; their `q` copies of `{1}` meet, and `p − q + 1` points are needed.
- At least `p` members are needed: for `q ≥ 3`, `p − 1` disjoint points have the `(p, q)`
  property vacuously and need `p − 1 > p − q + 1` points.
- Nonempty members are needed: `{∅, ℝ, ℝ}` has the `(3, 2)` property and cannot be pierced.
- `q ≥ 2` is needed: two disjoint points have the `(1, 1)` property and need `2 > 1` points.

*Needs:* Mathlib `Set.Finite.isCompact_convexHull`, `convexHull_min`.

### 4.2 The `(p, q)` theorem

Prove `alon_kleitman`: for `d + 1 ≤ q ≤ p` there is `M` such that every finite family of nonempty
convex sets in `E` with the `(p, q)` property is pierced by at most `M` points.

(Alon–Kleitman, 1992, conjectured by Hadwiger and Debrunner; Bárány–Kalai, Theorem 2.6, p. 11;
Amenta–De Loera–Soberón, Theorem 2.58, p. 18, which names the fractional Helly theorem and weak
`ε`-nets as its two inputs. Proved here.) *Route.* Put `p' = d (p − 1) + 1`,
`β = 1/((d + 1) C(p', d + 1))` and `M = max (p − 1, M_{3.2}(β/2))`, where `M_{3.2}(ε)` is the
bound of 3.2. If the family has fewer than `p` members, one point in each member suffices.
Otherwise:

1. *Representative points.* For every set `J` of indices whose sets have a common point pick
   `z_J` in it; `P = {z_J}` is finite, and for every `x ∈ E` the point `z_J` with
   `J = {i | x ∈ C i}` lies in every member containing `x`.
2. *Weighted depth.* For every weight vector `y` (`y_i ≥ 0`, `∑ y_i = 1`) some `z ∈ P` has
   `∑_{z ∈ C i} y_i ≥ β`. For rational `y_i = m_i/N` with `N ≥ p'`, form the family that repeats
   `C i` `m_i` times (`N` members). Among any `p'` of its members either one set occurs `d + 1`
   times (and those copies meet, the sets being nonempty) or at least `p` distinct sets occur,
   and the `(p, q)` property gives `q ≥ d + 1` of them with a common point. Counting pairs
   (`p'`-set, meeting `(d + 1)`-subset) with `Finset.card_mul_eq_card_mul` and `Nat.choose_mul`
   shows that at least `C(N, d + 1)/C(p', d + 1)` of the `(d + 1)`-sets meet, and 2.3 with
   `α = 1/C(p', d + 1)` gives a point in at least `β N` members, that is
   `∑_{x ∈ C i} y_i ≥ β`; pass to the representative of step 1. For real `y`, take rational
   weight vectors `y^k` with `|y^k_i − y_i| ≤ 1/k`; the points `z_k ∈ P` they give satisfy
   `∑_{z_k ∈ C i} y_i ≥ β − |ι|/k`, and some `z ∈ P` occurs for infinitely many `k`.
3. *Minimax.* Let `Y ⊆ ι → ℝ` and `W ⊆ P → ℝ` be the convex hulls of the coordinate vectors
   `Pi.single i 1` and `Pi.single z 1`. They are compact (`Set.Finite.isCompact_convexHull`,
   `Set.finite_range`), convex (`convex_convexHull`) and contain the coordinate vectors
   (`subset_convexHull`), and their points have nonnegative coordinates with sum `1`
   (`convexHull_min`, that set being convex). The function
   `f(y, w) = ∑_i ∑_{z ∈ P ∩ C i} y_i w_z` is continuous and linear in each variable, so
   `Sion.exists_isSaddlePointOn` (with `ContinuousOn.lowerSemicontinuousOn`,
   `ContinuousOn.upperSemicontinuousOn`, `LinearMap.convexOn`, `LinearMap.concaveOn`,
   `ConvexOn.quasiconvexOn`, `ConcaveOn.quasiconcaveOn`) gives `a ∈ Y`, `b ∈ W` with
   `f(a, w) ≤ f(y, b)` for all `y ∈ Y`, `w ∈ W`. By step 2 with `y = a`, some coordinate vector
   `w` of `W` has `f(a, w) ≥ β`, so `f(y, b) ≥ β` for every `y ∈ Y`; for the coordinate vector
   `y` at `i`, `∑_{z ∈ P ∩ C i} b_z ≥ β` for every `i`.
4. *Net.* Choose `n ≥ 2|P|/β` and `X : Fin n → E` listing each `z ∈ P` exactly `⌊n b_z⌋` times
   and filling the remaining places with one point of `P`. Each `C i` contains at least
   `∑_{z ∈ P ∩ C i} (n b_z − 1) ≥ β n − |P| ≥ (β/2) n` of the points, so the net of 3.2 for
   `ε = β/2` pierces the family with at most `M_{3.2}(β/2)` points.

**Checks.**
- Nonempty members are needed: for `p ≥ 2`, a family with one member, the empty set, has the
  `(p, q)` property vacuously and cannot be pierced.
- `q ≥ d + 1` cannot be dropped: in `ℝ²`, `n` lines in general position have the `(2, 2)`
  property (every two meet) and need `⌈n/2⌉` points, since a point lies on at most two of them.

*Needs:* 2.3, 3.2; Mathlib `Finset.card_mul_eq_card_mul`, `Nat.choose_mul`,
`Set.Finite.isCompact_convexHull`, `Set.finite_range`, `convex_convexHull`, `subset_convexHull`,
`convexHull_min`, `Sion.exists_isSaddlePointOn`, `ContinuousOn.lowerSemicontinuousOn`,
`ContinuousOn.upperSemicontinuousOn`, `LinearMap.convexOn`, `LinearMap.concaveOn`,
`ConvexOn.quasiconvexOn`, `ConcaveOn.quasiconcaveOn`.

### Examples

- 4.1 is the case `d = 1` of the Hadwiger–Debrunner theorem; for `p = q = 2` it is Helly's theorem
  on the line for nonempty members (one point).

### Dependencies

4.1 uses Mathlib only; 4.2 uses 2.3 and 3.2.

## Scope and ownership

Already in the libraries, and not targets: Helly's theorem in its finite and compact forms
(`Convex.helly_theorem'`, `Convex.helly_theorem_compact`), Radon's theorem
(`Convex.radon_partition`), Carathéodory's theorem (`convexHull_eq_union`,
`eq_pos_convex_span_of_mem_convexHull`), separation theorems and Sion's minimax theorem (Mathlib).
ConvexAnalysisAndDuality cites these Mathlib theorems and treats separation and duality; it states
none of the theorems here.

Not treated here, because none of them lies on this roadmap's line from the colorful
Carathéodory theorem to the `(p, q)` theorem and each needs tools of its own: the sharp fractional
Helly constant `1 − (1 − α)^{1/(d+1)}` of Kalai and Eckhoff (it rests on the upper bound theorem
for nerves, Bárány–Kalai, Theorems 2.1–2.2, while 4.2 needs only some positive constant); the
Hadwiger–Debrunner theorem for `d ≥ 2` (Bárány–Kalai, Theorem 2.4; 4.1 is its case `d = 1`);
quantitative Helly theorems with volume or diameter and Steinitz's theorem on interior points; the
Boros–Füredi constant of the selection lemma (3.1 asks only for some positive constant); topological
and matroidal Helly theorems (they need homology of nerves); Kirchberger's theorem and
centerpoints; S-Helly numbers other than that of `ℤ^d`.

**Prior formalization.** Two public Lean developments prove the theorems of Layer 1 in other
shapes and at a lesser generality; they are credited here, and 1.1 and 1.2 stay targets.

- facebookresearch/atlas-lean (read at commit f99a5a5dc; its licence restricts use for
  developing machine-learning models). `MathlibExt/Geometry/Convex/ColorfulCaratheodory.lean`
  proves the colorful Carathéodory theorem at the origin, for finite sets in a finite-dimensional
  inner product space (`colorful_caratheodory_finrank`) and in `EuclideanSpace ℝ (Fin d)`
  (`colorful_caratheodory`), and for arbitrary sets in `EuclideanSpace ℝ (Fin d)`
  (`exists_colorful_mem_convexHull`); 1.1 states it for arbitrary sets and an arbitrary point of
  an arbitrary finite-dimensional inner product space, which the last of these gives only after a
  translation and a transfer along a linear isometry. `MathlibExt/Geometry/Convex/Tverberg.lean`
  proves Tverberg's theorem (`tverberg`) for exactly `(d + 1)(r − 1) + 1` points of
  `EuclideanSpace ℝ (Fin d)`; 1.2 allows more points and an arbitrary `E`. The same folder proves
  Kirchberger's theorem and Rado's centerpoint theorem, which are not treated here. The
  repository's `CSLibExt/Algorithms/Lean/Geometry/EpsilonNets.lean` defines `ε`-nets of range
  spaces, not the weak `ε`-nets of 3.2, and it has none of the theorems of Layers 2–4.
- math-proof/lemma (read at commit eb705e14d) carries copies of the same colorful Carathéodory,
  Tverberg, Kirchberger and centerpoint proofs, linked to the atlas-lean files, under
  `Lemma/Set/Convex/`.
- LeanPool/lean-pool (read at commit c948577d) defines, in
  `LeanPool/ErdosGinzburgZiv/EGZ/ConvexFlag/Helly.lean`, a Helly constant for integer points of
  the "convex flags" of an Erdős–Ginzburg–Ziv paper and states a Helly theorem for them; it is not
  the Doignon–Bell–Scarf theorem.

The statements and the one definition here are written for this roadmap on Mathlib's API.

## Exact supplier contracts

### From Mathlib

- `Convex.helly_theorem'` (`Mathlib/Analysis/Convex/Radon.lean`): for a finite-dimensional vector
  space over an ordered field and convex `F i` (`i ∈ s`, a `Finset`), if every `I ⊆ s` with at
  most `finrank + 1` elements has `⋂ i ∈ I, F i` nonempty, so does `⋂ i ∈ s, F i`.
- `convexHull_eq_union_convexHull_finite_subsets`, `convexHull_range_eq_exists_affineCombination`
  (`Mathlib/Analysis/Convex/Combination.lean`); `eq_pos_convex_span_of_mem_convexHull`
  (`Mathlib/Analysis/Convex/Caratheodory.lean`): a point of a convex hull is a positive convex
  combination of affinely independent points of the set.
- `convexHull_min`, `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`);
  `Set.Finite.isCompact_convexHull` (`Mathlib/Analysis/Convex/Topology.lean`).
- `norm_eq_iInf_iff_real_inner_le_zero`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean`): for convex `K` and `v ∈ K`, `v`
  is nearest to `u` iff `⟪u − v, w − v⟫ ≤ 0` on `K`.
- `IsCompact.exists_infDist_eq_dist`, `IsCompact.exists_isMinOn` (topology).
- `Submodule.finrank_orthogonal_span_singleton`, `AffineIndependent.card_le_finrank_succ`,
  `Submodule.finrank_mono`, `Module.finrank_pi_fintype`, `Module.finrank_prod`,
  `WithLp.linearEquiv`, `LinearEquiv.finrank_eq` (linear algebra).
- `geometric_hahn_banach_point_closed` (`Mathlib/Analysis/LocallyConvex/Separation.lean`): a point
  outside a closed convex set is strictly separated from it by a continuous linear functional.
- `Set.finite_Icc` (locally finite orders); `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`,
  `Finset.exists_subsuperset_card_eq`, `Finset.card_eq_sum_card_fiberwise`,
  `Finset.card_le_card_of_injOn`, `Finset.card_powersetCard`, `Finset.card_mul_eq_card_mul`;
  `Nat.choose_succ_right_eq`, `Nat.choose_mul`, `Nat.choose_le_choose`.
- `Sion.exists_isSaddlePointOn` (`Mathlib/Topology/Sion.lean`): for nonempty compact convex `X`,
  `Y` in topological vector spaces and `f : E → F → ℝ` lower semicontinuous and quasiconvex in the
  first variable on `X`, upper semicontinuous and quasiconcave in the second on `Y`, there are
  `a ∈ X`, `b ∈ Y` with `f a y ≤ f x b` for all `x ∈ X`, `y ∈ Y`. With
  `ContinuousOn.lowerSemicontinuousOn`, `ContinuousOn.upperSemicontinuousOn`,
  `ConvexOn.quasiconvexOn`, `ConcaveOn.quasiconcaveOn`.
- `LinearMap.convexOn`, `LinearMap.concaveOn` (a linear map is convex and concave on a convex
  set); `convex_convexHull`, `subset_convexHull`, `Set.finite_range`.

### From Tau Ceti

Nothing is used.

## References

- I. Bárány and G. Kalai, *Helly-type problems*, Bull. Amer. Math. Soc. 59 (2022), 471–502;
  arXiv:2108.08804v2. §1 (p. 1, colorful Carathéodory; p. 2, Tverberg and Sarkaria's proof),
  Theorems 2.1–2.2 (pp. 4–5), §2.5 (p. 9, Doignon), Theorems 2.4 and 2.6 (p. 11), §2.8 (p. 12,
  colorful Helly), Theorems 7.1 and 7.3 (pp. 32–33).
- N. Amenta, J. A. De Loera and P. Soberón, *Helly's theorem: new variations and applications*,
  in *Algebraic and Geometric Methods in Discrete Mathematics*, Contemp. Math. 685 (2017), 55–95;
  arXiv:1508.07606v2. Theorems 2.3 (p. 3), 2.12 (p. 5), 2.42 (p. 14), 2.58 (p. 18).
