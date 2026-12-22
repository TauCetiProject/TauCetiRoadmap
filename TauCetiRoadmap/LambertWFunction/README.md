# Roadmap: the Lambert W function

**Summary.** The function `w ↦ w eʷ` decreases on `(−∞, −1]` from `0` to its minimum `−1/e` and
increases on `[−1, ∞)` from `−1/e` to `∞`. Its two real inverses are the Lambert W function: the
principal branch `W₀ : [−1/e, ∞) → [−1, ∞)` and the lower branch `W₋₁ : [−1/e, 0) → (−∞, −1]`.
This roadmap builds both branches on the real line and their classical theory: inverse relations,
monotonicity, continuity and limits, the real solutions of `w eʷ = x`, the derivative, convexity
and an explicit primitive, the Maclaurin series of `W₀`, explicit two-sided bounds, the solution
of the equations `a x + b log x = c`, and the infinite power tower.

Headline theorems:

- **Maclaurin series.** For real `|x| < 1/e`, `W₀(x) = ∑_{n ≥ 1} (−n)ⁿ⁻¹ xⁿ / n!`, and the series
  diverges for `|x| > 1/e`.
- **Hoorfar–Hassani bounds.** For `x ≥ e`, with `L₁ = log x` and `L₂ = log log x`,
  `L₁ − L₂ + L₂/(2L₁) ≤ W₀(x) ≤ L₁ − L₂ + (e/(e − 1)) L₂/L₁` and `W₀(x) ≤ L₁ − L₂/2`; hence
  `W₀(x) − (L₁ − L₂) → 0` as `x → ∞`.
- **Chatzigeorgiou's bounds.** For `u > 0`,
  `−1 − √(2u) − u < W₋₁(−e^(−u−1)) < −1 − √(2u) − 2u/3`.
- **The power tower.** For `a > 0`, the sequence `1, a, a^a, a^(a^a), …` converges exactly when
  `e^(−e) ≤ a ≤ e^(1/e)`; its limit is then `e^(−W₀(−log a))`, and it tends to `∞` for
  `a > e^(1/e)`.

The Maclaurin series rests on the functional equation `T = X e^T` of the formal tree function,
stated by the roadmap FormalLagrangeInversion; the step from that formal identity to the analytic
statement is done here. The analytic tree function of a general variety of trees, with its
square-root singularity, belongs to AnalyticCombinatoricsSingularityAnalysis and is not restated.
Everything else rests on Mathlib's real exponential and logarithm, the mean value theorem, the
fundamental theorem of calculus and Mathlib's ratio test and termwise differentiation of series.

Layer 1 defines the branches and proves that they are the inverses. Layer 2 is calculus:
derivative, convexity and the primitive `(W² − W + 1) e^W`. Layer 3 is the Maclaurin series.
Layer 4 gives the explicit inequalities. Layer 5 solves `a x + b log x = c` and treats the power
tower and its limit.

## Conventions

- **Branches.** `lambertW` is `W₀` and `lambertWNegOne` is `W₋₁`. `lambertW x` is the supremum of
  `{w ≥ −1 | w eʷ ≤ x}` and `lambertWNegOne x` the infimum of `{w ≤ −1 | w eʷ ≤ x}`. On their
  domains `[−1/e, ∞)` and `[−1/e, 0)` these are the inverses of 1.1 and 1.2. Off them the sets are
  empty or unbounded below, and both definitions return `0`; no theorem uses those values.
- **Notation.** `e = exp 1` and `1/e` is written `exp (−1)` in Lean. `log` is `Real.log`.
  `a ^ t` for real `t` is `Real.rpow` and is used only for `a > 0`. `h(w) = w eʷ` throughout.
- **Logarithmic form.** For `x > 0`, `W₀(x) > 0` and taking logarithms in `W₀(x) e^(W₀(x)) = x`
  gives `log W₀(x) = log x − W₀(x)`; the routes of Layer 4 use this identity.
- **Series index.** In 3.1 the sum runs over `n ≥ 0` and the `n`-th term is the term of
  `x^(n+1)`, so no junk value of `(−0)^(0−1)` enters.

## Layer 1: the two real branches

### 1.1 The principal branch

**Definition** (`lambertW`): `W₀(x) = sup {w | −1 ≤ w, w eʷ ≤ x}`.

**Theorem** (`lambertW_invOn`). `W₀` maps `[−1/e, ∞)` into `[−1, ∞)`; `W₀(w eʷ) = w` for every
`w ≥ −1` and `W₀(x) e^(W₀(x)) = x` for every `x ≥ −1/e`; `W₀` is strictly increasing and
continuous on `[−1/e, ∞)`, and `W₀(x) → ∞` as `x → ∞`.

PaperLib proves these properties for its `Real.lambertW` (Scope and ownership).

*Needs:* Mathlib `intermediate_value_Icc`, `strictMonoOn_of_deriv_pos`,
`StrictMonoOn.continuousWithinAt_right_of_surjOn`,
`StrictMonoOn.continuousWithinAt_left_of_surjOn`. (Proved here.)

*Route.* `h′(w) = (1 + w) eʷ > 0` for `w > −1`, so `h` is strictly increasing on `[−1, ∞)`
(`strictMonoOn_of_deriv_pos`), with `h(−1) = −1/e`. For `x ≥ −1/e` put `b = |x|`; then
`h(b) = |x| e^|x| ≥ |x| ≥ x` and `h(−1) ≤ x`, so the intermediate value theorem on `[−1, b]` gives
`w₀ ≥ −1` with `h(w₀) = x`. By strict monotonicity the set `{w ≥ −1 | h(w) ≤ x}` is `[−1, w₀]`,
so its supremum is `w₀`. This gives the mapping property and `h(W₀(x)) = x`; applied to `x = h(w)`
with `w ≥ −1` it gives `W₀(h(w)) = w`. `W₀` is strictly increasing as the inverse of a strictly
increasing map. It maps `[−1/e, ∞)` onto `[−1, ∞)`, so the two one-sided continuity lemmas apply
at each point (at `−1/e` only the right-hand one is needed). Finally `W₀(x) ≥ w` whenever
`x ≥ h(w)`, so `W₀(x) → ∞`.

### 1.2 The lower branch

**Definition** (`lambertWNegOne`): `W₋₁(x) = inf {w | w ≤ −1, w eʷ ≤ x}`.

**Theorem** (`lambertWNegOne_invOn`). `W₋₁` maps `[−1/e, 0)` into `(−∞, −1]`; `W₋₁(w eʷ) = w` for
every `w ≤ −1` and `W₋₁(x) e^(W₋₁(x)) = x` for every `x ∈ [−1/e, 0)`; `W₋₁` is strictly decreasing
and continuous on `[−1/e, 0)`, and `W₋₁(x) → −∞` as `x → 0⁻`.

PaperLib proves these properties for its `Real.lambertWM1` (Scope and ownership).

