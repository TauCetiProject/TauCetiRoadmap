# Roadmap: nonnegative polynomials and sums of squares

**Summary.** Every sum of squares of real polynomials is nonnegative on `ℝⁿ`; Hilbert showed in
1888 that the converse fails in general and holds in a few cases. This roadmap builds the
elementary theory around that dichotomy for real polynomials in finitely many variables: the
Gram matrix description of sums of squares, the Newton polytope of a sum of squares, the cases in
which nonnegative polynomials are sums of squares, the classical nonnegative polynomials that are
not, and Pólya's theorem on forms positive on the simplex.

The headline theorems are these.

- *Gram matrices and Newton polytopes.* A polynomial is a sum of squares of polynomials whose
  exponents lie in a finite set `M` exactly when it equals `∑_{α, β ∈ M} Q_{αβ} x^{α+β}` for a
  positive semidefinite matrix `Q`; if `f = ∑ qₖ²`, twice every exponent of every `qₖ` lies in the
  convex hull of the exponents of `f` (Reznick). Hence a sum of squares in `n` variables of degree
  at most `2d` is a sum of `C(n + d, d)` squares of polynomials of degree at most `d`.
- *Hilbert's positive cases.* A polynomial in one variable that is nonnegative on `ℝ` is a sum of
  two squares, and a polynomial of degree at most `2` that is nonnegative on `ℝⁿ` is a sum of
  squares.
- *Hilbert's negative cases.* The Motzkin polynomial `x⁴y² + x²y⁴ − 3x²y² + 1`, the Choi–Lam form
  `x⁴y² + y⁴z² + z⁴x² − 3x²y²z²` and Robinson's form are nonnegative and not sums of squares; and
  for `n ≥ 3` and degree `2d ≥ 6`, and for `n ≥ 4` and `2d ≥ 4`, some nonnegative form of degree
  `2d` in `n` variables is not a sum of squares.
- *Pólya's theorem with the Powers–Reznick bound.* Let `f = ∑_{|α| = d} a_α (d!/α!) x^α` be a form
  with `|a_α| ≤ L` and `f ≥ λ > 0` on the standard simplex. If `N + d > d(d − 1) L / (2λ)`, every
  monomial of degree `N + d` has a positive coefficient in `(x₁ + ⋯ + xₙ)^N f`. Consequently, if
  `p(x) = f(x₁², …, xₙ²)` is positive away from the origin, `(x₁² + ⋯ + xₙ²)^N p` is a sum of
  squares for some `N`.

The roadmap rests on Mathlib only: its sums of squares (`IsSumSq`), multivariate polynomials,
positive semidefinite matrices with their spectral theorem, convex hulls and the separation
theorem, and the homogenization of one-variable polynomials. It sits beside
HankelFormsAndRealMomentProblems, whose moment problems are dual to positivity of polynomials, and
it is a foundation for semidefinite relaxations of polynomial optimization and for
treatments of Hilbert's 17th problem and the Positivstellensätze.

Layer 1 treats Gram matrices and Newton polytopes. Layer 2 proves Hilbert's positive cases, the
quadratic case from the Gram matrix criterion; Layer 3 proves the counterexamples and the negative
half of Hilbert's theorem from the Newton polytopes. Layer 4, Pólya's theorem, is independent of
the others.

## Conventions

- Polynomials are Mathlib's `MvPolynomial σ ℝ`, with `σ` finite where the statements need it, and
  `Polynomial ℝ` in one variable. A *form* of degree `d` is a homogeneous polynomial of degree `d`
  (`MvPolynomial.IsHomogeneous`); the zero polynomial is a form of every degree.
- *Nonnegative* means `0 ≤ f(x)` for every `x : σ → ℝ` (`MvPolynomial.eval`).
- A *sum of squares* is Mathlib's inductive predicate `IsSumSq`. By induction on it, `IsSumSq f`
  holds exactly when `f = ∑_{k < m} qₖ²` for some finite family; `IsSumSq.sum_sq` gives the
  converse. Statements that count the squares or restrict their supports use the finite family.
- An exponent `α : σ →₀ ℕ` is placed in `σ → ℝ` as `exponentVector α = (α_j)_j`, and
  `newtonPolytope f` is the convex hull of the exponent vectors of the monomials with nonzero
  coefficient in `f`. The *degree* `|α|` of an exponent is `Finsupp.degree α`, the sum of its
  entries.
- `α! = ∏ⱼ αⱼ!`, and for `|α| = d` the multinomial coefficient `d!/α!` is
  `Nat.multinomial Finset.univ α`. The standard simplex is the set of `x` with `xᵢ ≥ 0` and
  `∑ xᵢ = 1`.
- Ring homomorphisms map sums of squares to sums of squares (induction on `IsSumSq`); this is used
  with evaluations of some variables and with renamings.

## Layer 1: Gram matrices and Newton polytopes

### 1.1 The Gram matrix criterion

`exists_sum_sq_iff_exists_posSemidef`: for `f : MvPolynomial σ ℝ` and a finite set `M` of
exponents, there are `m` and `q₀, …, q_{m−1}` with every exponent of every `qₖ` in `M` and
`f = ∑ₖ qₖ²` if and only if there is a positive semidefinite real matrix `Q` indexed by `M` with
`f = ∑_{α ∈ M} ∑_{β ∈ M} Q_{αβ} x^{α+β}` (Reznick 2000, §5b, statement (1), proved in Choi, Lam and
Reznick 1995; route written here).

