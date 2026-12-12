# Roadmap: Pareto efficiency and scalarization

**Summary.** A multiobjective problem asks to minimize finitely many real objectives
`f_1, …, f_p` at once over a feasible set `S`, an arbitrary set with no structure. A feasible
point is efficient (Pareto optimal) if no feasible point is at least as good in every objective
and better in one, weakly efficient if no feasible point is better in every objective, and
properly efficient in Geoffrion's sense if it is efficient and every gain in one objective costs
a loss in another that is at least a fixed fraction of the gain. Scalarization replaces the
problem by one real problem whose minimizers are efficient points of the right kind. This
roadmap builds the notions and proves the classical scalarization theorems.

- *Weighted sums (Geoffrion).* A feasible minimizer of `∑ w_k f_k` with all `w_k > 0` is
  properly efficient. If the set `f(S) + ℝ^p_{≥0}` is convex, every properly efficient point is
  such a minimizer, and every weakly efficient point minimizes `∑ w_k f_k` for some nonnegative
  weights that are not all zero.
- *Benson's characterization.* With no convexity at all, a feasible point is properly efficient
  exactly when the closure of the set of nonnegative multiples of the vectors of
  `f(S) + ℝ^p_{≥0} − f(x)` meets the nonpositive orthant only at `0`.
- *Constraints and Chebyshev distance.* A point is efficient exactly when it minimizes each
  objective in turn with the others bounded by suitable levels (the ε-constraint method); it is
  weakly efficient exactly when it minimizes a weighted Chebyshev distance `max_k w_k (f_k − z_k)`
  for some positive weights, for any reference point `z` strictly below `f(x)` (with at least
  one objective).
- *Linear problems (Isermann).* For linear objectives on a polyhedron, every efficient point
  minimizes a weighted sum with positive weights, and so efficient and properly efficient points
  coincide.
- *First-order conditions.* At a locally weakly efficient point of a smoothly constrained problem
  in a finite-dimensional space, nonnegative multipliers, not all zero, make the weighted
  objective gradients and the constraint gradients sum to zero (Fritz John); under the
  Mangasarian–Fromovitz condition the objective weights sum to `1` (Kuhn–Tucker).

The roadmap consumes ConvexAnalysisAndDuality for Farkas' lemma (in the route of Isermann's
theorem) and NonlinearProgrammingOptimality for the scalar Fritz John theorem and the
Mangasarian–Fromovitz condition (in the first-order layer); the separation theorems come from
Mathlib. Pareto optimality of allocations in exchange economies and of fair divisions is a
different object and is not treated here.

Layer 1 sets up the notions, existence of efficient points and Benson's characterization.
Layer 2 is the weighted-sum theory, Layer 3 the ε-constraint and Chebyshev scalarizations,
Layer 4 Isermann's theorem, and Layer 5 the first-order conditions.

## Conventions

- `X` is a type, `S : Set X` the feasible set and `f : X → ι → ℝ` the objective map; `ι` is a
  finite type of objectives, possibly empty, with `p` elements. Every objective is minimized.
- `ι → ℝ` carries the componentwise order (`u ≤ v` iff `u k ≤ v k` for every `k`) and the product
  topology. `ℝ^ι_{≥0}` is `Set.Ici 0`, the nonnegative orthant; the nonpositive orthant is
  `Set.Iic 0`.
- Weights are vectors `w : ι → ℝ`, and the weighted sum at `y` is `w ⬝ᵥ f y = ∑ k, w k * f y k`.
  "Positive weights" means `0 < w k` for every `k`; "nonnegative weights, not all zero" means
  `0 ≤ w` and `w ≠ 0`.
- `IsMinOn φ S x` is Mathlib's: `φ x ≤ φ y` for every `y ∈ S`. It does not include `x ∈ S`, so
  every scalarization theorem states feasibility separately.
- In Layer 5, `E` is a finite-dimensional real normed space and the constraints are those of
  NonlinearProgrammingOptimality: inequality constraints `g i`, `i : ι`, and equality constraints
  `h j`, `j : κ`, with finite (possibly empty) index types; the objectives are then indexed by a
  finite type `ρ`. Derivatives are Mathlib's `fderiv`.

## Layer 1: efficient points

### 1.1 Efficiency and weak efficiency

Define `IsEfficient S f x`: `x ∈ S`, and every `y ∈ S` with `f y ≤ f x` has `f y = f x`.
Define `IsWeaklyEfficient S f x`: `x ∈ S`, and for every `y ∈ S` some objective `k` has
`f x k ≤ f y k`.

- If `ι` is nonempty, an efficient point is weakly efficient. If `ι` is empty, every feasible
  point is efficient and no point is weakly efficient (take `y = x`).
- With one objective both notions say that `x` is a feasible minimizer of `f`.

**Checks.**
- `S = {a, b, c}` with `f a = (1, 0)`, `f b = (0, 1)`, `f c = (1, 1)`: `a` and `b` are efficient,
  `c` is not (`f a ≤ f c`, `f a ≠ f c`), and `c` is weakly efficient (no point is below `(1, 1)`
  in both coordinates), so the two notions differ.

*Needs:* nothing. (Definitions.)

### 1.2 Proper efficiency

Define `IsProperlyEfficient S f x` (Geoffrion): `x` is efficient, and there is `M > 0` such that
for every `y ∈ S` and every objective `i` with `f y i < f x i` there is an objective `j` with
`f x j < f y j` and `(f x i − f y i) / (f y j − f x j) ≤ M`. The denominator is positive, so the
quotient is an honest ratio of gain to loss (Emmerich–Deutz, Definition 74; Geoffrion's
definition as recorded in Huong, §2).

