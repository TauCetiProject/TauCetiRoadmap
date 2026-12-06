# Roadmap: ratio and regression estimators under simple random sampling

**Summary.** A finite population of `N` units carries a study variable `y` and an auxiliary
variable `x` whose population mean `X̄` is known. A simple random sample of `n` units is drawn
without replacement, every set of `n` units having probability `1/C(N, n)`. The ratio estimator
`(ȳ/x̄) X̄` and the regression estimator `ȳ + b (X̄ − x̄)` use the auxiliary variable to estimate
the population mean `Ȳ`. The standard derivations give their bias and mean-square error only "to
the second order of approximation", by truncating a power series in `(x̄ − X̄)/X̄`. This roadmap
states only exact results: identities and inequalities for every finite population and every
sample size allowed by their hypotheses, with no limit in `n` or `N`. Variances and covariances
`S` have divisor `N − 1`, and `1 − n/N` is the finite-population correction.

The headline theorems are these.

- *Difference estimator.* For a fixed slope `β` and `1 ≤ n ≤ N`, `ȳ + β (X̄ − x̄)` is unbiased with
  variance `(1 − n/N)/n · (S_Y² − 2β S_YX + β² S_X²)`. Its variance exceeds the one at the
  population slope `β₀ = S_YX/S_X²` by exactly `(1 − n/N)/n · (β − β₀)² S_X²`; so the slope `β₀`
  is at least as good as the sample mean (`β = 0`) and as the linearised ratio estimator
  (`β = Ȳ/X̄`), for every such `n`.
- *Estimated slope.* For `1 ≤ n ≤ N` and any slope computed from the sample, for instance the
  least-squares slope, the bias of the regression estimator is exactly `−Cov(b, x̄)`, and the
  square root of its mean-square error is within `√E[(b − β₀)² (x̄ − X̄)²]` of
  `√((1 − n/N)/n · (S_Y² − S_YX²/S_X²))`.
- *Ratio estimator.* If the sample means of `x` lie in `[m, M]` with `m > 0` on every sample of
  size `n`, `1 ≤ n ≤ N`, the mean-square error of the ratio estimator lies between `(X̄/M)² V` and
  `(X̄/m)² V`, where `V = (1 − n/N)/n · (S_Y² − 2R S_YX + R² S_X²)` and `R = Ȳ/X̄`; its bias is
  `(1 − n/N)/n · (R S_X² − S_YX)/X̄` plus an explicit remainder of absolute value at most
  `(X̄/m) E[|ȳ − R x̄| ((x̄ − X̄)/X̄)²]`.
- *Hartley–Ross.* If no `x` value is zero and `2 ≤ n ≤ N`, the ratio-type estimator
  `r̄ X̄ + n(N − 1)/(N(n − 1)) · (ȳ − r̄ x̄)`, built from the mean `r̄` of the unit ratios `y/x`, is
  exactly unbiased for `Ȳ`.

The design is that of MathematicalStatisticsFoundations 9.5, Mathlib's uniform measure on the sets
of `n` units. Layer 1 computes the covariance of two sample means and shows that the sample
covariance is unbiased. Layer 2 treats `ȳ + b (X̄ − x̄)` with a fixed slope, then with a slope
computed from the sample. Layer 3 treats the ratio estimator and the Hartley–Ross estimator.

## Conventions

- The population is a finite type `U` with `N = Fintype.card U` units; `y, x : U → ℝ`. The design
  of size `n` is `uniformOn {s : Finset U | s.card = n}` on `Finset U` (the set is Mathlib's
  `Set.powersetCard U n` by definition), with a measurable space in
  which singletons are measurable (then every subset of the finite type `Finset U` is
  measurable). For `n ≤ N` it is a probability measure giving mass `1/C(N, n)` to each set of `n`
  units; for `n > N` the set of samples is empty and the design is the zero measure. `E`, `Var`
  and `Cov` are Mathlib's integral, `variance` and `covariance` against the design.
