# Roadmap: Positive operators and Müntz theorems

**Summary.** This roadmap builds two classical density theories for continuous functions on an
interval: approximation by positive linear operators, with the Bernstein operators as the model
case, and approximation by linear combinations of real powers `x^λ`.

- *Korovkin's theorem.* Positive linear maps `Lₙ` of `C(X)`, `X` compact with at least two
  points, converge to the identity on every continuous function as soon as they do on test
  functions `g₁, …, g_m` for which some `Pᵧ(x) = ∑ᵢ aᵢ(y) gᵢ(x)` with continuous coefficients is
  nonnegative and vanishes exactly at `x = y`. On `[a, b]` the test functions `1, x, x²`, and on
  the circle `1, cos, sin`, characterize convergence. The quantitative form bounds
  `|Lf(x) − f(x)|` by `|f(x)| |L1(x) − 1| + (L1(x) + δ⁻² L((t − x)²)(x)) ω(f, δ)` for `δ > 0`,
  with `ω` the modulus of continuity.
- *Bernstein polynomials.* For `Bₙ f = ∑ₖ f(k/n) (n choose k) xᵏ (1 − x)ⁿ⁻ᵏ`: the central moments
  and their recurrence, the derivatives `(Bₙ f)⁽ᵏ⁾` as Bernstein expansions of `k`-th forward
  differences, convergence of the derivatives for `f ∈ Cᵏ[0, 1]`, preservation of monotonicity
  and convexity, the variation-diminishing property and the Pólya–Schoenberg bound on zeros, the
  monotone decrease `f ≤ Bₙ₊₁ f ≤ Bₙ f` for convex `f` and `n ≥ 1`, Voronovskaya's theorem
  `n (Bₙ f(x) − f(x)) → x (1 − x) f''(x)/2` for `f` bounded on `[0, 1]` and twice differentiable
  at an interior point `x`, its quantitative form for `f ∈ C²[0, 1]`, and saturation: for
  continuous `f`, `n (Bₙ f − f) → 0` pointwise on `[0, 1]` only when `f` is affine.
- *Müntz theorems.* For distinct exponents `λₖ > −1/2` the powers `x^λₖ` span a dense subspace
  of `L²[0, 1]` exactly when `∑ₖ (2λₖ + 1)/((2λₖ + 1)² + 1) = ∞`. For distinct exponents bounded
  below by some `δ > 0`, the span of `1` and the `x^λₖ` is dense in `C[0, 1]` exactly when
  `∑ₖ 1/λₖ = ∞`, and the bound `δ` cannot be dropped there. For `1 ≤ p < ∞` and distinct
  exponents each `0` or at least `δ`, the span of the `x^λₖ` is dense in `Lᵖ[0, 1]` exactly when
  `∑ₖ 1/λₖ = ∞`; there `δ` is a convenience of the proof. Behind these theorems stand Cauchy's
  determinant, the exact `L²` distance from `x^q` to a finite span of powers and Golitschek's
  uniform estimate. When the `λₖ` are natural numbers with `∑ₖ 1/λₖ < ∞`, the uniform closure of
  their span consists of the continuous functions that are sums of power series `∑ₖ aₖ x^λₖ` on
  `[0, 1)` (Clarkson–Erdős).

The roadmap is a synthesis of DeVore and Lorentz (*Constructive Approximation*, Chapters 1, 10
and 11), Borwein and Erdélyi (*Polynomials and Polynomial Inequalities*, §§4.1–4.2), de Villiers
(*Mathematics of Approximation*, Chapter 3), Gupta and Tachev (*Approximation with Positive
Linear Operators and Linear Combinations*, Chapter 4) and Tikhomirov's survey *Approximation
Theory* in *Analysis II*. The layers follow proof dependency, not the order of any one source.

The nearest roadmaps are these. [PolynomialInterpolationAndBestApproximation][PIBA] §5.1
supplies the modulus of continuity `ω` with its scaling inequality, which the quantitative
statements of §1.4 and §4.2 use; its §5.3 owns Popoviciu's rate `‖Bₙ f − f‖ ≤ (3/2) ω(f, 1/√n)`,
which is not restated here. [RungePhenomenonAndLebesgueConstants][RPL] §§2.1 and 2.5 supply the
unbounded Lebesgue constants used in a Check of Layer 1 to show that Korovkin's theorem needs
positivity. [HankelFormsAndRealMomentProblems][HANKEL] uses the Bernstein basis for the Hausdorff
moment problem and [ToeplitzOperators][TOE] §1.2 owns the Fejér means on the circle; nothing
passes between them and this roadmap beyond Mathlib's Bernstein basis.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the README's targets in prose are of the same standing, stated there with
their locators or proof routes.

Suggested home: `TauCeti/Analysis/Approximation/PositiveOperators/` for Layers 1–4 and
`TauCeti/Analysis/Approximation/Muntz/` for Layers 5–6.

## How to read the build

Layer 1 proves Korovkin's theorem for positive linear maps on a compact space, its forms on an
interval and on the circle, and the quantitative estimate on an interval. Layer 2 defines the
Bernstein polynomial of a real function as a polynomial and develops its calculus: central
moments, derivatives, degrees and simultaneous approximation. Layer 3 proves the shape-preserving
properties from the derivative formula of Layer 2. Layer 4 proves Voronovskaya's theorem from the
moments of Layer 2, its quantitative form, its converse for convexity and the saturation theorem.
Layer 5 is independent of Layers 1–4: it proves Cauchy's determinant, computes the `L²`
distance from a power to a finite span of powers and proves the full `L²` Müntz theorem. Layer 6
proves Golitschek's uniform estimate and, with Layer 5, the Müntz theorems in `C[0, 1]` and
`Lᵖ[0, 1]` and the Clarkson–Erdős description of the nondense case. Each subsection has bold
headlines with a Lean name, a locator with its printed page or a proof route, and a *Needs:*
line; each layer ends with **Checks.** and *Dependencies*.

## Conventions

- **Positive operators.** A positive operator is Mathlib's positive linear map
  `C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)`, a linear map that is monotone for the pointwise order. No continuity
  is assumed; §1.1 proves it. Convergence of operators is convergence along an arbitrary filter
  `l` in the topology of `C(X, ℝ)`, which for compact `X` is uniform convergence; sequences are
  the case `l = atTop`.
- **The circle.** `2π`-periodic functions are continuous functions on `Real.Angle`, with the test
  functions `Real.Angle.cos` and `Real.Angle.sin`.
- **Bernstein polynomials.** For `f : ℝ → ℝ`, `bernsteinPoly n f` is the real polynomial
  `∑_{k ≤ n} f(k/n) bₙ,ₖ` with Mathlib's basis `bₙ,ₖ = bernsteinPolynomial ℝ n k`; it depends only
  on the values of `f` at the grid points `k/n`. Since `k / 0 = 0` in Lean, `bernsteinPoly 0 f` is
  the constant `f 0`, as Mathlib's `bernsteinApproximation 0 f` is. The README writes `Bₙ f` and
  `X = x(1 − x)`. Forward differences are Mathlib's `fwdDiff h f x = f (x + h) − f x`, with the
  step `h = 1/n`.
- **Intervals and derivatives.** Statements on `[0, 1]` are about the evaluation of the
  polynomial `Bₙ f` at points of `Icc 0 1`. Derivatives of functions on `[0, 1]` are taken within
  `[0, 1]` (`iteratedDerivWithin`), so that they are one-sided at the endpoints; derivatives of
  polynomials are Mathlib's polynomial derivatives.
- **Modulus of continuity.** `ω(f, δ)` is the definition of
  PolynomialInterpolationAndBestApproximation §5.1, a supremum of reals that is used only for
  continuous functions on compact intervals, where that set is bounded; `Suggested.lean` carries
  a verbatim local copy.
- **Real powers and junk values.** `x ^ λ` is `Real.rpow`. On `[0, 1]` the point `0` is a null set
  for the `L²` and `Lᵖ` statements, and the uniform statements use exponents `λ ≥ 0`, for which
  `x ^ λ` is continuous on `[0, 1]`. Sums `∑ₖ 1/λₖ` are real series and "`= ∞`" means not
  summable; a zero exponent contributes `1/0 = 0`, which does not change summability. Divergence
  conditions are stated with `¬ Summable`, never with an infinite sum.