Define `upperImage S f = f '' S + Set.Ici 0`, the set of vectors lying above some outcome, and
`IsBensonProperlyEfficient S f x`: `x ∈ S`, and the closure of
`Set.Ici 0 • (upperImage S f − {f x})` (all `t • v` with `t ≥ 0` and `v` in the translated upper
image) meets `Set.Iic 0` exactly in `{0}`.

- A properly efficient point is efficient, by definition.
- If `ι` is empty, proper efficiency and Benson's proper efficiency both reduce to `x ∈ S`.

**Checks.**
- `S = [−1, 0] ⊆ ℝ`, `f t = (t, t²)`. The point `0` is efficient (`f t ≤ (0, 0)` forces
  `t² ≤ 0`) but not properly efficient: at `y = −1/N` the only objective that gets worse is the
  second, and the ratio of gain to loss is `(1/N) / (1/N²) = N`, unbounded. Every `t < 0` in
  `S` is properly efficient (2.1 with `w = (2|t|, 1)`, under which `t` is the unique minimizer
  of `2|t| s + s²` on `[−1, 0]`).
- In the same example the vectors `N • (f(−1/N) − f 0) = (−1, 1/N)` lie in the cone of Benson's
  definition and tend to `(−1, 0)`, a nonzero point of the nonpositive orthant: `0` is not
  properly efficient in Benson's sense either, as 1.4 requires.

*Needs:* 1.1. (Definitions.)

### 1.3 Existence of efficient points

Prove `exists_isEfficient_le`: if `x ∈ S` and the set `f '' S ∩ Set.Iic (f x)` of outcomes
below `f x` is compact, there is an efficient `x'` with `f x' ≤ f x`. In particular a problem
with nonempty compact `f '' S` has an efficient point, and every outcome lies above an efficient
one (external stability).

Route. (Proved here.) The set `K = f '' S ∩ Set.Iic (f x)` contains `f x`, so it is nonempty;
the continuous function `v ↦ ∑ k, v k` attains its minimum on `K` at some `f x'` with `x' ∈ S`
and `f x' ≤ f x` (Mathlib `IsCompact.exists_isMinOn`). If `y ∈ S` and `f y ≤ f x'`, then
`f y ∈ K`, so `∑ k, f x' k ≤ ∑ k, f y k`; the terms `f x' k − f y k` are nonnegative with
nonpositive sum, hence all zero, and `f y = f x'`.

**Checks.**
- Compactness of `f '' S` gives the hypothesis, since `Set.Iic (f x)` is closed.
- Without compactness: `S = (0, 1]`, `f t = (t, t)`. Every `t` is dominated by `t/2`, so there
  is no efficient point; the set of outcomes below `f 1` is `{(t, t) : 0 < t ≤ 1}`, not closed.

*Needs:* Mathlib `IsCompact.exists_isMinOn`, `continuous_finsetSum`, `continuous_apply`; 1.1.

### 1.4 Benson's characterization

Prove `isProperlyEfficient_iff_isBensonProperlyEfficient`: for every feasible set and every
objective map with finitely many objectives, `IsProperlyEfficient S f x` holds exactly when
`IsBensonProperlyEfficient S f x` does. No convexity is assumed. (The equivalence is Benson's,
1979, Theorem 3.2, as cited in Huong, §1; Huong proves it, with no convexity, as the case
`ε = 0` of Propositions 3.1 and 3.2. The cone here is the set of nonnegative multiples of points
of the translated upper image, not the convex cone it generates: with that convex cone the
equivalence fails,
for `S = {a, b, c}`, `f a = (0, 0)`, `f b = (−2, 1)`, `f c = (1, −2)` and `x = a`, which is
properly efficient while `(f b − f a) + (f c − f a) = (−1, −1)`.)

Route. (Proved here.) Write `T = upperImage S f − {f x}` and `K` for the closure of
`Set.Ici 0 • T`. Since `0 = 0 • (f x − f x)`, `0 ∈ K`; so Benson's condition says no nonzero
`z ≤ 0` lies in `K`.

- *Geoffrion implies Benson.* Let `M` be Geoffrion's bound, and suppose `z ∈ K`, `z ≤ 0`,
  `z ≠ 0`; pick `i` with `z i < 0`. Write `z` as a limit of `t_n • (f y_n + c_n − f x)` with
  `t_n ≥ 0`, `y_n ∈ S`, `c_n ≥ 0`, and put `d_n = f y_n − f x`. For large `n` the `i`-th
  coordinate `t_n (d_n i + c_n i)` is below `z i / 2 < 0`, so `t_n > 0` and `d_n i < 0`.
  Geoffrion's condition gives `j_n` with `d_n j_n > 0` and `−d_n i ≤ M d_n j_n`; pass to a
  subsequence on which `j_n = j` is constant (`ι` is finite). Multiplying by `t_n` and using
  `c_n ≥ 0`, `−t_n (d_n i + c_n i) ≤ −t_n d_n i ≤ M t_n d_n j ≤ M t_n (d_n j + c_n j)`; in the
  limit `−z i ≤ M z j ≤ 0`, contradicting `z i < 0`.
- *Benson implies efficiency.* If `y ∈ S` has `f y ≤ f x` and `f y ≠ f x`, then
  `f y − f x = 1 • (f y + 0 − f x)` is a nonzero point of `K ∩ Set.Iic 0`.