*Needs:* Mathlib `intermediate_value_Icc`, `strictAntiOn_of_deriv_neg`,
`StrictMonoOn.continuousWithinAt_right_of_surjOn`,
`StrictMonoOn.continuousWithinAt_left_of_surjOn`. (Proved here.)

*Route.* `h′(w) = (1 + w) eʷ < 0` for `w < −1`, so `h` is strictly decreasing on `(−∞, −1]`, with
`h(−1) = −1/e` and `h(w) < 0`. For `w ≤ 0`, `e^(−w) ≥ 1 − w + w²/2 ≥ w²/2`, so
`|h(w)| ≤ 2/|w|` for `w < 0`. Given `x ∈ [−1/e, 0)`, take `b = min (−1) (2/x)`; then `h(b) ≥ x`
and `h(−1) ≤ x`, and the intermediate value theorem on `[b, −1]` gives `w₀ ≤ −1` with `h(w₀) = x`.
The set `{w ≤ −1 | h(w) ≤ x}` is `[w₀, −1]` and its infimum is `w₀`. The inverse relations, strict
antitonicity and continuity follow as in 1.1 (apply the continuity lemmas to `−W₋₁`). For the
limit: if `x ∈ [h(c), 0)` with `c ≤ −1`, then `W₋₁(x) ≤ c`.

### 1.3 The real solutions of `w eʷ = x`

**Theorem** (`mul_exp_eq_iff_lambertW`). For real `x` and `w`, `w eʷ = x` if and only if
`x ≥ −1/e` and either `w = W₀(x)`, or `x < 0` and `w = W₋₁(x)`. So there is no solution for
`x < −1/e`, the single solution `W₀(x)` for `x ≥ 0`, and the solutions `W₀(x)`, `W₋₁(x)` for
`−1/e ≤ x < 0`; these two coincide only at `x = −1/e`.

PaperLib proves this classification in `LambertWBranches.lean` (Scope and ownership).

*Needs:* 1.1, 1.2; Mathlib `Real.add_one_le_exp`. (Proved here.)

*Route.* First `h(w) ≥ −1/e` for all `w`: for `w ≥ 0` it is clear; for `w < 0` put `s = −w`, and
`s e^(1−s) ≤ 1` is `e^(s−1) ≥ s`, which is `Real.add_one_le_exp` at `s − 1`. If `h(w) = x` and
`w ≥ −1`, then `w = W₀(h(w)) = W₀(x)` by 1.1. If `w < −1`, then `x = h(w) < 0` and
`w = W₋₁(x)` by 1.2. Conversely the inverse relations of 1.1 and 1.2 give `h(W₀(x)) = x` and
`h(W₋₁(x)) = x` on the stated ranges. For `x > −1/e` the values differ, because `W₀(x) = −1` would
give `x = h(−1) = −1/e`, so `W₀(x) > −1`, while `W₋₁(x) ≤ −1`.

### Examples

- `W₀(0) = 0`, `W₀(e) = 1`, `W₀(−1/e) = W₋₁(−1/e) = −1` and `W₋₁(−2e⁻²) = −2`, from the inverse
  relations at `w = 0, 1, −1, −2`.
- `W₀(2 log 2) = log 2`; at `x = −(log 2)/2 ≈ −0.3466`, which lies in `(−1/e, 0)`, the two
  solutions are `W₀(x) = −log 2` and `W₋₁(x) = −2 log 2`.
- The omega constant `W₀(1) ≈ 0.567143` is the unique real solution of `Ω = e^(−Ω)`.
- Junk value: `lambertW (−1) = 0`, because `{w ≥ −1 | w eʷ ≤ −1}` is empty (`h ≥ −1/e > −1`).

### Dependencies

Mathlib only (real exponential, intermediate value theorem, monotonicity from the derivative,
continuity of strictly monotone maps with interval image).

## Layer 2: calculus

### 2.1 The derivative

**Theorem** (`hasDerivAt_lambertW_lambertWNegOne`). For `x > −1/e`,
`W₀′(x) = 1/((1 + W₀(x)) e^(W₀(x)))`; for `−1/e < x < 0`,
`W₋₁′(x) = 1/((1 + W₋₁(x)) e^(W₋₁(x)))`.

Corless et al. (3.2). Since `(1 + W) e^W = x (1 + W)/W` when `x ≠ 0`, this is also
`W′(x) = W(x)/(x (1 + W(x)))` for `x ≠ 0`.

PaperLib proves both derivatives (`Real.hasDerivAt_lambertW`, `Real.hasDerivAt_lambertWM1`; Scope
and ownership).

*Needs:* 1.1, 1.2; Mathlib `HasDerivAt.of_local_left_inverse`.

*Route.* At `x > −1/e`, `w = W₀(x) > W₀(−1/e) = −1` (1.1: `W₀` is strictly increasing), so
`h′(w) = (1 + w) eʷ ≠ 0`. `W₀` is continuous at `x` and `h(W₀(y)) = y` for all `y` near `x` (1.1),
so `HasDerivAt.of_local_left_inverse` gives the derivative `h′(w)⁻¹`. For `W₋₁` on `(−1/e, 0)` the
same argument applies with `W₋₁(x) < W₋₁(−1/e) = −1` (1.2: `W₋₁` is strictly decreasing).

### 2.2 Convexity

**Theorem** (`strictConcaveOn_lambertW_and_lambertWNegOne`). `W₀` is strictly concave on
`[−1/e, ∞)`. `W₋₁` is strictly convex on `[−1/e, −2e⁻²]` and strictly concave on `[−2e⁻², 0)`.

Corless et al. (3.3)–(3.4): `W″ = e^(−2W) p₂(W)/(1 + W)³` with `p₂(w) = −(w + 2)`.

The two statements on `W₋₁` are proved in PaperLib, and the concavity of `W₀`, not strict, in
google-deepmind's formal-papers-2024 (Scope and ownership).

*Needs:* 1.1, 1.2, 2.1; Mathlib `strictConcaveOn_of_deriv2_neg`, `strictConvexOn_of_deriv2_pos`.

*Route.* On the open domains `W′ = φ(W)` with `φ(w) = e^(−w)/(1 + w)`, and
`φ′(w) = −e^(−w)(w + 2)/(1 + w)²`, so by the chain rule and 2.1,
`W″ = −(W + 2) e^(−2W)/(1 + W)³`. On `(−1/e, ∞)`, `W₀ > −1`, so `W₀″ < 0`. On
`(−1/e, −2e⁻²)`, `W₋₁ ∈ (−2, −1)` (1.2, `W₋₁(−2e⁻²) = −2`), so `W + 2 > 0` and `(1 + W)³ < 0`,
and `W₋₁″ > 0`. On `(−2e⁻², 0)`, `W₋₁ < −2`, so `W + 2 < 0` and `(1 + W)³ < 0`, and `W₋₁″ < 0`.
The functions are continuous on the closed or half-open sets (1.1, 1.2), and the interiors of those
sets are the open intervals used, so the two Mathlib criteria apply.

### 2.3 The primitive