- **Density.** Density in `C[0, 1]` is Mathlib's `Dense` for a `Submodule.span`, or membership in
  its `topologicalClosure`. Density in `L²[0, 1]` and `Lᵖ[0, 1]` is stated for functions: every
  `f` with `MemLp f p` on `[0, 1]` is within any `ε > 0` of a finite combination of powers in
  `eLpNorm`, so that no element of `Lp` has to be built from a function.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.PositiveOperatorsAndMuntzTheorems`.

## Layer 1: Positive linear operators and Korovkin's theorem

### 1.1 Positive linear maps of spaces of continuous functions

- **Absolute values** (`abs_apply_le_apply_abs`): for a positive linear map
  `L : C(X, ℝ) →ₚ[ℝ] C(Y, ℝ)`, `|L f| ≤ L |f|` (DeVore–Lorentz, Chapter 1, §3, p. 8).
- **Boundedness** (`norm_apply_le`): for compact `X` and `Y`, `‖L f‖ ≤ ‖L 1‖ ‖f‖`
  (DeVore–Lorentz, Chapter 1, §3, p. 8, with the formula `‖L‖ = ‖L(1)‖`, (3.1)).
- Target in prose: a positive linear map of `C(X, ℝ)` to `C(Y, ℝ)`, `X` and `Y` compact, is
  continuous, and its operator norm is `‖L 1‖` (DeVore–Lorentz, (3.1), p. 8); it is the
  boundedness headline with `f = 1`.

*Proof route.* `−|f| ≤ f ≤ |f|` and monotonicity give `−L|f| ≤ L f ≤ L|f|`. For the norm,
`|f| ≤ ‖f‖ · 1` pointwise, so `|L f| ≤ L|f| ≤ ‖f‖ L 1`.

*Needs:* Mathlib `PositiveLinearMap`, the lattice structure of `C(X, ℝ)` and
`ContinuousMap.norm_le`.

### 1.2 Korovkin's theorem on a compact space

- **Korovkin's theorem** (`tendsto_of_forall_tendsto_test`): let `X` be a compact space with at
  least two points, `g, a : ι → C(X, ℝ)` finite families such that
  `Pᵧ(x) = ∑ᵢ aᵢ(y) gᵢ(x) ≥ 0` for all `x, y` and `Pᵧ(x) = 0` exactly when `x = y`. If positive
  linear maps `Lₙ` of `C(X, ℝ)` satisfy `Lₙ gᵢ → gᵢ` along a filter for every `i`, then
  `Lₙ f → f` for every `f ∈ C(X, ℝ)` (DeVore–Lorentz, Chapter 1, Theorem 3.1, pp. 8–9, proof
  pp. 9–10).
- Target in prose: Korovkin's theorem on a compact set `K ⊆ ℝᵈ` with the `d + 2` test functions
  `1`, the coordinates `xⱼ` and `|x|²`, from `Pᵧ(x) = |x − y|²` (DeVore–Lorentz, Chapter 1, p. 10,
  for the cube with `xⱼ` and `xⱼ²`); it is the headline with these test functions.

*Proof route* (DeVore–Lorentz, pp. 9–10). For `y₁ ≠ y₂`, `P* = Pᵧ₁ + Pᵧ₂` is a positive
function with constant coefficients, so `Lₙ P* → P*` and `1 ≤ c P*` give an eventual bound
`‖Lₙ 1‖ ≤ M₀`. The coefficients `aᵢ` are bounded, so `Lₙ(Pᵧ)(y) → Pᵧ(y) = 0` uniformly in `y`.
For a family `fᵧ(x)` continuous in `(x, y)` with `fᵧ(y) = 0`, compactness of the complement of a
neighbourhood of the diagonal gives `|fᵧ(x)| ≤ ε + (M/m) Pᵧ(x)`, whence `Lₙ(fᵧ)(y) → 0`
uniformly in `y`. Apply this to `fᵧ(x) = f(x) − f(y) P*(x)/P*(y)`. The two points of `X` are
needed for `P*`: on a one-point space the empty family satisfies the hypotheses on `P`.

*Needs:* 1.1; Mathlib compactness (`IsCompact.exists_isMinOn`), uniform convergence on compact
spaces (`ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn`).

### 1.3 Korovkin's theorems on an interval and on the circle

- **Interval** (`tendsto_iff_tendsto_one_id_sq`): positive linear maps `Lₙ` of `C([a, b], ℝ)`
  converge to the identity along a filter exactly when `Lₙ 1 → 1`, `Lₙ x → x` and `Lₙ x² → x²`
  (Borwein–Erdélyi, §4.1, E.3, Korovkin's second theorem, p. 163; DeVore–Lorentz, Chapter 1,
  p. 10). There is no hypothesis on `a, b`.
- **Circle** (`tendsto_iff_tendsto_one_cos_sin`): positive linear maps `Lₙ` of
  `C(Real.Angle, ℝ)` converge to the identity exactly when they do on `1`, `cos` and `sin`
  (Borwein–Erdélyi, §4.1, E.3, Korovkin's first theorem, p. 163; DeVore–Lorentz, Chapter 1,
  p. 10).

*Proof route.* Necessity is immediate. For sufficiency on a nondegenerate interval apply 1.2
with `Pᵧ(x) = (x − y)² = y² · 1 − 2y · x + 1 · x²`; on the circle with
`Pᵧ(x) = 1 − cos y cos x − sin y sin x = 1 − cos(x − y)`, which vanishes on `Real.Angle` only at
`x = y`. When `a ≥ b` the space `C([a, b], ℝ)` is one-dimensional or zero, and convergence on `1`
is convergence of every `Lₙ f = f(a) Lₙ 1`.

*Needs:* 1.2; Mathlib `Real.Angle.cos`, `Real.Angle.sin`, `Real.Angle.continuous_cos`,
`Real.Angle.continuous_sin`.

### 1.4 The quantitative Korovkin estimate

- **Pointwise estimate** (`abs_apply_sub_le`): for a positive linear map `L` of `C([a, b], ℝ)`,
  `f ∈ C([a, b], ℝ)`, `δ > 0` and `x ∈ [a, b]`,
  `|Lf(x) − f(x)| ≤ |f(x)| |L1(x) − 1| + (L1(x) + δ⁻² L((t − x)²)(x)) ω(f, δ)`.

*Proof route.* The estimate is of Shisha–Mond type; the form here, with
`δ⁻² L((t − x)²)(x)`, needs no Cauchy–Schwarz inequality. For `t, x ∈ [a, b]`,
`|f(t) − f(x)| ≤ (1 + (t − x)²/δ²) ω(f, δ)`: when `|t − x| ≤ δ` the left side is at most
`ω(f, δ)`, and otherwise the scaling inequality `ω(f, λδ) ≤ (1 + λ) ω(f, δ)` of
PolynomialInterpolationAndBestApproximation §5.1 with `λ = |t − x|/δ ≥ 1` gives
`(1 + λ) ≤ 1 + λ²`. Positivity of `L` applied to this inequality between functions of `t`, at the
point `x`, bounds `|L(f − f(x))(x)|`, and `Lf(x) − f(x) = L(f − f(x))(x) + f(x)(L1(x) − 1)`.

*Needs:* 1.1; PolynomialInterpolationAndBestApproximation §5.1 (the definition of `ω` and its
scaling inequality on `[a, b]`).

### Checks

- Mathlib's Bernstein operators satisfy 1.3: `B_n 1 = 1`, `B_n x = x` and
  `B_n x² = x² + x(1 − x)/n` for `n ≥ 1` (Borwein–Erdélyi, §4.1, E.4, p. 164), so 1.3 reproves
  `bernsteinApproximation_uniform` for real-valued `f`.
- The test function `x²` cannot be dropped: `Lf(x) = (1 − x) f(0) + x f(1)` on `[0, 1]` is
  positive and fixes `1` and `x`, but `L x² = x`, so the constant sequence `Lₙ = L` converges on
  `1` and `x` and not on `x²`.
- Positivity cannot be dropped: Lagrange interpolation at the `n + 1` Chebyshev points of
  `[−1, 1]` reproduces `1`, `x` and `x²` exactly for `n ≥ 2`, but its norms are the Lebesgue
  constants (RungePhenomenonAndLebesgueConstants §2.1), at least `(2/π) log(n + 1)` by its §2.5,
  so by the uniform boundedness principle (Mathlib `banach_steinhaus`) it fails to converge for
  some `f ∈ C[−1, 1]`.
- The two points are needed in 1.2: on a one-point space with the empty family of test
  functions, `Pᵧ = 0` vanishes exactly on the diagonal, and `Lₙ = 0` converges on every test
  function but not on `f = 1`.
- 1.4 for the Bernstein operators with `δ = 1/√n`: `L((t − x)²)(x) = x(1 − x)/n`, so
  `‖Bₙ f − f‖ ≤ (1 + 1/4) ω(f, 1/√n) = (5/4) ω(f, 1/√n)`. For `f = |x − 1/2|`: `n = 1` gives
  `1/2 ≤ 5/8`, and `n = 4` gives the error `3/16` at `1/2` against `(5/4)(1/2) = 5/8`.
- `δ > 0` is needed in 1.4: with `δ = 0`, Lean's `0⁻¹ = 0` and `ω(f, 0) = 0` reduce the right
  side to `|f(x)| |L1(x) − 1|`, which is `0` for `L = B₁`, while `|B₁ f(1/2) − f(1/2)| = 1/2` for
  `f = |x − 1/2|`.

*Dependencies.* 1.1 uses only Mathlib; 1.2 uses 1.1; 1.3 uses 1.2; 1.4 uses 1.1 and
PolynomialInterpolationAndBestApproximation §5.1.

## Layer 2: The calculus of Bernstein polynomials

### 2.1 Bernstein polynomials and central moments

**Definition** (`bernsteinPoly`): `bernsteinPoly n f = ∑_{k ≤ n} C (f (k/n)) * bₙ,ₖ` for
`f : ℝ → ℝ` (DeVore–Lorentz, Chapter 10, §1, p. 303; de Villiers, (3.3.1), p. 53).

**Definition** (`bernsteinCentralMoment`): `Tₙ,ₛ = ∑_{k ≤ n} (k − nx)ˢ bₙ,ₖ`, a polynomial in `x`
(DeVore–Lorentz, Chapter 10, §1, p. 303).


- **Recurrence** (`bernsteinCentralMoment_add_two`):
  `Tₙ,ₛ₊₂ = x(1 − x) (T'ₙ,ₛ₊₁ + n (s + 1) Tₙ,ₛ)` (DeVore–Lorentz, Chapter 10, proof of
  Theorem 1.1, pp. 303–304).
- **Growth** (`exists_abs_eval_bernsteinCentralMoment_le`): for each `s` there is `Aₛ` with
  `|Tₙ,ₛ(x)| ≤ Aₛ n^⌊s/2⌋` for all `n` and `x ∈ [0, 1]` (DeVore–Lorentz, Chapter 10, Theorem 1.1,
  p. 303, and (1.5), p. 304).
