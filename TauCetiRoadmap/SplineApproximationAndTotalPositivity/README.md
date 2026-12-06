# Roadmap: spline approximation and total positivity

**Summary.** This roadmap builds the approximation theory of univariate splines on arbitrary knot
sequences on top of the B-splines, Marsden's identity and the Schoenberg–Whitney theorem of the
roadmap SplinesAndMultiresolution. Its theorems are these.

- *Knot insertion* (Boehm). Inserting a knot `u ∈ [t l, t (l + 1))` writes every B-spline of
  degree `k` as `ω_j N'_j + (1 − ω_{j+1}) N'_{j+1}` in the B-splines `N'` of the refined
  sequence, with weights `ω_j ∈ [0, 1]`; the coefficients of a spline are refined by convex
  combinations of consecutive coefficients, which do not increase the number of sign changes.
- *Total positivity of collocation* (Karlin; de Boor–DeVore). For a monotone knot sequence,
  sites `τ 0 ≤ ⋯ ≤ τ (p − 1)` and B-spline indices `ν 0 < ⋯ < ν (p − 1)`, the determinant of
  `(N_{ν j}(τ r))` is nonnegative; for strictly increasing sites it is positive exactly when every
  diagonal entry `N_{ν r}(τ r)` is.
- *Variation diminution* (Schoenberg; Karlin). At increasing sites the values of
  `∑ c_i N_i` change sign no more often than the coefficients `c`; an alternation of the spline
  at `q` sites is carried by `q` increasing coefficients of the same signs whose B-splines are
  positive at those sites; nondecreasing coefficients give a nondecreasing spline on
  `[t k, t n)`.
- *Stability and quasi-interpolants* (de Boor; de Boor–Fix). The coefficient of each
  nondegenerate B-spline is bounded by `(2k + 3) 9^k h_j^{−1/p}` times the `Lᵖ` norm of the
  spline on the support of its B-spline, `h_j` the support length; for knots clamped on
  `[a, b]`, the B-spline basis is stable in every `Lᵖ[a, b]`, `1 ≤ p ≤ ∞`, with a constant
  depending only on the degree; and local linear functionals dual to the B-splines give a
  spline `Q f` whose error on each knot interval is at most a constant times the error of any
  polynomial of degree `k` on the `2k + 1` surrounding intervals.
- *Jackson estimates without a mesh ratio* (de Boor–Fix; Schumaker). For `f ∈ W^{j,p}[a, b]`,
  `1 ≤ j ≤ k + 1`, `1 ≤ p ≤ ∞`, some spline `S` of degree `k` satisfies
  `‖(f − S)^{(r)}‖_p ≤ C h^{j−r} ‖f^{(j)}‖_p` for all `r < j`, `h` the largest knot spacing in
  `[a, b]`, `C` depending only on `k` and `p`; for `f ∈ Lᵖ[a, b]`, `1 ≤ p ≤ ∞`, some spline `S`
  satisfies `‖f − S‖_p ≤ C ω_{k+1}(f, h)_p`, through the Steklov means that approximate `f` on
  subintervals by functions of `W^{r,p}` with `‖f − g‖_p + t^r ‖g^{(r)}‖_p ≤ C ω_r(f, t)_p`.
- *Natural and smoothing splines of order m* (Schoenberg, de Boor; Kimeldorf–Wahba). For
  `m ≤ n` distinct sites in `[a, b]`, the natural spline of degree `2m − 1` through given data
  uniquely minimizes `∫_a^b (g^{(m)})²` among interpolants in `W^{m,2}[a, b]`. For weights
  `w_i > 0` and `λ > 0`, the criterion `∑ w_i (y_i − g(t_i))² + λ ∫_a^b (g^{(m)})²` has a
  minimizer, every minimizer is a natural spline of degree `2m − 1` with knots at the sites, the
  minimizer is unique exactly when there are at least `m` sites, and its fitted values tend to
  the data as `λ → 0⁺` and to the weighted least-squares polynomial fit of degree below `m` as
  `λ → ∞`.

The roadmap is a synthesis of the spline monograph of Schumaker, the approximation-theory text
of DeVore and Lorentz, Wahba's monograph on spline models and Eubank's text on spline
smoothing; it follows none of them section by section. Knot insertion carries the total
positivity and the variation diminution, by the arguments of DeVore and Lorentz; the strict
positivity of minors, the strong form of variation diminution and the Jackson estimates without a
mesh ratio use Schumaker's arguments.

