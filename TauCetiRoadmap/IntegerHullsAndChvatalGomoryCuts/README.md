# Roadmap: integer hulls and Chvátal–Gomory cuts

**Summary.** An integer program asks for the best integral point of a polyhedron. Its convex
relaxation is the *integer hull*, the convex hull of those integral points. This roadmap builds the
polyhedral theory of integer hulls for polyhedra `{x | A x ≤ b}` with integer `A` and `b` (every
rational system becomes one after scaling each row by a positive integer), in `n → ℝ` for a finite
index type `n`.

The main results are these.

- *The integer hull theorem.* The integer hull of such a polyhedron is again cut out by finitely
  many integer inequalities; when it is nonempty it has the same recession directions as the
  polyhedron. An integer program whose objective is bounded above on the polyhedron and which has a
  feasible integral point attains its optimum. Rationality matters: the integer hull of the cone
  `0 ≤ x₁ ≤ √2 x₀` in the plane is not closed.
- *The integer Farkas lemma.* A rational system `A x = b` has an integer solution exactly when
  `y b` is an integer for every rational `y` with `y A` integral.
- *Chvátal–Gomory closures.* Rounding down every valid inequality with integer coefficients gives
  the Chvátal closure. For a polyhedron of an integer system it is again such a polyhedron, it
  commutes with taking faces cut out by valid integer inequalities, and for a bounded polyhedron
  finitely many rounds reach the integer hull. The number of rounds is not bounded in terms of
  the dimension: the triangle with vertices `(0, 0)`, `(0, 1)`, `(k, 1/2)` needs at least `k`.
- *Integrality from duality.* If every integer linear function that attains its maximum on a
  rational polyhedron has an integer maximum, every vertex is integral; consequently a totally
  dual integral system with integral right-hand side has integral vertices.

Supporting results are Farkas' lemma for valid inequalities, the Minkowski–Weyl theorem with
rational data in both directions, and the uniqueness of the minimal Hilbert basis of a pointed
rational cone.