- Target in prose: for `δ > 0` and `s ≥ 1`, `∑_{|k/n − x| ≥ δ} bₙ,ₖ(x) ≤ C(δ, s) n⁻ˢ` uniformly
  on `[0, 1]` (DeVore–Lorentz, Chapter 10, (1.6), p. 304), from the growth bound with exponent
  `2s` by Chebyshev's inequality.

*Proof route.* For the recurrence differentiate `Tₙ,ₛ₊₁` with
`x(1 − x) b'ₙ,ₖ = (k − nx) bₙ,ₖ` (DeVore–Lorentz, Chapter 10, (2.1), p. 305), which follows from
Mathlib's `bernsteinPolynomial.derivative_succ` and `bernsteinPolynomial.derivative_zero`. The
growth bound follows by induction on `s` from the recurrence: `Tₙ,ₛ` is a polynomial in `x` and
`n` of degree at most `⌊s/2⌋` in `n` (Theorem 1.1).

*Needs:* Mathlib `bernsteinPolynomial`, `bernsteinPolynomial.sum`,
`bernsteinPolynomial.sum_smul`, `bernsteinPolynomial.variance`,
`bernsteinPolynomial.derivative_succ`, `bernsteinPolynomial.derivative_zero`,
`bernsteinApproximation`.

### 2.2 Derivatives and degrees

- **Derivatives** (`iterate_derivative_bernsteinPoly`): with `h = 1/n`,
  `(Bₙ f)⁽ᵏ⁾ = n(n − 1)⋯(n − k + 1) ∑_{ν ≤ n − k} Δₕᵏ f(ν/n) bₙ₋ₖ,ᵥ` (DeVore–Lorentz, Chapter 10,
  (2.3), p. 306; de Villiers, (3.4.15)–(3.4.16), p. 64). For `k > n` both sides vanish.
- **Degrees** (`natDegree_bernsteinPoly_eval`): for a real polynomial `p` of degree `m`,
  `Bₙ p` has degree at most `m`, and exactly `m` when `m ≤ n` (DeVore–Lorentz, Chapter 10,
  p. 306).
- Target in prose: the Taylor expansion `Bₙ f = ∑_{k ≤ n} (n choose k) Δₕᵏ f(0) xᵏ`
  (DeVore–Lorentz, Chapter 10, (2.4), p. 306), the derivative formula at `x = 0`.

*Proof route.* Iterate `(Bₙ f)' = n ∑_{ν < n} Δₕ f(ν/n) bₙ₋₁,ᵥ` (DeVore–Lorentz, (2.2), p. 305),
which is Mathlib's `bernsteinPolynomial.derivative_succ` summed by parts; the step stays `1/n`
under the iteration. For the degrees use the Taylor expansion: after the substitution
`x = t/n` the forward differences of `p` have step `1`, Mathlib's
`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt` kills the terms with `k > m`, and
`Polynomial.fwdDiff_iter_degree_eq_factorial` shows that the coefficient of `xᵐ` is
`(n choose m) m! aₘ n⁻ᵐ ≠ 0` for `m ≤ n`, `aₘ` the leading coefficient.

*Needs:* 2.1; Mathlib `fwdDiff`, `fwdDiff_iter_eq_sum_shift`,
`Polynomial.fwdDiff_iter_degree_eq_factorial`, `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`,
`bernsteinPolynomial.derivative_succ`.

### 2.3 Simultaneous approximation

- **Derivatives converge** (`tendstoUniformlyOn_iterate_derivative_bernsteinPoly`): for
  `f ∈ Cᵏ[0, 1]`, `(Bₙ f)⁽ᵏ⁾ → f⁽ᵏ⁾` uniformly on `[0, 1]` (DeVore–Lorentz, Chapter 10,
  Theorem 2.1 (i), p. 306, proof pp. 306–307; de Villiers, Theorem 3.4.2, p. 63, proof
  pp. 63–66).
- Target in prose: the pointwise form, `(Bₙ f)⁽ᵏ⁾(x₀) → f⁽ᵏ⁾(x₀)` for `x₀ ∈ [0, 1]`, endpoints
  included, when `f` is bounded on `[0, 1]`, `k − 1` times continuously differentiable near `x₀`
  and `f⁽ᵏ⁾(x₀)` exists. This adapts DeVore–Lorentz, Theorem 2.1 (ii), p. 306, proof
  pp. 306–307, which assumes `f ∈ C[0, 1]`. Route: at `x₀ = 0`, 2.2 gives
  `(Bₙ f)⁽ᵏ⁾(0) = n(n − 1)⋯(n − k + 1) Δₕᵏ f(0)`, which tends to `f⁽ᵏ⁾(0)` by Taylor's formula
  with Peano remainder at `0`, and `x₀ = 1` is symmetric. For `x₀ ∈ (0, 1)` write `f = P + g`
  with `P` the Taylor polynomial of degree `k` at `x₀`, so that `g(x) = ε(x)(x − x₀)ᵏ` with
  `ε(x) → 0` as `x → x₀`; the uniform form applies to `P`, and `(Bₙ g)⁽ᵏ⁾(x₀) → 0` by the formula
  for the `k`-th derivative of the basis polynomials as `xᵛ⁻ᵏ(1 − x)ⁿ⁻ᵛ⁻ᵏ` times a polynomial in
  `n` and `ν − nx` (DeVore–Lorentz, (2.5)–(2.6), pp. 306–307), with the sum split at
  `|ν/n − x₀| = δ`: near `x₀` it is small with `ε`, and away from `x₀` it is controlled by the
  boundedness of `g` and the tail bound of 2.1. Continuity of `f` away from `x₀` is not used.

*Proof route.* By 2.2 and the mean value theorem for `k`-th differences,
`Δₕᵏ f(ν/n) = hᵏ f⁽ᵏ⁾(ξ)` with `ξ ∈ [ν/n, (ν + k)/n]`, so
`(Bₙ f)⁽ᵏ⁾ = (1 + o(1)) Bₙ₋ₖ(f⁽ᵏ⁾) + o(1)` uniformly by uniform continuity of `f⁽ᵏ⁾`, and
`Bₙ₋ₖ(f⁽ᵏ⁾) → f⁽ᵏ⁾` uniformly by Mathlib's `bernsteinApproximation_uniform`. The case `k = 0` is
Mathlib's theorem.

*Needs:* 2.1, 2.2; Mathlib `bernsteinApproximation_uniform` and the mean value form of
`k`-th differences (de Villiers, Theorem 2.1.2, used at (3.4.18), p. 65), which is
`exists_hasDerivAt_eq_slope` iterated; for the pointwise form, Taylor's formula with Peano
remainder for a `k`-th derivative that exists at one point, by induction on `k` from the mean
value theorem.

### Checks

- Agreement with Mathlib: for `f ∈ C([0, 1], ℝ)` and `x ∈ [0, 1]`, `Bₙ` of the constant
  extension of `f` to `ℝ`, evaluated at `x`, is `bernsteinApproximation n f x`; this is a
  reindexing of Mathlib's sum over `Fin (n + 1)`.
- `Bₙ 1 = 1` for every `n`, and `Bₙ x = x` for `n ≥ 1`; for `n = 0`, `B₀ x = 0`, the constant
  `f(0)`, as in Mathlib.
- `Bₙ x² = x² + x(1 − x)/n` for `n ≥ 1`; `B₁ x² = x`, and `B₂ |x − 1/2| = x² − x + 1/2`, with
  value `1/4` at `1/2`.
- Nodes are `k/n`, not `k/(n + 1)`: with the nodes `k/(n + 1)` the operator would send `x` to
  `n x/(n + 1)` and fail to fix affine functions, which `bernsteinPoly` does.
- `Tₙ,₀ = 1`, `Tₙ,₁ = 0`, `Tₙ,₂ = nX`, `Tₙ,₃ = n(1 − 2x)X` and `Tₙ,₄ = 3n²X² + nX(1 − 6X)`,
  with `X = x(1 − x)`; for example `T₅,₄(1/2) = 65/16`.
- The odd moments do not vanish: `T₅,₃(1/4) = 15/32`, against the guess that `Tₙ,ₛ = 0` for odd
  `s`, which holds only at `x = 1/2`.
- `T₀,₀ = 1` and `T₀,ₛ = 0` for `s ≥ 1`, consistent with the growth bound at `n = 0`.
- Derivatives: `(B₂ f)'' = 2 (f(0) − 2 f(1/2) + f(1))`, the case `n = k = 2`; for `k = 3 > n = 2`
  both sides of the formula vanish because `descFactorial 2 3 = 0`.
- Degrees: `B₁ x² = x` has degree `1 < 2 = n + 1`, so the hypothesis `m ≤ n` of the equality is
  needed; `Bₙ x³ = x³ + (x(1 − x)/n)((3 − 2/n) x + 1/n)` has degree `3` for every `n ≥ 3`.

*Dependencies.* 2.1 uses Mathlib's Bernstein basis; 2.2 uses 2.1; 2.3 uses 2.1, 2.2 and
Mathlib's uniform convergence of `bernsteinApproximation`.

## Layer 3: Shape preservation

### 3.1 Monotonicity and convexity

- **Monotonicity** (`monotoneOn_eval_bernsteinPoly`): if `f` is monotone on `[0, 1]`, so is
  `Bₙ f` (DeVore–Lorentz, Chapter 10, Theorem 3.3 (i), p. 308, proof p. 309).