- *Benson implies Geoffrion's bound.* Suppose no `M > 0` works. For each `n ≥ 1` there are
  `y_n ∈ S` and `i_n` with `f y_n i_n < f x i_n` such that every `j` with `d_n j > 0` (again
  `d_n = f y_n − f x`) has `−d_n i_n > n d_n j`. Pass to a subsequence with `i_n = i` constant.
  Put `t_n = 1 / (−d_n i) > 0` and let `z_n` be the vector with coordinates
  `max (t_n d_n k) (−1)`. Then `z_n − t_n d_n ≥ 0`, so
  `z_n = t_n • (f y_n + (z_n − t_n d_n) / t_n − f x)` lies in `Set.Ici 0 • T`. Its `i`-th
  coordinate is `−1`, coordinates with `d_n k ≤ 0` lie in `[−1, 0]`, and coordinates with
  `d_n k > 0` lie in `(0, 1/n)`. The `z_n` lie in the compact box `[−1, 1]^ι`; a limit point `z`
  lies in `K`, has `z ≤ 0` and `z i = −1`, contradicting Benson's condition.

**Checks.**
- One objective: both notions say that `x` is a feasible minimizer. For Benson's: if `x`
  minimizes, `T ⊆ Set.Ici 0`, so `K ⊆ Set.Ici 0` and `K ∩ Set.Iic 0 = {0}`; if some `y ∈ S` has
  `f y < f x`, `f y − f x` is a nonzero point of `K ∩ Set.Iic 0`.

*Needs:* Mathlib `mem_closure_iff_seq_limit` (points of the closure as limits of sequences),
`IsCompact.tendsto_subseq` (sequential compactness of the box) and
`Finite.exists_infinite_fiber` (constant subsequence); 1.2.

### Examples

- The three-point problem of 1.1 and the parabola problem of 1.2.

### Dependencies

1.1 → 1.2 → 1.3, 1.4. Mathlib's compactness API.

## Layer 2: weighted sums

### 2.1 Positive weights give properly efficient points

Prove `isProperlyEfficient_of_isMinOn`: if `x ∈ S`, all `w k > 0` and `x` minimizes
`y ↦ w ⬝ᵥ f y` on `S`, then `x` is properly efficient (the sufficiency half of Geoffrion's
weighted-sum theorem, 1968).

Route. (Proved here.) If `ι` is empty there is nothing to bound and efficiency is automatic.
Otherwise let `p` be the number of objectives and `M = p · max_j w j / min_i w i > 0`.
*Efficiency:* if `f y ≤ f x` with `f y ≠ f x`, then `w ⬝ᵥ f y < w ⬝ᵥ f x`. *Bound:* suppose
`y ∈ S`, `f y i < f x i`, and every `j` with `f x j < f y j` has
`(f x i − f y i) / (f y j − f x j) > M`. Put `a = f x i − f y i > 0` and `d = f y − f x`. Then
`w ⬝ᵥ d ≤ −w i · a + ∑_{j ≠ i, d j > 0} w j d j`, and each such `d j < a / M`, so
`w ⬝ᵥ d < −w i · a + (p − 1) · max w · a / M ≤ −w i · a + ((p − 1)/p) · w i · a ≤ 0`
(if no `j` has `d j > 0`, already `w ⬝ᵥ d ≤ −w i · a < 0`). This contradicts minimality.

**Checks.**
- On random finite problems with up to four objectives and integer data, a minimizer of a
  positive weighted sum satisfies Geoffrion's condition with `M = p · max w / min w`.
- Weights with a zero entry do not suffice: `S = {a, b}`, `f a = (0, 0)`, `f b = (0, −1)`,
  `w = (1, 0)`. Both points minimize `w ⬝ᵥ f`, but `a` is not efficient.

*Needs:* 1.2.

### 2.2 Geoffrion's characterization of proper efficiency

Prove `isProperlyEfficient_iff_exists_pos_isMinOn`: if `upperImage S f` is convex, `x` is
properly efficient exactly when `x ∈ S` and `x` minimizes `w ⬝ᵥ f` on `S` for some positive
weights (Geoffrion, 1968, for a convex feasible set and convex objectives; Emmerich–Deutz,
Theorem 75, state the "only if" half without proof when the set of efficient outcomes plus the
orthant is convex). The upper image is convex when `f '' S` is convex, and when `S` is a convex
subset of a real vector space and each `f · k` is convex on `S`.

Route. (Proved here.) "If" is 2.1. "Only if": if `ι` is empty any `w` works. Otherwise by 1.4
`x` is Benson properly efficient. The set `T = upperImage S f − {f x}` is convex and contains `0`,
so `Set.Ici 0 • T` is convex (a combination `a t₁ v₁ + b t₂ v₂` equals `s • u` with
`s = a t₁ + b t₂` and `u` a convex combination of `v₁, v₂`, or is `0` when `s = 0`), and so is
its closure `K` (Mathlib `Convex.closure`). The convex hull `D` of the finitely many vectors
`−Pi.single k 1` is convex and compact (Mathlib `convex_convexHull`,
`Set.Finite.isCompact_convexHull`), and it is disjoint from `K` because its points are `≤ 0`
with coordinate sum `−1`, hence nonzero. Separation of a compact convex set
from a closed convex one (Mathlib `geometric_hahn_banach_compact_closed`) gives a continuous linear
`φ` and `u < v` with `φ < u` on `D` and `φ > v` on `K`. From `0 ∈ K`, `v < 0`; since `K` is
closed under multiplication by `t > 0`, `φ ≥ 0` on `K`. Put `w k = φ (Pi.single k 1)`; then
`φ (−Pi.single k 1) < u < 0` gives `w k > 0`, and `φ c = w ⬝ᵥ c` (Mathlib
`LinearMap.pi_apply_eq_sum_univ`). For `y ∈ S`, `f y − f x ∈ K`, so `w ⬝ᵥ f y ≥ w ⬝ᵥ f x`.

