# Roadmap: polynomial remainder sequences and resultants

**Summary.** This roadmap builds the algebra of division and elimination for univariate
polynomials. Over a field, on distinct nodes `a_i, …, a_{i+n}`, the interpolant is Newton's form
`∑_{k ≤ n} c_k (X − a_i) ⋯ (X − a_{i+k−1})`, where `c_k` is the coefficient of `X^k` of the
interpolant on `a_i, …, a_{i+k}`, and these coefficients satisfy the recurrence of divided
differences: the coefficient on `a_i, …, a_{i+k+1}` is the coefficient on `a_{i+1}, …, a_{i+k+1}`
minus the coefficient on `a_i, …, a_{i+k}`, divided by `a_{i+k+1} − a_i`. Over every commutative
ring, pseudo-division gives `lc(g)^δ f = q g + r` with `δ = deg f + 1 − deg g` and
`deg r < deg g` for `g ≠ 0`, unique when `lc(g)` is not a zero divisor, with every common divisor
of `f` and `g` dividing `r`, and commuting with every ring homomorphism that preserves both
degrees.

Over a field the extended Euclidean algorithm, written with Mathlib's division, gives remainders
`rᵢ` and cofactors `sᵢ, tᵢ` with `sᵢ f + tᵢ g = rᵢ`, `sᵢ tᵢ₊₁ − tᵢ sᵢ₊₁ = (−1)ⁱ` and
`gcd(rᵢ, rᵢ₊₁) = gcd(f, g)` for every `i`; for `f ≠ 0` the length `ℓ` (the last nonzero
remainder) exists, is unique and is at most `deg g + 1`, `r_ℓ` is a scalar multiple of the gcd,
Mathlib's `EuclideanDomain.xgcdAux` returns the triple `(r_ℓ, t_ℓ, s_ℓ)`, and `sᵢ` has the degree
`deg g − deg rᵢ₋₁` for `2 ≤ i ≤ ℓ + 1`; if moreover `deg g ≤ deg f`, then `tᵢ` has the degree
`deg f − deg rᵢ₋₁` for `1 ≤ i ≤ ℓ + 1`, and the quotient degrees satisfy
`∑ (deg qᵢ + 1) = deg f − deg r_ℓ + ℓ ≤ deg f + deg g + 1`. Mathlib's signed remainder sequence is
the Euclidean one with the signs `+, +, −, −, …`, and the pseudo-remainder sequence is the
Euclidean one up to nonzero scalars.

For `f ≠ 0` over a field, `f = lc(f) ∏ gᵢⁱ` with `gᵢ` the product of the monic irreducible
factors of multiplicity exactly `i`, uniquely among families of monic, squarefree, pairwise
coprime polynomials; if `char F = 0` or `deg f < char F`, then `gcd(f, f′) = ∏ gᵢ^{i−1}`,
`f / gcd(f, f′) = lc(f) ∏ gᵢ`, and Yun's algorithm computes every `gᵢ` by gcds alone. The
Mason–Stothers theorem holds over every field with the number `n₀(abc)` of distinct roots in an
algebraic closure: if `a + b + c = 0`, `a` and `b` are coprime and `a′, b′, c′` are not all `0`,
then `max(deg a, deg b, deg c) + 1 ≤ n₀(abc)`. It gives Davenport's inequality
`deg f + 2 ≤ 2 deg(f³ − g²)` for coprime `f, g`, not both constant, when `2, 3 ≠ 0`.

For the Bézout matrix of HypergeometricMotives §3.8 at size `deg f`, with `deg g ≤ deg f`, the
rank is `deg f − deg gcd(f, g)` over every field, and over a real closed field the signature is
the Cauchy index of `g/f`; both follow from a Euclidean step that holds over every ordered
field. The resultant of `f, g` at formal degrees `m ≥ deg f` and `n ≥ deg g`, not both `0`,
vanishes under a specialization `φ : A →+* K` into an algebraically closed field exactly when the
coefficients of `f` at `m` and of `g` at `n` both vanish under `φ` or the specialized polynomials
have a common root;
the resultant of two binomials is `(−1)^{(r+1)s} (a^{s/d} − b^{r/d})^d`, and Swan's formula gives
the discriminant of every trinomial `Xⁿ + aXᵏ + b` over every commutative ring.

The roadmap rests on Mathlib's interpolation with its two-node recurrence, Euclidean division and
extended gcd, signed remainder sequence, normalized factorization, radical, abc theorem, resultant
and discriminant, signature of quadratic forms and matrix rank, and on Tau Ceti's Cauchy index,
Tarski query, discriminant under base change and root-product formula. It takes the Bézout matrix
and its determinant identity from [HypergeometricMotives] §3.8, identifies its Newton coefficients
with the divided differences of [SplinesAndMultiresolution] §1 on distinct real nodes, and places
itself next to the subresultants of [RealAlgebraicGeometry] Layer 2.

Layer 1 builds Newton's form of the interpolating polynomial; Layer 2 pseudo-division; Layer 3 the
Euclidean algorithm and remainder sequences; Layer 4 squarefree decomposition and Yun's
algorithm; Layer 5 the Mason–Stothers theorem; Layer 6 rank and signature of the Bézout matrix;
and Layer 7 resultants under specialization, binomial resultants and trinomial discriminants.

## Conventions

- **Polynomials.** `R` is a commutative ring, `F` and `K` are fields. Degrees are `natDegree`, so
  the zero polynomial has degree `0` and every statement that must exclude it says so; where a
  degree formula must see `⊥`, the statement uses `degree`. `lc` is `leadingCoeff`.
- **Division.** `/` and `%` in `F[X]` are Mathlib's Euclidean division, with `p / 0 = 0` and
  `p % 0 = p`; `gcd` is the normalized (monic, or `0`) gcd of `F[X]`.
- **Resultants.** `Polynomial.resultant` with its formal degrees, written `Res_{m,n}(f, g)`;
  written without them it is taken at the actual degrees. Mathlib's convention gives
  `Res(X − a, g) = g(a)`.
- **Interpolation.** Nodes and values are sequences `a, b : ℕ → F`, and the interpolant on
  `a_i, …, a_{i+k}` is Mathlib's `Lagrange.interpolate` on the index set `Finset.Ico i (i + k + 1)`.
  Its coefficient of `X^k` is called the Newton coefficient on `a_i, …, a_{i+k}`; it is not a
  definition of this roadmap.
- **Junk values.** On nodes that are not distinct Mathlib's interpolant is not an interpolant, and
  the statements of Layer 1 assume injective nodes. After the first zero remainder the Euclidean
  sequences continue with junk values (`r_{ℓ+2} = r_ℓ % 0 = r_ℓ`); the invariants of 3.1 hold for
  every index, and the degree statements of 3.2 are made up to `ℓ + 1`. The pseudo-remainder by
  `0` is `0`, and the pseudo-quotient by `0` is `f` for constant `f` and `0` otherwise. `yunV f 0`
  and `yunW f 0` are `0`, and the Yun statements are made for `i ≥ 1`.
- **Bézout matrix.** The Bézout matrix of size `d` is the definition of
  [HypergeometricMotives] §3.8, the coefficient matrix of `(f(X) g(Y) − f(Y) g(X))/(X − Y)`, with
  rows indexed by powers of `X`; `Suggested.lean` carries a verbatim copy, so the theorems of
  that roadmap apply here as stated. It agrees with BPR's Bezoutian (Notation 9.3, p. 326).
- **Signatures.** The signature of a symmetric matrix `M` is `sigPos − sigNeg` of
  `Matrix.toQuadraticForm'`, cast to `ℤ`. The Cauchy index is Tau Ceti's `Polynomial.cauchyIndex`
  on `Set.univ`, with a positive contribution for a jump from `−∞` to `+∞`.

## Layer 1: Newton's form of the interpolating polynomial

### 1.1 Newton's form

*Needs:* Mathlib `Lagrange.interpolate`, `Lagrange.nodal`, `Lagrange.nodalWeight`,
`Lagrange.interpolate_eq_add_interpolate_erase`, `Lagrange.coeff_eq_sum`,
`Lagrange.eval_interpolate_at_node`, `Lagrange.degree_interpolate_lt`,
`Lagrange.eq_interpolate_of_eval_eq`; [SplinesAndMultiresolution] §1.1–1.2 for the comparison.

For nodes `a : ℕ → F` and values `b : ℕ → F`, write `c(i, k)` for the Newton coefficient on
`a_i, …, a_{i+k}`: the coefficient of `X^k` of the interpolant on the index set
`Finset.Ico i (i + k + 1)`. On one node, `c(i, 0) = b_i`.

- **Recurrence** (`coeff_interpolate_Ico_succ`): on distinct nodes `a_i, …, a_{i+k+1}`, with
  `D = a_{i+k+1} − a_i`, `c(i, k + 1) = (c(i + 1, k) − c(i, k)) / D` (Mignotte–Ştefănescu,
  §1.7.3, Remark after (36), p. 51).
- **Adding a node** (`interpolate_Ico_sub_C_coeff_mul_nodal`): on distinct nodes
  `a_i, …, a_{i+n+1}`, the interpolant on all nodes minus
  `c(i, n + 1) (X − a_i) ⋯ (X − a_{i+n})` is the interpolant on `a_i, …, a_{i+n}`.
- **Newton's form** (`interpolate_Ico_eq_sum_C_coeff_mul_nodal`): on distinct nodes
  `a_i, …, a_{i+n}`, the interpolant is `∑_{k ≤ n} c(i, k) (X − a_i) ⋯ (X − a_{i+k−1})`
  (Mignotte–Ştefănescu, (36), p. 51; von zur Gathen–Gerhard, Exercise 5.11, p. 134; for equally
  spaced nodes, Prasolov, p. 135).

The Neville–Aitken recurrence is Mathlib's: on distinct nodes `a_i, …, a_{i+k+1}`, the interpolant
is `((X − a_i) q − (X − a_{i+k+1}) p) / (a_{i+k+1} − a_i)`, where `p` and `q` interpolate on the
nodes without the last and without the first node. This is
`Lagrange.interpolate_eq_add_interpolate_erase` for the first and the last index, and it is not a
target here. The Newton coefficient is linear in the values because Mathlib's
`Lagrange.interpolate` is a linear map.

Corollaries in prose:
- **Explicit formula.** On distinct nodes, `c(i, k) = ∑_j b_j ∏_{l ≠ j} (a_j − a_l)⁻¹`, the sum of
  the values times Mathlib's `Lagrange.nodalWeight`. It is `Lagrange.coeff_eq_sum` applied to the
  interpolant, whose degree is at most `k` by `Lagrange.degree_interpolate_lt` and whose value at
  the node of index `j` is `b_j` by `Lagrange.eval_interpolate_at_node`.
- **Polynomials.** If `deg f ≤ k` and `b_j = f(a_j)` on distinct nodes `a_i, …, a_{i+k}`, then
  `c(i, k)` is the coefficient of `X^k` of `f`, and it vanishes when `deg f < k`: the interpolant
  is `f` by `Lagrange.eq_interpolate_of_eval_eq`.
- **Comparison with the real divided difference.** Over `ℝ`, for `f : ℝ → ℝ` and distinct nodes
  `a_i, …, a_{i+k}` with `b_j = f(a_j)`, `c(i, k)` is the divided difference of
  [SplinesAndMultiresolution] §1.1 of `f` at the nodes `j ↦ a_{i+j}`: this is the
  leading-coefficient statement of [SplinesAndMultiresolution] §1.2, after reindexing the nodes by
  `j ↦ i + j`. On distinct real nodes the recurrence above is then the recursion that defines
  that divided difference; here it holds over every field.

*Proof route.* Recurrence: in `Lagrange.interpolate_eq_add_interpolate_erase` for the first index
`i` and the last index `i + k + 1`, the index sets without the last and without the first index
are `Finset.Ico i (i + k + 1)` and `Finset.Ico (i + 1) (i + k + 2)`, the two interpolants `p` and
`q` on them have degree at most `k` (`Lagrange.degree_interpolate_lt`), and the interpolant is
`(p (X − a_{i+k+1}) − q (X − a_i)) / (a_i − a_{i+k+1})`; its coefficient of `X^{k+1}` is the
difference of the coefficients of `X^k` of `q` and `p` divided by `a_{i+k+1} − a_i`. Adding a
node: the difference has degree at most `n`, because the two terms have degree at most `n + 1`
and the same coefficient of `X^{n+1}`, and it takes the values `b_j` at `a_i, …, a_{i+n}`, where
the nodal polynomial vanishes (`Lagrange.eval_interpolate_at_node`); it is the interpolant on
these nodes by `Lagrange.eq_interpolate_of_eval_eq`. Newton's form follows by induction on `n`
from adding a node; at `n = 0` both sides are the constant `b_i`.