Route. If `f = ∑ₖ qₖ²`, let `C_{kα}` be the coefficient of `x^α` in `qₖ` and `Q = Cᵀ C`, positive
semidefinite by `Matrix.posSemidef_conjTranspose_mul_self`; expanding the squares,
`∑ₖ qₖ² = ∑_{α, β} (∑ₖ C_{kα} C_{kβ}) x^{α+β}`. Conversely, `Matrix.posSemidef_iff_eq_sum_vecMulVec`
writes `Q = ∑_{k < m} vₖ vₖᵀ` with real vectors `vₖ` indexed by `M`; put
`qₖ = ∑_{α ∈ M} vₖ(α) x^α`, whose exponents lie in `M`, and the same expansion gives
`∑ₖ qₖ² = f`. For `M` empty both sides say `f = 0`.

**Checks.**
- `x² + 2xy + 2y² = (x + y)² + y²`, with `M` the exponents of `x` and `y` and Gram matrix
  `[[1, 1], [1, 2]]` (determinant `1`).
- The Gram matrix is not unique: with `M = {1, x, x²}`, `x⁴ + 1` has the Gram matrices with rows
  `(1, 0, c)`, `(0, −2c, 0)`, `(c, 0, 1)` for every real `c`, positive semidefinite exactly for
  `−1 ≤ c ≤ 0`; `c = −1` gives `(x² − 1)² + 2x²`.

*Needs:* Mathlib `Matrix.posSemidef_conjTranspose_mul_self`,
`Matrix.posSemidef_iff_eq_sum_vecMulVec`.

### 1.2 Newton polytopes of sums of squares

`exponentVector α` is the point `(α_j)_j` of `σ → ℝ`, and `newtonPolytope f` is the convex hull of
the points `exponentVector α` for `α` in the support of `f`.

`two_smul_exponentVector_mem_newtonPolytope`: let `σ` be finite, `s` a finite set of indices and
`f = ∑_{k ∈ s} qₖ²`. For `k ∈ s` and every exponent `α` of `qₖ`, `2 · exponentVector α` lies in
`newtonPolytope f`; that is, the Newton polytope of each `qₖ` lies in half that of `f` (Reznick
1978, as quoted in Reznick 2000, §5b, there for forms; route written here for all polynomials).

Route. Fix weights `w : σ → ℝ` and put `ℓ(γ) = ∑ⱼ wⱼ γⱼ`. If some `qₖ` is nonzero, let `μ` be the
largest value of `ℓ` on the exponents of all the `qₖ`, and let `Tₖ` be the part of `qₖ` made of
its monomials with `ℓ = μ`; some `Tₖ` is nonzero. In `∑ₖ qₖ²`, a monomial `x^γ` with `ℓ(γ) = 2μ`
arises only from pairs of monomials with `ℓ = μ` each, so the part of `f` on `{ℓ = 2μ}` is
`∑ₖ Tₖ²`. This is not zero: at a point where a nonzero `Tₖ` does not vanish (`MvPolynomial.funext`)
the sum of squares is positive. So `f` has an exponent `γ` with `ℓ(γ) = 2μ ≥ ℓ(2α)`. Thus no
linear functional separates `2 · exponentVector α` from the support of `f`. The convex hull of a
finite set is compact (`Set.Finite.isCompact_convexHull`), hence closed, and a point outside it is
strictly separated from it by a continuous linear functional (`geometric_hahn_banach_point_closed`);
on the finite-dimensional space `σ → ℝ` such a functional is `ℓ` for some weights. So
`2 · exponentVector α` lies in the hull.

**Checks.**
- `f = (x + 1)² + (x − 1)² = 2x² + 2`: `New(f) = [0, 2]`, and the exponents `0, 1` of the summands
  lie in `[0, 1]`; the cross terms `±2x` cancel.
- Twice an exponent of a summand need not be an exponent of `f`: `x⁴ + 1 = (x² − 1)² + 2x²` has
  summand exponents `0, 1, 2`, and `2 · 1 = 2` lies in `New(x⁴ + 1) = [0, 4]` although `x²` has
  coefficient `0` in `x⁴ + 1`.

*Needs:* Mathlib `MvPolynomial.funext`, `Set.Finite.isCompact_convexHull`,
`geometric_hahn_banach_point_closed`.

### 1.3 The number of squares

`exists_eq_sum_sq_choose`: if `f : MvPolynomial (Fin n) ℝ` is a sum of squares of total degree at
most `2d`, then `f = ∑ᵢ qᵢ²` for a family of `C(n + d, d)` polynomials `qᵢ` of total degree at
most `d` (Reznick 2000, §5b, statement (2), there as the equality of the least number of squares
with the least rank of a Gram matrix; this bound is proved here).

Route. Write `f = ∑_{k < m} qₖ²` (Conventions). By 1.2, every exponent `α` of every `qₖ` has
`2 · exponentVector α` in `New(f)`; the coordinate sum is a linear functional at most `2d` on the
support of `f`, so `|α| ≤ d`. Let `M` be the set of exponents of degree at most `d`; adding the
slack coordinate `d − |α|` identifies `M` with the multisets of size `d` on `n + 1` letters, so
`|M| = C(n + d, d)` (`Sym.card_sym_eq_choose`). By 1.1 there is a positive semidefinite `Q`
indexed by `M` with `f = ∑ Q_{αβ} x^{α+β}`. By the spectral theorem
(`Matrix.IsHermitian.spectral_theorem`) `Q = U D Uᵀ` with `U` orthogonal and `D` diagonal with
entries `≥ 0` (`Matrix.PosSemidef.eigenvalues_nonneg`), so `Q = Bᵀ B` with `B = D^{1/2} Uᵀ` square
of size `|M|`. Then `f = ∑_{β ∈ M} q′_β²` with `q′_β = ∑_{α ∈ M} B_{βα} x^α`, of degree at most
`d`; index `M` by `Fin (C(n + d, d))`.