- `Ȳ = popMean y = N⁻¹ ∑ᵢ yᵢ`; `S_YX = popCov y x = (N − 1)⁻¹ ∑ᵢ (yᵢ − Ȳ)(xᵢ − X̄)`, with
  `N − 1` read in `ℝ`, and `S_Y² = popCov y y`. With Lean's `0⁻¹ = 0`, `popCov` is `0` when
  `N ≤ 1`. `R = Ȳ/X̄` and `β₀ = S_YX/S_X²`; when `S_X² = 0`, Lean reads `β₀ = 0`.
- For a sample `s`, `ȳ(s) = sampleMean y s = |s|⁻¹ ∑_{i ∈ s} yᵢ` and
  `s_YX(s) = sampleCov y x s = (|s| − 1)⁻¹ ∑_{i ∈ s} (yᵢ − ȳ(s))(xᵢ − x̄(s))`. Both use the size of
  `s`; under the design of size `n` every sample has size `n`, and the integrals only see those
  samples.
- `regressionEstimator b y x s = ȳ(s) + b(s) (X̄ − x̄(s))` for a slope statistic
  `b : Finset U → ℝ`; the constant slope `fun _ ↦ β` gives the difference estimator.
  `ratioEstimator y x s = (ȳ(s)/x̄(s)) X̄`.
- `rᵢ = yᵢ/xᵢ` are the unit ratios, `R̄` their population mean and `r̄(s)` their sample mean;
  `hartleyRoss y x s = r̄(s) X̄ + |s|(N − 1)/(N(|s| − 1)) · (ȳ(s) − r̄(s) x̄(s))`.
- The finite-population correction is written `1 − n/N`. Shalabh's notes write `f = (N − n)/N` for
  the same factor; the formulas of this roadmap are in terms of `1 − n/N`.