**Checks.**
- `k = 0`, nodes `2, 5`, values `4, 10`: the interpolant is `2X`, and
  `c(0, 1) = (10 − 4)/(5 − 2) = 2`.
- Nodes `0, 1, 2, 3` with the values `1, 3, 7, 13` of `X² + X + 1`: `c(0, 0) = 1`, `c(0, 1) = 2`.
- Same data: `c(0, 2) = (c(1, 1) − c(0, 1))/(2 − 0) = (4 − 2)/2 = 1`, the leading coefficient.
- Same data: `c(0, 3) = (c(1, 2) − c(0, 2))/(3 − 0) = (1 − 1)/3 = 0`.
- Same data: Newton's form gives `1 + 2X + 1 · X(X − 1) + 0 = X² + X + 1`.
- Nodes not starting at index `0`: `(a₁, a₂, a₃) = (1, 3, 4)` with values `2, 0, 5`. The
  interpolant is `2X² − 9X + 9`, and `c(1, 2) = (c(2, 1) − c(1, 1))/(4 − 1) = (5 − (−1))/3 = 2`.
- Same data, adding a node: `2X² − 9X + 9 − 2(X − 1)(X − 3) = 3 − X`, the interpolant on `1, 3`.
- Same data, Newton's form: `2 − (X − 1) + 2(X − 1)(X − 3) = 2X² − 9X + 9`.
- Same data, explicit formula: `2/((1 − 3)(1 − 4)) + 0 + 5/((4 − 1)(4 − 3)) = 1/3 + 5/3 = 2`.
- Same data, Mathlib's recurrence: `p = 3 − X`, `q = 5X − 15`, and
  `((X − 1) q − (X − 4) p)/3 = 2X² − 9X + 9`.
- Polynomials: for `f = 2X³ − X + 4` and the nodes `−1, 0, 2, 5`, `c = 2` on the four nodes; on
  the five nodes `3, −1, 0, 2, 5` the coefficient of `X⁴` is `0`.
- Comparison: nodes `0, 1, 3` with the values `0, 1, 27` of `y³` give
  `c(0, 2) = (13 − 1)/3 = 4`, the value in the Checks of [SplinesAndMultiresolution] §1.2.
- `n = 0`: the interpolant on one node is the constant `b_i`, and Newton's form has one term.
- Negative control (recurrence): the nodes `0, 1, 0` are not injective; with values `1, 2, 5`,
  `Lagrange.interpolate` on the three indices is `2X²`, so the left side is `2`, while the right
  side is `(−3 − 1)/0 = 0`.
- Negative control (adding a node), same data: the left side is `2X² − 2X(X − 1) = 2X`, while the
  interpolant on the nodes `0, 1` with values `1, 2` is `X + 1`.
- Negative control (Newton's form), same data: the right side is
  `1 + X + 2X(X − 1) = 2X² − X + 1`, not `2X²`.

### Dependencies

Mathlib's Lagrange interpolation; [SplinesAndMultiresolution] §1.1–1.2 for the comparison only.

## Layer 2: pseudo-division

### 2.1 The pseudo-division theorem

*Needs:* Mathlib polynomial arithmetic.

**Definition** (`pseudoDivModAux`, `pseudoQuo`, `pseudoRem`): with `δ = deg f + 1 − deg g`
(natural subtraction), the loop runs `δ` steps from `(0, f)`; the step treating the index
`j` replaces `(q, r)` by `(lc(g) q + c Xʲ, lc(g) r − c Xʲ g)` with `c` the coefficient of
`X^{deg g + j}` in `r`, for `j = δ − 1, …, 0`. The pseudo-quotient and the pseudo-remainder are
the two components (Winkler, Theorem 2.2.2, p. 40, and Definition 2.2.1, p. 41).

- **The identity** (`C_leadingCoeff_pow_mul_eq`): over every commutative ring,
  `lc(g)^δ f = q g + r`, with no hypothesis on `g` (Bourbaki, Algebra, Ch. IV, §1, no. 6,
  Proposition 10, p. A.IV.10; Mishra, Theorem 5.2.1, p. 168).
- **Degree** (`degree_pseudoRem_lt`): for `g ≠ 0`, `deg r < deg g`, in `degree`.
- **Uniqueness** (`eq_pseudoQuo_of_eq`): if `lc(g)` is not a zero divisor and
  `lc(g)^δ f = q′ g + r′` with `deg r′ < deg g`, then `q′` and `r′` are the pseudo-quotient and
  the pseudo-remainder (Bourbaki, loc. cit.).

Derived in `Suggested.lean` from the admitted identity, as API and not as a target:
- **Common divisors** (`dvd_pseudoRem`): over every commutative ring, every common divisor of `f`
  and `g` divides the pseudo-remainder, because `r = lc(g)^δ f − q g`.

Corollaries in prose: for monic `g` the pseudo-quotient and pseudo-remainder are Mathlib's
`/ₘ` and `%ₘ`, and over a field, for `g ≠ 0`, they are `lc(g)^δ (f / g)` and `lc(g)^δ (f % g)`;
both are `eq_pseudoQuo_of_eq` with Mathlib's division identities
(`Polynomial.modByMonic_add_div`, `EuclideanDomain.mod_eq_sub_mul_div`). For `g = 0` the
pseudo-quotient of a nonzero constant `f` is `f`, not `0`.

*Proof route.* The identity holds for the intermediate pairs: after `k` steps
`lc(g)^k f = q g + r`, by induction. The coefficient `c` is chosen so that each step kills the
coefficient of `X^{deg g + j}` of `r` without creating higher ones, so after all steps
`deg r < deg g` for `g ≠ 0`. Uniqueness: the difference of two representations gives
`(q − q′) g = r′ − r`; a nonzero `q − q′` would give degree at least `deg g` on the left because
`lc(g)` is regular.

**Checks.**
- `f = X³ + 1`, `g = tX + 1` over `ℤ[t]`: `δ = 3` and the pseudo-quotient is `t²X² − tX + 1`.
- Same pair: the pseudo-remainder is `t³ − 1`.
- `f = X³ + 1`, `g = 2X² + 1` over `ℤ`: `δ = 2` and `4(X³ + 1) = 2X (2X² + 1) + (4 − 2X)`.
- `g = 0`: `pseudoRem (X² + 1) 0 = 0`, consistent with `0³ (X² + 1) = 0`, while `(X² + 1) % 0`
  is `X² + 1`.
- `deg f < deg g`: `f = X + 1`, `g = X³`: `δ = 0`, `q = 0`, `r = X + 1`.
- Negative control (uniqueness): over `ℤ/4`, `g = 2X`, `f = X`: `2X = 1 · 2X + 0 = 3 · 2X + 0`;
  the hypothesis that `lc(g)` is not a zero divisor is needed.
- Negative control (field corollary): `f = 7`, `g = 0` over `ℚ`: `δ = 1` and the pseudo-quotient
  is `7`, while `0¹ · (7 / 0) = 0`; the corollary needs `g ≠ 0`.

### 2.2 Base change

*Needs:* 2.1.

- **Base change** (`map_pseudoQuo_pseudoRem`): for `φ : R →+* S` that preserves the degrees of `f`
  and of `g`, the image of the pseudo-quotient and of the pseudo-remainder of `f` by `g` are the
  pseudo-quotient and pseudo-remainder of the images.

*Proof route.* `δ` is unchanged, and each step of the loop commutes with `φ`, since `φ` maps
`lc(g)` to `lc(g.map φ)` and coefficients to coefficients.

**Checks.**
- `f = X³ + 1`, `g = tX + 1` over `ℤ[t]` and `t ↦ 2`: the images of `t²X² − tX + 1` and `t³ − 1`
  are `4X² − 2X + 1` and `7`, and `8(X³ + 1) = (4X² − 2X + 1)(2X + 1) + 7`.
- `φ` the identity: both conjuncts are trivial.
- Negative control: `f = X²`, `g = tX + 1`, `t ↦ 0` drops the degree of `g`: specializing the
  pseudo-remainder `1` gives `1`, while the pseudo-remainder of `X²` by `1` is `0`.

### Dependencies

Mathlib's polynomial arithmetic; Layer 2 does not use Layer 1.

## Layer 3: the Euclidean algorithm and remainder sequences

### 3.1 Remainders and cofactors

*Needs:* Mathlib Euclidean division, `EuclideanDomain.mod_eq_sub_mul_div`.

**Definitions** (`xgcdRemainder`, `xgcdCofactorLeft`, `xgcdCofactorRight`, `IsXgcdLength`):
`r₀ = f`, `r₁ = g`, `rᵢ₊₂ = rᵢ % rᵢ₊₁`; `s₀ = 1`, `s₁ = 0`, `t₀ = 0`, `t₁ = 1`, and
`sᵢ₊₂ = sᵢ − qᵢ₊₁ sᵢ₊₁`, `tᵢ₊₂ = tᵢ − qᵢ₊₁ tᵢ₊₁` with `qᵢ₊₁ = rᵢ / rᵢ₊₁`; `ℓ` is a length if
`r₀, …, r_ℓ ≠ 0` and `r_{ℓ+1} = 0` (von zur Gathen–Gerhard, Algorithm 3.6, p. 48). The step is
that of Mathlib's `EuclideanDomain.xgcdAux`, which returns only the final triple; the statements
below are index-wise, and 3.2 identifies the final triple with Mathlib's.

- **Bézout invariant** (`xgcdCofactorLeft_mul_add_xgcdCofactorRight_mul`): `sᵢ f + tᵢ g = rᵢ` for
  every `i` (von zur Gathen–Gerhard, Lemma 3.8 (iv), p. 49).
- **Determinant** (`xgcdCofactor_det`): `sᵢ tᵢ₊₁ − tᵢ sᵢ₊₁ = (−1)ⁱ` for every `i` (Lemma 3.8 (v),
  p. 49).
- **Gcd invariance** (`gcd_xgcdRemainder`): `gcd(rᵢ, rᵢ₊₁) = gcd(f, g)` for every `i`
  (Lemma 3.8 (iii), p. 49).
- **Cofactor gcd** (`gcd_xgcdRemainder_xgcdCofactorRight`): `gcd(rᵢ, tᵢ) = gcd(f, tᵢ)` for every
  `i` (Lemma 3.8 (vi), p. 49).

Corollary in prose: `f = (−1)ⁱ (tᵢ₊₁ rᵢ − tᵢ rᵢ₊₁)` and `g = (−1)^{i+1} (sᵢ₊₁ rᵢ − sᵢ rᵢ₊₁)`
for every `i` (Lemma 3.8 (vii), p. 49), by inverting the matrix of the determinant identity.

*Proof route.* Induction on `i` with `EuclideanDomain.mod_eq_sub_mul_div`, which holds also for
the divisor `0`; this makes every invariant true at the junk indices. The gcd invariance is
`gcd(a, b) = gcd(b, a % b)`. For the cofactor gcd, a common divisor of `rᵢ` and `tᵢ` divides
`sᵢ f`, and `sᵢ`, `tᵢ` are coprime by the determinant identity.

**Checks.**
- `f = X³ − 1`, `g = X² − 1`: `r = X³ − 1, X² − 1, X − 1, 0`, so `ℓ = 2`.
- Same pair: `s = 1, 0, 1, −X − 1`.
- Same pair: `t = 0, 1, −X, X² + X + 1`.
- Same pair at the junk indices: `r₄ = X − 1`, `s₄ = 1`, `t₄ = −X`, and
  `s₃ t₄ − t₃ s₄ = −1 = (−1)³`.
- Same pair, cofactor gcd at the junk index `3`: `gcd(r₃, t₃) = gcd(0, X² + X + 1)` and
  `gcd(f, t₃)` are both `X² + X + 1`.
- `g = 0`: `r = f, 0, f, 0, …` (junk), `ℓ = 0`, and `gcd(r₁, r₂) = gcd(0, f) = gcd(f, 0)`.
- Negative control: `IsXgcdLength 0 g ℓ` holds for no `ℓ`, since `r₀ = 0`; existence in 3.2
  needs `f ≠ 0`.

### 3.2 Degrees and length

*Needs:* 3.1; Mathlib `Polynomial.degree_mod_lt`, `EuclideanDomain.xgcdAux`,
`EuclideanDomain.xgcdAux_rec`, `EuclideanDomain.xgcd_zero_left`, `EuclideanDomain.gcdA`,
`EuclideanDomain.gcdB`.

- **Length** (`exists_isXgcdLength`, `IsXgcdLength.le`): for `f ≠ 0` a length exists, and
  `ℓ ≤ deg g + 1` (von zur Gathen–Gerhard, p. 51).
- **Cofactor degrees** (`IsXgcdLength.degree_xgcdCofactorLeft`,
  `IsXgcdLength.degree_xgcdCofactorRight`): `deg sᵢ = deg g − deg rᵢ₋₁` for `2 ≤ i ≤ ℓ + 1`,
  and, if `deg g ≤ deg f`, `deg tᵢ = deg f − deg rᵢ₋₁` for `1 ≤ i ≤ ℓ + 1`, both in `degree`
  (von zur Gathen–Gerhard, Lemma 3.10, p. 52).
- **Quotient degrees** (`IsXgcdLength.sum_natDegree_div_add_one`): if `deg g ≤ deg f`, then
  `∑_{1 ≤ i ≤ ℓ} (deg qᵢ + 1) = deg f − deg r_ℓ + ℓ` and this is at most `deg f + deg g + 1`.
  The source facts are `deg qᵢ = deg rᵢ₋₁ − deg rᵢ` and `ℓ ≤ deg g + 1` (von zur Gathen–Gerhard,
  p. 51); the sum is their consequence.

Proved in `Suggested.lean`, as API and not as targets:
- **Decreasing degrees** (`natDegree_xgcdRemainder_lt`): for `i ≥ 1`, if `rᵢ` and `rᵢ₊₁` are
  nonzero then `deg rᵢ₊₁ < deg rᵢ`; it is `Polynomial.degree_mod_lt` at one index.
- **Uniqueness of the length** (`IsXgcdLength.unique`), from the definition.
- **Last remainder** (`IsXgcdLength.xgcdRemainder_eq`): `r_ℓ = lc(r_ℓ) · gcd(f, g)`, the case
  `i = ℓ` of `gcd_xgcdRemainder` (von zur Gathen–Gerhard, Lemma 3.8 (iii), p. 49).
- **Mathlib's extended gcd** (`IsXgcdLength.xgcdAux_eq`, `IsXgcdLength.gcdA_eq`,
  `IsXgcdLength.gcdB_eq`): `EuclideanDomain.xgcdAux g 1 0 f 0 1 = (r_ℓ, t_ℓ, s_ℓ)`, so that
  `EuclideanDomain.gcdA g f = t_ℓ` and `EuclideanDomain.gcdB g f = s_ℓ`; by induction on the
  index with `EuclideanDomain.xgcdAux_rec`, ending with `EuclideanDomain.xgcd_zero_left`. The
  arguments are in the order `g, f`, and the cofactor of the first argument comes first.

