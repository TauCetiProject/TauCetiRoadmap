# Roadmap: explicit bounds for the exponential and the logarithm

**Summary.** Many Lean projects prove the same short inequalities for `exp`, `log` and `sin`
because the pinned libraries state some of them only under other names, or not at all. This
roadmap is a toolbox. It gives one statement per fact, in the generality where the fact is true.
It also gives a list of the forms that the pinned Mathlib and Tau Ceti already prove, with the
one-line derivation of each (section "Already available").

Headline theorems:

- **Taylor remainders of `exp` on the real line.** For real `x` and every `n`,
  `|eˣ − ∑_{i<n} xⁱ/i!| ≤ |x|ⁿ/n! · max(1, eˣ)`. For `x ≤ 0` the remainder has the sign `(−1)ⁿ`,
  so the partial sums lie alternately above and below `eˣ`.
- **The compound-interest bounds.** For `n ≥ 1` and `x ≥ −n`, `eˣ(1 − x²/n) ≤ (1 + x/n)ⁿ ≤ eˣ`.
- **Taylor remainders of `log (1 + x)`.** For `x ≥ 0` and every `n`, the remainder after the
  terms of degree at most `n` has the sign `(−1)ⁿ` and absolute value at most `xⁿ⁺¹/(n + 1)`.
  Also `|sin(nx)| ≤ n|sin x|` for every natural `n`.
- **The exponential of a complete normed real algebra.** No commutation, and no condition on the
  norm of `1`, is assumed. For `n ≥ 1`,
  `‖exp x − ∑_{k<n} xᵏ/k!‖ ≤ e^‖x‖ − ∑_{k<n} ‖x‖ᵏ/k! ≤ ‖x‖ⁿ e^‖x‖ / n!`. Next,
  `‖exp a − exp b‖ ≤ e^max(‖a‖, ‖b‖) ‖a − b‖`. Finally
  `‖exp x − (1 + x/n)ⁿ‖ ≤ ‖x‖² e^‖x‖ / (2n)`, so `(1 + x/n)ⁿ → exp x`.

Every proof is elementary: monotonicity from the sign of a derivative, induction, and
coefficient-wise comparison of power series. Each route is written out. The roadmap rests only on
Mathlib's real exponential, logarithm and sine, its exponential of a normed algebra
(`NormedSpace.exp`), and one product inequality of Tau Ceti.

Layer 1 treats the real exponential, Layer 2 the real logarithm, Layer 3 the sine, and Layer 4
the exponential of a complete normed algebra. Layer 4 uses 1.2. The layers are otherwise
independent.

## Conventions

- `exp`, `log`, `sin` are `Real.exp`, `Real.log`, `Real.sin`. In Layer 4, `exp` on the algebra
  is `NormedSpace.exp`, and `e^‖x‖` is `Real.exp ‖x‖`.
- `n !` is `Nat.factorial n`, cast to `ℝ`. Sums `∑_{i<n}` are over `Finset.range n`; for `n = 0`
  they are `0`.
- In Layer 4, `𝔸` is a complete normed ring with a normed real algebra structure
  (`NormedRing 𝔸`, `NormedAlgebra ℝ 𝔸`, `CompleteSpace 𝔸`). Complex Banach algebras, matrix
  algebras with an operator norm, `ℝ` and `ℂ` are instances. `‖1‖` may differ from `1`; `𝔸` may
  be the zero ring. Partial sums use the scalars `(k ! : ℝ)⁻¹`, and `x/n` means `(n : ℝ)⁻¹ • x`.
- Lean junk values: `x / 0 = 0`, so at `n = 0` the term `x²/n` is `0` (1.3 excludes `n = 0`).
  `Real.log` is never evaluated off `(0, ∞)`: 2.1 has `1 + x ≥ 1`.
- The theorem names follow Mathlib's naming scheme. They are declared in the namespace
  `TauCetiRoadmap.ExplicitExpLogBounds`; when they move to a library, Layers 1–3 belong to `Real`
  and Layer 4 to `NormedSpace`.

## Already available

These forms are proved at the pins, mostly under names that a search for the obvious name misses.
They are not targets. Each line gives the pinned declaration, or a derivation from it in one or
two steps.

The exponential on `ℝ`:

- `1 + x ≤ eˣ`: `Real.add_one_le_exp`; strict for `x ≠ 0`: `Real.add_one_lt_exp`.
  `1 − x ≤ e^(−x)`: `Real.one_sub_le_exp_neg`; equivalently `1 − e^(−x) ≤ x`.
- `(1 + x)ⁿ ≤ e^(nx)` for `x ≥ −1`: `pow_le_pow_left₀` applied to `Real.add_one_le_exp`, then
  `Real.exp_natCast_mul`. `(1 − x)ⁿ ≤ e^(−nx)` for `x ≤ 1`: the same with `Real.one_sub_le_exp_neg`.
  The real-exponent form `(1 + x)^r ≤ e^(rx)` for `x ≥ −1`, `r ≥ 0`: `Real.rpow_le_rpow` and
  `Real.exp_mul`.
- `(1 − t/n)ⁿ ≤ e^(−t)` for `t ≤ n`: `Real.one_sub_div_pow_le_exp_neg`. `(1 + x/n)ⁿ ≤ eˣ` for
  `x ≥ −n`: `Real.one_add_div_pow_le_exp`. `(1 + 1/n)ⁿ ≤ e`: `Real.one_add_inv_pow_le_exp`.
- `eˣ − 1 ≤ x eˣ`: multiply `Real.one_sub_le_exp_neg` by `eˣ`.
- For `x ≥ 0` (each of the three needs it): `∑_{i<n} xⁱ/i! ≤ eˣ`: `Real.sum_le_exp_of_nonneg`;
  `xⁿ/n! ≤ eˣ`: `Real.pow_div_factorial_le_exp`; `1 + x + x²/2 ≤ eˣ`:
  `Real.quadratic_le_exp_of_nonneg`.
