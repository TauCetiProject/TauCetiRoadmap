# Roadmap: Routh–Hurwitz criteria and stable polynomials

**Summary.** A linear differential equation with constant coefficients has all its solutions
decaying exactly when every root of its characteristic polynomial lies in the open left
half-plane; the polynomial is then called Hurwitz stable. For a difference equation the roots
must lie in the open unit disc, and the polynomial is called Schur stable. The classical theory
decides both properties from the coefficients by finitely many sign conditions, without locating
a single root. This roadmap builds that theory.

The first main theorem is the Routh–Hurwitz criterion. Write a real polynomial of degree `n` as
`a₀ Xⁿ + a₁ Xⁿ⁻¹ + ⋯ + aₙ` with `a₀ > 0`, and form its Hurwitz determinants `Δ₁, …, Δₙ`, the
leading principal minors of the matrix whose rows are `a₁ a₃ a₅ …`, `a₀ a₂ a₄ …`, then the same
two rows shifted one place to the right, and so on. The polynomial is Hurwitz stable exactly
when all `Δₖ` are positive. When none of them is zero there is more: the polynomial has no root
on the imaginary axis, and the number of its roots in the open right half-plane is the number
of sign changes in `a₀, Δ₁, Δ₂/Δ₁, …, Δₙ/Δₙ₋₁`. Orlando's formula expresses `Δₙ₋₁` as a
constant times the product of the sums `zᵢ + zⱼ` of pairs of roots.

The second is the Hermite–Biehler theorem. Split `p(X) = h(X²) + X g(X²)` into its even and odd
parts. A real `p` of degree at least one is Hurwitz stable exactly when `h` and `g` have real,
simple, negative roots that alternate, the largest belonging to `h`, and leading coefficients of
the same sign.

The third is the Schur–Cohn test for the disc. A complex polynomial of degree at least one has
all its roots in the open unit disc exactly when `|p(0)|` is less than the modulus of its leading
coefficient and an explicit polynomial of one degree less has the same property. For real
polynomials, a Möbius change of variable turns the disc problem into the half-plane problem.

The first two rest on one elementary step, due to Routh and given a short proof by Meinsma. It
removes the leading term of `p` with a multiple of its odd or even part. It keeps the roots on
the imaginary axis, and it loses exactly one root, on a side fixed by the sign of `a₀ a₁`. The
third rests on Rouché's theorem.

The roadmap uses Rouché's theorem and the continuity of polynomial roots from Tau Ceti. It
connects to LinearSystemsAndControl, whose Hurwitz and Schur stable matrices are characterised
here through their characteristic polynomials and a Cayley transform.

Layer 1 defines stability, proves that a stable polynomial has positive coefficients, and
studies the Routh step. Layer 2 proves the Routh–Hurwitz criterion, Routh's count, Orlando's
formula and the explicit criteria in degrees two to four. Layer 3 proves the Hermite–Biehler
theorem. Layer 4 treats the unit disc. Layer 5 carries the results to matrices.

## Conventions

A real polynomial `p` of degree `n = natDegree p` is written `a₀ Xⁿ + a₁ Xⁿ⁻¹ + ⋯ + aₙ`: the
coefficient `a_k` is `p.coeff (n - k)` for `0 ≤ k ≤ n`, and `a_k = 0` for an integer `k` outside
`[0, n]`. So `a₀` is the leading coefficient, and the zero polynomial has `n = 0` and `a₀ = 0`.
Roots of a real polynomial are the complex roots of `p.map (algebraMap ℝ ℂ)`, counted with
multiplicity. The open left and right half-planes are `Re z < 0` and `Re z > 0`.

`p` is Hurwitz stable when every complex root has negative real part, and a complex polynomial is
Schur stable when every root has modulus less than one. Both definitions quantify over roots, so a
nonzero constant is stable, and the zero polynomial, of which every number is a root, is not.

The even part `h` and the odd part `g` of `p` are defined by `p(X) = h(X²) + X g(X²)`; in Mathlib
they are `p.contract 2` and `p.divX.contract 2`.

The Hurwitz determinant `Δ_k` of `p`, for `k ≥ 0`, is the determinant of the `k × k` matrix
whose entry in row `i` and column `j`, both counted from `0`, is `a_(2j - i + 1)`; `Δ₀ = 1`. The
matrix depends on `p` only through its coefficients and its degree, and makes sense over any
commutative ring.

Sign changes of a finite list of reals are counted after deleting its zeros, as Mathlib's
`List.signVariations` does.

## Layer 1: stability and the Routh step

### 1.1 Hurwitz stability and Stodola's condition

Define `IsHurwitzStable p` for `p : ℝ[X]`: every complex root of `p` has negative real part.

Prove that if `p` is Hurwitz stable with `a₀ > 0`, then every coefficient `p.coeff k` with
`k ≤ natDegree p` is positive: `coeff_pos_of_isHurwitzStable`. (Gantmacher XV §13,
pp. 220–221, (82).)

Route. Induction on the degree. If `p` has a real root `r`, then `r < 0`, `p = (X - r) p₁` with
`p₁` real, stable, of positive leading coefficient, and multiplying by `X + |r|` keeps all
coefficients positive. Otherwise take a nonreal root `z`; its conjugate is also a root since `p`
is real, so the real quadratic `X² - 2 Re(z) X + |z|²` divides `p`, and its coefficients are
positive since `Re z < 0`. The product of two real polynomials with all coefficients up to their
degrees positive has the same property.

**Checks.**

- `X² + 1` has positive coefficients and is not stable (roots `±i`); `X² + 3X + 2` is stable
  with roots `-1, -2`: positivity is necessary, not sufficient.
- `-X - 1` is stable with `a₀ = -1` and negative coefficients: the sign of `a₀` is needed. A
  constant `c > 0` is stable and its single coefficient is positive.

*Needs:* Mathlib `Polynomial.mul_divByMonic_eq_iff_isRoot`, `Complex.isAlgClosed`.

### 1.2 The Routh step