Corollaries in prose:
- For `deg g ≤ deg f` and `ℓ ≥ 1`, `s_ℓ` and `t_ℓ` divided by `lc(r_ℓ)` are Bézout coefficients
  for `gcd(f, g)` with `deg s ≤ deg g − deg gcd(f, g)` and `deg t ≤ deg f − deg gcd(f, g)`, both
  strict when `ℓ ≥ 2`, from the cofactor degrees at `ℓ` and `deg r_{ℓ−1} ≥ deg r_ℓ` (strict for
  `ℓ ≥ 2`). With `IsXgcdLength.gcdA_eq` and `IsXgcdLength.gcdB_eq` these are degree bounds for
  Mathlib's `EuclideanDomain.gcdA g f` and `EuclideanDomain.gcdB g f`.
- The gcd of `g, f` as elements of a Euclidean domain, which is not normalized, is `r_ℓ`, by
  `IsXgcdLength.xgcdAux_eq` and `EuclideanDomain.xgcdAux_fst`; Mathlib's
  `EuclideanDomain.gcd_eq_gcd_ab` is then the Bézout invariant of 3.1 at `i = ℓ`.

*Proof route.* The degrees `deg r₁ > deg r₂ > ⋯` of `natDegree_xgcdRemainder_lt` give existence
and the bound on `ℓ`. The cofactor degrees follow by induction from `sᵢ₊₁ = sᵢ₋₁ − qᵢ sᵢ` with
`deg qᵢ = deg rᵢ₋₁ − deg rᵢ`, where the second term dominates. For `s` the base is
`s₂ = s₀ − q₁ s₁ = 1` for every pair, since `s₁ = 0`, of degree `0 = deg g − deg r₁`, and the
steps use `qᵢ` for `i ≥ 2` only, where `deg rᵢ ≤ deg rᵢ₋₁`; so the formula for `s` needs no
hypothesis on the degrees (when `deg f < deg g`, `q₁ = 0` and `r₂ = f`, and `s₃ = −q₂` has the
degree `deg g − deg f`). For `t` the base is `t₂ = −q₁`, whose degree is `deg f − deg g` only
if `deg g ≤ deg f`. The quotient sum telescopes.

**Checks.**
- `f = X³ − 1`, `g = X² − 1`: `s₃ = −X − 1` has degree `1 = 2 − 1`.
- Same pair: `t₃ = X² + X + 1` has degree `2 = 3 − 1`.
- Same pair: the quotient sum is `(1 + 1) + (1 + 1) = 4 = 3 − 1 + 2 ≤ 6`.
- Same pair: `r₂ = X − 1 = 1 · gcd(f, g)`.
- `f = X²`, `g = X + 1`: `r = X², X + 1, 1, 0`, and the quotient sum `2 + 2 = 4 = 2 − 0 + 2`
  attains the bound `2 + 1 + 1`.
- `f = X⁴`, `g = X² + 1`: `r = X⁴, X² + 1, 1, 0`, and `t₃ = X⁴` has degree `4 = 4 − 0`.
- `f = X²`, `g = X⁵ + 1` (`deg f < deg g`): `s₂ = 1` has degree `0 = 5 − 5`.
- Same pair: `s₃ = −X³` has degree `3 = 5 − 2`.
- Mathlib's extended gcd, `f = X³ − 1`, `g = X² − 1`:
  `EuclideanDomain.xgcdAux g 1 0 f 0 1 = (X − 1, −X, 1)`, which is `(r₂, t₂, s₂)`.
- Negative control (order of the cofactors): `f = g = X` has `ℓ = 1` and
  `EuclideanDomain.xgcdAux g 1 0 f 0 1 = (X, 1, 0)`, while `(r₁, s₁, t₁) = (X, 0, 1)`.
- Negative control (`f = 0`): `EuclideanDomain.xgcdAux g 1 0 0 0 1 = (g, 1, 0)` for `g ≠ 0`,
  while the remainder sequence of `0, g` has no length.
- Negative control: `f = X`, `g = X³` violates `deg g ≤ deg f`; then `t₂ = 0` has degree `⊥`,
  while the formula gives `(1 − 3 : ℕ) = 0`.
- Negative control: for the same pair `r = X, X³, X, 0`, and the quotient sum is `1 + 3 = 4`,
  not `1 − 1 + 2 = 2`.

### 3.3 Signed and pseudo-remainder sequences

*Needs:* 2.1, 3.1, 3.2; Mathlib `Polynomial.sturmSeq`, `Polynomial.sturmSeq_cons`,
`Polynomial.neg_mod`.

- **Signed remainders** (`IsXgcdLength.sturmSeq_eq`): Mathlib's
  `sturmSeq f g = [f, g, −(f % g), …]` is the list of `(−1)^{⌊i/2⌋} rᵢ` for `i ≤ ℓ`.
- **Pseudo-remainder sequence** (`pseudoRemSeq`, `IsXgcdLength.exists_pseudoRemSeq_eq`):
  `p₀ = f`, `p₁ = g`, `pᵢ₊₂` the pseudo-remainder of `pᵢ` by `pᵢ₊₁`; over a field, for
  `i ≤ ℓ + 1`, `pᵢ = cᵢ rᵢ` with `cᵢ ≠ 0`.

Corollary in prose: over a domain `D` with fraction field `K`, the pseudo-remainder sequence maps
to the one over `K` by `map_pseudoQuo_pseudoRem` (the inclusion is injective), so up to the first
zero it is the Euclidean remainder sequence over `K` up to nonzero scalars. Subresultant
sequences, which control the size of these scalars, are [RealAlgebraicGeometry] Layer 2, in Tau
Ceti under `TauCeti/RingTheory/Polynomial/Subresultant/`. Through
`IsXgcdLength.sturmSeq_eq`, Tau Ceti's `getLast?_sturmSeq_associated_gcd` (the last entry of
`sturmSeq f g` is associated to `gcd(f, g)`) is the last-remainder statement of 3.2 up to a
nonzero scalar.

*Proof route.* Signed remainders: by `Polynomial.sturmSeq_cons`, the tail after `f` is
`sturmSeq g (−(f % g))`; induct on `ℓ`, using `p % (c q) = p % q` for a nonzero scalar `c` and
`Polynomial.neg_mod`. The sign of the `i`-th term follows the pattern `+, +, −, −, +, +`. The
pseudo-remainder sequence: over a field, the pseudo-remainder of `c p` by `c′ q` is a nonzero
multiple of `p % q` for `c, c′ ≠ 0` by the field corollary of 2.1; at `i = ℓ + 1` both are `0`.
The pseudo-remainder by `0` is `0` while `p % 0 = p`, so the statement stops at `ℓ + 1`.

**Checks.**
- `f = X³ − 1`, `g = X² − 1`: `sturmSeq f g = [X³ − 1, X² − 1, −(X − 1)]`, the signs `+, +, −`.
- `f = X³`, `g = X² + 1`: `r = X³, X² + 1, −X, 1` and `sturmSeq f g = [X³, X² + 1, X, −1]`, the
  signs `+, +, −, −`.
- `g = 0`: `ℓ = 0` and `sturmSeq f 0 = [f]`.
- Pseudo-remainder sequence of `f = X³ − 1`, `g = X² − 1` over `ℚ`: `p₂ = X − 1` and `p₃ = 0`.
- Over `ℤ`, `f = X³ + 1`, `g = 2X² + 1`: `p₂ = 4 − 2X`, `p₃ = 36`, `p₄ = 0`.
- The same pair over `ℚ`: `r₂ = 1 − X/2`, `r₃ = 9`, `r₄ = 0`, so `p₂ = 4 r₂` and `p₃ = 4 r₃`.
- Negative control: the alternating pattern `(−1)ⁱ rᵢ` differs from `sturmSeq` already at
  `i = 1`, where `sturmSeq` has `+g`.
- Negative control (`pseudoRemSeq`): for `f = X³ − 1`, `g = X² − 1`, `ℓ = 2` and `p₄ = 0`, the
  pseudo-remainder by `p₃ = 0`, while `r₄ = r₂ = X − 1`; the statement stops at `ℓ + 1`.

### Dependencies

Layer 2 (pseudo-remainders in 3.3); Mathlib's Euclidean domain `F[X]` with its extended gcd, and
`Polynomial.sturmSeq`.

## Layer 4: squarefree decomposition and Yun's algorithm

### 4.1 Squarefree factors

*Needs:* Mathlib `UniqueFactorizationMonoid.normalizedFactors`,
`UniqueFactorizationMonoid.radical`.

**Definition** (`squarefreeFactor`): `gᵢ` is the product of the distinct monic irreducible
factors of `f` of multiplicity exactly `i` in Mathlib's normalized factorization (von zur
Gathen–Gerhard, §14.6, p. 395, for monic nonconstant `f` over an arbitrary field). The source
states its Algorithms 14.19 and 14.21 in characteristic `0` and leaves positive characteristic
to its Exercises 14.22 and 14.30 (pp. 425–426), which 4.2 and 4.3 cite; the factor `lc(f)` and
the sufficient condition `deg f < char F` of 4.2–4.3 are this roadmap's.

- **Basic properties** (`monic_squarefreeFactor`, `squarefree_squarefreeFactor`,
  `isCoprime_squarefreeFactor`): each `gᵢ` is monic and squarefree, and `gᵢ` and `gⱼ` are
  coprime for `i ≠ j`.
- **Radical** (`prod_squarefreeFactor_eq_radical`): `∏_{1 ≤ i ≤ deg f} gᵢ` is the radical of `f`.
- **Existence** (`C_leadingCoeff_mul_prod_squarefreeFactor_pow`): for `f ≠ 0`,
  `f = lc(f) ∏_{1 ≤ i ≤ deg f} gᵢⁱ`.