- `∑_{i<n} xⁱ/i! ≤ eˣ` for even `n` and every real `x`: Tau Ceti's `Real.sum_le_exp_of_even`.
- `eˣ ≤ 1 + x + x²/2` for `x ≤ 0`: Tau Ceti's `Real.exp_le_one_add_add_sq_div_two_of_nonpos`.
- `|eˣ − 1 − x| ≤ x²` and `|eˣ − 1| ≤ 2|x|` for `|x| ≤ 1`: `Real.abs_exp_sub_one_sub_id_le`,
  `Real.abs_exp_sub_one_le`; hence `eˣ ≤ 1 + x + x²` there. The general remainder for
  `|x| ≤ 1` and `n ≥ 1`, `|eˣ − ∑_{m<n} xᵐ/m!| ≤ |x|ⁿ (n + 1)/(n! n)`: `Real.exp_bound`.
- `eˣ ≤ (2 + x)/(2 − x)` for `0 ≤ x < 2`: `Real.exp_le_two_add_div_two_sub`.
- `tⁿ e^(−ct) ≤ n!/cⁿ` for `t ≥ 0`, `c > 0`: `Real.pow_div_factorial_le_exp` at `ct`.
  `y e^(−y) ≤ e^(−1)`: `Real.mul_exp_neg_le_exp_neg_one`. `e·x ≤ eˣ`: `Real.exp_one_mul_le_exp`.
  `x ≤ c⁻¹ e^(cx)` for `c > 0`: `Real.le_inv_mul_exp`.

The logarithm on `(0, ∞)`:

- `log x ≤ x − 1`: `Real.log_le_sub_one_of_pos`; `1 − 1/x ≤ log x`:
  `Real.one_sub_inv_le_log_of_pos`. Hence `x/(1 + x) ≤ log(1 + x) ≤ x` for `x > −1`, and
  `−log(1 − x) ≤ x/(1 − x)` for `x < 1`.
- `2x/(x + 2) ≤ log(1 + x)` for `x ≥ 0`: `Real.le_log_one_add_of_nonneg`.
- `log x ≤ x^ε/ε` for `x ≥ 0`, `ε > 0`: `Real.log_le_rpow_div` (at `ε = 1/2`, `log x ≤ 2√x`).
- `log b − log a ≤ (b − a)/a` for `0 < a ≤ b`: `Real.log_le_sub_one_of_pos` at `b/a`; hence
  `|log a − log b| ≤ |a − b| / min(a, b)`.
- The Taylor remainder of `log(1 − x)` for `|x| < 1`: `Real.abs_log_sub_add_sum_range_le`.
- `−log(1 − x) − x ≤ x²/(2(1 − x))` for `0 ≤ x < 1`: Tau Ceti's `Real.neg_log_one_sub_sub_le`.
  `−log(1 − x) ≤ x + 2x²` for `x ≤ 1/2`: Tau Ceti's `Real.neg_log_one_sub_le_add_two_mul_sq`;
  hence `−log(1 − x) ≤ 2x` and `(1 − x)⁻¹ ≤ e^(2x)` on `[0, 1/2]`.
- `−log(1 − x) ≤ x + x²` for every `x ≤ 1/2`, equivalently `e^(−x−x²) ≤ 1 − x`. On `[0, 1/2]`:
  `Real.neg_log_one_sub_sub_le` and `x²/(2(1 − x)) ≤ x²`. For `x ≤ 0`:
  `Real.one_sub_inv_le_log_of_pos` at `1 − x` gives `−log(1 − x) ≤ (1 − x)⁻¹ − 1`, and
  `(1 − x)⁻¹ ≤ 1 + x + x²` because `(1 + x + x²)(1 − x) = 1 − x³ ≥ 1`. The bound first fails at
  `x = 0.68380…`.

Hyperbolic and complex forms:

- `cosh x ≤ e^(x²/2)`: `Real.cosh_le_exp_half_sq`. `tanh x ≤ x` for `x ≥ 0`, equivalently
  `sinh x ≤ x cosh x`: Tau Ceti's `Real.tanh_le_self`. `x ≤ sinh x` iff `0 ≤ x`:
  `Real.self_le_sinh_iff`. `sinh x ≤ x e^(x²/6)` for `x ≥ 0`: Tau Ceti's
  `Real.sinh_le_mul_exp_sq_div_six`.
- `‖e^z − ∑_{m<n} z^m/m!‖ ≤ e^|z| − ∑_{m<n} |z|^m/m!` and `≤ |z|ⁿ e^|z|` on `ℂ`:
  `Complex.norm_exp_sub_sum_le_exp_norm_sub_sum`, `Complex.norm_exp_sub_sum_le_norm_mul_exp`.
- `(1 + t/n)ⁿ → eᵗ` as `n → ∞`, for real and for complex `t`: `Real.tendsto_one_add_div_pow_exp`,
  `Complex.tendsto_one_add_div_pow_exp`. The limit of 4.3 extends them to `𝔸`.
- `‖exp x‖ ≤ e^‖x‖` in a normed ℚ-algebra with `‖1‖ ≤ 1`: Tau Ceti's
  `TauCeti.norm_exp_le_exp_norm`. `‖exp x − 1‖ ≤ e^‖x‖ − 1` in a complete normed ℚ-algebra (no
  condition on `‖1‖`): Tau Ceti's `TauCeti.norm_exp_sub_one_le`.
- `|sin x| ≤ |x|`: `Real.abs_sin_le_abs`; hence `|sin(nx)| ≤ n|x|`.

## Layer 1: the real exponential

### 1.1 Alternation of the Taylor remainder for `x ≤ 0`

**Theorem** (`neg_one_pow_mul_exp_sub_sum_range_mem_Icc`). For `x ≤ 0` and every `n`,
`0 ≤ (−1)ⁿ (eˣ − ∑_{i<n} xⁱ/i!) ≤ |x|ⁿ/n!`.

Source: Taylor's theorem with the Lagrange remainder, DLMF 1.4.36, applied to `exp` at `a = 0`:
the remainder is `e^c xⁿ/n!` with `c` between `x` and `0`.

At `n = 2` this is `1 + x ≤ eˣ`. At `n = 3` it is Tau Ceti's quadratic bound for `x ≤ 0`. Mathlib
proves the opposite side for `x ≥ 0` (`Real.sum_le_exp_of_nonneg`). For even `n` the lower half
is Tau Ceti's `Real.sum_le_exp_of_even`, for every real `x`. The statement fails for
`x > 0`; see the Checks.