**Checks.**
- `n = 1`, `d = 2`: `C(3, 2) = 3`, while 2.1 gives two squares in one variable; the bound is not
  sharp there.
- `f = 0` is the sum of `C(n + d, d)` copies of `0²`.

*Needs:* 1.1, 1.2; Mathlib `Sym.card_sym_eq_choose`, `Matrix.IsHermitian.spectral_theorem`,
`Matrix.PosSemidef.eigenvalues_nonneg`.

### Examples

- `(x² + y²)² · M(x, y) = (x³y + xy³ − 2xy)² (1 + x² + y²) + (x² − y²)²` for the Motzkin
  polynomial `M` of 3.1, so `(x² + y²)² M` is a sum of four squares, with summands `(x² − y²)`,
  `(x³y + xy³ − 2xy)`, `x (x³y + xy³ − 2xy)` and `y (x³y + xy³ − 2xy)`, while `M` itself is not
  (3.1).

### Dependencies

Mathlib `Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.posSemidef_iff_eq_sum_vecMulVec`,
`MvPolynomial.funext`, `Set.Finite.isCompact_convexHull`, `geometric_hahn_banach_point_closed`,
`Sym.card_sym_eq_choose`, `Matrix.IsHermitian.spectral_theorem`,
`Matrix.PosSemidef.eigenvalues_nonneg`.

## Layer 2: Hilbert's positive cases

### 2.1 One variable

`exists_eq_sq_add_sq_of_nonneg`: if `p : Polynomial ℝ` satisfies `p(x) ≥ 0` for every real `x`,
then `p = a² + b²` with `2 deg a ≤ deg p` and `2 deg b ≤ deg p` (Reznick 2000, §3a; route written
here).

Route, by strong induction on `deg p`. If `p = 0` take `a = b = 0`. If `p` has a real root `r`,
write `p = (X − r)^m g` with `g(r) ≠ 0`
(`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`). If `m` were odd, `p` would take both
signs near `r`, since `g` keeps the sign of `g(r)` there; so `m ≥ 2` is even and `p = (X − r)² p₁`,
where `p₁ ≥ 0` off `r` and so, by continuity, everywhere. Then `p₁ = a₁² + b₁²` and
`p = ((X − r) a₁)² + ((X − r) b₁)²`. If `p ≠ 0` has no real root and `deg p = 0`, `p` is a positive
constant `c = (√c)²`. Otherwise `p` has a complex root `u + iv` with `v ≠ 0`
(`Complex.exists_root`), its conjugate is a root as `p` is real, and `(X − u)² + v²` divides `p`:
`p = ((X − u)² + v²) p₁` with `p₁ ≥ 0`, because the quadratic factor is positive. With
`p₁ = a₁² + b₁²`, the identity `(s² + t²)(a² + b²) = (sa − tb)² + (sb + ta)²` for `s = X − u`,
`t = v` gives two squares. The degree bound: if `e` is the larger of `deg a`, `deg b` and
`a² + b² ≠ 0`, the coefficient of `x^{2e}` in `a² + b²` is a sum of one or two positive squares of
leading coefficients, so `deg p = 2e`.

**Checks.**
- `x⁴ − 2x³ + 3x² − 2x + 1 = (x² − x + 1)² + 0²`, and `x² + 1 = x² + 1²`.
- Two squares do not suffice in two variables: `x² + y² + 1` is not `a² + b²`, since `a` and `b`
  would be of degree at most `1` and the Gram matrix of `x² + y² + 1` on `{1, x, y}` is forced to be
  the identity, of rank `3`; 1.1 and the rank count show that three squares are needed.

*Needs:* Mathlib `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Complex.exists_root`.

Binary forms follow and are not stated as a separate target: a nonnegative form `f` of degree `2d`
in two variables has `f(t, 1) = a² + b²` by 2.1, and Mathlib's `Polynomial.homogenize`
(`Polynomial.homogenize_eq_of_isHomogeneous`, `Polynomial.homogenize_mul`) returns `f` as the sum
of the squares of the degree `d` forms of `a` and `b`.

### 2.2 Polynomials of degree at most two

`isSumSq_of_totalDegree_le_two`: for finite `σ`, a polynomial `f : MvPolynomial σ ℝ` of total
degree at most `2` that is nonnegative on `σ → ℝ` is a sum of squares (Reznick 2000, §3a, for
quadratic forms, and §2 for the passage between polynomials and forms; route written here).

Route. Write `f(x) = c + ∑ⱼ bⱼ xⱼ + ∑_{i ≤ j} c_{ij} xᵢ xⱼ` and let `G` be the symmetric matrix
indexed by `M = {0} ∪ {eⱼ}` with `G₀₀ = c`, `G₀ⱼ = Gⱼ₀ = bⱼ / 2`, `Gⱼⱼ = c_{jj}`,
`G_{ij} = G_{ji} = c_{ij} / 2` for `i < j`; then `f = ∑_{α, β ∈ M} G_{αβ} x^{α+β}`. For
`(t, v) ∈ ℝ × (σ → ℝ)`, the quadratic form of `G` is `t² f(v/t)` if `t ≠ 0`, which is `≥ 0`, and
`vᵀ A v = lim_{s → ∞} f(s v) / s² ≥ 0` if `t = 0`, where `A` is the block of degree-two
coefficients. So `G` is positive semidefinite and 1.1 makes `f` a sum of squares.

**Checks.**
- `x² − 2xy + 2y² − 2y + 1 = (x − y)² + (y − 1)²`; its Gram matrix on `{1, x, y}` has rows
  `(1, 0, −1)`, `(0, 1, −1)`, `(−1, −1, 2)` and eigenvalues `0, 1, 3`.
- The bound on the degree matters: the Motzkin polynomial of 3.1 has degree `6`.