- **Strict monotonicity** (`strictMonoOn_eval_bernsteinPoly`): if `f` is strictly increasing on
  `[0, 1]` and `n ≥ 1`, so is `Bₙ f` (de Villiers, Theorem 3.4.3, p. 66, from (3.4.27), p. 66).
- **Convexity** (`convexOn_eval_bernsteinPoly`): if `f` is convex on `[0, 1]`, so is `Bₙ f`
  (DeVore–Lorentz, Chapter 10, Theorem 3.3 (ii) with `k = 2`, p. 308).
- Target in prose: monotonicity of order `k`: if `Δₕᵏ f(ν/n) ≥ 0` for `ν ≤ n − k`, then
  `(Bₙ f)⁽ᵏ⁾ ≥ 0` on `[0, 1]` (DeVore–Lorentz, Theorem 3.3 (ii), p. 308, proof p. 309); it is the
  derivative formula of 2.2 with `bₙ₋ₖ,ᵥ ≥ 0` on `[0, 1]`.

*Proof route.* By 2.2 with `k = 1`, `(Bₙ f)' = n ∑ Δₕ f(ν/n) bₙ₋₁,ᵥ ≥ 0` on `[0, 1]` for monotone
`f`, with strict inequality for strictly increasing `f` and `n ≥ 1` because the `bₙ₋₁,ᵥ` sum to
`1`. For convex `f` the second differences `Δₕ² f(ν/n)` are nonnegative, so `(Bₙ f)'' ≥ 0` on
`[0, 1]` by 2.2 with `k = 2`, and Mathlib's second-derivative test gives convexity.

*Needs:* 2.2; Mathlib `bernstein_nonneg`, `monotoneOn_of_deriv_nonneg`,
`strictMonoOn_of_deriv_pos`, `convexOn_of_deriv2_nonneg`, `ConvexOn.slope_mono_adjacent`.

### 3.2 Variation and zeros

- **Variation diminishing** (`eVariationOn_eval_bernsteinPoly_le`): the variation of `Bₙ f` on
  `[0, 1]` is at most that of `f` (DeVore–Lorentz, Chapter 10, Theorem 3.3 (iii), p. 308, proof
  p. 309).
- **Zeros and sign changes** (`countP_roots_bernsteinPoly_le`): the number of zeros of `Bₙ f` in
  `(0, 1)`, counted with multiplicity, is at most the number of sign changes of the sequence
  `f(0), f(1/n), …, f(1)` (Pólya and Schoenberg; DeVore–Lorentz, Chapter 10, Theorem 3.3 (iv),
  p. 308, proof p. 309).

*Proof route.* Variation: `Var Bₙ f = ∫₀¹ |(Bₙ f)'| ≤ n ∑ |Δₕ f(ν/n)| ∫₀¹ bₙ₋₁,ᵥ = ∑ |Δₕ f(ν/n)|`,
since `∫₀¹ bₙ₋₁,ᵥ = 1/n`, and the last sum is at most `Var f`.
Zeros: with `u = x/(1 − x)`, `Bₙ f(x) = (1 − x)ⁿ Q(u)` for `Q(u) = ∑ (n choose ν) f(ν/n) uᵛ`,
which maps the zeros in `(0, 1)` with their multiplicities to the positive zeros of `Q`, and
Descartes' rule of signs bounds those by the sign changes of the coefficients of `Q`, which are
those of the `f(ν/n)`.

*Needs:* 2.2; Mathlib `eVariationOn`, the variation of a `C¹` function as the integral of
`|f'|`, `Polynomial.roots_countP_pos_le_signVariations`, `Polynomial.signVariations`.

### 3.3 Bernstein polynomials of convex functions

- **Averbach's formula** (`bernsteinPoly_sub_bernsteinPoly_succ`): for `n ≥ 1`,
  `Bₙ f − Bₙ₊₁ f = X/(n(n + 1)) ∑_{k < n} f[k/n, (k + 1)/(n + 1), (k + 1)/n] bₙ₋₁,ₖ`, with the
  second divided difference `f[a, b, c]` (DeVore–Lorentz, Chapter 10, Theorem 4.1, p. 309, proof
  p. 310).
- **Monotone decrease** (`le_eval_bernsteinPoly_succ_le_of_convexOn`): for `f` convex on
  `[0, 1]`, `n ≥ 1` and `x ∈ [0, 1]`, `f(x) ≤ Bₙ₊₁ f(x) ≤ Bₙ f(x)` (DeVore–Lorentz, Chapter 10,
  Corollary 4.2, p. 310).
- **Strict decrease** (`lt_eval_bernsteinPoly_succ_lt_of_strictConvexOn`): for `f` strictly
  convex on `[0, 1]`, `n ≥ 1` and `x ∈ (0, 1)`, `f(x) < Bₙ₊₁ f(x) < Bₙ f(x)` (DeVore–Lorentz,
  Corollary 4.2, last sentence, p. 310).

*Proof route.* Averbach's formula: expand `Bₙ f = Bₙ f · (x + (1 − x))` in the basis of degree
`n + 1`, subtract, and collect the coefficient of `bₙ₋₁,ₖ` as a second divided difference
(DeVore–Lorentz, p. 310). The points `k/n < (k + 1)/(n + 1) < (k + 1)/n` are distinct, so convex
`f` has nonnegative, and strictly convex `f` positive, divided differences there. `f ≤ Bₙ f` is
Jensen's inequality for the weights `bₙ,ₖ(x)`, whose barycenter is `x` by 2.1, and it is strict
for strictly convex `f`, `n ≥ 1` and `0 < x < 1` because at least two weights are positive.

*Needs:* 2.1; Mathlib `ConvexOn.map_sum_le`, `StrictConvexOn.map_sum_lt`,
`ConvexOn.slope_mono_adjacent`.

### Checks

- `f = x²`: `Bₙ f = x² + x(1 − x)/n` is convex and decreases in `n`; `B₁ f = x ≥ B₂ f` and
  `B₂ f − B₁ f = −x(1 − x)/2`.
- `n ≥ 1` is needed in the strict monotonicity and in the monotone decrease: for `f = x`,
  `B₀ f` is the constant `0`, which is not strictly increasing, is below `f(1) = 1`, and is below
  `B₁ f = x` on `(0, 1]`, against the decrease `B₁ f ≤ B₀ f` claimed for convex `f`.
- Averbach at `n = 1`: `B₁ f − B₂ f = x(1 − x)(f(0) − 2f(1/2) + f(1))`, since
  `f[0, 1/2, 1] = 2(f(0) − 2f(1/2) + f(1))`. At `n = 0` the formula fails: for `f = x` the left
  side is `−x` while the right side has the factor `1/(0 · 1) = 0`.
- Variation: `f = |x − 1/2|` has variation `1` on `[0, 1]` and `B₂ f = x² − x + 1/2` has
  variation `1/2`.
- Zeros: `f = (x − 1/3)(x − 2/3)` takes the values `2/9, 0, 0, 2/9` at the grid of `n = 3`, with
  no sign change, and `B₃ f = (2/9)(3x² − 3x + 1)` has no real zero, though `f` has two zeros in
  `(0, 1)`. For `f = x − 1/2` and `n = 2` the values `−1/2, 0, 1/2` have one sign change and
  `B₂ f = x − 1/2` has one zero.

*Dependencies.* 3.1 and 3.2 use 2.2; 3.3 uses 2.1.

## Layer 4: Voronovskaya's theorem and saturation

### 4.1 Voronovskaya's theorem

- **Voronovskaya's theorem** (`tendsto_mul_eval_bernsteinPoly_sub`): if `|f| ≤ M` on `[0, 1]`,
  `x ∈ (0, 1)`, `f` is differentiable on a neighbourhood of `x` with derivative `f'`, and `f'` has
  derivative `f₂` at `x`, then `n (Bₙ f(x) − f(x)) → x(1 − x) f₂/2` (DeVore–Lorentz, Chapter 10,
  Theorem 3.1, p. 307, proof pp. 307–308; Gupta–Tachev, Theorem 4.1, p. 37; Tikhomirov, §4.5.4,
  p. 126).
- Target in prose: the uniform form, `n (Bₙ f − f) → x(1 − x) f''/2` uniformly on `[0, 1]` for
  `f ∈ C²[0, 1]` (DeVore–Lorentz, Theorem 3.1, last sentence, p. 307); it follows from 4.2 and
  `ω(f'', δ) → 0`.
- Target in prose: the localization principle: if `f₁` and `f₂` are bounded on `[0, 1]` and agree
  on `[a, b]`, then `n (Bₙ f₁(x) − Bₙ f₂(x)) → 0` for `x ∈ (a, b)`. This adapts DeVore–Lorentz,
  (3.3), p. 308, stated for continuous functions: the difference is bounded and vanishes on
  `[a, b]`, so the tail bound of 2.1 with `s = 2` applies to bounded functions as well, and 4.3
  uses that form.

*Proof route* (DeVore–Lorentz, pp. 307–308). Write
`f(t) = f(x) + f'(x)(t − x) + (f₂/2)(t − x)² + h(t − x)(t − x)²` with `h` bounded on `[0, 1]`
(by `M`) and `h(u) → 0` as `u → 0` (Peano's form of Taylor's theorem). Apply `Bₙ` at `x`: the
linear part is reproduced, the quadratic part contributes `Tₙ,₂/n² = x(1 − x)/n`, and
`n ∑ h(k/n − x)(k/n − x)² bₙ,ₖ(x) → 0` by splitting at `|k/n − x| < δ` and using the tail bound of
2.1 (DeVore–Lorentz, (1.7), p. 304). Boundedness of `f` enters only in the tail.

*Needs:* 2.1; Mathlib's Peano remainder (`taylor_isLittleO`).