- Two facts are used throughout; both are written out here.
  - *Averages.* By `Finset.mem_powersetCard`, `{s | s.card = n}` is the finset
    `univ.powersetCard n`, with `C(N, n)` elements (`Finset.card_powersetCard`). Integrals against
    the design are averages over it (Tau Ceti's `Finset.integral_uniformOn_finset`), every
    function is integrable (`Finset.integrable_uniformOn_finset`) and has finite moments of all
    orders; for `n ≤ N` the design is a probability measure, so `covariance_eq_sub` and
    `covariance_self` apply to every pair of functions.
  - *Unbiasedness of the sample mean (U).* For `1 ≤ n ≤ N`, `E ȳ = Ȳ`. A unit `i` lies in
    `C(N − 1, n − 1)` of the `C(N, n)` samples, and `C(N − 1, n − 1)/C(N, n) = n/N`; so
    `E ∑_{i ∈ s} yᵢ = (n/N) ∑ᵢ yᵢ`, and dividing by `n` gives `Ȳ`.
    (MathematicalStatisticsFoundations 9.5 states this for `Fin N`, in prose.)

## Layer 1: moments under simple random sampling

### 1.1 The covariance of two sample means

`covariance_sampleMean_uniformOn`: for `n ≤ N`,
`Cov(ȳ, x̄) = (1 − n/N)/n · S_YX`.

No lower bound on `n` is needed: for `n = 0` the design is the point mass at the empty sample, the
covariance is `0`, and the right side is `0` because `(1 − 0)/0 = 0` in Lean.

Route (proved here). If `n = 0`, see above. If `n = N`, the only sample is `U` itself, `ȳ` and
`x̄` are constant, and both sides are `0`. Otherwise `1 ≤ n < N`, so `N ≥ 2`. A pair of distinct
units lies in `C(N − 2, n − 2)` of the `C(N, n)` samples (in none if `n = 1`), a fraction
`n(n − 1)/(N(N − 1))`, and a
single unit in a fraction `n/N` (see (U)). Expanding the product of the two sample sums,
`n² E[ȳ x̄] = (n/N) ∑ᵢ yᵢxᵢ + n(n − 1)/(N(N − 1)) · ((∑ᵢ yᵢ)(∑ᵢ xᵢ) − ∑ᵢ yᵢxᵢ)`. Subtract
`E ȳ · E x̄ = Ȳ X̄` (U) and collect: the coefficient of `∑ᵢ yᵢxᵢ` is `(N − n)/(nN(N − 1))`, that
of `Ȳ X̄` is `−(N − n)/(n(N − 1))`, so `Cov(ȳ, x̄) = (N − n)/(nN(N − 1)) · (∑ᵢ yᵢxᵢ − N Ȳ X̄)`,
and `∑ᵢ yᵢxᵢ − N Ȳ X̄ = (N − 1) S_YX`. (Shalabh [SH2], pp. 13–14, gives this computation for
`x = y`.)

*Needs:* (U); Mathlib `covariance_eq_sub`, `Finset.mem_powersetCard`, `Finset.card_powersetCard`;
Tau Ceti `Finset.integral_uniformOn_finset`, `Finset.integrable_uniformOn_finset`.

**Checks.**
- For `N = 2`, `n = 1`, `y = x = (0, 2)`: `Var ȳ = 1 = (1 − 1/2) · 2/1`.
- `n ≤ N` is needed: for `N = 2`, `y = x = (0, 2)` and `n = 3` the design is the zero measure and
  the covariance is `0`, while the right side is `(1 − 3/2)/3 · 2 = −1/3`.

### 1.2 The sample covariance is unbiased

`integral_sampleCov_uniformOn`: for `2 ≤ n ≤ N`, `E s_YX = S_YX`.

Route (proved here). On a sample of size `n`,
`(n − 1) s_YX = ∑_{i ∈ s} yᵢxᵢ − n ȳ x̄`. By (U) applied to `yx`,
`E ∑_{i ∈ s} yᵢxᵢ = (n/N) ∑ᵢ yᵢxᵢ`, and by 1.1 and (U), `E[ȳ x̄] = (1 − n/N)/n · S_YX + Ȳ X̄`.
With `∑ᵢ yᵢxᵢ = (N − 1) S_YX + N Ȳ X̄`, the expectation of `(n − 1) s_YX` is
`(n/N)(N − 1) S_YX − ((N − n)/N) S_YX = (n − 1) S_YX`; divide by `n − 1 ≥ 1`. (Shalabh [SH2],
p. 14, for `x = y`; [SH5], p. 17, uses the statement for `s_xy`.)

*Needs:* 1.1; (U).

**Checks.**
- `2 ≤ n` is needed: for `N = 2`, `y = x = (0, 2)`, `n = 1`, every sample covariance is `0`
  (divisor `0`), while `S_Y² = 2`.

### Examples

For the population `x = (1, 2, 4, 3, 5, 2)`, `y = (2, 3, 7, 5, 9, 1)` (`N = 6`): `Ȳ = 9/2`,
`X̄ = 17/6`, `S_Y² = 19/2`, `S_YX = 43/10`, `S_X² = 13/6`. With `n = 3`, the 20 samples give
`Var ȳ = 19/12 = (1/2)/3 · 19/2`, and the average of `s_YX` over them is `43/10`.

### Dependencies

Mathlib; Tau Ceti (`Finset.integral_uniformOn_finset`, `Finset.integrable_uniformOn_finset`).

## Layer 2: difference and regression estimators

### 2.1 The difference estimator

`moments_regressionEstimator_const`: for a fixed `β` and `1 ≤ n ≤ N`, with
`d_β = regressionEstimator (fun _ ↦ β) y x`,
1. `E d_β = Ȳ`;
2. `Var d_β = (1 − n/N)/n · (S_Y² − 2β S_YX + β² S_X²)`;
3. `Var d_β − Var d_{β₀} = (1 − n/N)/n · (β − β₀)² S_X²`, with `β₀ = S_YX/S_X²` (Lean's `β₀ = 0`
   when `S_X² = 0`);
4. if moreover `n ≥ 2`, the estimate `(1 − n/N)/n · (s_Y² − 2β s_YX + β² s_X²)` has expectation
   `Var d_β`.

By 3, `d_{β₀}` has variance at most that of the sample mean (`β = 0`), with the exact difference
`(1 − n/N)/n · S_YX²/S_X²` when `S_X² ≠ 0`, and at most that of the linearised ratio estimator
`d_R`, with difference `(1 − n/N)/n · (R − β₀)² S_X²`.

Route (proved here). 1: linearity and (U) for `y` and `x`. 2: `d_β = ȳ − β x̄ + β X̄`; the
constant does not change the variance (`variance_add_const`), and
`Var(ȳ − β x̄) = Var ȳ − 2β Cov(ȳ, x̄) + β² Var x̄` (`variance_sub`, `covariance_self`,
`covariance_const_mul_right`); insert 1.1 three times.
3: by 2 the difference is `(1 − n/N)/n · ((β² − β₀²) S_X² − 2(β − β₀) S_YX)`. If `S_X² ≠ 0`, then
`S_YX = β₀ S_X²` and the bracket is `(β − β₀)² S_X²`. If `S_X² = 0`, then either `N ≤ 1` and
`S_YX = 0` by definition, or `x` is constant and again `S_YX = 0`; both sides are `0`. 4:
linearity and 1.2 applied to `(y, y)`, `(y, x)`, `(x, x)`, compared with 2. ([SH6], pp. 2–4, for
1, 2, the completed square behind 3 and the unbiased variance estimate 4.)

*Needs:* 1.1, 1.2; (U); Mathlib `variance_add_const`, `variance_sub`, `covariance_self`,
`covariance_const_mul_right`.

**Checks.**
- In the example of Layer 1 with `n = 3`: `β₀ = 129/65`, `Var d_{β₀} = 157/975`, against
  `Var ȳ = 19/12` and `Var d_R = 944/4335` (`R = 27/17`).
- `n = N`: every variance is `0` and the estimator equals `Ȳ`.

### 2.2 Regression estimators with an estimated slope

`bias_and_mse_regressionEstimator`: for every slope statistic `b : Finset U → ℝ` and
`1 ≤ n ≤ N`,
1. `E[regressionEstimator b y x] − Ȳ = −Cov(b, x̄)`;
2. `|√E[(regressionEstimator b y x − Ȳ)²] − √((1 − n/N)/n · (S_Y² − S_YX²/S_X²))|` is at most
   `√E[(b − β₀)² (x̄ − X̄)²]`.

The classical regression estimator takes for `b` the least-squares slope `s_YX/s_X²`. Part 2 says
that its root mean-square error differs from the root of the optimal fixed-slope variance of 2.1
by at most the root mean square of `(b − β₀)(x̄ − X̄)`; the textbook statement "MSE ≈
`(1 − n/N)/n · S_Y² (1 − ρ²)`" ([SH6], p. 7) is the case where that term is dropped.

Route (proved here). 1: `regressionEstimator b y x − Ȳ = (ȳ − Ȳ) + b (X̄ − x̄)`; by (U) the first
term has mean `0`, and `E[b (X̄ − x̄)] = X̄ E b − E[b x̄] = −Cov(b, x̄)` because `E x̄ = X̄`
(`covariance_eq_sub`). 2: on every sample, `regressionEstimator b y x − Ȳ = A − B` with
`A = d_{β₀} − Ȳ` and `B = (b − β₀)(x̄ − X̄)`. By 2.1 (parts 1 and 2 at `β = β₀`),
`E A² = (1 − n/N)/n · (S_Y² − 2β₀ S_YX + β₀² S_X²)`, which equals
`(1 − n/N)/n · (S_Y² − S_YX²/S_X²)` (if `S_X² = 0`, both are `(1 − n/N)/n · S_Y²`, since then
`S_YX = 0` as in 2.1). The expectations are averages over the `C(N, n)` samples, so
`√E[(A − B)²]`, `√E A²` and `√E B²` are `C(N, n)^(−1/2)` times Euclidean norms of vectors indexed
by the samples, and `|‖A − B‖ − ‖A‖| ≤ ‖B‖` (`abs_norm_sub_norm_le`). ([SH6], p. 6, for 1.)

*Needs:* 2.1; (U); Mathlib `covariance_eq_sub`, `abs_norm_sub_norm_le`, `EuclideanSpace.norm_eq`.

**Checks.**
- `b` constant equal to `β₀`: part 2 reads `0 ≤ 0`; for constant `b = β`, the right side is
  `|β − β₀| √Var x̄`.
- `1 ≤ n` is needed in 1: for `n = 0`, `N = 2`, `y = x = (0, 2)` and `b = 0`, the left side is
  `0 − 1 = −1` (the empty sample has mean `0`) and the right side is `0`.

### Examples

In the example of Layer 1 with `n = 3`, the least-squares slope `b = s_YX/s_X²` (no sample has
`s_X² = 0`) gives bias `−5009/26208 ≈ −0.19112`, equal to `−Cov(b, x̄)`, and mean-square error
`462567733/858574080 ≈ 0.53876`. Here `√0.53876 ≈ 0.73400`, `√(157/975) ≈ 0.40128` and the right
side of part 2 is `√(1391922473/4292870400) ≈ 0.56942`: the bound holds, and the estimated slope
does worse than `β₀` in this small sample.

### Dependencies

Layer 1. Mathlib.

## Layer 3: ratio estimators

### 3.1 The mean-square error sandwich

`mse_ratioEstimator_mem_Icc`: if `1 ≤ n ≤ N`, `0 < m` and `m ≤ x̄(s) ≤ M` for every sample of size
`n`, then `(X̄/M)² V ≤ E[(Ŷ_R − Ȳ)²] ≤ (X̄/m)² V`, where `Ŷ_R = ratioEstimator y x` and
`V = (1 − n/N)/n · (S_Y² − 2R S_YX + R² S_X²)`.

`V` is the variance of the linearised ratio estimator `d_R` of 2.1, and the formula textbooks give
for the mean-square error of `Ŷ_R` "to the second order" ([SH5], pp. 6–7). The sandwich replaces
that approximation; with `m` and `M` the least and largest sample means of `x`, both bounds are
attained when `x` is constant.

Route (proved here). `X̄ ≥ m > 0` by (U). On every sample,
`Ŷ_R − Ȳ = (X̄/x̄)(ȳ − R x̄)` because `R X̄ = Ȳ`, and `ȳ − R x̄ = d_R − Ȳ`. By 2.1 (parts 1 and 2
at `β = R`), `E[(ȳ − R x̄)²] = Var d_R = V`. On every sample `(X̄/M)² ≤ (X̄/x̄)² ≤ (X̄/m)²`;
multiply by `(ȳ − R x̄)² ≥ 0` and average (`integral_mono`).

*Needs:* 2.1; (U); Mathlib `integral_mono`.

**Checks.**
- In the example of Layer 1 with `n = 3`: `m = 5/3`, `M = 4`, `V = 944/4335`, and
  `E[(Ŷ_R − Ȳ)²] = 5397249071/20490624000 ≈ 0.26340` lies between `59/540 ≈ 0.10926` and
  `236/375 ≈ 0.62933`. It exceeds `V ≈ 0.21776`, so `V` is not an upper bound.
- `x` constant equal to `3` and the same `y`: `Ŷ_R = ȳ`, and the mean-square error and both
  bounds equal `19/12`.

### 3.2 The bias of the ratio estimator with an exact remainder

`bias_ratioEstimator_eq_add`: if `1 ≤ n ≤ N`, `0 < m` and `m ≤ x̄(s)` for every sample of size
`n`, then with `ū = ȳ − R x̄` and `ε = (x̄ − X̄)/X̄`,
1. `E Ŷ_R − Ȳ = (1 − n/N)/n · (R S_X² − S_YX)/X̄ + E[ū ε² X̄/x̄]`;
2. `|E[ū ε² X̄/x̄]| ≤ (X̄/m) E[|ū| ε²]`.

The first term is Shalabh's second-order bias `Ȳ (f/n) C_X (C_X − ρ C_Y)` ([SH5], p. 4, with
`f = 1 − n/N`), written with `R = Ȳ/X̄`.

