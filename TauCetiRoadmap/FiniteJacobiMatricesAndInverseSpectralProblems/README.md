# Roadmap: finite Jacobi matrices and inverse spectral problems

**Summary.** A Jacobi matrix of size `n + 1` is a real symmetric tridiagonal matrix whose entries
next to the diagonal are positive. Its spectral measure is the measure that puts at each eigenvalue
the squared first coordinate of the normalized eigenvector. This roadmap proves that a Jacobi matrix
and its spectral data determine each other, in the forms that go back to Stieltjes, Hochstadt and
Hald, and reads the Toda flow through these data.

The first theorem gives the weights. If `χ` is the characteristic polynomial of `J` and `χ₁` that
of `J` with its first row and column deleted, the mass at each eigenvalue `λ` is `χ₁(λ)/χ′(λ)`.
Conversely, every probability measure with `n + 1` atoms is the spectral measure of exactly one
Jacobi matrix of size `n + 1`.

The second is the two-spectra theorem: for strictly interlacing reals
`λ₀ < μ₀ < λ₁ < ⋯ < μ_(n−1) < λ_n` there is exactly one Jacobi matrix with eigenvalues `λ` whose
first-deleted submatrix has eigenvalues `μ`. A sharper uniqueness theorem needs only part of the
data: list the entries as `b₀, a₁, b₁, a₂, …` (diagonal and next-to-diagonal entries alternating
from the top). Two Jacobi matrices that agree from entry number `j + 1` on and share `j` distinct
eigenvalues are equal.

The third is about persymmetric matrices, those symmetric about the second diagonal. A Jacobi
matrix is persymmetric exactly when its spectral weights are proportional to `1/|χ′(λ)|`, and for
any `n + 1` distinct reals there is exactly one persymmetric Jacobi matrix with these eigenvalues.

The fourth is about the Toda flow `J′ = BJ − JB`, where `B` is the part of `J` above the diagonal
minus the part below it. Along any solution of this equation for square matrices, the
characteristic polynomial is constant. From a Jacobi matrix the solution exists for all times,
stays a Jacobi matrix, and its spectral measure at time `t` is the initial one tilted by `e^(2tx)`.
As `t → ∞` it converges to the diagonal matrix of the eigenvalues in decreasing order, and as
`t → −∞` in increasing order (Moser).

The roadmap builds on SpecialFunctionsOrthogonalPolynomialsGeneral (the tridiagonal matrix of a
recurrence and its characteristic polynomial) and on KrylovMethodsAndOrthogonalPolynomials (the
spectral measure of a Hermitian matrix and a vector, and Lanczos as the Stieltjes procedure of that
measure). Layer 1 is the bijection between Jacobi matrices and spectral measures; Layer 2 the
two-spectra and mixed-data problems; Layer 3 the persymmetric case; Layer 4 the Toda flow.

## Conventions

- **Jacobi matrices.** Matrices have size `n + 1`, indices `0, …, n`. `jac b a (n + 1)` is the
  symmetric tridiagonal matrix with diagonal `b 0, …, b n` and the entry `a k` at `(k − 1, k)` and
  `(k, k − 1)` for `1 ≤ k ≤ n`; it is SpecialFunctionsOrthogonalPolynomialsGeneral's
  `jacobiMatrix (fun i ↦ a (i + 1)) b a (n + 1)`. `IsJacobi J` says that `J = jac b a (n + 1)` for
  some `b`, `a` with `a k > 0` for `1 ≤ k ≤ n`; the values of `b`, `a` outside these ranges do not
  enter.
- **Submatrices.** `J₁ = J.submatrix Fin.succ Fin.succ` deletes the first row and column. The
  characteristic polynomial is Mathlib's `χ_J = J.charpoly = det(X − J)`, monic; for a matrix of
  size `0` it is `1`. `χ′` is its derivative.
- **The spectral measure** of `J` is `spectralMeasure hH e₀` for `hH : J.IsHermitian` and
  `e₀ = Pi.single 0 1`, KrylovMethodsAndOrthogonalPolynomials 1.1's definition, copied verbatim: the
  measure `Σ_i u_i(0)² δ_(λ_i)` over an orthonormal eigenbasis. A Jacobi matrix is symmetric, so
  `hH` always exists; the statements take it as a hypothesis.
- **Persymmetry.** `IsPersymmetric J` is `Jᵀ.submatrix Fin.rev Fin.rev = J`, that is
  `J i j = J (n − j) (n − i)`. For a Jacobi matrix it says `b k = b (n − k)` and
  `a k = a (n + 1 − k)`.
  The reversal `R J R` (`J.submatrix Fin.rev Fin.rev`) of a Jacobi matrix is a Jacobi matrix, and
  its first-deleted submatrix is the reversal of `J` with its last row and column deleted.
- **The Toda flow.** `todaB J` has the entries of `J` above the diagonal, their negatives below it
  and `0` on it. A solution is a curve `J : ℝ → Matrix` with
  `HasDerivAt (fun s ↦ J s i j) ((B J − J B) i j) t` for every `t`, `i`, `j`, `B = todaB (J t)`.
  For `J = jac b a (n + 1)` the equation reads `b_k′ = 2(a_(k+1)² − a_k²)` and
  `a_k′ = a_k (b_k − b_(k−1))`, with `a_0 = a_(n+1) = 0` in the first formula. The tilted measure
  is Mathlib's `μ.tilted (fun x ↦ 2 * t * x)`, the measure with density proportional to `e^(2tx)`.
- **Sorted eigenvalues.** `(χ.roots.sort (· ≤ ·)).getD k 0` is the `k`-th smallest root,
  counted from `0`.
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 1: the spectral measure of a Jacobi matrix

### 1.1 The weights

For a Jacobi matrix `J` of size `n + 1`, prove `spectralMeasure_eq_sum_roots`:
`μ_J = Σ_(λ root of χ_J) (χ_(J₁)(λ)/χ_J′(λ)) δ_λ`, the sum running over the distinct roots.