- **Uniqueness** (`squarefreeFactor_eq_of_C_mul_prod_pow_eq`): if `f = c ∏_{1 ≤ i ≤ m} hᵢⁱ` with
  `c ≠ 0` and `h₁, …, h_m` monic, squarefree and pairwise coprime, then `gᵢ = hᵢ` for
  `1 ≤ i ≤ m` and `gᵢ = 1` for `i > m`.

Proved in `Suggested.lean`, as API and not as a target:
- **Boundary indices** (`squarefreeFactor_eq_one`): `gᵢ = 1` for `i = 0` and for `i > deg f`,
  because a factor has positive multiplicity and `f` has at most `deg f` irreducible factors.

*Proof route.* Monic and squarefree from distinct normalized irreducible factors; coprimality
since distinct monic irreducibles are coprime. Existence: regroup the normalized factorization
by multiplicity. Uniqueness: the multiplicity of each monic irreducible `p` in
`c ∏ hᵢⁱ` is the unique `i` with `p ∣ hᵢ` (squarefree and pairwise coprime).

**Checks.**
- `f = 3(X − 1)³(X + 2)²(X² + 1)`: the squarefree factors `(g₁, g₂, g₃, g₄)` are
  `(X² + 1, X + 2, X − 1, 1)`.
- Same `f`: `f = 3 g₁ g₂² g₃³`, with `lc(f) = 3`.
- `f = 5`: every `gᵢ = 1`, and `5 = lc(5) · 1`.
- `f = 0`: every `gᵢ = 1` (the normalized factorization of `0` is empty), and the radical of `0`
  is `1`.
- Negative control: without `c ≠ 0`, `0 = 0 · X` would give `g₁ = X` for `f = 0`, against
  `g₁ = 1`.

### 4.2 The gcd with the derivative

*Needs:* 4.1; Mathlib `Polynomial.Separable`, `EuclideanDomain.divRadical`,
`divRadical_dvd_derivative`.

- **Separability** (`separable_squarefreeFactor`): if `char F = 0` or `deg f < char F`, each
  `gᵢ` is separable.
- **The gcd** (`gcd_derivative_eq_prod_squarefreeFactor_pow`): if `f ≠ 0` and `char F = 0` or
  `deg f < char F`, then `gcd(f, f′) = ∏_{1 ≤ i ≤ deg f} gᵢ^{i−1}` (von zur Gathen–Gerhard,
  Algorithm 14.19 and Theorem 14.20, p. 394, for monic `f` in characteristic `0`).
- **Squarefree part** (`div_gcd_derivative_eq`): under the same characteristic hypothesis,
  `f / gcd(f, f′) = lc(f) ∏_{1 ≤ i ≤ deg f} gᵢ`.

The hypothesis on the characteristic is a sufficient condition. In prose, the forms that the
route gives:
- **Every field.** For `f ≠ 0` over any field, a monic irreducible factor `P` of `f` of
  multiplicity `e` has multiplicity `e − 1` in `gcd(f, f′)` if `e ≠ 0` in `F` and `P` is
  separable, and multiplicity `e` otherwise. Equivalently `f / gcd(f, f′)` is `lc(f)` times the
  product of the monic irreducible factors `P` with `e P′ ≠ 0` (von zur Gathen–Gerhard, p. 394,
  and Exercise 14.22 (ii), p. 425, for monic `f`).
- **Separable factors.** If every irreducible factor of `f ≠ 0` is separable and no
  multiplicity is divisible by `char F`, then `gcd(f, f′) = ∏ gᵢ^{i−1}` and
  `f / gcd(f, f′) = lc(f) ∏ gᵢ`. The statements with a Lean name are the case `char F = 0` or
  `deg f < char F`, in which the degree and the multiplicity of every irreducible factor are at
  most `deg f`, hence nonzero in `F`.

The statement over every field is a target of this roadmap, in prose. Over a perfect field
every irreducible polynomial is separable, so its quotient form is there `lc(f)` times the
product of the monic irreducible factors whose multiplicity is not divisible by the
characteristic. That perfect-field case is the squarefree part of FactorizationOfPolynomials
1.0, which gives it a Lean name and builds on it the part of `gcd(f, f′)` with multiplicities
divisible by the characteristic and the reduction to squarefree polynomials through `p`-th
roots; those two are owned there.

Corollaries in prose: under the characteristic hypothesis `f / gcd(f, f′)` is `lc(f)` times the
radical, by `prod_squarefreeFactor_eq_radical`; equivalently Mathlib's
`EuclideanDomain.divRadical`, the quotient of `f` by its radical, is `lc(f) gcd(f, f′)`. The
count of distinct roots `deg f − deg gcd(f, f′)` in characteristic `0` is
[RealAlgebraicGeometry] Layer 2.

*Proof route.* Write `f = Pᵉ h` with `P` monic irreducible and `P ∤ h`. Then
`f′ = e Pᵉ⁻¹ P′ h + Pᵉ h′`, so `Pᵉ⁻¹` divides `f′`, and `Pᵉ` divides `f′` exactly when `P`
divides `e P′ h`, that is when `e P′ = 0`, because `P ∤ h` and `deg P′ < deg P`; an irreducible
`P` is separable exactly when `P′ ≠ 0`. This is the form over every field, and comparing
multiplicities gives the form for separable factors. Under the characteristic hypothesis
`e ≤ deg f` is nonzero in `F` and `P′ ≠ 0` because `1 ≤ deg P ≤ deg f`. The divisibility of `f′`
by `∏ gᵢ^{i−1}` holds in every characteristic and is Mathlib's `divRadical_dvd_derivative` with
4.1.

**Checks.**
- `f = 3(X − 1)³(X + 2)²(X² + 1)` over `ℚ`: `gcd(f, f′) = (X − 1)²(X + 2)`.
- `f = 5`: `gcd(5, 0) = 1`, and `5 / 1 = 5 = lc(f) · 1`.
- Over `GF(11)`, `f = 2X³(X + 1)²(X + 5)` of degree `6 < 11`: `gcd(f, f′) = X²(X + 1)`.
- Same `f`: `f / gcd(f, f′) = 2X(X + 1)(X + 5)`.
- Negative control (`f ≠ 0`): `gcd(0, 0) = 0`, while the product is `1`.
- Negative control (characteristic): over `GF(3)`, `f = X(X + 1)³` has `deg f = 4 ≥ 3`;
  `gcd(f, f′) = (X + 1)³`, not `g₃² = (X + 1)²`.
- Same `f`, every field: the exponent of `X + 1` is `3`, because `3 = 0` in `F`, and that of `X`
  is `1 − 1 = 0`.
- Separable factors, over `GF(3)`: `f = X(X + 1)(X + 2)(X² + 1)` has degree `5 ≥ 3` and
  multiplicities `1`; `f′ = 2(X⁴ + 1)` and `gcd(f, f′) = 1 = ∏ gᵢ^{i−1}`.
- Separable factors, over `GF(3)`: `f = X²(X + 1)⁵` has degree `7` and multiplicities `2, 5`;
  `gcd(f, f′) = X(X + 1)⁴ = g₂ g₅⁴`.
- Negative control (separability): over `GF(3)(t)`, `f = X(X³ − t)` has the inseparable
  irreducible factor `X³ − t` and multiplicities `1`; `f′ = X³ − t`, so `gcd(f, f′) = X³ − t`,
  not `∏ gᵢ^{i−1} = 1`.

### 4.3 Yun's algorithm

*Needs:* 4.1, 4.2.

**Definitions** (`yunV`, `yunW`, `yunFactor`): `v₁ = f / gcd(f, f′)`, `w₁ = f′ / gcd(f, f′)`,
`hᵢ = gcd(vᵢ, wᵢ − vᵢ′)`, `vᵢ₊₁ = vᵢ / hᵢ`, `wᵢ₊₁ = (wᵢ − vᵢ′) / hᵢ` (von zur Gathen–Gerhard,
Algorithm 14.21, p. 395).

- **Invariants** (`yun_invariants`): if `char F = 0` or `deg f < char F`, then for `i ≥ 1`,
  `vᵢ = lc(f) ∏_{i ≤ j ≤ deg f} gⱼ` and
  `wᵢ − vᵢ′ = lc(f) ∑_{i ≤ j ≤ deg f} (j − i) gⱼ′ ∏_{i ≤ k ≤ deg f, k ≠ j} g_k` (von zur
  Gathen–Gerhard, proof of Theorem 14.23, p. 396, for monic `f` in characteristic `0`).
- **Correctness** (`yunFactor_eq_squarefreeFactor`): if moreover `f ≠ 0`, then `hᵢ = gᵢ` for
  every `i ≥ 1` (Lemma 14.22, p. 395, and Theorem 14.23, p. 396).

Here too the hypothesis on the characteristic is a sufficient condition. In prose: the
invariants, and for `f ≠ 0` the correctness, hold whenever every irreducible factor of `f` is
separable and `char F = 0` or every multiplicity is below `char F` (von zur Gathen–Gerhard,
Exercise 14.30 (i), p. 426, over a finite field). Multiplicities that are only not divisible by
`char F` are not enough, as a Check shows.

*Proof route.* Induction on `i`. At `i = 1`, `w₁ − v₁′` is computed from
`f′ = lc(f) ∑ⱼ j gⱼ′ ∏_{k ≠ j} g_k · ∏ g_k^{k−1}` and 4.2. If the invariants hold at `i`, then
`gcd(vᵢ, wᵢ − vᵢ′) = gᵢ`: `gᵢ` divides every term (the `j = i` term has the factor `0`), and a
monic irreducible `p ∣ gⱼ` with `j > i` divides all terms but the `j`-th, which it does not
divide because `gⱼ` is separable and `(j − i) ≠ 0`. Dividing by `gᵢ` gives the invariants at
`i + 1`. The characteristic enters only through 4.2 at `i = 1` and through `j − i ≠ 0` in `F`
for `1 ≤ i < j` with `gⱼ ≠ 1`, which holds when every multiplicity `j` is below `char F`; this
gives the prose form with the form of 4.2 for separable factors. For `i > deg f` the invariants
give `vᵢ = lc(f)` and `wᵢ − vᵢ′ = 0`, and `hᵢ = 1`.
For `f = 0` every `vᵢ` and `wᵢ` is `0`, since `0 / 0 = 0`, and both sides of the invariants
vanish.

**Checks.**
- `f = 3(X − 1)³(X + 2)²(X² + 1)`: Yun's factors `(h₁, h₂, h₃, h₄)` are
  `(X² + 1, X + 2, X − 1, 1)`, the squarefree factors of 4.1.
- `f = X⁴` over `ℚ`: `v₁ = X` and `w₁ = 4`.
- Same `f`: `(h₁, h₂, h₃, h₄) = (1, 1, 1, X)`.
- Over `GF(11)`, `f = 2X³(X + 1)²(X + 5)`: `(h₁, h₂, h₃, h₄) = (X + 5, X + 1, X, 1)`.
- `f = 0`: `yunV 0 i = yunW 0 i = 0` for every `i`, and both sides of both invariants are `0`.
- Negative control (`f ≠ 0`): `yunFactor 0 i = gcd(0, 0) = 0`, while `squarefreeFactor 0 i = 1`.
- Negative control: over `GF(3)`, `f = X(X + 1)³` gives `h₁, …, h₄ = X, 1, 1, 1`, missing
  `g₃ = X + 1`.
- Multiplicities below the characteristic, over `GF(3)`: `f = X(X + 1)(X + 2)(X² + 1)` of
  degree `5 ≥ 3` gives `(h₁, …, h₅) = (X⁵ − X, 1, 1, 1, 1)`, the squarefree factors.
- Negative control (multiplicity above the characteristic): over `GF(3)`, `f = X²(X + 1)⁵` has
  no multiplicity divisible by `3`, and Yun's factors are `h₂ = X(X + 1)` and `hᵢ = 1` for
  `i ≠ 2`, while `g₂ = X` and `g₅ = X + 1` (compare Exercise 14.30 (ii), p. 426).
- Negative control: over `GF(3)`, `f = (X + 1)³ = X³ + 1` has `f′ = 0`, and
  `f / gcd(f, f′) = 1`, not the radical `X + 1`.

### Dependencies

Mathlib's normalized factorization and radical; Layer 4 does not use Layers 1–3.

## Layer 5: the Mason–Stothers theorem