**Checks.**
- The parabola problem of 1.2 has a convex upper image (the region above the convex function
  equal to `a²` on `[−1, 0]` and `0` on `[0, ∞)`, for `a ≥ −1`). Its point `0` is not properly
  efficient, and indeed no positive weights make it a minimizer: `w 0 · s + w 1 · s²` is smallest
  on `[−1, 0]` at `s = max(−1, −w 0 / (2 w 1)) < 0`.
- Convexity is needed: `S = {a, b, c}`, `f a = (1, 0)`, `f b = (0, 1)`, `f c = (3/5, 3/5)`. All
  three points are properly efficient (finite problem), but `c` minimizes no positive weighted
  sum, since `(3/5)(w 0 + w 1) > min(w 0, w 1)`.

*Needs:* Mathlib `Convex.closure`, `convex_convexHull`, `Set.Finite.isCompact_convexHull`,
`geometric_hahn_banach_compact_closed`, `LinearMap.pi_apply_eq_sum_univ`; 1.4, 2.1.

### 2.3 Weak efficiency and nonnegative weights

Prove `isWeaklyEfficient_iff_exists_nonneg_isMinOn`: if `upperImage S f` is convex, `x` is
weakly efficient exactly when `x ∈ S` and `x` minimizes `w ⬝ᵥ f` on `S` for some nonnegative
weights that are not all zero (the weak-efficiency half of Geoffrion's weighted-sum theorem,
1968, there for a convex feasible set and convex objectives).

Route. (Proved here.) If `ι` is empty both sides are false (no point is weakly efficient, and
`w ≠ 0` is impossible). "If": were `f y k < f x k` for all `k`, then `w ⬝ᵥ f y < w ⬝ᵥ f x`,
since every term is at most and some term with `w k > 0` is below. "Only if": the open convex
set `O = {c | ∀ k, c k < 0}` is disjoint from the convex set `T = upperImage S f − {f x}` (a
common point gives `y ∈ S` with `f y < f x` in every coordinate). Mathlib
`geometric_hahn_banach_open` gives a continuous linear `φ` and `u` with `φ < u` on `O` and
`φ ≥ u` on `T`. As `0 ∈ T`, `u ≤ 0`; as `O` is closed under multiplication by `t > 0` and
`t φ c → 0`, `u ≥ 0`. So `u = 0`. With `w k = φ (Pi.single k 1)` and `φ c = w ⬝ᵥ c`: testing `φ`
at `−Pi.single k 1 − ε • 1` for all `ε > 0` gives `w k ≥ 0`, testing at `−1` gives `w ≠ 0`, and
`φ ≥ 0` on `T` says that `x` minimizes `w ⬝ᵥ f`.

**Checks.**
- In the parabola problem, `0` minimizes `s²` (weights `(0, 1)`) and is weakly efficient.

*Needs:* Mathlib `geometric_hahn_banach_open`, `LinearMap.pi_apply_eq_sum_univ`; 1.1, 1.2.

### Examples

- The three-point problem `{(1, 0), (0, 1), (3/5, 3/5)}` separates efficiency from supported
  efficiency; the parabola problem separates efficiency from proper efficiency.

### Dependencies

2.1 needs 1.2; 2.2 needs 1.4 and 2.1; 2.3 needs 1.1 and 1.2. Mathlib's separation theorems.

## Layer 3: constraint and Chebyshev scalarizations

### 3.1 The ε-constraint method

Prove `isEfficient_iff_exists_forall_isMinOn`: `x` is efficient exactly when `x ∈ S` and there
is a bound vector `ε` such that, for every objective `l`, `x` satisfies `f x k ≤ ε k` for all
`k ≠ l` and minimizes `f · l` on `{y ∈ S | ∀ k ≠ l, f y k ≤ ε k}` (the ε-constraint
characterization of Chankong and Haimes, 1983).

Route. (Proved here.) "Only if": take `ε = f x`. If `y` is feasible for the `l`-th problem and
`f y l < f x l`, then `f y ≤ f x` and `f y ≠ f x`, against efficiency. "If": let `y ∈ S` with
`f y ≤ f x`. For each `l`, `y` satisfies the `l`-th constraints, because `f y k ≤ f x k ≤ ε k`;
so `f x l ≤ f y l`, and with `f y l ≤ f x l` this gives `f y l = f x l`.

**Checks.**
- On random finite problems with up to four objectives, efficiency agrees with minimality of
  every `f · l` on its constraint set with `ε = f x`.
- A single constrained problem only gives weak efficiency: `S = {a, b}`, `f a = (0, 0)`,
  `f b = (0, −1)`, `l` the first objective, `ε = (0, 5)`. Then `a` minimizes the first objective
  subject to `f y 1 ≤ 5` but is not efficient; it fails the problem for the second objective.

*Needs:* 1.1.

### 3.2 The Chebyshev scalarization

Define `chebyshevValue w z f y = max_k w k * (f y k − z k)` (for nonempty `ι`, a maximum over
`Finset.univ`). Prove `isWeaklyEfficient_iff_exists_pos_isMinOn_chebyshevValue`: if `ι` is
nonempty and the reference point `z` satisfies `z k < f x k` for every `k`, then `x` is weakly
efficient exactly when `x ∈ S` and `x` minimizes `chebyshevValue w z f` on `S` for some positive
weights. Emmerich–Deutz, §5.4 (after Lemma 76), state without proof that every efficient
outcome minimizes a weighted Chebyshev distance to a reference point below all outcomes.