Route (proved here). `X̄ ≥ m > 0` by (U). On every sample `x̄ = X̄ (1 + ε)` with `1 + ε > 0`, and
`1/(1 + ε) = 1 − ε + ε²/(1 + ε)`; hence `Ŷ_R − Ȳ = (X̄/x̄) ū = ū − ū ε + ū ε² X̄/x̄`. By 2.1 (part
1 at `β = R`), `E ū = 0`. Since `E ū = 0` and `E x̄ = X̄`,
`E[ū ε] = Cov(ū, x̄)/X̄ = (Cov(ȳ, x̄) − R Var x̄)/X̄ = (1 − n/N)/n · (S_YX − R S_X²)/X̄` by 1.1
(`covariance_eq_sub`, `covariance_self`). This gives 1. For 2, `0 < X̄/x̄ ≤ X̄/m` on every sample,
so `|ū ε² X̄/x̄| ≤ (X̄/m) |ū| ε²`; average (`abs_integral_le_integral_abs`, `integral_mono`).

*Needs:* 1.1, 2.1; (U); Mathlib `covariance_eq_sub`, `covariance_self`,
`abs_integral_le_integral_abs`, `integral_mono`.

**Checks.**
- In the example of Layer 1 with `n = 3` (`m = 5/3`): the bias is `−63629/1108800 ≈ −0.05739`,
  the first term `−73/1445 ≈ −0.05052`, the remainder `−2200301/320443200 ≈ −0.00687`.