### 5.1 The bound by the number of distinct roots

*Needs:* Mathlib `Polynomial.abc`, `Polynomial.rootSet`, `IsCoprime.map`,
`Polynomial.derivative_map`, `UniqueFactorizationMonoid.radical`; for the corollary only,
Mathlib `Polynomial.flt`.

- **Mason–Stothers** (`mason_stothers`): if `a + b + c = 0`, `a` and `b` are coprime and
  `a′, b′, c′` are not all `0`, then `max(deg a, deg b, deg c) + 1 ≤ n₀(abc)`, the number of
  distinct roots of `abc` in an algebraically closed field `K` containing `F` (Lang, Algebra,
  Ch. IV, §7, Theorem 7.1, p. 194, in characteristic `0`; Prasolov, Theorem 4.3.1, p. 154).

Corollary in prose: if `n ≠ 0` in `F`, `u` and `v` are coprime, `u, v, w` are not all constant
and `uⁿ + vⁿ = wⁿ`, then `n ≤ 2` (Lang, p. 195; Prasolov, Theorem 4.3.3, p. 156). For nonzero
`u, v, w` this is Mathlib's `Polynomial.flt`; if one of them is `0`, coprimality makes the other
two constant.

*Proof route.* Map to `K`: coprimality and the derivative hypothesis are preserved
(`IsCoprime.map`, `Polynomial.derivative_map`), and `a, b, c ≠ 0` follows from coprimality and the
derivative hypothesis. Mathlib's `Polynomial.abc` over `K` bounds the degrees by the degree of
the radical of `abc`, which over an algebraically closed field is the product of `X − α` over the
distinct roots, so its degree is the number of elements of `rootSet`.

**Checks.**
- `a = X²`, `b = 2X + 1`, `c = −(X + 1)²`: `max deg + 1 = 3 = n₀(abc)`, equality.
- Over `GF(5)`, `a = X³`, `b = 1`, `c = −(X³ + 1)`: `max deg + 1 = 4 = n₀(abc)`.
- Over `ℚ`, `a = X⁴`, `b = X + 1`, `c = −(X⁴ + X + 1)`: `max deg + 1 = 5 ≤ 6 = n₀(abc)`.
- Negative control: over `GF(5)`, `a = X⁵`, `b = 1`, `c = −(X + 1)⁵`: all derivatives vanish, and
  `max deg + 1 = 6 > 2 = n₀(abc)`.
- Negative control: constants `a = b = 1`, `c = −2` have `n₀ = 0 < 1`; the derivative hypothesis
  excludes them.

### 5.2 Davenport's inequality

*Needs:* 5.1; Mathlib `Polynomial.expand_contract`.

- **Davenport's inequality** (`davenport`): if `2 ≠ 0` and `3 ≠ 0` in `F` and `f, g` are coprime
  and not both constant, then `deg f + 2 ≤ 2 deg(f³ − g²)` (Prasolov, Theorem 4.3.2, p. 155, for
  relatively prime `f, g` of nonzero degree).

Corollary in prose, Lang's form: if `F` has characteristic `0` and `f, g` are not both constant
with `f³ ≠ g²`, then `deg f + 2 ≤ 2 deg(f³ − g²)`, without coprimality (Lang, p. 195, for
nonconstant `f, g`, and Exercise 13, p. 215). It is not a case of `davenport`, and it follows
from 5.1. In characteristic `p` coprimality is needed, as the last Check shows.

*Proof route.* If `g` is constant, `deg(f³ − g²) = 3 deg f` with `deg f ≥ 1`; if `f` is constant,
`deg(f³ − g²) = 2 deg g ≥ 2`. Let both be nonconstant. Then `h = f³ − g² ≠ 0` by coprimality. If
`deg h ≥ 3 deg f` the bound is immediate. Otherwise `3 deg f = 2 deg g`. If `f′ ≠ 0` or `g′ ≠ 0`,
then `(f³)′ = 3 f² f′` or `(g²)′ = 2 g g′` is nonzero because `3 ≠ 0` and `2 ≠ 0`, and 5.1 for
`f³ + (−g²) + (−h) = 0` gives
`3 deg f + 1 ≤ n₀(f) + n₀(g) + n₀(h) ≤ deg f + (3/2) deg f + deg h`. If `f′ = g′ = 0`, which
happens only in characteristic `p ≥ 5`, then `f = f₁(Xᵖ)` and `g = g₁(Xᵖ)` by
`Polynomial.expand_contract`, with `f₁, g₁` coprime and nonconstant, `deg f = p deg f₁` and
`deg h = p deg(f₁³ − g₁²)`; by induction on `deg f`, the inequality for `f₁, g₁` gives
`deg f + 2 ≤ p (deg f₁ + 2) ≤ 2 deg h`.

Lang's form: if `f = 0` or `g = 0`, then `f³ − g²` is `−g²` or `f³` and the bound is immediate.
Otherwise let `c = gcd(f³, g²)` and `h = f³ − g² ≠ 0`, and consider
`f³/c + (−g²/c) + (−h/c) = 0`, whose first two terms are coprime. If the three terms are not
all constant, their derivatives are not all `0` in characteristic `0`, the number of distinct
roots of their product is at most `deg f + deg g + deg h − deg c`, and 5.1 gives
`3 deg f + 1 ≤ deg f + deg g + deg h` and `2 deg g + 1 ≤ deg f + deg g + deg h`; the sum of the
two is `deg f + 2 ≤ 2 deg h`. If the three terms are constant, then
`deg h = deg c = 3 deg f = 2 deg g` with `deg f ≥ 2`.

**Checks.**
- Equality: `f = X² + 2`, `g = X³ + 3X` give `f³ − g² = 3X² + 8`, and `2 · 2 = 2 + 2`
  when `3 ≠ 0` (Prasolov, Remark, p. 156).
- `f = X²`, `g = X³ + 1` over `ℚ`: `f³ − g² = −2X³ − 1`, and `2 + 2 ≤ 2 · 3`.
- One constant: `f = 1`, `g = X` over `ℚ`: `f³ − g² = 1 − X²`, and `0 + 2 ≤ 2 · 2`.
- Lang's form, not coprime, over `ℚ`: `f = X²`, `g = X³ + X` give `f³ − g² = −X²(2X² + 1)`, and
  `2 + 2 ≤ 2 · 4`.
- Lang's form, three constant terms: `f = 2X²`, `g = X³` over `ℚ` have `gcd(f³, g²) = X⁶` and
  `f³ − g² = 7X⁶`; the terms are `8, −1, −7`, and `2 + 2 ≤ 2 · 6`.
- Vanishing derivatives: over `GF(5)`, `f = X⁵`, `g = X⁵ + 1` have `f′ = g′ = 0`, and
  `f³ − g² = (X³ − X² − 2X − 1)⁵`, with `5 + 2 ≤ 2 · 15`.
- Negative control (`3 = 0`): over `GF(3)`, `f = X² + 2`, `g = X³` give `f³ − g² = −1`, of
  degree `0`.
- Negative control (`2 = 0`): over `GF(2)`, `f = X²`, `g = X³ + 1` give `f³ − g² = 1`.
- Negative control (both constant): `f = g = 1` are coprime, `f³ − g² = 0`, and `0 + 2 ≤ 0`
  fails.
- Negative control (coprimality): over `GF(31)`, `f = X(X + 1)¹¹` and `g = X¹⁷(X + 1)` have
  `f³ − g² = X³(X + 1)²` of degree `5`, while `deg f + 2 = 14 > 10`.

### Dependencies

Mathlib's abc theorem for polynomials; Layer 5 does not use Layers 1–4.

## Layer 6: rank and signature of the Bézout matrix

### 6.1 Rank

*Needs:* 3.1, 3.2; [HypergeometricMotives] §3.8; Mathlib `Matrix.rank`,
`Matrix.rank_mul_eq_left_of_isUnit_det`, `Matrix.rank_mul_eq_right_of_isUnit_det`; for the
corollary only, Mathlib `Polynomial.resultant_add_mul_right`, `Polynomial.resultant_comm`,
`Polynomial.resultant_eq_zero_of_lt_lt`, and 7.1 for its last sentence.

- **Euclidean step** (`rank_bezout_eq_add_rank_bezout_neg_mod`): if `g ≠ 0` and `deg g ≤ deg f`,
  the rank of the Bézout matrix of `f, g` at size `deg f` is `(deg f − deg g)` plus the rank of
  the Bézout matrix of `g, −(f % g)` at size `deg g` (BPR, Lemma 9.7, p. 328).
- **Rank** (`rank_bezout`): if `deg g ≤ deg f`, the rank of the Bézout matrix of `f, g` at size
  `deg f` is `deg f − deg gcd(f, g)` (BPR, Theorem 9.4, p. 327, for `deg g < deg f`).

Corollary in prose: for `deg f, deg g ≤ n`, the determinant of the Bézout matrix at size `n` is
`(−1)^{n(n−1)/2} Res_{n,n}(f, g)` (BPR, Proposition 9.10, p. 329, for `deg g < deg f`). If one
of `f, g` has degree `n`, replace `g` by `g + f` or `f` by `f + g` so that both have degree `n`:
the Bézout matrix is unchanged by bilinearity and antisymmetry ([HypergeometricMotives] §3.8),
the resultant by `Polynomial.resultant_add_mul_right` (and `Polynomial.resultant_comm`), and the
determinant identity of [HypergeometricMotives] §3.8 applies. If both have degree below `n`,
the last row of the matrix is `0` and `Polynomial.resultant_eq_zero_of_lt_lt` gives
`Res_{n,n} = 0`. In particular, for `n ≥ 1`, the Bézout matrix at size `n` is invertible over a
field exactly when `f, g` are coprime and one of them has degree `n`, by
`map_resultant_eq_zero_iff` of 7.1 for the embedding into an algebraic closure, where a common
root exists exactly when `f, g` are not coprime.

*Proof route.* Write `f = q g + r` and `m = deg g`. Then
`(f(X) g(Y) − f(Y) g(X))/(X − Y) = g(X) g(Y) (q(X) − q(Y))/(X − Y) + B_{g,−r}(X, Y)`, where
`B_{g,−r}` is the Bézout form of `g` and `−r`. In the basis
`1, X, …, X^{m−1}, g, Xg, …, X^{n−m−1} g` of polynomials of degree below `n`, the Bézout matrix
of `f, g` is block diagonal, with the Bézout matrix of `g, −r` and a Hankel matrix of size `n − m`
that is triangular with antidiagonal entries `lc(q) = lc(f)/lc(g)` (BPR, Lemma 9.7, p. 328). The
change of basis is triangular with nonzero diagonal, so the rank adds by
`Matrix.rank_mul_eq_left_of_isUnit_det` and `Matrix.rank_mul_eq_right_of_isUnit_det`. The rank
formula follows by induction along the Euclidean algorithm (3.2), with the Bézout matrix of
`r_ℓ, 0` of rank `0`; when `deg g = deg f` the step applies with `n − m = 0`.

**Checks.**
- `f = X + 1`, `g = X − 1`, size `1`: the matrix is `(−2)`, of rank `1 = 1 − 0`.
- `f = (X − 1)²(X + 3)`, `g = f′`: rank `2 = 3 − deg gcd(f, f′)`.
- `g = 0`: the Bézout matrix of `X² − 1` and `0` at size `2` is `0`, of rank `0 = 2 − 2`.
- Euclidean step, `f = X³`, `g = X² + 1`, with `−(f % g) = X`: the Bézout matrix of `f, g` at
  size `3` has rank `3`, that of `X² + 1, X` at size `2` is `diag(−1, 1)` of rank `2`, and
  `3 = (3 − 2) + 2`.
- Negative control: `f = X + 1`, `g = X − 1` at size `2` (larger than `deg f`): rank `1`, not
  `2 − 0`; the size must be `deg f`.
- Negative control (`deg g ≤ deg f`): `f = X + 1`, `g = X²` at size `1`: the matrix is `(0)` of
  rank `0`, while `deg f − deg gcd(f, g) = 1`.
- Negative control (`n ≥ 1` in the corollary): at size `0` the empty matrix is invertible, with
  `Res_{0,0}(0, 0) = 1`, while `0, 0` are not coprime.

### 6.2 Signature and the Cauchy index