*Needs:* 1.1.

### Examples

- `x⁶ + y⁶ = (x³)² + (y³)² = (x³ − 2xy²)² + (2x²y − y³)²`: a binary form with two representations
  as a sum of two squares.

### Dependencies

1.1; Mathlib `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Complex.exists_root`,
and for the remark on binary forms `Polynomial.homogenize_eq_of_isHomogeneous`,
`Polynomial.homogenize_mul`.

## Layer 3: nonnegative polynomials that are not sums of squares

The routes use 1.2 to restrict the exponents of the summands of a supposed sum of squares, and
then compare one coefficient ("term inspection", Reznick 2000, §4).

### 3.1 The Motzkin polynomial

`motzkin` is `M(x, y) = x²y²(x² + y² − 3) + 1 = x⁴y² + x²y⁴ − 3x²y² + 1`, and `not_isSumSq_motzkin`: `M` is not a sum of
squares (Reznick 2000, §4a, for the form `M(x, y, z)`; route written here). Its nonnegativity is
proved in Mathlib's `Counterexamples/Motzkin.lean`, outside the library, whose module docstring
names this statement as the property it does not prove.

Route. Suppose `M = ∑ₖ qₖ²`. The support of `M` is `{(4, 2), (2, 4), (2, 2), (0, 0)}` and
`New(M)` is the triangle with vertices `(0, 0)`, `(4, 2)`, `(2, 4)`. By 1.2 every exponent `α` of
every `qₖ` lies in the triangle with vertices `(0, 0)`, `(2, 1)`, `(1, 2)`, cut out by
`α₂ ≤ 2α₁`, `α₁ ≤ 2α₂`, `α₁ + α₂ ≤ 3`, whose lattice points are `(0, 0)`, `(1, 1)`, `(2, 1)`,
`(1, 2)`. Among these, the only pair with sum `(2, 2)` is `(1, 1) + (1, 1)`, so the coefficient of
`x²y²` in `∑ₖ qₖ²` is `∑ₖ cₖ²`, where `cₖ` is the coefficient of `xy` in `qₖ`. It equals `−3`, a
contradiction.

**Checks.**
- The four lattice points: `(1, 0)` and `(0, 1)` fail `α₂ ≤ 2α₁` or `α₁ ≤ 2α₂`, and every point
  with `α₁ + α₂ ≥ 4` fails the third inequality.
- `M(1, 1) = 0`, so `M` has minimum `0` and is not positive definite.

*Needs:* 1.2.

### 3.2 The Choi–Lam form

`choiLamS` is `S(x, y, z) = x⁴y² + y⁴z² + z⁴x² − 3x²y²z²`, and
`choiLamS_nonneg_and_not_isSumSq`: `S` is nonnegative and not a sum of squares (Reznick 2000, §4c,
from Choi and Lam 1977; route written here).

Route. Nonnegativity is the inequality of the arithmetic and geometric means
(`Real.geom_mean_le_arith_mean3_weighted` with weights `1/3`) for `x⁴y²`, `y⁴z²`, `z⁴x²`, whose
product is `(x²y²z²)³`. Suppose `S = ∑ₖ qₖ²`. `New(S)` is the triangle with vertices `(4, 2, 0)`,
`(0, 4, 2)`, `(2, 0, 4)`, in the plane of exponents of degree `6`, so by 1.2 every exponent `α` of
every `qₖ` has degree `3` and `2α = a (4, 2, 0) + b (0, 4, 2) + c (2, 0, 4)` with `a, b, c ≥ 0`,
`a + b + c = 1`. Solving, `9a = 4α₁ + α₂ − 2α₃`, `9b = −2α₁ + 4α₂ + α₃`, `9c = α₁ − 2α₂ + 4α₃`;
among the ten exponents of degree `3`, exactly `(2, 1, 0)`, `(0, 2, 1)`, `(1, 0, 2)` and
`(1, 1, 1)` make all three nonnegative. The only pair of these with sum `(2, 2, 2)` is
`(1, 1, 1) + (1, 1, 1)`, so the coefficient of `x²y²z²` in `∑ₖ qₖ²` is a sum of squares, but it
is `−3`.

**Checks.**
- `S(1, 1, 1) = 0`; `S(1, 2, 0) = 4 + 0 + 0 − 0 = 4`.
- The cyclic and anticyclic orders differ only by renaming: `x⁴z² + z⁴y² + y⁴x² − 3x²y²z²` is
  `S(x, z, y)`.

*Needs:* 1.2; Mathlib `Real.geom_mean_le_arith_mean3_weighted`.

### 3.3 Robinson's form

`robinson` is
`R(x, y, z) = x⁶ + y⁶ + z⁶ − (x⁴y² + x²y⁴ + x⁴z² + x²z⁴ + y⁴z² + y²z⁴) + 3x²y²z²`, and
`robinson_nonneg_and_not_isSumSq`: `R` is nonnegative and not a sum of squares (Reznick 2000, §4b,
from Robinson 1973; route written here).

Route. With `u = x²`, `v = y²`, `w = z²`,
`R = u(u − v)(u − w) + v(v − u)(v − w) + w(w − u)(w − v)`, Schur's expression. For `u ≥ v ≥ w ≥ 0`
(the expression is symmetric), the first two terms sum to `(u − v)² (u + v − w) ≥ 0` and the third
is `w (u − w)(v − w) ≥ 0`; so `R ≥ 0`. `R` vanishes on the ten points
`Z = {(1, ±1, ±1), (1, ±1, 0), (1, 0, ±1), (0, 1, ±1)}`. Suppose `R = ∑ₖ qₖ²`. `New(R)` is the
triangle with vertices `(6, 0, 0)`, `(0, 6, 0)`, `(0, 0, 6)`, so by 1.2 every `qₖ` is a form of
degree `3`, and `qₖ` vanishes on `Z` since `∑ₖ qₖ(z)² = R(z) = 0`. The ten values at the points of
`Z` of the ten cubic monomials form a nonsingular `10 × 10` matrix, so every `qₖ` is `0` and
`R = 0`, which is false (`R(1, 0, 0) = 1`).

