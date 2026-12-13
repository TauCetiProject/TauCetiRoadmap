# Roadmap: splines, multiresolution analysis and n-term approximation

**Summary.** A spline is a piecewise polynomial glued with prescribed smoothness at its
breakpoints. This roadmap builds the univariate theory from divided differences with repeated
nodes: the B-splines of an arbitrary nondecreasing knot sequence, by the Cox–de Boor recurrence
and as divided differences of truncated powers, with their support, positivity, smoothness at
multiple knots, derivative, Peano-kernel, partition-of-unity and Marsden identities, and their
dual functionals; the dimension of a spline space with prescribed multiplicities and its B-spline
basis (Curry–Schoenberg); the invertibility of B-spline collocation (Schoenberg–Whitney); and
interpolating cubic splines under the natural, periodic and complete end conditions, with
Holladay's minimum-curvature identity and the error bounds of complete spline interpolation,
including the sharp constants of Hall and Meyer. It then builds orthonormal multiresolution
analyses of L²(ℝ), the refinement mask and the wavelet of a scaling function and the
orthonormal wavelet bases, Daubechies' compactly supported wavelets with their support, vanishing
moments, Fourier decay, Hölder regularity and the Haar case, and finally n-term approximation
from an unconditional basis of a Banach space with Temlyakov's property: Jackson's and
Bernstein's inequalities, near-best thresholding, and the description of the coefficient spaces
ℓ_τ as approximation spaces.

The roadmap consumes the approximation spaces and the real interpolation theory of
[ApproximationSpaces][as]: its discrete Hardy inequalities enter the proofs of Layer 7, and its
representation theorem turns the Jackson and Bernstein inequalities of Layer 7 into the
interpolation description of the n-term approximation spaces.
[ClassicalApproximationSpaces][cas] owns spline approximation on dyadic meshes, with the dyadic
B-spline basis, and the Haar coefficient spaces of the interval; its dyadic spline spaces are
instances of the spline spaces built here.
[BanachSpaceTheory](../BanachSpaceTheory/README.md) owns unconditional bases, the unit-vector bases
of ℓᵖ and the Haar basis of Lᵖ[0, 1], which are the examples of Layer 7.
[MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md) owns
smoothing splines and uses the minimum-curvature property of natural splines as a proof step;
[PolynomialInterpolationAndBestApproximation][piba] owns Lagrange interpolation at distinct
nodes and leaves divided differences with repeated nodes and splines to this roadmap. The
roadmap is a synthesis of the spline monographs of Schumaker and of DeVore and Lorentz, of the
numerical analysis text of Stoer and Bulirsch, of Cohen's monograph on wavelet methods and of
DeVore's survey of nonlinear approximation; it follows none of them section by section.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result and a proof route
for a corollary or adaptation, a *Needs:* line, and Checks, which are sanity checks of the key
definitions and theorems. Layer 1 rests on Mathlib and on Rolle's theorem with multiplicities
(RungePhenomenonAndLebesgueConstants §1.1). Layer 2 uses Layer 1 (§§2.3, 2.4) and is otherwise
self-contained. Layer 3 uses Layer 2: §3.2 uses the piecewise polynomial form (§2.1), smoothness
(§2.2), the partition of unity and the dual functionals (§2.4); §3.3 uses §§2.2 and 3.2. Layer 4
rests on Mathlib alone. Layer 5 rests on Mathlib's Hilbert bases and Tau Ceti's dilation and
translation of `Lᵖ`. Layer 6 uses Layer 5. Layer 7 uses Mathlib's unconditional bases and the
discrete Hardy inequalities of ApproximationSpaces (its AS-A02); it is independent of Layers 1–6.
`Suggested.lean` states the headlines that carry a Lean name, each with every conclusion the
README attaches to it; it is not an exhaustive acceptance test, and the other headlines are
targets of the same standing, stated in prose.

## Conventions

- **Divided differences** are taken on nondecreasing nodes `x : Fin (n + 1) → ℝ`. On a block of
  equal nodes the divided difference is a normalized derivative (`iteratedDeriv`), and every
  headline that uses repeated nodes assumes `ContDiffOn` on an open set containing the nodes; the
  definition `dividedDifference` is total and needs no hypothesis.
- **Knots and degree.** A knot sequence is a monotone `t : ℕ → ℝ`. `bSpline t k i` has degree
  `k`, order `k + 1` and knots `t i, …, t (i + k + 1)`; it is right-continuous (value `1` of the
  degree-`0` B-spline on `[t i, t (i + 1))`), and the recurrence uses Mathlib's `x / 0 = 0`, which
  is the source convention that a term with a vanishing denominator is omitted. Sources that index
  by the order `m` read `k = m − 1`.
- **Spline spaces** are spaces of tuples of polynomial pieces (`splineSpace`), so that their
  dimension is a `Module.finrank` and no right end-point convention enters; the function form is
  in prose (§3.2).
- **Interval smoothness.** `C^k` on `[a, b]` is `ContDiffOn` on `Icc a b`, with one-sided
  derivatives `derivWithin` and `iteratedDerivWithin` at the end points. The class `K²[a, b]`
  (`IsK2`) asks `f'` absolutely continuous (Mathlib's `AbsolutelyContinuousOnInterval`) and `f''`
  square integrable; `f''` is the a.e. derivative of `f'` (`deriv` of `derivWithin`).
- **Errors and quasi-norms.** The error of best approximation from a set is `Metric.infDist`.
  Coefficient quasi-norms, which can be infinite, are `ℝ≥0∞`-valued (`coeffNorm`).
- **Wavelets** live in `L²(ℝ)`, Mathlib's `MeasureTheory.Lp ℝ 2 volume` (`L2R`). The atom
  `waveletAtom j k g` is `2^{j/2} g(2^j x − k)`: Tau Ceti's translation `Measure.translateLp`
  by `−k` followed by its normalized dilation `Measure.dilateLp` by `2^{−j}`. The refinement
  equation is written `φ = ∑ hₙ φ(2 · − n)`, so a mask sums to `2` and the Haar mask is
  `h 0 = h 1 = 1`. The Fourier transform is Mathlib's `𝓕` (kernel `e^{−2πixξ}`); decay
  exponents do not depend on the normalization.
- **Bases of Banach spaces** are Mathlib's `UnconditionalSchauderBasis` over `ℝ`, indexed by an
  arbitrary type, with coordinate functionals `coord`.

## Layer 1: divided differences

### 1.1 Definition

- **Divided difference** (`dividedDifference`). `[x₀] f = f(x₀)`; for `n ≥ 1`, if `x₀ = xₙ` the
  value is `f⁽ⁿ⁾(x₀)/n!`, and otherwise it is the difference of the divided differences on
  `x₁, …, xₙ` and on `x₀, …, x_{n−1}`, divided by `xₙ − x₀` [DL, Ch. 4, (7.1) and (c), (g),
  (7.5), p. 120]; [S, Def. 2.49, p. 45, and Thm 2.51, (2.91)–(2.92), p. 47], where the
  definition is a quotient of confluent Vandermonde determinants and the recurrence is a theorem.
  The recursive form is the definition here because it is total and computable from the data.

*Needs:* Mathlib `iteratedDeriv`.

**Checks.**

- One node gives the value (a proved `example` in `Suggested.lean`).
- `dividedDifference_one_eq_dslope`: two nodes give Mathlib's first divided difference `dslope`,
  the slope `(f(x₁) − f(x₀))/(x₁ − x₀)` for distinct nodes and `f'(x₀)` for equal ones (proved).
- Nodes `(0, 0, 1)` and `f(y) = y³`: the value is `1`, the sum of the nodes, the limit of the
  values at the distinct nodes `(0, ε, 1)`.
- Negative control: nodes `(0, 0, 0)` and `f(y) = y²` give `f''(0)/2! = 1`, the coefficient of
  `X²`; a definition without the factorial gives `2`.

### 1.2 Explicit formula and Newton coefficient

- **Explicit formula** (`dividedDifference_eq_sum_nodalWeight`). On distinct nodes,
  `[x₀, …, xₙ] f = ∑ᵢ f(xᵢ) ∏_{j ≠ i} (xᵢ − xⱼ)⁻¹`, with Mathlib's `Lagrange.nodalWeight`
  [DL, Ch. 4, (7.7), p. 121]; [S, Thm 2.50, (2.87), p. 46]. Only injectivity is assumed: the
  recurrence is symmetric on distinct nodes.
- **Leading coefficient** (`dividedDifference_eq_coeff_interpolate`). On distinct nodes the
  divided difference is the coefficient of `Xⁿ` of Mathlib's `Lagrange.interpolate`
  [DL, Ch. 4, (d), p. 120].

*Needs:* 1.1; Mathlib `Lagrange.nodalWeight`, `Lagrange.interpolate`.

**Checks.**

- Nodes `(0, 1, 3)`, `f(y) = y³`: the explicit formula gives `0 − 1/2 + 27/6 = 4`, the sum of
  the nodes.
- Negative control: on the repeated nodes `(0, 0)` with `f(y) = y² + y` the divided difference
  is `f'(0) = 1`, while every `Lagrange.nodalWeight` is `(0 − 0)⁻¹ = 0` and the explicit formula
  gives `0`; injectivity is needed.

### 1.3 Polynomials, mean value and Leibniz's rule

- **Polynomials** (`dividedDifference_polynomial`). On nondecreasing nodes, the `n`-th divided
  difference of a polynomial of degree at most `n` is its coefficient of `Xⁿ`; in particular it
  vanishes on degree below `n` [DL, Ch. 4, (b), (d), p. 120]; [S, Thm 2.51, (2.94), p. 47].
- **Mean value theorem** (`exists_dividedDifference_eq_iteratedDeriv`). If `f` is `C^n` on an
  open set containing `[x₀, xₙ]`, then `[x₀, …, xₙ] f = f⁽ⁿ⁾(ξ)/n!` for some `ξ ∈ [x₀, xₙ]`
  [DL, Ch. 4, (e), (7.4), p. 120]; [S, Thm 2.51, (2.93), p. 47]. Route: for distinct nodes,
  Rolle's theorem with multiplicities (RungePhenomenonAndLebesgueConstants §1.1, all
  multiplicities `1`) applied to `f` minus its Lagrange interpolant, with §1.2; repeated nodes by
  the continuity below, as limits of distinct nodes.