### 4.2 The quantitative form

- **Videnskij's estimate** (`abs_mul_eval_bernsteinPoly_sub_sub_le`): for `f ∈ C²[0, 1]`,
  `n ≥ 1` and `x ∈ [0, 1]`,
  `|n (Bₙ f(x) − f(x)) − x(1 − x) f''(x)/2| ≤ x(1 − x) ω(f'', √(2/n))`, where `ω(f'', ·)` is the
  modulus of continuity of `f''` on `[0, 1]` (Gupta–Tachev, Theorem 4.2, p. 38).

*Proof route.* Taylor's formula with integral remainder gives
`|f(t) − f(x) − f'(x)(t − x) − f''(x)(t − x)²/2| ≤ ((t − x)²/2) ω(f'', |t − x|)`, and by the
argument of 1.4, `ω(f'', |t − x|) ≤ (1 + (t − x)²/δ²) ω(f'', δ)`. Apply `Bₙ` at `x` with
`δ² = 2/n`, `Tₙ,₂ = nX` and `Tₙ,₄ = 3n²X² + nX(1 − 6X)`: the bound is
`(X/2 + 3X²/4 + X(1 − 6X)/(4n)) ω(f'', δ)`, which is at most `X ω(f'', δ)` because `X ≤ 1/4` and
`n ≥ 1`.

*Needs:* 1.4 (the pointwise bound for `ω`), 2.1; PolynomialInterpolationAndBestApproximation
§5.1; Mathlib `taylor_mean_remainder_lagrange` or the integral form of Taylor's theorem.

### 4.3 The converse and saturation

- **Convexity from the sign of the defect**
  (`convexOn_of_frequently_le_mul_eval_bernsteinPoly_sub`): let `|f| ≤ M` on `[0, 1]`,
  `0 ≤ a`, `b ≤ 1` and `f` continuous on `[a, b]`. If for every `x ∈ (a, b)` and `ε > 0`,
  `n (Bₙ f(x) − f(x)) ≥ −ε` for infinitely many `n`, that is
  `lim supₙ n (Bₙ f(x) − f(x)) ≥ 0`, then `f` is convex on `[a, b]` (DeVore–Lorentz, Chapter 10,
  Theorem 4.3, p. 310, proof pp. 310–311).
- **Saturation** (`tendsto_mul_eval_bernsteinPoly_sub_zero_iff`): for `f` continuous on `[0, 1]`,
  `n (Bₙ f(x) − f(x)) → 0` at every `x ∈ [0, 1]` exactly when `f` is affine on `[0, 1]`
  (DeVore–Lorentz, Chapter 10, §5, p. 311).

*Proof route.* For the converse (DeVore–Lorentz, pp. 310–311): if `f` is not convex, then for
small `ε > 0` neither is `g = f + εx²`, and a parabola `Q(t) = −ε(t − z)² + α(t − z) + f(z)`
touches `f` from above at an interior point `z` of an interval on which `g` lies above a chord.
Extending `f` from that interval to `F ∈ C[0, 1]` with `F ≤ Q` gives
`n (Bₙ F(z) − F(z)) ≤ n (Bₙ Q(z) − Q(z)) = −ε z(1 − z)`, and the localization principle of 4.1
transfers this to `f`, a contradiction. Saturation: affine functions are fixed by every `Bₙ`,
`n ≥ 1`; conversely apply the converse to `f` and to `−f` on `[0, 1]`, so that `f` is convex and
concave, hence affine.

*Needs:* 2.1, 4.1 (localization); Mathlib `ConvexOn`; the extension `F` is built by
hand from `f` on the interval and affine pieces outside it.

### Checks

- `f = x²`: `n (Bₙ f − f) = x(1 − x)` for every `n ≥ 1`, equal to its limit `x(1 − x) · 2/2`,
  and not `→ 0`, as saturation requires of a function that is not affine.
- `f = x³`: `n (Bₙ f − f) = x(1 − x)((3 − 2/n) x + 1/n) → 3x · x(1 − x) = x(1 − x) f''(x)/2`.
- At the endpoints both sides of Voronovskaya's limit vanish for any `f`, because
  `Bₙ f(0) = f(0)` and `Bₙ f(1) = f(1)` for `n ≥ 1`; the headline is stated for interior `x`.
- Boundedness is needed in 4.1: `f(t) = exp(t⁻²)` for `t > 0` and `f(0) = 0` is smooth on
  `(0, 1]`, but at `x = 1/2` the term `f(1/n) bₙ,₁(1/2) = n exp(n²) 2⁻ⁿ` makes
  `n (Bₙ f(1/2) − f(1/2))` unbounded.
- Videnskij at `f = x⁴`, `n = 1`, `x = 1/2`: the left side is `|7/16 − 3/8| = 1/16` and the right
  side is `(1/4) ω(12x², √2) = (1/4) · 12 = 3`. For `f = x²` both sides vanish.
- `n ≥ 1` is needed in 4.2: at `n = 0` the radius is `√(2/0) = 0` in Lean and `ω(f'', 0) = 0`,
  while for `f = x²` at `x = 1/2` the left side is `|0 − (1/4)(2)/2| = 1/4`.
- 4.3 on `f = x³` and `[a, b] = [0, 1]`: `n (Bₙ f − f) = x(1 − x)((3 − 2/n) x + 1/n) ≥ 0` on
  `[0, 1]`, so 4.3 gives the convexity of `x³` on `[0, 1]`. On `[−1, 1]` it would not be convex,
  and the hypothesis `0 ≤ a` excludes that interval.
- `f = −x²` has `n (Bₙ f − f) = −x(1 − x) < 0` on `(0, 1)`, so `Bₙ f < f` there and `f` is not
  convex, by the contrapositive of 3.3 (`f ≤ Bₙ f` for convex `f`); 4.3 does not apply to it.

*Dependencies.* 4.1 uses 2.1; 4.2 uses 1.4, 2.1 and PolynomialInterpolationAndBestApproximation
§5.1; 4.3 uses 2.1 and 4.1.

## Layer 5: Cauchy determinants and the `L²` Müntz theorem

### 5.1 Cauchy's determinant

- **Cauchy's determinant** (`det_cauchy`): over a field, if `aᵢ + bⱼ ≠ 0` for all `i, j`, then
  `det (1/(aᵢ + bⱼ)) = ∏_{i<j} (aⱼ − aᵢ)(bⱼ − bᵢ) / ∏_{i,j} (aᵢ + bⱼ)` (DeVore–Lorentz,
  Chapter 11, (5.9), p. 346, proof pp. 346–347; Borwein–Erdélyi, §4.2, E.2 b], p. 177).

*Proof route* (DeVore–Lorentz, pp. 346–347). Subtract the last row from the others and factor
out `∏_{i<n} (aₙ − aᵢ)/∏ₖ (aₙ + bₖ)`, so that the last row becomes all ones; subtract the last
column from the others and factor out `∏_{j<n} (bₙ − bⱼ)/∏ᵢ (aᵢ + bₙ)`; the remaining matrix is
block triangular with the Cauchy matrix of size `n − 1`. Induct on `n`.

*Needs:* Mathlib `Matrix.det_succ_row`, `Matrix.det_updateRow_add_smul_self` and the block
triangular determinant `Matrix.det_fromBlocks_zero₂₁`.

### 5.2 The `L²` distance from a power to a span of powers

- **Gram determinant and distance** (`det_gram_sumElim_eq_mul_infDist_sq`): in an inner product
  space over `ℝ` or `ℂ`, for vectors `v₀, …, vₙ₋₁` and `g`,
  `det G(v₀, …, vₙ₋₁, g) = det G(v₀, …, vₙ₋₁) · dist(g, span(v₀, …, vₙ₋₁))²`, with `G` the Gram
  matrix; for linearly independent `vₖ` this is the ratio form of DeVore–Lorentz, Chapter 11,
  Proposition 5.3, p. 346, and Borwein–Erdélyi, §4.2, E.2 a], p. 176, and for dependent `vₖ`
  both sides are `0`.
- **Exact distance** (`iInf_integral_sq_rpow_sub_sum`): for `q > −1/2` and distinct
  `λ₀, …, λₙ₋₁ > −1/2`,
  `inf_c ∫₀¹ (x^q − ∑ₖ cₖ x^λₖ)² dx = (2q + 1)⁻¹ ∏ₖ ((q − λₖ)/(q + λₖ + 1))²`
  (DeVore–Lorentz, Chapter 11, Theorem 5.4, p. 346, proof p. 347; Borwein–Erdélyi, §4.2,
  E.2 c], p. 177).

*Proof route.* Gram determinant and distance: if the `vₖ` are linearly dependent, so is the
completed family, and both determinants vanish by
`Matrix.det_gram_ne_zero_iff_linearIndependent`. Otherwise `A = G(v₀, …, vₙ₋₁)` is invertible
and `G(v₀, …, vₙ₋₁, g)` is the block matrix `[[A, b], [b*, ‖g‖²]]` with `bₖ = ⟪vₖ, g⟫`, so its
determinant is `det A · (‖g‖² − b* A⁻¹ b)` by the Schur complement (`Matrix.det_fromBlocks₁₁`).
With `c = A⁻¹ b`, `p = ∑ₖ cₖ vₖ` is the orthogonal projection of `g` to the span `K`, since
`⟪vₖ, g − p⟫ = 0`, and `‖g‖² − b* A⁻¹ b = ‖g − p‖²`, which is `dist(g, K)²` by
`Submodule.norm_starProjection_eq_infDist` applied to `Kᗮ`.