- For `N = 2`, `n = 1`, `x = (1, 3)`, `y = (2, 2)`: `E Ŷ_R = (4 + 4/3)/2 = 8/3 ≠ 2 = Ȳ`, so the
  ratio estimator is biased even when `y` is constant.

### 3.3 The Hartley–Ross unbiased estimator

`integral_hartleyRoss`: if `xᵢ ≠ 0` for every unit and `2 ≤ n ≤ N`, then
1. `E[r̄ X̄] − Ȳ = −((N − 1)/N) S_RX`, with `S_RX = popCov r x`;
2. `E[hartleyRoss y x] = Ȳ`.

Route (proved here). 1: `E r̄ = R̄` by (U). Since `rᵢ xᵢ = yᵢ`,
`(N − 1) S_RX = ∑ᵢ rᵢxᵢ − N R̄ X̄ = N (Ȳ − R̄ X̄)`. 2: on a sample of size `n`,
`(n − 1) s_RX = ∑_{i ∈ s} rᵢxᵢ − n r̄ x̄ = n (ȳ − r̄ x̄)`, so
`hartleyRoss y x = r̄ X̄ + ((N − 1)/N) s_RX`; by (U) and 1.2 its expectation is
`R̄ X̄ + ((N − 1)/N) S_RX = Ȳ` by 1. ([SH5], pp. 16–18.)