*Needs:* Mathlib `Real.hasDerivAt_exp`, `monotoneOn_of_deriv_nonneg`, `antitoneOn_of_deriv_nonpos`.
(Proved here.)

*Route.* Write `Rₙ(x) = eˣ − ∑_{i<n} xⁱ/i!`. Then `Rₙ₊₁` has derivative `Rₙ`, `Rₙ₊₁(0) = 0`, and
`R₀ = exp`. Induction on `n`; the case `n = 0` is `0 < eˣ ≤ 1` for `x ≤ 0`. Assume the claim for
`n` on `(−∞, 0]`. Put `g = (−1)ⁿ⁺¹ Rₙ₊₁`. Its derivative is `−(−1)ⁿ Rₙ ≤ 0` on `(−∞, 0]`, so `g`
is antitone there and `g(x) ≥ g(0) = 0`. Put `h(x) = (−x)ⁿ⁺¹/(n + 1)! − g(x)`. Its derivative is
`−(−x)ⁿ/n! + (−1)ⁿ Rₙ(x) ≤ 0` by the upper half of the hypothesis, and `h(0) = 0`, so `h(x) ≥ 0`.
On `x ≤ 0`, `(−x)ⁿ⁺¹ = |x|ⁿ⁺¹`.

**Checks.**

- `x = −1`, `n = 3`: `−(e⁻¹ − 1/2) = 0.13212…`, which lies in `[0, 1/6]`.
- Negative control, `x = 1`, `n = 1`: `(−1)(e − 1) = −1.718… < 0`. The sign claim fails for
  positive `x` and odd `n`.

### 1.2 The Lagrange bound on the whole line

**Theorem** (`abs_exp_sub_sum_range_le`). For every real `x` and every `n`,
`|eˣ − ∑_{i<n} xⁱ/i!| ≤ |x|ⁿ/n! · max(1, eˣ)`.

Source: DLMF 1.4.36 (Lagrange remainder), as in 1.1, with `e^c ≤ max(1, eˣ)`.

For `|x| ≤ 1`, Mathlib's `Real.exp_bound` gives the constant `(n + 1)/(n! n)`. Mathlib's complex
bound `Complex.norm_exp_sub_sum_le_norm_mul_exp` has neither the factorial nor the factor
`max(1, eˣ)` in place of `e^|x|`.

*Needs:* 1.1; Mathlib `Real.sum_le_exp_of_nonneg`, `Real.hasDerivAt_exp`,
`monotoneOn_of_deriv_nonneg`. (Proved here.)

*Route.* For `x ≤ 0` this is the upper half of 1.1, since `max(1, eˣ) = 1`. For `x ≥ 0` the
remainder `Rₙ(x)` of 1.1 is nonnegative (`Real.sum_le_exp_of_nonneg`). It remains to show
`Rₙ(x) ≤ xⁿ eˣ/n!` on `[0, ∞)`, by induction on `n`. At `n = 0` both sides are `eˣ`. Assume the
bound for `n`. Put `k(x) = xⁿ⁺¹ eˣ/(n + 1)! − Rₙ₊₁(x)`; then `k(0) = 0`, and
`k′(x) = xⁿ eˣ/n! + xⁿ⁺¹ eˣ/(n + 1)! − Rₙ(x) ≥ 0` by the hypothesis. So `k` is monotone on
`[0, ∞)` and `k ≥ 0`.

**Checks.**

- `x = −2`, `n = 2`: `|e⁻² − (1 − 2)| = 1.1353…`, at most `4/2 · 1 = 2`.
- `n = 0`: the claim reads `eˣ ≤ max(1, eˣ)`, with equality for `x ≥ 0`.
- Negative control: with `1` in place of `max(1, eˣ)` the claim fails at `x = 1`, `n = 1`, where
  `e − 1 = 1.718… > 1`.

### 1.3 The lower compound-interest bound

**Theorem** (`exp_mul_one_sub_sq_div_le_one_add_div_pow`). For `n ≥ 1` and `x ≥ −n`,
`eˣ (1 − x²/n) ≤ (1 + x/n)ⁿ`.

The upper bound `(1 + x/n)ⁿ ≤ eˣ` on the same range is in "Already available".

Source: for `x > 0`, DLMF 4.5.13 (`e^(xy/(x+y)) < (1 + x/y)^y` for `x, y > 0`) at `y = n` gives the
sharper `eˣ e^(−x²/(n+x)) ≤ (1 + x/n)ⁿ`, and `e^(−x²/(n+x)) ≥ 1 − x²/(n + x) ≥ 1 − x²/n`. DLMF does
not cover `−n ≤ x < 0`.

*Needs:* Mathlib `Real.one_sub_le_exp_neg`, `one_add_mul_le_pow`. (Proved here.)

*Route.* If `x² ≥ n`, the left side is at most `0`, while `1 + x/n ≥ 0` makes the right side
nonnegative. Otherwise `|x| < √n ≤ n`, so `t = x/n` lies in `(−1, 1)`. From
`1 − t ≤ e^(−t)` (`Real.one_sub_le_exp_neg`) we get `eᵗ(1 − t) ≤ 1`, and multiplying by
`1 + t > 0` gives `eᵗ(1 − t²) ≤ 1 + t`. Both sides are nonnegative, so taking `n`-th powers gives
`eˣ (1 − t²)ⁿ ≤ (1 + x/n)ⁿ`. Bernoulli's inequality (`one_add_mul_le_pow`, since `−t² ≥ −2`)
gives `(1 − t²)ⁿ ≥ 1 − n t² = 1 − x²/n`. Multiply by `eˣ > 0`.

**Checks.**

- `n = 1`, `x = 1/2`: `e^(1/2) · 3/4 = 1.2365…`, at most `3/2`.
- Negative control, `x < −n`: `n = 1`, `x = −2` gives `e⁻² · (−3) = −0.406…`, which exceeds
  `(1 − 2)¹ = −1`.