The nearest roadmaps are these. The roadmap SplinesAndMultiresolution owns divided differences,
the B-splines of an arbitrary monotone knot sequence with their support, positivity, derivative,
Peano kernel, partition of unity, Marsden identity and de Boor–Fix functionals, the
Curry–Schoenberg and Schoenberg–Whitney theorems and the natural, periodic and complete cubic
splines; this roadmap uses its B-spline definition verbatim and its §§1.2–1.3, 2.2–2.4 and 3.2–3.3
as proof steps. [ClassicalApproximationSpaces][cas] owns moduli of smoothness, Whitney's inequality
(CA-A08, CA-A09) and spline approximation on dyadic meshes (CA-E02–CA-E06); its modulus on an
interval enters §5.3; its dyadic `Lᵖ` stability (CA-E03) is, for `p ≥ 1`, the dyadic case of
§4.1, and its dyadic Jackson inequality (CA-E04) is, for `p ≥ 1`, the dyadic case of §5.3; neither
is restated. [MathematicalStatisticsNonparametric][msn] §5.8 owns the cubic smoothing spline with
unit weights, its matrix form and cross-validation. The theorems of Layer 6 treat every order `m`,
positive weights and sites anywhere in `[a, b]`, and so generalize that section's existence and
natural-form statements (`m = 2`, unit weights, interior sites) and the natural case of the
minimum-curvature theorem of SplinesAndMultiresolution §4.2; those are not separate targets here
(Scope). The roadmap TotalNonnegativityAndBidiagonalFactorization owns the Desnanot–Jacobi
identity (its §1.3), which the route of §2.2 uses, and the variation-diminishing property of
totally nonnegative square matrices, which is not used: total positivity and variation
diminution of B-spline expansions are proved here by knot insertion.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/Approximation/Splines/`.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result and a proof route
for a corollary or adaptation, a *Needs:* line, and Checks, which are sanity checks of the key
definitions and theorems. Layer 1 rests on SplinesAndMultiresolution §2.1 (the recurrence) and
Mathlib's `List.signVariations`. Layer 2 uses Layer 1, SplinesAndMultiresolution §§2.2, 3.3 and
TotalNonnegativityAndBidiagonalFactorization §1.3.
Layer 3 uses Layers 1–2 and SplinesAndMultiresolution §§2.2, 2.4. Layer 4 uses
SplinesAndMultiresolution §§1.1, 1.3, 2.1–2.4 and is independent of Layers 1–3. Layer 5 uses
Layer 4, SplinesAndMultiresolution §3.2, PolynomialInterpolationAndBestApproximation §4.3,
ClassicalApproximationSpaces CA-A03, CA-A08, CA-A09 and Mathlib's fundamental theorem of
calculus and Tonelli's theorem. Layer 6 uses SplinesAndMultiresolution
§§1.2–1.3, 2.1–2.3 and Mathlib's interval integral and `Lᵖ` spaces, and none of
the earlier layers. There are no dependency cycles between layers.

## Conventions

- **Knots and B-splines.** A knot sequence is a monotone `t : ℕ → ℝ`. `bSpline t k i` is the
  normalized B-spline of degree `k` (order `k + 1`) with knots `t i, …, t (i + k + 1)`, defined
  by the Cox–de Boor recurrence with Mathlib's `x / 0 = 0`; it is right-continuous, the degree-`0`
  B-spline being the indicator of `[t i, t (i + 1))`. `Suggested.lean` holds a verbatim copy of
  this definition of SplinesAndMultiresolution §2.1. Sources that index by the order `m` read
  `k = m − 1`; Schumaker's B-splines `N_i^m` and DeVore–Lorentz's `N_{j,r}` are `bSpline t (m − 1)`
  with indices shifted to start at `0`.
- **Clamped knots** (`IsClamped`). `t` is monotone, `k < n`, `t 0 = ⋯ = t k` and
  `t n = ⋯ = t (n + k)`; the basic interval is `[a, b] = [t k, t n]`, on which the `n` B-splines
  `bSpline t k i`, `i < n`, sum to `1` except at `b` (SplinesAndMultiresolution §2.4). The value at
  `b` is irrelevant for the `Lᵖ` statements here. The B-spline `bSpline t k i` is nondegenerate
  when `t i < t (i + k + 1)`; a degenerate one vanishes identically.
- **Sign changes.** For a vector `v`, `S⁻(v)` is Mathlib's `(List.ofFn v).signVariations`: the
  number of sign changes after deleting the zero entries [S, Def. 2.10, (2.45), p. 25]. For a
  function the count is taken at finitely many increasing sites, which is Schumaker's
  `S⁻` of a function [S, Def. 2.11, (2.49), p. 25] without the supremum.
- **Norms.** `Lᵖ` norms are Mathlib's `eLpNorm` with values in `ℝ≥0∞`, for `1 ≤ p ≤ ∞`, so that
  infinite norms make bounds vacuous rather than false. Factors `h^{−1/p}` are written
  `ENNReal.ofReal h ^ (-(p.toReal)⁻¹)`; at `p = ∞`, `p.toReal = 0` makes the exponent `0` and the
  factor `1`, which is the intended value. The coefficient norm of §4.1 is the
  `Lᵖ` norm of `c` for the measure `coeffMeasure t k n` with mass `(t (j + k + 1) − t j)/(k + 1)`
  at `j`, which is DeVore–Lorentz's `‖c'‖_p`, `c'_j = c_j d_j^{1/p}` [DL, Ch. 5, (4.8)–(4.9),
  p. 145].
- **Sobolev classes by Taylor's formula.** `taylorRep m a d u` is
  `x ↦ ∑_{j<m} d_j (x − a)^j / j! + ∫_a^x (x − s)^{m−1}/(m − 1)! u(s) ds`; the Taylor coefficients
  are written `d` in Layer 5, where `c` denotes spline coefficients, and `c`, `d` in Layer 6, which
  has no spline coefficients. For `m ≥ 1` and `u` in
  `Lᵖ[a, b]` these are exactly the functions of `W^{m,p}[a, b]`, with `m`-th derivative `u` almost
  everywhere [W, §1.2, pp. 5–6, for `p = 2`]. Statements quantify over the data `(c, u)`; uniqueness
  is of `c_j`, `j < m`, and of `u` almost everywhere. The interval integral `∫_a^b u²` is evaluated
  only for `u` with `MemLp u 2` on `[a, b]`, so that Mathlib's junk value `0` of a non-integrable
  integrand never enters a minimization.
- **Natural splines** (`IsNaturalSplineDeriv`). A natural spline of degree `2m − 1` with knots at
  sites `t 0 < ⋯ < t (n − 1)` is a spline of that degree, of class `C^{2m−2}`, that is a
  polynomial of degree below `m` to the left of `t 0` and to the right of `t (n − 1)`
  [S, (8.24), p. 309]; [DL, Ch. 5, p. 152]. Through `taylorRep` it is described by its `m`-th
  derivative `v`, a function on all of `ℝ`: a polynomial of degree below `m` between consecutive
  sites, zero to the left of `t 0` and to the right of `t (n − 1)`, and of class `C^{m−2}` on `ℝ`
  when `m ≥ 2`. The conditions are imposed on `ℝ`, not on `[a, b]`, so that they carry the end
  conditions `v^{(i)}(t 0) = v^{(i)}(t (n − 1)) = 0`, `i ≤ m − 2`, also when a site is an end
  point of `[a, b]`.
- **Moduli of smoothness.** `intervalModulus p r a b f h` is the modulus
  `sup_{0 < h' ≤ h} ‖Δ_{h'}^r f‖_{L_p[a, b − r h']}` of ClassicalApproximationSpaces CA-A08, for
  complex-valued `f`; `Suggested.lean` holds a verbatim copy, and real `f` enter through the
  coercion to `ℂ`.

## Layer 1: knot insertion

### 1.1 Boehm's formula

- **Insertion and weights** (`insertKnot`, `boehmWeight`). `insertKnot t l u` is the sequence
  `t 0, …, t l, u, t (l + 1), …`. For degree `k`, `boehmWeight t k l u j` is `1` for
  `j + k ≤ l`, `0` for `j > l`, and `(u − t j)/(t (j + k) − t j)` for `l − k < j ≤ l`.
- **Knot insertion** (`bSpline_eq_boehm`). For a monotone `t` and `u ∈ [t l, t (l + 1))`, the
  weights lie in `[0, 1]` and, with `N'` the B-splines of `insertKnot t l u`,
  `N_{j,k} = ω_j N'_{j,k} + (1 − ω_{j+1}) N'_{j+1,k}` for every `j` and every `x`
  [DL, Ch. 5, (10.2)–(10.3), p. 163]; [S, Thm S.2, p. 527, for the coefficients]. Route:
  induction on `k` with the recurrence of SplinesAndMultiresolution §2.1. In the middle range
  `t j ≤ t l ≤ u < t (l + 1) ≤ t (j + k)`, so the denominators are positive and the weights lie
  in `[0, 1]`; this is why `u` lies in a nonempty knot interval.
- **Refined coefficients** (no Lean name). For `s = ∑_{j<n} c_j N_{j,k}`,
  `s = ∑_{j ≤ n} d_j N'_{j,k}` with `d_j = ω_j c_j + (1 − ω_j) c_{j−1}`, where `c_{−1} = c_n = 0`
  [DL, Ch. 5, (10.4), p. 163]; [S, Thm S.2, p. 527]. Route: sum `bSpline_eq_boehm` against `c`
  and shift the index of the second term.

*Needs:* SplinesAndMultiresolution §2.1.

**Checks.**

- Inserting `5/2` after the knot `2` of `0, 1, 2, 3, …` gives `0, 1, 2, 5/2, 3, …` (a proved
  `example` in `Suggested.lean`).
- On the knots `0, 1, 2, 3, …`, degree `2`, inserting `u = 5/2` with `l = 2`: the weights are
  `1, 3/4, 1/4, 0, 0` for `j = 0, …, 4`, and at `x = 9/4`, `N_0 = 9/32` equals
  `1 · N'_0 + (1 − 3/4) N'_1 = 1/12 + (1/4)(19/24)`.
- Exact check (rational arithmetic) on every nondecreasing knot list `t 0, …, t 5` with entries in
  `{0, 1, 2, 3}` (extended constantly to the right), degrees `0` to `3`, every `l < 5` with
  `t l < t (l + 1)`, `u = t l + (q/4)(t (l + 1) − t l)`, `q ≤ 3`, every `j ≤ 5` and the sites
  `p/4`, `−2 ≤ p ≤ 14`: the identity holds in every case.
- Negative control: the denominator `t (j + k + 1) − t j` in place of `t (j + k) − t j` gives
  `23/48` instead of `9/32` in the example above.
- Negative control for `insertKnot`: the index `l` must locate `u`. Inserting `5/2` with `l = 1`
  into `0, 1, 2, 3, …` gives `0, 1, 5/2, 2, 3, …`, which is not monotone.
- Negative control: inserting `u = 3` with `l = 1` on the knots `0, 1, 2, …` (so `u` is not in
  `[t 1, t 2)`) breaks the identity in degree `1`: at `x = 9/4` and `j = 0` the right side is
  `−1/4` while `N_0(9/4) = 0`.

### 1.2 Sign changes of refined coefficients

- **Convex combinations** (`signVariations_convexCombination_le`). For `ω_j ∈ [0, 1]` and
  `c_0, …, c_{n−1}`, the vector `d_j = ω_j c_j + (1 − ω_j) c_{j−1}`, `j ≤ n`, with
  `c_{−1} = c_n = 0`, satisfies `S⁻(d) ≤ S⁻(c)` [DL, Ch. 5, proof of Thm 10.1, p. 164]. Route:
  inserting `d_j` between `c_{j−1}` and `c_j` adds no sign change, since `d_j` lies between them;
  `d` is a subsequence of the merged sequence.

*Needs:* Mathlib `List.signVariations` and its lemmas.

**Checks.**

- `c = (1, −1)`, `ω = 1/2`: `d = (1/2, 0, −1/2)`, one sign change on each side.
- Negative control: `ω = 2` is outside `[0, 1]`; for `c = (1, 1)` it gives `d = (2, 1, −1)`, with
  one sign change against none.
- Exact check on every `c ∈ {−1, 0, 1}^n`, `n ≤ 4`, with weights in `{0, 1/2, 1}`: no failure.

## Layer 2: total positivity of the collocation matrix

### 2.1 Nonnegative minors

- **Total nonnegativity** (`det_bSpline_collocation_nonneg`). For a monotone knot sequence,
  nondecreasing sites `τ` and strictly increasing indices `ν`, `0 ≤ det (N_{ν j}(τ r))_{r,j}`
  [DL, Ch. 5, Thm 11.1, p. 166, with (11.3), p. 165]; [S, Thm 4.65, p. 169]. Route: equal sites
  give equal rows. For distinct sites, refine the knots by §1.1 until at least `k + 1` knots lie
  between consecutive sites; each insertion writes the determinant, column by column, as a
  combination with nonnegative weights of minors of the refined collocation matrix with
  nondecreasing column indices, of which those with a repeated index vanish [DL, Ch. 5, (11.4),
  p. 166]. For the final knots every column of such a minor has at most one nonzero entry, which
  is positive, in a row that does not decrease with the column (SplinesAndMultiresolution §2.2),
  so its determinant is nonnegative.
- **Matrix form** (no Lean name). The square collocation matrix `(N_j(τ r))_{r,j < N}` at
  nondecreasing sites is totally nonnegative in the sense of Mathlib's `Matrix.IsTotallyNonneg`
  (a proved `example` in `Suggested.lean`).

*Needs:* §1.1; SplinesAndMultiresolution §2.2; Mathlib `Matrix.det`, `Matrix.IsTotallyNonneg`.

**Checks.**

- Knots `0, 1, 2, …`, degree `1`, indices `ν = (0, 2)` (not consecutive), sites `(1/2, 5/2)`:
  the matrix is `diag(1/2, 1/2)`, of determinant `1/4`.
- Exact check on the knot lists of §1.1, degrees `0` to `2`, `p ≤ 3`, every increasing `ν` with
  entries below `5` and every nondecreasing choice of sites from `{0, 1/2, …, 3}`: no negative
  determinant.
- Negative control: the decreasing sites `(5/2, 1/2)` with `ν = (0, 2)` give determinant `−1/4`;
  the sites must be nondecreasing.

### 2.2 Positive minors

-  **Strict positivity** (`det_bSpline_collocation_pos_iff`). For strictly increasing sites and
  indices, the minor is positive exactly when `N_{ν r}(τ r) > 0` for every `r` [S, Thm 4.65, p. 169,
  with the sets `σ_i` of (4.133), p. 166, which are the sets where the right-continuous B-spline is
  positive]. Route: as in [S, pp. 169–170], by induction on the size `p` and on the number of gaps
  in `ν`; with no gap [S, Thm 4.64, p. 168] the minor is a consecutive collocation determinant,
  nonzero exactly when the diagonal is (SplinesAndMultiresolution §3.3) and nonnegative by §2.1; a
  gap is closed by the three-term identity of [S, Remark 3.2, pp. 105–106] for an `(r + 1) × r`
  matrix, as on [S, p. 170], whose other terms are positive by induction. That identity is the
  Desnanot–Jacobi identity of TotalNonnegativityAndBidiagonalFactorization §1.3 (over any
  commutative ring, here `ℝ`) for the square matrix obtained by adjoining a unit column, expanded
  along that column. If a diagonal entry vanishes, the matrix
  splits into blocks with a zero block [S, proof of Thm 4.61, p. 166].
- **Checkerboard inverse** (no Lean name). A nonsingular collocation matrix at increasing sites
  has an inverse whose entries alternate in sign along rows and columns [DL, Ch. 5, p. 165].
  Route: Cramer's rule with §2.1.

*Needs:* §2.1; SplinesAndMultiresolution §§2.2, 3.3; TotalNonnegativityAndBidiagonalFactorization
§1.3; Mathlib `Matrix.det`.

**Checks.**

- Knots `0, 1, 2, 3, 4`, degree `1`, `ν = (0, 1)`, sites `(5/2, 11/4)`: `N_0(5/2) = 0`, the rows
  are `(0, 1/2)` and `(0, 1/4)`, and the determinant is `0`.
- Exact check on the configurations of §2.1 with strictly increasing sites: the minor is positive
  exactly when the diagonal is, in every case.
- Negative control: the equal sites `(3/2, 3/2)` with `ν = (0, 1)` on the knots `0, 1, 2, …`,
  degree `1`, have positive diagonal entries `1/2` and determinant `0`; the sites must be
  strictly increasing.

## Layer 3: variation diminution

### 3.1 The variation-diminishing property

- **Variation diminution** (`signVariations_bSpline_sum_le`). For a monotone knot sequence,
  coefficients `c_0, …, c_{n−1}` and strictly increasing sites `τ`,
  `S⁻((∑ c_i N_{i,k}(τ r))_r) ≤ S⁻(c)` [DL, Ch. 5, Thm 10.1, p. 164]; [S, Thm 4.76, (4.162),
  p. 178]. Route [DL, p. 164]: perturb each site to the right, keeping the signs of the nonzero
  values, so that no site is a knot (right continuity); insert every site `k` times by §1.1, each
  insertion keeping `S⁻` of the coefficients from increasing by §1.2; then the only refined
  B-spline that is nonzero at a site is `1` there, so the values of the spline at the sites form
  a subsequence of the refined coefficients.
- **Zeros** (no Lean name). A spline `∑_{i<n} c_i N_i` changes sign at most `n − 1` times on any
  increasing sites; its space is a weak Chebyshev space [DL, Ch. 5, Cor. 10.2, p. 164]. Route:
  `S⁻(c) ≤ n − 1`.

*Needs:* §§1.1–1.2; SplinesAndMultiresolution §2.2.

**Checks.**

- Knots `0, …, 6`, degree `2`, `c = (1, −1, 1, −1)`: on the sites `p/4`, `0 ≤ p ≤ 24`, the values
  have `3` sign changes, as many as `c`.
- Exact check on the knot lists of §1.1, degrees `0` to `3`, the `5 − k` B-splines of degree `k`,
  every `c ∈ {−1, 0, 1}^{5−k}` and the sites `p/4`, `−1 ≤ p ≤ 13` (hence every increasing subset
  of them): no failure.
- Negative control: sites must be increasing. For `c = (1, 1, −1, −1)` on the same knots the
  values at `1, 5, 2` are `1/2, −1/2, 1`, with `2` sign changes against `S⁻(c) = 1`; at `1, 2, 5`
  there is `1`.

### 3.2 The strong form

- **Alternation carried by coefficients** (`exists_strictMono_coeff_of_alternating`). If
  `(−1)^r s(τ r) > 0` for `s = ∑ c_i N_i` and `τ 0 < ⋯ < τ (q − 1)`, there are indices
  `ι 0 < ⋯ < ι (q − 1)` with `(−1)^r c_{ι r} > 0` and `N_{ι r}(τ r) > 0` [S, Thm 4.77,
  (4.164)–(4.165), p. 179]. An alternation starting negative is the case of `−c`. Route:
  induction on `S⁻(c)` as in [S, p. 179], grouping the coefficients into blocks of constant sign;
  every contradiction there is an alternation of a B-spline expansion with fewer coefficient sign
  changes, excluded by §3.1, or a value forced to vanish by local support
  (SplinesAndMultiresolution §2.2).

*Needs:* §3.1; SplinesAndMultiresolution §2.2.

**Checks.**

- Knots `0, …, 6`, degree `2`, `c = (1, −1, 1, −1)`: the values at `1, 5/2, 7/2, 5` are
  `1/2, −1/2, 1/2, −1/2`, and `ι = (0, 1, 2, 3)` works, with `N_{ι r}(τ r) = 1/2, 3/4, 3/4, 1/2`.
- On the configurations of §3.1, a greedy choice of the indices succeeds for the maximal
  alternation of the values at the sites, in every case.
- `q = 1`: a positive value `s(τ 0) > 0` comes from some `c_i > 0` with `N_i(τ 0) > 0`, since the
  B-splines are nonnegative.

### 3.3 Shape preservation

- **Monotone coefficients** (`monotoneOn_bSpline_sum`). If `c_0 ≤ ⋯ ≤ c_{n−1}`, then
  `∑_{i<n} c_i N_i` is nondecreasing on `[t k, t n)` [S, Ex. 4.75, pp. 177–178]. Route: for
  `x < y` in `[t k, t n)` with `s(x) > s(y)`, take `d` strictly between; by the partition of unity
  (SplinesAndMultiresolution §2.4) `s − d = ∑ (c_i − d) N_i` there, which alternates at
  `(x, y)`, so §3.2 gives `i₀ < i₁` with `c_{i₀} > d > c_{i₁}`.
- **Nonnegative coefficients** (no Lean name). Nonnegative coefficients give a nonnegative spline
  [S, Ex. 4.74, p. 177]. Route: SplinesAndMultiresolution §2.2.

*Needs:* §3.2; SplinesAndMultiresolution §§2.2, 2.4.

**Checks.**

- Exact check on the knot lists of §1.1, degrees `0` to `3`, `n = 5 − k`, every nondecreasing
  `c ∈ {−1, 0, 1}^n` and the points `q/8` in `[t k, t n)`: no decrease.
- Negative control: the interval `[t k, t n)` is needed. On the knots `0, …, 6`, degree `2`,
  `c = (−1, −1, −1, −1)` (nondecreasing) gives `s(0) = 0` and `s(1/2) = −1/8`, decreasing on
  `[t 0, t 2)`; with `c = (1, 1, 1, 1)` the spline falls from `1` at `4` to `1/2` at `5`, on
  `[t 4, t 6)`.

## Layer 4: stability and quasi-interpolants

### 4.1 Local dual functionals and stability

- **Coefficient bound** (`abs_coeff_le_eLpNorm`). For a monotone knot sequence, every
  `1 ≤ p ≤ ∞` and `j < n` with `N_j` nondegenerate,
  `|c_j| ≤ (2k + 3) 9^k h_j^{−1/p} ‖∑_{i<n} c_i N_i‖_{L_p[t j, t (j + k + 1)]}`, with
  `h_j = t (j + k + 1) − t j` [S, Thm 4.41, (4.86), p. 145, with `m = k + 1`; the
  printed constant `(2m + 1) 9^{m−1}` is used, although the proof on p. 147 gives
  `(2m − 1) 9^{m−1}`, as does (4.99) on p. 148]; [DL, Ch. 5, Lemma 4.1, (4.6), p. 145, with an
  unspecified constant]. The
  other B-splines may be degenerate: they vanish identically. If `N_j` itself is degenerate the
  bound fails, the right side being `0` (a norm on a
  point). Route [S, (4.87)–(4.92), pp. 145–147]:
  `λ_j f = ∫ f · D^{k+1} ψ_j` up to a sign and scaling, with `ψ_j = G_j φ_j`,
  `φ_j(x) = (x − t (j + 1)) ⋯ (x − t (j + k))/k!` and `G_j` a smooth transition from `0` to `1`
  across the support. These are not the de Boor–Fix functionals of SplinesAndMultiresolution §2.4,
  which evaluate derivatives at a point and so are not bounded on `Lᵖ`; integrals against
  `D^{k+1} ψ_j` are. Duality `λ_j N_i = δ_{ij}` comes from the Peano representation of the
  divided difference of the smooth `ψ_j` (SplinesAndMultiresolution §2.3) and the divided
  difference of a polynomial (its §1.3), since on the knots of `N_i` the function `ψ_j` agrees,
  with multiplicities, with `φ_j` (`i > j`), with `0` (`i < j`) or with a polynomial of degree
  `k + 1` (`i = j`). The step that a divided difference depends only on the Hermite data at its
  nodes is proved here, by induction on the recursive definition of SplinesAndMultiresolution
  §1.1. The norm bound is Leibniz's rule with the bounds (4.87)–(4.92).
- **Stability** (`IsClamped`, `coeffMeasure`, `bSpline_stability`). For knots clamped on
  `[t k, t n]` and `1 ≤ p ≤ ∞`,
  `‖∑ c_j N_j‖_{L_p[t k, t n]} ≤ ‖c‖_{p, coeffMeasure}` and
  `‖c‖_{p, coeffMeasure} ≤ D_k ‖∑ c_j N_j‖_{L_p[t k, t n]}`, with `D_k` depending only on `k` [DL,
  Ch. 5, Thm 4.2, (4.9), p. 145]; [S, Thm 4.42, (4.99), p. 148, for `p = ∞`]. Route: the upper bound
  by Jensen's inequality `|∑ c_j N_j|^p ≤ ∑ |c_j|^p N_j` for the partition of unity and
  `∫ N_j = (t (j + k + 1) − t j)/(k + 1)`
  (below); the lower bound by the coefficient bound, each point lying in at most `k + 1` supports.
  Degenerate B-splines need no hypothesis: they carry mass `0` in `coeffMeasure`.
- **Integral of a B-spline** (no Lean name). `∫ N_{j,k} = (t (j + k + 1) − t j)/(k + 1)`
  [DL, Ch. 5, p. 146]. Route: the Peano kernel of SplinesAndMultiresolution §2.3 with
  `f(y) = y^{k+1}/(k + 1)!`, whose divided difference of order `k + 1` is `1/(k + 1)!` by its
  §1.3; both sides vanish when `t j = t (j + k + 1)`.

*Needs:* SplinesAndMultiresolution §§1.1, 1.3, 2.1–2.4; Mathlib `eLpNorm`, Jensen's inequality,
the comparison of `Lᵖ` norms on a finite measure.

**Checks.**

- Degree `0`: `N_j` is the indicator of `[t j, t (j + 1))`,
  `‖S‖_{L_p[t j, t (j + 1)]} = |c_j| h_j^{1/p}`, so the coefficient bound holds with the constant
  `1 ≤ 3`, and stability is an equality with `D_0 = 1`.
- Negative control for `IsClamped`: the knots `0, 1, 1, 2, …` with `k = 1` are not clamped,
  since `t 0 = 0 ≠ 1 = t 1`.
- The knots `0, 0, 1, 2, 2, …` are clamped on `[0, 2]` for `k = 1`, `n = 3`, and the three
  B-splines sum to `1` on `[0, 2)`.
- Negative control: clamping is needed for the lower bound. Degree `1`, knots
  `0, 1, 1 + ε, 2, 3, …` (not clamped), `n = 2`, `c = (1, 1)`: the spline is `1` on
  `[t 1, t 2] = [1, 1 + ε]`, so `‖S‖_1 = ε`, while `‖c‖_1 = 1 + ε/2`; at `ε = 1/100` the ratio is
  `201/2`, unbounded as `ε → 0`.
- `∫ N = 3/2` for the hat function on the knots `0, 1, 3` (exact); the formula holds exactly for
  every B-spline of degree `0` to `3` on the knot lists of §1.1.
- Degree `1`, `p = ∞`, knots clamped on `[0, 1]` with simple interior knots: `S` is piecewise
  linear with value `c_j` at `t (j + 1)`, so `‖S‖_∞ = max_j |c_j| = ‖c‖_{∞, coeffMeasure}` and both
  bounds hold with `D_1 = 1` (exact check for interior knots from `{1/4, 1/2, 3/4}` and
  coefficients in `{−2, …, 2}`).
- `p = 1` and nonnegative coefficients: the upper bound is an equality,
  `‖S‖_1 = ∑ c_j ∫ N_j = ‖c‖_{1, coeffMeasure}`, by the integral of a B-spline.
- Negative control: the weights are needed. Degree `0`, knots `0, 1/100, 1`, `c = (1, 0)`:
  `‖S‖_1 = 1/100`, while the unweighted `ℓ¹` norm of `c` is `1`; as the first interval shrinks no
  constant bounds `‖c‖_1` by `‖S‖_1`.

### 4.2 Quasi-interpolants

- **Quasi-interpolant** (`exists_quasiInterpolant`). For knots clamped on `[t k, t n]` with
  nondegenerate B-splines (needed for (i): a degenerate `N_i` vanishes, so no functional recovers
  `c_i`) there are linear functionals `λ_j` and a constant `C` depending only
  on `k` with (i) `λ_i(∑_{j<n} c_j N_j) = c_i`; (ii)
  `|λ_i f| ≤ C h_i^{−1/p} ‖f‖_{L_p[t i, t (i + k + 1)]}` for `f ∈ Lᵖ` there, `1 ≤ p ≤ ∞`; and
  (iii) for `Q f = ∑_{j<n} λ_j(f) N_j`, every knot interval `[t l, t (l + 1))`, `k ≤ l < n`, every
  `f ∈ Lᵖ[t (l − k), t (l + k + 1)]` and every polynomial `P` of degree at most `k`,
  `‖f − Q f‖_{L_p[t l, t (l + 1))} ≤ C ‖f − P‖_{L_p[t (l − k), t (l + k + 1)]}`
  [DL, Ch. 5, (4.10)–(4.12), p. 146, Thm 4.4, (4.15), and Thm 4.5, p. 147, (4.18), p. 148];
  [S, Thm 6.18, (6.41), p. 224, for point functionals]. Route: the functionals of §4.1, extended
  linearly to all functions; (iii) because `Q P = P` on the knot interval (Marsden's identity,
  SplinesAndMultiresolution §2.4, and (i)), so `f − Q f = (f − P) − Q(f − P)` there, and only the
  `k + 1` B-splines `N_{l−k}, …, N_l`, each bounded by `1`, enter.
- **Near-best approximation** (no Lean name). `‖f − Q f‖_p` on `[t k, t n]` is at most
  `1 + C (k + 1)` times the distance from `f` to the spline space in `L_p[t k, t n]`
  [DL, Ch. 5, (4.3), p. 144]. Route: (i), (ii) and Lebesgue's lemma.

*Needs:* §4.1; SplinesAndMultiresolution §§2.2, 2.4.

**Checks.**

- Degree `0`: `λ_i f` is the mean of `f` on `[t i, t (i + 1))`; (i) holds, (ii) holds with
  `C = 1` by the comparison `‖f‖_1 ≤ h^{1−1/p} ‖f‖_p` on an interval of length `h`, and (iii) with
  `C = 2`.
- Degree `0`, `f(x) = x` on one interval `[0, 1)`: `Q f = 1/2` and
  `‖f − Q f‖_∞ = 1/2 = ‖f − 1/2‖_∞`.
- Negative control: point evaluations are excluded by (ii) for `p < ∞`: the indicator of a point
  has `Lᵖ` norm `0` and value `1` there.

## Layer 5: Jackson estimates for arbitrary knots

### 5.1 Local polynomial approximation

- **Taylor representation** (`taylorRep`). Taylor's formula of order `j` at `a` with integral
  remainder represents `W^{j,p}[a, b]` (Conventions).
- **Local approximation** (no Lean name). For `f = taylorRep j α d g` on an interval `I` of
  length `|I|` starting at `α`, the Taylor polynomial of degree below `j` satisfies
  `‖f − P‖_{L_p(I)} ≤ |I|^j ‖g‖_{L_p(I)}/(j − 1)!` [DL, Ch. 7, (7.12), p. 225]. Route: the
  remainder is at most `|I|^{j−1}/(j − 1)!` times `∫_I |g|`, and
  `∫_I |g| ≤ |I|^{1−1/p} ‖g‖_{L_p(I)}` (the comparison of `Lᵖ` norms on a finite measure). This
  is the one-dimensional case of the Bramble–Hilbert estimate of
  [SobolevPolynomialApproximation][spa], Layer 4, which is stated there for weak derivatives; the
  elementary form is used here.

*Needs:* Mathlib `intervalIntegral`, the comparison of `Lᵖ` norms on a finite measure.

**Checks.**

- Order `1` with `g = 1`: `taylorRep 1 a d 1 x = d 0 + (x − a)` (a proved `example` in
  `Suggested.lean`).
- `j = 2`, `f(x) = x²` on `[0, 1]` (`d = (0, 0)`, `g = 2`): the tangent line at `0` is `0`, and
  `‖x²‖_∞ = 1 ≤ 1 · 2/1!`.
- Negative control: the factor `|I|^j` cannot be replaced by `|I|^{j+1}`: for `f(x) = x` (`j = 1`,
  `g = 1`) on `[0, h]` the best constant approximation has error `h/2` in `L_∞`, not `O(h²)`.

### 5.2 Sobolev form

- **Jackson's estimate with derivatives** (`exists_spline_eLpNorm_iteratedDeriv_sub_le`). For
  `1 ≤ p ≤ ∞` there is `C`, depending only on `k` and `p`, such that for every knot sequence clamped
  on `[a, b] = [t k, t n]`, every `h` at least the largest spacing `t (l + 1) − t l`, `k ≤ l < n`,
  every `1 ≤ j ≤ k + 1` and every `f = taylorRep j a d g` with `g ∈ Lᵖ[a, b]`, some spline
  `S = ∑_{i<n} c_i N_i` satisfies `‖f^{(r)} − S^{(r)}‖_{L_p[a,b]} ≤ C h^{j−r} ‖g‖_{L_p[a,b]}` for
  all `r < j` [S, Thm 6.25, (6.49), p. 230, and Cor. 6.26, (6.52), p. 232, with `σ = j`, `q = p`];
  [DL, Ch. 7, Thm 7.3, (7.13), p. 225, the case `j = k + 1`,
  `r = 0`]. No bound on the ratio of knot spacings is
  assumed. The Lean form assumes `a < b`; for `a = b` both sides are norms on a point, which
  vanish. Route [S, pp. 223–230]: coarsen the breakpoints to a 3-quasi-uniform subset whose
  spacings are comparable with the original maximal spacing [S, Lemma 6.17, (6.35), p. 223]; on the
  clamped knots of the subset apply the quasi-interpolant of §4.2 with the local approximation of
  §5.1 on the `2k + 1` surrounding intervals, summed over the knot intervals, each point lying in at
  most `2k + 1` of them [DL, Ch. 7, p. 225]; derivatives of `S` are controlled on the quasi-uniform
  subset by Markov's inequality on each piece ([PolynomialInterpolationAndBestApproximation][piba]
  §4.3, uniform norm, transferred to `L_p` on an interval by scaling and the equivalence of norms on
  polynomials of degree at most `k`). The spline of the subset is a spline of the original knots
  (SplinesAndMultiresolution §3.2).

*Needs:* §§4.2, 5.1; SplinesAndMultiresolution §3.2; PolynomialInterpolationAndBestApproximation
§4.3.

**Checks.**

- `k = 1`, `p = ∞`, `f(x) = x²` (`j = 2`, `‖f''‖ = 2`) on the uniform knots of `[0, 1]` with
  `h = 1/10`: the piecewise linear interpolant has error `1/400 = h²/4 = (1/8) h² ‖f''‖_∞`.
- Negative control: `j ≤ k + 1` is needed. Piecewise constants (`k = 0`) and `f(x) = x²`
  (`j = 2`): the best error on `[1 − h, 1]` is `h − h²/2`, so the ratio to `h² ‖f''‖_∞` is
  `19/4 = 4.75` at `h = 1/10` and `199/4 = 49.75` at `h = 1/100`, unbounded.

### 5.3 Modulus form

- **Steklov means** (`exists_taylorRep_eLpNorm_add_le_intervalModulus`). For `r ≥ 1` there is `C`,
  depending only on `r`, such that for `1 ≤ p ≤ ∞`, `t > 0` and `f ∈ Lᵖ[a, b]` some
  `g = taylorRep r a d u` with `u ∈ Lᵖ` satisfies
  `‖f − g‖_{L_p[a, b − r²t]} + t^r ‖u‖_{L_p[a, b − r²t]} ≤ C ω_r(f, t)_{p,[a,b]}`, and some
  `g = taylorRep r (a + r²t) d u` satisfies the same on `[a + r²t, b]` [S, Lemma 2.66,
  (2.139)–(2.140), pp. 60–61, with the constants `r^{r+1}` and `r^r (2^r − 1)`, the case `p = ∞`
  stated for continuous `f`]; [DL, Ch. 6, Thm 2.4, (2.12)–(2.15), p. 177]. This is one direction
  of the equivalence of the K-functional of `(L_p, W^{r,p})` with the modulus (Johnen), on a
  subinterval; when `r²t > b − a` the subinterval is empty. Route [S, p. 61]: the Steklov mean
  `g(x) = ∑_{i=1}^r (−1)^{i+1} C(r, i) ∫_{[0,1]^r} f(x + i t (σ_1 + ⋯ + σ_r)) dσ` uses `f` only
  on `[a, b]` for `x ≤ b − r²t`. Since `∑_{i=0}^r (−1)^{r−i} C(r, i) f(x + i s) = Δ_s^r f(x)`,
  `f − g = (−1)^r ∫ Δ^r_{t(σ_1 + ⋯ + σ_r)} f(x) dσ`, with steps at most `rt`; Jensen's inequality
  for the probability measure `dσ` and Tonelli's theorem give
  `‖f − g‖_p ≤ ω_r(f, rt)_p ≤ r^r ω_r(f, t)_p` (ClassicalApproximationSpaces CA-A03 on intervals,
  CA-A08, since `rt ≤ (b − a)/r`). By the fundamental theorem of calculus,
  `∫_0^1 φ(x + sσ) dσ` has derivative `(φ(x + s) − φ(x))/s` almost everywhere; applied `r` times,
  `g` is `taylorRep r a d u` with `d_j = g^{(j)}(a)` and
  `u = ∑_{i=1}^r (−1)^{i+1} C(r, i) (it)^{−r} Δ^r_{it} f`, so
  `t^r ‖u‖_p ≤ ∑_i C(r, i) i^{−r} ω_r(f, it)_p ≤ (2^r − 1) ω_r(f, t)_p`. The right-hand form uses
  the backward steps `x − i t (σ_1 + ⋯ + σ_r)`, whose differences have the same norms.
- **Jackson estimate in the modulus** (`exists_spline_eLpNorm_sub_le_intervalModulus`). For
  `1 ≤ p ≤ ∞` there is `C` depending only on `k` and `p` such that for knots clamped on
  `[a, b] = [t k, t n]` with `a < b`, `h` as in §5.2 and `f ∈ Lᵖ[a, b]`, some spline
  `S = ∑_{i<n} c_i N_i` satisfies `‖f − S‖_{L_p[a,b]} ≤ C ω_{k+1}(f, h)_{p,[a,b]}`
  [S, Thm 6.27, (6.53), p. 232, `C` depending on `m` and `p`, for continuous `f` when `p = ∞`];
  [DL, Ch. 7, Thm 7.3, (7.11), p. 225]. For `a = b` both sides vanish. Route, with `r = k + 1`:
  first pass to the simple knots on the distinct breakpoints in `[a, b]`, clamped at `a` and `b`
  [DL, Ch. 7, (7.4), p. 224], whose B-splines are nondegenerate and span splines of the original
  knots (SplinesAndMultiresolution §3.2), with the same largest spacing; let `Q` be the
  quasi-interpolant of §4.2 and `Ĩ_l = [t (l − k), t (l + k + 1)]`, of length at most
  `(2k + 1) h`, the window of the knot interval `I_l`; each point lies in at most `2k + 1`
  windows. If `h ≤ (b − a)/(2 r (r + 1))`, the windows of the knot intervals starting left of the
  midpoint lie in `[a, b − r²h]` and the others in `[a + r²h, b]`; take the Steklov means `g` of
  the left and right forms above with `t = h`. On `I_l`,
  `f − Q f = ((f − g) − Q(f − g)) + (g − Q g)`; by §4.2 (iii) with the polynomial `0` the first
  term is at most `C ‖f − g‖_{L_p(Ĩ_l)}`, and by §4.2 (iii) with the Taylor polynomial of `g` at the
  left end of `Ĩ_l` and §5.1 the second is at most `C ((2k + 1) h)^r ‖u‖_{L_p(Ĩ_l)}/k!`. Summing
  the `p`-th powers over the knot intervals (the maximum for `p = ∞`) gives
  `‖f − Q f‖_p ≤ C' ω_r(f, h)_p` by the Steklov bound. If `h > (b − a)/(2 r (r + 1))`, take the
  polynomial `P` of Whitney's inequality on `[a, b]` (ClassicalApproximationSpaces CA-A09, the
  real part of its complex polynomial) in §4.2 (iii) on every window:
  `‖f − Q f‖_p ≤ (2k + 1) C ‖f − P‖_p ≤ C' ω_r(f, (b − a)/r)_p`, and with
  `h' = (b − a)/(2 r (r + 1)) < h`,
  `ω_r(f, (b − a)/r)_p = ω_r(f, 2(r + 1) h')_p ≤ (2(r + 1))^r ω_r(f, h)_p` (CA-A03 on intervals,
  CA-A08).