For `p` of degree `n`, the Routh tail is `routhTail p = a₁ Xⁿ⁻¹ + a₃ Xⁿ⁻³ + ⋯`, the monomials
whose degree differs from `n` by an odd number. The Routh step is
`routhReduce p = p - (a₀ / a₁) X · routhTail p`; it removes the leading term and keeps the
coefficient of `Xⁿ⁻¹`. Write `rightRootCount p` and `leftRootCount p` for the numbers of roots,
with multiplicity, in the open right and left half-planes, and `imagAxisRoots p` for the multiset
of roots on the imaginary axis.

Prove that if `n ≥ 1` and `a₁ ≠ 0`, then `q = routhReduce p` has degree `n - 1`, the same roots
on the imaginary axis as `p` with the same multiplicities, and
`rightRootCount p = rightRootCount q + [a₀ a₁ < 0]`,
`leftRootCount p = leftRootCount q + [a₀ a₁ > 0]`, where `[·]` is `1` when the condition holds
and `0` otherwise: `routhReduce_rootCounts`. (Meinsma, Theorem 2.1 and its proof, pp. 237–238.)

Route. For `0 ≤ t ≤ 1` put `q_t = p - t (a₀ / a₁) X · routhTail p`, so `q₀ = p` and `q₁ = q`.
Split `p = P + T` with `T = routhTail p` and `P` the monomials of the parity of `n`; then
`q_t = (P - t (a₀/a₁) X T) + T`, where the first bracket has the parity of `n` and `T` the other
one. On the imaginary axis `s = iω`, a polynomial with only even powers takes real values and
one with only odd powers takes imaginary values, so `q_t(iω)` is the sum of a real and an
imaginary function of `ω`, up to the common factor `i^n`. Hence `iω` is a root of `q_t` of
multiplicity at least `k` exactly when it is one of both `P` and `T`: compare the real and
imaginary parts of the first `k` derivatives in `ω`, and note that `X T` vanishes wherever `T`
does, to at least the same order. This does not depend on `t`. For `t < 1`, `q_t`
has degree `n` and leading coefficient `(1 - t) a₀`; its roots move continuously in `t` and those
off the imaginary axis never reach it, so its counts in the two half-planes are constant on
`[0, 1)`. As `t → 1`, choose a real `τ` that is not a root of `q`; the polynomials
`wⁿ q_t(τ + 1/w)` keep degree `n` at `t = 1`, and matching their roots near `t = 1` shows that
`n - 1` roots of `q_t` converge to the roots of `q` with multiplicities while one root leaves
every bounded set. Near a root of `q` off the axis the converging roots stay on its side; near a
root `iω` of `q` of multiplicity `k` they are `k` roots of `q_t`, which has `iω` itself as a root
of multiplicity `k`, so they all equal `iω`. The sum of the roots of `q_t` is
`-a₁ / ((1 - t) a₀)`, so the escaping root has real part of the sign of `-a₀ a₁` for `t` close
to `1`.

**Checks.**

- Degree one: `p = a₀ X + a₁` with `a₁ ≠ 0` gives `routhTail p = a₁` and `q = a₁`, a nonzero
  constant; the lost root `-a₁ / a₀` is in the left half-plane exactly when `a₀ a₁ > 0`.
- `p = X³ + 2X² + 3X + 1` gives `q = 2X² + (5/2) X + 1`, both stable: one left root is lost.
- `p = X³ + X² + X + 1 = (X + 1)(X² + 1)` gives `q = X² + 1`: the imaginary roots `±i` are kept,
  the root `-1` is lost.
- Without `a₁ ≠ 0` the step divides by zero: `X² + 1` has `a₁ = 0`, and `routhReduce` returns
  `X² + 1` itself, of degree `2`, not `1`.

*Needs:* 1.1 (definitions); Tau Ceti `Polynomial.Monic.exists_rel_roots_norm_sub_lt`,
`Polynomial.eventually_exists_C_mul_prod_X_sub_C_norm_sub_lt`.

### 1.3 Hurwitz determinants under the Routh step

Define `hurwitzCoeff p m` (the coefficient `a_m`, zero outside `[0, n]`), the `k × k` leading
block `leadingHurwitzMatrix p k` of the Hurwitz matrix, and `hurwitzDeterminant p k`, which is
`Δ_k`.

Prove that if `n ≥ 1` and `a₁ ≠ 0`, then `Δ_(k+1)(p) = a₁ Δ_k(routhReduce p)` for every `k < n`:
`hurwitzDeterminant_routhReduce`. (Gantmacher XV §6, the row reduction on p. 191.)

Route. The coefficients of `q = routhReduce p` from the top are `b₀ = a₁`, `b₁ = a₂ - c a₃`,
`b₂ = a₃`, `b₃ = a₄ - c a₅`, …, with `c = a₀ / a₁`. In the `(k+1) × (k+1)` leading block of the
Hurwitz matrix of `p`, subtract `c` times each row beginning `a₁ a₃ …` (shifted) from the row
below it. The first column becomes `(a₁, 0, …, 0)`, and deleting the first row and column leaves
the `k × k` leading block of the Hurwitz matrix of `q`. Expand along the first column.

**Checks.**

- `p = X³ + 2X² + 3X + 1` has `Δ₁, Δ₂, Δ₃ = 2, 5, 5`, and `q = 2X² + (5/2) X + 1` has
  `Δ₁, Δ₂ = 5/2, 5/2`: indeed `5 = 2 · (5/2)` twice, and `Δ₁(p) = a₁ Δ₀(q) = 2`.

*Needs:* Mathlib `Matrix.det_succ_column_zero`, `Matrix.det_updateRow_add_smul_self`.

### Examples

- `X² + 3X + 2` has `Δ₁ = 3`, `Δ₂ = 6`; one Routh step gives `3X + 2`, a second gives `2`.
- By 1.3 the successive Routh steps of `p` have leading coefficients `Δ₁, Δ₂/Δ₁, …, Δₙ/Δₙ₋₁`, so
  all `n` steps are defined exactly when `Δ₁, …, Δₙ` are nonzero.

### Dependencies

1.1 uses only Mathlib. 1.2 uses the definitions of 1.1 and Tau Ceti's continuity of roots. 1.3 is
linear algebra over the definitions of 1.2.