**Theorem** (`integral_lambertW_lambertWNegOne`). Put `F(w) = (w² − w + 1) eʷ`. For
`a, b ≥ −1/e`, `∫_a^b W₀ = F(W₀(b)) − F(W₀(a))`; for `a, b ∈ [−1/e, 0)`,
`∫_a^b W₋₁ = F(W₋₁(b)) − F(W₋₁(a))`.

Corless et al. (3.13)–(3.14) (Ranger's substitution `x = w eʷ`).

The case of `W₀` with `a = 0 ≤ b` is proved in formal-papers-2024 (Scope and ownership).

*Needs:* 1.1, 1.2, 2.1; Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`.

*Route.* `F′(w) = (w² + w) eʷ = w (1 + w) eʷ`, so by 2.1 the derivative of `F ∘ W` at an interior
point is `W (1 + W) e^W/((1 + W) e^W) = W`. For `a ≤ b`, `F ∘ W` is continuous on `[a, b]` and `W`
is continuous there, hence interval integrable (1.1, 1.2; for `W₋₁` the interval stays inside
`[−1/e, 0)` because `b < 0`), and the fundamental theorem of calculus gives the identity. For
`b < a` exchange the endpoints.

### Examples

- `W₀′(0) = 1` and `W₀′(e) = 1/(2e) ≈ 0.18394`.
- `∫_0^e W₀ = F(1) − F(0) = e − 1`, and `∫_{−1/e}^0 W₀ = F(0) − F(−1) = 1 − 3/e ≈ −0.10364`.
- The inflection point of `W₋₁` is `x = −2e⁻² ≈ −0.27067`, inside `(−1/e, 0)`; `W₀` has none.

### Dependencies

Layer 1; Mathlib calculus.

## Layer 3: the Maclaurin series

### 3.1 The series of `W₀`

**Theorem** (`hasSum_lambertW_series`). For real `|x| < 1/e`,
`W₀(x) = ∑_{n ≥ 0} (−1)ⁿ (n + 1)ⁿ x^(n+1)/(n + 1)!`, which is `∑_{n ≥ 1} (−n)ⁿ⁻¹ xⁿ/n!`; for
`|x| > 1/e` the terms are not summable.

Corless et al. (3.1) and the ratio-test remark after it.

The sum on `|x| < 1/e` is proved in PaperLib; the divergence is not (Scope and ownership).

*Needs:* 1.1; FormalLagrangeInversion 7.2 (the functional equation of the tree function);
Mathlib `PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`, `PowerSeries.coeff_mul`,
`Real.tendsto_one_add_div_pow_exp`, `summable_of_ratio_test_tendsto_lt_one`,
`not_summable_of_ratio_test_tendsto_gt_one`, `hasDerivAt_tsum_of_isPreconnected`,
`tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`, `IsOpen.is_const_of_deriv_eq_zero`,
`intermediate_value_Icc`. (Proved here.)

*Route.* Write `tₙ = nⁿ⁻¹/n!` for `n ≥ 1` and `t₀ = 0`.

1. *Formal step.* Over `ℝ`, FormalLagrangeInversion 7.2 states `T = X · exp(T)` for the formal
   series `T = ∑ tₙ Xⁿ`. Differentiating (`PowerSeries.derivative_subst`,
   `PowerSeries.derivative_exp`) gives `DT = exp(T) + X exp(T) DT`; multiplying by `X` and using
   `X exp(T) = T` gives `X·DT = T + T·(X·DT)`. Comparing coefficients of `Xⁿ`
   (`PowerSeries.coeff_mul`): `n tₙ = tₙ + ∑_{i + j = n} tᵢ · j tⱼ` for every `n ≥ 0`. (∗)
2. *Radius.* `t_{n+1}/tₙ = (1 + 1/n)ⁿ⁻¹ → e` (`Real.tendsto_one_add_div_pow_exp 1`). So for
   `|x| < 1/e` the series `∑ tₙ |x|ⁿ` and `∑ n tₙ |x|ⁿ⁻¹` converge
   (`summable_of_ratio_test_tendsto_lt_one`), and for `|x| > 1/e` the ratio of the absolute values
   of consecutive terms tends to `e|x| > 1`, so the terms are not summable
   (`not_summable_of_ratio_test_tendsto_gt_one`). The terms of the statement have absolute values
   `t_{n+1} |x|^(n+1)`, which gives the second half.
3. *Analytic step.* Put `S(x) = ∑ tₙ xⁿ` on `U = (−1/e, 1/e)`. On each `(−r, r)` with `r < 1/e`,
   termwise differentiation (`hasDerivAt_tsum_of_isPreconnected`, bounds `n tₙ rⁿ⁻¹`) gives
   `S′(x) = ∑ n tₙ xⁿ⁻¹`. The Cauchy product of `∑ tᵢ xⁱ` and `∑ j tⱼ xʲ`
   (`tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`) and (∗) give
   `x S′(x) = S(x) + S(x) · x S′(x)`, that is `x S′(x)(1 − S(x)) = S(x)`.
4. *Identity.* Put `G(x) = S(x) e^(−S(x))`. Then `G′ = S′(1 − S) e^(−S)`, so `x G′(x) = G(x)` on
   `U`, and `(G(x)/x)′ = (x G′ − G)/x² = 0` on `(0, 1/e)` and on `(−1/e, 0)`; hence `G(x)/x` is
   constant on each (`IsOpen.is_const_of_deriv_eq_zero`). Since `G(0) = 0` and
   `G′(0) = S′(0) = t₁ = 1`, both constants are `1`. So `S(x) e^(−S(x)) = x` on `U`.
5. *Identification.* For `0 ≤ s < 1/e`, `S(s) < 1`: `S` is continuous with `S(0) = 0`, and
   `S(s₀) ≥ 1` would give `s₁ ∈ [0, s₀]` with `S(s₁) = 1` (`intermediate_value_Icc`), so
   `s₁ = 1 · e⁻¹`, which is not below `1/e`. As `tₙ ≥ 0`, `|S(−x)| ≤ S(|x|) < 1` for `x ∈ U`.
   Put `w = −S(−x)`. Then `w > −1` and `w eʷ = −S(−x) e^(−S(−x)) = −(−x) = x`, so `W₀(x) = w` by
   1.1. Finally `−tₙ (−x)ⁿ = (−1)ⁿ⁻¹ nⁿ⁻¹ xⁿ/n! = (−n)ⁿ⁻¹ xⁿ/n!`, and shifting `n` to `n + 1` gives
   the statement.

**Checks.**
- The first terms are `x − x² + (3/2)x³ − (8/3)x⁴ + (125/24)x⁵`.
- The coefficient identity (∗) holds exactly for `n = 0, …, 40` with `tₙ = nⁿ⁻¹/n!`.
- At `|x| = 1/e` the theorem says nothing. There the terms are `O(n^(−3/2))` by Stirling's
  formula, so the series converges absolutely; its value there is not a target.

### Examples

- `W₀(x) = x − x² + O(x³)` near `0`, consistent with `W₀′(0) = 1` (2.1).

### Dependencies

Layer 1; FormalLagrangeInversion 7.2; Mathlib power series and series calculus.

## Layer 4: explicit bounds

### 4.1 The Hoorfar–Hassani bounds

**Theorem** (`lambertW_bounds_of_exp_one_le`). For `x ≥ e`, with `L₁ = log x` and
`L₂ = log log x`:
`L₁ − L₂ + L₂/(2L₁) ≤ W₀(x)`, `W₀(x) ≤ L₁ − L₂/2` and
`W₀(x) ≤ L₁ − L₂ + (e/(e − 1)) · L₂/L₁`. Moreover `W₀(x) − (L₁ − L₂) → 0` as `x → ∞`.

Hoorfar–Hassani, Theorems 2.1 and 2.8.

The lower bound is proved in google-deepmind's formal-papers-2023, and the upper bound with
`e/(e − 1)` and the limit in PaperLib; the upper bound `L₁ − L₂/2` is not proved there (Scope and
ownership).

*Needs:* 1.1, 2.1; Mathlib `Real.log_le_sub_one_of_pos`, `monotoneOn_of_deriv_nonneg`,
`Real.isLittleO_log_id_atTop`, `Real.tendsto_log_atTop`.

*Route.* (a) `W₀(x) ≤ L₁` for `x ≥ e`: by 1.1 this is `x ≤ h(L₁) = x L₁`, i.e. `L₁ ≥ 1`.
(b) Put `f(x) = L₁ − L₂/2 − W₀(x)`. By 2.1 in the form `W′ = W/(x(1 + W))`,
`f′(x) = ((L₁ − W₀(x)) + (L₁ − 1))/(2x(1 + W₀(x)) L₁) ≥ 0` for `x > e` by (a), and `f(e) = 0`;
so `f ≥ 0` on `[e, ∞)`. (c) From (a), `log W₀(x) ≤ L₂`, and `log W₀(x) = L₁ − W₀(x)`, so
`W₀(x) ≥ L₁ − L₂`. (d) Put `v = L₂/L₁`; `log y ≤ y/e` for `y > 0` (`log (y/e) ≤ y/e − 1`), so
`0 ≤ v ≤ 1/e`. Taking logarithms in (b), `log W₀(x) ≤ L₂ + log(1 − v/2)`, so
`W₀(x) = L₁ − log W₀(x) ≥ L₁ − L₂ − log(1 − v/2) ≥ L₁ − L₂ + v/2`, using `log(1 − s) ≤ −s`.
(e) Taking logarithms in (c), `W₀(x) ≤ L₁ − L₂ − log(1 − v)`, and
`−log(1 − v) = log((1 − v)⁻¹) ≤ (1 − v)⁻¹ − 1 = v/(1 − v) ≤ v/(1 − 1/e) = (e/(e − 1)) v`.
(f) `v → 0` as `x → ∞` (`Real.isLittleO_log_id_atTop` composed with `Real.tendsto_log_atTop`), so
(d) and (e) squeeze `W₀(x) − (L₁ − L₂)` to `0`.

**Checks.**
- At `x = e` all three bounds equal `1 = W₀(e)`.
- At `x = 100`: `W₀(100) ≈ 3.38563`, between the lower bound `≈ 3.24380` and the upper bounds
  `≈ 3.60261` (with `e/(e − 1)`) and `≈ 3.84158` (with `L₂/2`).
- Negative control for the hypothesis `x ≥ e`: at `x = 2.5`, `L₁ − L₂ ≈ 1.00371` exceeds
  `W₀(2.5) ≈ 0.95859`, so the bound of (c) fails below `e`.

### 4.2 A one-parameter upper bound

**Theorem** (`lambertW_le_log_div`). For `x ≥ −1/e` and `y > 1/e`,
`W₀(x) ≤ log((x + y)/(1 + log y))`, with equality exactly when `x = y log y`.

Hoorfar–Hassani, Lemma 2.2 and Theorem 2.3.

*Needs:* 1.1; Mathlib `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg`.

*Route.* Put `ψ(t) = (t − log y) eᵗ + y − eᵗ`. Then `ψ′(t) = (t − log y) eᵗ`, so `ψ` is strictly
decreasing on `(−∞, log y]` and strictly increasing on `[log y, ∞)`, with `ψ(log y) = 0`: hence
`ψ ≥ 0`, with equality only at `t = log y`. At `t = W₀(x)`, using `W₀(x) e^(W₀(x)) = x` (1.1),
`ψ(t) ≥ 0` reads `(1 + log y) e^(W₀(x)) ≤ x + y`. Here `1 + log y > 0` and `x + y > 0`, so taking
logarithms gives the bound. Equality holds iff `W₀(x) = log y`; as `log y > −1`, 1.1 turns this
into `x = h(log y) = y log y`.

**Checks.**
- With `y = x/e` and (c) of 4.1, for `x ≥ e`: `L₁ − L₂ ≤ W₀(x) ≤ L₁ − L₂ + log(1 + 1/e)`, with
  equality on the right at `x = e^(e+1)`, where `W₀(x) = e` (Hoorfar–Hassani, Corollary 2.4).
- With `y = x = 100`: `W₀(100) ≈ 3.38563 ≤ log(200/(1 + log 100)) ≈ 3.57463`.

### 4.3 Bounds for `x > 1`

**Theorem** (`lambertW_bounds_of_one_lt`). For `x > 1`, with `L = log x`,
`W₀(x) ≥ L (L − log L + 1)/(1 + L)`, with equality exactly when `x = e`, and
`W₀(x) ≤ L^(L/(1 + L))`.

Hoorfar–Hassani, Theorem 2.6 and Corollary 2.7.

*Needs:* 1.1; Mathlib `Real.rpow_def_of_pos`, `strictMonoOn_of_deriv_pos`,
`strictAntiOn_of_deriv_neg`.

*Route.* `L > 0` and `W₀(x) > 0`. Put `χ(t) = (t − L)/L − (log t − log L)` for `t > 0`;
`χ′(t) = 1/L − 1/t`, so `χ` decreases strictly on `(0, L]`, increases strictly on `[L, ∞)`, and
`χ(L) = 0`; hence `χ ≥ 0` with equality only at `t = L`. At `t = W₀(x)`, with
`log W₀(x) = L − W₀(x)`, `χ ≥ 0` becomes `W₀(x)(1 + L)/L ≥ L − log L + 1`, the lower bound.
Equality holds iff `W₀(x) = L`, i.e. (1.1) `x = L eᴸ = L x`, i.e. `x = e`. For the upper bound,
`log W₀(x) = L − W₀(x) ≤ L − L(L − log L + 1)/(1 + L) = L log L/(1 + L)`; exponentiate and use
`L^(L/(1 + L)) = exp(log L · L/(1 + L))` (`Real.rpow_def_of_pos`).

**Checks.**
- At `x = 2.5`: `0.95809 ≤ W₀(2.5) ≈ 0.95859 ≤ 0.95906`.
- At `x = 100`: `3.35045 ≤ 3.38563 ≤ 3.50686`.

### 4.4 Chatzigeorgiou's bounds for `W₋₁`

**Theorem** (`lambertWNegOne_bounds`). For `u > 0`,
`−1 − √(2u) − u < W₋₁(−e^(−u−1)) < −1 − √(2u) − 2u/3`.

Chatzigeorgiou, Lemmas 1–2 and Theorem 1.

PaperLib proves both bounds with `≤` in place of `<`, in another parametrisation (Scope and
ownership).

*Needs:* 1.2, 1.3; Mathlib `strictAntiOn_of_deriv_neg`, `strictMonoOn_of_deriv_pos`,
`Real.add_one_le_exp`.

*Route.* Put `g(s) = s − log(1 + s)`; `g(s) > 0` for `s > 0`.
*Lemma.* For `s > 0`, `(2/3) g(s) < s − √(2g(s)) < g(s)`. For `c ∈ {2/3, 1}` put
`f_c(s) = c g(s) + √(2g(s)) − s`, continuous on `[0, ∞)` with `f_c(0) = 0`. For `s > 0`,
`f_c′(s) = c s/(1 + s) + s/((1 + s)√(2g(s))) − 1`, and since all quantities are positive,
`f_c′(s) < 0` iff `2g(s) > s²/(1 + (1 − c)s)²` iff `log(1 + s) < s − s²/(2(1 + (1 − c)s)²)`.
For `c = 2/3` the last inequality holds: `k(s) = log(1 + s) − s + s²/(2(1 + s/3)²)` has `k(0) = 0`
and `k′(s) = −s³(s + 9)/((s + 1)(s + 3)³) < 0`; so `f_{2/3}` decreases strictly and is negative on
`(0, ∞)`. For `c = 1`, `f_1′(s) > 0` iff `s² > 2g(s)` iff `log(1 + s) > s − s²/2`, true for `s > 0`
because the difference vanishes at `0` and has derivative `s²/(1 + s) > 0`; so `f_1 > 0` on
`(0, ∞)`.
*Bounds.* `x = −e^(−u−1)` lies in `(−1/e, 0)`; let `w = W₋₁(x)`, so `w < W₋₁(−1/e) = −1` and
`w eʷ = x` (1.2). Taking logarithms of `(−w) eʷ = e^(−u−1)` gives `u = −w − 1 − log(−w) = g(s)` with
`s = −w − 1 > 0`. The lemma with `g(s) = u` reads `(2/3)u < −1 − w − √(2u) < u`, which is the
statement.

**Checks.**
- At `u = 1/2`: `−2.5 < W₋₁(−e^(−3/2)) ≈ −2.35768 < −2.33333`.
- At `u = 0` both sides equal `−1 = W₋₁(−1/e)`, so the strict inequalities need `u > 0`.

### Examples

- The bounds of 4.1 give `W₀(x)/log x → 1` as `x → ∞`, because `L₂/L₁ → 0`.

### Dependencies

Layers 1 and 2; Mathlib real analysis.

## Layer 5: equations and the power tower

### 5.1 The equation `a x + b log x = c`

**Theorem** (`setOf_mul_add_mul_log_eq`). Let `a, b, c` be real and `z = (a/b) e^(c/b)`. The set of
`x > 0` with `a x + b log x = c` is `{(b/a) W₀(z)}` if `ab > 0`; it is empty if `ab < 0` and
`z < −1/e`; it is `{(b/a) W₀(z), (b/a) W₋₁(z)}` if `ab < 0` and `z ≥ −1/e` (one point when
`z = −1/e`).

Corless et al., §2, "Solution of equations".

PaperLib proves the cases `a, b > 0` and `a < 0 < b` with a side condition (Scope and ownership).

*Needs:* 1.1, 1.2, 1.3. (Proved here.)

*Route.* `ab ≠ 0` in each case, so `a ≠ 0` and `b ≠ 0`. For `x > 0`,
`a x + b log x = c` iff `log x = (c − a x)/b` iff `x = e^(c/b) e^(−(a/b)x)` iff, with
`w = (a/b) x`, `w eʷ = z`. So the set is `{(b/a) w | w eʷ = z, (b/a) w > 0}`. If `ab > 0` then
`a/b > 0` and `z > 0`; by 1.3 the only solution is `w = W₀(z)`, positive since `z > 0`, and
`(b/a) W₀(z) > 0`. If `ab < 0` then `z < 0`. For `z < −1/e`, 1.3 gives no `w`. For `z ≥ −1/e`,
1.3 gives `w ∈ {W₀(z), W₋₁(z)}`; both are negative (a solution `w ≥ 0` would give `z ≥ 0`), and
`b/a < 0`, so both give positive `x`.

**Checks.**
- `x + log x = 1` (`a = b = c = 1`): `z = e`, and the solution is `W₀(e) = 1`.
- `log x − x = c` (`a = −1`, `b = 1`): `z = −eᶜ`; two solutions for `c < −1`, the single solution
  `x = 1` for `c = −1`, none for `c > −1` (indeed `log x − x ≤ −1`).

### 5.2 The infinite power tower

**Definition** (`powerTower`): `powerTower a n` is `t ↦ aᵗ` applied `n` times to `1`, so the
sequence is `1, a, a^a, a^(a^a), …`.

**Theorem** (`tendsto_powerTower_iff`). Let `a > 0`. The power tower converges if and only if
`e^(−e) ≤ a ≤ e^(1/e)`; in that case its limit is `e^(−W₀(−log a))`. For `a > e^(1/e)` it tends
to `∞`.

Corless et al. (2.4)–(2.5) state the result and the formula of the limit (Euler for the range).

*Needs:* 1.1, 1.3; Mathlib `tendsto_atTop_ciSup`, `Monotone.tendsto_atTop_atTop`,
`Real.add_one_le_exp`, `Real.self_lt_sinh_iff`, `strictMonoOn_of_deriv_pos`. (Proved here.)

*Route.* Write `f(t) = aᵗ = e^(−ct)` with `c = −log a`, and `tₙ = fⁿ(1)`.
*Fixed point.* For `a ≤ e^(1/e)`, i.e. `c ≥ −1/e`, put `x* = e^(−W₀(c))`. From
`W₀(c) e^(W₀(c)) = c` (1.1), `c x* = W₀(c)`, so `f(x*) = e^(−W₀(c)) = x*`.
(i) `a = 1`: `tₙ = 1 = x*`.
(ii) `1 < a ≤ e^(1/e)`, so `−1/e ≤ c < 0`, `W₀(c) ∈ [−1, 0)` and `x* ∈ (1, e]`. `f` is increasing,
`t₁ = a > 1 = t₀`, and `f` maps `[1, x*]` into itself, so `(tₙ)` is increasing and bounded by
`x*` and converges (`tendsto_atTop_ciSup`) to some `L ∈ [1, x*]` with `f(L) = L`. Then
`(cL) e^(cL) = c`, so `cL ∈ {W₀(c), W₋₁(c)}` by 1.3; since `c < 0` and `L ≤ x*`,
`cL ≥ c x* = W₀(c) ≥ −1 ≥ W₋₁(c)`, so `cL = W₀(c)` and `L = x*`.
(iii) `e^(−e) ≤ a < 1`, so `0 < c ≤ e`. All `tₙ ∈ (0, 1]`, `f` is strictly decreasing and
`g = f ∘ f` strictly increasing. `t₂ = a^a < 1 = t₀` and `t₁ = a < a^(a^a) = t₃`, so the even
terms decrease, the odd terms increase, and `t_{2k+1} < t_{2k}`. Both subsequences converge, to
`L_e` and `L_o`, with `f(L_e) = L_o` and `f(L_o) = L_e`. Suppose `L_o ≠ L_e`. Put `p = c L_o`,
`q = c L_e`, positive and distinct; by symmetry let `p < q`. From `L_e = e^(−c L_o)` and
`L_o = e^(−c L_e)`: `log q = log c − p` and `log p = log c − q`. Hence `log q − log p = q − p` and
`2 log c = log p + p + log q + q`. With `d = q − p > 0`, `q = p eᵈ`, so `p = d/(eᵈ − 1)` and
`q = d eᵈ/(eᵈ − 1)`; with `s = d/2`, `p = s e^(−s)/sinh s` and `q = s eˢ/sinh s`, so
`p + q = 2s coth s` and `log p + log q = 2 log(s/sinh s)`. Thus `log c = 1 + ψ(s)` with
`ψ(s) = s coth s − 1 − log(sinh s/s)`. Now `ψ′(s) = 1/s − s/sinh² s = (sinh² s − s²)/(s sinh² s)`,
positive because `sinh s > s` (`Real.self_lt_sinh_iff`), and `ψ(s) → 0` as `s → 0⁺`; so `ψ > 0` on
`(0, ∞)` and `c > e`, a contradiction. So `L_o = L_e = L`, `f(L) = L`, and since `f` is strictly
decreasing its only fixed point is `x*`: `L = x*`.
(iv) `a > e^(1/e)`, so `log a > 1/e`. For `t > 0`, `aᵗ = e^(t log a) ≥ e · t log a > t`
(`Real.add_one_le_exp` at `t log a − 1`). So `(tₙ)` is strictly increasing. If it were bounded it
would converge to `L > 0` with `a^L = L`, which is impossible; an increasing unbounded sequence
tends to `∞` (`Monotone.tendsto_atTop_atTop`).
(v) `0 < a < e^(−e)`, so `c > e` and `W₀(c) > 1` (1.1, `W₀(e) = 1`). Suppose `tₙ → L`. Then
`f(L) = L`, so `L = x*`. As in (iii) the odd terms increase strictly, so `t_{2k+1} < x*` for all
`k`.
But `g′(x*) = f′(x*)² = (c x*)² = W₀(c)² > 1` (`f′(t) = −c f(t)`), so `g(u) < u` for all `u < x*`
close enough to `x*`, while `g(t_{2k+1}) = t_{2k+3} > t_{2k+1}` with `t_{2k+1} → x*`: a
contradiction.
The equivalence follows: (i)–(iii) give convergence on `[e^(−e), e^(1/e)]` with the stated limit;
(iv) and (v) exclude convergence outside it.

**Checks.**
- `a = √2`: `−log a = −(log 2)/2` and `W₀(−(log 2)/2) = −log 2` (Layer 1, Examples), so the limit
  is `2`.
- `a = e^(1/e)`: the limit is `e^(−W₀(−1/e)) = e`; `a = e^(−e)`: the limit is `e^(−W₀(e)) = 1/e`.
- `a = 1/16 < e^(−e)` (`log 16 ≈ 2.7726 > e`): `{1/4, 1/2}` is a 2-cycle of `t ↦ aᵗ`, since
  `(1/16)^(1/4) = 1/2` and `(1/16)^(1/2) = 1/4`, and the tower oscillates.

### 5.3 Bounds on the limit of the tower

**Theorem** (`powerTower_limit_bounds`). For `e^(−e) ≤ a ≤ e^(1/e)`, with `h = e^(−W₀(−log a))`
and `λ = e − 1 − log(e − 1) ≈ 1.17696`,
`(1 + log(1 − log a))/(1 − 2 log a) ≤ h ≤ (λ + log(1 − log a))/(1 − 2 log a)`.

Hoorfar–Hassani, Theorem 3.1.

*Needs:* 1.1; Mathlib `Real.log_le_sub_one_of_pos`, `antitoneOn_of_deriv_nonpos`.

*Route.* Put `c = −log a ∈ [−1/e, e]`; then `W₀(c) ∈ [−1, 1]` (1.1: `W₀(−1/e) = −1`,
`W₀(e) = 1`), so `h ∈ [1/e, e]`, and `h = aʰ` (5.2, fixed point), i.e. `log h = h log a`. Also
`log a ≤ 1/e < 1/2`, so `1 − log a > 0` and `1 − 2 log a > 0`. Put
`τ = h − log h = h(1 − log a) > 0`, so `log τ = log h + log(1 − log a)` and
`h − 2 log h = h(1 − 2 log a)`. Lower bound: `τ ≥ log τ + 1` (`Real.log_le_sub_one_of_pos`) gives
`h − 2 log h ≥ 1 + log(1 − log a)`; divide by `1 − 2 log a`. Upper bound: `τ ∈ [1, e − 1]`, since
`z − log z ≥ 1` for `z > 0`, and `z − log z` is convex with values `1/e + 1` and `e − 1` at the
ends of `[1/e, e]`. On `[1, e − 1]`, `k(τ) = log τ − τ + λ` is nonincreasing (`k′ = 1/τ − 1`)
with `k(e − 1) = 0`, so `k(τ) ≥ 0`, i.e. `λ + log(1 − log a) ≥ h − 2 log h = h(1 − 2 log a)`.

**Checks.**
- Equality on the left at `a = 1` (`h = 1`) and on the right at `a = e^(1/e)` (`h = e`; the right
  side is `(e − 2)/(1 − 2/e) = e`).
- `a = √2`: `1.87215 ≤ 2 ≤ 2.44883`.

### Examples

- `x^x = y` with `x ≥ 1` (so `y ≥ 1`): put `x = eᵘ` with `u ≥ 0`; then `u eᵘ = log y`, so
  `x = e^(W₀(log y))` by 1.3.

### Dependencies

Layers 1 and 4 for the solutions and bounds; Mathlib real analysis.

## Scope and ownership

**Owned here.** The two real branches `W₀` and `W₋₁` with their inverse relations, monotonicity,
continuity and limits, and the classification of real solutions of `w eʷ = x` (Layer 1); the
derivative, convexity and the primitive (Layer 2); the Maclaurin series of `W₀` with its radius
(Layer 3); the Hoorfar–Hassani bounds for `x ≥ e` and `x > 1`, the one-parameter bound, and
Chatzigeorgiou's bounds for `W₋₁` (Layer 4); the solution of `a x + b log x = c`, the power tower
with its exact convergence range and limit, and the Hoorfar–Hassani bounds on that limit
(Layer 5).

**Used from other roadmaps.** FormalLagrangeInversion: the functional equation of the formal tree
function (7.2) is cited in the route of 3.1; its definition of the tree function is not restated.
AnalyticCombinatoricsSingularityAnalysis owns analytic tree functions `y = z φ(y)` for general
kernels `φ`, with their square-root singularity and coefficient asymptotics (5.2 there); for
`φ = exp` its tree function is `T(z) = −W₀(−z)` on `|z| < 1/e`, which 3.1 establishes on the real
interval without using it.

**Carriers.** Everything is on `ℝ`. The complex branches `W_k`, their branch cuts and the
asymptotic series at `0` and `∞` are not treated; they need the complex logarithm's branch
conventions, Rouché's theorem and the analytic continuation of `W₀`, which no theorem here uses.

**Not treated.** The square-root (Puiseux) series of `W₀` and `W₋₁` at `−1/e`; the full
de Bruijn–Comtet asymptotic series; higher derivatives beyond the second; the power tower for
complex or negative bases; generalised Lambert functions.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, Apache-2.0) proves, without
`sorry`, much of Layers 1–3, parts of 4.1 and 5.1, and 4.4 with `≤` in
`PaperLib/Analysis/SpecialFunctions/`: in `LambertW.lean`, `Real.lambertW` (`W₀` through
`Function.invFunOn`) with `Real.lambertW_eq_iff`, `Real.lambertW_strictMonoOn`,
`Real.continuousOn_lambertW`, `Real.tendsto_lambertW_atTop`, `Real.hasDerivAt_lambertW`, the
lower bound of 4.1(c) as `Real.log_sub_log_log_le_lambertW`, the upper bound with `e/(e − 1)` as
`Real.lambertW_le_log_sub_log_log_add`, the limit as
`Real.tendsto_lambertW_sub_log_add_log_log_atTop`,
and 5.1 for `a, b > 0` as `Real.lambertW_exp_mul_eq_iff`; in `LambertWM1.lean`, `Real.lambertWM1`
(`W₋₁`) with `Real.lambertWM1_eq_iff`, `Real.strictAntiOn_lambertWM1`,
`Real.continuousOn_lambertWM1`, `Real.tendsto_lambertWM1_nhdsWithin_zero`,
`Real.hasDerivAt_lambertWM1`, and 5.1 for `a < 0 < b` on `x ≥ −b/a` as
`Real.lambertWM1_exp_mul_eq_iff`; in `LambertWBranches.lean`, the real classification of 1.3 as
`Real.not_exists_mul_exp_eq_of_lt`, `Real.mul_exp_eq_iff_of_neg_exp_neg_one_lt` and
`Real.mul_exp_eq_iff_of_nonneg`, and, for the copy `Real.lambertWNeg` of `W₋₁` defined there, the
two statements of 2.2 on `W₋₁` (`Real.strictConvexOn_lambertWNeg_Icc`,
`Real.strictConcaveOn_lambertWNeg_Ico`) and the derivative of the primitive `x(W − 1 + 1/W)` of
`W₋₁` (`Real.hasDerivAt_mul_lambertWNeg_sub_one_add_inv`); in `LambertWSeries.lean`, the Maclaurin
series of 3.1 on `|x| < 1/e` (`Real.hasSum_lambertWSeriesTerm`) through Abel's binomial identities;
in `LogMeanInverse.lean`, the two bounds of 4.4 with `≤` in place of `<`
(`Real.chatzigeorgiouApprox_le_logMeanOneInv`, `Real.logMeanOneInv_le_chatzigeorgiouApprox`), stated
for `y > 1` through `logMeanOneInv y = −y W₋₁(−e^(−1/y)/y)`, which is 4.4 with
`u = 1/y + log y − 1`. The principal branch is defined a second time, as `PaperLib.Real.lambertW0`
with value `0` off its domain, in `PrincipalLambertW.lean`, with its inverse relations,
monotonicity and continuity. The lower branch is defined again in that folder as
`Real.lambertWNeg` (`LambertWBranches.lean`, and in `LambertWNeg.lean` in a namespace of its own)
and as `Real.lambertWLower` (`LambertLower.lean`). The upper bound `L₁ − L₂/2` and the lower bound
`L₁ − L₂ + L₂/(2L₁)` of 4.1, 4.2, 4.3, the strict inequalities of 4.4, the divergence half of 3.1,
the convexity of `W₀` and 2.3 in integral form, the power tower of 5.2 and the bounds of 5.3 are
not in PaperLib.

Three collections of paper formalizations by Google DeepMind (Apache-2.0), built on PaperLib's
`Real.lambertW` and `Real.lambertWLower` and without `sorry` in the files named, prove further
statements. formal-papers-2023, `arxiv/2305.05565/Papers/arxiv_2305_05565/ProgramBounds.lean`,
proves the lower bound `L₁ − L₂ + L₂/(2L₁) ≤ W₀(x)` of 4.1 for `x ≥ e`
(`Papers.arxiv_2305_05565.lambertW_ge_log_sub_log_log_add_div_two`). formal-papers-2024,
`arxiv/2408.14182/Papers/arxiv_2408_14182/Preliminaries.lean`, proves that `W₀` is concave on
`[−1/e, ∞)` (`Papers.arxiv_2408_14182.concaveOn_lambertW`, not strict) and
`∫₀ˣ W₀ = e^(W₀(x)) + x W₀(x) − x − 1` for `x ≥ 0` (`Papers.arxiv_2408_14182.integral_lambertW`),
which is 2.3 for `W₀` with `a = 0` and `b ≥ 0`. formal-papers-2025,
`arxiv/2502.17615/Papers/arxiv_2502_17615/LambertBounds.lean`, proves the lower bound of 4.4 with
`≤`, for `u ≥ 0` (`Papers.arxiv_2502_17615.lambertWLower_neg_exp_ge_chatzigeorgiou`).
LeanMachineLearning/LMLExplore (Apache-2.0), `LMLExplore/Analysis/SpecialFunctions/Lambert.lean`,
defines `W₀` again through an order isomorphism and proves without `sorry` its inverse relations,
monotonicity, continuity and limit at `∞` (1.1), and `W₀(x) ≤ log(1 + x)`
(`Real.lambertW_le_log_one_add`), the case `y = 1` of the inequality of 4.2.

New here are the upper bound `L₁ − L₂/2` of 4.1, 4.2 beyond `y = 1`, 4.3, the strict inequalities of
4.4, the divergence half of 3.1, the strict concavity of `W₀`, 2.3 for `W₋₁` and for all endpoints,
5.1 for all signs, and 5.2 and 5.3. The libraries above are not dependencies of Tau Ceti; this
roadmap restates for Tau Ceti the results that they have in Lean.

Two further developments treat the function in other settings. bjbraams/lean-DLMF (Apache-2.0),
in `DLMF/Elementary/LambertW/`, proves the complex Maclaurin series
(`DLMF.Elementary.lambertW_hasSum`, `MaclaurinSeries.lean`), the Puiseux series at the branch point
(`DLMF.Elementary.lambertW_puiseux_hasSum`, `Puiseux.lean`) and a primitive on each complex branch
away from `0` (`DLMF.Elementary.lambertW_primitive`, `Series.lean`). facebookresearch/atlas-lean,
`MathlibExt/Analysis/SpecialFunctions/LambertWPrincipalBranch.lean`, proves the inverse relations
and monotonicity of `W₀` (`MetaMathlibExt.lambertW_mul_exp`,
`MetaMathlibExt.lambertW_strictMonoOn`).

**Relation to PaperLib.** (1) PaperLib defines `W₀` and `W₋₁` through `Function.invFunOn`, whose
values off the domain are unspecified choices (its second `W₀`, `lambertW0`, is `0` there); here
they are a supremum and an infimum, with value `0` off the domain. On the domains the values agree,
so every PaperLib statement about the branches transfers through the inverse relations of 1.1 and
1.2. (2) PaperLib defines `W₋₁` several times, as `Real.lambertWM1`, `Real.lambertWNeg` and
`Real.lambertWLower`; this roadmap has one, `lambertWNegOne`. (3) The series of 3.1 is indexed from
`0` with the term of `x^(n+1)`; PaperLib's `Real.lambertWSeriesTerm` is indexed from `0` with a zero
term at `0`; the sums agree. (4) 5.1 classifies the solutions for every `a`, `b` with `ab ≠ 0`,
where PaperLib's two statements cover `a, b > 0` and `a < 0 < b` with a side condition. (5) Where a
statement here coincides with PaperLib's (the two statements of 2.2 on `W₋₁`, the limit in 4.1), it
is the standard Mathlib form of that statement (`StrictConvexOn` on an interval,
`Tendsto … atTop (𝓝 0)`).

## Exact supplier contracts

### From Mathlib

- `Real.add_one_le_exp (x : ℝ) : x + 1 ≤ rexp x` and `Real.log_le_sub_one_of_pos`
  (`0 < x → log x ≤ x − 1`), `Mathlib/Analysis/Complex/Exponential.lean` and
  `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`.
- `intermediate_value_Icc` (`a ≤ b`, `ContinuousOn f (Icc a b)`),
  `Mathlib/Topology/Order/IntermediateValue.lean`.
- `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg`, `monotoneOn_of_deriv_nonneg`,
  `antitoneOn_of_deriv_nonpos` (convex domain, continuity on it, derivative sign on its interior),
  `Mathlib/Analysis/Calculus/Deriv/MeanValue.lean`.
- `StrictMonoOn.continuousWithinAt_right_of_surjOn` and
  `StrictMonoOn.continuousWithinAt_left_of_surjOn`,
  `Mathlib/Topology/Order/MonotoneContinuity.lean`.
- `HasDerivAt.of_local_left_inverse` (continuity of `g` at `a`, `HasDerivAt f f' (g a)`,
  `f' ≠ 0`, `f (g y) = y` near `a`), `Mathlib/Analysis/Calculus/Deriv/Inverse.lean`.