**Checks.**
- The determinant of the evaluation matrix of the cubic monomials at `Z` is `±128`, the sign
  depending on the orders of rows and columns.
- `R(1, 1, 1) = 3 − 6 + 3 = 0` and `R(1, 1, 0) = 2 − 2 = 0`.

*Needs:* 1.2.

### 3.4 Hilbert's theorem, the negative half

`exists_nonneg_isHomogeneous_not_isSumSq`: if `n ≥ 3` and `d ≥ 3`, or `n ≥ 4` and `d ≥ 2`, there
is a nonnegative form of degree `2d` in `n` variables that is not a sum of squares (Hilbert 1888,
as stated in Reznick 2000, §3a and §2; route written here from the examples of 3.1 and of Choi
and Lam).

Route. (i) The Motzkin form `M₃ = x⁴y² + x²y⁴ + z⁶ − 3x²y²z²` in three variables is nonnegative
by the inequality of the means for `x⁴y²`, `x²y⁴`, `z⁶`, and is not a sum of squares: the ring
homomorphism fixing `x`, `y` and sending `z` to `1` maps it to the Motzkin polynomial, which 3.1
excludes. (ii) The Choi–Lam quartic `Q = x²y² + x²z² + y²z² + w⁴ − 4xyzw` in four variables is
nonnegative by the inequality of the means for its four positive terms, whose product is
`(xyzw)⁴` (`Real.geom_mean_le_arith_mean4_weighted`). It is not a sum of squares: by 1.2 the
summands are forms of degree `2` whose exponents `α` have `2α ∈ New(Q)`; `x²`, `y²`, `z²` are
excluded because no exponent of `Q` has an entry `4` in the first three places, and `xw`, `yw`,
`zw` because the only exponent of `Q` with two zero entries among the first three is `(0, 0, 0, 4)`.
So the summands lie in the span of `xy`, `xz`, `yz`, `w²`, no two of which multiply to `xyzw`,
while `Q` has coefficient `−4` there. (iii) If `g` in the variables `x₀, …` is a nonnegative form
of degree `2e` and not a sum of squares, neither is `x₀² g`, a nonnegative form of degree
`2e + 2`: if `x₀² g = ∑ₖ hₖ²`, by 1.2 every exponent of every `hₖ` has first entry at least `1`,
since every exponent of `x₀² g` has first entry at least `2`, so `hₖ = x₀ h′ₖ` and, cancelling
`x₀²` in the domain `MvPolynomial`, `g = ∑ₖ h′ₖ²`. (iv) Renaming the variables of a form in `m`
variables into `n ≥ m` variables (`MvPolynomial.rename` along `Fin.castLE`) keeps it homogeneous of
the same degree and nonnegative, and keeps it from being a sum of squares: the homomorphism sending
the new variables to `0` and fixing the others is a left inverse of the renaming and maps sums of
squares to sums of squares. For `n ≥ 3`, `d ≥ 3` apply (iii) `d − 3` times to `M₃` and then (iv);
for `n ≥ 4`, `d ≥ 2` apply (iii) `d − 2` times to `Q` and then (iv).

**Checks.**
- `x₀² M₃` with `x₀ = x`: `x⁶y² + x⁴y⁴ + x²z⁶ − 3x⁴y²z²`, of degree `8` in three variables.
- `Q(1, 1, 1, 1) = 3 + 1 − 4 = 0`.
- The cases left out are those of Hilbert's positive half: `n ≤ 2`, `d ≤ 1`, and `n = 3`, `d = 2`.

*Needs:* 1.2, 3.1; Mathlib `MvPolynomial.rename`, `Real.geom_mean_le_arith_mean3_weighted`,
`Real.geom_mean_le_arith_mean4_weighted`.

### Examples

- `M(x, y) · (x² + y²)²` is a sum of four squares (Layer 1 Examples): the Motzkin polynomial
  becomes a sum of squares after multiplication by a square, as Hilbert's 17th problem predicts.

### Dependencies

1.2; Mathlib `Real.geom_mean_le_arith_mean3_weighted`, `Real.geom_mean_le_arith_mean4_weighted`,
`MvPolynomial.rename`.

## Layer 4: Pólya's theorem

### 4.1 Pólya's theorem with the Powers–Reznick bound

`coeff_pos_of_lt`: let `f : MvPolynomial (Fin n) ℝ` be a form of degree `d`, `λ > 0` with
`λ ≤ f(x)` on the standard simplex, and `L` with `|coeff_α f| ≤ L · d!/α!` for every `α` (so that
`f = ∑_{|α| = d} a_α (d!/α!) x^α` with `|a_α| ≤ L`). If `d(d − 1)/2 · L < λ (N + d)`, then every
monomial of degree `N + d` has a positive coefficient in `(x₁ + ⋯ + xₙ)^N f` (Pólya 1928, through
Reznick 2000, §6; the bound is that of Powers and Reznick 2001, as quoted for `n = 2` in Tan 2018,
(1)–(2); route written here for every `n`).