- **Continuity in the nodes** (`continuousOn_dividedDifference`). If `f` is `C^n` on an open set
  `U`, the map `x ↦ [x₀, …, xₙ] f` is continuous on the nondecreasing tuples with entries in `U`
  [DL, Ch. 4, (f), p. 120]. Route: induction on `n`. At a tuple with `x₀ < xₙ` the denominator
  of the recurrence does not vanish nearby, and its two terms are continuous by induction; this
  covers `x₀` and `xₙ` in different components of `U`. A constant tuple `(c, …, c)` has a
  neighbourhood of tuples with entries in an open interval `J ⊆ U` around `c`; on nondecreasing
  tuples with `[x₀, xₙ] ⊆ U` the definition equals the Hermite–Genocchi integral
  `∫_{Δₙ} f⁽ⁿ⁾(∑ sᵢ xᵢ) ds` over the standard simplex (induction on `n` with the recurrence; the
  derivative branch is the case of equal nodes), which is continuous in the nodes and also gives
  the mean value theorem directly. Without `[x₀, xₙ] ⊆ U` the integral formula can fail
  (Checks). The derivative branch of §1.1 is the limit of the distinct-node values by this
  theorem, and Leibniz's rule and the Peano form of §2.3 pass from distinct to repeated nodes
  through it. Off the nondecreasing tuples continuity can fail (Checks).
- **Leibniz's rule** (`dividedDifference_mul`).
  `[x₀, …, xₙ](fg) = ∑_k [x₀, …, x_k] f · [x_k, …, xₙ] g` for `f, g` of class `C^n` near the
  nodes [DL, Ch. 4, (j), (7.10), p. 121]; [SB, (2.4.5.1), p. 117].

*Needs:* 1.1, 1.2; RungePhenomenonAndLebesgueConstants §1.1; Mathlib `ContDiffOn`.

**Checks.**

- `n = 0`: the mean value theorem holds with `ξ = x₀`.
- Nodes `(0, 1)`, `f = g = id`: Leibniz gives `[0] f · [0, 1] g + [0, 1] f · [1] g = 0 + 1`,
  and `[0, 1](y²) = 1`.
- Negative control: `f(y) = |y|` at the nodes `(−1, 0, 1)` has divided difference `1`, while
  Mathlib's second derivative of `|y|` is `0` everywhere (it is junk `0` at the origin); the
  smoothness hypothesis of the mean value theorem is needed.
- Negative control (continuity): the nodes `(0, 1, 0)` are not nondecreasing, and the definition
  takes the derivative branch there because the first and last nodes agree: for `f(y) = y³` it
  gives `f''(0)/2! = 0`, while at the nearby nodes `(0, 1, ε)` the recurrence gives
  `([1, ε] f − [0, 1] f)/ε = 1 + ε → 1`, the sum of the nodes.
- Nodes `(0, ε, 1)`, `f(y) = y³`: the value `1 + ε` tends to `1`, the value at `(0, 0, 1)`
  (§1.1), as continuity requires.
- Negative control (route): `U = (−1, 1) ∪ (2, 4)`, `f` the indicator of `[3/2, ∞)`, smooth on
  `U`, and the nodes `(0, 3)`: the divided difference is `1/3`, while Mathlib's derivative of `f`
  is `0` everywhere (junk `0` at `3/2`), so the Hermite–Genocchi integral is `0`; continuity at
  `(0, 3)` comes from the recurrence, since `[0, 3] ⊄ U`.

## Layer 2: B-splines

### 2.1 The recurrence and the polynomial pieces

- **B-spline** (`bSpline`). The normalized B-spline of degree `k` with knots
  `t i, …, t (i + k + 1)`, by the Cox–de Boor recurrence: `N_{i,k+1}(x)` is the sum of
  `(x − tᵢ)/(t_{i+k+1} − tᵢ) · N_{i,k}(x)` and
  `(t_{i+k+2} − x)/(t_{i+k+2} − t_{i+1}) · N_{i+1,k}(x)` [S, Thm 4.15, (4.22), p. 120];
  [DL, Ch. 5, (2.8), p. 139]; [SB, (2.4.5.3), p. 119]. The definition by divided differences
  [S, Def. 4.12, p. 118, and (4.29)–(4.30), p. 124]; [DL, Ch. 5, (2.1) and (2.7), pp. 137–139]
  is a theorem here (§2.3).
- **Polynomial pieces** (`bSplinePoly`, `bSpline_eq_eval_bSplinePoly`). The same recurrence with
  polynomial coefficients gives a polynomial of degree at most `k` that agrees with `bSpline t k i`
  on the knot interval `[t l, t (l + 1))`. Route: induction on `k`, using monotonicity for the
  degree-`0` case.

*Needs:* Mathlib polynomials.

**Checks.**

- On the knots `0, 1, 2` the degree-`1` B-spline is the hat function, with value `1/2` at `1/2`
  (a proved `example` in `Suggested.lean`).
- Uniform knots `0, 1, 2, …` at `x = 3.5`: the cubic B-splines with indices `0, …, 3` take the
  values `1/48, 23/48, 23/48, 1/48` [SB, p. 120].
- Negative control: dropping the convention `x / 0 = 0` (reading a vanishing denominator as
  making the term undefined) leaves the B-spline on the knots `0, 0, 1` undefined, while the
  recurrence gives `1 − x` on `[0, 1)`.

### 2.2 Support, positivity and smoothness

- **Support** (`bSpline_nonneg_and_eq_zero`). `bSpline t k i` is nonnegative and vanishes outside
  `[t i, t (i + k + 1))` [S, Thm 4.17, (4.25), pp. 121–122]; [SB, (2.4.4.5)(a), p. 113].
- **Positivity** (`bSpline_pos`). It is positive on the open interval `(t i, t (i + k + 1))`
  [S, Thm 4.17, (4.24), p. 121]; [SB, (2.4.4.5)(b), p. 113].