*Needs:* §§4.2, 5.1; SplinesAndMultiresolution §3.2; ClassicalApproximationSpaces CA-A03, CA-A08,
CA-A09; Mathlib `intervalIntegral.integral_hasDerivAt_right`,
`MeasureTheory.lintegral_lintegral_swap`, Jensen's inequality.

**Checks.**

- Steklov means, `r = 1`, `p = 1`, `f` the indicator of `[1/2, ∞)` on `[0, 1]`, `t ≤ 1/4`:
  `ω_1(f, t)_1 = t`, `g(x)` is the mean of `f` over `[x, x + t]`, and on `[0, 1 − t]`,
  `‖f − g‖_1 = t/2` and `t ‖g'‖_1 = t`: the constant `r^r (2^r − 1) = 1` is attained.
- Steklov means, `r = 2`, `p = ∞`, `f(x) = |x − 1/2|` on `[0, 1]`, `t = 1/20`:
  `ω_2(f, t)_∞ = 2t`, and `t² ‖g''‖_∞ = 7t/2` on `[0, 1 − 4t]`, below `r^r (2^r − 1) · 2t = 24t`.
- Negative control for Steklov means: `t > 0` is needed. At `t = 0` the right side is `0`, but
  for `r = 1` and `f` the indicator of `[1/2, ∞)` on `[0, 1]` no `taylorRep 1 0 d u`, a continuous
  function, has `‖f − g‖_{L_1[0, 1]} = 0`.