Route. *Simple eigenvalues.* If `J v = λ v` and `v₀ = 0`, the rows `0, 1, …, n − 1` of the
equation give `a_1 v_1 = 0`, then `a_2 v_2 = 0`, …, so `v = 0` because every `a_k > 0`. Hence each
eigenspace has dimension `1` (two independent eigenvectors would combine into one with `v₀ = 0`),
the `n + 1` eigenvalues are distinct, `χ_J = ∏(X − λ_i)` has simple roots (Mathlib
`Matrix.IsHermitian.charpoly_eq`), `χ_J′(λ_i) ≠ 0`, and every normalized eigenvector has
`u_i(0) ≠ 0`. *Two expressions for the resolvent.* For real `z` not an eigenvalue, the cofactor
formula (Mathlib `Matrix.adjugate_fin_succ_eq_det_submatrix` for `z − J` at `(0, 0)`) gives
`((z − J)⁻¹)₀₀ = χ_(J₁)(z)/χ_J(z)`. The spectral theorem (Mathlib
`Matrix.IsHermitian.spectral_theorem`) gives `((z − J)⁻¹)₀₀ = Σ_i u_i(0)²/(z − λ_i)`.
*Partial fractions.* Since `deg χ_(J₁) = n < n + 1` and the roots are simple, Lagrange
interpolation of `χ_(J₁)` at the `λ_i` (Mathlib `Lagrange.basis`) gives
`χ_(J₁)(z)/χ_J(z) = Σ_i (χ_(J₁)(λ_i)/χ_J′(λ_i))/(z − λ_i)`. Multiplying both expressions by
`χ_J(z)` gives two polynomials of degree at most `n` equal off the `n + 1` eigenvalues, hence
equal; evaluating at `λ_i` gives `u_i(0)² = χ_(J₁)(λ_i)/χ_J′(λ_i)`. The spectral measure of the
copied definition is `Σ_i |⟨u_i, e₀⟩|² δ_(λ_i)` with `⟨u_i, e₀⟩ = u_i(0)`, and the `λ_i` are the
distinct roots, which is the claim. For `n = 0`, `J = (b_0)`, `J₁` is empty, `χ_(J₁) = 1`,
`χ_J′ = 1` and `μ_J = δ_(b_0)`. (de Boor–Golub, Lemma 1 and (11), for the left principal
submatrix, which is the reversed form; Gesztesy–Simon, Theorem 2.4.)

*Needs:* KrylovMethodsAndOrthogonalPolynomials 1.1 (`spectralMeasure`); Mathlib
`Matrix.IsHermitian.charpoly_eq`, `Matrix.IsHermitian.spectral_theorem`,
`Matrix.adjugate_fin_succ_eq_det_submatrix`, `Lagrange.basis`.

**Checks.**
- `J = jac (0, 0, 0) (1, 1)`: `χ = X³ − 2X`, `χ′ = 3X² − 2`, `χ₁ = X² − 1`. The eigenvectors
  `(1, ±√2, 1)/2` and `(1, 0, −1)/√2` give the masses `1/4, 1/2, 1/4` at `√2, 0, −√2`, and
  `χ₁(λ)/χ′(λ)` is `1/4` at `±√2` and `(−1)/(−2) = 1/2` at `0`.
- `J = jac (0, 0) (1)`: masses `1/2` at `±1`, and `χ₁ = X` gives `1/2` and `(−1)/(−2) = 1/2`. The
  ratio with the last-deleted submatrix in place of `J₁` is the same here; the two differ for the
  matrix of the Example of Layer 2, whose `J₁` and last-deleted submatrix have eigenvalues `1, 3`
  and `2 ± √3`.

### 1.2 Uniqueness

For Jacobi matrices `J`, `J'` of size `n + 1`, prove `eq_of_spectralMeasure_eq`: equal spectral
measures at `e₀` give `J = J'`.

Route. Let `μ = μ_J`. By 1.1 its support is the `n + 1` eigenvalues (every mass is positive, being
`u_i(0)² ≠ 0`), so the grade of `e₀` in KrylovMethodsAndOrthogonalPolynomials 1.1
(`TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec`) is `n + 1`.
The vector `J^j e₀` vanishes beyond index `j` and has entry `a_1 ⋯ a_j > 0` at `j`,
by induction on `j` from the tridiagonal shape. Gram–Schmidt of such a
family (Mathlib `InnerProductSpace.gramSchmidtNormed`) is the standard basis: the span of the first
`j + 1` vectors is that of `e_0, …, e_j`, and the component of `J^j e₀` orthogonal to
`e_0, …, e_(j−1)` is `a_1 ⋯ a_j e_j`. So the Lanczos vectors of `(J, e₀)` are `e_0, …, e_n` and
the Lanczos matrix of size `n + 1` is `(e_i* J e_j) = J`. By KrylovMethodsAndOrthogonalPolynomials
2.1 (`lanczos_spec`, part (d), with `k = n + 1 ≤ g`) this matrix is the Jacobi matrix of `μ` of size
`n + 1`, which depends only on `μ`. The same holds for `J'`, so `J = J'`. (Gesztesy–Simon,
Corollary 2.5 and §2; Tomei, Theorem 2.2.) Prior work: PaperLib and PolynomialRealizationsProgram
prove this uniqueness with the measure given by its atoms and masses (Prior formalization).

*Needs:* 1.1; KrylovMethodsAndOrthogonalPolynomials 1.1
(`TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec`), 2.1
(`lanczosVec`, `lanczosMatrix`, `lanczos_spec`); Mathlib `InnerProductSpace.gramSchmidtNormed`.

**Checks.**
- `jac (0, 0) (1)` and `jac (0, 0) (2)` have the spectral measures `(δ₋₁ + δ₁)/2` and
  `(δ₋₂ + δ₂)/2`; `jac (1, 0) (1)` and `jac (0, 1) (1)` have the same eigenvalues
  `(1 ± √5)/2` and different spectral measures, the mass at `(1 + √5)/2` being `χ₁(λ)/χ′(λ)`
  with `χ₁ = X` for the first and `χ₁ = X − 1` for the second.
- Positivity matters: `jac (0, 0) (−1)` is not a Jacobi matrix and has the same spectral measure
  `(δ₋₁ + δ₁)/2` as `jac (0, 0) (1)`.

### 1.3 Existence

For distinct reals `t_0, …, t_n` and weights `w_i > 0` with `Σ w_i = 1`, prove
`exists_isJacobi_spectralMeasure_eq`: some Jacobi matrix of size `n + 1` has the spectral measure
`Σ_i w_i δ_(t_i)` at `e₀`.