- **Smoothness** (`contDiffAt_bSpline`). At a point that occurs `μ ≤ k` times among the knots
  `t i, …, t (i + k + 1)` the B-spline is of class `C^{k−μ}`; at a point that is not one of these
  knots (`μ = 0`) the statement gives `C^k` [S, Thm 4.14, (4.21), pp. 119–120]; [SB, p. 113]. At
  multiplicity `μ = k + 1` it may jump. Near a point that is not a knot the B-spline is a single
  polynomial piece (§2.1), hence smooth of every order.

*Needs:* 2.1; Mathlib `ContDiffAt`.

**Checks.**

- On the knots `0, 0, 0, 1, 2` (degree `3`, `i = 0`) the multiplicity of `0` is `3`, so the
  B-spline is continuous at `0` and not `C¹` there: its piece on `[0, 1)` is
  `7x³/4 − 9x²/2 + 3x`, with right derivative `3` at `0` and left derivative `0`.
- Negative control: on the knots `0, 1, 1` (degree `1`) the point `1` has multiplicity `2 > k`,
  and the B-spline jumps from `1` to `0` there; the hypothesis `μ ≤ k` is needed.
- On the knots `0, 0, 0, 1, 2, 2, 3, 4, 4, 4, 4, 5`, degree `3`, `i = 4` (knots `2, 2, 3, 4, 4`):
  the point `2` has multiplicity `2`, the piece on `[2, 3)` is `(x − 2)²(7 − 2x)/2`, with value
  and first derivative `0` at `2`, matching the zero piece on the left, and second derivative `3`:
  `C¹` and not `C²`; the values at `5/2, 3, 7/2` are `1/4, 1/2, 1/4`. The same knots, all degrees
  `0` to `3` and every B-spline, give contact of order at least `k − μ` at every knot (rational
  arithmetic).

### 2.3 Divided differences, derivative and Peano kernel

- **B-spline as a divided difference** (`bSpline_eq_dividedDifference`). At a point `x` that is
  not one of its knots, `bSpline t k i x = (t_{i+k+1} − tᵢ) [tᵢ, …, t_{i+k+1}] (· − x)₊^k`, the
  divided difference acting on the knot variable [S, Def. 4.12, p. 118, (4.29), p. 124, and
  Thm 4.15, p. 120]; [DL, Ch. 5, (2.1), p. 137, and (2.7), p. 139]. The truncated power of degree
  `0` is the indicator of `y > x`.
- **Derivative** (`hasDerivAt_bSpline`). Away from the knots,
  `N'_{i,k+1} = (k + 1)(N_{i,k}/(t_{i+k+1} − tᵢ) − N_{i+1,k}/(t_{i+k+2} − t_{i+1}))`
  [S, Thm 4.16, (4.23), p. 121]; [DL, Ch. 5, (2.9), p. 139].
- **Peano kernel** (`dividedDifference_eq_integral_bSpline`). For `f` of class `C^{n+1}` near
  `[tᵢ, t_{i+n+1}]` and `tᵢ < t_{i+n+1}`,
  `[tᵢ, …, t_{i+n+1}] f = ∫ f^{(n+1)} N_{i,n} / (n! (t_{i+n+1} − tᵢ))`
  [DL, Ch. 4, (7.16), p. 123, with M of Ch. 5, (2.1), p. 137, and (2.7), p. 139].

*Needs:* Layer 1, §§2.1–2.2; Mathlib `HasDerivAt` and the interval integral.

**Checks.**

- Exact check (rational arithmetic) of the recurrence against the divided-difference formula on
  the knot sequence of §2.2, all degrees `0` to `3`, at the points `p/7`, `−3 ≤ p < 40`, that
  are not knots: the difference is `0`.
- Peano kernel on the knots `(0, 1, 3)`, `f(y) = y³`: the divided difference is `4` and
  `∫ 6y N(y) dy / (1! · 3) = 6 · 2 / 3 = 4`. With `f(y) = eʸ sin 3y`, on the knots
  `(0, 1/2, 1/2, 2)` both sides are `−0.194378024398`, and on `(0, 1, 2, 3, 5)` both are
  `−0.277594441350`.
- Negative control: the truncated power `max(y − x, 0)^k` in place of the indicator form gives
  `1` for every `y` at `k = 0`, so its divided difference is `0` and the degree-`0` B-spline
  would vanish identically.

### 2.4 Partition of unity, Marsden's identity and dual functionals

- **Partition of unity** (`sum_bSpline_eq_one`). For `x ∈ [t k, t n)`,
  `∑_{i < n} bSpline t k i x = 1` [S, Thm 4.20, (4.32), p. 125]; [DL, Ch. 5, (3.4), p. 141].
- **Marsden's identity** (`marsden_identity`). For `x ∈ [t k, t n)` and every `y`,
  `(y − x)^k = ∑_{i < n} ψ_{i,k}(y) N_{i,k}(x)` with
  `ψ_{i,k}(y) = (y − t_{i+1}) ⋯ (y − t_{i+k})` [S, Thm 4.21, p. 125]; [DL, Ch. 5, (3.6),
  p. 141].
- **Dual functionals** (`deBoorFix`, `deBoorFix_bSpline`). The de Boor–Fix functional
  `λᵢ f = (1/k!) ∑_{ν ≤ k} (−1)^ν ψ_{i,k}^{(k−ν)}(ξ) f^{(ν)}(ξ)` at a non-knot point
  `ξ ∈ (tᵢ, t_{i+k+1})` satisfies `λᵢ N_{j,k} = δᵢⱼ` [DL, Ch. 5, (3.9) and Thm 3.2, p. 142].
  Route: on the knot interval of `ξ` the B-splines are polynomials, Marsden's identity expands
  `(y − x)^k` in them, and the functional applied to `x ↦ (y − x)^k` is `ψ_{i,k}(y)`; compare
  coefficients [DL, Ch. 5, (3.10), p. 143].

*Needs:* §§2.1–2.3.

**Checks.**

- In degree `0` the functional is evaluation at `ξ` (a proved `example` in `Suggested.lean`).
- Marsden in degree `1` on the knots `0, 1, 2, …` at `x = 3/2`: `N_{0,1} = N_{1,1} = 1/2` there,
  and `(y − 1)/2 + (y − 2)/2 = y − 3/2`.
- de Boor–Fix in degree `1` on the knots `0, 1, 2, …` at `ξ = 1/2`: `ψ_{0,1}(y) = y − 1`, so
  `λ₀ f = f(1/2) + f'(1/2)/2`, which is `1/2 + 1/2 = 1` on the hat `N_{0,1}` and `0` on
  `N_{1,1}`. The same duality holds exactly for degrees `0` to `3` on the knots of §2.2.
- Negative control: the partition of unity fails on `[t 0, t k)` for `k ≥ 1`: on the knots
  `0, 1, 2, …` the cubic B-splines sum to `x³/6` at `x ∈ [0, 1)`.

## Layer 3: spline spaces

### 3.1 Spline spaces and their dimension

- **Spline space** (`splineSpace`). For breakpoints `x₀, …, x_{K+1}`, degree `n` and
  multiplicities `mᵢ ≤ n + 1` of the interior breakpoints, the tuples of `K + 1` polynomials of
  degree at most `n` such that consecutive pieces agree at `x_{i+1}` to order `n − mᵢ`, that is,
  `(X − x_{i+1})^{n+1−mᵢ}` divides their difference [S, Def. 4.1, p. 108]; `piece` is the
  linear projection of a tuple to its `j`-th piece.
- **Dimension** (`finrank_splineSpace`). `dim = n + 1 + ∑ mᵢ` [S, Thm 4.4, p. 110]. Route: each
  breakpoint adds the `mᵢ` free coefficients of the quotient. The breakpoints need not be
  distinct for the count.

*Needs:* Mathlib `Polynomial.degreeLE`, `Ideal.span`, `Module.finrank`.

**Checks.**

- `K = 0`: the polynomials of degree at most `n`, of dimension `n + 1`.
- Cubic, three simple interior breakpoints: dimension `7`; with multiplicities `(1, 2, 4)`:
  `11`; numerical rank of the jet constraints agrees in five cases (degrees `0` to `3`).