- `k = 0`, `p = ∞`, `f(x) = |x − 1/2|` on `[0, 1]`: `ω_1(f, h)_∞ = h`, and the piecewise
  constant midpoint values have error `h/2`.
- `k = 0`, `p = 1`, `f` the indicator of `[1/2, 1]` on the uniform knots of `[0, 1]` with
  `h = 1/(2N + 1)`: `ω_1(f, h)_1 = h`, and the best piecewise constant has error `h/2`, on the
  knot interval that contains `1/2`.
- Negative control: the order `k + 1` cannot be raised. Piecewise constants (`k = 0`) and
  `f(x) = x`: `ω_2(f, h)_∞ = 0`, while the best piecewise constant error is `h/2 = 1/20` at
  `h = 1/10`.

## Layer 6: natural splines and smoothing splines of order m

### 6.1 Natural splines

- **Natural spline** (`IsNaturalSplineDeriv`). The `m`-th derivative of a natural spline of
  degree `2m − 1` with knots at the sites (Conventions) [S, (8.24), p. 309]; [W, pp. 13–14];
  [E, p. 230].

*Needs:* Mathlib `Polynomial`, `ContDiff`.

**Checks.**

- `m = 1`: a natural spline is continuous, piecewise linear, and constant outside
  `[t 0, t (n − 1)]`; its derivative is a step function vanishing outside.