Route. (Proved here.) "If": if `y ∈ S` had `f y k < f x k` for every `k`, every term
`w k * (f y k − z k)` would be below the corresponding term at `x`, so the maximum at `y` would
be below the maximum at `x`. "Only if": take `w k = 1 / (f x k − z k) > 0`. Every term at `x`
equals `1`, so `chebyshevValue w z f x = 1`. If `y ∈ S` had value below `1`, then
`f y k − z k < f x k − z k` for every `k`, contradicting weak efficiency.

**Checks.**
- The three-point problem of 2.2 with `z = (0, 0)`: the weights are `(5/3, 5/3)`, the values are
  `5/3` at `(1, 0)` and `(0, 1)` and `1` at `(3/5, 3/5)`, so the point that no weighted sum
  reaches is a Chebyshev minimizer.
- On random finite problems with up to four objectives, weak efficiency agrees with minimality of
  the Chebyshev value for these weights, and every minimizer for positive weights is weakly
  efficient.
- Minimizers need not be efficient: `S = {a, b}`, `f a = (1, 1/2)`, `f b = (1, 0)`,
  `z = (−1, −1)`, `w = (1, 1)`. Both points have value `2`, and `a` is weakly efficient but not
  efficient.

*Needs:* 1.1.

### Examples

- The three-point problem shows the Chebyshev scalarization reaching an efficient point that no
  weighted sum reaches.

### Dependencies

3.1 and 3.2 need 1.1 only.

## Layer 4: linear problems

### 4.1 Positive weights for linear problems