- `strictConcaveOn_of_deriv2_neg`, `strictConvexOn_of_deriv2_pos` (convex `D`, continuity on `D`,
  sign of `deriv^[2] f` on `interior D`), `Mathlib/Analysis/Convex/Deriv.lean`.
- `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le` (`a ≤ b`, continuity on `Icc a b`,
  derivative on `Ioo a b`, integrability of the derivative),
  `Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`.
- `PowerSeries.derivative_subst` (`HasSubst g`), `Mathlib/RingTheory/PowerSeries/Derivative.lean`;
  `PowerSeries.derivative_exp`, `Mathlib/RingTheory/PowerSeries/Exp.lean`; `PowerSeries.coeff_mul`,
  `Mathlib/RingTheory/PowerSeries/Basic.lean`.
- `Real.tendsto_one_add_div_pow_exp (t : ℝ)`: `(1 + t/n)ⁿ → eᵗ`,
  `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean`.
- `summable_of_ratio_test_tendsto_lt_one`, `not_summable_of_ratio_test_tendsto_gt_one`,
  `Mathlib/Analysis/SpecificLimits/Normed.lean`.
- `hasDerivAt_tsum_of_isPreconnected` (summable bound `u`, open preconnected `t`, termwise
  derivatives bounded by `u` on `t`), `Mathlib/Analysis/Calculus/SmoothSeries.lean`.