Route. `N + d > 0`, since otherwise both sides of the hypothesis on `N` are `0`, and `L ≥ 0` by the
hypothesis on `L` at `α = 0`. Put
`t = 1/(N + d)`, fix `β` with `|β| = N + d` and `x = t β`, a point of the simplex. For
`|α| = d` let `(β)_α = ∏ᵢ βᵢ (βᵢ − 1) ⋯ (βᵢ − αᵢ + 1)` (`Nat.descFactorial`), so that
`0 ≤ t^d (β)_α ≤ x^α`. By the multinomial theorem (`Finset.sum_pow_eq_sum_piAntidiag`) the
coefficient of `x^β` in `(∑ xᵢ)^N f` is `∑_{α ≤ β} coeff_α f · N!/(β − α)!`, that is
`N! (N + d)^d / β! · F` with `F = ∑_{|α| = d} a_α (d!/α!) t^d (β)_α`. Counting sequences of `d`
distinct elements of a set of size `N + d` split into blocks of sizes `βᵢ` gives
`∑_{|α| = d} (d!/α!) (β)_α = (N + d)(N + d − 1) ⋯ (N + 1)`, the multinomial form of
Vandermonde's identity (`Nat.add_choose_eq`), so `∑_α (d!/α!) t^d (β)_α = ∏_{j < d} (1 − j t)`;
and `∑_α (d!/α!) x^α = (∑ xᵢ)^d = 1`. Hence
`F = f(x) − ∑_α a_α (d!/α!) (x^α − t^d (β)_α) ≥ λ − L (1 − ∏_{j < d} (1 − j t))`, each term
`x^α − t^d (β)_α` being nonnegative. As `0 ≤ j t < 1` for `j < d`, induction on `d` gives
`∏_{j < d} (1 − j t) ≥ 1 − t d(d − 1)/2`, so `F ≥ λ − L t d(d − 1)/2 > 0` by the hypothesis on
`N`, and the coefficient is positive.

**Checks.**
- `f = x² − xy + y²`: `a = (1, −1/2, 1)`, `L = 1`, `λ = 1/4` at `(1/2, 1/2)`, and the bound asks
  `N > 2`. It is attained: `(x + y) f = x³ + y³`, `(x + y)² f = x⁴ + x³y + xy³ + y⁴` has
  coefficient `0` at `x²y²`, and `(x + y)³ f = x⁵ + 2x⁴y + x³y² + x²y³ + 2xy⁴ + y⁵`.
- `f = x² − (19/10) xy + y²`: `L = 1`, `λ = 1/40`, the bound asks `N > 38`, and again `N = 38`
  leaves a coefficient `≤ 0` while `N = 39` makes all of them positive.
- A zero on the simplex rules out every `N`: `(x + y)^N (x − y)²` vanishes at `(1/2, 1/2)`, so it
  has a coefficient `≤ 0` for every `N`.

*Needs:* Mathlib `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.descFactorial`, `Nat.add_choose_eq`,
`Nat.multinomial`.

### 4.2 Even positive definite forms

`exists_isSumSq_sum_sq_pow_mul`: let `f : MvPolynomial (Fin n) ℝ` be a form of degree `d` and
`p(x) = f(x₁², …, xₙ²)` (`aeval (fun i => X i ^ 2) f`). If `p(x) > 0` for every `x ≠ 0`, then
`(x₁² + ⋯ + xₙ²)^N p` is a sum of squares for some `N` (Reznick 2000, §6; route written here).

Route. If `n = 0`, `N = 1` makes the product `0`. Otherwise the simplex is nonempty and compact
(closed and bounded, `Metric.isCompact_of_isClosed_isBounded`), and `f > 0` on it: for `y` in the
simplex, `x = (√yᵢ)ᵢ` is not `0` and `f(y) = p(x) > 0`. So `f` has a positive minimum `λ` there
(`IsCompact.exists_isMinOn`). Take `L` the largest `|a_α|` and `N` with
`d(d − 1)/2 · L < λ (N + d)`; this `L` satisfies the hypothesis of 4.1, since `f` has no exponent
of degree other than `d`. By 4.1 `(∑ yᵢ)^N f = ∑_β c_β y^β` with every `c_β > 0`. Substituting
`yᵢ = xᵢ²` (an algebra homomorphism) gives `(∑ xᵢ²)^N p = ∑_β (√c_β x^β)²`.

**Checks.**
- `p = x⁴ − x²y² + y⁴` (`f = u² − uv + v²`): `(x² + y²) p = x⁶ + y⁶` is a sum of squares of
  monomials, and `p` itself is `(x² − y²)² + x²y²`; `(x² + y²)² p = x⁸ + x⁶y² + x²y⁶ + y⁸`.
- The hypothesis cannot be dropped: `p = x² − 2y²` (`f = u − 2v`) is negative at `(0, 1)`, and so
  is every `(x² + y²)^N p`.
- The route needs a zero-free `p`: the Motzkin form `M₃` of 3.4 is even and nonnegative and
  vanishes at `(1, 1, 1)`, so no `(x² + y² + z²)^N M₃` has all its coefficients (as a polynomial in
  `x², y², z²`) positive.

*Needs:* 4.1; Mathlib `Metric.isCompact_of_isClosed_isBounded`, `IsCompact.exists_isMinOn`.

### Examples

- `f = x² − xy + y²` on the simplex: `(x + y)³ f` has coefficients `1, 2, 1, 1, 2, 1`.

### Dependencies

Mathlib `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.descFactorial`, `Nat.add_choose_eq`,
`Nat.multinomial`, `Metric.isCompact_of_isClosed_isBounded`, `IsCompact.exists_isMinOn`.

## Scope and ownership

This roadmap owns: the Gram matrix criterion (1.1); the Newton polytope of a sum of squares and its
definitions `exponentVector`, `newtonPolytope` (1.2); the number of squares (1.3); sums of two
squares in one variable (2.1); nonnegative polynomials of degree at most two (2.2); the Motzkin
polynomial, the Choi–Lam form `S` and Robinson's form with their failure to be sums of squares
(3.1–3.3); the negative half of Hilbert's 1888 theorem (3.4); Pólya's theorem with the
Powers–Reznick bound (4.1) and its consequence for even positive definite forms (4.2).