Let `A : Matrix m n ℝ`, `b : m → ℝ` and `C : Matrix ι n ℝ`, with `m`, `n`, `ι` finite, and
consider the objective `y ↦ C *ᵥ y` on the polyhedron `P = {y | A *ᵥ y ≤ b}`. Prove
`isEfficient_iff_exists_pos_isMinOn_of_linear`: `x` is efficient exactly when `A *ᵥ x ≤ b` and
`x` minimizes `y ↦ w ⬝ᵥ (C *ᵥ y)` on `P` for some positive weights. (This is the step from
which Isermann's theorem 4.2 follows.)

Route. (Proved here.) "If" is the efficiency part of 2.1. "Only if": let `I` be the set of rows
active at `x` (`(A *ᵥ x) r = b r`) and `A_I`, `b_I` the corresponding rows. No `d` has
`A_I d ≤ 0`, `C d ≤ 0` and `∑ k, (C d) k < 0`: otherwise `x + t d ∈ P` for small `t > 0` (the
inactive rows have slack, and there are finitely many), and `C (x + t d) ≤ C x` with
`C (x + t d) ≠ C x`. Apply Farkas' lemma (ConvexAnalysisAndDuality 1.4) to the matrix
`−Mᵀ`, where `M` stacks the rows of `A_I` over the rows of `C`, and to the vector `Cᵀ 1`: the
alternative system is exactly the one just excluded, so there are `u ≥ 0` (indexed by `I`) and
`v ≥ 0` (indexed by `ι`) with `A_Iᵀ u + Cᵀ v = −Cᵀ 1`. Put `w = 1 + v`, so `w k ≥ 1 > 0` and
`Cᵀ w = −A_Iᵀ u`. For `y ∈ P`,
`w ⬝ᵥ C y = −u ⬝ᵥ A_I y ≥ −u ⬝ᵥ b_I = −u ⬝ᵥ A_I x = w ⬝ᵥ C x`.

**Checks.**
- `P = {y ∈ ℝ² | y ≥ 0, y 0 + y 1 ≥ 1}` (rows `−y 0 ≤ 0`, `−y 1 ≤ 0`, `−y 0 − y 1 ≤ −1`), `C`
  the identity. The efficient points are the segment `y 0 + y 1 = 1`, `y ≥ 0`; each minimizes
  `y 0 + y 1` on `P` (value `1`), so `w = (1, 1)` serves all of them. The point `(2, 0)` is
  feasible and dominated by `(1, 0)`.

*Needs:* ConvexAnalysisAndDuality 1.4 (`exists_nonneg_mulVec_eq_iff`); 2.1.

### 4.2 Efficient equals properly efficient

Prove `isEfficient_iff_isProperlyEfficient_of_linear`: for linear objectives on a polyhedron,
as in 4.1, a point is efficient exactly when it is properly efficient (Isermann 1974, as cited
in Huong, §1; Huong proves the equivalence of efficiency and Benson's proper efficiency for
linear problems as Theorem 5.1, by polyhedrality of the upper image).

Route. (Proved here.) Proper efficiency includes efficiency. Conversely 4.1 gives positive
weights for which `x` is a feasible minimizer, and 2.1 makes `x` properly efficient.

**Checks.**
- The parabola problem of 1.2 is not linear and has an efficient point that is not properly
  efficient, so linearity is used.

*Needs:* 2.1, 4.1.

### Examples

- The segment problem of 4.1.

### Dependencies

4.1 needs 2.1 and ConvexAnalysisAndDuality 1.4; 4.2 needs 2.1 and 4.1.

## Layer 5: first-order conditions

### 5.1 The Fritz John conditions

Use NonlinearProgrammingOptimality's feasible set and Mangasarian–Fromovitz condition, copied
verbatim as `feasibleSet` and `MFCQ`: `feasibleSet g h` is
`{x | (∀ i, g i x ≤ 0) ∧ ∀ j, h j x = 0}`. Let `f : E → ρ → ℝ` be the objectives. Prove
`exists_fritzJohn_of_isWeaklyEfficient`: suppose some neighbourhood `N` of `x` makes `x` weakly
efficient on `feasibleSet g h ∩ N`, every `f · k` is differentiable at `x`, every active `g i`
is differentiable at `x`, every `g i` is continuous at `x`, and every `h j` is strictly
differentiable at `x`. Then there are `w ≥ 0`, `μ ≥ 0` and `ν`, not all zero, with `μ i g i x = 0`
for every `i` and
`∑ k, w k • f_k'(x) + ∑ i, μ i • g i'(x) + ∑ j, ν j • h j'(x) = 0`
(Emmerich–Deutz, Theorem 71, state a version for locally efficient points with inequality
constraints, without proof).

Route. (Proved here.) On `E × ℝ` minimize `F (y, t) = t` subject to the inequality constraints
`G (inl k) (y, t) = f y k − f x k − t` for `k : ρ`, `G (inr i) (y, t) = g i y` for `i : ι`,
and the equality constraints `H j (y, t) = h j y`. The point `(x, 0)` is feasible, and it is a
local minimizer on the feasible set: on the neighbourhood `N ×ˢ univ`, a feasible `(y, t)` with
`t < 0` would give `y ∈ feasibleSet g h ∩ N` with `f y k < f x k` for every `k`. The hypotheses of
NonlinearProgrammingOptimality 2.2 (the Fritz John theorem) hold at `(x, 0)`: `F` and each
`G (inl k)` are differentiable, the active `G (inr i)` are differentiable, all `G` are continuous,
and `H j = h j ∘ Prod.fst` is strictly differentiable with derivative `h j'(x) ∘ fst`. It gives
`μ₀ ≥ 0`, `μ' ≥ 0` on `ρ ⊕ ι` and `ν`, not all zero, with complementary slackness and a vanishing
combination of derivatives. Evaluated at `(0, 1)` the combination gives
`μ₀ = ∑ k, μ' (inl k)`; evaluated at `(d, 0)` it gives the stated identity at `d`, with
`w = μ' ∘ inl` and `μ = μ' ∘ inr` (a multiplier of an inactive `g i` vanishes by complementary
slackness, so its derivative term is `0`). If `w`, `μ`, `ν` were all zero, `μ₀` would be zero too.

**Checks.**
- `E = ℝ`, no constraints, `f y = (y, −y)`: every point is weakly efficient, and `w = (1, 1)`
  satisfies `w 0 · 1 + w 1 · (−1) = 0`.
- `E = ℝ`, one constraint `g y = y² ≤ 0` (feasible set `{0}`), `f y = (y, y)`: the point `0` is
  efficient; the multipliers `w = 0`, `μ = 1` satisfy the conditions, since `g'(0) = 0`, and no
  multipliers with `w ≠ 0` do, since `w 0 + w 1 = 0` forces `w = 0`.

*Needs:* NonlinearProgrammingOptimality 1.1 (`feasibleSet`) and 2.2 (`exists_fritzJohn`);
Mathlib `HasStrictFDerivAt.comp`, `hasStrictFDerivAt_fst`, `HasFDerivAt.comp`, `hasFDerivAt_fst`,
`hasFDerivAt_snd`, `HasFDerivAt.fderiv`; 1.1.

### 5.2 The Kuhn–Tucker conditions under MFCQ

Prove `exists_kuhnTucker_of_isWeaklyEfficient_of_mfcq`: under the hypotheses of 5.1 and
`MFCQ g h x`, the multipliers can be chosen with `w ≥ 0` and `∑ k, w k = 1`, together with
`μ ≥ 0`, complementary slackness and the same vanishing combination.

Route. (Proved here.) Take the multipliers of 5.1. If `w = 0`, then `(μ, ν) ≠ 0`. The point `x`
is feasible, so an inactive `g i` has `g i x < 0` and `μ i = 0`. Apply the combination to the
direction `d` of the Mangasarian–Fromovitz condition: `h j'(x) d = 0` for every `j`, so
`∑ μ i g i'(x) d = 0` over active `i`, a sum of terms `≤ 0`; each term is `0`, and
`g i'(x) d < 0` gives `μ i = 0`. Then `∑ j, ν j • h j'(x) = 0`, and linear independence gives
`ν = 0`, a contradiction. So `∑ k, w k > 0`; divide `w`, `μ`, `ν` by it.

**Checks.**
- The constraint `y² ≤ 0` of 5.1 fails MFCQ (`g'(0) = 0`, so no `d` has `g'(0) d < 0`), and the
  conclusion of 5.2 fails there: so the qualification cannot be dropped.

*Needs:* NonlinearProgrammingOptimality 1.2 (`MFCQ`); 5.1.

### Examples

- The two one-dimensional problems of 5.1.

### Dependencies

5.1 needs 1.1 and NonlinearProgrammingOptimality 1.1, 2.2; 5.2 needs 5.1 and
NonlinearProgrammingOptimality 1.2.

## Scope and ownership

**Owned here.** Efficiency, weak efficiency, Geoffrion's and Benson's proper efficiency and the
upper image (1.1, 1.2); existence of efficient points (1.3); Benson's characterization (1.4);
the weighted-sum theorems (Layer 2); the ε-constraint and Chebyshev characterizations (Layer 3);
Isermann's theorem (Layer 4); the multiobjective Fritz John and Kuhn–Tucker conditions
(Layer 5).

**Used from other roadmaps.** ConvexAnalysisAndDuality: Farkas' lemma (1.4) in the route of 4.1.
NonlinearProgrammingOptimality: the feasible set (1.1) and the Mangasarian–Fromovitz condition
(1.2), copied verbatim, and the Fritz John theorem (2.2) in the route of 5.1; its Gould–Tolle,
Gauvin and second-order theory is not restated, and multiobjective analogues of it are not
treated here.

**Other Pareto notions.** Pareto optimality of allocations in an exchange economy (with the
welfare theorems), Pareto optimality of allocations of indivisible goods and the Pareto axiom
of bargaining solutions are not treated here. Those are statements about allocations and
utility profiles, not about a feasible set and an objective map. A reader can obtain a
utility-possibility version of 2.3 by applying it to the negated utilities.

**Carriers.** Objectives are real-valued with a finite index type and the componentwise order.
Orders given by a general closed convex cone (vector optimization in the sense of Benson and
Jahn) are not treated. Isermann's theorem is stated over `ℝ`, as in its source and in the
Farkas lemma of ConvexAnalysisAndDuality, and with the real-valued objectives of Layer 1; its
route uses only ordered-field arithmetic besides Farkas' lemma.

**Not treated.** The density theorem (the properly efficient outcomes are dense in the efficient
outcomes when the upper image is closed and convex); connectedness of the efficient set;
the hybrid method; set-valued and approximate (ε-) efficiency; sufficient first-order conditions
under convexity; second-order conditions; algorithms that compute efficient sets.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0)
proves, without `sorry`, in `PaperLib/Optimization/Multiobjective/`, versions of most targets here:
in `Basic.lean`, `Multiobjective.IsEfficient`, `Multiobjective.IsWeaklyEfficient` and the
weighted-sum sufficiency lemmas (`Multiobjective.isEfficient_of_isMinOn_weightedObj`,
`Multiobjective.isWeaklyEfficient_of_isMinOn_weightedObj`); in `ProperEfficiency.lean`,
`Multiobjective.upperImage`, `Multiobjective.IsGeoffrionProperlyEfficient` (product form of the
trade-off bound), `Multiobjective.IsBensonProperlyEfficient` (through its `projectedCone`), 1.4 as
`Multiobjective.isGeoffrionProperlyEfficient_iff_isBensonProperlyEfficient`, 2.1 as
`Multiobjective.isGeoffrionProperlyEfficient_of_isMinOn_weightedObj`, and 2.2 and 2.3 for a convex
`S` with convex objectives as
`Multiobjective.isGeoffrionProperlyEfficient_iff_exists_pos_weights_isMinOn` and
`Multiobjective.isWeaklyEfficient_iff_exists_nonneg_sum_one_isMinOn` (with weights summing to
`1`); in `EpsilonConstraint.lean`,
3.1 with `ε = f x` as `Multiobjective.isEfficient_iff_forall_isMinOn_epsilonConstraintSet`; in
`ExternalStability.lean`, 1.3 for compact `S` and continuous objectives as
`Multiobjective.exists_isEfficient_le_of_isCompact`; in `LocalCriticality.lean`, 3.2 for the
Chebyshev value with absolute values `max_k w k * |f y k − z k|` and a reference point strictly
below every outcome as
`Multiobjective.isWeaklyEfficient_iff_exists_pos_weights_isMinOn_chebyshevObj`; in
`WeightedConstraint.lean`, a weighted-constraint form of 3.2
(`Multiobjective.isWeaklyEfficient_iff_exists_posSimplexSet_shiftedObj`); in
`Linear/Scalarization.lean`, 4.1 over any linearly ordered field as
`Multiobjective.isEfficient_matrixPolyhedron_iff_exists_pos_weights` and 4.2 over `ℝ` as
`Multiobjective.isGeoffrionProperlyEfficient_iff_isEfficient_matrixPolyhedron`; in
`KuhnTucker.lean`, Kuhn–Tucker conditions for inequality constraints in a real normed space under
the Abadie or the Kuhn–Tucker constraint qualification
(`Multiobjective.exists_isKuhnTuckerTriple_of_isLocallyWeaklyEfficient_hasAbadieCQ`,
`Multiobjective.exists_isKuhnTuckerTriple_of_isLocallyWeaklyEfficient_hasKuhnTuckerCQ`). A second
definition of Geoffrion's proper efficiency, `geoffrionProperSet`, is in
`PaperLib/Analysis/Convex/IsLinearVectorOptProblem/Basic.lean`. Not there: 2.2 and 2.3 under
convexity of the upper image alone, 3.2 without absolute values for a reference point below
`f x` only, the Fritz John conditions of 5.1 with equality constraints, and 5.2 under MFCQ. That
library is not a dependency of Tau Ceti; this roadmap restates for Tau Ceti results that PaperLib
has in Lean.
LeanEconomics/LeanMicroeconomics (commit `d1886941`, Apache-2.0),
`Volume1/08_SocialChoiceEfficiency/SocialChoiceEfficiency/ParetoSeparation.lean`, proves the
"only if" half of 2.3 in maximization form for a convex, downward-closed set of utility vectors
(`Kreps.SocialChoiceEfficiency.weak_frontier_support`, and
`Kreps.SocialChoiceEfficiency.proposition_16_E_2_ii` for Pareto-optimal vectors) and the
maximization form of the efficiency part of 2.1 (`Kreps.SocialChoiceEfficiency.proposition_16_E_2_i`).