*Needs:* 6.1; Mathlib `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`,
`QuadraticForm.equivalent_weightedSumSquares`, `QuadraticForm.sigPos_of_equiv_weightedSumSquares`,
`QuadraticForm.sigNeg_of_equiv_weightedSumSquares`, `QuadraticMap.Equivalent.sigPos_eq`,
`QuadraticMap.Equivalent.sigNeg_eq`; Tau Ceti `Polynomial.cauchyIndex`,
`Polynomial.cauchyIndex_univ_eq_add_cauchyIndex_neg_mod`, `Polynomial.cauchyIndex_mod`; for the
corollaries only, Tau Ceti `Polynomial.tarskiQuery`, `Polynomial.cauchyIndex_derivative_mul_univ`,
`Polynomial.cauchyIndex_derivative`.

- **Euclidean step** (`signature_bezout_eq_add`): over an ordered field, if `g ≠ 0` and
  `deg g ≤ deg f`, the signature of the Bézout matrix of `f, g` at size `deg f` is that of
  `g, −(f % g)` at size `deg g` plus `sign(lc f) sign(lc g)` when `deg f + deg g` is odd (BPR,
  Lemma 9.7, p. 328, with Lemma 9.5, p. 327).
- **Signature** (`signature_bezout_eq_cauchyIndex`): over a real closed field, if
  `deg g ≤ deg f`, the signature of the Bézout matrix of `f, g` at size `deg f` is the Cauchy
  index of `g/f` on the whole line (BPR, Theorem 9.4, p. 327, for `deg g < deg f`).

Corollaries in prose, the forms a Hermite-type root count uses: over a real closed field, the
signature of the Bézout matrix of `f` and `f′ q % f` at size `deg f` is the Tarski query of `q`
at the roots of `f`, Tau Ceti's `Polynomial.tarskiQuery` (BPR, Corollary 9.8, p. 329), by
`signature_bezout_eq_cauchyIndex`,
`Polynomial.cauchyIndex_mod` and `Polynomial.cauchyIndex_derivative_mul_univ`; and the signature
of the Bézout matrix of `f, f′` is the number of distinct real roots of `f` (Corollary 9.9,
p. 329), by `Polynomial.cauchyIndex_derivative`.

*Proof route.* The congruence of 6.1 is an equivalence of quadratic forms, so the signature adds
over the two blocks (diagonalize each block by `QuadraticForm.equivalent_weightedSumSquares`,
count by `QuadraticForm.sigPos_of_equiv_weightedSumSquares`, transport by
`QuadraticMap.Equivalent.sigPos_eq`). The triangular Hankel block with antidiagonal entry `c ≠ 0`
of size `k` is congruent, by a unipotent change of basis, to `c` times the reversal matrix, of
signature `sign(c)` for odd `k` and `0` for even `k` (BPR, Lemma 9.5, p. 327); this is algebraic
and holds over every ordered field. The signature formula then follows by induction along the
Euclidean algorithm from the step and the Cauchy-index recurrence
`Polynomial.cauchyIndex_univ_eq_add_cauchyIndex_neg_mod` (which needs a real closed field),
which have the same correction term; both hold also when `deg g = deg f`, and the next pair
`g, −(f % g)` has a strict degree drop.

**Checks.**
- `f = (X − 1)(X + 2)(X² + 1)`: the Bézout matrix of `f, f′` has signature `2`, the number of
  real roots.
- Same `f`, `q = X`: the Bézout matrix of `f` and `f′ X % f` has signature `0`, the Tarski query
  `sign(1) + sign(−2)` of `X` at the real roots `1, −2`.
- `f = X³`, `g = X² + 1`: signature `1 = 0 + sign(1 · 1)`, the correction of the Euclidean step.
- `f = X³ − X`, `g = X²`: the Bézout matrix at size `3` is `diag(0, 1, 1)` of signature `2`, the
  Cauchy index of `X/(X² − 1)`, which jumps from `−∞` to `+∞` at `−1` and at `1`.
- Equal degrees, `f = X² − 1`, `g = X²`: the Bézout matrix at size `2` has the rows `(0, 1)` and
  `(1, 0)` and signature `0`, the Cauchy index of `X²/(X² − 1)`, with the jumps `−1` at `−1` and
  `+1` at `1`.
- Negative control (orientation): the Bézout matrix of `f′, f` at size `4`, for the `f` of the
  first Check, has signature `−2`; the order of the arguments fixes the sign.

### Dependencies

Layer 3 (the Euclidean algorithm, in the routes); [HypergeometricMotives] §3.8; Tau Ceti's Cauchy
index; 7.1 for the last sentence of the corollary of 6.1 only.

## Layer 7: resultants under specialization, binomials and trinomials

### 7.1 Specialization into an algebraically closed field

*Needs:* Mathlib `Polynomial.resultant_map_map`, `Polynomial.resultant_add_right_deg`,
`Polynomial.resultant_comm`, `Polynomial.resultant_eq_zero_iff`,
`Polynomial.resultant_zero_right`; for the corollaries only, Mathlib
`Polynomial.exists_mul_add_mul_eq_C_resultant`, `MvPolynomial.finSuccEquiv`.

- **Specialization** (`map_resultant_eq_zero_iff`): for `f, g` over a commutative ring `A`,
  formal degrees `m ≥ deg f` and `n ≥ deg g`, not both `0`, and `φ : A →+* K` with `K`
  algebraically closed, `φ(Res_{m,n}(f, g)) = 0` if and only if the coefficients of `f` at `m` and
  of `g` at `n` both vanish under `φ` or the specialized polynomials have a common root in `K`
  (Cox–Little–O'Shea, Ch. 3, §6, Proposition 6, p. 167, and Corollary 7, p. 168, at the actual
  degrees). At `m = deg f` and `n = deg g` the two coefficients are the leading coefficients.

For a field `k`, `A = k`, `φ` the embedding into an algebraic closure and `m = n = d ≥ 1`, this
is the criterion of [ArithmeticDynamics] §0.12 read through its §0.4: the binary forms
`X₁ᵈ f(X₀/X₁)` and `X₁ᵈ g(X₀/X₁)` have a common zero in the projective line over the closure,
the common zero at infinity being the vanishing of both coefficients at `d`. That case is owned
there and is not a separate target here; this statement adds the specialization `φ` from a
commutative ring, unequal formal degrees and the affine form.