Already in Mathlib and therefore not targets: the predicate `IsSumSq` with its closure under sums
and products and the nonnegativity of sums of squares in ordered rings
(`Mathlib/Algebra/Ring/SumsOfSquares.lean`); formally real and semireal rings; the homogenization
of one-variable polynomials, which gives the binary forms of the remark after 2.1. The
nonnegativity of the Motzkin polynomial is proved in Mathlib's `Counterexamples/Motzkin.lean`,
which is not part of the library; 3.1 states only the other half.

Statements of other roadmaps that border this one: MixedHodgeModulesAndIrregularHodgeTheory
defines the Newton polytope of a Laurent polynomial at the origin, `conv({0} ∪ supp φ)`, a
different set from `newtonPolytope` here, which does not adjoin `0`.
HankelFormsAndRealMomentProblems characterizes moment sequences in one variable by positive
semidefinite Hankel matrices and leaves the Markov–Lukács description of polynomials nonnegative on
an interval outside its scope; 2.1 here is the description on the whole line, and nothing there is
restated. AsymptoticSpectra treats Strassen's duality theorem for preordered semirings, an
order-theoretic statement about semirings rather than about polynomials.

Outside the scope: Hilbert's theorem that nonnegative ternary quartics are sums of three squares of
quadratic forms; Artin's solution of Hilbert's 17th problem and the Artin–Schreier theory behind
it; the Positivstellensätze of Krivine, Stengle, Schmüdgen and Putinar; Habicht's and Reznick's
uniform denominators; Pfister's bound on the number of squares of rational functions; extremal
forms; algorithms and semidefinite programming.

**Prior formalization.** Several public Lean developments touch the objects of Layers 1 and 3.
None proves a target here.

- Mathlib, `Counterexamples/Motzkin.lean` (Apache-2.0; Jeremy Tan and Heather Macbeth; read at
  the pinned Mathlib): the lemma motzkin_polynomial_nonneg, the nonnegativity of the Motzkin
  polynomial in any ordered commutative ring, through the identity of the Layer 1 Examples. Its
  docstring names "not a sum of squares" as the property not proved there, which is 3.1.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0; Google
  DeepMind and contributors; read at commit 77fb06a), `FormalConjectures/HilbertProblems/17.lean`:
  `Hilbert17.f_not_sum_of_squares` states with `sorry` that the Motzkin polynomial, as an element
  of `MvPolynomial (Fin 2) ℝ` written in expanded form as `Hilbert17.f`, is not a sum of squares
  of a nonempty family; this is 3.1 in another form (here `IsSumSq`, and `motzkin` in factored
  form). `Hilbert17.hilbert_17th_problem_poly` states with `sorry` Hilbert's characterization of the
  pairs `(n, d)` for which every nonnegative form of degree `2d` is a sum of squares; 3.4 is its
  negative half and is proved here from 3.1. `Hilbert17.hilbert_17th_problem` states Artin's
  theorem with `sorry`, and `Hilbert17.f_nonneg` proves the nonnegativity of the Motzkin
  polynomial. The same repository proves `pfister_problem.variants.one` and
  `pfister_problem.variants.two` (Pythagoras numbers of rational function fields), outside the
  scope.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0, from JD Jones's `persistent-sos`,
  MIT; read at commit 6b2b998), `LeanPool/PersistentSOS/`: for one explicit quartic in fourteen
  variables built from the Choi–Lam quartic, `PersistentSOS.persistent_failure` proves that its
  exact minimum shift is nonnegative and not a sum of squares, by a moment functional;
  `PersistentSOS.choiLam_nonneg` proves the real inequality `Q ≥ 0` used in 3.4 (ii). Its `IsSOS` is
  a finite sum of squares in `MvPolynomial (Fin 14) ℝ`. The shifted quartic is not homogeneous,
  and nothing there states that a form is not a sum of squares, or treats the forms of Layer 3.
- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; Samuel
  Schlesinger; read at commit 83c1aa9),
  `CslibFrontier/Logics/Propositional/Algebraic/SumOfSquares/`: the sum-of-squares and
  Positivstellensatz refutation systems of proof complexity, with pseudo-expectations and degree
  lower bounds for parity, Tseitin and pigeonhole systems, without `sorry` in the files read.
  These concern refutations of systems of polynomial equations and inequalities, not
  nonnegativity on `ℝⁿ`, and state nothing about Gram matrices, Newton polytopes or the forms of
  Layer 3.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0 with a use restriction;
  Meta; read at commit 31cf578), `MathlibExt/Analysis/Numerical/SOSCertificate.lean`:
  `SOSCertificate.eval_gramPoly_nonneg`, that a polynomial `zᵀ Q z` with rational positive
  semidefinite `Q` is nonnegative on `ℝⁿ`; this is the easy direction of 1.1 composed with the
  nonnegativity of sums of squares, without supports or the converse.