- `tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm` (both families norm-summable),
  `Mathlib/Analysis/Normed/Ring/InfiniteSum.lean`.
- `IsOpen.is_const_of_deriv_eq_zero` (open preconnected set, differentiable, `deriv f = 0` there),
  `Mathlib/Analysis/Calculus/MeanValue.lean`.
- `tendsto_atTop_ciSup` (monotone, bounded above),
  `Mathlib/Topology/Order/MonotoneConvergence.lean`;
  `Monotone.tendsto_atTop_atTop` (monotone, unbounded above).
- `Real.isLittleO_log_id_atTop`, `Real.tendsto_log_atTop`, `Real.rpow_def_of_pos`,
  `Real.self_lt_sinh_iff`.

### From Tau Ceti

Nothing is used: the pinned Tau Ceti library has no Lambert function, tree function or power tower.

### From TauCetiRoadmap.FormalLagrangeInversion

- 7.2, `PowerSeries.treeFunction_eq` (in the namespace `TauCetiRoadmap.FormalLagrangeInversion`):
  over a commutative `ℚ`-algebra `A`, `treeFunction A = X * (exp A).subst (treeFunction A)`, where
  `treeFunction A` has coefficients `0` at `n = 0` and `n^(n−1)/n!` at `n ≥ 1`. Used with `A = ℝ`
  in step 1 of the route of 3.1.