Route. Let `A = diag(t)` and `b_i = √w_i`. The spectral measure of `(A, b)` is `Σ w_i δ_(t_i)`:
both measures are carried by the finite set `{t_i}` and integrate every polynomial `p` to
`Σ w_i p(t_i) = b* p(A) b` (KrylovMethodsAndOrthogonalPolynomials 1.1,
`TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec`, moment bullet), and
the Lagrange polynomial of each `t_i` gives its mass. Its support has `n + 1` points,
so the grade is `n + 1`, and by KrylovMethodsAndOrthogonalPolynomials 2.1 (`lanczos_spec`)
the Lanczos vectors `q_0, …, q_n` are orthonormal (`q_j = orthonormal μ j (A) b`, of norm
`1` because `h_j > 0` below the grade), the Lanczos matrix `T = Qᵀ A Q` of size `n + 1` is the
Jacobi matrix of `μ`, and its entries `√β_k` next to the diagonal are positive for `1 ≤ k ≤ n`
(part (c)): `T` is a Jacobi matrix. `Q` is orthogonal and `Q e₀ = q_0 = b/‖b‖ = b`, as
`‖b‖² = Σ w_i = 1`. For every polynomial `p`, `e₀* p(T) e₀ = (Q e₀)* p(A) (Q e₀) = b* p(A) b`, so
the spectral measures of `(T, e₀)` and `(A, b)` have the same polynomial integrals; both are carried
by the eigenvalues `t_i`, so they are equal. (de Boor–Golub, §§2–3, the Stieltjes procedure (3)–(4)
on the inner product (5); Tomei, Theorem 2.2.) Prior work: PolynomialRealizationsProgram proves
this existence on its own carrier (Prior formalization).

*Needs:* KrylovMethodsAndOrthogonalPolynomials 1.1
(`TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec`), 2.1 (`lanczos_spec`);
Mathlib `Lagrange.basis`.

**Checks.**
- `t = (−1, 1)`, `w = (1/2, 1/2)`: `jac (0, 0) (1)`.
- `t = (0, 2, 4)`, `w = (3/8, 1/4, 3/8)`: the Stieltjes procedure gives `b = (2, 2, 2)`,
  `a_1² = 3`, `a_2² = 1`, the matrix of the Example of Layer 2.
- The weights must be positive: with `w = (1, 0)` the measure has one atom and no Jacobi matrix of
  size `2` has it, since by 1.1 its spectral measure has two atoms.

### Examples

- `n = 0`: the Jacobi matrices of size `1` are `(b_0)`, with spectral measure `δ_(b_0)`; 1.1–1.3
  say that `b_0 ↦ δ_(b_0)` is a bijection onto the Dirac masses.

### Dependencies

KrylovMethodsAndOrthogonalPolynomials 1.1 and 2.1; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3
(`jacobiMatrix`); Mathlib.

## Layer 2: two spectra and mixed data

### 2.1 The two-spectra theorem

For reals `λ_0, …, λ_n` and `μ_0, …, μ_(n−1)` with `λ_i < μ_i < λ_(i+1)`, prove
`existsUnique_isJacobi_two_spectra`: exactly one Jacobi matrix `J` of size `n + 1` has
`χ_J = ∏(X − λ_i)` and `χ_(J₁) = ∏(X − μ_i)`.

Route. Write `p = ∏(X − λ_i)` and `q = ∏(X − μ_i)`. *Uniqueness.* By 1.1 the spectral measure of
such a `J` is `Σ_i (q(λ_i)/p′(λ_i)) δ_(λ_i)`, determined by `λ` and `μ`; by 1.2 `J` is determined.
*Existence.* Put `w_i = q(λ_i)/p′(λ_i)`. Exactly `n − i` roots of `p` lie above `λ_i`, so
`p′(λ_i) = ∏_(j≠i)(λ_i − λ_j)` has the sign `(−1)^(n−i)`; exactly `n − i` of the `μ_j` lie above
`λ_i`, so `q(λ_i)` has the same sign, and `w_i > 0`. Lagrange interpolation of `q` (degree `n`) at
the `n + 1` nodes `λ_i` gives `q = Σ_i q(λ_i) ∏_(j≠i)(X − λ_j)/p′(λ_i)`; comparing the coefficients
of `X^n` gives `Σ w_i = 1`. By 1.3 some Jacobi `J` has `μ_J = Σ w_i δ_(λ_i)`. By 1.1 the support of
`μ_J` is the set of roots of `χ_J`, so the `n + 1` distinct `λ_i` are the roots of the monic
`χ_J` of degree `n + 1` and `χ_J = p`. Comparing masses, `χ_(J₁)(λ_i) = q(λ_i)` for every `i`;
`χ_(J₁) − q` has degree below `n` and `n + 1` zeros (Mathlib
`Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq`), so `χ_(J₁) = q`. For `n = 0` both statements
are about `(λ_0)`. (de Boor–Golub, §3, Problem A, for the left principal submatrix; the reversal
`R J R` of the Conventions turns one form into the other. Uniqueness is due to Hochstadt and
existence to Gray–Wilson and Hald, as recorded there; Gesztesy–Simon, Corollary 2.5.) Prior
work: formal-papers-2021 proves the uniqueness half, with the last row and column deleted and
nonzero off-diagonal entries of prescribed signs (Prior formalization).

*Needs:* 1.1, 1.2, 1.3; Mathlib `Lagrange.basis`,
`Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq`.

**Checks.**
- `λ = (0, 2, 4)`, `μ = (1, 3)`: `w = (3/8, 1/4, 3/8)` and `J = jac (2, 2, 2) (√3, 1)`;
  `J − 2` has `χ = X³ − 4X`, and `J₁ = jac (2, 2) (1)` has eigenvalues `1, 3`.
- Interlacing is needed: for `λ = (0, 2, 4)`, `μ = (3, 3.5)` the weight at `0` is
  `q(0)/p′(0) = 10.5/8 > 0`, at `2` it is `(−1)(−1.5)/(−4) < 0`, and no Jacobi matrix exists, its
  weights being positive by 1.1.

### 2.2 Mixed data

Number the entries of a Jacobi matrix as `b_0, a_1, b_1, a_2, …, b_n`, so that the entry at
`(i, k)` with `|i − k| ≤ 1` has number `i + k + 1`. For Jacobi matrices `J`, `J'` of size `n + 1`
and a finite set `S` of reals that are roots of both `χ_J` and `χ_J'`, prove
`eq_of_isRoot_of_entries_eq`: if `J` and `J'` agree in every entry with number larger than `|S|`,
then `J = J'`. For `|S| = n + 1` this is Hochstadt's theorem (the spectrum and the entries numbered
`n + 2, …, 2n + 1` determine `J`).