The roadmap builds on IntegerPolyhedraAndTotalUnimodularity (its vertex criterion and its
conventions for integral vectors and vertices) and on ConvexAnalysisAndDuality (Farkas' lemma).
From the pinned Tau Ceti library it uses the Hermite normal form, Gordan's lemma on finitely
generated monoids of lattice points, and Gordan's theorem of the alternative.

Layer 1 treats rational polyhedra and cones and the integer Farkas lemma, Layer 2 integer hulls,
Layer 3 Chvátal–Gomory closures, and Layer 4 integrality through optimal values.

## Conventions

- **Systems and polyhedra.** `m` and `n` are finite types. For `A : Matrix m n ℤ` and `b : m → ℤ`,
  `intPolyhedron A b` is `{x : n → ℝ | A x ≤ b}` with `A x = A.map ((↑) : ℤ → ℝ) *ᵥ x` and the
  coordinatewise order. With no rows it is all of `n → ℝ`. Layer 4 uses rational systems
  `A : Matrix m n ℚ`, `b : m → ℚ` with the polyhedron `{x | A.map ((↑) : ℚ → ℝ) *ᵥ x ≤ b}`,
  written out in each statement. A row `c` acts as `∑ j, (c j : ℝ) * x j`.
- **Integrality and vertices.** As in IntegerPolyhedraAndTotalUnimodularity, `x : n → ℝ` is
  *integral* when `∀ j, ∃ k : ℤ, x j = k`, and a vertex of `P` is a point of Mathlib's
  `Set.extremePoints ℝ P`. A polyhedron without vertices satisfies every statement "every vertex is
  integral" vacuously.
- **Integer hull.** `integerHull P` is `convexHull ℝ` of the integral points of `P`; it is empty
  when `P` has none.
- **Recession directions.** `recessionSet P` is the set of `y` with `x + t • y ∈ P` for all
  `x ∈ P` and `t ≥ 0`. For the empty set it is everything.
- **Chvátal closure.** `chvatalClosure P` is the set of `x` with `c x ≤ ⌊d⌋` for every integer
  vector `c` and real `d` such that `c y ≤ d` for all `y ∈ P`; `⌊d⌋` is `Int.floor`. For `P = ∅`
  the pair `c = 0`, `d = -1` is valid on `∅` and gives `0 ≤ -1`, so the closure of `∅` is `∅`.
  The `t`-th closure is `chvatalClosure^[t] P`.
- **Cones.** Finitely generated cones are Mathlib's `PointedCone.hull ℝ`, and Minkowski sums of
  sets are pointwise sums (`open scoped Pointwise`). The hull of the empty set is `{0}`, and the sum
  of the empty set with any set is empty.

## Layer 1: rational polyhedra, Hilbert bases and the integer Farkas lemma

### 1.1 Farkas' lemma for valid inequalities

Prove `exists_nonneg_vecMul_eq_of_forall_le`: for a real matrix `A : Matrix m n ℝ`, `b`, `c` and
`δ`, if `{x | A x ≤ b}` is nonempty and `c ⬝ᵥ x ≤ δ` holds on it, there is `u ≥ 0` with
`u ᵥ* A = c` and `u ⬝ᵥ b ≤ δ`. (Proved here.)

Route. Apply ConvexAnalysisAndDuality 1.4 (Farkas' lemma, `A' x' = b'`, `x' ≥ 0`) to the matrix
`A'` with rows indexed by `n ⊕ Unit` and columns by `m ⊕ Unit`, whose block form is `Aᵀ` over a zero
column, and `b` (as a row) followed by `1`, with right-hand side `(c, δ)`. A solution `(u, s) ≥ 0`
gives `u ᵥ* A = c` and `u ⬝ᵥ b = δ - s ≤ δ`. Otherwise there is `(w, η)` with `A w + η b ≥ 0`,
`η ≥ 0` and `c ⬝ᵥ w + δ η < 0`. If `η > 0`, the point `x = -w / η` satisfies `A x ≤ b` and
`c ⬝ᵥ x > δ`. If `η = 0`, then `A w ≥ 0` and `c ⬝ᵥ w < 0`; for a point `x₀` of the polyhedron all
`x₀ - t w`, `t ≥ 0`, lie in it, and `c ⬝ᵥ (x₀ - t w)` exceeds `δ` for large `t`. Both cases
contradict validity.

**Checks.**
- Nonemptiness is needed: for one row `0 ⬝ᵥ x ≤ -1` in `ℝ¹` the polyhedron is empty, so `x ≤ 0` is
  valid, but every `u ≥ 0` gives `u ᵥ* A = 0 ≠ 1`.
- With no rows the polyhedron is everything; `c ⬝ᵥ x ≤ δ` is valid exactly when `c = 0` and
  `δ ≥ 0`, and the empty `u` works.

*Needs:* ConvexAnalysisAndDuality 1.4 (`exists_nonneg_mulVec_eq_iff`).

### 1.2 Minkowski–Weyl with rational data: generators

Prove `exists_rat_convexHull_add_hull`: for `A : Matrix m n ℤ` and `b : m → ℤ` there are finite sets
`V` of rational vectors and `R` of integer vectors with
`intPolyhedron A b = convexHull ℝ V + PointedCone.hull ℝ R` (Thomas, Theorems 2.7 and 3.6, with the
rationality remark after Lemma 2.2).

Route. Let `K ⊆ (n → ℝ) × ℝ` be the cone `{(x, t) | A x - t b ≤ 0, -t ≤ 0}`; its rows `gᵢ` are
integral. The cone `L` generated by the `gᵢ` is, by 1.3 with `V = {0}`, some `{w | H w ≤ e}`; it
contains `0` and is closed under positive scaling, so `e ≥ 0` and `L = {w | H w ≤ 0}`. By
construction `K` is the polar `{z | ∀ ℓ ∈ L, ℓ ⬝ᵥ z ≤ 0}` of `L`, and the polar of `{w | H w ≤ 0}`
is the cone generated by the rows of `H`: if `z` were not in that cone, ConvexAnalysisAndDuality 1.4
(applied to `Hᵀ` and `z`) gives `y` with `H y ≥ 0` and `z ⬝ᵥ y < 0`, and `w = -y` lies in `L` with
`z ⬝ᵥ w > 0` (Thomas, Corollary 2.9). So `K` is generated by the integer rows `(gⱼ, tⱼ)` of `H`, and
each `tⱼ ≥ 0`. Put `V = {gⱼ / tⱼ | tⱼ > 0}` and `R = {gⱼ | tⱼ = 0}`. A point `x` lies in the
polyhedron exactly when `(x, 1) ∈ K`; writing `(x, 1) = ∑ μⱼ (gⱼ, tⱼ)` with `μ ≥ 0` gives
`∑_{tⱼ > 0} μⱼ tⱼ = 1` and `x = ∑_{tⱼ > 0} (μⱼ tⱼ) (gⱼ / tⱼ) + ∑_{tⱼ = 0} μⱼ gⱼ`. Conversely
`(v, 1)` and `(r, 0)` lie in `K` for `v ∈ V`, `r ∈ R`. If the polyhedron is empty, no `tⱼ` is
positive (else `gⱼ / tⱼ` would be a point of it), so `V = ∅` and both sides are empty.

*Needs:* 1.3; ConvexAnalysisAndDuality 1.4; Mathlib `PointedCone.hull`, `convexHull`.

### 1.3 Minkowski–Weyl with rational data: inequalities

Prove `exists_intPolyhedron_eq_convexHull_add_hull`: for finite sets `V` of rational and `R` of
integer vectors there are `k`, `C : Matrix (Fin k) n ℤ` and `d` with
`intPolyhedron C d = convexHull ℝ V + PointedCone.hull ℝ R` (Thomas, Theorems 2.3 and 3.3, with the
rationality remark after Lemma 2.2).

Route. If `V = ∅` take one zero row with `d = -1`. Otherwise the right side is the projection to
`x` of the solutions `(x, λ, μ)` of the system `x = ∑ λᵥ v + ∑ μᵣ r`, `λ ≥ 0`, `μ ≥ 0`,
`∑ λᵥ = 1`, written as inequalities with rational coefficients. Fourier–Motzkin elimination of one
variable (Thomas, Lemma 2.2: keep the rows not involving the variable and add, for each pair of rows
with positive and negative coefficient, their positive combination cancelling it) replaces a system
by one whose real solution set is the projection; it is proved there with real unknowns, and the
new coefficients are rational when the old ones are. Eliminating all `λᵥ` and `μᵣ` leaves a
rational system in `x` alone; multiply each row by a positive common denominator.

**Checks.**
- `V = {(0, 0), (0, 1)}`, `R = {(1, 0)}` in the plane give the strip `{x₀ ≥ 0, 0 ≤ x₁ ≤ 1}`.
- `V = ∅`, `R = {(1, 0)}`: the sum is empty, as `convexHull ℝ ∅ = ∅`.

*Needs:* Mathlib `PointedCone.hull`, `convexHull`.

### 1.4 The minimal Hilbert basis of a pointed cone

The set `irreducibleLatticePoints M` of `M : Matrix m n ℤ` consists of the `z : n → ℤ` with
`M z ≤ 0`, `z ≠ 0`, that are not a sum `u + v` of two nonzero integer vectors with `M u ≤ 0` and
`M v ≤ 0`. Prove `irreducibleLatticePoints_isMinimalHilbertBasis`: if `M z = 0` has no nonzero
integer solution (the cone `{x | M x ≤ 0}` is pointed), this set is finite, generates the monoid
`{z : n → ℤ | M z ≤ 0}`, and is contained in every set of lattice points of the cone that generates
that monoid (Thomas, Theorem 9.3, second part; Kaibel, Theorem 21).

Route. The monoid `S = {z | M z ≤ 0}` is the preimage of the image of `m → ℕ` in `m → ℤ` under
`z ↦ -M z`, so it is finitely generated by Tau Ceti's `AddSubmonoid.FG.comap` (the first part of
Thomas's Theorem 9.3); let `G₀` be a finite generating set, zero removed. A nonnegative rational
relation `∑ x_g g = 0` with some `x_g > 0` would put `g` and `-g` in the cone, so `M g = 0` and
`g = 0`; hence Tau Ceti's Gordan theorem `TauCeti.exists_forall_dual_pos_iff` over `ℚ` gives a
functional positive on `G₀`, and after clearing denominators an integer `w` with `w ⬝ᵥ g ≥ 1` on
`G₀`. Every nonzero `z ∈ S` is a natural combination of `G₀` with some positive coefficient, so
`w ⬝ᵥ z ≥ 1`. *Generation:* by strong induction on `w ⬝ᵥ z ∈ ℕ`: `0` is the empty sum, an
irreducible `z` is a generator, and otherwise `z = u + v` with `u`, `v` nonzero in `S` and both
values smaller. *Minimality:* if `G ⊆ S` generates `S` and `h` is irreducible, write `h` as a sum
of nonzero elements of `G`; there is at least one, and if there were two or more, `h` would be the
first plus the sum of the rest, which is nonzero since its `w`-value is at least `1`. So `h ∈ G`.
*Finiteness:* by minimality the set lies in `G₀`.

**Checks.**
- For `k ≥ 1` the cone `{0 ≤ x₁ ≤ k x₀}` (rows `(0, -1)` and `(-k, 1)`) has the irreducible
  lattice points `(1, 0), (1, 1), …, (1, k)` (Thomas, Example 9.2). Its lattice points have
  `x₀ ≥ 0`, and `x₀ = 0` forces `x = 0`; so of two lattice points of the cone summing to `(1, j)`
  one is `0`. A lattice point `(p, q)` with `p ≥ 2` is `(1, j) + (p - 1, q - j)` with
  `j = max(0, q - k (p - 1))`, both summands nonzero and in the cone.
- Pointedness is needed: with no rows the cone is the plane, and each nonzero `z` is
  `(z + e) + (-e)` for one of the four vectors `e = ±e₀, ±e₁` with `e ≠ -z`, both summands
  nonzero; so no point is irreducible, while the monoid is all of `ℤ²`.

*Needs:* Tau Ceti `AddSubmonoid.FG.comap`, `TauCeti.exists_forall_dual_pos_iff`; Mathlib
`AddSubmonoid.closure`, `AddSubmonoid.exists_list_of_mem_closure`.

### 1.5 The integer Farkas lemma

Prove `exists_int_mulVec_eq_iff`: for `A : Matrix m n ℚ` and `b : m → ℚ`, `A x = b` has a solution
`x : n → ℤ` exactly when every `y : m → ℚ` with `y ᵥ* A` integral has `y ⬝ᵥ b` integral (Thomas,
Corollary 13.3).

Route. *Only if:* `y ⬝ᵥ b = (y ᵥ* A) ⬝ᵥ x` is a sum of products of integers. *If:* first, `A x = b`
has a rational solution `x₀`: otherwise `b` is not in the range of `A`, a linear functional `y`
vanishes on the range with `y ⬝ᵥ b ≠ 0`, and rescaling to `y ⬝ᵥ b = 1/2` contradicts the hypothesis.
Choose a set `I` of rows forming a basis of the row space; every other row is a rational combination
of rows in `I`, and so is the corresponding entry of `b` (evaluate at `x₀`), so solutions of the
subsystem on `I` solve `A x = b`, and the hypothesis restricts to `I`. Multiply the subsystem by a
positive integer `D` to make it integral; the hypothesis passes to it (replace `y` by `D y`).
Reindex by `Fin` and apply Tau Ceti's `Matrix.exists_isHermiteDecomposition`: `A' U = [H | 0]` with
`U` unimodular and `H` in Hermite normal form; `H` has `rank A' = |I|` columns
(`Matrix.IsHermiteDecomposition.rank_eq`), so it is square with positive determinant
(`Matrix.IsHermiteNormalForm.det_pos`). For a row `y` of `H⁻¹`, `y ᵥ* A' = y ᵥ* [H | 0] U⁻¹` is a
row of `[1 | 0] U⁻¹`, integral, so `y ⬝ᵥ b'` is an integer; thus `z = H⁻¹ b'` is integral and
`x = U (z, 0)` is an integer solution. If the row space is `0`, then `b = A x₀ = 0` and `x = 0`.

**Checks.**
- `2 x = 1`: `y = 1/2` gives `y A = 1` and `y b = 1/2`.
- `2 x₀ + 3 x₁ = 1` has the solution `(2, -1)`; `y A = (2y, 3y)` integral forces `y ∈ ℤ`.
- With no rows both sides hold (`x = 0`, and `y ⬝ᵥ b = 0`). With no columns both sides say
  `b = 0`: if `bᵢ ≠ 0`, the vector `y` with `yᵢ = 1 / (2 bᵢ)` and zeros elsewhere has
  `y ⬝ᵥ b = 1/2`.

*Needs:* Tau Ceti `Matrix.exists_isHermiteDecomposition`, `Matrix.IsHermiteDecomposition.rank_eq`,
`Matrix.IsHermiteNormalForm.det_pos`; Mathlib `Matrix.rank`, `Matrix.inv`.

### Examples

- The unit square is `convexHull ℝ {(0,0), (1,0), (0,1), (1,1)}` (1.2 with `R = ∅`) and also
  `intPolyhedron` of the rows `e₀`, `-e₀`, `e₁`, `-e₁` with right-hand sides `1, 0, 1, 0`.

### Dependencies

1.1 uses ConvexAnalysisAndDuality 1.4. 1.3 uses only Mathlib. 1.2 uses 1.3 and
ConvexAnalysisAndDuality 1.4. 1.4 and 1.5 use the pinned Tau Ceti library.

## Layer 2: integer hulls

### 2.1 The integer hull theorem

Prove `integerHull_intPolyhedron`: for `A : Matrix m n ℤ` and `b`, there are `k`, `C` and `d` with
`integerHull (intPolyhedron A b) = intPolyhedron C d`, and if the integer hull is nonempty,
`recessionSet (integerHull P) = recessionSet P` for `P = intPolyhedron A b`. This is Meyer's theorem
(Thomas, Theorem 8.2; Kaibel, Theorem 22, attributed there to Meyer, 1974).

Route. By 1.2, `P = conv V + cone R` with `R = {r₁, …, r_s}` integral. Let
`Z = {∑ μᵢ rᵢ | 0 ≤ μᵢ ≤ 1}` and `B` the integral points of the bounded set `conv V + Z`, a finite
set contained in `P`. *Claim:* `integerHull P = conv B + cone R`. For an integral `z ∈ P` write
`z = q + ∑ μᵢ rᵢ`, `q ∈ conv V`, `μ ≥ 0`; then `z - ∑ ⌊μᵢ⌋ rᵢ = q + ∑ (μᵢ - ⌊μᵢ⌋) rᵢ` is
integral and in `conv V + Z`, so `z ∈ B + ∑ ℕ rᵢ`, and the integer hull lies in the convex set
`conv B + cone R`.
Conversely `conv B ⊆ integerHull P`; every point of `cone R` is a convex combination of `0` and the
integral points `N rᵢ` for large `N`, so `cone R` is the convex hull of its integral points, and
`conv B + cone R` is the convex hull of the integral points of `B + cone R ⊆ P`. Now 1.3 (with the
points of `B` as rational vectors) gives `C` and `d`. *Recession:* if the hull is nonempty, so are
`B`, `P` and `V`. For a nonempty finite `S`, `recessionSet (conv S + cone R) = cone R`: `cone R` is
contained in it; if `y` is a recession direction and `x₀` a point, `x₀ + t y = sₜ + cₜ` with
`sₜ ∈ conv S`, `cₜ ∈ cone R`, and `cₜ / t → y`; `cone R` is closed, being `intPolyhedron` of an
integer system by 1.3 with `V = {0}`. Apply this to `S = B` and to `S = V`.

**Checks.**
- The nonemptiness hypothesis is needed for the recession part: for the rows `2 x ≤ 1` and
  `-2 x ≤ -1` in `ℝ¹`, `P = {1/2}` has recession set `{0}`, while its integer hull is empty, with
  recession set `ℝ`.
- `P = {x ∈ ℝ² | x₀ ≥ 0, 2 x₁ ≤ 1, -2 x₁ ≤ 1}` (the half-strip `|x₁| ≤ 1/2`) has integer hull the
  half-line `{x₀ ≥ 0, x₁ = 0}`, cut out by `-x₀ ≤ 0`, `x₁ ≤ 0`, `-x₁ ≤ 0`, with the same recession
  directions `{y | y₀ ≥ 0, y₁ = 0}` as `P`.

*Needs:* 1.2, 1.3; Mathlib `convexHull`, `PointedCone.hull`, `Int.floor`.

### 2.2 Integer programs attain their optimum

Prove `exists_isMaxOn_integral`: if `P = intPolyhedron A b` has an integral point and
`x ↦ c ⬝ᵥ x` (`c : n → ℝ`) is bounded above on `P`, some integral `z ∈ P` maximises it over the
integral points of `P` and over `integerHull P`. (Proved here.)

Route. Write `P = conv V + cone R` by 1.2 and let `B` be the integral points of `conv V + Z` as in
the route of 2.1, written out here: every integral point of `P` is `β + ∑ kᵢ rᵢ` with `β ∈ B` and
`kᵢ ∈ ℕ`, by the rounding argument there. Each `rᵢ` is a recession direction of `P`, so
`c ⬝ᵥ rᵢ ≤ 0` (otherwise `c` is unbounded on `x + t rᵢ`). Hence every integral point has value at
most that of some point of `B`. `B` is finite, nonempty (the given integral point produces one), and
contained in the integral points of `P`; take `z` maximising `c` on `B`. A convex combination of
integral points of `P` has value at most `c ⬝ᵥ z`, which gives the second maximality.

**Checks.**
- Boundedness is needed: for `P = {x ∈ ℝ¹ | -x ≤ 0}` and `c = 1` no maximiser exists.
- The integral point is needed: `P = {1/2}` (rows `2 x ≤ 1`, `-2 x ≤ -1`) has none.
- For `P = {x ∈ ℝ² | x ≥ 0, x₀ + x₁ ≤ 3/2}` scaled to the rows `-e₀`, `-e₁` and `2 x₀ + 2 x₁ ≤ 3`,
  and `c = (1, 0)`, the maximum over `P` is `3/2` while the integral maximum `1` is attained at
  `(1, 0)`.

*Needs:* 1.2; Mathlib `Int.floor`, `IsMaxOn`, `convexHull`.

### 2.3 Irrational polyhedra

Prove `not_isClosed_integerHull_sqrt_two`: the integer hull of
`P = {x ∈ ℝ² | 0 ≤ x₁ ≤ √2 x₀}` is not closed; in particular it is not a polyhedron, since
polyhedra are closed. (Proved here.)

Route. An integral point `(p, q) ≠ 0` of `P` has `q < √2 p`, since `q = √2 p` with `p ≠ 0` would
make `√2` rational, and `p = 0` forces `q = 0`. For a convex combination `x` of integral points of
`P`, `√2 x₀ - x₁` is the same combination of the nonnegative numbers `√2 p - q`, which vanish only
at `0`; so `√2 x₀ = x₁` forces `x = 0`, and `(1, √2)` is not in the hull. For `k ≥ 1` the point
`(1, ⌊√2 k⌋ / k) = (1/k) (k, ⌊√2 k⌋) + (1 - 1/k) 0` is in the hull and tends to `(1, √2)`.

**Checks.**
- The cone with rational slope `0 ≤ x₁ ≤ 2 x₀` is its own integer hull, which is closed: it is
  generated by the integral vectors `(1, 0)` and `(1, 2)`.

*Needs:* Mathlib `irrational_sqrt_two`, `convexHull`, `Int.floor`.

### Examples

- For a bounded `P` the integer hull is the convex hull of the finitely many integral points of
  `P`; for the triangle of 3.4 it is a segment.

### Dependencies

2.1 uses 1.2 and 1.3. 2.2 uses 1.2. 2.3 uses only Mathlib.

## Layer 3: Chvátal–Gomory closures

Two facts are used in every route below and proved inline. *Monotonicity:* `P ⊆ Q` implies
`chvatalClosure P ⊆ chvatalClosure Q`, since an inequality valid on `Q` is valid on `P`.
*Integral points:* an integral point `z ∈ P` lies in `chvatalClosure P`, since `c z` is an integer
at most `d`; the closure is an intersection of half-spaces, hence convex, so
`integerHull P ⊆ chvatalClosure P`. For `P = intPolyhedron A b` also `chvatalClosure P ⊆ P`, since
each row `Aᵢ x ≤ bᵢ` is valid with an integer right-hand side.

### 3.1 The Chvátal closure is a polyhedron

Prove `exists_chvatalClosure_eq`: for `A : Matrix m n ℤ` and `b`, the closure
`chvatalClosure (intPolyhedron A b)` equals `intPolyhedron C d` for some integer system
(Schrijver's theorem, 1980: Lee, Theorems 16.2 and 16.3; Thomas, Theorem 10.13, by another route).

Route. If `P = intPolyhedron A b` is empty its closure is empty (Conventions): take one zero row
with `d = -1`. Otherwise let `c ⬝ᵥ x ≤ d` be valid on `P` with `c` integral. By 1.1 there is
`u ≥ 0` with `u ᵥ* A = c` and `u ⬝ᵥ b ≤ d`. Split `u = ⌊u⌋ + f` with `f ∈ [0, 1)^m`; then
`f ᵥ* A = c - ⌊u⌋ ᵥ* A` is integral, the inequality `(f ᵥ* A) x ≤ f ⬝ᵥ b` is valid on `P`, and on
`P` the cut `(f ᵥ* A) x ≤ ⌊f ⬝ᵥ b⌋` together with `(⌊u⌋ ᵥ* A) x ≤ ⌊u⌋ ⬝ᵥ b` gives
`c x ≤ ⌊u⌋ ⬝ᵥ b + ⌊f ⬝ᵥ b⌋ = ⌊u ⬝ᵥ b⌋ ≤ ⌊d⌋`. So the closure is `P` intersected with the cuts
`(f ᵥ* A) x ≤ ⌊f ⬝ᵥ b⌋` for `f ∈ [0, 1)^m` with `f ᵥ* A` integral. There may be infinitely many
such `f` (for the rows `x ≤ 0` and `-x ≤ 0` every `f = (s, s)` qualifies), but only finitely many
distinct cuts: `|(f ᵥ* A) j| ≤ ∑ᵢ |Aᵢⱼ|` and `|f ⬝ᵥ b| ≤ ∑ᵢ |bᵢ|`, so the integer vector and the
integer right-hand side `⌊f ⬝ᵥ b⌋` range over finite sets. Stack these cuts under `A`.

**Checks.**
- With no rows, `P = ℝⁿ`; the valid inequalities are `0 ≤ d` with `d ≥ 0`, and the closure is
  `ℝⁿ`.
- For the triangle of 3.4 with `k = 1` (vertices `(0, 0)`, `(1, 1/2)`, `(0, 1)`), the cuts
  `x₀ + x₁ ≤ 1` (from `c = (1, 1)`, `d = 3/2`) and `x₀ - x₁ ≤ 0` (from `c = (1, -1)`, `d = 1/2`)
  leave the triangle with vertices `(0, 0)`, `(1/2, 1/2)`, `(0, 1)`, and this is the closure. The
  point `(1/2, 1/2)` meets every cut: a valid `c y ≤ d` has `d ≥ max(0, c₁, c₀ + c₁/2)`, and
  `(c₀ + c₁)/2` is at most the integer `max(0, c₁)`, or, when `c₀ > max(0, c₁)`, a multiple of
  `1/2` at most `c₀ + c₁/2 - 1/2 ≤ d - 1/2`; either way it is at most `⌊d⌋`.

*Needs:* 1.1; Mathlib `Int.floor`, `Int.floor_add_intCast`.

### 3.2 Closures of faces

Prove `chvatalClosure_inter_hyperplane`: if `a : n → ℤ`, `β : ℤ` and `a x ≤ β` holds on
`P = intPolyhedron A b`, then the closure of `F = P ∩ {a x = β}` is
`chvatalClosure P ∩ {a x = β}` (Thomas, Lemma 10.14, there through totally dual integral systems).

Route. *⊆:* `F ⊆ P` and monotonicity; the inequalities `a x ≤ β` and `-a x ≤ -β` are valid on `F`
with integer right-hand sides. *⊇:* let `x ∈ chvatalClosure P` with `a x = β`, and let `c x ≤ δ`
be valid on `F`, `c` integral. If `F = ∅`, then `x ∈ P ∩ {a x = β} = ∅` (the closure lies in `P`),
which is impossible. Otherwise apply 1.1 to `F` written as `A x ≤ b`, `a x ≤ β`, `-a x ≤ -β`: there
are `u ≥ 0` and a real `μ` with `c = u ᵥ* A + μ a` and `u ⬝ᵥ b + μ β ≤ δ`. Take an integer
`λ ≥ -μ`. Then `c + λ a = u ᵥ* A + (μ + λ) a` with `μ + λ ≥ 0`, so on `P`,
`(c + λ a) y ≤ u ⬝ᵥ b + (μ + λ) β ≤ δ + λ β`, a valid inequality with an integer vector. Its cut
at `x` reads `c x + λ β ≤ ⌊δ + λ β⌋ = ⌊δ⌋ + λ β`, that is `c x ≤ ⌊δ⌋`.

**Checks.**
- Validity of `a x ≤ β` is needed: for `P = [0, 1]` (rows `-x ≤ 0`, `x ≤ 1`), `a = 2`, `β = 1`, the
  face is `{1/2}`, whose closure is empty (cuts `x ≤ 0` and `-x ≤ -1`), while `chvatalClosure P = P`
  meets `{2 x = 1}` in `1/2`.
- With `a = 2`, `β = 2`, valid on `[0, 1]`, both sides are `{1}`.

*Needs:* 1.1; Mathlib `Int.floor_add_intCast`.

### 3.3 Chvátal's theorem for bounded polyhedra

Prove `exists_iterate_chvatalClosure_eq_integerHull`: if `P = intPolyhedron A b` is bounded, some
`t` has `chvatalClosure^[t] P = integerHull P` (Thomas, Theorem 10.16, which states it for all
rational polyhedra; the route below is for bounded ones). (Proved here.)

Route. By 3.1 and induction every `P⁽ˢ⁾ = chvatalClosure^[s] P` is `intPolyhedron` of an integer
system; it lies in `P`, so it is bounded and closed, hence compact, and its integral points are
those of `P`. By 3.2 and induction on `u`, if `c x ≤ k` (integral `c`, `k`) is valid on `P⁽ˢ⁾`, then
`F = P⁽ˢ⁾ ∩ {c x = k}` has `chvatalClosure^[u] F = P⁽ˢ⁺ᵘ⁾ ∩ {c x = k}`.

*Step A (no integral points).* For every finite type `ι` and integer system on `ι` whose polyhedron
`Q` is bounded and has no integral point, some `Q⁽ᵗ⁾` is empty. Induction on the cardinality of
`ι`. If `ι` is empty, `ι → ℝ` is one point, which is integral, so `Q = ∅`. Otherwise fix `i₀`; if
`Q = ∅` take `t = 0`. The coordinate `x_{i₀}` is bounded on `Q`, between `α` and `β`, and
`Q⁽¹⁾ ⊆ {x_{i₀} ≤ ⌊β⌋}`. Suppose `Q⁽ˢ⁾ ⊆ {x_{i₀} ≤ k}` with `k ∈ ℤ`. The face
`F = Q⁽ˢ⁾ ∩ {x_{i₀} = k}` lies in the hyperplane `H = {x_{i₀} = k}`. *Slicing:* for `S ⊆ H`, the
closure of `S` is the lift to `H` of the closure, computed on the coordinates `ι' = {j // j ≠ i₀}`,
of the restriction of `S` to `ι'`: the cuts `±x_{i₀} ≤ ±k` keep the closure in `H`; an inequality
valid on the restriction lifts with `c_{i₀} = 0`; and an inequality `c y ≤ d` valid on `S` reads
`∑_{j ≠ i₀} c_j y_j ≤ d - c_{i₀} k` there, whose cut `⌊d - c_{i₀} k⌋ = ⌊d⌋ - c_{i₀} k` is the
original cut on `H`. The restriction of `F` is the polyhedron of the integer system obtained by
substituting `x_{i₀} = k`, bounded, and has no integral point (one would lift to an integral point
of `Q`). By induction its `u`-th closure is empty for some `u`, so by slicing
`chvatalClosure^[u] F = ∅`, hence `Q⁽ˢ⁺ᵘ⁾ ⊆ {x_{i₀} < k}`. This compact set is empty or has
`x_{i₀} ≤ γ < k` on it, so `Q⁽ˢ⁺ᵘ⁺¹⁾ ⊆ {x_{i₀} ≤ k - 1}`. After finitely many steps `k < α` and
`Q⁽ˢ⁾ ⊆ Q ∩ {x_{i₀} < α} = ∅`.

*Step B.* The integral points of `P` are finitely many, so by 1.3
`integerHull P = intPolyhedron C d` with integer rows `(cₗ, dₗ)`. If `P` has no integral point, Step
A applies. Otherwise fix a row `(c, δ)`; `c x` is bounded above on `P`, so `P⁽¹⁾ ⊆ {c x ≤ k}` for
some integer `k`. While `k > δ`, the face `F = P⁽ˢ⁾ ∩ {c x = k}` is the polyhedron of an integer
system (add the rows `c`, `-c`), bounded, and has no integral point (those of `P` satisfy
`c x ≤ δ`). Step A empties `chvatalClosure^[u] F = P⁽ˢ⁺ᵘ⁾ ∩ {c x = k}`, and as above
`P⁽ˢ⁺ᵘ⁺¹⁾ ⊆ {c x ≤ k - 1}`. So some `P⁽ˢ⁾` satisfies `c x ≤ δ`. Taking the largest `s` over the
rows, `P⁽ˢ⁾ ⊆ integerHull P`, and the reverse inclusion holds for every `s` by the facts at the head
of this layer.

**Checks.**
- `P = [0, 1/2]` (rows `-x ≤ 0`, `2 x ≤ 1`): `P⁽¹⁾ = {0} = integerHull P`.

*Needs:* 1.3, 3.1, 3.2; Mathlib `IsCompact.exists_isMaxOn`,
`Metric.isCompact_of_isClosed_isBounded`, `Function.iterate_succ_apply'`.

### 3.4 Chvátal ranks are unbounded in the plane

`chvatalTriangle k` is `intPolyhedron` of the rows `(-1, 0)`, `(1, 2k)`, `(1, -2k)` with right-hand
sides `0`, `2k`, `0` (Thomas, Example 11.4). Prove `chvatalTriangle_rank`: for `k ≥ 1` its integer
hull is the segment `{x₀ = 0, 0 ≤ x₁ ≤ 1}`, the point `(k - t, 1/2)` lies in its `t`-th closure for
every `t ≤ k`, and so the `t`-th closure differs from the integer hull for `t < k`. (Proved here;
Thomas, Exercise 11.5.)

Route. For `k ≥ 1` the triangle is the convex hull of `(0, 0)`, `(0, 1)`, `(k, 1/2)`: a point with
`x₀ ≥ 0` and `x₀ / (2k) ≤ x₁ ≤ 1 - x₀ / (2k)` is the combination with weight `x₀ / k` at `(k, 1/2)`,
`x₁ - x₀ / (2k)` at `(0, 1)` and the rest at `(0, 0)`. An integral point has `x₁ ∈ {0, 1}` and then
`x₀ ≤ 0`, so the integral points are `(0, 0)` and `(0, 1)`. Let `S_a` be the convex hull of
`(0, 0)`, `(0, 1)`, `(a, 1/2)`. For real `a ≥ 1`, `S_{a-1} ⊆ chvatalClosure S_a`: the two integral
vertices lie in the closure; for `(a - 1, 1/2)` and a valid `c y ≤ d` with `c` integral,
`d ≥ max(0, c₁, a c₀ + c₁/2)`. If `c₀ ≤ 0`, `(a - 1) c₀ + c₁/2 ≤ c₁/2 ≤ max(0, c₁) ≤ ⌊d⌋` because
`max(0, c₁)` is an integer at most `d`. If `c₀ ≥ 1`, `(a - 1) c₀ + c₁/2 ≤ d - 1 < ⌊d⌋`. The closure
is convex. By monotonicity and induction, `S_{k-t} ⊆ chvatalClosure^[t] S_k` for `t ≤ k`. Since
`k - t > 0` for `t < k`, the point `(k - t, 1/2)` is not in the segment.

**Checks.**
- `k ≥ 1` is needed: `chvatalTriangle 0` is the line `{x₀ = 0}`, whose integer hull is itself, not
  the segment.
- For `k = 1` the first closure, computed in 3.1's Check, contains `(0, 1/2)`, as the target says
  for `t = 1`.

*Needs:* Mathlib `convexHull`, `Int.floor`, `Int.sub_one_lt_floor`.

### Examples

- The interval `[0, 1/2]` has Chvátal rank one (3.3's Check); the triangles of 3.4 have rank at
  least `k` in the fixed dimension two.

### Dependencies

3.1 uses 1.1. 3.2 uses 1.1. 3.3 uses 1.3, 3.1 and 3.2. 3.4 uses only Mathlib.

## Layer 4: integrality through optimal values

### 4.1 Integral optimal values force integral vertices

Prove `integral_of_mem_extremePoints_of_forall_isMaxOn`: for `A : Matrix m n ℚ`, `b : m → ℚ` and
`P = {x | A x ≤ b}`, if every `c : n → ℤ` that attains its maximum on `P` (at some `x₀ ∈ P`) has
`c x₀` an integer, then every vertex of `P` is integral (Thomas, Lemma 8.5, the step from (6) to
(3)).

Route. Let `z` be a vertex and `T` the rows tight at `z`. By IntegerPolyhedraAndTotalUnimodularity
1.1 (the vertex criterion, applied to the real matrix `A.map (↑)`), the only real `c` with
`A_T c = 0` is `0`, so `z` is the only real solution of `A_T x = b_T`. If `z` is not integral, this
rational system has no integer solution, and 1.5 gives a rational `y` on `T` with `y ᵥ* A_T`
integral and `y ⬝ᵥ b_T` not an integer. Let `D > 0` be an integer with `D A` and `D b` integral;
replacing `y` by `y + D w` for a vector `w` of natural numbers keeps both properties, so take
`y > 0`. Put `c = y ᵥ* A_T`. For `x ∈ P`, `c x = y ⬝ᵥ (A_T x) ≤ y ⬝ᵥ b_T`, with equality at `z`, so
`c` attains its maximum `y ⬝ᵥ b_T` at `z`, which is not an integer. If `T` is empty, the criterion
forces `n` to be empty, and `z` is integral.

**Checks.**
- `P = {x ≤ 1/2}` in `ℝ¹`: `c = 1` attains the maximum `1/2` at the vertex `1/2`.
- A polyhedron without vertices: `{x ∈ ℝ² | x₀ ≤ 1/2, -x₀ ≤ -1/2}` has none, and the
  conclusion is vacuous although `c = (1, 0)` has the maximum `1/2`.

*Needs:* 1.5; IntegerPolyhedraAndTotalUnimodularity 1.1 (`mem_extremePoints_iff_forall_tight`).

### 4.2 Total dual integrality

`IsTDI A b` holds when for every `c : n → ℤ`, whenever `min {y ⬝ᵥ b | y ≥ 0, y ᵥ* A = c}` over real
`y` is attained, it is attained at a vector of natural numbers; this is the optimisation form of
total dual integrality (Thomas, Theorem 10.11). It agrees with the usual definition (Kaibel, §2.2:
an integral optimal dual solution whenever `max {c x | A x ≤ b}` is finite, every system with an
empty polyhedron counting as totally dual integral): by linear-programming duality the minimum is
attained exactly when that maximum is finite, and when the polyhedron is empty Farkas' lemma gives
`y ≥ 0` with `y ᵥ* A = 0` and `y ⬝ᵥ b < 0`, so no minimum is attained. Prove
`integral_of_mem_extremePoints_of_isTDI`: if `IsTDI A b` and `b` is integral, every vertex of
`{x | A x ≤ b}` is integral (Thomas, Corollary 10.12).

Route. By 4.1 it suffices that an integer `c` attaining its maximum at `x₀ ∈ P` has `c x₀ ∈ ℤ`.
By 1.1 there is `u ≥ 0` with `u ᵥ* A = c` and `u ⬝ᵥ b ≤ c x₀`. Every `y ≥ 0` with `y ᵥ* A = c`
has `y ⬝ᵥ b ≥ y ⬝ᵥ (A x₀) = c x₀ ≥ u ⬝ᵥ b`, so `u` attains the minimum and `u ⬝ᵥ b = c x₀`. By
`IsTDI` a natural vector `y` attains it too, and `y ⬝ᵥ b` is an integer.

**Checks.**
- An integral right-hand side is needed: `A = (1)`, `b = 1/2` is totally dual integral (for
  `c ≥ 0` the only feasible `y` is `c`; for `c < 0` there is none), and the vertex `1/2` is not
  integral.
- Total dual integrality is not necessary: `A = (2)`, `b = 2` gives `{x ≤ 1}` with integral vertex
  `1`, but for `c = 1` the only feasible `y` is `1/2`.

*Needs:* 1.1, 4.1.

### Examples

- `[0, 1]` with the rows `-x ≤ 0`, `x ≤ 1` is totally dual integral: for `c ≥ 0` the minimum of
  `y₂` over `y ≥ 0`, `-y₁ + y₂ = c` is attained only at `(0, c)`, and for `c < 0` at `(-c, 0)`.
  Its vertices `0` and `1` are integral, as 4.2 says.

### Dependencies

4.1 uses 1.5 and IntegerPolyhedraAndTotalUnimodularity 1.1. 4.2 uses 1.1 and 4.1.

## Scope and ownership

This roadmap owns: Farkas' lemma for valid inequalities over `ℝ` (1.1); Minkowski–Weyl with
rational data in both directions (1.2, 1.3); the minimal Hilbert basis of a pointed rational cone
(1.4); the integer Farkas lemma (1.5); the integer hull theorem with recession directions (2.1);
attainment for integer programs (2.2); the irrational example (2.3); polyhedrality of the Chvátal
closure (3.1), closures of faces (3.2), Chvátal's theorem for bounded polyhedra (3.3) and the
unbounded rank example (3.4); integrality from integral optimal values and from total dual
integrality (4.1, 4.2).

Already in the libraries and not restated here:

- Tau Ceti's Hermite normal form (`Matrix.IsHermiteNormalForm`, its existence and uniqueness), the
  finiteness of preimages of finitely generated monoids (`AddSubmonoid.FG.comap`, the slack form of
  Gordan's lemma, which gives a finite Hilbert basis of every rational cone), Gordan's theorem of
  the alternative (`TauCeti.exists_forall_dual_pos_iff`), and the predicate
  `TauCeti.IsConvexPolyhedron`, of which every `intPolyhedron` is an instance.
- Mathlib's `PointedCone.DualFG` (dually finitely generated cones) and the Farkas lemma
  `ProperCone.hyperplane_separation` for closed cones.

Tau Ceti's current main, ahead of the pinned version, contains an affine Farkas lemma over linearly
ordered fields (`Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`), the Minkowski–Weyl
theorem over `ℝ` (`isConvexPolyhedron_iff_convexHull_add_hull`), a predicate
`TauCeti.IsRationalPolyhedron` for polyhedra cut out by lattice-rational inequalities
(`TauCeti/Analysis/Convex/Polyhedron/Rational/`, with intersections, preimages, faces and rational
cones), and in `TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.lean` the vertex criterion
`mem_extremePoints_iff_forall_tight` and the integrality of vertices for totally unimodular systems
of IntegerPolyhedraAndTotalUnimodularity. It has no integer hulls, Chvátal closures, Hilbert bases
of cones or total dual integrality. At the pins all of these are absent; 1.1, 1.2 and 1.3 state
what the routes here need.

Left to other roadmaps:

- IntegerPolyhedraAndTotalUnimodularity owns total unimodularity, the vertex criterion and the
  integrality of vertices for totally unimodular systems, the Hoffman–Kruskal theorem,
  Ghouila-Houri's characterisation, and the bipartite matching polytopes. Its vertex criterion 1.1
  is used in 4.1. Its scope section leaves total dual integrality, the Edmonds–Giles theorem and
  statements about the convex hull of the integer points of an unbounded polyhedron to other work;
  Layers 2 and 4 take these up.
- ConvexAnalysisAndDuality owns the Minkowski–Weyl theorem over `ℝ` (1.3), Farkas' lemma (1.4) and
  linear-programming duality (5.3). Its 1.4 is used in 1.1 and 1.2.
- TensorProductCombinatorics §1.3 lists, in prose, finite matrix Farkas certificates and finite
  generation of rational cones as adapters for its own polyhedra; 1.1 to 1.3 state these as
  theorems.

Not treated here: the Doignon–Bell–Scarf integer Helly theorem; Chvátal's theorem for unbounded
rational polyhedra (beyond Step B it needs, for a polyhedron without integral points, an integral
direction orthogonal to its recession cone and a unimodular change of coordinates); bounds on
Chvátal rank in terms of the matrix; the existence of totally dual integral descriptions
(Giles–Pulleyblank) and the structure description of totally dual integral systems by Hilbert bases;
integer analogues of Carathéodory's theorem; mixed-integer hulls, split closures and disjunctive
(big-M) formulations; the Hermite and Smith normal forms themselves.

Outside the scope: algorithms (Fourier–Motzkin as a procedure, cutting-plane methods, Hermite normal
form algorithms) and running times.

**Prior formalization.** The shared library PaperLib of google-deepmind/formal-papers (Apache-2.0,
commit `91adefe`) proves many of these results in Lean on top of Tau Ceti's current main, and this
roadmap restates for Tau Ceti results PaperLib has in Lean. In
`PaperLib/Optimization/IntegerProgramming`: `Basic.lean` defines `integerHull` and proves
`Matrix.farkas_affine` (1.1, over any linearly ordered field); `IntegerHull/MinkowskiWeyl.lean`
proves `exists_finset_conv_add_cone_of_isRationalPolyhedron` and
`isRationalPolyhedron_convexHull_add_cone` (1.2, 1.3 in the language of rational polyhedra);
`IntegerHull/ConeDuality.lean` proves `exists_finset_int_pointedCone_hull_eq` (integral generators
of rational cones); `IntegerHull/Meyer.lean` proves `isRationalPolyhedron_integerHull` and
`recessionCone_integerHull` (2.1, and the mixed-integer hull); `ChvatalGomory.lean` proves
`isRationalPolyhedron_elemCGClosure` (3.1); `ChvatalRank.lean` proves
`elemCGClosure_inter_hyperplane_subset` (one inclusion of 3.2) and
`exists_iteratedCGClosure_eq_integerHull` (3.3, bounded case), with Step A of the route of 3.3 as
`exists_iteratedCGClosure_eq_empty_of_disjoint_intPoints`. We found no PaperLib statement of 1.4,
1.5, 2.2, 2.3, 3.4, 4.1 or 4.2. In google-deepmind/formal-papers-2021 (commit `1f8df35`), the
formalization of H. Zhu's paper arXiv:2106.00295 proves the polyhedrality of Chvátal–Gomory
closures of Motzkin-decomposable sets with a rational recession cone, which contains 3.1
(`isRationalPolyhedron_cgClosure_of_isMotzkinDecomposable_of_isRationalPolyhedralCone`), and
transfers PaperLib's Meyer theorem to `EuclideanSpace ℝ (Fin n)`
(`isRationalPolyhedron_integerHullEuc_of_isRationalPolyhedron`), both in
`arxiv/2106.00295/Papers/arxiv_2106_00295/MotzkinDecomposable.lean`. The collection
prove2me/or-formalization-drive (commit `ebeba27`) contains
`envs/c5ea003/Solutions/Sol_LinearOptimization_integer_hull_is_polyhedron.lean` (the integer hull
of a nonempty polyhedron with integer data is a polyhedron with real data) and, in `envs/0df444a`,
a Chvátal closure `CookSensitivity.ChvatalRank.chvatalClosure` on `Fin n → ℚ` (the same rounding
definition as ours, over `ℚ`) with Chvátal-rank statements resting on a statement still open there
(`Sol_CookSensitivity_ChvatalRank_chvatalIter_eq_empty_of_no_integer_point.lean`). joshlf/pnp
(`PNP/ChvatalGomoryRankCore.lean`, commit `e2b67d8`) treats Chvátal–Gomory closures of inequality
lists over `[0, 1]ⁿ` in a proof-system setting. Outside Lean, the Isabelle AFP entry
Linear_Inequalities proves the integer hull theorem (`integer_hull_of_polyhedron`, theory
`Integer_Hull`).

**Relation to PaperLib.** PaperLib states polyhedra through `TauCeti.IsRationalPolyhedron`, which
is not at the Tau Ceti pin; here polyhedra are `intPolyhedron A b`. PaperLib's
`isRationalPolyhedron_iff_exists_int_matrix` shows that on `n → ℝ` with the standard lattice the
two describe the same sets. PaperLib's `elemCGClosure P` also requires `x ∈ P`;
`chvatalClosure` does not, following Thomas's definition as an intersection of rounded
half-spaces, and the two coincide on every `intPolyhedron` because there the closure lies
in the polyhedron. PaperLib's `integerHull` is the same set as ours. PaperLib states the recession
part of 2.1 with a recession cone `Set.recessionCone`, which the pinned Mathlib lacks; here it is
`recessionSet`.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Convex/Hull.lean`: `convexHull`. `Mathlib/Geometry/Convex/Cone/Pointed.lean`:
  `PointedCone.hull`. `Mathlib/Analysis/Convex/Extreme.lean`: `Set.extremePoints`.
- `Int.floor`, `Int.floor_add_intCast`, `Int.sub_one_lt_floor`; `irrational_sqrt_two`;
  `AddSubmonoid.closure`, `AddSubmonoid.exists_list_of_mem_closure`; `IsMaxOn`, `BddAbove`;
  `IsCompact.exists_isMaxOn`, `Metric.isCompact_of_isClosed_isBounded`,
  `Function.iterate_succ_apply'`; `Matrix.mulVec`, `Matrix.vecMul`, `Matrix.rank`, `Matrix.inv`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/HermiteNormalForm/Existence.lean`:
  `Matrix.exists_isHermiteDecomposition` (every `A : Matrix (Fin m) (Fin n) ℤ` has `A * U = [H | 0]`
  with `U ∈ GL_n(ℤ)` and `H` in Hermite normal form). `.../Decomposition.lean`:
  `Matrix.IsHermiteDecomposition.rank_eq` (the number of columns of `H` is `A.rank`).
  `.../Basic.lean`: `Matrix.IsHermiteNormalForm.det_pos` (a square matrix in Hermite normal form has
  positive determinant).
- `TauCeti/Algebra/Group/Submonoid/Finiteness.lean`: `AddSubmonoid.FG.comap` (for a finitely
  generated `M`, a cancellative `G` and a finitely generated `P ≤ G`, the preimage of `P` under
  `f : M →+ G` is finitely generated).
- `TauCeti/Geometry/Convex/Cone/Alternative.lean`: `TauCeti.exists_forall_dual_pos_iff` (over a
  linearly ordered field, a finite family admits a functional positive on all of it exactly when
  its only nonnegative linear relation is trivial).
- Named in the scope section, not used by a route: `TauCeti/Analysis/Convex/Polyhedron/Basic.lean`,
  `TauCeti.IsConvexPolyhedron`.

### From TauCetiRoadmap.IntegerPolyhedraAndTotalUnimodularity

- 1.1 `mem_extremePoints_iff_forall_tight` (for real `A : Matrix m n ℝ`, `b`, and `z` with
  `A z ≤ b`, `z` is a vertex of `{x | A x ≤ b}` exactly when every `c` annihilated by the rows tight
  at `z` is `0`), used in 4.1. The conventions for integral vectors and vertices are this roadmap's.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- 1.4 `exists_nonneg_mulVec_eq_iff` (for real `A`, `b`: `A x = b` has a solution `x ≥ 0` exactly
  when no `y` has `0 ≤ Aᵀ y` and `b ⬝ᵥ y < 0`), used in 1.1 and 1.2.

## References

- Rekha R. Thomas, *Integer Hulls of Rational Polyhedra*, lecture notes (Berlin, 2008),
  `sites.math.washington.edu/~thomas/teaching/m583_s2008_web/berlinnotes.pdf`: Lemma 2.2,
  Theorems 2.3, 2.7, Corollary 2.9 (pp. 8–9); Theorems 3.3, 3.6 (p. 11); Theorem 8.2,
  Lemma 8.5 (pp. 27–28); Example 9.2, Theorem 9.3 (p. 33); Theorems 10.11, 10.13, Corollary 10.12,
  Lemma 10.14, Theorem 10.16 (pp. 44–45); Example 11.4, Exercise 11.5 (pp. 47–48);
  Corollary 13.3 (p. 54).
- Dabeen Lee, *IE 631 Integer Programming*, Lecture 16 notes (KAIST, 2023),
  `dabeenl.github.io/IE631_lecture16_note.pdf`: Theorems 16.2 and 16.3 (p. 2).
- Volker Kaibel, *Basic Polyhedral Theory*, `arXiv:1001.2161v1` (2010): Theorems 21 and 22 (p. 9),
  the definition of total dual integrality in §2.2 (p. 10), and the attribution of Theorem 22 to
  R. R. Meyer (1974) on p. 13.