- Negative control, `n = 0`: in Lean `x²/0 = 0` and `(1 + x/0)⁰ = 1`, so the claim would read
  `eˣ ≤ 1`, false at `x = 1`.

### Examples

- At `n = 1` with `x ≤ 0`, 1.1 gives `1 − eˣ ≤ |x|`. At `n = 4` it gives
  `1 + x + x²/2 + x³/6 ≤ eˣ`.
- For `x ≥ 0`, 1.2 gives `eˣ − 1 − x ≤ x² eˣ/2`.

### Dependencies

Mathlib only; 1.2 uses 1.1.

## Layer 2: the real logarithm

### 2.1 Alternation of the Taylor remainder of `log (1 + x)` for `x ≥ 0`

**Theorem** (`neg_one_pow_mul_log_one_add_sub_sum_range_mem_Icc`). For `x ≥ 0` and every `n`,
`0 ≤ (−1)ⁿ (log(1 + x) − ∑_{i<n} (−1)ⁱ xⁱ⁺¹/(i + 1)) ≤ xⁿ⁺¹/(n + 1)`.

Source: DLMF 1.4.36 (Lagrange remainder) applied to `log(1 + x)` at `a = 0`: the remainder is
`(−1)ⁿ xⁿ⁺¹/((n + 1)(1 + c)ⁿ⁺¹)` with `0 < c < x`.

At `n = 1` this is `x − x²/2 ≤ log(1 + x) ≤ x`. At `n = 2` it adds
`log(1 + x) ≤ x − x²/2 + x³/3`. The statement holds for every `x ≥ 0`, including `x ≥ 1`, where
the series diverges. Mathlib's `Real.abs_log_sub_add_sum_range_le` needs `|x| < 1` and gives the
weaker bound `|x|ⁿ⁺¹/(1 − |x|)` without a sign.

*Needs:* Mathlib `Real.hasDerivAt_log`, `geom_sum_mul_neg`, `monotoneOn_of_deriv_nonneg`.
(Proved here.)

*Route.* Write `Sₙ(x)` for the sum and `g = (−1)ⁿ (log(1 + x) − Sₙ(x))`. By `geom_sum_mul_neg`
at `−x`, `∑_{i<n} (−x)ⁱ = (1 − (−x)ⁿ)/(1 + x)` for `x > −1`. So
`(log(1 + x) − Sₙ(x))′ = 1/(1 + x) − ∑_{i<n} (−x)ⁱ = (−x)ⁿ/(1 + x)`, and `g′(x) = xⁿ/(1 + x)`.
On `[0, ∞)`, `g′ ≥ 0` and `g(0) = 0`, so `g ≥ 0`. The function `xⁿ⁺¹/(n + 1) − g` vanishes at `0`
and has derivative `xⁿ − xⁿ/(1 + x) = xⁿ⁺¹/(1 + x) ≥ 0`, so it is nonnegative.

**Checks.**

- `x = 1`, `n = 2`: `log 2 − 1/2 = 0.19314…`, in `[0, 1/3]`.
- Negative control, `x < 0`: at `x = −1/2`, `n = 2`, the quantity is
  `log(1/2) − (−1/2 − 1/8) = −0.0681… < 0`.

### Examples

- 2.1 at `n = 3` gives `x − x²/2 + x³/3 − x⁴/4 ≤ log(1 + x)` for `x ≥ 0`.
- 2.1 at `n = 0` gives `0 ≤ log(1 + x) ≤ x` for `x ≥ 0`.

### Dependencies

Mathlib only.

## Layer 3: a trigonometric companion

### 3.1 `|sin(nx)| ≤ n|sin x|`

**Theorem** (`abs_sin_nat_mul_le`). For every natural `n` and real `x`, `|sin(nx)| ≤ n|sin x|`.

*Needs:* Mathlib `Real.sin_add`, `Real.abs_cos_le_one`. (Proved here.)

*Route.* Induction on `n`; at `n = 0` both sides are `0`. Expand
`sin((n + 1)x) = sin(nx) cos x + cos(nx) sin x`. With `|cos| ≤ 1`, its absolute value is at most
`|sin(nx)| + |sin x| ≤ n|sin x| + |sin x|`.

**Checks.**

- `n = 2`, `x = π/3`: `|sin(2π/3)| = √3/2 ≤ 2 · √3/2`.
- Negative control: the complex analogue is false. At `z = i`,
  `|sin(2i)| = sinh 2 = 3.6268…` exceeds `2|sin i| = 2 sinh 1 = 2.3504…`.

### Examples

- With `x = π/(2n)` for `n ≥ 1`, the theorem gives `sin(π/(2n)) ≥ 1/n`.

### Dependencies

Mathlib only.

## Layer 4: the exponential in a complete normed algebra

Throughout, `𝔸` is as in the Conventions. No two elements are assumed to commute.

### 4.1 The Taylor remainder

**Theorem** (`norm_exp_sub_sum_range_le`). For `n ≥ 1` and `x ∈ 𝔸`,
`‖exp x − ∑_{k<n} (k!)⁻¹ xᵏ‖ ≤ e^‖x‖ − ∑_{k<n} ‖x‖ᵏ/k!`, and
`‖exp x − ∑_{k<n} (k!)⁻¹ xᵏ‖ ≤ ‖x‖ⁿ e^‖x‖ / n!`.

At `n = 2` this gives `‖exp x − 1 − x‖ ≤ ‖x‖² e^‖x‖/2`. On `ℂ` the first bound is pinned in Mathlib,
and the second without the factor `1/n!` (see "Already available").

*Needs:* 1.2; Mathlib `NormedSpace.exp_series_hasSum_exp'`, `norm_pow_le'`,
`norm_tsum_le_tsum_norm`, `Real.summable_pow_div_factorial`, `Real.exp_eq_exp_ℝ`,
`NormedSpace.expSeries_div_hasSum_exp`. (Proved here.)