Exact distance: in `L²[0, 1]`, `⟨x^α, x^β⟩ = 1/(α + β + 1)` for `α, β > −1/2` (Mathlib
`integral_rpow`), so the Gram matrix of powers is a Cauchy matrix with `aᵢ = λᵢ + 1/2` and
`bⱼ = λⱼ + 1/2`. By the first headline the squared distance is the ratio of the Gram
determinants of `x^λ₀, …, x^λₙ₋₁, x^q` and `x^λ₀, …, x^λₙ₋₁`; evaluate both by 5.1 and cancel.
If `q` equals some `λₖ` both sides are `0`.

*Needs:* 5.1; Mathlib `Matrix.gram`, `Matrix.det_gram_ne_zero_iff_linearIndependent`,
`Matrix.fromBlocks`, `Matrix.det_fromBlocks₁₁`, `Submodule.norm_starProjection_eq_infDist`,
`integral_rpow`.

### 5.3 The full Müntz theorem in `L²[0, 1]`

- **Full Müntz theorem in `L²`** (`forall_exists_eLpNorm_sub_lt_iff_not_summable`): for an
  injective sequence `λₖ > −1/2`, the span of the `x^λₖ` is dense in `L²[0, 1]` exactly when
  `∑ₖ (2λₖ + 1)/((2λₖ + 1)² + 1) = ∞` (Borwein–Erdélyi, Theorem 4.2.2, p. 171, proof
  pp. 173–174; DeVore–Lorentz, Chapter 11, Theorem 5.1, p. 345, and p. 347, for increasing
  `λₖ → ∞`; Müntz, Szász).

*Proof route* (Borwein–Erdélyi, pp. 173–174). By Weierstrass' theorem and density of continuous
functions in `L²`, density holds exactly when every `x^m`, `m ∈ ℕ` not among the `λₖ`, is in the
closed span. By 5.2 that happens exactly when `∏ₖ |m − λₖ|/(m + λₖ + 1) → 0` over the first `n`
exponents, that is
`∏_{λₖ > m} (1 − (2m + 1)/(m + λₖ + 1)) ∏_{λₖ ≤ m} (1 − (2λₖ + 1)/(m + λₖ + 1)) → 0`.
Splitting the exponents into those near `−1/2` and the large ones, this divergence to `0` is
equivalent to `∑ (2λₖ + 1) = ∞` over the exponents in `(−1/2, m]` or `∑ 1/(2λₖ + 1) = ∞` over
the others, which together are the stated condition.

*Needs:* 5.2; Mathlib `polynomialFunctions_closure_eq_top`,
`MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`, infinite products of reals
and `Real.add_one_le_exp` for the bounds `1 − u ≤ exp(−u)` on the
partial products.

### Checks

- Cauchy with `a = (0, 1)`, `b = (1, 2)`: `det [[1, 1/2], [1/2, 1/3]] = 1/12` and the right side
  is `(1 · 1)/(1 · 2 · 2 · 3) = 1/12`. With `a = (0, 1, 2)`, `b = (1, 2, 3)` it is the `3 × 3`
  Hilbert matrix, determinant `1/2160`.
- `aᵢ + bⱼ ≠ 0` is needed in 5.1: for `a = (0, 1)`, `b = (0, −1)` Lean's `0⁻¹ = 0` gives the
  matrix `[[0, −1], [1, 0]]` of determinant `1`, while the right side is `(−1)/0 = 0`.
- Gram determinant and distance in `ℝ²` with `v₀ = (1, 0)`, `g = (2, 2)`:
  `det [[1, 2], [2, 8]] = 4 = 1 · 2²`. Negative control: the distance itself, `2`, in place of its
  square fails.
- Gram determinant and distance with no `vₖ`: `det G(g) = ‖g‖²`, the squared distance to `{0}`;
  with `v = (u, u)` both sides are `0`.
- 5.2 with `q = 1/2`, `λ = (0, 1, 2)`: the squared distance is `1/2450`; with `q = 3`,
  `λ = (0, 1, 2)` it is `(1/7)(3/4)²(2/5)²(1/6)² = 1/2800`; with no exponents it is
  `‖x^q‖² = 1/(2q + 1)`.
- Injectivity is needed in 5.2: for `q = 1` and `λ = (0, 0)` the span is that of `1`, with
  squared distance `(1/3)(1/2)² = 1/12`, while the formula would give `(1/3)(1/2)⁴ = 1/48`.
- 5.3 with `λₖ = k` is Weierstrass' theorem in `L²`; with `λₖ = k²` the series converges, and
  `x²` (`2` is not a square) is at the positive distance `(1/√5) ∏ₖ |2 − k²|/(k² + 3)` from the
  span, by 5.2, since the product converges to a nonzero limit; with
  `λₖ = −1/2 + 2⁻ᵏ` the series `∑ 2¹⁻ᵏ/(4¹⁻ᵏ + 1)` converges, so the span is not dense, although
  `∑ 1/(λₖ + 1/2) = ∞`.

*Dependencies.* 5.1 uses only Mathlib; 5.2 uses 5.1; 5.3 uses 5.2.

## Layer 6: Uniform and `Lᵖ` Müntz theorems

### 6.1 Golitschek's estimate

- **Golitschek's estimate** (`exists_abs_rpow_sub_sum_le_prod`): for `q ≥ 0` and distinct
  `λ₀, …, λₙ₋₁ > 0` there are coefficients `cₖ` with
  `|x^q − ∑ₖ cₖ x^λₖ| ≤ ∏ₖ |1 − q/λₖ|` for all `x ∈ [0, 1]` (DeVore–Lorentz, Chapter 11, (5.3)
  in the proof of Proposition 5.2, p. 345; Borwein–Erdélyi, §4.2, E.1 a], p. 175). DeVore and
  Lorentz state the bound for increasing `λₖ` and `q` different from every `λₖ`; the form here,
  with any finite distinct positive `λₖ` and any `q ≥ 0`, is the same induction (when `q = λₖ`
  the bound is `0` and `cₖ = 1` attains it).

*Proof route* (v. Golitschek). Put `Q₀ = x^q` and
`Qₖ₊₁(x) = (λₖ − q) x^λₖ ∫ₓ¹ Qₖ(t) t^(−1−λₖ) dt`. By induction `Qₖ` is `x^q` minus a combination of
`x^λ₀, …, x^λₖ₋₁` (distinctness makes every integral a power, with no logarithm), and
`‖Qₖ₊₁‖ ≤ |λₖ − q| ‖Qₖ‖ ∫ₓ¹ x^λₖ t^(−1−λₖ) dt ≤ |1 − q/λₖ| ‖Qₖ‖` on `[0, 1]`. When `λₖ → ∞` and
`∑ 1/λₖ = ∞` the product tends to `0` for every `q`, which alone proves the sufficiency half of
6.2 for such sequences; for bounded sequences it need not (see the Checks), and 6.2 goes through
5.3 instead.

*Needs:* Mathlib `integral_rpow` and interval-integral estimates
(`intervalIntegral.norm_integral_le_integral_norm`).

### 6.2 The Müntz–Szász theorem in `C[0, 1]`

- **Müntz–Szász theorem** (`dense_span_one_rpow_iff`): for an injective sequence `λₖ ≥ δ > 0`,
  the span of `1` and the `x^λₖ` is dense in `C[0, 1]` exactly when `∑ₖ 1/λₖ = ∞`
  (DeVore–Lorentz, Chapter 11, Theorem 5.1, p. 345, for increasing `λₖ → ∞`; Borwein–Erdélyi,
  Theorem 4.2.1 and the remark after it, p. 171; Tikhomirov, Theorem 27, p. 125).

*Proof route* (Borwein–Erdélyi, p. 173). The substitution `x = t^(1/δ)` is an isometric
automorphism of `C[0, 1]` that fixes `1` and turns `x^λ` into `t^(λ/δ)`, and it multiplies
`∑ 1/λₖ` by `δ`; so assume `λₖ ≥ 1`. For `λ ≥ 1`,
`1/(5λ) ≤ (2λ − 1)/((2λ − 1)² + 1) ≤ 2/λ` and `(2λ + 1)/((2λ + 1)² + 1) ≤ 1/(2λ)`, so the
divergence conditions of 5.3 for the exponents `λₖ − 1` and for `λₖ` are both comparable with
`∑ 1/λₖ = ∞`. Sufficiency: for `m ≥ 1`, by Cauchy–Schwarz on `[0, 1]`,
`|x^m − ∑ cₖ x^λₖ| ≤ ∫₀ˣ |m t^(m−1) − ∑ cₖ λₖ t^(λₖ−1)| dt ≤ ‖m t^(m−1) − ∑ cₖ λₖ t^(λₖ−1)‖₂`
(Borwein–Erdélyi, (4.2.1)), and the right side can be made small by 5.3 for the exponents
`λₖ − 1 ≥ 0`; so every `x^m` is in the closure, and Mathlib's Weierstrass theorem finishes.
Necessity: `‖·‖₂ ≤ ‖·‖∞` on `[0, 1]` (Borwein–Erdélyi, (4.2.2)), so uniform density gives density
in `L²[0, 1]`, and 5.3 for the injective exponents `0, λ₀, λ₁, …` gives
`∑ (2λₖ + 1)/((2λₖ + 1)² + 1) = ∞`, hence `∑ 1/λₖ = ∞`.

*Needs:* 5.3; Mathlib `polynomialFunctions_closure_eq_top`, `integral_rpow`.

### 6.3 The Müntz theorem in `Lᵖ[0, 1]`