- Dyadic splines of order `r` on the level-`k` dyadic partition of `[0, 1]`
  (ClassicalApproximationSpaces, its CA-E02): `n = r − 1`, `K = 2^k − 1`, all `mᵢ = 1`, of
  dimension `2^k + r − 1`.
- Negative control: multiplicity `n + 2` imposes no condition (the exponent `n + 1 − mᵢ` is
  truncated to `0`), so the dimension is `n + 1` per breakpoint and not `n + 2`; the hypothesis
  `mᵢ ≤ n + 1` is needed.

### 3.2 The Curry–Schoenberg theorem

- **Extended partition** (`IsExtendedPartition`). A monotone knot sequence with `n + 1` knots at
  or left of `x₀`, each interior breakpoint `x_{i+1}` repeated `mᵢ` times, and the knots from
  index `n + 1 + ∑ mᵢ` on at or right of `x_{K+1}` [S, Def. 4.8, p. 116].
- **Curry–Schoenberg** (`pieceKnot`, `bSplinePieces`, `curry_schoenberg`). The polynomial pieces
  of the `n + 1 + ∑ mᵢ` B-splines `N_{j,n}`, `j < n + 1 + ∑ mᵢ`, lie in the spline space, are
  linearly independent and span it [S, Thm 4.9, p. 116, and Cor. 4.10, (4.14)–(4.15), p. 117];
  [DL, Ch. 5, Thm 3.1, p. 141]; [SB, (2.4.4.6), p. 115]. Route: membership by §§2.1–2.2,
  independence by the dual functionals of §2.4 [DL, Ch. 5, p. 142] or by the zero count of
  [DL, Ch. 5, pp. 160–161], and the dimension of §3.1.
- **Function form** (no Lean name). On `[a, b]`, the B-splines restricted to `[a, b]` are a basis
  of the splines as functions, nonnegative and summing to `1`, when the last knot exceeds `b`; if
  all right boundary knots equal `b`, the value of the last B-spline at `b` is replaced by its
  left limit [S, Cor. 4.10, p. 117]. Route: `curry_schoenberg` and `sum_bSpline_eq_one`.

*Needs:* §§2.1, 2.2, 2.4, 3.1; Mathlib `LinearIndependent`, `Submodule.span`.

**Checks.**

- Cubic, breakpoints `0 < 1 < 2 < 3`, multiplicities `(1, 2)`, boundary knots `−1, −1/2, −1/5, 0`
  and `3, 7/2, 4, 5`: the seven B-splines restricted to `[0, 3]` have numerical rank `7` and sum
  to `1` to `2 · 10⁻¹⁶`.
- Negative control: with the right boundary knots all equal to `b = 3`, the right-continuous
  B-splines all vanish at `b`, while their left limits sum to `1`; the piece form is unaffected.

### 3.3 The Schoenberg–Whitney theorem

- **Schoenberg–Whitney** (`det_bSpline_collocation_ne_zero_iff`). For a monotone knot sequence
  and sites `τ₀ < ⋯ < τ_{N−1}`, the collocation matrix `(N_{j,k}(τ_r))` is invertible if and only
  if `N_{r,k}(τ_r) ≠ 0` for every `r` [DL, Ch. 5, Thm 9.1, p. 161]; [S, Thm 4.61,
  (4.131)–(4.132), p. 165]; [SB, (2.4.5.7), p. 121]. The source hypothesis `t_r < t_{r+k+1}` is
  not needed: a vanishing B-spline makes both sides false.
- **Interpolation** (no Lean name). Under this condition, for all data there is exactly one
  spline `∑ c_j N_{j,k}` with prescribed values at the sites [S, Cor. 4.62, p. 166]. Route: the
  matrix is invertible.

*Needs:* §§2.2, 3.2; Mathlib `Matrix.det`.

**Checks.**

- `N = 0`: the empty determinant is `1`, and the condition is vacuous.
- Knots `0, 1, 2, 3`, degree `1` (hats on `[0, 2]` and `[1, 3]`): the sites `(1/2, 5/2)` give
  the diagonal matrix with entries `1/2` and determinant `1/4`; the sites `(5/2, 11/4)` give
  `N_{0,1}(5/2) = 0`, and the rows `(0, 1/2)`, `(0, 1/4)` have determinant `0`. Rational
  determinants on random configurations of degrees `0` to `3`, with and without vanishing
  B-splines, agree with the criterion in every case.
- Negative control: with two equal sites (`τ` not strictly increasing) the determinant vanishes
  while the diagonal condition can hold: knots `0, 1, 2, 3`, degree `1`, `τ = (3/2, 3/2)`, both
  B-splines equal `1/2` there and the matrix has two equal rows.

## Layer 4: cubic splines

### 4.1 Interpolating cubic splines and end conditions

- **Cubic spline** (`IsCubicSpline`). A function of class `C²` on `[x₀, xₙ]` that is a cubic
  polynomial on each `[xᵢ, x_{i+1}]` [SB, (2.4.1.1), p. 98].
- **The class K²** (`IsK2`, `bendingEnergy`). `f'` absolutely continuous and `f''` square
  integrable on `[a, b]`, and the energy `∫_a^b f''²` [SB, (2.4.1.3), p. 98].
- **End conditions** (`EndCondition`, `EndCondition.Holds`). Natural `s''(a) = s''(b) = 0`;
  periodic `s'(a) = s'(b)`, `s''(a) = s''(b)`; complete `s'(a) = α`, `s'(b) = β`
  [SB, (2.4.1.2), p. 98].
- **Existence and uniqueness** (`existsUnique_cubicSpline`). For `n ≥ 1` and every end
  condition (periodic with `y₀ = yₙ`) there is an interpolating cubic spline, unique on
  `[x₀, xₙ]` [SB, (2.4.2.13), p. 105, for existence; (2.4.1.5), p. 100, for uniqueness].

*Needs:* Mathlib `ContDiffOn`, `derivWithin`, `iteratedDerivWithin`,
`AbsolutelyContinuousOnInterval`.

**Checks.**

- `n = 1`, natural: the line through the two data points. `n = 1`, periodic with `y₀ = y₁`: the
  constant.
- Negative control: `n = 0` with the complete condition `s'(a) = 1` has no solution, since a
  one-sided derivative on the one-point interval is `0`; the hypothesis `n ≥ 1` is needed.

### 4.2 Holladay's identity and minimum curvature

- **Holladay's identity** (`bendingEnergy_sub_cubicSpline`). For `f ∈ K²` and a cubic spline `s`
  interpolating `f` at the breakpoints,
  `∫ (f'' − s'')² = ∫ f''² − ∫ s''² − 2[(f' − s') s'']_a^b` [SB, (2.4.1.4), p. 99, whose sum over
  the pieces vanishes under interpolation]. Route: integrate by parts twice on each piece.
- **Minimum curvature** (`bendingEnergy_cubicSpline_le`). If `s` is natural, or periodic with
  `f'(a) = f'(b)`, or complete with the slopes of `f`, then
  `∫ (f'' − s'')² = ∫ f''² − ∫ s''²`, so `∫ s''² ≤ ∫ f''²`, with equality only for `f = s` on
  `[a, b]` [SB, (2.4.1.5), p. 100]; [DL, Ch. 5, Thm 6.1, p. 152, natural case]. In the natural
  case there is no condition on `f`: the natural spline minimizes the energy among all
  interpolants in `K²`.

*Needs:* 4.1; Mathlib `AbsolutelyContinuousOnInterval` and the interval integral.

**Checks.**

- `f(y) = eʸ sin 3y` on six equispaced points of `[0, 2]`: the natural and the complete
  interpolants satisfy the identity to `10⁻¹²` with vanishing boundary term; on the breakpoints
  `0, 0.3, 0.7, 1.2, 2` the not-a-knot interpolant satisfies it with the boundary term
  `[(f' − s') s'']_a^b = 297.8` (both sides `208.97`).
- Periodic, `f = sin y + (3/10) cos³ 2y + (1/5) sin 3y` on seven points of `[0, 2π]`: both sides
  `33.2519`.