*Needs:* 1.2; (U).

**Checks.**
- In the example of Layer 1 with `n = 3`: `r̄ X̄` has bias `−319/2160`, which is
  `−(5/6) S_RX`, and the Hartley–Ross estimator averages to `9/2 = Ȳ` over the 20 samples.
- `xᵢ ≠ 0` is needed: for `x = (0, 1, 2)`, `y = (1, 2, 3)` and `n = 2`, Lean's `1/0 = 0` makes
  the average of the estimator `19/9`, while `Ȳ = 2`.

### Examples

The ratio estimator of the example of Layer 1 with `n = 3` has mean-square error `≈ 0.26340`,
against `Var ȳ = 19/12 ≈ 1.58333` and `Var d_{β₀} = 157/975 ≈ 0.16103`.

### Dependencies

Layers 1 and 2. Mathlib.

## Scope and ownership

This roadmap owns the population and sample means and covariances of a finite population on a
finite type, the covariance of two sample means and the unbiasedness of the sample covariance under
simple random sampling (Layer 1), the difference and regression estimators with fixed and estimated
slopes (Layer 2), and the ratio estimator and the Hartley–Ross estimator
(Layer 3).

Taken from other roadmaps and not restated:

- MathematicalStatisticsFoundations 9.5 defines the simple random sampling design as
  `uniformOn {s : Finset (Fin N) | s.card = n}` and states, in prose, the inclusion probabilities
  `n/N` and `n(n − 1)/(N(N − 1))`, the unbiasedness of the sample mean, and its variance
  `(1 − n/N)/n · S_Y²`, with mean divisor `N` and variance divisor `N − 1`. This roadmap uses the
  same design shape and divisors on a finite type `U` in place of `Fin N`. Those statements have
  no Lean statement there; the unbiasedness is written out in Conventions as (U), and 1.1 is the
  two-variable form that the routes need, of which 9.5's variance is the case `x = y`.