- **Müntz theorem in `Lᵖ`** (`forall_exists_eLpNorm_sub_lt_iff_not_summable_one_div`): for
  `1 ≤ p < ∞` and an injective sequence of exponents each equal to `0` or at least `δ > 0`, the
  span of the `x^λₖ` is dense in `Lᵖ[0, 1]` exactly when `∑ₖ 1/λₖ = ∞`, where a zero exponent
  contributes `1/0 = 0` (DeVore–Lorentz, Chapter 11, Theorem 5.1, p. 345, with the remarks on
  p. 345 and p. 347). In `Lᵖ` the bound `δ` is a convenience of the route, not a restriction of
  the theorem: by Borwein–Erdélyi, Theorem 4.2.4, p. 172, the equivalence holds for every
  injective sequence of nonnegative exponents (see Beyond).

*Proof route.* Sufficiency from 6.2: the positive exponents form an injective sequence bounded
below by `δ` with `∑ 1/λₖ = ∞`, so the span of `1` and their powers is uniformly dense. A
continuous `g` with `g(0) = 0` is within `ε` of some `c + ∑ cₖ x^λₖ`; evaluating at `0` gives
`|c| ≤ ε`, so `∑ cₖ x^λₖ` is within `2ε` of `g` uniformly, hence in `Lᵖ`. The continuous
functions vanishing at `0` are dense in `Lᵖ[0, 1]` for `p < ∞`. Necessity (DeVore–Lorentz,
p. 347): on `[0, 1]`, `‖·‖₁ ≤ ‖·‖ₚ`, so the span is dense in `L¹`; integrating,
`|∫₀ˣ g − ∑ cₖ x^(λₖ+1)/(λₖ + 1)| ≤ ‖g − ∑ cₖ t^λₖ‖₁`, so with `g = m t^(m−1)` every `x^m`,
`m ≥ 1`, is a uniform limit of combinations of the `x^(λₖ+1)`; with Weierstrass the span of the
`x^(λₖ+1)` is dense in `L²[0, 1]`, and 5.3 for the exponents `λₖ + 1` gives
`∑ (2λₖ + 3)/((2λₖ + 3)² + 1) = ∞`, which forces `∑ 1/λₖ = ∞` because each term is at most
`1/(2λₖ)` when `λₖ > 0` and the zero exponent contributes one finite term.

*Needs:* 5.3, 6.2; Mathlib `MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`,
`MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `polynomialFunctions_closure_eq_top`.

### 6.4 The closure of a nondense Müntz space

- **Clarkson–Erdős theorem** (`mem_topologicalClosure_span_pow_iff`): for strictly increasing
  natural exponents `λₖ` with `∑ₖ 1/λₖ < ∞`, a function `f ∈ C[0, 1]` lies in the uniform closure
  of the span of the `x^λₖ` exactly when there are `aₖ` with `f(x) = ∑ₖ aₖ x^λₖ` for every
  `x ∈ [0, 1)` (DeVore–Lorentz, Chapter 11, Theorem 6.2, p. 350, proof p. 350, with Lemma 6.1,
  p. 349; Borwein–Erdélyi, §4.2, E.3 e], p. 178).

*Proof route* (DeVore–Lorentz, pp. 348–350). From 5.2, the `L²` distance `d(λₖ, Λₖ)` from
`x^λₖ` to the span of the other powers satisfies `d ≥ (1 − ε)^λₖ` for large `λₖ` (Lemma 6.1,
p. 349), so the coefficients of approximants converge and grow at most like `(1 − ε)^(−λₖ)`; the
limit power series has radius at least `1` and equals `f` on `[0, 1)`. Conversely, `f(θx) → f(x)`
uniformly as `θ → 1⁻` by uniform continuity, and `f(θx)` is a uniform limit of partial sums.

*Needs:* 5.2; Mathlib power series and uniform continuity on compact sets
(`CompactSpace.uniformContinuous_of_continuous`).

### Checks

- Golitschek with `q = 1/2`, `λ = (1, 2)`: the construction gives
  `Q₂ = √x + x²/2 − 3x/2`, of uniform norm `0.174…` against the bound `(1/2)(3/4) = 3/8`; with
  `q = 3`, `λ = (1, 2)`, `Q₂ = x³ − 2x² + x`, norm `4/27`, against `2 · 1/2 = 1`.
- Injectivity is needed in 6.1: with `λ = (1, 1, 1)` and `q = 1/2` the bound is `1/8`, but the
  span is that of `x`, and the best uniform approximation of `√x` by `cx` on `[0, 1]` has error
  `(√2 − 1)/2 = 0.207…`.
- `q = 0`: the bound is `1`, and `c = 0` meets it with error exactly `1`.
- 6.2 with `λₖ = k + 1` is Weierstrass' theorem; `λₖ = 2ᵏ` gives a summable series and a
  nondense span.
- 6.1's product does not prove 6.2 for bounded exponents: `λₖ = 1 + 1/(k + 1)` satisfies the
  hypotheses of 6.2 with `δ = 1` and `∑ 1/λₖ = ∞`, so the span is dense, but for `q = 3` every
  factor `|1 − 3/λₖ|` with `k ≥ 1` is at least `1`, and the products over the first `5, 10, 20, 40`
  exponents are `1.31, 16.4, 6260, 2.4 · 10⁹`.
- The bound `δ` is needed in 6.2: `λₖ = 2⁻ᵏ` has `∑ 1/λₖ = ∞`, but `∑ λₖ/(λₖ² + 1) < ∞`, so by
  the full Müntz theorem (Borwein–Erdélyi, Theorem 4.2.1, p. 171) the span is not dense.
- 6.3 excludes `p = ∞`: no span of continuous functions is dense in `L^∞[0, 1]`.
- In 6.3 the bound `δ` is not needed: `λₖ = 2⁻ᵏ` has `∑ 1/λₖ = ∞`, and the span is dense in
  `L²[0, 1]` by 5.3, since `(2λₖ + 1)/((2λₖ + 1)² + 1) → 1/2`, while in `C[0, 1]` the same
  sequence gives a nondense span.
- 6.4 with `λₖ = k²`: `x²` is not in the closure, since a power series `∑ₖ aₖ x^(k²)` equal to
  `x²` on `[0, 1)` would have all coefficients `0` by uniqueness of power series, and `2` is not a
  square.

*Dependencies.* 6.1 uses only Mathlib; 6.2 uses 5.3; 6.3 uses 5.3 and 6.2; 6.4 uses 5.2.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the boundedness of positive linear maps of spaces of continuous functions, Korovkin's theorem
  on compact spaces, intervals, the circle and compact subsets of `ℝᵈ`, and the quantitative
  estimate on an interval (Layer 1);
- `bernsteinPoly` and `bernsteinCentralMoment` with their recurrence, growth and tail bounds,
  the derivative formula, Taylor expansion and degrees, and simultaneous approximation (Layer 2);
- preservation of monotonicity, strict monotonicity, convexity and monotonicity of order `k`,
  the variation-diminishing property, the Pólya–Schoenberg bound on zeros, Averbach's formula and
  the monotone decrease for convex functions (Layer 3);
- Voronovskaya's theorem in pointwise, uniform and quantitative form, the localization principle,
  the converse for convexity and the saturation theorem (Layer 4);
- Cauchy's determinant, the Gram-determinant formula for the distance to a span, the exact `L²`
  distance from a power to a span of powers and the full `L²` Müntz theorem (Layer 5);
- Golitschek's estimate, the Müntz–Szász theorem in `C[0, 1]` and `Lᵖ[0, 1]` and the
  Clarkson–Erdős theorem (Layer 6).

**Not owned here.**

- Formalized in Mathlib and consumed, not restated: the Bernstein basis and its sums, uniform
  convergence of `bernsteinApproximation`, Weierstrass' and Stone–Weierstrass' theorems,
  Descartes' rule of signs, Gram matrices.
- Formalized in Tau Ceti: the Gram determinant of a family completed by further vectors, as the
  Gram determinant of the family times that of the projections of the further vectors to the
  orthogonal complement of its span, and the diagonal of the inverse Gram matrix of a linearly
  independent family as the reciprocal squared distances of its members from the span of the
  others. With one further vector the first is the Gram-determinant distance formula of 5.2 in
  another form (the squared norm of a projection in place of a squared distance); the form of 5.2
  is the one its route and the Müntz theorems use.
- [PolynomialInterpolationAndBestApproximation][PIBA] owns the modulus of continuity and its
  scaling inequality (§5.1), Jackson's theorem (§5.2) and Popoviciu's rate
  `‖Bₙ f − f‖ ≤ (3/2) ω(f, 1/√n)` (§5.3). The bound `(5/4) ω(f, 1/√n)` of the Checks of Layer 1
  is an instance of 1.4, not a target, and is sharper than the rate of §5.3.
- [HankelFormsAndRealMomentProblems][HANKEL] owns the Hausdorff moment problem, whose proof uses
  the Bernstein basis.
- [ToeplitzOperators][TOE] §1.2 owns the Fejér means on the circle and their `L¹` convergence;
  their uniform convergence for continuous functions is an application of 1.3 and is not a
  target here.

## Exact supplier contracts

### From Mathlib

- `PositiveLinearMap` (`Mathlib/Algebra/Order/Module/PositiveLinearMap.lean`): linear maps that
  are order homomorphisms, notation `E →ₚ[R] F`. Used throughout Layer 1.
- `banach_steinhaus` (`Mathlib/Analysis/Normed/Operator/BanachSteinhaus.lean`): the uniform
  boundedness principle. Used in a Check of Layer 1 only.
- `bernsteinPolynomial`, `bernsteinPolynomial.sum`, `bernsteinPolynomial.sum_smul`,
  `bernsteinPolynomial.variance`, `bernsteinPolynomial.derivative_succ`,
  `bernsteinPolynomial.derivative_zero` (`Mathlib/RingTheory/Polynomial/Bernstein.lean`): the
  basis, its sums `∑ bₙ,ᵥ = 1`, `∑ ν bₙ,ᵥ = nX`, `∑ (nX − ν)² bₙ,ᵥ = nX(1 − X)`, and its
  derivatives. Used in Layers 2–4.
- `bernsteinApproximation`, `bernstein_nonneg`, `bernsteinApproximation_uniform`
  (`Mathlib/Analysis/SpecialFunctions/Bernstein.lean`). Used in §§2.1, 2.3, 3.1.
- `polynomialFunctions_closure_eq_top` (`Mathlib/Topology/ContinuousMap/Weierstrass.lean`):
  Weierstrass' theorem. Used in Layers 5–6.
- `fwdDiff`, `fwdDiff_iter_eq_sum_shift`, `Polynomial.fwdDiff_iter_degree_eq_factorial`,
  `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt` (`Mathlib/Algebra/Group/ForwardDiff.lean`):
  forward differences. Used in §2.2.
- `Polynomial.signVariations`, `Polynomial.roots_countP_pos_le_signVariations`
  (`Mathlib/Algebra/Polynomial/RuleOfSigns.lean`): Descartes' rule of signs. Used in §3.2.
- `eVariationOn` (`Mathlib/Topology/EMetricSpace/BoundedVariation.lean`). Used in §3.2.
- `ConvexOn.map_sum_le`, `StrictConvexOn.map_sum_lt` (`Mathlib/Analysis/Convex/Jensen.lean`),
  `convexOn_of_deriv2_nonneg`. Used in §§3.1, 3.3.
- `taylor_mean_remainder_lagrange` (`Mathlib/Analysis/Calculus/Taylor.lean`). Used in §4.2.
- `Matrix.gram`, `Matrix.det_gram_ne_zero_iff_linearIndependent`
  (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`), `Matrix.fromBlocks`,
  `Matrix.det_fromBlocks₁₁` (`Mathlib/LinearAlgebra/Matrix/SchurComplement.lean`),
  `Submodule.norm_starProjection_eq_infDist`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`). Used in §5.2.
- `integral_rpow` (`Mathlib/Analysis/SpecialFunctions/Integrals/Basic.lean`):
  `∫ₐᵇ x^r = (b^(r+1) − a^(r+1))/(r + 1)` for `r > −1`. Used in §§5.2, 6.1.
- `MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`
  (`Mathlib/MeasureTheory/Function/ContinuousMapDense.lean`): density of continuous compactly
  supported functions in `Lᵖ`, `p < ∞`. Used in §§5.3, 6.3.
- `Real.Angle.cos`, `Real.Angle.sin` with `Real.Angle.continuous_cos`,
  `Real.Angle.continuous_sin` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Angle.lean`).
  Used in §1.3.