- Negative control: periodic spline and `f'(a) ≠ f'(b)` (`f = sin y + y(y − 2π)/10`): the left
  side is `2.62` and `∫ f''² − ∫ s''²` is `−2.10`; the slope hypothesis is needed.
- Energies of interpolants of `eʸ sin 3y`: natural `1218.1 ≤` complete `1757.7 ≤ f` `1764.8`.

### 4.3 Error of complete spline interpolation

- **Constant two** (`completeSpline_error_le_two`). For `f ∈ C⁴[a, b]` with `|f⁽⁴⁾| ≤ L`, `h` at
  least every step and `h ≤ K (x_{i+1} − xᵢ)`, the complete interpolant satisfies
  `|f^{(k)} − s^{(k)}| ≤ 2 L h^{4−k}` for `k ≤ 2` on `[a, b]` and `|f''' − s'''| ≤ 2 K L h` inside
  each piece [SB, (2.4.3.3), p. 109, after (2.4.3.2), p. 107]. The mesh ratio `K` enters only the
  third-derivative bound, as in SB's theorem, which bounds the cases `k ≤ 2` by constants
  `c_k ≤ 2` independent of the partition and puts the factor `K` only in the case `k = 3`.
- **Constants of Hall and Meyer** (`hallMeyerConst`, `completeSpline_error_le_hallMeyer`). The
  same with `c₀ = 5/384`, `c₁ = 1/24`, `c₂ = 3/8` for `k ≤ 2` and `(K + K⁻¹)/2 · L h` for the
  third derivative [Hall–Meyer, as reported in SB, p. 109, footnote 6].
- **Sharpness** (`hallMeyerConst_sharp`). `c₀` and `c₁` are optimal: for every `c` below them
  there are a unit mesh and `f` with `|f⁽⁴⁾| ≤ 1` whose error exceeds `c`
  [SB, p. 109, footnote 6]. Route: `f⁽⁴⁾` alternating `±1` on the unit intervals, smoothed near
  the breakpoints, at the middle of a long mesh.
- **Convergence** (no Lean name). Hence `s, s', s''` converge uniformly to `f, f', f''` as the
  mesh tends to `0`, and `s'''` converges for meshes with bounded `K`. Route: the bounds.

*Needs:* 4.1.

**Checks.**

- `f(y) = y⁴` (`L = 24`) on uniform meshes with 4, 10 and 40 steps: the ratios of the errors to
  `L h^{4−k}` are `0.0026, 0.0080, 0.0833, 0.5`, below `5/384, 1/24, 3/8` and `(K + K⁻¹)/2 = 1`.
- `f(y) = y⁴` on the mesh `0, 1/10, 1` (`h = 9/10`, `K = 9`): the ratios are `0.0029`,
  `0.0087`, `85/972 = 0.0874` for `k ≤ 2` and `19/18` for the third derivative, below
  `5/384, 1/24, 3/8` and `(K + K⁻¹)/2 = 41/9`.
- Sharpness: with `f⁽⁴⁾ = ±1` alternating on 160 unit intervals, `384 · |f − s|` and
  `24 · |f' − s'|` at the middle reach `5.0000` and `1.0000`.
- Negative control: `n = 0` with `h < 0` makes the right side negative for `k = 1`; the
  hypothesis `n ≥ 1` is needed.

## Layer 5: multiresolution analysis

### 5.1 Orthonormal multiresolution analyses

- **Atoms** (`L2R`, `waveletAtom`). `g_{j,k} = 2^{j/2} g(2^j · − k)` in `L²(ℝ)`.
- **Multiresolution analysis** (`IsOrthonormalMRA`). Closed nested subspaces V_j with dense
  union, trivial intersection and `f ∈ V_j ⇔ f(2·) ∈ V_{j+1}`, and `φ` whose integer translates
  are an orthonormal basis of `V₀` [C, Def. 2.2.1, p. 46, with Riesz bases; the orthonormal case
  §2.6, p. 75]; [D98, §7.2, pp. 109–111]. A Riesz basis of translates can be orthonormalized
  [C, §2.2, p. 53]; the orthonormal form is the one used here.

*Needs:* Mathlib `MeasureTheory.Lp`, `Orthonormal`, `Submodule.topologicalClosure`; Tau Ceti
`Measure.dilateLp`, `Measure.translateLp`.

**Checks.**

- The Haar analysis: V_j the `L²` functions constant on the dyadic intervals of length
  `2^{−j}`, `φ` the indicator of `[0, 1)`.
- `waveletAtom 0 0 g = g`, and `waveletAtom 1 0` maps the indicator of `[0, 1)` to `√2` times the
  indicator of `[0, 1/2)`.
- Negative control: the indicator of `[0, 2)` has translates that are not orthogonal
  (`⟨φ, φ(· − 1)⟩ = 1`).

### 5.2 The refinement mask

- **Refinement mask** (`exists_refinementMask`). `φ = ∑ hₙ φ(2 · − n)` in `L²` with
  `∑ₙ hₙ h_{n+2k} = 2 δ_{k,0}` [C, (2.6.5)–(2.6.7) and Lemma 2.6.1, p. 75, proof p. 76].
  Route: `φ ∈ V₀ ⊆ V₁` and the orthonormal basis `φ_{1,n}` of `V₁`.
- **Finite mask** (`exists_finite_refinementMask`). If `φ` has compact support, only finitely
  many `hₙ` are nonzero [D98, p. 110]. Route: `hₙ = √2 ⟨φ, φ_{1,n}⟩` vanishes when the supports
  are disjoint.

*Needs:* 5.1; Mathlib `HasSum`.

**Checks.**

- Haar: `h₀ = h₁ = 1`, `∑ hₙ² = 2`, `h₀h₂ + h₁h₃ = 0`.
- Negative control: the normalization `φ = ∑ hₙ φ_{1,n}` (without `√2`) gives the Haar mask
  `1/√2` with `∑ hₙ = √2`, not `2`.

### 5.3 The wavelet

- **Mother wavelet** (`motherWavelet`, `orthonormal_motherWavelet`). With
  `ψ = ∑ (−1)ⁿ h_{1−n} φ(2 · − n)`, the translates `ψ(· − k)` are an orthonormal basis of the
  orthogonal complement of `V₀` in `V₁` [C, Thm 2.6.1, p. 77]; [D98, p. 110].

*Needs:* §§5.1–5.2.

**Checks.**

- Haar: `ψ = 1` on `[0, 1/2)` and `−1` on `[1/2, 1)`, of norm `1`.
- Negative control: without the sign, `∑ h_{1−n} φ(2 · − n)` is `φ` itself for Haar, which is
  not orthogonal to `V₀`.

### 5.4 Wavelet bases

- **Wavelet basis** (`exists_hilbertBasis_wavelet`). `{ψ_{j,k}}_{j,k ∈ ℤ}` is a Hilbert basis of
  `L²(ℝ)` [C, pp. 78–79]; [D98, p. 111].
- **Level-j₀ basis** (`exists_hilbertBasis_scaling_wavelet`). For each `j₀`,
  `{φ_{j₀,k}}_k ∪ {ψ_{j,k}}_{j ≥ j₀, k}` is a Hilbert basis of `L²(ℝ)` [C, p. 79].
  Route: `V_{j₀} ⊕ ⨁_{j ≥ j₀} W_j = L²` from density and nestedness.

*Needs:* §§5.1–5.3; Mathlib `HilbertBasis`.

**Checks.**

- Haar at `j₀ = 0`: the members of the system supported in `[0, 1]` are `φ` and the `ψ_{j,k}`,
  `j ≥ 0`, `0 ≤ k < 2^j`, the `L²`-normalized Haar basis of the interval of BanachSpaceTheory
  §3.5 (at `p = 2`).
- Negative control: the family `{ψ_{j,k}}_{j ≥ 0, k}` alone is not complete: it is orthogonal to
  `φ`.

## Layer 6: Daubechies wavelets

### 6.1 Daubechies masks

- **Daubechies mask** (`IsDaubechiesMask`). A real mask supported in `[0, 2N − 1]`, summing to
  `2`, with the orthogonality relations, whose symbol `∑ hₙ zⁿ` is divisible by `(1 + z)^N`.