## References

- R. M. Corless, G. H. Gonnet, D. E. G. Hare, D. J. Jeffrey, D. E. Knuth, *On the Lambert W
  function*, Adv. Comput. Math. 5 (1996) 329–359; §1, §2 (iterated exponentiation, solution of
  equations), §3 (3.1)–(3.4), (3.13)–(3.14).
- A. Hoorfar, M. Hassani, *Approximation of the Lambert W function and hyperpower function*, RGMIA
  Res. Rep. Coll. 10(2) (2007); published as *Inequalities on the Lambert W function and hyperpower
  function*, J. Inequal. Pure Appl. Math. 9(2) (2008), Art. 51. Theorems 2.1, 2.3, 2.6, 2.8, 3.1,
  Lemma 2.2, Corollaries 2.4, 2.7 (numbering of the RGMIA version).
- I. Chatzigeorgiou, *Bounds on the Lambert function and their application to the outage analysis
  of user cooperation*, IEEE Commun. Lett. 17 (2013) 1505–1508; arXiv:1601.04895v1, Lemmas 1–2,
  Theorem 1.
- R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999,
  Proposition 5.3.1 (the tree function, through FormalLagrangeInversion 7.2).
- NIST Digital Library of Mathematical Functions, §4.13 (Lambert W-function).