## Layer 2: the Routh–Hurwitz theorem

### 2.1 The Routh–Hurwitz criterion

Prove that a real polynomial with `a₀ > 0` is Hurwitz stable exactly when `Δ_k > 0` for
`1 ≤ k ≤ n`: `isHurwitzStable_iff_hurwitzDeterminant_pos`. (Gantmacher XV §6, criterion (35) and
its form (36) for `a₀ > 0`, p. 194.)

Route. Induction on `n`; for `n = 0` both sides hold. For `n ≥ 1`: if `p` is stable, then
`a₁ > 0` by 1.1, so `q = routhReduce p` is defined, stable by 1.2 (it has no root on the axis and
none on the right), with leading coefficient `a₁ > 0`; by induction its determinants are
positive, and by 1.3 so are those of `p`, with `Δ₁(p) = a₁`. Conversely `Δ₁ = a₁ > 0`, the
determinants of `q` are `Δ_(k+1)(p) / a₁ > 0`, so `q` is stable by induction, and 1.2 gives no
root of `p` on the axis and none on the right.

**Checks.**

- `X² + 3X + 2`: `Δ = 3, 6`, stable. `X³ + X² + X + 1`: `Δ = 1, 0, 0`, not stable (roots `±i`).
- `X⁴ + X³ + X² + X + 1` has positive coefficients and `Δ₃ = -1`; its roots are the primitive
  fifth roots of unity, two of which have positive real part.
- Degree zero: a constant `c > 0` is stable and there is no condition to check.

*Needs:* 1.1, 1.2, 1.3.

### 2.2 Routh's count in the regular case

Prove that if `Δ_k ≠ 0` for `1 ≤ k ≤ n`, then `p` has no root on the imaginary axis, and the
number of its roots in the open right half-plane is the number of sign changes of the list
`a₀, Δ₁/Δ₀, Δ₂/Δ₁, …, Δₙ/Δₙ₋₁`: `rightRootCount_eq_signVariations`. (Gantmacher XV §6,
Theorem 4, formula (34), p. 194.)

Route. Induction on `n`, with no sign condition on `a₀`. For `n = 0` both sides are `0`. For
`n ≥ 1`, `a₁ = Δ₁ ≠ 0`; by 1.3, `Δ_k(q) = Δ_(k+1)(p) / a₁ ≠ 0` and `Δ_(k+1)(p) / Δ_k(p)` equals
`Δ_k(q) / Δ_(k-1)(q)` for `k ≥ 1`. So the list for `p` is `a₀` followed by the list for `q`, which
starts with the leading coefficient `a₁` of `q`. Its sign changes are `[a₀ a₁ < 0]` plus those of
the list of `q`, and 1.2 adds the same number to the right count and keeps the axis empty.

**Checks.**

- `X³ - X² + 2X + 1`: `Δ = -1, -3, -3`, list `1, -1, 3, 1`, two sign changes; its roots are
  about `-0.39` and `0.70 ± 1.44 i`, two on the right.
- `2X³ + X² + X + 1` has positive coefficients and `Δ = 1, -1, -1`; the list `2, 1, -1, 1` has two
  sign changes, and two roots, about `0.12 ± 0.81 i`, lie on the right.
- The hypothesis excludes `X⁴ + X³ + X² + X + 1`, where `Δ₂ = 0` and `Δ₃/Δ₂` would divide by
  zero. The zero polynomial satisfies it vacuously, and both sides are `0`.

*Needs:* 1.2, 1.3; Mathlib `List.signVariations`, `List.signVariations_cons_cons_of_ne_zero`.

### 2.3 Orlando's formula

Prove that over any field, if `p = a₀ (X - z₁) ⋯ (X - zₙ)` with `a₀ ≠ 0`, then
`Δₙ₋₁ = (-1)^(n(n-1)/2) a₀^(n-1) ∏_(i<j) (zᵢ + zⱼ)` and
`Δₙ = (-1)^(n(n+1)/2) a₀ⁿ z₁ ⋯ zₙ ∏_(i<j) (zᵢ + zⱼ)`: `hurwitzDeterminant_orlando`. (Gantmacher
XV §7, formulas (39) and (40), pp. 196–197; the book allows complex coefficients, footnote 30, and
its proof uses only ring operations and division by `a₀`.)