- `m = 2`, sites `(0, 1, 2)`: the hat `v` with `v(0) = 0`, `v(1) = −3`, `v(2) = 0`, linear
  between and `0` outside `[0, 2]`, is a natural-spline second derivative: continuous on `ℝ`,
  linear between the sites and zero outside. This is the continuous piecewise linear description
  of natural cubics in MathematicalStatisticsNonparametric §5.8.
- Negative control: the end conditions are needed when a site is an end point. For `m = 2`,
  `[a, b] = [0, 2]`, sites `(0, 1, 2)` and `v(s) = 2 − s` on `[0, 2]`, `0` outside: `v` is linear
  between the sites and continuous on `[a, b]`, but jumps at `0`, so it is not continuous on `ℝ`
  and `g'' = v` has `g''(0) = 2 ≠ 0`; it is not a natural-spline second derivative.
- Negative control: for `m = 2` the condition `C^0` is needed: a piecewise linear `v` that jumps
  at an interior site gives a `g` whose second derivative jumps there, not a cubic spline of
  class `C²`.

### 6.2 Minimum-norm interpolation

- **Natural spline interpolation** (`naturalSpline_interpolant_isLeast`). For `1 ≤ m ≤ n`, sites
  `t 0 < ⋯ < t (n − 1)` in `[a, b]` and data `y`, there is a natural spline of degree `2m − 1`
  through the data, and every interpolant `taylorRep m a d v` with `v ∈ L²[a, b]` has
  `∫_a^b v² ≥ ∫_a^b u²`, with equality only for the same coefficients `d_j`, `j < m`, and
  `v = u` almost everywhere [DL, Ch. 5, Thm 6.1, p. 152]; [S, (8.24), p. 309, for the space].
  The case `m = 2` is the natural case of the minimum-curvature theorem of
  SplinesAndMultiresolution §4.2, there for cubic splines in the class `K²`; it is not
  restated as a separate target. Route [DL, pp. 152–153]: for distinct sites, the divided
  difference of `taylorRep m a d v` at `t i, …, t (i + m)` is
  `∫ v(s) [t i, …, t (i + m)](· − s)_+^{m−1}/(m − 1)! ds`, by linearity, the explicit formula of
  SplinesAndMultiresolution §1.2 and Fubini; the polynomial part is annihilated by its §1.3. By
  the truncated-power form of its §2.3 at the non-knot `s` (almost all `s`) the integrand is
  `v(s) N_{i,m−1}(s)/((m − 1)! (t (i + m) − t i))`. So interpolation of `y` prescribes the `n − m`
  integrals `∫ v N_{i,m−1}` and then fixes `d` by `m` further conditions, and the minimal
  `v` in `L²` is the orthogonal projection onto the span of the `N_{i,m−1}`, which is a
  natural-spline `m`-th derivative; uniqueness because a polynomial of degree below `m`
  vanishing at `m` sites is zero.