- ImportanceSamplingAndVarianceReduction 3.1 gives the optimal control-variate coefficient on any
  probability space. Applied to the design with `Y = ȳ` and the control `x̄`, for `1 ≤ n < N` and
  `S_X² > 0` its minimiser `Cov(ȳ, x̄)/Var x̄` is `β₀` by 1.1; 2.1 states the exact excess
  variance under simple random sampling. Its 3.2 is the regression estimator for independent
  samples with a central limit theorem, a different design from the one here.

Already in the libraries and consumed: the uniform measure on a finite set, integrals, variance
and covariance with their bilinearity (Mathlib); integrals against a uniform law on a finite set
as normalised sums (Tau Ceti).

Related formal work, credited and not used. Tau Ceti, at commit `9704c2d`, later than the commit
pinned here, has `Finset.integral_expect_uniformOn_powersetCard` and
`Finset.covariance_expect_uniformOn_powersetCard` in
`TauCeti/Probability/PopulationSampling/SimpleRandom.lean`: the unbiasedness (U) and the
covariance 1.1 for sample means written with `Finset.expect` over `s.powersetCard n` of a finset
`s`, against the same `uniformOn` design (the set `{s : Finset U | s.card = n}` used here is the
coercion of `univ.powersetCard n`). facebookresearch/atlas-lean (commit `9b10bd3`),
`MathlibExt/Probability/Sampling/SimpleRandomSampling.lean`, proves `randExp_sampleMean` and
`randExp_sq_sampleMean_sub_popMean`: the unbiasedness and the variance of the sample mean, for
an average over the `n`-subsets. StatLean/Stat-Lean (commit `b972a08`, Apache-2.0),
`StatLean/ExperimentalDesign/SurveySampling/SimpleRandomSampling.lean`, proves
`srs_sampleMean_unbiased` and `srs_sampleMean_variance` for its own design type. pmaronow/llm-audit-lean
(commit `46b3e3f`, Apache-2.0; its README says the files have not been vetted),
`AronowAudit/P020/P020_Design.lean`, proves `ratio_expectation_identity`,
`E[u/v] = (E u − Cov(u/v, v))/E v` for a finite randomisation law and `v > 0` on its support, and
`AronowAudit/P013/P013_Audit.lean` proves `covariance_abs_bound`,
`|Cov(X, Y)| ≤ √(Var X · Var Y)` for a finite design with positive weights, and from it
`hajek_bias_bound`, a Hartley–Ross bound for the Hájek estimator. No ratio, difference,
regression or Hartley–Ross estimator of the kind stated in Layers 2 and 3 was found in these
libraries; none of them is a dependency of Tau Ceti.

Not treated:

- The exact bias `E R̂ − R = −Cov(R̂, x̄)/X̄` of the sample ratio `R̂ = ȳ/x̄` when every sample
  mean of `x` is positive, and the Hartley–Ross bound `|E R̂ − R| X̄ ≤ √(Var R̂) √(Var x̄)` that
  follows by the Cauchy–Schwarz inequality ([SH5], p. 5): both are a few lines from (U) and 1.1,
  and llm-audit-lean proves both steps for finite randomisation laws (above).