Route. (Proved here, after Gantmacher's auxiliary determinant.) Induction on `n`; for `n = 0`
and `n = 1` both sides are computed directly. The step from `f` of degree `n ≥ 1`, with
coefficients `a₀, …, aₙ`, to `F = (X - w) f`, whose coefficients are `aₖ - w aₖ₋₁`, is the
identity `Δₙ(F) = Δₙ₋₁(f) f(-w)`. Let `H` be the `(n + 1) × n` matrix with entries
`a_(2j - i + 1)` (rows `0, …, n`) and `D` the determinant of `H` with the column
`(wⁿ, wⁿ⁻¹, …, w, 1)` appended. (i) Subtracting from each row but the last, from the top down,
`w` times the next one turns the first `n` rows of `H` into the Hurwitz block of `F` and the
appended column into `(0, …, 0, 1)`, so `D = Δₙ(F)`. (ii) For each column `j` of `H`,
`∑ₘ (-1)ᵐ aₘ a_(2j + 1 - m) = 0`, the terms for `m` and `2j + 1 - m` cancelling. So replacing
the first row by `a₀` times itself plus `(-1)ᵐ aₘ` times row `m` for `m = 1, …, n` gives `a₀ D`
as the determinant of a matrix whose first row is `(0, …, 0, (-1)ⁿ f(-w))`. Rows `1, …, n` of
`H` have first column `(a₀, 0, …, 0)`, and deleting it with row `1` leaves the Hurwitz block of
order `n - 1` of `f`; hence `a₀ D = a₀ f(-w) Δₙ₋₁(f)`, and `a₀ ≠ 0` gives the identity. Then
`f(-w) = (-1)ⁿ a₀ ∏ᵢ (zᵢ + w)` gives (39) for `F`, since `n(n-1)/2 + n = (n+1)n/2`. Formula
(40) follows for `n ≥ 1` from `Δₙ = aₙ Δₙ₋₁` (the last column of the `n × n` block is
`(0, …, 0, aₙ)`) and `aₙ = (-1)ⁿ a₀ z₁ ⋯ zₙ`.

**Checks.**

- `n = 2`: `Δ₁ = a₁ = -a₀ (z₁ + z₂)`, the formula for the sum of the roots.
- `n = 1`: `Δ₀ = 1` and the product is empty; `Δ₁ = a₁ = -a₀ z₁`.
- `X³ + X² + X + 1` with roots `-1, i, -i`: the factor `i + (-i)` is zero, so `Δ₂ = Δ₃ = 0`.

*Needs:* 1.3 (definitions); Mathlib `Matrix.det_succ_column_zero`, `Matrix.det_succ_row_zero`,
`Matrix.det_updateRow_add_smul_self`.

### 2.4 Degrees two, three and four

Prove, for real `a₀ > 0`:

- `a₀ X² + a₁ X + a₂` is stable exactly when `a₁ > 0` and `a₂ > 0`:
  `quadratic_isHurwitzStable_iff`;
- `a₀ X³ + a₁ X² + a₂ X + a₃` is stable exactly when `a₁ > 0`, `a₃ > 0` and `a₀ a₃ < a₁ a₂`:
  `cubic_isHurwitzStable_iff`;
- `a₀ X⁴ + a₁ X³ + a₂ X² + a₃ X + a₄` is stable exactly when `a₁, a₂, a₄ > 0` and
  `a₀ a₃² + a₁² a₄ < a₁ a₂ a₃`: `quartic_isHurwitzStable_iff`.

(Gantmacher XV §13, p. 221, for the quartic; the forms here follow from 2.1 as below.)

Route. From 2.1. For the quadratic, `Δ₁ = a₁`, `Δ₂ = a₁ a₂`. For the cubic, `Δ₂ = a₁ a₂ - a₀ a₃`
and `Δ₃ = a₃ Δ₂`. For the quartic, `Δ₃ = a₁ a₂ a₃ - a₀ a₃² - a₁² a₄` and `Δ₄ = a₄ Δ₃`, while
`Δ₂ = a₁ a₂ - a₀ a₃` is positive when `Δ₃ > 0`, `a₁ > 0` and `a₄ > 0`, because
`a₃ Δ₂ = Δ₃ + a₁² a₄` and `a₃ > 0` follows from `a₁ a₂ a₃ > 0`.

**Checks.**

- `X³ + X² + X + 1` has `a₀ a₃ = a₁ a₂`: the strict inequality fails, matching the roots `±i`.
- `X⁴ + 2X³ + 3X² + 2X + 1 = (X² + X + 1)²` is stable: `1 · 4 + 4 · 1 = 8 < 12`.
- `X⁴ + X³ + X² + X + 1`: `1 + 1 = 2 > 1`, not stable.

*Needs:* 2.1.

### Examples

- A cubic with `a₀ > 0` and `a₁ a₂ < a₀ a₃` has, by 2.2, exactly two roots on the right when
  `a₁ > 0` and `a₃ > 0`: the list `a₀, a₁, (a₁ a₂ - a₀ a₃)/a₁, a₃` changes sign twice.

### Dependencies

2.1 and 2.2 use 1.1–1.3. 2.3 uses only the definitions of 1.3. 2.4 uses 2.1.

## Layer 3: the Hermite–Biehler theorem

### 3.1 Positive pairs and the Stieltjes reduction

Define `IsPositivePair h g` for `h g : ℝ[X]`, with `N = natDegree h + natDegree g`: the leading
coefficients of `h` and `g` have product `> 0`, and there are negative reals
`x₀ < x₁ < ⋯ < x_(N-1)` such that `xᵢ` is a root of `h` when `N - 1 - i` is even and of `g`
otherwise. Counting roots, `natDegree h` is `N/2` rounded up and `natDegree g` is `N/2` rounded
down, so the roots of `h` and `g` are all real, simple and negative, they alternate, and the
largest is a root of `h`. This is Gantmacher's positive pair (XV §14, Definition 3, p. 227).

Prove the two reductions (Gantmacher XV §14, Lemma, p. 229, where they form one step of a
continued fraction for `g/h`):

- if `natDegree h = natDegree g + 1` and `c = lc h / lc g`, then `(h, g)` is a positive pair
  exactly when `c > 0` and `(h - c X g, g)` is one: `isPositivePair_iff_of_natDegree_eq_succ`;
- if `natDegree h = natDegree g ≥ 1` and `c = lc g / lc h`, then `(h, g)` is a positive pair
  exactly when `c > 0` and `(h, g - c h)` is one: `isPositivePair_iff_of_natDegree_eq`.

Route. (Proved here.) Both are sign-counting arguments; assume `lc g > 0`. First reduction, with
`m = natDegree h` and `r = h - c X g`. If `(h, g)` is a positive pair, the roots
`u'₁ < ⋯ < u'_(m-1)` of `g` separate those of `h`, so the values `r(u'ⱼ) = h(u'ⱼ)` alternate in
sign, and `r(0) = h(0) > 0` while `h(u'_(m-1)) < 0`. This gives `m - 1` roots of `r`, one in each
`(u'ⱼ, u'ⱼ₊₁)` and one in `(u'_(m-1), 0)`; since `r ≠ 0` has degree at most `m - 1`, these are all
its roots and they interlace those of `g` with the largest belonging to `r`. The sign of `r` at
`u'₁` gives `lc r > 0`. Conversely, if `c > 0` and `(r, g)` is a positive pair, the values
`h(u'ⱼ) = r(u'ⱼ)` alternate, `h(0) = r(0) > 0`, and `h(u'₁)` has the sign `(-1)^(m-1)` while `h` has
the sign `(-1)^m` near `-∞`; this gives `m` roots of `h` in the right places. The second reduction
is the same argument with the roles exchanged: with `s = g - c h`, evaluate at the roots of `h`,
where `s = g`.

**Checks.**

- `h = X + 2`, `g = 3` (the parts of `X² + 3X + 2`): `N = 1`, `x₀ = -2` is a root of `h`, so the
  pair is positive. `h = 2X + 1`, `g = X + 3` (the parts of `X³ + 2X² + 3X + 1`): `N = 2`,
  `x₀ = -3` is a root of `g` and `x₁ = -1/2` a root of `h`.
- `h = 1`, `g = 0`: the leading coefficients have product `0`, not a positive pair.
- In the second reduction `natDegree h ≥ 1` is needed: for constants `h = 1`, `g = 1` the pair is
  positive but `g - c h = 0`, and `(1, 0)` is not.

*Needs:* nothing beyond the definitions; Mathlib's intermediate value theorem for polynomials.

### 3.2 The Hermite–Biehler theorem

Prove that a real polynomial of degree at least one is Hurwitz stable exactly when its even part
and odd part form a positive pair:
`IsHurwitzStable p ↔ IsPositivePair (p.contract 2) (p.divX.contract 2)`, named
`isHurwitzStable_iff_isPositivePair`. (Gantmacher XV §14, Theorem 13, p. 228; Holtz, Theorem 1.)

Route. Induction on `n`. For `n = 1`, `p = a₀ X + a₁` has `h = a₁`, `g = a₀`, and both sides say
`a₀ a₁ > 0`. For `n ≥ 2`, if `a₁ = 0` both sides fail: `p` is not stable by 1.1 (after a sign
change), and the degree count in 3.1 fails. If `a₁ ≠ 0`, the Routh step acts on the parts
exactly as the reductions of 3.1: for even `n` the even part of `q = routhReduce p` is
`h - (a₀/a₁) X g` and its odd part is `g`; for odd `n` the even part is `h` and the odd part is
`g - (a₀/a₁) h`. By 1.2, `p` is stable exactly when `a₀ a₁ > 0` and `q` is stable; by 3.1, `(h, g)`
is a positive pair exactly when `a₀ / a₁ > 0` and the parts of `q` form one.

**Checks.**

- A nonzero constant is stable, but its parts `(a₀, 0)` are not a positive pair: hence `n ≥ 1`.
- `-p` is stable exactly when `p` is, and `(-h, -g)` is a positive pair exactly when `(h, g)` is:
  no sign condition on `a₀` is needed.

*Needs:* 1.1, 1.2, 3.1; Mathlib `Polynomial.contract`, `Polynomial.divX`.

### Examples

- `X³ + 2X² + 3X + 1` is stable and its parts `2X + 1` and `X + 3` have roots `-1/2` and `-3`.
- `X³ + X² + X + 1` has parts `X + 1` and `X + 1`, with a common root: not a positive pair.

### Dependencies

3.1 is self-contained. 3.2 uses 1.1, 1.2 and 3.1.

## Layer 4: the unit disc

### 4.1 Schur stability and the Möbius transfer

Define `IsSchurStablePoly p` for `p : ℂ[X]`: every root has modulus less than one. Define, for real
`p = ∑ c_k X^k` of degree `n` (here `c_k = p.coeff k`, indexed from the bottom),
`mobiusTransform p = ∑ c_k (X + 1)^k (X - 1)^(n - k)`, which is `(X - 1)ⁿ p((X + 1)/(X - 1))`.

Prove that a real polynomial has all its roots in the open unit disc exactly when `p(1) ≠ 0` and
its Möbius transform is Hurwitz stable: `isSchurStablePoly_map_iff_mobiusTransform`. (Proved
here.)

Route. If `p(1) = 0`, `p` is not Schur stable. If `p(1) ≠ 0`, write `p = a ∏ (X - zᵢ)` over `ℂ`,
with every `zᵢ ≠ 1`. Then the transform is `a ∏ ((1 - zᵢ) X + (1 + zᵢ))`, of degree `n` with
leading coefficient `p(1)`, and its roots are `wᵢ = (zᵢ + 1)/(zᵢ - 1)`. Finally
`Re((z + 1)/(z - 1)) = (|z|² - 1)/|z - 1|²`, so `|zᵢ| < 1` exactly when `Re wᵢ < 0`.

**Checks.**

- `X - 1/2` has transform `(1/2) X + 3/2`, root `-3`; `X + 2` has transform `3X - 1`, root `1/3`.
- `p = X - 1` has transform `2`, a stable constant, while `p` is not Schur stable: the condition
  `p(1) ≠ 0` is needed.
- The zero polynomial: `p(1) = 0` and `p` is not Schur stable. A nonzero constant: both sides hold.

*Needs:* 1.1 (definitions); Mathlib `IsAlgClosed.card_roots_eq_natDegree`,
`Polynomial.C_leadingCoeff_mul_prod_multiset_X_sub_C`.

### 4.2 The Schur–Cohn reduction

For `p : ℂ[X]` of degree `n` with leading coefficient `a₀`, define the conjugate reciprocal
`conjReciprocal p`, whose coefficients are those of `p` conjugated and in reverse order (so that
`p*(z) = zⁿ conj(p(1/conj z))` for `z ≠ 0`), and the Schur–Cohn transform
`schurCohnReduce p = (conj(a₀) p - p(0) p*) / X`; the numerator has zero constant term.

Prove that if `n ≥ 1`, then `p` has all its roots in the open unit disc exactly when
`|p(0)| < |a₀|` and `schurCohnReduce p` has all its roots there:
`isSchurStablePoly_iff_schurCohnReduce`. (Proved here; the Rouché step is that of Ameur, Helmer
and Tellander, Lemma 3.2, applied in the form of all roots inside.)

Route. On the unit circle `|p*(z)| = |p(z)|`. Write `G = conj(a₀) p - p(0) p*`, which is
`X · schurCohnReduce p`.
If `p` is stable, then `|p(0)| = |a₀| ∏ |zᵢ| < |a₀|`, `p` has no root on the circle, and
`|p(0) p*(z)| < |a₀| |p(z)|` there; Rouché's theorem gives `G` as many roots in the disc as `p`,
namely `n`, and `G` has degree at most `n`, so all roots of `G`, and of `G / X`, are inside.
Conversely, `G` has degree `n` with leading coefficient `|a₀|² - |p(0)|² > 0`, and all its roots
are inside by hypothesis. A root `z` of `p` on the circle would give `p*(z) = 0` and `G(z) = 0`;
so `p` has none, the same inequality holds on the circle, and Rouché gives `p` all `n` roots
inside. Root counts of Rouché's theorem are orders of vanishing, which for a polynomial are root
multiplicities.

**Checks.**

- `X - 1/2`: `p* = 1 - X/2`, `G = (3/4) X`, transform `3/4`: stable. `X - 2`: `|-2| < 1` fails.
- `X² + i/2`, roots of modulus `1/√2`: `p* = 1 - (i/2) X²`, `G = (3/4) X²`, transform `(3/4) X`.
- Degree zero is excluded: a nonzero constant is stable but `|p(0)| < |a₀|` fails.

*Needs:* 4.1 (definition); Tau Ceti `TauCeti.rouche_add`, `Polynomial.analyticOrderAt_eval`;
Mathlib `Polynomial.reverse`, `Polynomial.coeff_reverse`, `Polynomial.divX_mul_X_add`.

### Examples

- Iterating 4.2 gives the Schur–Cohn test: `p` of degree `n ≥ 1` is Schur stable exactly when the
  successive transforms `p = p₀, p₁, …, pₙ₋₁` all satisfy `|pₖ(0)| < |lc pₖ|`.
- For a real quadratic `X² + b X + c` the transform is
  `(1 + b + c) X² + 2(1 - c) X + (1 - b + c)`, and 4.1 with 2.4 (applied to the transform or its
  negative) gives stability in the disc exactly when `|c| < 1` and `|b| < 1 + c`.

### Dependencies

4.1 uses the definition of 1.1. 4.2 uses Tau Ceti's Rouché theorem.

## Layer 5: matrices

### 5.1 Matrix Routh–Hurwitz

`IsHurwitz` and `IsSchurStable` for real square matrices are LinearSystemsAndControl's (its 5.1):
every complex eigenvalue has negative real part, respectively modulus less than one. Their
definitions are copied verbatim into `Suggested.lean`; the docstrings add where they come from.

Prove that a real square matrix `A` indexed by a finite type of size `d` is Hurwitz exactly when
`Δ₁, …, Δ_d` of its characteristic polynomial are all positive:
`isHurwitz_iff_hurwitzDeterminant_charpoly_pos`; and that every coefficient of the characteristic
polynomial of a Hurwitz matrix is positive: `charpoly_coeff_pos_of_isHurwitz`. (Gantmacher XV §1
and §6.)

Route. The complex eigenvalues of `A` are the roots of `charpoly (A.map (algebraMap ℝ ℂ))`, which
is the image of `charpoly A` in `ℂ[X]`; so `A` is Hurwitz exactly when `charpoly A` is Hurwitz
stable. The characteristic polynomial is monic of degree `d`; apply 2.1 and 1.1.

**Checks.**

- The empty matrix has characteristic polynomial `1`, no eigenvalues, and no condition: Hurwitz.
- A `1 × 1` matrix `(a)` has characteristic polynomial `X - a`, `Δ₁ = -a`: Hurwitz exactly when
  `a < 0`.
- The `2 × 2` rotation generator with rows `(0, -1)`, `(1, 0)` has characteristic polynomial
  `X² + 1`, `Δ₁ = 0`: not Hurwitz.

*Needs:* 1.1, 2.1; Mathlib `Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_map`,
`Matrix.charpoly_monic`, `Matrix.charpoly_natDegree_eq_dim`.

### 5.2 The Cayley transform

Prove that a real square matrix `A` is Schur stable exactly when `A - 1` is invertible and
`(A - 1)⁻¹ (A + 1)` is Hurwitz: `isSchurStable_iff_isHurwitz_cayley`. (Proved here.)

Route. If `A` is Schur stable, `1` is not an eigenvalue, so `det (A - 1) ≠ 0`. When `A - 1` is
invertible, put `B = (A - 1)⁻¹ (A + 1)` and work over `ℂ`: the image of `B` there is
`(A' - 1)⁻¹ (A' + 1)` for the image `A'` of `A`, since the inverse is `(det)⁻¹` times the
adjugate and both commute with ring maps. Eigenvalues have eigenvectors, as `det (λ - A') = 0`
gives a nonzero kernel vector. An eigenvector `v` of `A` for `λ` is
one of `B` for `(λ + 1)/(λ - 1)`. Conversely `B v = μ v` gives `(1 - μ) A v = -(1 + μ) v`, so
`μ ≠ 1` and `v` is an eigenvector of `A` for `(μ + 1)/(μ - 1)`. The map `z ↦ (z + 1)/(z - 1)` is
an involution of `ℂ` minus `1`, and it sends `|z| < 1` to `Re < 0` and back, as in 4.1.

**Checks.**

- `1 × 1`: `A = (1/2)` gives `B = (-3)`, Hurwitz; `A = (2)` gives `B = (3)`; `A = (1)` has
  `A - 1` singular and is not Schur stable.
- The empty matrix: `det` of the empty matrix is `1`, and both sides hold.

*Needs:* LinearSystemsAndControl 5.1 (definitions); the scalar identity of the route of 4.1;
Mathlib `Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_map`, `Matrix.inv_def`,
`RingHom.map_adjugate`, `RingHom.map_det`, `Matrix.exists_mulVec_eq_zero_iff`.

### Examples

- With 5.1 and 5.2, a real matrix `A` is Schur stable exactly when `det (A - 1) ≠ 0` and the
  Hurwitz determinants of the characteristic polynomial of `(A - 1)⁻¹ (A + 1)` are positive.

### Dependencies

5.1 uses 1.1 and 2.1. 5.2 uses the definitions of LinearSystemsAndControl 5.1 and the scalar
computation in the route of 4.1.

## Scope and ownership

Owned here: Hurwitz and Schur stability of polynomials, Stodola's condition, the Routh step with
its count of roots, Hurwitz determinants, the Routh–Hurwitz criterion and Routh's count in the
regular case, Orlando's formula, the criteria of degrees two to four, positive pairs and the
Hermite–Biehler theorem, the Möbius transfer and the Schur–Cohn reduction, and the matrix
Routh–Hurwitz and Cayley statements of Layer 5.

LinearSystemsAndControl owns `IsHurwitz` and `IsSchurStable` for matrices and their Lyapunov
and Stein characterisations (its 5.2 and 5.4); LinearQuadraticControl copies `IsSchurStable`.
LyapunovStabilityOfODEs owns linearisation and the indirect method. LinearMultistepMethods
leaves the Schur and Routh–Hurwitz criteria as general theorems out of its scope; they are
stated here. Rouché's theorem, root multiplicities as orders of vanishing and the continuity of
roots are in Tau Ceti, and so are Sturm sequences, Cauchy indices and their computation from
subresultants (`TauCeti/Algebra/Polynomial/Sturm/`,
`Polynomial.cauchyIndex_univ_eq_permanencesMinusVariations_signedPsc`), which this roadmap does
not use.

Not treated: the Liénard–Chipart criterion in general degree, whose proof goes through Cauchy
indices and Hankel forms (Gantmacher XV §§10–13); singular cases of the Routh array, where some
`Δ_k` vanish; Routh's index formula through the Cauchy index; Kharitonov's theorem on interval
polynomials; the Schur–Cohn Hermitian-form criterion and the Jury table; total nonnegativity of
the Hurwitz matrix of a stable polynomial (Holtz, Theorem 4). Tau Ceti's current main branch,
past the pin, has common interlacing of real-rooted families (`TauCeti.CommonlyInterlaced`) and
Hermite–Biehler entire functions in de Branges' sense (`TauCeti.IsHermiteBiehler`,
`|H(z̄)| < |H(z)|` on the upper half-plane); the positive pairs of Layer 3 use neither.