*Route.* `NormedSpace.exp_series_hasSum_exp'` (with `𝕂 = ℝ`) gives
`exp x = ∑_k (k!)⁻¹ xᵏ`. Removing the first `n` terms leaves the tail `∑_{k≥n} (k!)⁻¹ xᵏ`. For
`k ≥ n ≥ 1`, `‖xᵏ‖ ≤ ‖x‖ᵏ` (`norm_pow_le'`). The term `k = 0`, which would bring in `‖1‖`, is not
in the tail. The real series `∑ ‖x‖ᵏ/k!` is summable with sum `e^‖x‖`
(`Real.summable_pow_div_factorial`, `Real.exp_eq_exp_ℝ`, `NormedSpace.expSeries_div_hasSum_exp`).
So `norm_tsum_le_tsum_norm` bounds the norm of the tail by `e^‖x‖ − ∑_{k<n} ‖x‖ᵏ/k!`. The second
bound is 1.2 at the point `‖x‖ ≥ 0`, where `max(1, e^‖x‖) = e^‖x‖`.

**Checks.**

- Take `N = [[0, 1], [0, 0]]` in the 2 × 2 real matrices with the operator norm for the
  max-norm on vectors. Then `N² = 0` and `‖N‖ = 1`, so `exp N = 1 + N`. At `n = 1` the left side
  is `‖N‖ = 1 ≤ e − 1`. For `n ≥ 2` it is `0`.
- Negative control, `n = 0`: give the 2 × 2 matrices the Frobenius norm, which is submultiplicative
  but has `‖1‖ = √2`. At `x = 0`, `‖exp 0‖ = √2 > 1 = e⁰`.

### 4.2 The Lipschitz bound

**Theorem** (`norm_exp_sub_exp_le`). For `a, b ∈ 𝔸`,
`‖exp a − exp b‖ ≤ e^max(‖a‖, ‖b‖) ‖a − b‖`.

On `𝔸 = ℝ`, Tau Ceti's `Real.abs_exp_sub_exp_le` at `M = max(a, b)` gives the sharper
`|eᵃ − eᵇ| ≤ e^max(a, b) |a − b|`, since `max(a, b) ≤ max(|a|, |b|)`; 4.2 is the form that
survives in an algebra, where only norms are available. It also gives
`‖exp(a + h) − exp a‖ ≤ ‖h‖ e^(‖a‖ + ‖h‖)`.

*Needs:* Mathlib `NormedSpace.exp_series_hasSum_exp'`, `norm_pow_le'`, `norm_tsum_le_tsum_norm`,
`Real.summable_pow_div_factorial`, `Real.exp_eq_exp_ℝ`, `NormedSpace.expSeries_div_hasSum_exp`.
(Proved here.)

*Route.* Put `M = max(‖a‖, ‖b‖)`. First, `‖aᵏ − bᵏ‖ ≤ k Mᵏ⁻¹ ‖a − b‖` for `k ≥ 1`, by induction
(Tau Ceti also states this, as `TauCeti.norm_pow_sub_pow_le`).
At `k = 1` it is an equality. For the step, `aᵏ⁺¹ − bᵏ⁺¹ = a(aᵏ − bᵏ) + (a − b)bᵏ`, which holds
without commutation. With `‖bᵏ‖ ≤ ‖b‖ᵏ` for `k ≥ 1` (`norm_pow_le'`), the norm is at most
`M · k Mᵏ⁻¹‖a − b‖ + Mᵏ‖a − b‖`. Then
`exp a − exp b = ∑_{k≥1} (k!)⁻¹ (aᵏ − bᵏ)`, the `k = 0` terms cancelling. So the norm is at most
`‖a − b‖ ∑_{k≥1} k Mᵏ⁻¹/k! = ‖a − b‖ ∑_{j≥0} Mʲ/j! = e^M ‖a − b‖`. The comparison series is
summable, so the bound also gives the summability needed for `norm_tsum_le_tsum_norm`.

**Checks.**

- `𝔸 = ℝ`, `a = 1`, `b = 0`: `e − 1 = 1.718… ≤ e · 1`.
- Non-commuting: take `a = N` and `b = Nᵀ` from the Check of 4.1, with the same operator norm.
  Then `Nᵀ N ≠ N Nᵀ`, `exp a − exp b = N − Nᵀ`, and the bound reads
  `‖N − Nᵀ‖ = 1 ≤ e · 1`.

### 4.3 The compound-interest approximation

**Theorem** (`norm_exp_sub_one_add_inv_smul_pow_le`). For `n ≥ 1` and `x ∈ 𝔸`,
`‖exp x − (1 + x/n)ⁿ‖ ≤ e^‖x‖ − (1 + ‖x‖/n)ⁿ`, and
`‖exp x − (1 + x/n)ⁿ‖ ≤ ‖x‖² e^‖x‖ / (2n)`.

**Theorem** (`tendsto_one_add_inv_smul_pow_exp`). For `x ∈ 𝔸`, `(1 + x/n)ⁿ → exp x` as
`n → ∞`.

On `𝔸 = ℝ` with `x ≥ 0`, the first theorem gives `eˣ(1 − x²/(2n)) ≤ (1 + x/n)ⁿ`. This is sharper
than 1.3 for `x ≥ 0`.

*Needs:* 4.1's series facts (Mathlib `NormedSpace.exp_series_hasSum_exp'`, `norm_pow_le'`,
`norm_tsum_le_tsum_norm`, `Real.summable_pow_div_factorial`, `Real.exp_eq_exp_ℝ`,
`NormedSpace.expSeries_div_hasSum_exp`); Mathlib `Commute.add_pow`, `Nat.choose_le_pow_div`,
`Nat.choose_eq_zero_of_lt`, `Nat.descFactorial_eq_factorial_mul_choose`,
`Nat.descFactorial_eq_prod_range`, `tendsto_iff_norm_sub_tendsto_zero`; Tau Ceti
`TauCeti.abs_prod_sub_prod_le_sum_abs_sub`. (Proved here.)

*Route.* Since `1` commutes with `x`, `Commute.add_pow` gives
`(1 + x/n)ⁿ = ∑_{k≤n} C(n, k) n⁻ᵏ xᵏ`. Put `cₖ = 1/k! − C(n, k)/nᵏ`, where `C(n, k) = 0` for
`k > n` (`Nat.choose_eq_zero_of_lt`). Then `exp x − (1 + x/n)ⁿ = ∑_k cₖ xᵏ`, a convergent series,
with `c₀ = c₁ = 0`.