Route. Write `P_r` for the characteristic polynomial of the leading block on the indices
`0, …, r − 1` (`P_0 = 1`) and `Q_r` for that of the trailing block on `r, …, n` (`Q_(n+1) = 1`).
*Cut formula.* `χ_J = P_r Q_r − a_r² P_(r−1) Q_(r+1)` for `1 ≤ r ≤ n`. Let `D_r` be the right side.
The leading blocks satisfy `P_(r+1) = (X − b_r) P_r − a_r² P_(r−1)` and the trailing blocks
`Q_r = (X − b_r) Q_(r+1) − a_(r+1)² Q_(r+2)` (SpecialFunctionsOrthogonalPolynomialsGeneral 1.3
`charpoly_jacobiMatrix`, applied to the block and to its reversal). Substituting the first into
`D_(r+1)` and regrouping with the second gives `D_(r+1) = D_r`; and `D_n = P_n (X − b_n) −
a_n² P_(n−1) = P_(n+1) = χ_J`. *Coprimality.* `gcd(Q_r, Q_(r+1)) = gcd(Q_(r+1), Q_(r+2)) = ⋯ = 1`
by the recurrence, since `a_(r+1)² ≠ 0`; likewise `gcd(P_r, P_(r−1)) = 1`.
Let `j = |S|`; the case `j = 0` is the hypothesis itself, and for `n = 0` the matrix `(b_0)` has the
root `b_0` only.
*Odd `j = 2m − 1`.* The known entries are `b_k` for `k ≥ m` and `a_k` for `k ≥ m`, so `Q_m`,
`Q_(m+1)` and `a_m` are common to `J` and `J'` (primes denote `J'`), and `1 ≤ m ≤ n`. Let
`W = P_m P'_(m−1) − P'_m P_(m−1)`; the terms of degree `2m − 1` cancel, so `deg W ≤ 2m − 2`. At
`x ∈ S`, `P_m Q_m = a_m² P_(m−1) Q_(m+1)` and `P'_m Q_m = a_m² P'_(m−1) Q_(m+1)` by the cut
formula, so `W(x) Q_m(x) = 0`. If `Q_m(x) = 0` then `Q_(m+1)(x) ≠ 0`, so `P_(m−1)(x) = 0 =
P'_(m−1)(x)` and `W(x) = 0` again. `W` has `2m − 1` zeros, so `W = 0`; then `P_m` divides
`P'_m P_(m−1)`, hence `P'_m`, so `P_m = P'_m` (both monic of degree `m`) and `P_(m−1) = P'_(m−1)`.
The leading blocks of size `m` are Jacobi matrices with the same characteristic polynomial and the
same characteristic polynomial of their last-deleted submatrix; their reversals then have the same
spectral measure at `e₀` by 1.1, so the blocks are equal by 1.2 (for `m = 1`, `X − b_0 = X − b'_0`).
*Even `j = 2m`.* Then `1 ≤ m ≤ n` and `a_m` is not known. Let
`W = a_m² P_(m−1) P'_m − a'_m² P'_(m−1) P_m`, of degree at most `2m − 1` with coefficient
`a_m² − a'_m²` at `X^(2m−1)`. At `x ∈ S` the cut formula gives `W(x) Q_(m+1)(x) = 0`; if
`Q_(m+1)(x) = 0`, then `Q_m(x) ≠ 0` and `P_m(x) = 0 = P'_m(x)`, so `W(x) = 0`. `W` has `2m` zeros,
so `W = 0`, `a_m² = a'_m²`, `a_m = a'_m`, and the odd case finishes. (Gesztesy–Simon, Theorem 4.2,
with Theorem 4.1 for Hochstadt's case; the route here replaces their `m`-functions by the cut
formula.)

*Needs:* 1.1, 1.2; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 (`charpoly_jacobiMatrix`).

**Checks.**
- Size `2`, `|S| = 1`: the entries `a_1`, `b_1` and one eigenvalue `λ` give
  `b_0 = λ − a_1²/(λ − b_1)`; for `a_1 = 1`, `b_1 = 0`, `λ = 1`, `b_0 = 0`. The number of known
  entries matters: `jac (0, 0) (1)` and `jac (1/2, 0) (1/√2)` share the eigenvalue `1` and the
  entry `b_1 = 0`, and differ.
- Size `3`, `J = jac (0, 0, 0) (1, 1)`, `S = {0}`: the entries numbered `2, …, 5` are
  `a_1 = 1, b_1 = 0, a_2 = 1, b_2 = 0`, and `χ_J'(0) = 0` with
  `χ_J' = (X − b'_0)(X² − 1) − X` forces `b'_0 = 0`. With `S = {√2, −√2}` and the entries numbered
  `3, 4, 5` known, `X² − 2` divides `(X − b'_0)(X² − 1) − a'_1² X` exactly when `b'_0 = 0` and
  `a'_1² = 1`.
- For every Jacobi matrix of size `2` or `3` with `b_k ∈ {−1, 0, 1}` and `a_k² ∈ {1, 2}`, and every
  set `S` of roots of `χ_J` that is the root set of a rational factor of `χ_J`, the only Jacobi
  matrix agreeing with `J` in the entries numbered above `|S|` and having the roots `S` is `J`.

### Examples

- `J = jac (2, 2, 2) (√3, 1)` has eigenvalues `0, 2, 4`, `J₁` has `1, 3`, and the spectral weights
  are `3/8, 1/4, 3/8`.

### Dependencies

Layer 1; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3; Mathlib.

## Layer 3: persymmetric Jacobi matrices

### 3.1 The weights of a persymmetric matrix

For a Jacobi matrix `J` of size `n + 1`, prove `isPersymmetric_iff`: `J` is persymmetric if and
only if `μ_J = Σ_λ c_λ δ_λ` over the roots of `χ_J`, with
`c_λ = |χ_J′(λ)|⁻¹ / Σ_ν |χ_J′(ν)|⁻¹`.