Prior formalization. This roadmap restates for Tau Ceti results that the google-deepmind repository
`formal-papers` already has in Lean, in its library PaperLib (commit `91adefe`, Apache-2.0). In
`PaperLib/Analysis/Polynomial/PolyaFrequency/Basic.lean` it defines Hurwitz stability
(`PaperLib.Polynomial.IsHurwitzStable`), and in
`PaperLib/Analysis/Polynomial/PolyaFrequency/HurwitzCriterion.lean` it proves Stodola's condition
(`coeff_pos` in the namespace `PaperLib.Polynomial.IsHurwitzStable`), the Routh step for stability
(`PaperLib.Polynomial.routhStep`, `PaperLib.Polynomial.isHurwitzStable_iff_routhStep`), the Hurwitz
minors under that step (`PaperLib.Polynomial.hurwitzMinor_succ_eq_mul_routhStep`, our 1.3 for degree
at least two), the Hermite–Biehler theorem in the form of real-rootedness and interlacing
(`PaperLib.Polynomial.IsHurwitzStable.hermiteBiehler`,
`PaperLib.Polynomial.isHurwitzStable_of_hermiteBiehler`), the criterion by Hurwitz minors
(`PaperLib.Polynomial.isHurwitzStable_iff_forall_hurwitzMinor_pos`), its matrix form
(`PaperLib.Matrix.isHurwitzStable_iff_forall_hurwitzMinor_pos`) and a criterion by the Cauchy index
(`PaperLib.Polynomial.isHurwitzStable_iff_cauchyIndex_eq_natDegree`). In
`PaperLib/Analysis/Complex/FrankRouthHurwitz/` it proves the criterion by Hurwitz determinants
(`Polynomial.isHurwitzStable_iff_forall_hurwitzDet_pos` and its matrix form
`Matrix.isHurwitzStable_iff_forall_hurwitzDet_pos`, `HurwitzDeterminant.lean`), the low-degree
criteria for monic polynomials (`Polynomial.isHurwitzStable_quadratic_iff`,
`Polynomial.isHurwitzStable_cubic_iff`, `Polynomial.isHurwitzStable_quartic_iff`, `LowDegree.lean`),
and the Hermite–Biehler theorem for complex polynomials
(`Polynomial.isComplexHurwitzStable_iff_hermiteBiehler`, `HermiteBiehler.lean`).
`PaperLib/Analysis/ODE/RouthArray.lean` proves the criterion through the Routh array
(`PaperLib.Polynomial.forall_re_neg_of_monicRealPoly_iff_isRouthStable`),
`PaperLib/Analysis/Complex/RouthHurwitzCriterion.lean` through a Rouché homotopy
(`Polynomial.isHurwitzStable_iff_forall_routhHurwitzMinor_pos`), and
`PaperLib/Analysis/ODE/StodolaCriterion.lean` the matrix Stodola condition
(`charpoly_coeff_pos_of_le` in the namespace `Matrix.IsHurwitzStable`). For the disc,
`PaperLib/Analysis/Complex/UnitDiskStability.lean` has the Cayley map on scalars
(`Polynomial.norm_cayley_lt_one_iff`, `Polynomial.re_cayley_neg_iff`) and Jury's conditions in
degrees two and three, and `PaperLib/Analysis/Polynomial/SchurCohn.lean` counts roots in the disc
through its Schur–Cohn transform (`Polynomial.card_roots_lt_one_eq_schurCohnTransform`,
`Polynomial.card_roots_lt_one_eq_sub_schurCohnTransform_conjReverse`). PaperLib has neither Routh's
count of right half-plane roots, nor Orlando's formula. Its matrix Cayley transform
`Matrix.bilinearTransform` (`PaperLib/LinearAlgebra/Matrix/DiagonalStability/Cayley.lean`, where
`A - 1` is also shown invertible for Schur stable `A`) serves diagonal stability
(`Matrix.isDiscreteDiagStable_iff_isContinuousDiagStable_bilinearTransform`), and
`PaperLib/Analysis/Complex/QuarticJury.lean` has a Cayley criterion for `4 × 4` matrices through the
characteristic polynomial (`PaperLib.Matrix.isSchurStable_fin_four_iff_cayley_of_charpoly`); neither
is the spectral statement of 5.2. PerAlexandersson's `RealRooted` (commit `06b251a`, Apache-2.0)
proves the criterion by leading principal minors of the Hurwitz matrix
(`Matrix.strictlyHurwitzStable_iff_hurwitzLeadingPrincipal_det_pos`,
`RealRooted/ClassicalHurwitzMatrix/Stability/Converse.lean`), the determinant identity of a Routh
step in its own convention (`Matrix.hurwitzLeadingPrincipal_oddEvenPolynomial_det_succ`,
`ClassicalHurwitzMatrix/Routh/Determinant.lean`), total nonnegativity of that matrix
(`RealRooted.isHurwitzStable_iff_hurwitz_isTotallyNonneg`, `Stability/WeakConverse.lean`), an
interlacing characterisation for its weak stability (no root in the open right half-plane)
(`RealRooted.isHurwitzStable_oddEvenPolynomial_iff`, `Stability/OddEvenConverse.lean`) and a
Hermite–Biehler direction (`RealRooted.hermiteBiehlerStableToHurwitzOddEven`,
`RealRooted/HermiteBiehler/Hurwitz.lean`). The repository `lonaparte/powerlib-personal` (commit
`6d95383`) proves a matrix form through the Routh column
(`powerlib.Criteria.isHurwitz_iff_routhColumn`, `theorem/Criteria/RouthTable.lean`) and Orlando's
formula in degree five in factored form (`powerlib.Criteria.quinticHurwitzDet4_eq_factors`,
`theorem/Criteria/Routh5.lean`); `facebookresearch/atlas-lean` has the cubic case
(`MetaMathlibExt.routhHurwitzCubic_iff`, `MathlibExt/Algebra/Polynomial/RouthHurwitzCubic.lean`);
`LeanEconomics/MonetaryEconomics` (commit `5367db1`) treats real quadratics on the disc
(`bothOutside_iff_abs`, in
`Cochrane/KeynesianStickyPrices/KeynesianStickyPrices/TidyR5SchurCohn.lean`). None of these is a
dependency of Tau Ceti, so every statement the routes need is stated here.