- **Existence** (`exists_isDaubechiesMask`). For every `N ≥ 1` a Daubechies mask exists
  [C, (2.10.17)–(2.10.21) and Lemma 2.10.3, p. 105, with the factorization (2.10.24), p. 106].
  Route: `|m(ω)|² = cos^{2N}(ω/2) P_N(sin²(ω/2))` with `P_N(y) = ∑_{k<N} C(N−1+k, k) yᵏ`, and the
  spectral factorization of P_N by Riesz's lemma.

*Needs:* Mathlib polynomial divisibility and the fundamental theorem of algebra (for the spectral
factorization).

**Checks.**

- `N = 2`: `h = (1 + √3, 3 + √3, 3 − √3, 1 − √3)/4 ≈ (0.683, 1.183, 0.317, −0.183)`, up to
  reversal; spectral factorization for `N = 1, …, 4` gives sum `2`, the orthogonality
  relations to `10⁻¹²` and exactly `N` roots at `z = −1`.
- Negative control: the Haar mask is not a Daubechies mask of order `2`: its symbol `1 + z` is
  not divisible by `(1 + z)²`.

### 6.2 The scaling function and the wavelet

- **Scaling function** (`exists_daubechiesScaling`). A Daubechies mask has a refinable `φ` with
  `∫ φ = 1`, supported in `[0, 2N − 1]`, that is the scaling function of an orthonormal
  multiresolution analysis [C, p. 106, and p. 84 for the support of a finite mask]. Route:
  Cohen's criterion, since `|m(ω)|² > 0` for `|ω| < π`.
- **Support and vanishing moments** (`daubechiesWavelet_support_moments`). For a Daubechies mask
  `h` of order `N` and any `φ ∈ L²(ℝ)` vanishing outside `[0, 2N − 1]`, the function
  `ψ = ∑ (−1)ⁿ h_{1−n} φ(2 · − n)` of §5.3 is supported in `[1 − N, N]` and `∫ xᵠ ψ = 0` for
  `q < N` [C, (2.8.19), p. 93]; neither refinability nor `∫ φ = 1` is used. Route: the support
  from `n ∈ [2 − 2N, 1]`, which the sources do not print; for the moments, divisibility by
  `(1 + z)^N` gives `∑ (−1)ⁿ h_{1−n} nˡ = 0` for `l < N`, and `∫ xᵠ φ(2x − n) dx` is a
  polynomial of degree `q` in `n`.

*Needs:* §§5.1–5.3, 6.1.

**Checks.**

- `N = 2, 3` by the cascade algorithm (step `2^{−11}`): `∫ φ = 1`, `‖φ‖ = 1`, translates
  orthogonal to `2 · 10⁻⁶`, `ψ` supported in `[−1, 2]` and `[−2, 3]`, moments `0` for `q < N`.
- Negative control: the `N`-th moment does not vanish: `−0.2165` for `N = 2` (the mask of §6.1
  as printed; `0.2165` for its reversal), `−0.2965` for `N = 3`.

### 6.3 Smoothness