*Needs:* §6.1; SplinesAndMultiresolution §§1.2–1.3, 2.1–2.3; Mathlib `MemLp`, `intervalIntegral`,
Fubini's theorem.

**Checks.**

- `m = 1`, sites `(0, 1)` in `[−1, 2]`, data `(0, 1)`: `u = 1` on `(0, 1)` and `0` elsewhere,
  `∫ u² = 1`; the line `g(x) = x` (`v = 1` on `[−1, 2]`) interpolates with `∫ v² = 3`.
- Negative control: `m ≤ n` is needed for uniqueness: for `m = 2` and one site every line
  through the datum has `∫ v² = 0`.

### 6.3 Weighted smoothing splines

- **Criterion** (`smoothingCriterion`). `∑ w_i (y_i − g(t_i))² + λ ∫_a^b u²` for
  `g = taylorRep m a c u`.
- **Existence and natural form** (`exists_smoothingSpline`). For `m ≥ 1`, `a ≤ b`, `λ > 0`,
  weights `w_i > 0` and sites `t 0 < ⋯ < t (n − 1)` in `[a, b]`, the criterion has a minimizer
  over `u ∈ L²[a, b]`, and the `m`-th derivative of every minimizer agrees almost everywhere
  with that of a natural spline of degree `2m − 1` with knots at the sites [W, Thm 1.3.1, p. 11,
  and pp. 13–14, unit weights]; [E, Thm 5.2, p. 231, and Thm 5.3, p. 238, with weights].
  Route: replacing `g` by the natural spline that interpolates its values at the sites leaves the
  sum of squares unchanged and does not increase the penalty (§6.2; for `n < m` the penalty is
  `0` at an interpolating polynomial), so the problem reduces to a positive semidefinite quadratic
  in the `n` site values, which has a minimizer.