The coefficients satisfy `0 ≤ cₖ ≤ k(k − 1)/(2n · k!)`. The lower bound is
`C(n, k) ≤ nᵏ/k!` (`Nat.choose_le_pow_div`). For the upper bound with `k ≤ n`,
`k! C(n, k) = ∏_{j<k} (n − j)` (`Nat.descFactorial_eq_factorial_mul_choose`,
`Nat.descFactorial_eq_prod_range`). So `k! cₖ = 1 − ∏_{j<k} (1 − j/n)`, with every factor in
`[0, 1]`. Tau Ceti's `TauCeti.abs_prod_sub_prod_le_sum_abs_sub`, comparing with the all-ones
product, bounds this by `∑_{j<k} j/n = k(k − 1)/(2n)`. For `k > n`, `k! cₖ = 1`, and
`k(k − 1) ≥ (n + 1)n ≥ 2n`.

Since `cₖ = 0` for `k ≤ 1`, every remaining term has `k ≥ 2`, where `‖xᵏ‖ ≤ ‖x‖ᵏ`. Hence
`‖exp x − (1 + x/n)ⁿ‖ ≤ ∑_k cₖ ‖x‖ᵏ = e^‖x‖ − (1 + ‖x‖/n)ⁿ`. The last equality is the same
expansion for the real number `‖x‖`. Next,
`∑_k cₖ rᵏ ≤ ∑_{k≥2} k(k − 1) rᵏ/(2n · k!) = (r²/(2n)) ∑_{k≥2} rᵏ⁻²/(k − 2)! = r² eʳ/(2n)`.
For the limit, the second bound tends to `0`; conclude with
`tendsto_iff_norm_sub_tendsto_zero`.

**Checks.**

- The coefficients at `n = 2`, exactly: `c₂ = 1/2 − 1/4 = 1/4`, equal to the bound
  `2 · 1/(2 · 2 · 2!) = 1/4`. Next, `c₃ = 1/6 − 0 = 1/6 ≤ 6/(4 · 6) = 1/4`.
- `𝔸 = ℝ`, `x = 1`, `n = 2`: `e − 9/4 = 0.4683…`, at most `e − 9/4` and at most `e/4 = 0.6796…`.
- For the nilpotent `N` of 4.1, `(1 + N/n)ⁿ = 1 + N = exp N`, so the left side of both bounds
  is `0`.

### Examples

- 4.1 at `n = 1`: `‖exp x − 1‖ ≤ e^‖x‖ − 1 ≤ ‖x‖ e^‖x‖`. On `ℂ` this is DLMF 4.5.16. In a complete
  normed ℚ-algebra the first inequality is Tau Ceti's `TauCeti.norm_exp_sub_one_le`.
- 4.3 at `n = 1`: `‖exp x − 1 − x‖ ≤ e^‖x‖ − 1 − ‖x‖`. This is the case `n = 2` of the first
  bound of 4.1.

### Dependencies

Mathlib; 1.2 (in 4.1); Tau Ceti's `TauCeti.abs_prod_sub_prod_le_sum_abs_sub` (in 4.3).

## Scope and ownership

**Owned here.** The sign and size of the Taylor remainder of `exp` on `ℝ`, and the lower
compound-interest bound (Layer 1). The alternating Taylor bounds for `log(1 + x)` on `[0, ∞)`
(Layer 2). The bound `|sin(nx)| ≤ n|sin x|` (Layer 3). The Taylor
remainder, the Lipschitz bound and the compound-interest approximation of `NormedSpace.exp`, with
the limit `(1 + x/n)ⁿ → exp x` (Layer 4).

**Boundaries.** Inequalities for finite products, such as `∏(1 − aᵢ) ≤ e^(−∑aᵢ)` and the
Weierstrass product inequalities, are not treated here; 4.3 only uses the pinned Tau Ceti
inequality `TauCeti.abs_prod_sub_prod_le_sum_abs_sub`. Bounds on factorials and binomial
coefficients (`log n!`, `C(n, k) ≤ (en/k)ᵏ`) are not treated. MatrixFunctionsAndMatrixEquations
3.3 owns the derivative of a power series in a complex Banach algebra and its norm bound. The
mean value theorem applied to that derivative gives another route to 4.2 for complex algebras;
4.2 does not use it.

**Carriers.** Layer 4 asks for a normed real algebra. Its proofs use only the rational
coefficients `1/k!` and `C(n, k)/nᵏ`, so the statements hold in any complete normed ℚ-algebra.
They are stated over `ℝ` because Mathlib does not infer a normed ℚ-algebra structure from a normed
real one. Every complex Banach algebra is a real one, so it is covered.

**Prior formalization.** None of the targets is in pinned Mathlib or pinned Tau Ceti. Public
Lean projects re-prove several of them, for example the following.

- 3.1: cc-chen-tech/riemann-pnt-lean4 (commit `6d07f7371`),
  `PrimeNumberTheorem/VKEdgePiOverTwoAbelDual.lean`,
  `PrimeNumberTheorem.VKEdgePiOverTwo.abs_sin_nat_mul_le`; k3nfalt/longtails (`1094ac9a0`),
  `LongTails/Proofs/ChebyshevResidual.lean`, `OracleTemplate.BatchedChebyshev.abs_sin_nat_mul_le`;
  openai/math (`231fff3d8`), `lean/OAI/Probability/SKGap/Terminal/SpinChebyshev.lean`,
  `OAI.SKGapCutoff.abs_sin_nat_mul_le`; ChaseCrawff/bcc-sharp (`bb29dc969`),
  `lean/BccSharp/TwoSite/MontgomeryBasic.lean`, `BccSharp.Coulomb.Montgomery.abs_sin_nat_mul_le`;
  bjbraams/lean-DLMF (`0d91fdb6c`), `DLMF/BernoulliEuler/Inequalities.lean`,
  `DLMF.BernoulliEuler.abs_sin_nat_mul_le`; mhogrefe/azurite (`ef70a23a0`),
  `Azurite/Texts/DLMF/Chapter1/Section15Fourier.lean`, `Azurite.DLMF.abs_sin_nat_mul_le`.