**Relation to PaperLib.** Efficiency here is "every feasible point at least as good is equally
good", which is PaperLib's "no feasible point is strictly better in the product order" by
antisymmetry; Geoffrion's bound is written as a ratio, as in the sources, where PaperLib
multiplies out; Benson's cone is the closure of the pointwise product `Set.Ici 0 • T`, where
PaperLib takes the closure of a set-builder cone. Weighted sums are written as `w ⬝ᵥ f y` with
no auxiliary definition. The convexity hypothesis of Layer 2 is convexity of the upper image,
which is weaker than PaperLib's convexity of `S` and of every objective and needs no vector space
structure on `X`. The Chebyshev value of 3.2 has no absolute values, which lets the reference
point lie above some outcomes; PaperLib's has them and asks for a point below every outcome.
Existence (1.3) asks for a compact lower section, where PaperLib asks for a compact `S` and
continuous objectives. The names `IsEfficient`, `IsWeaklyEfficient`, `upperImage` and
`IsBensonProperlyEfficient` are the standard ones and coincide with PaperLib's names in its
`Multiobjective` namespace; the bodies differ as described.

## Exact supplier contracts

### From Mathlib

- `IsCompact.exists_isMinOn` (`Mathlib/Topology/Order/Compact.lean`): a function continuous on a
  nonempty compact set attains its minimum there.