- **Uniqueness** (`smoothingSpline_unique_iff`). The minimizer (its coefficients `c_j`, `j < m`,
  and `u` almost everywhere) is unique exactly when `m ≤ n` [E, Thm 5.2, p. 231, `n ≥ m`]. Route:
  for `m ≤ n` the reduced quadratic is positive definite, since a natural spline with zero
  penalty is a polynomial of degree below `m` and the weighted sum of squares vanishes on it only
  if it vanishes at `m` sites; for `n < m` two polynomials of degree below `m` through the data
  both have criterion `0`.
-  **Limits** (`tendsto_smoothingSpline_fitted`). The fitted values of minimizers tend to the data
  as `λ → 0⁺` and to the fitted values of the weighted least-squares polynomial of degree below `m`
  as `λ → ∞` [E, p. 228 (`λ = 0`), (5.16), p. 237, and p. 238]; [W, p. 14, unit weights]. Route:
  with `K` the positive semidefinite matrix of the penalty of the natural interpolant of given site
  values (§6.2), the fitted values are `(W + λ K)⁻¹ W y`, `W = diag(w)`, whose limits are `y` and
  the `W`-orthogonal projection of `y` onto the kernel of `K`, the values of polynomials of degree
  below `m`. For `n < m` every minimizer has criterion `0`, so its fitted values are `y` for every
  `λ`, and the least-squares polynomial interpolates `y`.

*Needs:* §§6.1–6.2; Mathlib `MemLp`, `intervalIntegral`, `Matrix.PosDef`.

**Checks.**

- `m = 1`, sites `(0, 1)` in `[−1, 2]`, unit weights, data `(0, 1)`, `λ = 1`: the minimizer has
  slope `1/(1 + 2λ) = 1/3` on `[0, 1]`, fitted values `(1/3, 2/3)` and criterion `1/3`.
- `m = 2`, sites `(1/2, 1, 2)` in `[0, 3]`, weights `(1, 2, 1)`, data `(0, 1, 0)`, `λ = 1/2`:
  fitted values `(4/7, 4/7, 2/7)`, criterion `6/7`.
- `m = 3`, sites `(1/2, 1, 2, 3)` in `[0, 4]`, weights `(1, 1, 2, 1)`, data `(0, 1, 3, 2)`,
  `λ = 1`: fitted values `(−9/44, 487/352, 1011/352, 731/352)`, criterion `81/352`, and the
  representer coefficients have vanishing moments of orders `0, 1, 2`, so the minimizer is a
  natural quintic.
- `m = 2`, unit weights, sites `(0, 1, 2)` in `[−1, 3]`, data `(0, 1, 3)`, `λ = 1`: fitted values
  `(−3/20, 13/10, 57/20)`, those of MathematicalStatisticsNonparametric §5.8 with its hat matrix
  `I − (3/20) v vᵀ`, `v = (1, −2, 1)`.
- Limits, `m = 1` example above: as `λ → 0⁺` the fitted values tend to `(0, 1)`, and as
  `λ → ∞` to `(1/2, 1/2)`, the weighted mean.
- Negative control: `m = 2` with one site: the coefficient `c 1` is free; `m ≤ n` is needed.
- Negative control: positive weights are needed. With `m = 2`, two sites and weights `(1, 0)`
  the second site carries no information and every line through the first datum has criterion
  `0`.

## Downstream consumers

- Shape-preserving spline approximation and the control-polygon algorithms of computer-aided
  geometric design consume Layers 1–3 (knot insertion, variation diminution, monotonicity).
- Spline approximation spaces and Besov spaces on arbitrary meshes, and inverse estimates for
  quasi-uniform meshes, consume Layers 4–5.