- [sos](https://github.com/leanprover/sos) (Apache-2.0; Lean FRO; read at commit fb7ae41): a tactic
  that proves real inequalities from rational Gram certificates found numerically, with a
  half-Newton-polytope heuristic (`isInHalfNewton`) in its search; it states no theorem about
  Newton polytopes or Gram matrices in general.

An implementer may reuse `PersistentSOS.choiLam_nonneg` for 3.4 (ii) and the soundness lemmas of
`SOSCertificate` for the easy direction of 1.1; nothing else there proves or restates a target.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Ring/SumsOfSquares.lean`: `IsSumSq` (inductive; `[Mul R] [Add R] [Zero R]`),
  `IsSumSq.sum_sq` (`[CommSemiring R]`: `IsSumSq (∑ i ∈ I, a i ^ 2)`), `IsSumSq.nonneg`.
- `Mathlib/LinearAlgebra/Matrix/PosDef.lean`: `Matrix.posSemidef_conjTranspose_mul_self`
  (`(Aᴴ * A).PosSemidef` for `[StarOrderedRing R]`, `[Fintype m]`, `[Finite n]`).
- `Mathlib/Analysis/InnerProductSpace/Positive.lean`: `Matrix.posSemidef_iff_eq_sum_vecMulVec`
  (`[RCLike 𝕜]`, `[Finite n]`: `M.PosSemidef ↔ ∃ m v, M = ∑ i, vecMulVec (v i) (star (v i))`).
- `Mathlib/Analysis/Matrix/Spectrum.lean`: `Matrix.IsHermitian.spectral_theorem`
  (`[RCLike 𝕜] [Fintype n] [DecidableEq n]`, `A.IsHermitian`).
- `Mathlib/Analysis/Matrix/PosDef.lean`: `Matrix.PosSemidef.eigenvalues_nonneg`
  (`0 ≤ hA.1.eigenvalues i`).
- `Mathlib/Algebra/MvPolynomial/Funext.lean`: `MvPolynomial.funext` (`[CommRing R] [IsDomain R]
  [Infinite R]`: polynomials equal as functions are equal).
- `Mathlib/Analysis/Convex/Topology.lean`: `Set.Finite.isCompact_convexHull`.
- `Mathlib/Analysis/LocallyConvex/Separation.lean`: `geometric_hahn_banach_point_closed`
  (`Convex ℝ t → IsClosed t → x ∉ t → ∃ f u, f x < u ∧ ∀ b ∈ t, u < f b`).
- `Mathlib/Data/Sym/Card.lean`: `Sym.card_sym_eq_choose` (`[Fintype α]`:
  `Fintype.card (Sym α k) = (Fintype.card α + k - 1).choose k`).
- `Mathlib/Algebra/Polynomial/Div.lean`:
  `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd` (`p ≠ 0`).
- `Mathlib/Analysis/Complex/Polynomial/Basic.lean`: `Complex.exists_root`
  (`0 < f.degree → ∃ z, f.IsRoot z`).
- `Mathlib/Algebra/Polynomial/Homogenize.lean`: `Polynomial.homogenize`,
  `Polynomial.homogenize_eq_of_isHomogeneous`, `Polynomial.homogenize_mul`.
- `Mathlib/Analysis/MeanInequalities.lean`: `Real.geom_mean_le_arith_mean3_weighted`,
  `Real.geom_mean_le_arith_mean4_weighted` (nonnegative weights summing to `1`, nonnegative
  arguments).
- `Mathlib/Algebra/MvPolynomial/Rename.lean`: `MvPolynomial.rename`.
- `Mathlib/Data/Nat/Choose/Multinomial.lean`: `Finset.sum_pow_eq_sum_piAntidiag`
  (`(∑ i ∈ s, f i) ^ n = ∑ k ∈ s.piAntidiag n, Nat.multinomial s k * ∏ i ∈ s, f i ^ k i`);
  `Nat.multinomial` (same file); `Nat.descFactorial` (`Mathlib/Data/Nat/Factorial/Basic.lean`);
  `Nat.add_choose_eq` (`Mathlib/Data/Nat/Choose/Vandermonde.lean`, Vandermonde's identity).
- `Mathlib/Topology/MetricSpace/Bounded.lean`: `Metric.isCompact_of_isClosed_isBounded`
  (`[ProperSpace α]`); `Mathlib/Topology/Order/Compact.lean`: `IsCompact.exists_isMinOn`
  (nonempty compact set, continuous function).

### From Tau Ceti

No declaration of the pinned Tau Ceti library is used; its real algebraic geometry
(`TauCeti/Geometry/RealAlgebraic/`) treats sign determination and cylindrical decomposition, not
sums of squares.

## References

- B. Reznick, *Some concrete aspects of Hilbert's 17th problem*, in *Real Algebraic Geometry and
  Ordered Structures* (Baton Rouge, 1996), Contemp. Math. 253, Amer. Math. Soc., 2000, 251–272.
  Sections 2, 3a (one variable, binary and quadratic forms, Hilbert 1888), 4a–4c (Motzkin,
  Robinson, Choi–Lam), 5b (Newton polytopes and Gram matrices), 6 (Pólya's theorem).
- B. Reznick, *Extremal psd forms with few terms*, Duke Math. J. 45 (1978), 363–374.
- M. D. Choi, T. Y. Lam and B. Reznick, *Sums of squares of real polynomials*, Proc. Sympos. Pure
  Math. 58.2 (1995), 103–126.
- M. D. Choi and T. Y. Lam, *Extremal positive semidefinite forms*, Math. Ann. 231 (1977), 1–18.
- R. M. Robinson, *Some definite polynomials which are not sums of squares of real polynomials*,
  Selected questions of algebra and logic, Nauka, Novosibirsk, 1973, 264–282.
- D. Hilbert, *Über die Darstellung definiter Formen als Summe von Formenquadraten*, Math. Ann. 32
  (1888), 342–350.
- G. Pólya, *Über positive Darstellung von Polynomen*, Vierteljschr. Naturforsch. Ges. Zürich 73
  (1928), 141–145.
- V. Powers and B. Reznick, *A new bound for Pólya's theorem with applications to polynomials
  positive on polyhedra*, J. Pure Appl. Algebra 164 (2001), 221–229.
- Tan Ze Kang, *Degree bound of Pólya Positivstellensatz*, arXiv:1802.02752 (2018), equations
  (1)–(2).