Corollaries in prose, the elimination and extension statements for two polynomials: for
`f, g ∈ F[x₀, …, xₙ]` viewed in `F[x₁, …, xₙ][x₀]` by `MvPolynomial.finSuccEquiv`, one of them of
positive degree in `x₀`, the resultant `h` at the actual degrees lies in the ideal `(f, g)`
(Cox–Little–O'Shea, Proposition 5, p. 164, and (8), p. 167), by
`Polynomial.exists_mul_add_mul_eq_C_resultant`, whose hypothesis is that the two formal degrees
are not both `0`; and if moreover `F` is algebraically closed, then `h(c) = 0` if and only if
both leading coefficients vanish at `c` or `f(a, c) = g(a, c) = 0` for some `a ∈ F`, by
`map_resultant_eq_zero_iff` at the actual degrees with `φ` the evaluation at `c`.

*Proof route.* Here `m + n ≥ 1` and `φ(Res_{m,n}(f, g)) = Res_{m,n}(f̄, ḡ)` by
`Polynomial.resultant_map_map`, with `deg f̄ ≤ m` and `deg ḡ ≤ n`. If the coefficients of `f̄` at
`m` and of `ḡ` at `n` both vanish, the row of the Sylvester matrix of `f̄, ḡ` at the formal
degrees `m, n` that holds these two coefficients is `0`. Otherwise, by
`Polynomial.resultant_comm`, let the coefficient of `f̄` at `m` be nonzero, so that `f̄` has
degree `m`. If `ḡ ≠ 0`, `Polynomial.resultant_add_right_deg` gives
`Res_{m,n}(f̄, ḡ) = lc(f̄)^{n − deg ḡ} Res(f̄, ḡ)`, and `Polynomial.resultant_eq_zero_iff` over `K`
turns the vanishing of `Res(f̄, ḡ)` into a common factor of positive degree, hence a common
root. If `ḡ = 0`, then `Res_{m,n}(f̄, 0) = 0ᵐ f̄(0)ⁿ` by `Polynomial.resultant_zero_right`: for
`m ≥ 1` it is `0` and every root of `f̄` is a common root; for `m = 0`, where `n ≥ 1`, it is
`lc(f̄)ⁿ ≠ 0`, and the constant `f̄` has no root.

**Checks.**
- `f = aX + 1`, `g = X² − 1` at the degrees `1, 2`, `a ↦ 0`: `Res = 1 − a²` and `φ(Res) = 1`; no
  common root, and the coefficient `1` of `g` at `2` does not vanish.
- `f = aX`, `g = X − 3` at `1, 1`, `a ↦ 0`: `Res = −3a` and `φ(Res) = 0`; `f̄ = 0` and `ḡ` share
  the root `3`.
- `f = aX² + 1`, `g = aX + 1` at `2, 1`, `a ↦ 0`: `Res = a(a + 1)` and `φ(Res) = 0`; both
  leading coefficients vanish, and `f̄ = ḡ = 1` have no common root.
- One constant, `f = X² + 1`, `g = b` at `2, 0`, `b ↦ 0`: `Res_{2,0}(f, g) = b²` and
  `φ(Res) = 0`; `ḡ = 0` vanishes at the roots of `f̄ = X² + 1`, and `lc f = 1`.
- Formal degrees above the actual ones, `f = X`, `g = X + 1` over `ℚ` with `φ` the embedding into
  an algebraic closure: `Res_{2,2}(f, g) = 0`, because both coefficients at `2` vanish, although
  `f` and `g` have no common root and `Res_{1,1}(f, g) = 1`.
- `f = X`, `g = X² + 1` at `2, 2`: `Res_{2,2}(f, g) = 1`; the coefficient of `g` at `2` is `1`
  and there is no common root.
- Negative control: `f = a`, `g = b` at `0, 0`, `a, b ↦ 0`: `Res_{0,0} = 1 ≠ 0`, while both
  coefficients at `0` vanish; one positive formal degree is needed.
- Negative control: without `deg f ≤ m` the criterion fails. For `f = X² + X + 1`, `g = X + 1`
  at `1, 1`, Mathlib's `Res_{1,1}` reads the coefficients of `f` up to index `1` only and is
  `Res_{1,1}(X + 1, X + 1) = 0`, while the coefficient of `f` at `1` is `1` and `f(−1) = 1`.
- Negative control (membership): `f = g = x₁`, of degree `0` in `x₀`: `Res_{0,0} = 1` does not
  lie in the ideal `(x₁)`.

### 7.2 Binomial resultants and trinomial discriminants

*Needs:* Mathlib `Polynomial.resultant`, `Polynomial.resultant_add_mul_right`,
`Polynomial.resultant_comm`, `Polynomial.resultant_map_map`, `Polynomial.discr`; Tau Ceti
`Polynomial.discr_map_of_natDegree_eq`, `Polynomial.Monic.prod_roots_eval_derivative`; for the
Checks, Tau Ceti `Polynomial.discr_X_pow_sub_C`, `TauCeti.discr_depressedQuartic`,
`TauCeti.discr_X_pow_five_add_C_mul_X_add_C`.

- **Binomials** (`resultant_X_pow_sub_C_X_pow_sub_C`): with `d = gcd(r, s)`, over every
  commutative ring, `Res_{r,s}(Xʳ − a, Xˢ − b) = (−1)^{(r+1)s} (a^{s/d} − b^{r/d})^d`, including
  `r = 0` or `s = 0` (Swan, Lemma 3, p. 1104, with the sign `(−1)ˢ` for his resultant, which for
  monic `f, g` is the product of `f(βⱼ)` over the roots `βⱼ` of `g` and is `(−1)^{rs}` times
  Mathlib's; Prasolov,
  Example 1.3.10, p. 26, where the sign `(−1)ˢ` is printed for the determinant of the Sylvester
  matrix and is correct exactly when `r` or `s` is even).
- **Swan's formula** (`discr_X_pow_add_C_mul_X_pow_add_C`): for `0 < k < n`, `d = gcd(n, k)`,
  `n₁ = n/d`, `k₁ = k/d` and `a, b` in any commutative ring,
  `Disc(Xⁿ + aXᵏ + b) = (−1)^{n(n−1)/2} b^{k−1} S^d` with
  `S = n^{n₁} b^{n₁−k₁} + (−1)^{n₁+1} (n − k)^{n₁−k₁} k^{k₁} a^{n₁}` (Swan, Theorem 2, p. 1105;
  Prasolov, Example 1.3.11, p. 26).

Corollary in prose: `Disc(Xⁿ + aX + b) = (−1)^{n(n−1)/2} [nⁿ b^{n−1} + (−1)^{n+1} (n − 1)^{n−1} aⁿ]`
for `n ≥ 2`, the case `k = 1`.

*Proof route.* Binomials: the reduction of Swan and Prasolov, over a field and for `a, b ≠ 0`,
by induction on `r + s`. For `r ≥ s > 0`, `Xʳ − a = X^{r−s} (Xˢ − b) + b (X^{r−s} − a/b)`, so
`Polynomial.resultant_add_mul_right`, a change of formal degree and the factor `bˢ` for the
scalar `b` reduce `(r, s, a, b)` to `(r − s, s, a/b, b)` up to a sign, and
`bˢ ((a/b)^{s/d} − b^{(r−s)/d})^d = (a^{s/d} − b^{r/d})^d`; `Polynomial.resultant_comm` handles
`r < s`, and the formal degree `0` is the base. The identity over the fraction field of `ℤ[a, b]`
holds in `ℤ[a, b]` and specializes to every commutative ring by `Polynomial.resultant_map_map`.
Swan: prove the
identity in the universal ring `ℤ[a, b]` and specialize by `Polynomial.discr_map_of_natDegree_eq`
(the polynomial is monic of degree `n`). Over an algebraic closure of the fraction field of
`ℤ[a, b]`, `Polynomial.Monic.prod_roots_eval_derivative` writes the discriminant as
`± ∏ f′(αᵢ)`; at a root, `αᵢ f′(αᵢ) = −(n − k) a αᵢᵏ − n b`, and `∏ αᵢ = ± b ≠ 0`, so
`∏ f′(αᵢ)` is `± b⁻¹` times the resultant of `f` and `(n − k) a Xᵏ + n b`, which the binomial
formula (through the substitution `y = Xᵈ`) evaluates.

**Checks.**
- `r = s = 1`: `Res(X − a, X − b) = a − b`, which is `(−1)^{2}(a − b)`.
- `r = 2`, `s = 4`: `(a² − b)²`.
- `r = 2`, `s = 3`: `(−1)⁹ (a³ − b²) = b² − a³`.
- `r = 0`, `s = 3`: `Res_{0,3}(1 − a, X³ − b) = (1 − a)³`, and the formula gives
  `(−1)³ (a − 1)³` with `d = 3`.
- `r = s = 0`: both sides are `1`, with `d = 0` and Mathlib's `x / 0 = 0`.
- Swan at `n = 2`, `k = 1`: `a² − 4b`.
- Swan at `n = 3`, `k = 1`: `−4a³ − 27b²`.
- Swan at `n = 4`, `k = 2` (`d = 2`): `16 b (a² − 4b)²`.
- Swan at `n = 5`, `k = 2`: `b (108 a⁵ + 3125 b³)`.
- Swan at `n = 6`, `k = 4` (`d = 2`): `−64 b³ (4a³ + 27b)²`.
- Swan at `n = 5`, `k = 1`: `256 a⁵ + 3125 b⁴`, Tau Ceti's
  `TauCeti.discr_X_pow_five_add_C_mul_X_add_C`.
- Swan at `n = 4`, `k = 1`: `256 b³ − 27 a⁴`, Tau Ceti's `TauCeti.discr_depressedQuartic` for
  `X⁴ + pX² + qX + r` at `p = 0`, `q = a`, `r = b`.
- `b = 0`, `n = 4`, `k = 2`: both sides are `0` (`X⁴ + aX²` has the double root `0`).
- `a = 0`, every `0 < k < n`: Swan's formula is `(−1)^{n(n−1)/2} nⁿ b^{n−1}`, because
  `S^d = nⁿ b^{n−k}`; this is Tau Ceti's `Polynomial.discr_X_pow_sub_C` at `−b`.
- Negative control: for Mathlib's resultant the sign `(−1)ˢ` fails at `r = s = 1`, where it
  gives `b − a`; `b − a` is Swan's resultant of `X − a` and `X − b`, the value of `X − a` at the
  root `b` of `X − b`.
- Negative control: `k = n = 3` is excluded; at `a = 1` the formula gives `−216 b²`, while
  `Disc(2X³ + b) = −108 b²`.

### Dependencies

Mathlib's resultant and discriminant; Tau Ceti's discriminant base change and root-product
formula. Layer 7 does not use Layers 1–6.

## Downstream consumers

- Real-root counting by Hermite's quadratic form: through the congruence of Hermite's Hankel
  matrix with the Bézout matrix, `signature_bezout_eq_cauchyIndex` and its corollaries (the
  Tarski query and the number of real roots as signatures), with the rank formula
  `rank_bezout`, give a second proof of Hermite's theorem.
- Subresultant algorithms over domains use the pseudo-division of Layer 2 and the
  pseudo-remainder sequence of 3.3 for their degree-gap factors.
- Factorization algorithms can take the squarefree decomposition and Yun's algorithm of Layer 4
  as their first step, and the cofactor degrees of 3.2 for Hensel lifting.
- Elimination over two variables uses `map_resultant_eq_zero_iff` and its prose corollaries.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here: the recurrence of the Newton coefficients, the addition of a node and Newton's form
of Mathlib's interpolant over a field (Layer 1); `pseudoQuo`, `pseudoRem` and their theory over a
commutative ring (Layer 2); the Euclidean remainder and cofactor sequences
`xgcdRemainder`, `xgcdCofactorLeft`, `xgcdCofactorRight` with `IsXgcdLength`, their relation to
`EuclideanDomain.xgcdAux` and to `Polynomial.sturmSeq`, and `pseudoRemSeq` (Layer 3);
`squarefreeFactor` and Yun's `yunV`, `yunW`, `yunFactor` (Layer 4); the Mason–Stothers bound by
`n₀` and Davenport's inequality (Layer 5); rank and signature of the Bézout matrix (Layer 6);
specialization of resultants, binomial resultants and Swan's formula (Layer 7).

**Not owned here.**
- The Bézout matrix, its polynomial identity, symmetry, antisymmetry, bilinearity and determinant
  for two polynomials of exact degree `d` are [HypergeometricMotives] §3.8; this roadmap carries
  a verbatim copy of the definition, and the determinant at formal degrees is a prose corollary
  in 6.1.
- This roadmap defines no divided difference: the object with that name is that of
  [SplinesAndMultiresolution] §1.1, for real functions and with confluent nodes, and its explicit
  formula, its identification with the leading coefficient of the interpolant, the polynomial
  case, the mean value theorem and Leibniz's rule over `ℝ` are [SplinesAndMultiresolution]
  §1.1–1.3. Layer 1 states its theorems for the coefficient of Mathlib's interpolant, with values
  in an arbitrary field and on distinct nodes; on distinct real nodes that coefficient is the
  divided difference of [SplinesAndMultiresolution] by its §1.2, and the explicit formula and
  the polynomial case over a field are prose corollaries in 1.1.
- The interpolation error over `ℝ` is [PolynomialInterpolationAndBestApproximation]; Layer 1 is
  algebraic.
- The signed remainder sequence, its gcd relation, the Cauchy index with its Euclidean
  recurrence, the Sturm–Tarski theorem and the Tarski query are [RealAlgebraicGeometry] Layer 1;
  subresultants, their agreement with signed remainder sequences, the gcd criterion and the count
  of distinct roots are its Layer 2, implemented in Tau Ceti. The gcd relation is Tau Ceti's
  `getLast?_sturmSeq_associated_gcd`: the last entry of `Polynomial.sturmSeq` is associated to
  the gcd. 3.3 identifies the signed remainder sequence with the Euclidean one, which turns that
  lemma into the last-remainder statement of 3.2; 6.2 consumes the Cauchy index. Tau Ceti's
  predicate for signed remainder chains
  (`TauCeti/Algebra/Polynomial/Sturm/SignedRemainders.lean`) is a property of a list over an
  ordered field, with positive scalings allowed; the sequences of Layer 3 are explicit, indexed
  by `ℕ` and over every field.
- The Hermite trace form and its signature over `ℝ` for zero-dimensional ideals are
  [ZeroDimensionalIdeals] §3, and the squarefree part `p / gcd(p, p′)` is used there in §4.2
  without being owned; Layer 4 owns it.
- Gröbner-basis elimination is [GroebnerGeometry]; 7.1 is elimination by resultants for two
  polynomials.
- The resultant of a pair of binary forms at formal degrees is [ArithmeticDynamics] §0.4; its
  vanishing exactly at a common zero in the projective line over an algebraic closure, for two
  forms of the same degree `d ≥ 1` over a field, is its §0.12; and the certificate
  `G₀ F₀ + G₁ F₁ = Res · X_k^{2d−1}` for two forms of degree `d ≥ 1` over a commutative ring is
  its §0.15. Through §0.4, §0.12 is the case of `map_resultant_eq_zero_iff` in which `A` is a
  field, `φ` is its embedding into an algebraic closure and `m = n ≥ 1`; that case is owned
  there. 7.1 adds an arbitrary homomorphism `φ` from a commutative ring, unequal formal degrees,
  the affine statement with a common root and two coefficients, and the elimination corollaries
  for two multivariate polynomials. The membership corollary of 7.1 is an application of
  Mathlib's `Polynomial.exists_mul_add_mul_eq_C_resultant` to polynomials in `x₀`; the
  homogeneous certificate of §0.15 is not restated here.
- The gcd with the derivative over every field, in the prose form of 4.2, is a target here; 4.2
  gives a Lean name only to the case `char F = 0` or `deg f < char F`. Its perfect-field case,
  the squarefree part `f / gcd(f, f′)` as `lc(f)` times the product of the irreducible factors
  whose multiplicity is not divisible by the characteristic, is the statement that
  FactorizationOfPolynomials 1.0 names. The part of `gcd(f, f′)` with multiplicities divisible
  by the characteristic and the reduction to squarefree polynomials through `p`-th roots, which
  that roadmap builds on it, are owned there.
- Tau Ceti's squarefree bases (`TauCeti/RingTheory/Polynomial/SquarefreeBasis.lean`) are a
  different object from the squarefree decomposition of Layer 4: a predicate on a finite set of
  primitive, squarefree, pairwise coprime polynomials over a GCD domain, through whose powers
  every member of a finite family factors; Layer 4 is the decomposition of one polynomial over a
  field by multiplicity, with uniqueness and Yun's algorithm.
- Mathlib owns Lagrange interpolation with the Neville–Aitken recurrence
  `Lagrange.interpolate_eq_add_interpolate_erase` and the leading-coefficient sum
  `Lagrange.coeff_eq_sum`; Euclidean division in `F[X]`; the extended Euclidean algorithm of a
  Euclidean domain, `EuclideanDomain.xgcdAux` with `EuclideanDomain.gcdA`, `EuclideanDomain.gcdB`
  and `EuclideanDomain.gcd_eq_gcd_ab`, for which Layer 3 adds the index-wise invariants and
  degrees through its own sequences and the identification of 3.2; `Polynomial.sturmSeq`; the
  resultant and the discriminant with their algebraic rules, the abc theorem `Polynomial.abc` with
  the radical, and Fermat's theorem `Polynomial.flt` for nonzero polynomials; Tau Ceti owns the
  Cauchy index, the Tarski query, the discriminant under base change, the binomial discriminant
  `Polynomial.discr_X_pow_sub_C`, the discriminant `TauCeti.discr_depressedQuartic` of
  `X⁴ + pX² + qX + r` and the discriminant `TauCeti.discr_X_pow_five_add_C_mul_X_add_C` of
  `X⁵ + aX + b`; the first is the case `a = 0` of Swan's formula in 7.2, the second at `p = 0`
  its case `(n, k) = (4, 1)` and at `q = 0` its case `(4, 2)`, and the third its case `(5, 1)`.

## Exact supplier contracts

### From Mathlib

- `Lagrange.interpolate`, `Lagrange.nodal`, `Lagrange.nodalWeight`,
  `Lagrange.eval_interpolate_at_node`, `Lagrange.degree_interpolate_lt`,
  `Lagrange.eq_interpolate_of_eval_eq`: interpolation on distinct nodes (Layer 1).
- `Lagrange.interpolate_eq_add_interpolate_erase`: for distinct indices `i, j` of the node set
  and injective nodes, the interpolant is the sum of the interpolants without `j` and without
  `i`, times `(X − v j)/(v i − v j)` and `(X − v i)/(v j − v i)`; the Neville–Aitken recurrence
  (1.1).
- `Lagrange.coeff_eq_sum`: for injective nodes and `deg P` below the number of nodes, the
  coefficient of `P` at that number minus one is `∑ᵢ P(vᵢ) / ∏_{j ≠ i} (vᵢ − vⱼ)` (1.1).
- `Polynomial.modByMonic_add_div`, `EuclideanDomain.mod_eq_sub_mul_div`,
  `Polynomial.degree_mod_lt`: division identities and the degree of a remainder (Layers 2–3).
- `EuclideanDomain.xgcdAux`, `EuclideanDomain.xgcdAux_rec`, `EuclideanDomain.xgcd_zero_left`,
  `EuclideanDomain.xgcdAux_fst`, `EuclideanDomain.gcdA`, `EuclideanDomain.gcdB`,
  `EuclideanDomain.gcd_eq_gcd_ab`: the extended Euclidean algorithm of a Euclidean domain with
  decidable equality, its step for a nonzero first remainder, its value at a zero first
  remainder, its first component, and Bézout's identity `gcd a b = a * gcdA a b + b * gcdB a b`
  (3.2).
- `Polynomial.sturmSeq`, `Polynomial.sturmSeq_cons`, `Polynomial.neg_mod`: the signed remainder
  sequence (3.3).
- `UniqueFactorizationMonoid.normalizedFactors`, `UniqueFactorizationMonoid.radical`,
  `Polynomial.Separable`: factorization and separability (Layer 4).
- `EuclideanDomain.divRadical`, `divRadical_dvd_derivative`: over a field with decidable
  equality, `f / radical f` divides `f′` (4.2).
- `Polynomial.abc`, `Polynomial.flt`, `Polynomial.rootSet`, `IsCoprime.map`,
  `Polynomial.derivative_map`, `Polynomial.expand_contract`: the abc theorem, base change, and
  `f = (contract p f)(Xᵖ)` for `f′ = 0` in characteristic `p ≠ 0` (Layer 5).
- `Matrix.rank`, `Matrix.rank_mul_eq_left_of_isUnit_det`, `Matrix.rank_mul_eq_right_of_isUnit_det`,
  `Matrix.toQuadraticForm'`, `sigPos`, `sigNeg`, `QuadraticForm.equivalent_weightedSumSquares`,
  `QuadraticForm.sigPos_of_equiv_weightedSumSquares`,
  `QuadraticForm.sigNeg_of_equiv_weightedSumSquares`, `QuadraticMap.Equivalent.sigPos_eq`,
  `QuadraticMap.Equivalent.sigNeg_eq`: rank and Sylvester's law of inertia (Layer 6).
- `Polynomial.resultant`, `Polynomial.resultant_add_mul_right`, `Polynomial.resultant_comm`,
  `Polynomial.resultant_eq_zero_of_lt_lt`, `Polynomial.resultant_map_map`,
  `Polynomial.resultant_eq_zero_iff`, `Polynomial.resultant_add_right_deg`,
  `Polynomial.resultant_zero_right` (`Res_{m,n}(f, 0) = 0ᵐ f(0)ⁿ`),
  `Polynomial.exists_mul_add_mul_eq_C_resultant` (for formal degrees not both `0`),
  `Polynomial.discr`, `MvPolynomial.finSuccEquiv`: resultants and discriminants (Layers 6–7).

### From Tau Ceti

- `Polynomial.cauchyIndex`, `Polynomial.cauchyIndex_mod`, `Polynomial.cauchyIndex_derivative`,
  `Polynomial.cauchyIndex_derivative_mul_univ`
  (`TauCeti/Algebra/Polynomial/Sturm/CauchyIndex/Basic.lean`): the Cauchy index, its reduction
  modulo the denominator, and its values on `f′/f` and `f′q/f` (6.2).
- `Polynomial.cauchyIndex_univ_eq_add_cauchyIndex_neg_mod`
  (`TauCeti/Algebra/Polynomial/Sturm/CauchyIndex/Sequence.lean`): over a real closed field, for
  `p, q ≠ 0`, the whole-line index of `q/p` is that of `−(p % q)/q` plus
  `sign(lc p) sign(lc q)` when `deg p + deg q` is odd (6.2).
- `Polynomial.tarskiQuery` (`TauCeti/Geometry/RealAlgebraic/SignDetermination/Defs.lean`): the
  Tarski query (6.2).
- `getLast?_sturmSeq_associated_gcd` (`TauCeti/Algebra/Polynomial/Sturm/GCD.lean`): the last
  entry of `Polynomial.sturmSeq` is associated to the gcd of the two polynomials (3.2, 3.3).
- `Polynomial.discr_map_of_natDegree_eq`, `Polynomial.Monic.prod_roots_eval_derivative`,
  `Polynomial.discr_X_pow_sub_C` (`TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`):
  the discriminant under a degree-preserving map, as a product of `f′` over the roots of a split
  monic polynomial, and of a binomial (7.2).
- `TauCeti.discr_depressedQuartic`, `TauCeti.discr_X_pow_five_add_C_mul_X_add_C` (same file):
  over every commutative ring,
  `Disc(X⁴ + pX² + qX + r) = 256r³ − 128p²r² + 144pq²r − 27q⁴ + 16p⁴r − 4p³q²` and
  `Disc(X⁵ + aX + b) = 256a⁵ + 3125b⁴`; special cases of Swan's formula, used in the Checks of
  7.2 and by no route.

### From [HypergeometricMotives]

- §3.8: the Bézout matrix (verbatim copy), its bilinearity and antisymmetry, and
  `det = (−1)^{d(d−1)/2} Res(f, g)` for `f, g` of degree exactly `d` (6.1).

### From [SplinesAndMultiresolution]

- §1.1: the divided difference of a real function at real nodes, by the recursion on distinct
  end nodes and a derivative at coinciding end nodes; §1.2: on distinct nodes it is the
  coefficient of `Xⁿ` of Mathlib's interpolant (the comparison in 1.1).

### From [RealAlgebraicGeometry]

- Layer 1: the Cauchy index and the signed remainder sequence, consumed through the Tau Ceti
  declarations above (3.3, 6.2). Layer 2: subresultants, named in 3.3 and not used by a route.

## Beyond this roadmap

- **Fast Euclidean algorithms** and the cost of the extended Euclidean algorithm as a count of
  field operations; the degree sum of 3.2 is the input of such counts.
- **Subresultant pseudo-remainder sequences** with scalar factors that keep coefficients small,
  which belong with subresultants.
- **Computing the squarefree decomposition over an imperfect field** of positive characteristic
  when an irreducible factor is inseparable or a multiplicity is at least `char F`. 4.1 gives
  the decomposition in every characteristic and 4.2 the gcd with the derivative over every
  field; the computation through `p`-th roots over a perfect field is FactorizationOfPolynomials
  1.0.
- **The Bézoutian over a commutative ring as a factorization of the Sylvester matrix**, and the
  Hankel form of the Bézoutian.

## Prior formalization

- [lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this
  roadmap, at commit ee86ee8, proves without `sorry` most of Layers 1–5 and 7 in other forms,
  written to its own statements and cited here as a source, not as the specification:
  - POLY/Interpolation/Newton.lean: a divided difference of values in a field, defined by the
    recursion, with its linearity, coeff_interpolate_Ico (it is the coefficient of `X^k` of the
    interpolant on distinct nodes, which gives the recurrence of 1.1), interpolate_sub_nodal_eq
    and interpolate_eq_sum_dividedDifference_mul_nodal, the last two for nodes starting at
    index `0`.
  - POLY/Division/PseudoDivision.lean: pseudoQuo and pseudoRem through a step function, with
    C_leadingCoeff_pow_mul_eq, degree_pseudoRem_lt, eq_pseudoQuo_of_eq and dvd_pseudoRem; base
    change is not there.
  - POLY/Division/ExtendedEuclid.lean: the remainders and cofactors through a state function,
    with the invariants of 3.1 except the cofactor gcd, and the statements of 3.2; the relations
    to Mathlib's extended gcd and signed remainder sequence, and pseudo-remainder sequences, are
    not there.
  - POLY/Squarefree/Decomposition.lean: squarefreeFactor with its properties, existence and
    uniqueness for monic `f`, gcd_derivative_eq_prod_squarefreeFactor_pow, Yun's algorithm with
    yun_invariants and yunFactor_eq_squarefreeFactor, all for monic `f`; 4.2–4.3 here assume
    only `f ≠ 0`.
  - POLY/Squarefree/MasonStothers.lean: mason_stothers, fermat_le_two and
    natDegree_davenport_example with the hypotheses of Layer 5, and davenport for nonconstant
    `f` and `g`, with the descent through `p`-th powers used in the route of 5.2.
  - POLY/Resultant/Bezoutian.lean: its own Bézoutian matrix, defined from a bivariate quotient,
    with det_bezoutian at formal degrees; rank and signature are not there.
  - POLY/Resultant/Trinomial.lean: discr_X_pow_add_C_mul_X_pow_add_C over every commutative ring
    and its case discr_X_pow_add_C_mul_X_add_C, by roots of unity rather than the binomial
    resultant.
  - POLY/Resultant/Elimination.lean: the membership and eval_resultantFinSucc_eq_zero_iff over an
    algebraically closed field, for multivariate polynomials; the general specialization
    `map_resultant_eq_zero_iff` is not there.

## References

Page numbers are those of the printings listed here; other editions and the authors' online
versions are numbered differently.

- S. Basu, R. Pollack and M.-F. Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer,
  2006. Used: Notation 9.3, p. 326; Theorem 9.4 and Lemma 9.5, p. 327; Lemma 9.7, p. 328;
  Corollaries 9.8 and 9.9 and Proposition 9.10, p. 329.
- N. Bourbaki, *Algebra II, Chapters 4–7*, Springer, 2003. Used: Ch. IV, §1, no. 6,
  Proposition 10, p. A.IV.10.
- D. A. Cox, J. Little and D. O'Shea, *Ideals, Varieties, and Algorithms*, 4th ed., Springer,
  2015. Used: Ch. 3, §6, Proposition 5, p. 164; (8) and Proposition 6, p. 167; Corollary 7,
  p. 168.
- J. von zur Gathen and J. Gerhard, *Modern Computer Algebra*, 3rd ed., Cambridge University
  Press, 2013. Used: Algorithm 3.6, p. 48; Lemma 3.8, p. 49; p. 51; Lemma 3.10, p. 52;
  Exercise 5.11, p. 134; §14.6, p. 394, with Algorithm 14.19 and Theorem 14.20; the squarefree
  decomposition, Algorithm 14.21 and Lemma 14.22, p. 395; Theorem 14.23 and its proof, p. 396;
  Exercise 14.22, p. 425; Exercise 14.30, p. 426.
- S. Lang, *Algebra*, revised 3rd ed., Springer GTM 211, 2002. Used: Ch. IV, §7, Theorem 7.1,
  p. 194; p. 195; Ch. IV, Exercise 13, p. 215.
- M. Mignotte and D. Ştefănescu, *Polynomials: An Algorithmic Approach*, Springer, 1999. Used:
  §1.7.3, (36) and the Remark, p. 51.
- B. Mishra, *Algorithmic Algebra*, Springer, 1993. Used: Theorem 5.2.1, p. 168.
- V. V. Prasolov, *Polynomials*, Springer, 2004. Used: Examples 1.3.10 and 1.3.11, p. 26;
  p. 135; Theorem 4.3.1, p. 154; Theorem 4.3.2, p. 155; Remark and Theorem 4.3.3, p. 156.
- R. G. Swan, *Factorization of polynomials over finite fields*, Pacific J. Math. 12 (1962),
  1099–1106. Used: the resultant and Lemma 3, p. 1104; Theorem 2, p. 1105.
- F. Winkler, *Polynomial Algorithms in Computer Algebra*, Springer, 1996. Used: Theorem 2.2.2,
  p. 40; Definition 2.2.1, p. 41.

[ArithmeticDynamics]: ../ArithmeticDynamics/README.md
[GroebnerGeometry]: ../GroebnerGeometry/README.md
[HypergeometricMotives]: ../HypergeometricMotives/README.md
[PolynomialInterpolationAndBestApproximation]:
  ../PolynomialInterpolationAndBestApproximation/README.md
[RealAlgebraicGeometry]: ../../Completed/RealAlgebraicGeometry/README.md
[SplinesAndMultiresolution]: ../SplinesAndMultiresolution/README.md
[ZeroDimensionalIdeals]: ../ZeroDimensionalIdeals/README.md