Route. Let `Ĵ` be `J` with its last row and column deleted and `J₂` the inner block on
`1, …, n − 1` (for `n ≥ 1`). *The identity of de Boor–Golub's Lemma 2.* For `n ≥ 1`,
`χ_J χ_(J₂) − χ_(J₁) χ_Ĵ = −(a_1 ⋯ a_n)²`. Write `χ[r, s)` for the characteristic polynomial of the
block on `r, …, s − 1` and `C_N = χ[0, N) χ[1, N − 1) − χ[1, N) χ[0, N − 1)`. Expanding
`χ[0, N)` and `χ[1, N)` along their last row (SpecialFunctionsOrthogonalPolynomialsGeneral 1.3)
gives `C_N = a_(N−1)² C_(N−1)`, and `C_2 = −a_1²`; so `C_(n+1) = −(a_1 ⋯ a_n)²`. (This is the
Casoratian of SpecialFunctionsOrthogonalPolynomialsGeneral 1.2 read on submatrices.) At an
eigenvalue `λ`, `χ_(J₁)(λ) χ_Ĵ(λ) = (a_1 ⋯ a_n)²`; for `n = 0` both sides are `1`.
*Weights at the last vector.* `R J R` is a Jacobi matrix whose first-deleted submatrix is the
reversal of `Ĵ`, so by 1.1 its spectral measure at `e₀`, which is that of `J` at `e_n`, has the
masses `χ_Ĵ(λ)/χ_J′(λ) = (a_1 ⋯ a_n)² / (w_λ χ_J′(λ)²)`, where `w_λ = χ_(J₁)(λ)/χ_J′(λ) > 0` are
the masses of `μ_J`. *Only if.* If `J` is persymmetric, `R J R = J`, so the two families of masses
agree: `w_λ² χ_J′(λ)² = (a_1 ⋯ a_n)²` and `w_λ = a_1 ⋯ a_n / |χ_J′(λ)|`; the masses sum to `1`,
which fixes the constant. *If.* If `w_λ = c/|χ_J′(λ)|`, the masses at `e_n` are
`(a_1 ⋯ a_n)²/(c |χ_J′(λ)|)`, proportional to the `w_λ`; both families sum to `1`, so they are
equal,
`R J R` and `J` have the same spectral measure at `e₀`, and `R J R = J` by 1.2. For a symmetric
`J`, `R J R = J` is `IsPersymmetric J`. (de Boor–Golub, Lemma 2 and §3, Problem C, for the "only
if"; the converse is proved here.) Prior work: PolynomialRealizationsProgram proves both
directions and PaperLib the "only if" (Prior formalization).

*Needs:* 1.1, 1.2; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 (`charpoly_jacobiMatrix`).

**Checks.**
- `jac (0, 0, 0) (1, 1)` is persymmetric: `|χ′| = 4, 2, 4` at `−√2, 0, √2`, normalized
  `1/4, 1/2, 1/4`, its masses (1.1).
- `jac (2, 2, 2) (√3, 1)` is not persymmetric: its masses `3/8, 1/4, 3/8` differ from the
  normalized `1/|χ′| = 1/4, 1/2, 1/4`.
- Lemma 2 for `jac (2, 2, 2) (√3, 1)`: at `λ = 0`, `χ_(J₁)(0) = 3` and `χ_Ĵ(0) = 1`, product
  `3 = (√3 · 1)²`.

### 3.2 The persymmetric inverse problem

For `λ_0 < ⋯ < λ_n`, prove `existsUnique_isPersymmetric`: exactly one persymmetric Jacobi matrix of
size `n + 1` has `χ_J = ∏(X − λ_i)`.

Route. Let `p = ∏(X − λ_i)` and `c_i = |p′(λ_i)|⁻¹ / Σ_j |p′(λ_j)|⁻¹ > 0`. *Existence.* 1.3 gives a
Jacobi `J` with `μ_J = Σ c_i δ_(λ_i)`; as in 2.1, `χ_J = p`, and by 3.1 `J` is persymmetric.
*Uniqueness.* By 3.1 every persymmetric Jacobi `J` with `χ_J = p` has `μ_J = Σ c_i δ_(λ_i)`; 1.2
concludes. (de Boor–Golub, §3, Problem C; uniqueness is due to Hochstadt and existence to Hald, as
recorded there.) Prior work: PaperLib proves the uniqueness, and PolynomialRealizationsProgram
existence and uniqueness for eigenvalues in `(−1, 1)` (Prior formalization).

*Needs:* 1.2, 1.3, 2.1 (the identification `χ_J = p`), 3.1.

**Checks.**
- `λ = (0, 2, 4)`: `c = (1/4, 1/2, 1/4)` and `J = jac (2, 2, 2) (√2, √2)`; `J − 2` has
  `χ = X³ − 4X`.

### Examples

- Size `2`: every `jac (b_0, b_1) (a_1)` with `b_0 = b_1` is persymmetric, with masses `1/2`.

### Dependencies

Layers 1–2; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3; Mathlib.

## Layer 4: the Toda flow

### 4.1 Isospectrality

For any curve `J : ℝ → Matrix (Fin m) (Fin m) ℝ` solving `J′ = BJ − JB` entrywise with
`B = todaB J`, prove `charpoly_eq_of_toda`: `χ_(J t) = χ_(J 0)` for every `t`.

Route. The entries of `J(t)^k` are polynomials in those of `J(t)`, so `tr J(t)^k` is differentiable
with derivative `Σ_(i<k) tr(J^i J′ J^(k−1−i)) = k tr(J^(k−1) J′)` (cyclicity of the trace), and
`tr(J^(k−1)(BJ − JB)) = tr(J^(k−1) B J) − tr(J^k B) = 0`. So `tr J(t)^k` is constant for every
`k`. Over `ℂ`, `tr J^k` is the `k`-th power sum of the roots of `χ_J` with multiplicity (Mathlib
`Matrix.trace_eq_sum_roots_charpoly` applied to `J^k`, whose roots are the `k`-th powers), and
Newton's identities in characteristic `0` (Mathlib `MvPolynomial.mul_esymm_eq_sum`) express the
coefficients of `χ_J` through these power sums. So `χ_(J t)` is constant. The argument uses no
symmetry of `J`. (Tomei, §2.1, Proposition 1 and the Lax-pair computation before it, for symmetric
matrices; proved here for all square matrices.) Prior work: formal-papers-2023 proves the
statement for Lax pairs whose first matrix is Hermitian at every time, and formal-papers-2021 the
constancy of `tr J(t)^k` along the periodic Toda flow (Prior formalization).

*Needs:* Mathlib `Matrix.trace_eq_sum_roots_charpoly`, `MvPolynomial.mul_esymm_eq_sum`.

**Checks.**
- For a generic `3 × 3` matrix of indeterminates `G`, `Σ_(i<k) tr(G^i (BG − GB) G^(k−1−i)) = 0`
  identically for `k = 1, 2, 3`.

### 4.2 The spectral measure along the flow

For a solution `J` of the Toda flow with `J 0` a Jacobi matrix, prove `toda_spectralMeasure`: for
every `t`, `J t` is a Jacobi matrix and `μ_(J t) = μ_(J 0).tilted (fun x ↦ 2 t x)`.

Route. *An explicit solution.* Let `J₀ = J 0`, `X(t) = exp(t J₀)` (positive definite), and let
`Q(t)` be the orthogonal matrix of the Gram–Schmidt process applied to the columns of `X(t)`, so
`X = Q R` with `R` upper triangular with positive diagonal; `Q` and `R` are smooth in `t` (for
instance `R` is the transposed Cholesky factor of `XᵀX`). Put `K(t) = Qᵀ J₀ Q`. Differentiating
`X′ = J₀ X` gives `QᵀQ′ + R′R⁻¹ = K`; `QᵀQ′` is skew and `R′R⁻¹` upper triangular, so `QᵀQ′` is the
skew matrix with the part of `K` below the diagonal, that is `−todaB K`, and
`K′ = (QᵀQ′)ᵀ K + K QᵀQ′ = todaB K · K − K · todaB K`. Since `X` commutes with `J₀`,
`K = R X⁻¹ J₀ X R⁻¹ = R J₀ R⁻¹`, which is upper Hessenberg; being symmetric, `K` is tridiagonal,
and its entry at `(k, k − 1)` is `R_kk a_k / R_(k−1)(k−1) > 0`, so `K(t)` is a Jacobi matrix.
*Uniqueness.* View matrices as `Fin m → Fin m → ℝ` with the sup norm (Mathlib `hasDerivAt_pi` turns
the entrywise hypothesis into a derivative there). The vector field `M ↦ todaB M · M − M · todaB M`
is quadratic, hence Lipschitz on every ball; on each `[−T, T]` both `J` and `K` are continuous and
stay in some ball, so Mathlib `ODE_solution_unique_of_mem_Icc` gives `J = K`. *The measure.* For a
polynomial `p`, `e₀* p(K) e₀ = (Q e₀)* p(J₀) (Q e₀)`, and `Q e₀ = X e₀/‖X e₀‖`; with the spectral
decomposition `J₀ = Σ λ_i u_i u_iᵀ`, `X = Σ e^(tλ_i) u_i u_iᵀ` and
`(Q e₀)* p(J₀) (Q e₀) = Σ u_i(0)² e^(2tλ_i) p(λ_i) / Σ u_i(0)² e^(2tλ_i)`, the integral of `p`
against the tilted measure (Mathlib `Measure.tilted`, `e^(2tx)` being integrable for a finite
measure with finite support). Both measures are carried by the eigenvalues of `J₀`, so they are
equal. (Tomei, Proposition 1, §2.2 after Theorem 2.2 for Moser's evolution of the norming
constants, and §4.2 for the factorization.)

*Needs:* 1.1, 4.1 (the eigenvalues of `K(t)` and `J₀` agree); KrylovMethodsAndOrthogonalPolynomials
1.1 (`TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec`);
Mathlib `NormedSpace.exp`, `InnerProductSpace.gramSchmidtNormed`,
`hasDerivAt_pi`, `ODE_solution_unique_of_mem_Icc`, `Measure.tilted`.

**Checks.**
- `J 0 = jac (0, 0) (1)`: `J t = jac (tanh 2t, −tanh 2t) (sech 2t)` solves the flow
  (`(tanh 2t)′ = 2 sech² 2t` and `(sech 2t)′ = sech 2t · (−tanh 2t − tanh 2t)`), and
  `μ_(J t) = (e^(2t) δ₁ + e^(−2t) δ₋₁)/(e^(2t) + e^(−2t))`, whose mean is
  `tanh 2t = b_0(t)`. With the
  tilt `e^(tx)` the mean would be `tanh t`.
- For generic Jacobi matrices of sizes `3` and `4`, the derivative of `(J^k)₀₀` along the flow is
  `2((J^(k+1))₀₀ − (J)₀₀ (J^k)₀₀)` for `k = 1, …, 4`, the derivative of the moments of the tilted
  measure at `t = 0`, and the flow keeps every entry with `|i − j| > 1` at `0`.

### 4.3 Existence for all times

For a Jacobi matrix `J₀`, prove `exists_toda`: some solution `J` of the Toda flow is defined on all
of `ℝ` with `J 0 = J₀`.

Route. The curve `K` of 4.2 is defined for every `t` and solves the flow with `K 0 = J₀`
(`X(0) = 1`, `Q(0) = 1`). (Tomei, Proposition 1.)

*Needs:* the explicit solution in the route of 4.2.

### 4.4 Sorting

For a solution `J` of the Toda flow with `J 0` a Jacobi matrix of size `n + 1`, prove
`tendsto_toda`: as `t → ∞`, `J t` tends entrywise to the diagonal matrix with `(i, i)` entry the
`(n − i)`-th smallest root of `χ_(J 0)`, and as `t → −∞` to the one with the `i`-th smallest.

Route. By 4.2 every `J t = jac (b t) (a t) (n + 1)` is a Jacobi matrix, and by 4.1 `χ_(J t)` is
constant, so `tr J(t)² = Σ b_k² + 2 Σ a_k²` is constant and all entries are bounded. The partial
sums `s_k = b_0 + ⋯ + b_(k−1)` satisfy `s_k′ = 2 a_k² ≥ 0`, so they are monotone and bounded and
converge as `t → ±∞`, and `∫_0^∞ a_k² dt < ∞`. Since `(a_k²)′ = 2 a_k² (b_k − b_(k−1))` is bounded,
`a_k²` is uniformly continuous, and an integrable, uniformly continuous, nonnegative function tends
to `0`: `a_k(t) → 0`. Hence `b_k = s_(k+1) − s_k` converges to some `d_k`, and the characteristic
polynomial, a continuous function of the entries, gives `∏(X − d_k) = χ_(J 0)`: the `d_k` are the
eigenvalues, which are distinct by 1.1. If `d_k > d_(k−1)`, then eventually
`a_k′/a_k = b_k − b_(k−1) > (d_k − d_(k−1))/2 > 0` and `a_k` grows, against `a_k → 0`; so `d` is
decreasing, which is the claim at `+∞`. At `−∞` the same argument gives an increasing `d`. (Tomei,
Proposition 2 and its proof; Moser.)

*Needs:* 1.1, 4.1, 4.2.

**Checks.**
- `J 0 = jac (0, 0) (1)`: `J t → diag(1, −1)` as `t → ∞` and `diag(−1, 1)` as `t → −∞`.

### Examples

- `J 0 = jac (0, 0, 0) (1, 1)`: by 4.2 the weights at `√2, 0, −√2` are proportional to
  `e^(2√2 t)/4, 1/2, e^(−2√2 t)/4`, and by 4.4 `J t → diag(√2, 0, −√2)`.

### Dependencies

Layers 1 and 4.1–4.3 as stated; KrylovMethodsAndOrthogonalPolynomials 1.1; Mathlib.

## Scope and ownership

**Owned here:** the weights of a Jacobi matrix (1.1), the bijection with spectral measures
(1.2–1.3),
the two-spectra and mixed-data theorems (2.1–2.2), the persymmetric problem (3.1–3.2), and the
Toda flow: isospectrality, Moser's evolution of the spectral measure, global existence and sorting
(4.1–4.4). Outside Lean developments prove 1.2, 1.3, 3.1 and 3.2 and parts of 2.1 and 4.1 on
their own carriers (Prior formalization below); here they are stated for the spectral measure of
KrylovMethodsAndOrthogonalPolynomials, from which the other layers are built.

**Taken from other roadmaps.** SpecialFunctionsOrthogonalPolynomialsGeneral (by another
contributor) owns the tridiagonal matrix `jacobiMatrix` of a recurrence, copied verbatim, and its
characteristic polynomial (1.3), used in 2.2 and 3.1; its Casoratian (1.2) is the polynomial form of
the identity proved inline in 3.1. Its theorems on zeros, Gauss quadrature, Christoffel numbers and
Favard's theorem are about measures with infinite support; the finite inverse problem is not stated
there. KrylovMethodsAndOrthogonalPolynomials owns the spectral measure of a Hermitian matrix and a
vector (1.1, copied verbatim) and the identification of the Lanczos matrix with the Jacobi matrix of
that measure (2.1); 1.2 and 1.3 rest on them. That roadmap leaves the inverse problem from two
interlacing spectra to other work; Layer 2 is that problem.

**Boundaries.** Gantmacher–Krein oscillation theory (positivity of the spectrum of oscillatory
matrices, sign changes of eigenvectors, interlacing for oscillatory matrices) is not treated, nor
is the necessity of interlacing in 2.1; HankelFormsAndRealMomentProblems owns the truncated moment
problems. Not treated: infinite Jacobi matrices and their spectral measures, periodic Jacobi
matrices, the Kac–van Moerbeke lattice, the continuous dependence of `J` on the data, and the
scattering map of the Toda flow.

**Prior formalization.** The first three public Lean developments below prove targets of this
roadmap, without `sorry`; the others touch these objects without proving a target. Nothing is
taken from any of them, and none is a supplier.

- [formal-papers](https://github.com/google-deepmind/formal-papers) (Google DeepMind, PaperLib;
  Apache-2.0). `PaperLib/Analysis/Matrix/JacobiSpectrum.lean` defines `Matrix.IsJacobiMatrix`
  (real symmetric tridiagonal with positive superdiagonal) with its increasing eigenvalues and
  normalized eigenvectors, and proves the endpoint formula `u_k(0) u_k(n) = a_1 ⋯ a_n / χ′(λ_k)`
  (`IsJacobiMatrix.eigenvector_endpoint_prod`), an ingredient of 1.1 and 3.1. In
  `PaperLib/Analysis/Matrix/PersymmetricJacobi.lean`:
  `IsJacobiMatrix.eq_deBoorGolubMatrix_of_weights` reconstructs a Jacobi matrix from its
  eigenvalues and any positive multiple of the squared first components of its eigenvectors,
  which is 1.2 with the measure given by its atoms and masses;
  `IsPersymmetricJacobiMatrix.orderedEigenvector_sq_zero_eq_div` is the "only if" of 3.1, with
  the weight `∏_(i≠k) |λ_k − λ_i|⁻¹ = |χ′(λ_k)|⁻¹`; and `hochstadt_uniqueness_of_charpoly` is the
  uniqueness half of 3.2. The file also proves Kay's criterion for perfect state transfer
  (`IsJacobiMatrix.realizesPST_iff_isPersymmetric_and_gaps`), which this roadmap does not treat.
- [PolynomialRealizationsProgram](https://github.com/dmivilensky/PolynomialRealizationsProgram)
  (dmivilensky; no licence file or licence statement in the repository). Its Jacobi matrices are
  `JacobiData` (diagonal entries and the squares `aSq` of the off-diagonal entries), and spectral
  weights are read from a chosen orthogonal eigenbasis (`SpectralBasis`).
  `chebyshev1/Background/FiniteFavard.lean` proves 1.3 (`finite_favard_exists`, which also gives
  `χ_J = ∏(X − t_i)`) and 1.2 (`finite_favard_unique`, for a simple spectrum).
  `chebyshev1/Jacobi/SpectralWeights.lean` proves 3.1 in both directions
  (`JacobiData.persymmetric_iff_spectral_weights`, weights proportional to `1/|χ′(λ)|`), and
  `jacobi/Finite/Persymmetric.lean` proves 3.2 (`exists_unique_persymmetric`) for eigenvalues in
  the open interval `(−1, 1)`; the general case follows by an affine change of variable, which is
  not stated there. The flow of `jacobi/Finite/ResolventLax.lean` and `FlowSorting.lean` is a
  different flow from Toda's, with its own tilt and sorting.
- [formal-papers-2021](https://github.com/google-deepmind/formal-papers-2021) (Google DeepMind;
  Apache-2.0) and [formal-papers-2023](https://github.com/google-deepmind/formal-papers-2023)
  (Google DeepMind; Apache-2.0). In the 2021 repository,
  `arxiv/2106.01819/Papers/arxiv_2106_01819/TelescopicTraces.lean` proves the uniqueness half of
  2.1 (`symTridiag_eq_of_topTwo_eigenvaluesInc_eq_of_signInd_eq`): two real symmetric tridiagonal
  matrices with nonzero off-diagonal entries of the same signs, equal eigenvalues and equal
  eigenvalues of the submatrix with the last row and column deleted are equal; the reversal of
  the Conventions turns this into the first-deleted form.
  `arxiv/2112.13721/Papers/arxiv_2112_13721/TodaLattice.lean` proves that `tr L(t)^k` is
  constant along the periodic Toda flow (`hasDerivAt_toda_trace_pow_eq_zero`), the first step
  of the route of 4.1. In the 2023 repository,
  `arxiv/2307.15210/Papers/arxiv_2307_15210/HigherChargeScattering.lean` proves 4.1
  for Lax pairs `L′ = [M, L]` of complex matrices with `L(t)` Hermitian for every `t`
  (`isospectral_of_isHermitian_isLaxPair`); 4.1 here assumes no symmetry.

- [spectral-eclipse-frontier](https://github.com/0thernes/spectral-eclipse-frontier) (A. S.
  Donahue; Apache-2.0; read at commit e86de26). In `lean/SpectralEclipse/Defs.lean` it defines a
  symmetric tridiagonal `jacobiMatrix a b` on `Fin n` and the persymmetry predicate
  `IsPersymmetricJacobi`, and takes the persymmetric weights `1/|P′(λ)|` as explicit formulas
  (`hochstadtWeightOdd`, `hochstadtWeightEven`) for its study of early state exclusion in
  perfect-state-transfer spin chains; in `SpeedLimitAndDuality.lean` the mirror parity of the
  eigenvectors of a persymmetric chain is a hypothesis (`ese_ete_duality`). No theorem there
  relates a Jacobi matrix to its spectral measure, two spectra or the Toda flow.
- [lean-NASC](https://github.com/bjbraams/lean-NASC) (B. Braams; Apache-2.0; read at commit
  609a366). `NASC/Quadrature/OrthogonalPolynomials.lean` proves, for a measure with infinite
  support, that the Jacobi matrix of its recurrence has the zeros of the orthogonal polynomial as
  eigenvalues and that the squared first components of its eigenvectors, times the total mass, are
  the Gauss weights (`isGaussRule_of_jacobiDiagonalization`, Golub–Welsch); Favard's theorem is
  stated there with `sorry` (`exists_measure_monicOrthogonal_of_threeTerm`). The finite inverse
  problem is not there. Its lemmas on diagonalizing a Jacobi matrix may be reusable in 1.1.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) (B. Braams; Apache-2.0; read at commit
  a3d5c53) states Favard's theorem for a probability measure of infinite support with `sorry`
  (`CKMA.exists_favard_measure`, `CKMA/Analysis/OrthogonalPolynomial/MomentExistence.lean`).
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; read at commit
  6d86aab) proves, without `sorry`, that the Arnoldi matrix of an operator and a vector is upper
  Hessenberg and, for a symmetric operator, tridiagonal (the Lanczos case;
  `MathlibExt/Analysis/InnerProductSpace/Arnoldi.lean`), and an algebraic Favard theorem: a monic
  polynomial sequence over a field is orthogonal for some linear functional exactly when it
  satisfies a three-term recurrence with nonzero `β` (`favard_iff`,
  `MathlibExt/Algebra/Polynomial/FavardIff.lean`). Neither relates a Jacobi matrix to its
  spectral measure.

New here: the weight formula 1.1, the existence half of 2.1, the mixed data 2.2, 4.1 for all
real square matrices, and Moser's theorems 4.2–4.4 for the Toda flow; and 1.2–1.3 and 3.1–3.2
stated for the spectral measure of KrylovMethodsAndOrthogonalPolynomials, as a `Measure`.

## Exact supplier contracts

### From Mathlib

- `Matrix.IsHermitian.charpoly_eq` (`Mathlib/Analysis/Matrix/Spectrum.lean`): for Hermitian `A`,
  `A.charpoly = ∏ i, (X − C (hA.eigenvalues i))`.
- `Matrix.IsHermitian.spectral_theorem` (same file): `A` is the conjugate of the diagonal matrix of
  its eigenvalues by `hA.eigenvectorUnitary`.
- `Matrix.adjugate_fin_succ_eq_det_submatrix`
  (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`): `A.adjugate i j = (−1)^(j + i) *
  (A.submatrix j.succAbove i.succAbove).det` over a commutative ring.
- `Lagrange.basis` (`Mathlib/LinearAlgebra/Lagrange.lean`), over a field.
- `Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq` (`Mathlib/Algebra/Polynomial/Roots.lean`):
  over a domain, `(f − g).degree < s.card` and agreement on `s` give `f = g`.
- `InnerProductSpace.gramSchmidtNormed`
  (`Mathlib/Analysis/InnerProductSpace/GramSchmidtOrtho.lean`).
- `Matrix.trace_eq_sum_roots_charpoly` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`): over an
  algebraically closed field, `A.trace = A.charpoly.roots.sum`.
- `MvPolynomial.mul_esymm_eq_sum` (`Mathlib/RingTheory/MvPolynomial/NewtonIdentities.lean`):
  Newton's identities over a commutative ring.
- `hasDerivAt_pi` (`Mathlib/Analysis/Calculus/Deriv/Pi.lean`): a derivative into a finite product
  is a derivative of each coordinate.
- `ODE_solution_unique_of_mem_Icc` (`Mathlib/Analysis/ODE/ExistUnique.lean`): two solutions of an
  ODE whose field is `K`-Lipschitz on sets `s t` containing both, agreeing at an interior time of
  `[a, b]`, agree on `[a, b]`.
- `NormedSpace.exp` (`Mathlib/Analysis/Normed/Algebra/Exponential.lean`).
- `MeasureTheory.Measure.tilted` (`Mathlib/MeasureTheory/Measure/Tilted.lean`):
  `μ.withDensity (fun x ↦ ofReal (exp (f x) / ∫ exp (f x) ∂μ))`.

### From TauCetiRoadmap.SpecialFunctionsOrthogonalPolynomialsGeneral

- `jacobiMatrix a b c n` (1.3; copied verbatim): `b i` on the diagonal, `a i` at `(i, i + 1)`,
  `c i` at `(i, i − 1)`.
- `charpoly_jacobiMatrix` (1.3): over any commutative ring,
  `(jacobiMatrix a b c n).charpoly = monicThreeTerm b (fun k ↦ a (k − 1) * c k) n`, where
  `monicThreeTerm` (1.1) is the recurrence `p_(k+2) = (X − b_(k+1)) p_(k+1) − β_(k+1) p_k`.

### From TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials

- `spectralMeasure hA b` (1.1; copied verbatim), for Hermitian `A` over `ℝ` or `ℂ`.
- `TauCetiRoadmap.KrylovMethodsAndOrthogonalPolynomials.spectralMeasure_spec` (1.1): the polynomial
  moments `(p(A) b)* (q(A) b) = ∫ p q dμ`, finiteness of moments, the support (eigenvalues
  whose eigenspace is not orthogonal to `b`) and
  `dim K_k(A, b) = min(k, |supp μ|)`.
- `lanczosVec`, `lanczosMatrix` and `lanczos_spec` (2.1): the Lanczos vectors are
  `orthonormal μ j (A) b`; `β_(i+1) > 0` for `i + 1 < g` and `β_g = 0`, `g = |supp μ|`; for `k ≤ g`
  the Lanczos matrix of size `k` is `jacobiMatrix (fun i ↦ √β_(i+1)) α (fun i ↦ √β_i) k` for the
  recurrence coefficients `α`, `β` of `μ`.

## References

- C. de Boor and G. H. Golub, *The numerically stable reconstruction of a Jacobi matrix from
  spectral data*, Linear Algebra Appl. 21 (1978), 245–260,
  [author's scan](https://ftp1.cs.wisc.edu/Approx/jacobi.pdf): §1 (Problems A and C and their
  history), Lemma 1, §3, Lemma 2, (11).
- F. Gesztesy and B. Simon, *m-functions and inverse spectral analysis for finite and semi-infinite
  Jacobi matrices*, J. Anal. Math. 73 (1997), 267–297; preprint
  [mp_arc 96-395](https://web.ma.utexas.edu/mp_arc-bin/mpa?yn=96-395): Theorem 2.4, Corollary 2.5,
  Theorems 4.1 and 4.2 (numbering of the preprint).
- C. Tomei, *The Toda lattice, old and new*,
  [arXiv:1508.03229v1](https://arxiv.org/abs/1508.03229): §2.1 (Propositions 1 and 2), §2.2
  (Lemma 2.1, Theorem 2.2, Moser's norming constants), §4.2.