Relation to PaperLib. Our `IsHurwitzStable` has no conjunct `p ≠ 0`, since the zero polynomial
already fails the condition on roots, and it uses `IsRoot` of the complexified polynomial where
PaperLib uses `aeval`. Our Hurwitz determinants use the degree of `p` itself, as PaperLib's
`hurwitzMinor` does, where its `hurwitzDet` takes the degree as a separate argument. Our Routh step
is the same polynomial as PaperLib's `routhStep`, written through its odd-parity monomials, and our
statement of it counts roots on each side rather than asserting only the equivalence of stability,
which is what Routh's count needs. Our positive pair lists the interlaced roots explicitly, as
Gantmacher does, where PaperLib phrases Hermite–Biehler through real-rootedness, coprimality and an
interlacing predicate. The low-degree criteria are stated for any `a₀ > 0` and in the reduced
Liénard–Chipart form. The disc side is over `ℂ` with conjugations in the transform, and its
stability predicate is on roots rather than PaperLib's `Polynomial.HasRootsInUnitDisk`. The matrix
predicates are LinearSystemsAndControl's, on the complex spectrum, where PaperLib's
`Matrix.IsHurwitzStable` is phrased through the characteristic polynomial.

## Exact supplier contracts

Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`.

### From Mathlib

- `Polynomial.contract`, `Polynomial.divX`, `Polynomial.divX_mul_X_add`, `Polynomial.reverse`,
  `Polynomial.coeff_reverse` (Layers 3 and 4).
- `Polynomial.mul_divByMonic_eq_iff_isRoot`, `Complex.isAlgClosed`,
  `IsAlgClosed.card_roots_eq_natDegree`, `Polynomial.C_leadingCoeff_mul_prod_multiset_X_sub_C`:
  factorisation over `ℂ` (1.1, 4.1).
- `Matrix.det_succ_column_zero`, `Matrix.det_updateRow_add_smul_self` (1.3, 2.3).
- `List.signVariations` (2.2).
- `Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_map`, `Matrix.charpoly_monic`,
  `Matrix.charpoly_natDegree_eq_dim` (Layer 5).

### From Tau Ceti

- `Polynomial.Monic.exists_rel_roots_norm_sub_lt`
  (`TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.lean`): roots of monic polynomials of
  fixed degree depend continuously on the coefficients, with multiplicity (1.2).
- `Polynomial.eventually_exists_C_mul_prod_X_sub_C_norm_sub_lt` (same file): matched
  factorisations of a continuous family of fixed degree (1.2, near `t = 1`).
- `TauCeti.rouche_add` (`TauCeti/Analysis/Complex/Conformal/Rouche.lean`): a perturbation
  dominated on a circle does not change the number of zeros, counted by orders of vanishing (4.2).
- `Polynomial.analyticOrderAt_eval` (`TauCeti/Analysis/Polynomial/Order.lean`): the order of
  vanishing of a nonzero polynomial at a point is its root multiplicity (4.2).

### From TauCetiRoadmap.LinearSystemsAndControl

- 5.1 `IsHurwitz` and `IsSchurStable` for `Matrix n n ℝ`, definitions copied byte for byte:
  every complex eigenvalue of `A.map (algebraMap ℝ ℂ)` has negative real part, respectively norm
  less than one (Layer 5).

## References

- [G] F. R. Gantmacher, *The Theory of Matrices*, vol. II, Chelsea, New York, 1959, chapter XV;
  scan at https://archive.org/details/gantmacher-the-theory-of-matrices-vol-2-1959 (pages of the
  book).
- [M] G. Meinsma, Elementary proof of the Routh–Hurwitz test, *Systems & Control Letters* 25
  (1995) 237–242; copy at https://courses.washington.edu/mengr471/resources/Routh_Hurwitz_Proof.pdf.
- [H] O. Holtz, Hermite–Biehler, Routh–Hurwitz, and total positivity, *Linear Algebra Appl.* 372
  (2003) 105–110; arXiv:math/0512591v1, https://arxiv.org/abs/math/0512591v1.
- [AHT] Y. Ameur, M. Helmer, F. Tellander, On the uniqueness problem for quadrature domains,
  arXiv:2001.09431v3, §3, https://arxiv.org/abs/2001.09431.