- `−log(1 − x) ≤ x + x²` (in "Already available", not a target): stated under the name
  `neg_log_one_sub_le` in the shapes `x + x²`, `x + 2x²`, `2x` and `x/(1 − x)`:
  elinalise-dragonroad/open-math-agents (`960a6f045`), `proofs/Bloch.landauConstant_lower_bound.R1.H2.lean`,
  `LandauLog.neg_log_one_sub_le` (on `[0, 1/2]`); vincitamore/lean-formalizations (`23da016d8`),
  `third_party/atlas-lean/Atlas/AnAlgorithmistsToolkit/code/MultiplicativeWeights.lean`,
  `MultiplicativeWeights.neg_log_one_sub_le` (on `(0, 1/2]`); anthropics/fermats-last-theorem
  (`6e837e753`), `P2M/Sol/S_FrobeniusDensity_primeSum_toReal_add_log_isBigO.lean`, the `x + 2x²`
  form.
- 2.1 at fixed degrees, under the name `log_one_add_lower`:
  michael-haufschild-gib/hgt (`f55134867`),
  `formal/GaloisForLFunctions/RHTower/DivisorSmoothBlockOrientation.lean`,
  `RHTower.log_one_add_lower` (degree 2); Volkopat/math (`a4c30c6bb`),
  `results/oeis-a175406/proof.lean`, `OMA.D_oeis_a175406.log_one_add_lower` (degree 4);
  Jayyhk/erdos-lean (`5f4b1c530`), `problems/703/Erdos703.lean`,
  `Erdos703.Erdos703FranklRodl.log_one_add_lower` (`s − s² ≤ log(1 + s)`).
- 1.1 and 1.2 at fixed degree: Kisketch/epi-work-complete (`dba2b420e`),
  `epi_formal/EpiFormal/ResidueAsymptotic.lean`, `ResidueAsymptotic.exp_neg_le_one_sub_add_sq`
  (private; `e^(−t) ≤ 1 − t + t²` for `t ≥ 0`);
  NLA-lib/NLAlib (`99fe439f9`), `NLAlib/Probability/Orlicz.lean`,
  `NLAlib.exp_le_one_add_add_sq_mul_exp_abs_div_two`.
- 4.1: under the names `norm_exp_sub_one_sub_le` (the case `n = 2`, mostly with `‖x‖² e^‖x‖`) and
  `norm_exp_sub_sum_le`, in normed-algebra or matrix form:
  spitters/CatCrypt-core (`b6aac094e`), `CatCryptCore/ForMathlib/ExpTaylorTail.lean`,
  `NormedSpace.norm_exp_sub_sum_le`
  (complex algebras); Pandaemonium/StandardModel (`af17e47cc`),
  `PhysicsSM/Draft/NullEdge/TwoFactorExpBridge.lean`,
  `TwoFactorExpBridge.norm_exp_sub_one_sub_le`; NetRxn/SK_EFT_Hawking (`47c97e1eb`),
  `lean/SKEFTHawking/LindbladCPSemigroup.lean`, `SKEFTHawking.OpenSystems.norm_exp_sub_sum_le`
  (complex algebras with `‖1‖ = 1`).
- 4.2: under the name `norm_exp_sub_exp_le`, mostly for `Complex.exp`; in a normed algebra with
  `e^max(‖a‖, ‖b‖)` or `e^r` on a ball, some only under `‖1‖ ≤ 1` or with a factor `‖1‖²`:
  CogniPilot/gnc_lean (`0c01537b9`), `GNC/Magnus/ExponentialPerturbation.lean`,
  `GNC.Magnus.norm_exp_sub_exp_le`
  (complete normed real algebras); leonardopedro/timepiece (`647432185`),
  `BookProof/Sirk/ChapterSirkGroupTransfer.lean`,
  `BookProof.ChapterSirkGroupTransfer.norm_exp_sub_exp_le` (on a ball); VladimirReshetnikov/BCH
  (`55bca2ef9`), `lean/BCH/Remainder.lean`, `BCH.norm_exp_sub_exp_le` (with the factor `‖1‖²`);
  siddhartha-gadgil/PlasmaLean (`0810d21f2`), `PlasmaLean/Certificates/ConvAlgebra.lean`,
  `PlasmaLean.Certificates.norm_exp_sub_exp_le` (on a ball, in one convolution algebra).

These libraries are not dependencies of Tau Ceti.

google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0) proves, without
`sorry`, the following.

- The case `x ≥ 0` of 1.2, as `Real.exp_sub_sum_range_le` in
  `PaperLib/Analysis/JordanBanach/Exponential.lean`. The same file has the coefficient
  inequality `0 ≤ cₖ` of 4.3, as `Real.inv_factorial_sub_choose_div_pow_nonneg`.
- The second bound of 4.1, as `NumericalAnalysis.norm_exp_sub_sum_le` in
  `PaperLib/NumericalAnalysis/TimeIntegration/YoshidaSplitting.lean`, over the same carrier as
  here (and as a private lemma `norm_exp_sub_range_sum_le` in
  `PaperLib/NumericalAnalysis/TimeIntegration/MagnusSplitting.lean`).
- 4.2, as `NormedSpace.norm_exp_sub_exp_le` in
  `PaperLib/NumericalAnalysis/TimeIntegration/MagnusSplitting.lean`, over the same carrier as
  here, with the product written `‖a − b‖ · e^max(‖a‖, ‖b‖)`. Variants: a private lemma of the
  same name for complete normed ℂ-algebras in `PaperLib/Analysis/Spectral/WeylVonNeumann.lean`,
  `TauCeti.RiemannSurface.MeromorphicFunction.norm_exp_sub_exp_le` for complex matrices in
  `PaperLib/Analysis/MeromorphicDifference/DiskApproximation.lean`, and the ball form
  `norm_exp_sub_exp_le` in `PaperLib/NumericalAnalysis/TimeIntegration/LieGroupIntegrators.lean`.
- The first bound of 4.3 with a scaling parameter over an `RCLike` field, as a private lemma
  `norm_exp_sub_one_add_smul_pow_le`, and the limit of 4.3, as
  `NormedSpace.tendsto_one_add_inv_smul_pow_exp`, both in
  `PaperLib/Analysis/Matrix/ExponentialLimit.lean`.