- Rates of convergence of penalized spline regression of order `m` consume Layer 6.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Owned here:
- knot insertion (Boehm's formula, refined coefficients and their sign changes);
- total nonnegativity of B-spline collocation minors with arbitrary increasing indices and the
  criterion for positive minors, with the checkerboard inverse;
- the variation-diminishing property of B-spline expansions, its strong form, zero bounds and
  monotonicity preservation;
- the local coefficient bound with Schumaker's constant and, as a step of its route, the
  dependence of a divided difference only on the Hermite data at its nodes;
- de Boor's `Lᵖ` stability for clamped knots, the integral of a B-spline, quasi-interpolants and
  their near-best property;
- local polynomial approximation in the Taylor representation, Steklov means on subintervals of
  an interval (one direction of Johnen's equivalence) and Jackson estimates for arbitrary knots,
  with derivatives and in the modulus, `1 ≤ p ≤ ∞`;
- natural splines of every order `m`, minimum-norm interpolation, weighted smoothing splines of
  order `m`, their existence, natural form, uniqueness criterion and limits in `λ`.

Not owned:
- Divided differences, B-splines on arbitrary knots with their support, positivity, smoothness,
  derivative, Peano kernel, partition of unity, Marsden identity and de Boor–Fix functionals,
  spline spaces and the Curry–Schoenberg theorem, the Schoenberg–Whitney theorem (nonzero
  consecutive collocation determinants), interpolating cubic splines and their minimum-curvature
  and error theorems (SplinesAndMultiresolution, Layers 1–4). Its Schoenberg–Whitney theorem is
  the consecutive-index base case of §2.2, which adds the sign and arbitrary index sets; its
  natural cubic minimum-curvature theorem, in its natural case, is the case `m = 2` of §6.2 for
  the class `K²`; `naturalSpline_interpolant_isLeast` generalizes it and it is not a separate
  target here.
- Moduli of smoothness, Whitney's inequality and the dyadic splines with their B-spline basis,
  `Lᵖ` stability, Jackson, inverse and Besov estimates ([ClassicalApproximationSpaces][cas],
  CA-A01–CA-A10, CA-E02–CA-E06). Its CA-E03 stability on dyadic meshes is, for `p ≥ 1`, the dyadic
  case of §4.1, and its CA-E04 Jackson inequality, for `p ≥ 1`, the dyadic case of §5.3. Neither
  is restated. Its CA-A07 states the K-functional equivalence on `ℝ^d` and `𝕋^d` only; the
  Steklov means of §5.3 are the one-sided interval form used here.
- The representer theorem in a reproducing kernel Hilbert space and the cubic smoothing spline
  with unit weights, its matrix form `(I + α Q R⁻¹ Qᵀ)⁻¹ Y` and cross-validation
  ([MathematicalStatisticsNonparametric][msn] §5.8). `exists_smoothingSpline` and
  `smoothingSpline_unique_iff` treat every order `m`, positive weights and sites anywhere in
  `[a, b]`, and so generalize that section's existence, uniqueness and natural-form statements
  (`m = 2`, unit weights, interior sites); those are not separate targets here, and the
  matrix form and cross-validation are not stated here at all.
- The Bramble–Hilbert lemma for weak Sobolev spaces ([SobolevPolynomialApproximation][spa],
  Layer 4); §5.1 uses only the elementary one-dimensional Taylor estimate.
- Total nonnegativity of square matrices, its tests, factorizations, the Desnanot–Jacobi identity
  (its §1.3) and the variation-diminishing property of totally nonnegative matrices (the roadmap
  TotalNonnegativityAndBidiagonalFactorization, Layers 1–3), and oscillation matrices with their
  spectral theory (the roadmap OscillationMatricesAndSmallVibrations). This roadmap proves the
  total positivity of B-spline collocation by knot insertion; of these it uses only the
  Desnanot–Jacobi identity, in the route of §2.2.
- Bernstein operators, their variation-diminishing property and Pólya–Schoenberg zeros (the
  roadmap PositiveOperatorsAndMuntzTheorems, Layer 3). The Bernstein basis is the B-spline basis
  of the knots `0, …, 0, 1, …, 1`, but the statements there concern the Bernstein operator.
- Conditionally positive definite power kernels (the roadmap ScatteredDataKernelInterpolation,
  Layer 3); their one-dimensional interpolants are natural splines, but that roadmap states no
  minimum-seminorm property for them.

Boundary in one sentence: the B-spline basis and exact spline interpolation are
SplinesAndMultiresolution's, function spaces of smoothness and dyadic approximation are
ClassicalApproximationSpaces', matrix total positivity is
TotalNonnegativityAndBidiagonalFactorization's; knot insertion, sign properties of spline
expansions, approximation from splines on arbitrary knots and smoothing splines of every order are
here.

## Exact supplier contracts

### From Mathlib

- `List.signVariations` and its lemmas (Layers 1, 3).
- `Matrix.det`, `Matrix.IsTotallyNonneg` (Layer 2).
- `MeasureTheory.eLpNorm`, `MeasureTheory.MemLp`, `intervalIntegral`, the comparison of `Lᵖ`
  norms on a finite measure (`MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ`) and
  Jensen's inequality (`ConvexOn.map_sum_le`) (Layers 4–6); `Polynomial`, `ContDiff`,
  `iteratedDeriv` (Layers 5–6); the fundamental theorem of calculus
  (`intervalIntegral.integral_hasDerivAt_right`) and Tonelli's theorem
  (`MeasureTheory.lintegral_lintegral_swap`) (§5.3); Fubini's theorem
  `MeasureTheory.integral_integral_swap` (§6.2); `Matrix.PosDef` (§6.3).

### From the roadmap TotalNonnegativityAndBidiagonalFactorization

- §1.3, the Desnanot–Jacobi identity over a commutative ring (§2.2).

### From the roadmap SplinesAndMultiresolution

- §2.1, the B-spline recurrence `bSpline` (verbatim local copy), in every layer.
- §2.2, support, nonnegativity and positivity of B-splines (§§2.1–2.2, 3.1–3.3, 4.2).
- §1.1, the recursive definition of divided differences (§4.1, Hermite data at the nodes).
- §1.2, the explicit formula for divided differences at distinct nodes (§6.2).
- §1.3, the divided difference of a polynomial (§§4.1, 6.2).
- §2.3, the Peano kernel and the truncated-power form of the B-spline (§§4.1, 6.2).
- §2.4, the partition of unity and Marsden's identity (§§3.3, 4.2).
- §3.2, the Curry–Schoenberg theorem in its function form (§5.2).
- §3.3, the Schoenberg–Whitney theorem (§2.2).

### From [PolynomialInterpolationAndBestApproximation][piba]

- §4.3, Markov's inequality for real polynomials on an interval in the uniform norm (§5.2).

### From [ClassicalApproximationSpaces][cas]

- CA-A08, the modulus `intervalModulus` on an interval (verbatim local copy) with CA-A03 on
  intervals, and CA-A09, Whitney's inequality, for `1 ≤ p ≤ ∞` (§5.3).

## Beyond this roadmap

- The forms of §5.2 with the error in `L_q`, `p < q ≤ ∞`, and the factor `h^{j−r+1/q−1/p}`, and
  with the modulus `ω_{k+1−j}(f^{(j)}, h)_p` in place of `‖f^{(j)}‖_p`
  [S, Thm 6.25, (6.49), p. 230, and Cor. 6.26, p. 232].
- The reverse direction of §5.3's Steklov bound, the full equivalence of the K-functional of
  `(L_p, W^{r,p})` on an interval with the modulus [S, Thm 2.67, (2.143), p. 62], and Whitney's
  extension theorem [S, Thm 2.70, p. 65].
- The sign of the Hermite collocation determinant with right derivatives at repeated sites
  [S, Thm 4.67, p. 171] and of its minors with sign factors [S, Thm 4.73, p. 177].
- The Oslo algorithm for inserting several knots at once, and the convergence of control
  polygons under repeated knot insertion [S, Supplement, pp. 526–528].
- Shape-preserving spline approximation of positive, monotone and convex functions
  [S, Supplement, Thm S.4, p. 529].
- Jackson estimates for derivatives with a mesh-ratio bound and the quasi-uniform direct and
  inverse theorems [DL, Ch. 7, (7.14), p. 225]; free-knot spline approximation
  [DL, Ch. 12].
- Smoothing splines with general linear functionals and Bayesian interpretations [W, Chapter 1].

## Prior formalization

lean-NASC (commit e3d2bb7), module NASC/SplinesAndKernels, states and partly proves
SplinesAndMultiresolution's B-spline facts (the recurrence, nonnegativity, support, partition of
unity, the Schoenberg–Whitney theorem with `sorry`) and the natural cubic minimum-curvature
property; none of the targets of this roadmap is stated there. lean-CKMA (commit f2c08ab) has no
spline module. Mathlib defines `Matrix.IsTotallyNonneg` and `List.signVariations` and nothing on
splines.

## References

- [S] L. L. Schumaker, *Spline Functions: Basic Theory*, 3rd ed., Cambridge Mathematical Library,
  Cambridge University Press, 2007: §2.4, Chapter 4 (§§4.6, 4.8, 4.9), Chapter 6 (§6.4), §8.2
  and the Supplement.
- [DL] R. A. DeVore and G. G. Lorentz, *Constructive Approximation*, Grundlehren der
  mathematischen Wissenschaften 303, Springer, 1993: Chapter 5 (§§4, 6, 9–11) and Chapter 7, §7.
- [W] G. Wahba, *Spline Models for Observational Data*, CBMS-NSF Regional Conference Series in
  Applied Mathematics 59, SIAM, 1990: §§1.2–1.3.
- [E] R. L. Eubank, *Nonparametric Regression and Spline Smoothing*, 2nd ed., Statistics:
  Textbooks and Monographs 157, Marcel Dekker, 1999: §§5.1–5.2.

[cas]: ../ClassicalApproximationSpaces/README.md
[piba]: ../PolynomialInterpolationAndBestApproximation/README.md
[msn]: ../MathematicalStatisticsNonparametric/README.md
[spa]: ../SobolevPolynomialApproximation/README.md
