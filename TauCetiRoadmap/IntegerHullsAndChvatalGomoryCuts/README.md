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
  commutes with taking faces cut out by valid integer inequalities, and finitely many rounds
  reach the integer hull (Chvátal's theorem, here for every such polyhedron, bounded or not).
  The number of rounds is not bounded in terms of the dimension: the triangle with vertices
  `(0, 0)`, `(0, 1)`, `(k, 1/2)` needs at least `k`.
- *Integrality from duality.* If every integer linear function that attains its maximum on a
  rational polyhedron has an integer maximum, the polyhedron equals its integer hull;
  consequently so does the polyhedron of a totally dual integral system with integral right-hand
  side. Such a polyhedron need not have vertices; those it has are integral.

Supporting results are Farkas' lemma for valid inequalities, the Minkowski–Weyl theorem for
polyhedra of integer systems in both directions, and the uniqueness of the minimal Hilbert basis
of a pointed rational cone.

The roadmap builds on ScatteringDiagrams (its rational Minkowski–Weyl theorem for cones, from
which 1.2 and 1.3 are derived), on ConvexAnalysisAndDuality (Farkas' lemma) and on
IntegerPolyhedraAndTotalUnimodularity (its conventions for integral vectors and vertices). From
the pinned Tau Ceti library it uses the Hermite normal form, Gordan's lemma on finitely generated
monoids of lattice points, Gordan's theorem of the alternative and the standard integral lattice.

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
  `Set.extremePoints ℝ P`.
- **Integer hull.** `integerHull P` is `convexHull ℝ` of the integral points of `P`; it is empty
  when `P` has none.
- **Recession directions.** `recessionSet P` is the set of `y` with `x + t • y ∈ P` for all
  `x ∈ P` and `t ≥ 0`. For the empty set it is everything. It is the recession cone `rec(Q)` of
  ScatteringDiagrams §1.1.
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

The cone form is ScatteringDiagrams §1.1 (rational Minkowski–Weyl; see the supplier contracts):
in `(n → ℝ) × ℝ` with the lattice `(n → ℤ) × ℤ`, a cone cut out by finitely many rational
functionals is the cone hull of finitely many lattice vectors, and conversely. 1.2 and 1.3 are
the affine forms in matrix shape, obtained from it by homogenization.

Route. The lattice is integral by Tau Ceti's `TauCeti.Toric.isIntegralLattice_of_basis` (with the
standard bases) and `TauCeti.Toric.IsIntegralLattice.prod`. The cone
`K = {(x, t) | A x - t b ≤ 0, -t ≤ 0}` is cut out by integer functionals, so by ScatteringDiagrams
§1.1 it is the cone hull of finitely many lattice vectors `(gⱼ, tⱼ)`, and each `tⱼ ≥ 0` since
`(gⱼ, tⱼ) ∈ K`. Put `V = {gⱼ / tⱼ | tⱼ > 0}` and `R = {gⱼ | tⱼ = 0}`. A point `x` lies in the
polyhedron exactly when `(x, 1) ∈ K`; writing `(x, 1) = ∑ μⱼ (gⱼ, tⱼ)` with `μ ≥ 0` gives
`∑_{tⱼ > 0} μⱼ tⱼ = 1` and `x = ∑_{tⱼ > 0} (μⱼ tⱼ) (gⱼ / tⱼ) + ∑_{tⱼ = 0} μⱼ gⱼ`. Conversely
`(v, 1)` and `(r, 0)` lie in `K` for `v ∈ V`, `r ∈ R`. If the polyhedron is empty, no `tⱼ` is
positive (else `gⱼ / tⱼ` would be a point of it), so `V = ∅` and both sides are empty.

*Needs:* ScatteringDiagrams §1.1 (rational Minkowski–Weyl); Tau Ceti
`TauCeti.Toric.isIntegralLattice_of_basis`, `TauCeti.Toric.IsIntegralLattice.prod`; Mathlib
`PointedCone.hull`, `convexHull`.

### 1.3 Minkowski–Weyl with rational data: inequalities

Prove `exists_intPolyhedron_eq_convexHull_add_hull`: for finite sets `V` of rational and `R` of
integer vectors there are `k`, `C : Matrix (Fin k) n ℤ` and `d` with
`intPolyhedron C d = convexHull ℝ V + PointedCone.hull ℝ R` (Thomas, Theorems 2.3 and 3.3, with the
rationality remark after Lemma 2.2).

Route. For each `v ∈ V` choose a positive integer `Dᵥ` with `Dᵥ v` integral. The cone `K'` in
`(n → ℝ) × ℝ` generated by the lattice vectors `(Dᵥ v, Dᵥ)`, `v ∈ V`, and `(r, 0)`, `r ∈ R`, is by
ScatteringDiagrams §1.1 cut out by finitely many rational functionals, which after clearing
denominators are integer: `K' = {(x, t) | gₗ x + τₗ t ≥ 0 for l < k}`. Now
`x ∈ convexHull ℝ V + PointedCone.hull ℝ R` exactly when `(x, 1) ∈ K'`: from
`(x, 1) = ∑ λᵥ (Dᵥ v, Dᵥ) + ∑ μᵣ (r, 0)` with `λ, μ ≥ 0` follow `∑ λᵥ Dᵥ = 1` and
`x = ∑ (λᵥ Dᵥ) v + ∑ μᵣ r`, and conversely. So the rows `-gₗ` with right-hand sides `τₗ` give `C`
and `d`. If `V = ∅`, every generator has last coordinate `0`, no `(x, 1)` lies in `K'`, and both
sides are empty.

**Checks.**
- `V = {(0, 0), (0, 1)}`, `R = {(1, 0)}` in the plane give the strip `{x₀ ≥ 0, 0 ≤ x₁ ≤ 1}`.
- `V = ∅`, `R = {(1, 0)}`: the sum is empty, as `convexHull ℝ ∅ = ∅`.

*Needs:* ScatteringDiagrams §1.1 (rational Minkowski–Weyl); the lattice of 1.2; Mathlib
`PointedCone.hull`, `convexHull`.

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

1.1 uses ConvexAnalysisAndDuality 1.4. 1.2 and 1.3 use ScatteringDiagrams §1.1. 1.4 and 1.5 use
the pinned Tau Ceti library.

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

### 3.3 Chvátal's theorem

Prove `exists_iterate_chvatalClosure_eq_integerHull`: for `A : Matrix m n ℤ` and `b`, some `t` has
`chvatalClosure^[t] (intPolyhedron A b) = integerHull (intPolyhedron A b)`, bounded or not
(Schrijver's theorem, 1980, extending Chvátal's theorem of 1973 for bounded polyhedra: Thomas,
Theorem 10.16; Gerards, statement (5) and Remark (i)). (Proved here.)

Route. Write `Q⁽ˢ⁾ = chvatalClosure^[s] Q`. Three facts about the polyhedron `Q` of any integer
system are used throughout.

- *Iterates and faces.* By 3.1 and induction every `Q⁽ˢ⁾` is `intPolyhedron` of an integer
  system; `Q⁽ˢ⁺¹⁾ ⊆ Q⁽ˢ⁾`, and the integral points of `Q⁽ˢ⁾` are those of `Q`. By 3.2 and
  induction on `u`, if `c x ≤ k` (integral `c`, `k`) is valid on `Q⁽ˢ⁾`, then
  `chvatalClosure^[u] (Q⁽ˢ⁾ ∩ {c x = k}) = Q⁽ˢ⁺ᵘ⁾ ∩ {c x = k}`.
- *Attainment.* A linear function `ℓ` bounded above on a nonempty polyhedron `Q` of an integer
  system attains its maximum: by 1.2, `Q = conv V + cone R` with `V ≠ ∅`; `ℓ r ≤ 0` for `r ∈ R`,
  since otherwise `ℓ` is unbounded on `v + t r`; so `ℓ ≤ max_V ℓ` on `Q`, attained at a point of
  `V ⊆ Q`.
- *Peeling.* If `Q⁽ˢ⁾ ⊆ {c x ≤ k}` and `chvatalClosure^[u] (Q⁽ˢ⁾ ∩ {c x = k}) = ∅`, then
  `Q⁽ˢ⁺ᵘ⁺¹⁾ ⊆ {c x ≤ k - 1}`. Indeed `Q⁽ˢ⁺ᵘ⁾ ⊆ {c x < k}` by the first fact; if it is empty so is
  its closure, and otherwise `γ = max c x < k` on it by attainment, the inequality `c x ≤ γ` is
  valid, and its cut is `c x ≤ ⌊γ⌋ ≤ k - 1`.

*Step A (no integral points).* For every finite type `ι` and integer system on `ι` whose polyhedron
`Q` has no integral point, some `Q⁽ᵗ⁾` is empty. Induction on the cardinality `N` of `ι`. If `ι` is
empty, `ι → ℝ` is one point, which is integral, so `Q = ∅`. Otherwise, if `Q = ∅` take `t = 0`;
else write `Q = conv V + cone R` by 1.2, with `V ≠ ∅` and `R` integral.

*A bounded integral direction.* Suppose the ℚ-span of `R` were all of `ι → ℚ`. Then `R` contains a
basis `r₁, …, r_N` of it (Mathlib `exists_linearIndependent`); the matrix with these rows has a
nonzero rational determinant, so they are a basis of `ι → ℝ` too. For `x ∈ Q` write
`-x = ∑ μᵢ rᵢ` and choose integers `Nᵢ ≥ -μᵢ`; then `z = ∑ Nᵢ rᵢ` is integral and
`z = x + ∑ (Nᵢ + μᵢ) rᵢ ∈ x + cone R ⊆ Q`, which is impossible. So the ℚ-span of `R` is proper, a
nonzero linear functional on `ι → ℚ` vanishes on it (Mathlib `Submodule.exists_le_ker_of_lt_top`),
and clearing denominators gives a nonzero `c : ι → ℤ` with `c ⬝ᵥ r = 0` for `r ∈ R`. On
`v + cone R` the value `c x` is `c v`, so `c x` lies between the minimum and the maximum of `c` on
`V` for every `x ∈ Q`.

*Change of coordinates.* Reindex `ι` by `Fin N` (a permutation of the coordinates, under which
closures correspond by the argument below with a permutation matrix for `U`) and apply Tau Ceti's
`Matrix.exists_isHermiteDecomposition` to the one-row matrix `c`: `c U = [h | 0]` with `U`
unimodular and `h` a `1 × 1` matrix in Hermite normal form (its size is `rank c = 1` by
`Matrix.IsHermiteDecomposition.rank_eq`), so `h` is a positive integer by
`Matrix.IsHermiteNormalForm.det_pos`. With `y = U⁻¹ x` we get `c x = h y₀`. The set
`Q' = {y | U y ∈ Q}` is `intPolyhedron (A U) b`, it has no integral point because `U` and `U⁻¹` are
integral, and `α ≤ y₀ ≤ β` on it for some reals `α`, `β`. Closures commute with this change: a
pair `(c', d)` is valid on `{y | U y ∈ S}` exactly when `(c' U⁻¹, d)` is valid on `S`, and
`c' ↦ c' U⁻¹` is a bijection of integer vectors; so `Q'⁽ᵗ⁾ = {y | U y ∈ Q⁽ᵗ⁾}`, and it suffices
to empty some `Q'⁽ᵗ⁾`.

*Peeling the coordinate.* The inequality `y₀ ≤ β` is valid on `Q'`, so `Q'⁽¹⁾ ⊆ {y₀ ≤ ⌊β⌋}`.
Suppose `Q'⁽ˢ⁾ ⊆ {y₀ ≤ k}` with `k ∈ ℤ`. The face `F = Q'⁽ˢ⁾ ∩ {y₀ = k}` lies in the hyperplane
`H = {y₀ = k}`. *Slicing:* for `S ⊆ H`, the closure of `S` is the lift to `H` of the closure,
computed on the coordinates `ι' = {j // j ≠ 0}`, of the restriction of `S` to `ι'`: the cuts
`±y₀ ≤ ±k` keep the closure in `H`; an inequality valid on the restriction lifts with `c₀ = 0`; and
an inequality `c y ≤ d` valid on `S` reads `∑_{j ≠ 0} c_j y_j ≤ d - c₀ k` there, whose cut
`⌊d - c₀ k⌋ = ⌊d⌋ - c₀ k` is the original cut on `H`. The restriction of `F` is the polyhedron of
the integer system obtained by substituting `y₀ = k`, and it has no integral point (one would lift
to an integral point of `Q'`). By induction, as `ι'` has `N - 1` elements, its `u`-th closure is
empty for some `u`, so by slicing `chvatalClosure^[u] F = ∅`, and by peeling
`Q'⁽ˢ⁺ᵘ⁺¹⁾ ⊆ {y₀ ≤ k - 1}`. After finitely many steps `k < α` and
`Q'⁽ˢ⁾ ⊆ Q' ∩ {y₀ < α} = ∅`.

*Step B.* If `P` has no integral point, Step A applies. Otherwise, by 2.1,
`integerHull P = intPolyhedron C d` is nonempty and has the recession directions of `P`. Fix a row
`(c, δ)` of `(C, d)`. By 1.2, `P = conv V + cone R`; each `r ∈ R` is a recession direction of `P`,
hence of `integerHull P`, on which `c x ≤ δ`, so `c r ≤ 0`, and `c x ≤ max_V c` on `P`. So
`P⁽¹⁾ ⊆ {c x ≤ k}` for some integer `k`. While `k > δ`, the face `F = P⁽ˢ⁾ ∩ {c x = k}` is the
polyhedron of an integer system (add the rows `c`, `-c`) without integral points (those of `P`
satisfy `c x ≤ δ`); Step A gives `u` with `chvatalClosure^[u] F = ∅`, and peeling gives
`P⁽ˢ⁺ᵘ⁺¹⁾ ⊆ {c x ≤ k - 1}`. So some `P⁽ˢ⁾` satisfies `c x ≤ δ`. The iterates decrease; taking the
largest `s` over the finitely many rows gives `P⁽ˢ⁾ ⊆ integerHull P` (with no rows, `s = 0` and
`integerHull P` is everything), and the reverse inclusion holds for every `s` by the facts at the
head of this layer.

**Checks.**
- `P = [0, 1/2]` (rows `-x ≤ 0`, `2 x ≤ 1`): `P⁽¹⁾ = {0} = integerHull P`.
- The half-strip of 2.1's Check (rows `(-1, 0)`, `(0, 2)`, `(0, -2)`, right-hand sides `0, 1, 1`)
  is unbounded: the cuts `x₁ ≤ ⌊1/2⌋ = 0` and `-x₁ ≤ 0` give `P⁽¹⁾ = {x₀ ≥ 0, x₁ = 0}`, its integer
  hull.
- The line `2 x₀ + 4 x₁ = 1` (rows `(2, 4)`, `(-2, -4)`, right-hand sides `1, -1`) has no integral
  point; `x₀ + 2 x₁ ≤ 1/2` and `-x₀ - 2 x₁ ≤ -1/2` are valid, with cuts `x₀ + 2 x₁ ≤ 0` and
  `-x₀ - 2 x₁ ≤ -1`, so `P⁽¹⁾ = ∅`.
- Rationality is needed beyond integer systems: for the cone of 2.3 every iterate is closed (the
  cone itself for `t = 0`, an intersection of closed half-spaces for `t ≥ 1`), while its integer
  hull is not closed, so no `t` gives equality.

*Needs:* 1.2, 2.1, 3.1, 3.2; Tau Ceti `Matrix.exists_isHermiteDecomposition`,
`Matrix.IsHermiteDecomposition.rank_eq`, `Matrix.IsHermiteNormalForm.det_pos`; Mathlib
`exists_linearIndependent`, `Submodule.exists_le_ker_of_lt_top`, `Function.iterate_succ_apply'`.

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

3.1 uses 1.1. 3.2 uses 1.1. 3.3 uses 1.2, 2.1, 3.1, 3.2 and the pinned Hermite
decomposition. 3.4 uses only Mathlib.

## Layer 4: integrality through optimal values

### 4.1 Integral optimal values force integral polyhedra

Prove `integerHull_eq_of_forall_isMaxOn`: for `A : Matrix m n ℚ`, `b : m → ℚ` and
`P = {x | A x ≤ b}`, if every `c : n → ℤ` that attains its maximum on `P` (at some `x₀ ∈ P`) has
`c x₀` an integer, then `integerHull P = P` (Thomas, Lemma 8.5, (5) ⇒ (1), through (6) ⇒ (3) ⇒ (1);
a maximum that is finite is attained, so the hypothesis is item (5)).

Route. Multiplying each row of `A` and `b` by a positive integer gives integer data with the same
polyhedron, so 2.1 applies to `P` and to the sets `L_T` below. `integerHull P ⊆ P` as `P` is convex.
For a set `T` of rows let `L_T = {x | A_T x = b_T}`.

*Step 1: an affine set `L_T` that is nonempty and contained in `P` has an integral point.* If `T` is
empty, `L_T` is everything and contains `0`. Otherwise suppose `L_T` has no integral point. Then
1.5 gives a rational `y` on `T` with `y ᵥ* A_T` integral and `y ⬝ᵥ b_T` not an integer. Let `D > 0`
be an integer with `D A` and `D b` integral; replacing `y` by `y + D w` for a vector `w` of natural
numbers keeps both properties, so take `y ≥ 0`. Put `c = y ᵥ* A_T`. For `x ∈ P`,
`c x = y ⬝ᵥ (A_T x) ≤ y ⬝ᵥ b_T`, with equality on `L_T ⊆ P`, so `c` attains the maximum
`y ⬝ᵥ b_T` on `P`, which is not an integer, against the hypothesis.

*Step 2: such an `L_T` lies in `integerHull P`.* Take an integral `p ∈ L_T` (Step 1). By 2.1 applied
to `L_T`, its integer hull is nonempty and has the recession directions of `L_T`, among them every
`x - p` with `x ∈ L_T` (as `A_T (x - p) = 0`). So `x = p + (x - p) ∈ integerHull L_T`, and
`integerHull L_T ⊆ integerHull P` since `L_T ⊆ P`.

*Step 3: every `x ∈ P` lies in `integerHull P`,* by downward induction on the number of rows tight
at `x`; let `T` be that set. If `L_T ⊆ P`, Step 2 applies, as `x ∈ L_T`. Otherwise pick
`y ∈ L_T \ P` and put `e = y - x ≠ 0`, so `A_T e = 0`. The rows outside `T` are strict at `x`, so
`x + t e ∈ P` for small `t ≥ 0`; let `t₊ < 1` be the largest such `t` (`P` is closed). At
`x⁺ = x + t₊ e` the rows of `T` and at least one more are tight, so `x⁺ ∈ integerHull P` by
induction. If `x - t e ∈ P` for all `t ≥ 0`, then `A (-e) ≤ 0` (a row with `Aᵢ (-e) > 0` would fail
for large `t`), so `-e` is a recession direction of `P`, hence by 2.1 of the nonempty
`integerHull P`, and `x = x⁺ + t₊ (-e) ∈ integerHull P`. Otherwise the largest
`t₋ > 0` with `x - t₋ e ∈ P` gives, in the same way, `x⁻ = x - t₋ e ∈ integerHull P`, and `x` is the
convex combination `(t₋ x⁺ + t₊ x⁻) / (t₊ + t₋)`.

A vertex of a polyhedron equal to its integer hull is integral, since Mathlib's
`extremePoints_convexHull_subset` puts the extreme points of a convex hull in the generating set;
this is the vertex form of the statement (Thomas, Remark 8.6 (1)).

**Checks.**
- `P = {x ≤ 1/2}` in `ℝ¹`: `c = 1` attains the maximum `1/2`, and `integerHull P = {x ≤ 0} ≠ P`.
- The line `{x ∈ ℝ² | x₀ ≤ 1/2, -x₀ ≤ -1/2}` has no vertex; `c = (1, 0)` attains the maximum
  `1/2`, and the integer hull is empty.
- With no rows, `P = ℝⁿ`: only `c = 0` attains a maximum, `0`, and `integerHull ℝⁿ = ℝⁿ`. An empty
  `P` satisfies the hypothesis and both sides are empty. With no columns, `P` is empty or the one
  point of `n → ℝ`, which is integral.

*Needs:* 1.5, 2.1; Mathlib `convexHull`, `extremePoints_convexHull_subset`.

### 4.2 Total dual integrality

`IsTDI A b` holds when for every `c : n → ℤ`, whenever `min {y ⬝ᵥ b | y ≥ 0, y ᵥ* A = c}` over real
`y` is attained, it is attained at a vector of natural numbers; this is the optimisation form of
total dual integrality (Thomas, Theorem 10.11). It agrees with the usual definition (Kaibel, §2.2:
an integral optimal dual solution whenever `max {c x | A x ≤ b}` is finite, every system with an
empty polyhedron counting as totally dual integral): by linear-programming duality the minimum is
attained exactly when that maximum is finite, and when the polyhedron is empty Farkas' lemma gives
`y ≥ 0` with `y ᵥ* A = 0` and `y ⬝ᵥ b < 0`, so no minimum is attained. Prove
`integerHull_eq_of_isTDI`: if `IsTDI A b` and `b` is integral, then `{x | A x ≤ b}` equals its
integer hull (Thomas, Corollary 10.12; Kaibel, Theorem 25 (2); Kaibel credits the notion of
total dual integrality to Edmonds and Giles).

Route. By 4.1 it suffices that an integer `c` attaining its maximum at `x₀ ∈ P` has `c x₀ ∈ ℤ`.
By 1.1 there is `u ≥ 0` with `u ᵥ* A = c` and `u ⬝ᵥ b ≤ c x₀`. Every `y ≥ 0` with `y ᵥ* A = c`
has `y ⬝ᵥ b ≥ y ⬝ᵥ (A x₀) = c x₀ ≥ u ⬝ᵥ b`, so `u` attains the minimum and `u ⬝ᵥ b = c x₀`. By
`IsTDI` a natural vector `y` attains it too, and `y ⬝ᵥ b` is an integer.

**Checks.**
- An integral right-hand side is needed: `A = (1)`, `b = 1/2` is totally dual integral (for
  `c ≥ 0` the only feasible `y` is `c`; for `c < 0` there is none), and `{x ≤ 1/2}` is not its
  integer hull `{x ≤ 0}`.
- Total dual integrality is not necessary: `A = (2)`, `b = 2` gives `{x ≤ 1}`, its own integer
  hull, but for `c = 1` the only feasible `y` is `1/2`.

*Needs:* 1.1, 4.1.

### Examples

- `[0, 1]` with the rows `-x ≤ 0`, `x ≤ 1` is totally dual integral: for `c ≥ 0` the minimum of
  `y₂` over `y ≥ 0`, `-y₁ + y₂ = c` is attained only at `(0, c)`, and for `c < 0` at `(-c, 0)`.
  It is its own integer hull, and its vertices `0` and `1` are integral.
- The half-plane `{x ∈ ℝ² | x₀ ≤ 1}` (one row `(1, 0)`, `b = 1`) is totally dual integral: a
  feasible `y` needs `c₁ = 0` and `c₀ ≥ 0`, and then `y = c₀` is the only one. By 4.2 it is the
  convex hull of its integral points; it has no vertex.

### Dependencies

4.1 uses 1.5 and 2.1. 4.2 uses 1.1 and 4.1.

## Scope and ownership

This roadmap owns: Farkas' lemma for valid inequalities over `ℝ` (1.1); Minkowski–Weyl for
polyhedra of integer systems in matrix form, in both directions (1.2, 1.3); the minimal Hilbert
basis of a pointed rational cone (1.4); the integer Farkas lemma (1.5); the integer hull theorem
with recession directions (2.1); attainment for integer programs (2.2); the irrational example
(2.3); polyhedrality of the Chvátal closure (3.1), closures of faces (3.2), Chvátal's theorem for
every polyhedron of an integer system (3.3) and the unbounded rank example (3.4); the equality of
a polyhedron with its integer hull from integral optimal values and from total dual integrality
(4.1, 4.2).

Already in the libraries and not restated here:

- Tau Ceti's Hermite normal form (`Matrix.IsHermiteNormalForm`, its existence and uniqueness), the
  finiteness of preimages of finitely generated monoids (`AddSubmonoid.FG.comap`, the slack form of
  Gordan's lemma, which gives a finite Hilbert basis of every rational cone), Gordan's theorem of
  the alternative (`TauCeti.exists_forall_dual_pos_iff`), the predicate
  `TauCeti.IsConvexPolyhedron`, of which every `intPolyhedron` is an instance, and the predicate
  `TauCeti.Toric.IsLatticeRational` for cones generated by finitely many lattice vectors.
- Mathlib's `PointedCone.DualFG` (dually finitely generated cones) and the Farkas lemma
  `ProperCone.hyperplane_separation` for closed cones.

At the pins there is no affine Farkas lemma, no predicate for rational polyhedra, no vertex
criterion for systems of inequalities, and no integer hulls, Chvátal closures or total dual
integrality; 1.1 states the Farkas form the routes need.

Left to other roadmaps:

- ScatteringDiagrams §1.1 owns the rational Minkowski–Weyl theorem for cones (a cone in a space
  with an integral lattice is cut out by finitely many rational functionals exactly when it is the
  cone hull of finitely many lattice vectors), the homogenization of a polyhedron and its
  recession cone `rec(Q)`, which is the set `recessionSet` here. 1.2 and 1.3 are derived from it:
  they are the affine statements in matrix form, with integer `A` and `b`, finitely many rational
  points `V` and integer directions `R`; their cases `b = 0` and `V = {0}` are contained in that
  section and are not separate targets here.
- IntegerPolyhedraAndTotalUnimodularity owns total unimodularity, the vertex criterion and the
  integrality of vertices for totally unimodular systems, the Hoffman–Kruskal theorem,
  Ghouila-Houri's characterisation, and the bipartite matching polytopes. Its scope section
  leaves total dual integrality, the Edmonds–Giles theorem and statements about the convex hull of
  the integer points of an unbounded polyhedron to other work; Layers 2 and 4 take these up.
- ConvexAnalysisAndDuality owns the Minkowski–Weyl theorem over `ℝ` (1.3), Farkas' lemma (1.4) and
  linear-programming duality (5.3). Its 1.4 is used in 1.1.
- TensorProductCombinatorics §1.3 owns, as adapters for its own polyhedra, Fourier–Motzkin
  projection with equality elimination, clearing denominators, finite generation of rational cones
  and the finite matrix Farkas certificate of infeasibility with nonnegative inequality multipliers
  and unrestricted equality multipliers. None of these is restated or used here; 1.1 is the
  valid-inequality form of Farkas' lemma for a nonempty polyhedron, which that section does not
  state.

Not treated here: the Doignon–Bell–Scarf integer Helly theorem; bounds on Chvátal rank in terms of
the matrix; the existence of totally dual integral descriptions (Giles–Pulleyblank) and the
structure description of totally dual integral systems by Hilbert bases; integer analogues of
Carathéodory's theorem; mixed-integer hulls, split closures and disjunctive (big-M) formulations;
the Hermite and Smith normal forms themselves.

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
`exists_iteratedCGClosure_eq_integerHull` (the bounded case of 3.3), with the bounded case of
Step A of the route of 3.3 as `exists_iteratedCGClosure_eq_empty_of_disjoint_intPoints`. We found
no PaperLib statement of 1.4, 1.5, 2.2, 2.3, 3.4, 4.1 or 4.2. In google-deepmind/formal-papers-2021
(commit `1f8df35`), the formalization of H. Zhu's paper arXiv:2106.00295 proves the polyhedrality
of Chvátal–Gomory closures of Motzkin-decomposable sets with a rational recession cone, which
contains 3.1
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
- `extremePoints_convexHull_subset`; `exists_linearIndependent`,
  `Submodule.exists_le_ker_of_lt_top`.
- `Int.floor`, `Int.floor_add_intCast`, `Int.sub_one_lt_floor`; `irrational_sqrt_two`;
  `AddSubmonoid.closure`, `AddSubmonoid.exists_list_of_mem_closure`; `IsMaxOn`, `BddAbove`;
  `Function.iterate_succ_apply'`; `Matrix.mulVec`, `Matrix.vecMul`, `Matrix.rank`, `Matrix.inv`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/HermiteNormalForm/Existence.lean`:
  `Matrix.exists_isHermiteDecomposition` (every `A : Matrix (Fin m) (Fin n) ℤ` has `A * U = [H | 0]`
  with `U ∈ GL_n(ℤ)` and `H` in Hermite normal form). `.../Decomposition.lean`:
  `Matrix.IsHermiteDecomposition.rank_eq` (the number of columns of `H` is `A.rank`).
  `.../Basic.lean`: `Matrix.IsHermiteNormalForm.det_pos` (a square matrix in Hermite normal form has
  positive determinant). Used in 1.5 and 3.3.
- `TauCeti/Geometry/Toric/Algebraic/Lattice.lean`: `TauCeti.Toric.IsIntegralLattice`,
  `TauCeti.Toric.isIntegralLattice_of_basis` (a lattice map carrying a `ℤ`-basis to an `ℝ`-basis is
  an integral lattice) and `TauCeti.Toric.IsIntegralLattice.prod` (products of integral lattices),
  used in 1.2 and 1.3 for the lattice `(n → ℤ) × ℤ` in `(n → ℝ) × ℝ`.
- `TauCeti/Algebra/Group/Submonoid/Finiteness.lean`: `AddSubmonoid.FG.comap` (for a finitely
  generated `M`, a cancellative `G` and a finitely generated `P ≤ G`, the preimage of `P` under
  `f : M →+ G` is finitely generated).
- `TauCeti/Geometry/Convex/Cone/Alternative.lean`: `TauCeti.exists_forall_dual_pos_iff` (over a
  linearly ordered field, a finite family admits a functional positive on all of it exactly when
  its only nonnegative linear relation is trivial).
- Named in the scope section, not used by a route: `TauCeti/Analysis/Convex/Polyhedron/Basic.lean`,
  `TauCeti.IsConvexPolyhedron`; `TauCeti/Geometry/Toric/Algebraic/Cone/Basic.lean`,
  `TauCeti.Toric.IsLatticeRational`.

### From TauCetiRoadmap.ScatteringDiagrams

- §1.1, the bullet "Rational Minkowski–Weyl", in its words: "a pointed cone in a finite-dimensional
  real vector space, no norm being used and lineality allowed, is finitely generated
  (`Submodule.FG`) iff it is `PointedCone.DualFG` for the pairing with `Module.Dual ℝ V`, and for a
  lattice-rational cone the generators and defining functionals can be taken rational. Hence
  rational polyhedra with zero offsets are the finitely generated lattice-rational
  `PointedCone`s". Its lattice is an integral lattice `i : N → V` (`IsIntegralLattice`), and a
  functional is rational when it is a rational multiple of a lattice character. Its
  `Suggested.lean` states the real equivalence as `PointedCone.fg_iff_dualFG`; the rational part is
  a target of its README. Used in 1.2 and 1.3. The same section defines the recession cone
  `rec(Q) = {v | ∀ x ∈ Q, ∀ t ≥ 0, x + t v ∈ Q}`, the set `recessionSet` here.

### From TauCetiRoadmap.IntegerPolyhedraAndTotalUnimodularity

- No statement is used. The convention `∀ j, ∃ k : ℤ, x j = k` for integral vectors, vertices as
  points of `Set.extremePoints ℝ P`, and polyhedra written `A.map (↑) *ᵥ x ≤ b` are that roadmap's.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- 1.4 `exists_nonneg_mulVec_eq_iff` (for real `A`, `b`: `A x = b` has a solution `x ≥ 0` exactly
  when no `y` has `0 ≤ Aᵀ y` and `b ⬝ᵥ y < 0`), used in 1.1.

## References

- Rekha R. Thomas, *Integer Hulls of Rational Polyhedra*, lecture notes (Berlin, 2008),
  `sites.math.washington.edu/~thomas/teaching/m583_s2008_web/berlinnotes.pdf`: Lemma 2.2,
  Theorems 2.3, 2.7 (pp. 8–9); Theorems 3.3, 3.6 (p. 11); Theorem 8.2, Lemma 8.5, Remark 8.6
  (pp. 27–29); Example 9.2, Theorem 9.3 (p. 33); Theorems 10.11, 10.13, Corollary 10.12,
  Lemma 10.14, Theorem 10.16 (pp. 44–46); Example 11.4, Exercise 11.5 (pp. 47–48);
  Corollary 13.3 (p. 54).
- Dabeen Lee, *IE 631 Integer Programming*, Lecture 16 notes (KAIST, 2023),
  `dabeenl.github.io/IE631_lecture16_note.pdf`: Theorems 16.2 and 16.3 (p. 2).
- Volker Kaibel, *Basic Polyhedral Theory*, `arXiv:1001.2161v1` (2010): Theorems 21 and 22 (p. 9),
  the definition of total dual integrality in §2.2 and Theorem 25 (p. 10), and on p. 13 the
  attribution of Theorem 22 to R. R. Meyer (1974) and of total dual integrality to Edmonds and
  Giles.
- A. M. H. Gerards, *On cutting planes and matrices*, in: Polyhedral Combinatorics, DIMACS Series in
  Discrete Mathematics and Theoretical Computer Science 1 (1990), pp. 29–32,
  `ir.cwi.nl/pub/2341/2341D.pdf`: statement (5) (Schrijver's theorem, 1980) and Remark (i)
  (Chvátal's bounded case, 1973), p. 30.