- The power-difference step of 4.2, as private lemmas `norm_pow_sub_pow_le` in
  `PaperLib/Geometry/Lie/DysonSeries.lean` (normed rings) and
  `PaperLib/Analysis/Matrix/LieTrotter.lean` (matrices).
- 3.1, as private lemmas named `abs_sin_nat_mul_le` in
  `PaperLib/Analysis/Fourier/TrigonometricPolynomial.lean`,
  `PaperLib/Analysis/Fourier/DiracWalkFourier.lean` and
  `PaperLib/Analysis/OrthogonalPolynomials/BivariateChebyshev.lean`.

This roadmap restates for Tau Ceti results that PaperLib has in Lean.

**Relation to PaperLib.** (1) PaperLib states its algebra results over an `RCLike` field `𝕜`.
Here the scalars are `ℝ`, which covers complex algebras through their real structure. (2) The
limit of 4.3 has the same shape as PaperLib's `NormedSpace.tendsto_one_add_inv_smul_pow_exp`,
with `(n : ℝ)⁻¹` in place of `(n : 𝕜)⁻¹`. It is the standard form of that statement. (3) The
second bound of 4.1 and 4.2 restate PaperLib's `NumericalAnalysis.norm_exp_sub_sum_le` and
`NormedSpace.norm_exp_sub_exp_le` over the same carrier; they are kept because Layer 4 should
give the whole family in one place, and 4.2 writes the factor `e^max(‖a‖, ‖b‖)` first.
(4) 4.1 adds the exact majorant `e^‖x‖ − ∑_{k<n} ‖x‖ᵏ/k!`, and 4.3 adds the bound
`‖x‖² e^‖x‖/(2n)`. Neither is in PaperLib. 1.1, 1.3, 2.1 and 1.2 for `x < 0` are not in
PaperLib.

## Exact supplier contracts

### From Mathlib

- `Real.hasDerivAt_exp (x : ℝ) : HasDerivAt rexp (rexp x) x`,
  `Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean`. `Real.hasDerivAt_log`
  (`x ≠ 0 → HasDerivAt log x⁻¹ x`), `Mathlib/Analysis/SpecialFunctions/Log/Deriv.lean`.
- `monotoneOn_of_deriv_nonneg`, `antitoneOn_of_deriv_nonpos` (convex domain `D`, `f` continuous
  on `D` and differentiable on its interior, derivative sign on the interior),
  `Mathlib/Analysis/Calculus/Deriv/MeanValue.lean`.
- `Real.one_sub_le_exp_neg (x : ℝ) : 1 − x ≤ rexp (−x)` and `Real.sum_le_exp_of_nonneg`
  (`0 ≤ x → ∑ i ∈ range n, x ^ i / i ! ≤ rexp x`), `Mathlib/Analysis/Complex/Exponential.lean`.
- `one_add_mul_le_pow` (`−2 ≤ a → 1 + n * a ≤ (1 + a) ^ n`, linear ordered ring),
  `Mathlib/Algebra/Order/Ring/Pow.lean`.
- `geom_sum_mul_neg (x : R) (n : ℕ) : (∑ i ∈ range n, x ^ i) * (1 − x) = 1 − x ^ n`,
  `Mathlib/Algebra/Ring/GeomSum.lean`.
- `Real.sin_add`, `Real.abs_cos_le_one`, `Mathlib/Analysis/Complex/Trigonometric.lean`.
- `NormedSpace.exp_series_hasSum_exp'` (complete normed `𝕂`-algebra, `𝕂` a nontrivially normed
  field of characteristic zero: `HasSum (fun n ↦ (n !)⁻¹ • x ^ n) (exp x)`) and
  `NormedSpace.expSeries_div_hasSum_exp` (complete normed division ℚ-algebra),
  `Mathlib/Analysis/Normed/Algebra/Exponential.lean`. `Real.exp_eq_exp_ℝ`,
  `Mathlib/Analysis/SpecialFunctions/Exponential.lean`.
- `norm_pow_le'` (`0 < n → ‖a ^ n‖ ≤ ‖a‖ ^ n`, seminormed ring),
  `Mathlib/Analysis/Normed/Ring/Basic.lean`. `norm_tsum_le_tsum_norm` (summable norms),
  `Mathlib/Analysis/Normed/Group/InfiniteSum.lean`. `Real.summable_pow_div_factorial`,
  `Mathlib/Analysis/SpecificLimits/Normed.lean`. `tendsto_iff_norm_sub_tendsto_zero`,
  `Mathlib/Analysis/Normed/Group/Continuity.lean`.
- `Commute.add_pow` (`Commute x y → (x + y) ^ n = ∑ m ∈ range (n + 1), x ^ m * y ^ (n − m) *
  n.choose m`), `Mathlib/Data/Nat/Choose/Sum.lean`. `Nat.choose_le_pow_div`
  (`(n.choose r : α) ≤ n ^ r / r !`), `Mathlib/Data/Nat/Choose/Bounds.lean`.
  `Nat.choose_eq_zero_of_lt`, `Nat.descFactorial_eq_factorial_mul_choose`,
  `Mathlib/Data/Nat/Choose/Basic.lean`. `Nat.descFactorial_eq_prod_range`,
  `Mathlib/Data/Nat/Factorial/BigOperators.lean`.

### From Tau Ceti

- `TauCeti.abs_prod_sub_prod_le_sum_abs_sub` (for a finset `s` and `a b : ι → ℝ` with
  `|a i| ≤ 1` and `|b i| ≤ 1` on `s`: `|∏ a − ∏ b| ≤ ∑ |a i − b i|`),
  `TauCeti/Analysis/Normed/Ring/ProdSubProd.lean`; used in 4.3.

## References

- DLMF, NIST Digital Library of Mathematical Functions, §4.5 (Inequalities), equations 4.5.1–4.5.16,
  https://dlmf.nist.gov/4.5. Several "Already available" rows and the case `n = 1` of 4.1 on `ℂ`
  (4.5.16) are stated there.