- `continuous_finsetSum` and `continuous_apply`: a finite sum of continuous functions, and a
  coordinate projection, are continuous.
- `mem_closure_iff_seq_limit` (`Mathlib/Topology/Sequences.lean`): in a Fréchet–Urysohn space
  (such as `ι → ℝ`) the closure of a set consists of the limits of its sequences.
- `IsCompact.tendsto_subseq` (`Mathlib/Topology/Sequences.lean`): a sequence in a compact set of
  a first-countable space has a convergent subsequence with limit in the set.
- `Finite.exists_infinite_fiber` (`Mathlib/Data/Fintype/Pigeonhole.lean`): a map from an
  infinite type to a finite one has an infinite fiber.
- `Convex.closure` (`Mathlib/Analysis/Convex/Topology.lean`): the closure of a convex set is
  convex.
- `convex_convexHull` (`Mathlib/Analysis/Convex/Hull.lean`) and `Set.Finite.isCompact_convexHull`
  (`Mathlib/Analysis/Convex/Topology.lean`): the convex hull of a finite set is convex and
  compact.
- `geometric_hahn_banach_open` (`Mathlib/Analysis/LocallyConvex/Separation.lean`): an open convex
  set and a disjoint convex set are separated by a continuous linear functional, strictly on the
  open side.
- `geometric_hahn_banach_compact_closed` (same file): a compact convex set and a disjoint closed
  convex set in a locally convex space are strictly separated.
- `LinearMap.pi_apply_eq_sum_univ` (`Mathlib/LinearAlgebra/Pi.lean`): a linear map on `ι → R`
  with `ι` finite is determined by its values on the basis vectors.
- `HasStrictFDerivAt.comp` (`Mathlib/Analysis/Calculus/FDeriv/Comp.lean`): the chain rule for
  strict derivatives; `HasFDerivAt.comp`, the chain rule; `hasStrictFDerivAt_fst`,
  `hasFDerivAt_fst`, `hasFDerivAt_snd`: the projections of `E × ℝ` are their own derivatives;
  `HasFDerivAt.fderiv`: `fderiv` equals a derivative that exists.

### From Tau Ceti

Nothing is used.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- 1.4 `exists_nonneg_mulVec_eq_iff` (Farkas' lemma): for `A : Matrix m n ℝ` and `b : m → ℝ`
  with `m`, `n` finite, `A x = b` has a solution `x ≥ 0` exactly when no `y` has `Aᵀ y ≥ 0` and
  `b ⬝ᵥ y < 0`.

### From TauCetiRoadmap.NonlinearProgrammingOptimality

- 1.1 `feasibleSet` and 1.2 `MFCQ`: copied verbatim, with the same binders (finite-dimensional
  real normed space `E`, finite index types `ι`, `κ`).
- 2.2 `exists_fritzJohn`: at a feasible local minimizer of `f` on `feasibleSet g h`, with `f`
  differentiable, the active `g i` differentiable, all `g i` continuous and all `h j` strictly
  differentiable at the point, there are `μ₀ ≥ 0`, `μ ≥ 0`, `ν`, not all zero, with complementary
  slackness and `μ₀ • f'(x) + ∑ i, μ i • g i'(x) + ∑ j, ν j • h j'(x) = 0`.

## References

- H. P. Benson, *An improved definition of proper efficiency for vector maximization with respect
  to cones*, J. Math. Anal. Appl. 71 (1979), 232–241. Theorem 3.2 (the characterization of 1.4).
- V. Chankong and Y. Y. Haimes, *Multiobjective Decision Making: Theory and Methodology*,
  North-Holland, 1983.
- M. Emmerich and A. Deutz, *Multicriteria Optimization and Decision Making: Principles,
  Algorithms and Case Studies*, lecture notes, arXiv:2407.00359v1 (2024): Definition 74,
  Theorems 71 and 75, §5.4 (the paragraph after Lemma 76).
- A. M. Geoffrion, *Proper efficiency and the theory of vector maximization*, J. Math. Anal.
  Appl. 22 (1968), 618–630.
- N. T. T. Huong, *Approximate proper efficiency in vector optimization via Benson's approach*,
  arXiv:2312.01428v1 (2023): §1–2, Propositions 3.1 and 3.2 and Theorem 3.3 (with `ε = 0`),
  Theorem 5.1.
- H. Isermann, *Proper efficiency and the linear vector maximum problem*, Oper. Res. 22 (1974),
  189–191.