### From Tau Ceti

- None.

### From other roadmaps

- [PolynomialInterpolationAndBestApproximation][PIBA] §5.1: the definition of the modulus of
  continuity, of which `Suggested.lean` carries a verbatim local copy, and its scaling inequality
  `ω(f, λδ) ≤ (1 + λ) ω(f, δ)` for continuous `f` on `[a, b]` and `λ ≥ 0`. Used in §§1.4 and 4.2.
- [RungePhenomenonAndLebesgueConstants][RPL] §2.1 and §2.5: the Lebesgue constant as the norm
  of interpolation, and the lower bound `(2/π) log n` for the Lebesgue constant of the Chebyshev
  points. Used in a Check of Layer 1 only.

## Beyond this roadmap

- **The full Müntz theorems** for arbitrary distinct positive exponents in `C[0, 1]`, with the
  condition `∑ λₖ/(λₖ² + 1) = ∞` (Borwein–Erdélyi, Theorem 4.2.1, p. 171), and in
  `Lᵖ[0, 1]` for exponents `> −1/p` (Borwein–Erdélyi, Theorems 4.2.3–4.2.4, p. 172); the Müntz
  theorem on intervals `[a, b]` with `a > 0` (Clarkson–Erdős, Schwartz); Golitschek's sharper
  estimate (DeVore–Lorentz, Chapter 11, Theorem 5.5, p. 347); approximation by exponential sums
  on `[0, ∞]` (DeVore–Lorentz, p. 347).
- **Korovkin systems** formed by Chebyshev systems of three functions (Tikhomirov, Theorem 76,
  p. 179), Korovkin's saturation theorem for positive polynomial operators (Tikhomirov,
  Theorem 77, p. 179), and quantitative Korovkin theorems in `Lᵖ` (Berens and DeVore).
- **Saturation classes**: the saturation class of the Bernstein operators is `W²_∞` with
  `‖f''‖_∞ ≤ M` exactly when `|f − Bₙ f| ≤ M x(1 − x)/(2n)` (DeVore–Lorentz, Chapter 10,
  Theorem 5.1, p. 311), the Kantorovich polynomials and their saturation (Chapter 10, §6), and
  the characterization of approximation spaces of the Bernstein operators by the Ditzian–Totik
  modulus (Chapter 10, §7; Bustamante).
- **Higher-order Voronovskaya expansions and linear combinations of positive operators**
  (Gupta–Tachev, Chapters 4–6), and Bernstein operators on simplices and cubes.

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0, commit
  f2c08ab; design ideas and provenance): `CKMA/Analysis/Approximation/Korovkin.lean` proves the
  interval form of 1.3 for monotone linear maps, along any filter;
  `CKMA/Analysis/Approximation/Polynomial/Muntz.lean` proves the `C[0, 1]` form of 6.2 for strictly
  increasing exponents with `λ₀ > 0`, through the `L²` residual of 5.2. They are the starting
  point for §1.3 and §§5.2, 6.2, with positivity moved to Mathlib's `PositiveLinearMap` and the
  exponents generalized to injective sequences bounded below.

[PIBA]: ../PolynomialInterpolationAndBestApproximation/README.md
[RPL]: ../RungePhenomenonAndLebesgueConstants/README.md
[HANKEL]: ../HankelFormsAndRealMomentProblems/README.md
[TOE]: ../OperatorTheory/ToeplitzOperators/README.md

## References

- J. M. Borwein and T. Erdélyi, *Polynomials and Polynomial Inequalities*, Graduate Texts in
  Mathematics 161, Springer, New York, 1995. Used: §4.1, E.3 (Korovkin's first and second
  theorems), p. 163, hints pp. 163–164; E.4, p. 164; §4.2, Theorems 4.2.1–4.2.2, p. 171;
  Theorems 4.2.3–4.2.4, p. 172; proofs pp. 172–174; E.1 a], p. 175; E.2 a], p. 176; E.2 b]–c],
  p. 177; E.3 e], p. 178.
- R. A. DeVore and G. G. Lorentz, *Constructive Approximation*, Grundlehren der mathematischen
  Wissenschaften 303, Springer, Berlin, 1993. Used: Chapter 1, §3, p. 8, (3.1), p. 8, Theorem 3.1,
  pp. 8–9, proof pp. 9–10, examples and Theorem 3.2, p. 10; Chapter 10, §1 and Theorem 1.1,
  p. 303, proof pp. 303–304, (1.5)–(1.7), p. 304, (2.1)–(2.2), p. 305, (2.3)–(2.5) and
  Theorem 2.1, p. 306, proof pp. 306–307, (2.6), p. 307, Theorem 3.1, p. 307, proof
  pp. 307–308, (3.3) and Theorem 3.3, p. 308, proof p. 309, Theorem 4.1, p. 309, proof p. 310,
  Corollary 4.2 and Theorem 4.3, p. 310, proof pp. 310–311, §5 and Theorem 5.1,
  p. 311; Chapter 11, Theorem 5.1 and Proposition 5.2, p. 345, Proposition 5.3, Theorem 5.4 and
  (5.9), p. 346, proofs pp. 346–347, Theorem 5.5, p. 347, Lemma 6.1, p. 349, Theorem 6.2, p. 350.
- J. de Villiers, *Mathematics of Approximation*, Mathematics Textbooks for Science and
  Engineering 1, Atlantis Press, Paris, 2012. Used: (3.3.1), p. 53; Theorem 3.4.2, p. 63, proof
  pp. 63–66, (3.4.15)–(3.4.16), p. 64, (3.4.18), p. 65; Theorem 3.4.3 and (3.4.27), p. 66.
- V. Gupta and G. Tachev, *Approximation with Positive Linear Operators and Linear Combinations*,
  Developments in Mathematics 50, Springer, Cham, 2017. Used: Theorem 4.1, p. 37; Theorem 4.2,
  p. 38.
- V. M. Tikhomirov, *Approximation Theory*, in R. V. Gamkrelidze (ed.), *Analysis II*,
  Encyclopaedia of Mathematical Sciences 14, Springer, Berlin, 1990. Used: §4.5.1, Theorem 27,
  p. 125; §4.5.4, p. 126; Chapter 2, §7.1, Theorems 76–77, p. 179.
- Attributions made in prose without a locator: P. P. Korovkin and H. Bohman (the theorems of
  Layer 1, 1953–1957); O. Shisha and B. Mond (estimates of the type of 1.4, 1968);
  E. V. Voronovskaya
  (4.1, 1932); V. S. Videnskij (4.2, 1985); G. Pólya and I. J. Schoenberg (3.2); A. Cauchy
  (5.1); Ch. H. Müntz and O. Szász (5.3, 6.2, 1914–1916); M. v. Golitschek (6.1); J. A. Clarkson
  and P. Erdős (6.4, 1943).