- Approximate statements: the "second-order" bias and mean-square error of the ratio and
  regression estimators, the efficiency criterion `ρ > C_X/(2C_Y)` for the ratio estimator itself
  ([SH5], p. 5), and the "always superior" comparison of the regression and ratio estimators
  ([SH6], p. 7); only their exact counterparts above are stated.
- The product estimator, the jackknife ratio estimator ([SH5], pp. 18–19, which assumes an
  expansion of `E R̂` in powers of `1/n`), estimators of mean-square errors other than 2.1 part 4,
  and confidence intervals.
- Asymptotic normality of ratio and regression estimators, which needs a central limit theorem for
  sampling without replacement.
- Ratio and regression estimators in stratified sampling ([SH5], pp. 13–15; [SH6], pp. 8–11):
  stratified simple random sampling is not a design available here.
- Unequal-probability designs, among them the Midzuno–Sen design under which the ratio estimator
  is unbiased.
- Several study variables: every statement applies to each coordinate separately.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.uniformOn` (`Mathlib/Probability/UniformOn.lean`) and
  `isProbabilityMeasure_uniformOn`: for a finite nonempty set with measurable singletons, a
  probability measure. `uniformOn_apply_finset`: `uniformOn s t = |s ∩ t| / |s|` for finsets.
- `Finset.mem_powersetCard`: `s ∈ t.powersetCard n ↔ s ⊆ t ∧ s.card = n`;
  `Finset.card_powersetCard`: `(t.powersetCard n).card = t.card.choose n`.
- `ProbabilityTheory.covariance_eq_sub` (`Mathlib/Probability/Moments/Covariance.lean`): for a
  probability measure and `X, Y ∈ L²`, `cov[X, Y] = E[X Y] − E X E Y`. `covariance_self`
  (`Mathlib/Probability/Moments/Variance.lean`): for `X` a.e.-measurable, `cov[X, X] = Var X`.
  `covariance_const_mul_right`: `cov[X, c Y] = c cov[X, Y]`. `variance_add_const`: for a
  probability measure and a.e. strongly measurable `X`, `Var(X + c) = Var X`. `variance_sub`: for
  a finite measure and `X, Y ∈ L²`, `Var(X − Y) = Var X − 2 cov[X, Y] + Var Y`.
- `Finset.sum_mul_sq_le_sq_mul_sq`: `(∑ f g)² ≤ (∑ f²)(∑ g²)`.
- `MeasureTheory.integral_mono` (integrable functions), `abs_integral_le_integral_abs`,
  `abs_norm_sub_norm_le`, `EuclideanSpace.norm_eq`.

### From Tau Ceti

- `Finset.integral_uniformOn_finset` (`TauCeti/Probability/Distributions/Uniform/Finite.lean`):
  for a finset `s` in a type with measurable singletons,
  `∫ x, f x ∂uniformOn (s : Set α) = (s.card : ℝ)⁻¹ • ∑ x ∈ s, f x`.
- `Finset.integrable_uniformOn_finset` (same file): every function is integrable against
  `uniformOn (s : Set α)`.

## References

- [SH2] Shalabh, *Sampling Theory*, Chapter 2, "Simple Random Sampling", lecture notes, IIT
  Kanpur, http://home.iitk.ac.in/~shalab/sampling/chapter2-sampling-simple-random-sampling.pdf,
  pp. 13–14.
- [SH5] Shalabh, *Sampling Theory*, Chapter 5, "Ratio and Product Methods of Estimation",
  http://home.iitk.ac.in/~shalab/sampling/chapter5-sampling-ratio-method-estimation.pdf,
  pp. 1–7, 16–19.
- [SH6] Shalabh, *Sampling Theory*, Chapter 6, "Regression Method of Estimation",
  http://home.iitk.ac.in/~shalab/sampling/chapter6-sampling-regression-method-estimation.pdf,
  pp. 1–8.