- **Fourier decay** (`daubechiesScaling_fourier_decay`). Let `φ ∈ L²(ℝ)` be refinable for a
  Daubechies mask of order `N`, with `∫ φ = 1`. Then `|φ̂(ω)| ≤ C (1 + |ω|)^{−s}` for every
  `s < N(1 − ½ log₂ 3)`, at each `N ≥ 1` [C, (2.10.27), p. 106, from Thm 2.10.1, (2.10.14),
  p. 104, which is stated for the whole family with no restriction on `N`, with Def. 2.7.1,
  (2.7.5), p. 84]. Route: `∫ φ = 1`
  makes `φ` integrable (the integral is `0` otherwise), so `φ̂` is continuous and refinability
  forces `φ̂(ω) = ∏ₖ m(2⁻ᵏω)` with `φ̂(0) = 1`; every Daubechies mask of order `N` has the same
  `|m|²` (§6.1, by Bezout's theorem [C, (2.10.2)–(2.10.3), p. 99]), so Cohen's estimate for his
  spectral factor holds for all of them.
- **Hölder continuity** (`daubechiesScaling_holderWith`). For `0 < μ < 1` and
  `μ + 1 < N(1 − ½ log₂ 3)`, `φ` agrees a.e. with a Hölder continuous function of exponent `μ`
  [C, p. 84, (2.7.7)–(2.7.8)]. Route: integrability of `(1 + |ω|)^μ φ̂`.

*Needs:* 6.2; Mathlib `𝓕`, `HolderWith`.

**Checks.**

- `N(1 − ½ log₂ 3)` is `0.2075, 0.4150, 0.6226, 0.8301, 1.0376, 1.2451` for `N = 1, …, 6`; the
  first Hölder exponents covered are at `N = 5` (below `0.0376`).
- `N = 1` (Haar): `φ̂` decays like `|ω|^{−1}` and `φ` is discontinuous; the bound `s < 0.2075` is
  consistent with this, and `μ + 1 < 0.2075` excludes every Hölder exponent.
- Negative control: the flatness order `N` is not a decay exponent. At `N = 2`, decay of order
  `2 − ε` would make `φ` Hölder of every exponent below `1` by (2.7.8), while its Hölder exponent
  is about `0.55` [C, p. 107].

### 6.4 The Haar case

- **Haar mask** (`isDaubechiesMask_one_iff`). The only Daubechies mask of order `1` is
  `h₀ = h₁ = 1`. Route: `h₀ + h₁ = 2`, `h₀² + h₁² = 2`.
- **Haar function** (`daubechiesScaling_one_eq_indicator`). A function `φ ∈ L²(ℝ)` with
  `φ = φ(2·) + φ(2 · − 1)` and `∫ φ = 1` is the indicator of `[0, 1)` a.e. Route: as in §6.3,
  `φ̂ = ∏ₖ m(2⁻ᵏ ·)`, which is the transform of the indicator.

*Needs:* §§6.1–6.3.

**Checks.**

- The indicator of `[0, 1)` satisfies `φ = φ(2·) + φ(2 · − 1)`.
- Negative control: without `∫ φ = 1` the multiples `c · 1_{[0,1)}` are solutions too.

## Layer 7: n-term approximation from an unconditional basis

### 7.1 Setting

- **Temlyakov's property** (`IsTemlyakov`). For an unconditional basis `(e_λ)` of a Banach space,
  `‖∑_{λ ∈ Λ} a_λ e_λ‖ ≤ C₂ M (#Λ)^{1/p}` when `|a_λ| ≤ M`, and `≥ C₁ M (#Λ)^{1/p}` when
  `|a_λ| ≥ M` [D98, Lemma 1, (7.33)–(7.34), p. 115, proved there for wavelets in `Lᵖ(ℝ)`];
  [C, (4.3.14), p. 257].
- **n-term sets** (`nTermSet`, `nTermError`, `coeffNorm`). `Σ_N`, the sums of at most `N` basis
  terms; `σ_N(f) = dist(f, Σ_N)`; `‖f‖_{ℓ_τ} = (∑ |c_λ(f)|^τ)^{1/τ}` [D98, (7.30)–(7.31),
  p. 115].

*Needs:* Mathlib `UnconditionalSchauderBasis`, `Metric.infDist`.

**Checks.**

- The unit-vector basis of `ℓᵖ` (BanachSpaceTheory §3.4) has the property with `C₁ = C₂ = 1`.
- An orthonormal basis of a Hilbert space has it with `p = 2`, `C₁ = C₂ = 1`.
- Negative control: the unit-vector basis of `ℓᵖ` does not have the property for `p' ≠ p`; at
  `#Λ = 100` the norm of `∑ e_λ` is `100^{1/p}`.

### 7.2 Jackson's and Bernstein's inequalities

- **Jackson** (`nTermError_le_coeffNorm`). For `0 < τ < p` and `α = 1/τ − 1/p`,
  `σ_N(f) ≤ C N^{−α} ‖f‖_{ℓ_τ}`, `N ≥ 1` [D98, Thm 5, p. 116, with the weak space wℓ_τ, which
  contains `ℓ_τ`]; [C, Thm 4.3.2, (4.3.21), p. 258]; both sources state it for wavelet bases of
  `Lᵖ`, through Temlyakov's property. Route: dyadic blocks of the decreasing rearrangement and
  the upper Temlyakov bound.
- **Bernstein** (`coeffNorm_le_of_mem_nTermSet`). For `g ∈ Σ_N`, `‖g‖_{ℓ_τ} ≤ C N^α ‖g‖`
  [D98, Thm 6, p. 117]; [C, Thm 4.3.2, (4.3.22), p. 258]. Route: the uniformly bounded
  coordinate projections of an unconditional basis (Mathlib's
  `UnconditionalSchauderBasis.exists_norm_proj_le`) and the lower Temlyakov bound give
  `c*_k ≤ C k^{−1/p} ‖g‖`, summed over `k ≤ N`.

*Needs:* 7.1; Mathlib `UnconditionalSchauderBasis.exists_norm_proj_le`.

**Checks.**

- `ℓ³` with the decreasing coefficients `c_k = k^{−1/τ}(1 + ln k)^{−2/τ}`, `k ≥ 1`:
  `σ_N N^α/‖c‖_τ` is `0.0106, 0.1066, 0.3826` (`τ = 1/2, 1, 2`) at `N = 1` and decreases, for
  `τ = 2` through `0.2121, 0.1389, 0.1033` at `N = 10, 100, 1000`.
- Bernstein in `ℓ³` with `N` equal coefficients: `‖g‖_{ℓ_τ}/(N^α ‖g‖) = 1` exactly.
- Negative control: with the Hilbert exponent `1/τ − 1/2` in place of `α`, Bernstein's
  inequality fails in `ℓ³`: for `N` equal coefficients the ratio is `N^{1/2 − 1/3} → ∞`.

### 7.3 Thresholding and the lower estimate

- **Thresholding** (`norm_sub_threshold_le`). Keeping the `N` largest coefficients is near-best:
  `‖f − ∑_{Λ} c_λ(f) e_λ‖ ≤ C σ_N(f)` when `Λ` holds `N` largest `|c_λ(f)|` [C, Thm 4.3.1,
  p. 257, after Temlyakov]. Route: [C, pp. 257–258], with Mathlib's projection bound.
- **Lower estimate** (`coeff_le_nTermError`). If `2N` coefficients of `f` have modulus at least
  `M`, then `N^{1/p} M ≤ C σ_N(f)`; in particular `N^{1/p} c*_{2N}(f) ≤ C σ_N(f)` for the
  decreasing rearrangement `c*`. Route: any `g ∈ Σ_N` misses `N` of these `2N` coefficients;
  project `f − g` on them and apply the lower Temlyakov bound.

*Needs:* §§7.1–7.2.

**Checks.**

- `N = 0`: thresholding gives `‖f‖ ≤ C ‖f‖`.
- `ℓ³` sequence of §7.2: `N^{1/3} c*_{2N}/σ_N` is `0.28, 0.30, 0.33` (`τ = 1/2`) at
  `N = 10, 100, 1000`, bounded.

### 7.4 The coefficient spaces as approximation spaces

- **Characterization** (`coeffNorm_equiv_dyadic`). For `0 < τ < p`, `‖f‖_{ℓ_τ}` is equivalent to
  `‖f‖ + (∑_j (2^{jα} σ_{2^j}(f))^τ)^{1/τ}`, the dyadic quasi-norm of the approximation space
  `A^α_τ` of `n`-term approximation in the sense of ApproximationSpaces (its AS-A05). Route:
  Jackson's bound on each dyadic block with the tail form of the discrete Hardy inequality
  (ApproximationSpaces, AS-A02) for one direction, and the lower estimate of §7.3 for the other
  [C, Remark 4.2.2, (4.2.24), p. 251, in `L²`]; [D98, Remark 7.7, p. 118]. At `p = 2` it is
  the Hilbert-basis statement of ApproximationSpaces, AS-A13, which is not restated.
- **Interpolation** (no Lean name). For `0 < γ < α` and `0 < q ≤ ∞`, the `n`-term approximation
  space `A^γ_q` is the real interpolation space `(E, ℓ_τ(E))_{γ/α, q}`. Route: the sets `Σ_N`
  form an approximation scheme (`Σ_N + Σ_M ⊆ Σ_{N+M}`, ApproximationSpaces AS-A03), and
  §7.2 provides Jackson's and Bernstein's inequalities of order `α` for the coefficient space, so
  ApproximationSpaces AS-B06 applies [D98, (7.41), p. 118]; [C, Thm 4.2.1, pp. 250–251].

*Needs:* §§7.2–7.3; ApproximationSpaces AS-A02, AS-A03, AS-A05, AS-A06, AS-A09, AS-B06.

**Checks.**

- `ℓ³` sequences of §7.2: `∑_{j ≥ 0} (2^{jα} σ_{2^j})^τ` is `0.776, 0.760, 1.096` against
  `‖c‖_τ^τ = ∑_{k ≥ 1} 1/(k(1 + ln k)²) = 1.693` for `τ = 1/2, 1, 2`.
- Negative control: at `τ = p = 2` in `ℓ²` the sequence `c_k = k^{−1/2}(1 + ln k)⁻¹` has
  `‖c‖₂² = 1.693`, while `σ_{2^j}² = ∑_{k > 2^j} c_k²` is about `1/(1 + j ln 2)`, so
  `∑_j σ_{2^j}²` diverges; `τ < p` is needed.

## Downstream consumers

- Quasi-interpolants and the approximation order of splines in `Lᵖ` consume the B-splines, the
  dual functionals and the Curry–Schoenberg theorem (Layers 2–3).
- Wavelet characterizations of Besov spaces on `ℝ^d` and `n`-term wavelet approximation in
  `Lᵖ(ℝ^d)` consume Layers 5–7: they supply Temlyakov's property for wavelet bases and the
  equivalence of Besov norms with coefficient norms, and then Layer 7 gives their Jackson and
  Bernstein inequalities.
- The dyadic B-spline basis of [ClassicalApproximationSpaces][cas] (its CA-E03) is the dyadic
  case of §§2.2, 2.4 and 3.2.
- Smoothing splines (MathematicalStatisticsNonparametric §5.8) can consume the minimum-curvature
  property of §4.2.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Owned here:
- divided differences on nondecreasing nodes with repeated nodes, their explicit formula,
  Newton coefficient, polynomial rule, mean value theorem and Leibniz rule;
- B-splines on arbitrary monotone knot sequences, with their pieces, support, positivity,
  smoothness at multiple knots, divided-difference form, derivative, Peano kernel, partition of
  unity, Marsden's identity and the de Boor–Fix functionals;
- spline spaces with multiplicities, their dimension, the Curry–Schoenberg theorem and the
  Schoenberg–Whitney theorem;
- cubic spline interpolation with natural, periodic and complete end conditions, Holladay's
  identity, minimum curvature and the error bounds of complete spline interpolation;
- orthonormal multiresolution analyses of `L²(ℝ)`, refinement masks, the wavelet of a scaling
  function and the wavelet Hilbert bases;
- Daubechies masks, scaling functions and wavelets, their support, vanishing moments, Fourier
  decay and Hölder regularity, and the Haar case;
- `n`-term approximation from an unconditional basis with Temlyakov's property: Jackson,
  Bernstein, thresholding, the lower estimate and the `ℓ_τ` description.

Not owned:
- Lagrange interpolation at distinct nodes and the polynomial interpolation error
  ([PolynomialInterpolationAndBestApproximation][piba], Layer 1); Hermite interpolation, whose
  existence and uniqueness [ArithmeticInterpolationDeterminants][aid] §1.1 owns, and Rolle's
  theorem with multiplicities and the Hermite error ([RungePhenomenonAndLebesgueConstants][rpl]
  §§1.1–1.2). Layer 1 uses Mathlib's Lagrange interpolation and RungePhenomenonAndLebesgueConstants
  §1.1.
- Natural splines as the solution of the smoothing-spline problem, their value–second-derivative
  representation and smoothing splines (MathematicalStatisticsNonparametric §5.8).
- Approximation schemes, approximation spaces, discrete Hardy inequalities, the K-method and the
  representation theorem ([ApproximationSpaces][as], AS-A01–AS-A17 and AS-B01–AS-B10), including
  `n`-term approximation from a Hilbert basis (AS-A13).
- Moduli of smoothness, Besov spaces, dyadic splines with their B-spline basis, `Lᵖ` stability,
  Jackson, inverse and Besov estimates, Haar coefficients on the interval and `n`-term Haar
  approximation in `L²` ([ClassicalApproximationSpaces][cas], Parts A–E, in particular
  CA-E02–CA-E08). Its Scope names B-splines among its objects; its only B-spline target is the
  dyadic basis of CA-E03, which is the instance of the B-splines on arbitrary knots built here.
- The Peano kernel of a quadrature rule and the Peano kernel theorem
  ([QuadratureRulesAndPeanoKernels](../QuadratureRulesAndPeanoKernels/README.md), Layer 1, §1.1,
  with the same truncated power of degree `0`). The Peano form of §2.3 is a different statement:
  its functional is a divided difference, with derivative terms at repeated knots, and its kernel
  is the B-spline.
- Unconditional bases, the `ℓᵖ` unit-vector bases and the Haar basis of `Lᵖ[0, 1]`
  (BanachSpaceTheory §§3.3–3.5; Mathlib's `UnconditionalSchauderBasis`).
- The dilation and translation of `Lᵖ` (Tau Ceti).

Boundary in one sentence: piecewise polynomials and B-splines on arbitrary knots, refinable
functions on `ℝ` and `n`-term approximation from an abstract unconditional basis are here;
function spaces of smoothness, dyadic splines as approximation tools with their B-spline basis
(ClassicalApproximationSpaces CA-E03, the dyadic case of §§2.2, 2.4 and 3.2, which this roadmap
does not restate), and the general approximation-space machinery are the suppliers'.

## Exact supplier contracts

### From Mathlib

- `Lagrange.nodalWeight`, `Lagrange.interpolate` (§1.2); `iteratedDeriv`, `iteratedDerivWithin`,
  `derivWithin`, `ContDiffOn`, `ContDiffAt`, `HasDerivAt` (Layers 1, 2, 4).
- `Polynomial.degreeLE`, `Ideal.span`, `Module.finrank`, `LinearIndependent`, `Submodule.span`
  (Layer 3); `Matrix.det` (§3.3).
- `AbsolutelyContinuousOnInterval` and the interval integral (Layer 4).
- `MeasureTheory.Lp`, `Orthonormal`, `HilbertBasis`, `HasSum`, `Submodule.topologicalClosure`,
  `𝓕`, `HolderWith` (Layers 5–6).
- `UnconditionalSchauderBasis`, its `coord` and `UnconditionalSchauderBasis.exists_norm_proj_le`;
  `Metric.infDist` (Layer 7).

### From Tau Ceti

- `Measure.dilateLp`, the normalized dilation `f ↦ r^{−d/p} f(r⁻¹ ·)` as a linear isometric
  equivalence of `Lᵖ`, and `Measure.translateLp`, translation `f ↦ f(· + h)`, with their a.e.
  formulas (Layer 5).

### From [ApproximationSpaces][as]

- AS-A02, the discrete Hardy inequalities with geometric weights (tail form), in §7.4.
- AS-A03 approximation schemes, AS-A05 the dyadic approximation quasi-norm, AS-A06 the
  approximation space, AS-A09 Jackson's and Bernstein's inequalities as hypotheses, and AS-B06,
  the representation theorem `A^s_q = (X, ι Y)_{s/r,q}`, in the prose corollary of §7.4.
- AS-A13 is the Hilbert case of `coeffNorm_equiv_dyadic`; it is not restated.

### From [ClassicalApproximationSpaces][cas]

- CA-E02, the dyadic spline spaces `S^r_k` of the interval, in a Check of §3.1, and CA-E03, their
  B-spline basis, as a downstream specialization of §§2.2 and 3.2.
- CA-E07 and CA-E08, Haar coefficients and `n`-term Haar approximation in `L²(I)`, as the Haar
  instance of Layers 6 and 7; neither is restated.

### From [RungePhenomenonAndLebesgueConstants][rpl]

- §1.1, Rolle's theorem with multiplicities, in the route of the mean value theorem of §1.3;
  §1.2, the Hermite error, as an ownership boundary.

### From [BanachSpaceTheory](../BanachSpaceTheory/README.md)

- §3.3, unconditional bases and their projection constants; §3.4, the unit-vector bases of
  `ℓᵖ`; §3.5, the Haar basis of `Lᵖ[0, 1]` (Checks of §§5.4 and 7.1).

## Beyond this roadmap

- Temlyakov's property for compactly supported wavelet bases of `Lᵖ(ℝ^d)`, `1 < p < ∞`, through
  the square function and the Littlewood–Paley theorem [D98, (7.26)–(7.28), p. 113, and
  Lemma 1, p. 115]; the wavelet characterization of Besov spaces [D98, (7.28), p. 113]
  and the resulting Jackson and Bernstein inequalities in Besov norms [D98, Cor. 1, p. 117].
- The Haar basis of `Lᵖ[0, 1]` has Temlyakov's property for `1 < p < ∞`; with BanachSpaceTheory
  §3.5 this gives the Haar instance of Layer 7 in `Lᵖ`.
- The variation diminishing property of B-spline series and quasi-interpolants with their
  approximation orders.
- The Hermite form of the Schoenberg–Whitney theorem at repeated sites [DL, Ch. 5, Thm 9.1,
  (9.1)–(9.3), p. 161], and its form on an interval [DL, Ch. 5, Thm 9.2, p. 162].
- Wavelets built from splines [C, §2.11, p. 107].

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves the following without `sorry`, all in the module
NASC/SplinesAndKernels.lean, whose B-spline recurrence is the one of §2.1:
- §2.2: NASC.bSpline_nonneg and NASC.bSpline_eq_zero_of_notMem, the two conjuncts of
  `bSpline_nonneg_and_eq_zero`.
- §2.4: NASC.sum_bSpline_eq_one, the statement of `sum_bSpline_eq_one`.
- §4.2: NASC.cubicSpline_curvature_identity, the identity of `bendingEnergy_cubicSpline_le` in
  the natural case, for `f` of class `C²` on `ℝ` and a cubic spline of class `C²` on `ℝ`.
- §4.3: NASC.completeSpline_derivative_error_le, the bounds for `k ≤ 2` of
  `completeSpline_error_le_two`, for `f` of class `C⁴` on `ℝ` and a cubic spline of class `C²` on
  `ℝ`.

The same module states the same Schoenberg–Whitney criterion, without the source hypothesis
`t_r < t_{r+k+1}`, with `sorry`.

## References

- [S] L. L. Schumaker, *Spline Functions: Basic Theory*, 3rd ed., Cambridge Mathematical Library,
  Cambridge University Press, 2007, §2.7 and Chapter 4.
- [DL] R. A. DeVore and G. G. Lorentz, *Constructive Approximation*, Grundlehren der
  mathematischen Wissenschaften 303, Springer, 1993, Chapter 4, §7, and Chapter 5.
- [SB] J. Stoer and R. Bulirsch, *Introduction to Numerical Analysis*, 3rd ed., Texts in Applied
  Mathematics 12, Springer, 2002, §§2.4.1–2.4.5.
- [C] A. Cohen, *Numerical Analysis of Wavelet Methods*, Studies in Mathematics and its
  Applications 32, North-Holland, 2003, Chapters 2 and 4.
- [D98] R. A. DeVore, *Nonlinear approximation*, Acta Numerica 7 (1998), 51–150, §7.
- [Hall–Meyer] C. A. Hall and W. W. Meyer, *Optimal error bounds for cubic spline
  interpolation*, J. Approx. Theory 16 (1976), 105–122, as reported in [SB, p. 109, footnote 6].

[piba]: ../PolynomialInterpolationAndBestApproximation/README.md
[aid]: ../ArithmeticInterpolationDeterminants/README.md
[as]: ../ApproximationSpaces/README.md
[cas]: ../ClassicalApproximationSpaces/README.md
[rpl]: ../RungePhenomenonAndLebesgueConstants/README.md
