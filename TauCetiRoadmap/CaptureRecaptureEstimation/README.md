# Roadmap: capture–recapture estimation of a closed population

**Summary.** A closed population has an unknown number `N` of animals. In the two-sample (Petersen)
experiment `n₁` animals are caught, marked and released, a second sample of `n₂` animals is drawn
without replacement, and `m` of them carry marks. With `n₁, n₂ ≤ N` fixed, `m` has the
hypergeometric law, and every statement below is exact, for every `N` its hypotheses allow; no
approximate or large-sample statement is made.

The headline theorems are these.

- *Seber's variance estimator.* If `n₁, n₂ ≤ N ≤ n₁ + n₂`, the statistic
  `(n₁ + 1)(n₂ + 1)(n₁ − m)(n₂ − m)/((m + 1)²(m + 2))` has expectation exactly the variance of
  Chapman's estimator `(n₁ + 1)(n₂ + 1)/(m + 1) − 1`. The proof uses that Chapman's estimator is
  itself unbiased exactly when `N ≤ n₁ + n₂`, a classical fact already formalised outside Tau Ceti
  and restated here only as a step of the route. Both rest on a family of exact identities for the
  expectations `E[(n₁ + 1)^(j) (n₂ + 1)^(j) / (m + 1)^(j)]` with rising factorials `x^(j)`.
- *Petersen's maximum-likelihood estimate.* If `1 ≤ m ≤ min(n₁, n₂)`, the probability of `m`, as a
  function of `N`, is maximised at `⌊n₁n₂/m⌋`; when `m` divides `n₁n₂` and `m < min(n₁, n₂)` it is
  maximised also at `n₁n₂/m − 1`, and nowhere else. If `m = 0` and `n₁, n₂ ≥ 1`, it increases
  strictly with `N` from `N = n₁ + n₂` on and has no maximiser.
- *Darroch's multi-sample census.* With several independent samples of fixed sizes `nᵢ`, drawn
  uniformly without replacement, the probability of the observed capture histories depends on `N`
  only through the number `r` of distinct animals seen; the expected number of animals never seen is
  `N ∏ᵢ (1 − nᵢ/N)` (for `nᵢ ≤ N`); and if `max nᵢ ≤ r < ∑ nᵢ`, Darroch's equation
  `1 − r/x = ∏ᵢ (1 − nᵢ/x)` has exactly one root `x ≥ r`, and the maximum-likelihood estimates of
  `N` are the integers `N ≥ r` with `N ≤ x ≤ N + 1`. If every seen animal was seen once (`r = ∑ nᵢ`,
  two samples nonempty), there is none.
- *Random sample sizes.* When each sample catches every animal independently with its own
  probability, the law of the samples given their sizes is the fixed-size model above.

The roadmap builds on Tau Ceti's hypergeometric law (its mass function, normalisation and finite-sum
integrals) and on Mathlib's uniform measures, product measures and Bernoulli random subsets. Layer 1
proves the inverse factorial moment identities of the hypergeometric law. Layer 2 treats two
samples: Chapman's and Seber's estimators and the likelihood in `N`. Layer 3 treats several samples:
the law of the capture histories, the moments of the number of unseen animals, the likelihood
equation, and the reduction of random to fixed sample sizes.

## Conventions

- `x^(j) = x(x + 1)⋯(x + j − 1)` is the rising factorial (`Nat.ascFactorial x j`, with `x^(0) = 1`);
  `N^{↓r} = N(N − 1)⋯(N − r + 1)` is the falling factorial (`Nat.descFactorial`), which is `0` for
  `r > N`. `C(a, b)` is `Nat.choose`, `0` for `b > a`. Natural subtraction appears only as `N − n₁`
  with `n₁ ≤ N`, `n₂ + j − i` with `i < j`, and `n₁ + n₂ − m` with `m ≤ n₁`; the estimators use real
  subtraction.
- Two samples. `hypergeometricMeasure N n₁ n₂` is Tau Ceti's law on `ℕ` of the number of marked
  animals in a sample of `n₂` from `N` animals of which `n₁` are marked: mass
  `C(n₁, k) C(N − n₁, n₂ − k)/C(N, n₂)` at `k ≤ n₂`, the zero measure unless `n₁, n₂ ≤ N`.
  Expectations are integrals of functions `ℕ → ℝ` against it; `variance` is Mathlib's.
- `chapmanEstimator n₁ n₂ m = (n₁ + 1)(n₂ + 1)/(m + 1) − 1`,
  `seberVarianceEstimator n₁ n₂ m = (n₁ + 1)(n₂ + 1)(n₁ − m)(n₂ − m)/((m + 1)²(m + 2))`, both in
  `ℝ`; the denominators are positive for every `m`.
- `petersenLikelihood n₁ n₂ m N` is the probability of `m` under `hypergeometricMeasure N n₁ n₂`,
  read as a function of `N : ℕ`. It is `0` when `n₁ > N` or `n₂ > N` (zero measure). A maximiser is
  an `N` with `L N' ≤ L N` for every `N' : ℕ`.
- Several samples. Samples are indexed by a finite type `ι` (`s` samples), the population is a
  finite type `α` with `N` elements, and a sample is a `Set α`. `multiSampleLaw α n` is the product
  over `i` of the uniform measure on `{t : Set α | t.ncard = n i}` (Darroch's model B); it is a
  probability measure when every `n i ≤ N`, and the zero measure when some `n i > N` and `ι` is
  nonempty. The capture history of animal `a` is the finset of samples containing it; `u J` counts
  the animals with history `J`, `r = ∑_{J ≠ ∅} u J` is the number of distinct animals seen, and
  `(⋃ᵢ Sᵢ)ᶜ` is the set of animals never seen.
- `darrochLikelihood n r N = N^{↓r}/∏ᵢ C(N, nᵢ)` in `ℝ`, with Lean's `x/0 = 0`; when `nᵢ ≤ r` for
  all `i`, it is positive exactly for `N ≥ r`.
- Darroch's model A: sample `i` contains each animal independently with probability `pᵢ ∈ [0, 1]`,
  independently over samples: the product over `i` of Mathlib's `setBernoulli Set.univ (p i)`.
  `μ[|E]` is Mathlib's conditional measure `ProbabilityTheory.cond`.

## Layer 1: inverse factorial moments of the hypergeometric law

### 1.1 Inverse rising-factorial moments

`integral_ascFactorial_div_hypergeometricMeasure`: for `n₁, n₂ ≤ N` and every `j ≥ 0`,
`E[(n₁ + 1)^(j) (n₂ + 1)^(j) / (m + 1)^(j)] = (N + 1)^(j) · (1 − Δⱼ / C(N + j, n₂ + j))` with
`Δⱼ = ∑_{i<j} C(n₁ + j, i) C(N − n₁, n₂ + j − i)`, and for `j ≥ 1` the expectation equals
`(N + 1)^(j)` if and only if `N ≤ n₁ + n₂`.

Route (proved here). Write `w_k = C(n₁, k) C(N − n₁, n₂ − k)/C(N, n₂)` for `k ≤ n₂`; the integral is
`∑_{k ≤ n₂} w_k f(k)` (Tau Ceti `integral_hypergeometricMeasure`). Two factorial identities, both
from `x! (x + 1)^(j) = (x + j)!` (Mathlib `Nat.factorial_mul_ascFactorial`): (a)
`C(n₁, k) (n₁ + 1)^(j) / (k + 1)^(j) = C(n₁ + j, k + j)` for every `k` (for `k ≤ n₁` both sides are
`(n₁ + j)!/((k + j)!(n₁ − k)!)`; for `k > n₁` both are `0`); (b)
`(n₂ + 1)^(j) / C(N, n₂) = (N + 1)^(j) / C(N + j, n₂ + j)` for `n₂ ≤ N`, because
`C(N + j, n₂ + j) = (N + j)!/((n₂ + j)!(N − n₂)!)` and `(N + j)! = N! (N + 1)^(j)`,
`(n₂ + j)! = n₂! (n₂ + 1)^(j)` give `C(N + j, n₂ + j) = C(N, n₂) (N + 1)^(j)/(n₂ + 1)^(j)`. Hence
the expectation is `(N + 1)^(j)/C(N + j, n₂ + j) · ∑_{k ≤ n₂} C(n₁ + j, k + j) C(N − n₁, n₂ − k)`.
Put `i = k + j`: the sum is `∑_{j ≤ i ≤ n₂ + j} C(n₁ + j, i) C(N − n₁, n₂ + j − i)`. Vandermonde's
identity (Mathlib `Nat.add_choose_eq`, with `(n₁ + j) + (N − n₁) = N + j`) gives
`∑_{0 ≤ i ≤ n₂ + j} C(n₁ + j, i) C(N − n₁, n₂ + j − i) = C(N + j, n₂ + j)`, so the sum is
`C(N + j, n₂ + j)` minus the terms with `i < j`. This is the formula. For the second part let
`j ≥ 1`. Every missing term has `n₂ + j − i ≥ n₂ + 1`. If `N ≤ n₁ + n₂`, then `N − n₁ < n₂ + 1`,
every missing term is `0`, and the expectation is `(N + 1)^(j)`. If `N > n₁ + n₂`, the term
`i = j − 1` is `C(n₁ + j, j − 1) C(N − n₁, n₂ + 1) ≥ 1`, while `C(N + j, n₂ + j) ≥ 1` (as `n₂ ≤ N`)
and `(N + 1)^(j) ≥ 1`, so the expectation is strictly smaller.

*Needs:* Tau Ceti `integral_hypergeometricMeasure`; Mathlib `Nat.factorial_mul_ascFactorial`,
`Nat.add_choose_eq`, `Nat.choose_eq_zero_of_lt`, `Nat.choose_pos`.

**Checks.**
- `j = 0`: both sides are `1`.
- `N = 5`, `n₁ = n₂ = 2` (`n₁ + n₂ < N`), `j = 1`: the masses of `m = 0, 1, 2` are
  `3/10, 3/5, 1/10`, the expectation of `9/(m + 1)` is `57/10`, and the formula gives
  `6 · (1 − C(3, 3)/C(6, 3)) = 6 · 19/20 = 57/10 < 6`.
- `N = 4`, `n₁ = n₂ = 2`, `j = 2`: masses `1/6, 2/3, 1/6`; the expectation of
  `(3·4)²/((m + 1)(m + 2))` is `30 = 5^(2)`.

### Examples

For `j = 1` the identity is the classical computation of the mean of Chapman's estimator (2.1); for
`j = 2` it feeds Seber's variance estimator (2.2).

### Dependencies

Tau Ceti (hypergeometric law); Mathlib (factorials, Vandermonde's identity).

## Layer 2: two samples

### 2.1 Chapman's estimator

`integral_chapmanEstimator`: for `n₁, n₂ ≤ N`,
`N − E[chapmanEstimator n₁ n₂ m] = (N + 1) C(N − n₁, n₂ + 1)/C(N + 1, n₂ + 1)`, and
`E[chapmanEstimator n₁ n₂ m] = N` if and only if `N ≤ n₁ + n₂`.

The bias is never positive, and it is strictly negative when `n₁ + n₂ < N`.

Route (proved here; [SEB, p. 48] states the unbiasedness for `n₁ + n₂ ≥ N`).
`chapmanEstimator n₁ n₂ m = (n₁ + 1)(n₂ + 1)/(m + 1) − 1`; the law is a probability measure (Tau
Ceti `isProbabilityMeasure_hypergeometricMeasure`), so the expectation is that of 1.1 with `j = 1`
minus `1`. For `j = 1` the only missing term is `C(n₁ + 1, 0) C(N − n₁, n₂ + 1)`, and
`(N + 1)^(1) = N + 1`, so the expectation is `(N + 1)(1 − C(N − n₁, n₂ + 1)/C(N + 1, n₂ + 1)) − 1`.
The equivalence is the second part of 1.1 with `j = 1`.

*Needs:* 1.1; Tau Ceti `isProbabilityMeasure_hypergeometricMeasure`.

**Checks.**
- `N = 5`, `n₁ = n₂ = 2`: expectation `57/10 − 1 = 47/10`, bias `−3/10 = −6 · 1/20`.
- `N = 4`, `n₁ = n₂ = 2`: expectation `4`.

### 2.2 Seber's variance estimator is exactly unbiased

`integral_seberVarianceEstimator`: if `n₁, n₂ ≤ N` and `N ≤ n₁ + n₂`, then
`E[seberVarianceEstimator n₁ n₂ m] = Var(chapmanEstimator n₁ n₂ m)`.

The estimator is the one [WK, eq. (22)] attributes to Seber (1970); [SEB, p. 48] says that a
variance estimate "with similar properties" to Chapman's estimator is available.

Route (proved here). Put `a = n₁ + 1`, `b = n₂ + 1`, `t = m + 1 ≥ 1` and `X = ab/t`, so that
`chapmanEstimator = X − 1`, `n₁ − m = a − t`, `n₂ − m = b − t`, `m + 2 = t + 1`, and the estimator
is `v = ab(a − t)(b − t)/(t²(t + 1))`. Then
`X² − v = ab/(t²(t + 1)) · (ab(t + 1) − (a − t)(b − t))`, and
`ab(t + 1) − (a − t)(b − t) = t(ab + a + b − t) = t((a + 1)(b + 1) − (t + 1))`, so
`X² − v = a(a + 1) b(b + 1)/(t(t + 1)) − ab/t`. Here `a(a + 1) = (n₁ + 1)^(2)`,
`b(b + 1) = (n₂ + 1)^(2)` and `t(t + 1) = (m + 1)^(2)`. Since `N ≤ n₁ + n₂`, 1.1 with `j = 2` and
`j = 1` gives `E[X² − v] = (N + 1)(N + 2) − (N + 1) = (N + 1)²`, and with `j = 1`, `E X = N + 1`.
The law has finite support, so every function is square integrable (Tau Ceti
`integrable_hypergeometricMeasure`) and, the law being a probability measure,
`Var(X − 1) = Var X = E X² − (E X)²` (Mathlib `variance_sub_const`, `variance_eq_sub`). Hence
`E v = E X² − (N + 1)² = E X² − (E X)² = Var(chapmanEstimator)`.

*Needs:* 1.1; Tau Ceti `isProbabilityMeasure_hypergeometricMeasure`,
`integrable_hypergeometricMeasure`; Mathlib `variance_eq_sub`, `variance_sub_const`,
`memLp_two_iff_integrable_sq`.

**Checks.**
- `N = 4`, `n₁ = n₂ = 2` (masses `1/6, 2/3, 1/6` at `m = 0, 1, 2`): Chapman's estimator takes the
  values `8, 7/2, 2`, its variance is `7/2`, and the estimator `v` takes `18, 3/4, 0` with
  expectation `7/2`.
- The hypothesis `N ≤ n₁ + n₂` is needed: for `N = 3`, `n₁ = n₂ = 1`, the masses of `m = 0, 1` are
  `2/3, 1/3`, Chapman's estimator is `3, 1` with variance `8/9`, and `v` is `2, 0` with expectation
  `4/3`.

### 2.3 The maximum-likelihood estimate of `N`

`petersenLikelihood_isMax_iff`: if `1 ≤ m`, `m ≤ n₁` and `m ≤ n₂`, then `N = n₁ * n₂ / m`
(natural-number division, that is `⌊n₁n₂/m⌋`) maximises `N ↦ petersenLikelihood n₁ n₂ m N`, and `N`
is a maximiser if and only if `n₁ + n₂ − m ≤ N` and `N m ≤ n₁ n₂ ≤ (N + 1) m`.

So the maximiser is unique unless `m` divides `n₁n₂`; then `q = n₁n₂/m` and `q − 1` both maximise
when `q − 1 ≥ n₁ + n₂ − m`, which by `q − (n₁ + n₂ − m) = (n₁ − m)(n₂ − m)/m` happens exactly when
`m < n₁` and `m < n₂`.

Route (proved here; [SEB, p. 48] states that `n₁n₂/m`, "suitably rounded to an integer", is the
maximum-likelihood estimate). Let `N₀ = n₁ + n₂ − m`; as `m ≤ min(n₁, n₂)`, `N₀ ≥ max(n₁, n₂)`. For
`N ≥ N₀` the likelihood is `L(N) = C(n₁, m) C(N − n₁, n₂ − m)/C(N, n₂) > 0` (Tau Ceti
`hypergeometricMeasure_real_singleton`). For `N < N₀` it is `0`: if `n₁ > N` or `n₂ > N` the law is
the zero measure, and otherwise `N − n₁ < n₂ − m` so `C(N − n₁, n₂ − m) = 0`. For `N ≥ N₀ + 1`,
`C(N − n₁, n₂ − m)(N − n₁ − n₂ + m) = C(N − 1 − n₁, n₂ − m)(N − n₁)` and
`C(N, n₂)(N − n₂) = C(N − 1, n₂) N` (Mathlib `Nat.choose_mul_succ_eq`), whence
`L(N) · N (N − n₁ − n₂ + m) = L(N − 1) · (N − n₁)(N − n₂)`. Both factors `N` and `N − n₁ − n₂ + m`
are positive, and `(N − n₁)(N − n₂) − N(N − n₁ − n₂ + m) = n₁n₂ − Nm`. So, for `N ≥ N₀ + 1`,
`L(N) > L(N − 1)` if `Nm < n₁n₂`, `L(N) = L(N − 1)` if `Nm = n₁n₂`, and `L(N) < L(N − 1)` if
`Nm > n₁n₂`. Since `n₁n₂ − N₀m = (n₁ − m)(n₂ − m) ≥ 0`, `L` increases strictly on
`N₀ ≤ N ≤ ⌈n₁n₂/m⌉ − 1`, decreases strictly from `⌊n₁n₂/m⌋ + 1` on (where `Nm > n₁n₂`), and is `0`
below `N₀`. So the maximisers are exactly the `N ≥ N₀` with `Nm ≤ n₁n₂` (no strict increase is still
to come) and `n₁n₂ ≤ (N + 1)m` (no strict increase from `N` to `N + 1`). The quotient
`q₀ = n₁ * n₂ / m` satisfies `q₀ m ≤ n₁n₂ < (q₀ + 1) m` (Mathlib `Nat.div_mul_le_self`,
`Nat.lt_div_mul_add`), and `q₀ ≥ N₀` because `N₀ m ≤ n₁n₂` (Mathlib `Nat.le_div_iff_mul_le`).

*Needs:* Tau Ceti `hypergeometricMeasure_real_singleton`,
`hypergeometricMeasure_eq_zero_of_invalid`; Mathlib `Nat.choose_mul_succ_eq`,
`Nat.le_div_iff_mul_le`, `Nat.div_mul_le_self`, `Nat.lt_div_mul_add`.

**Checks.**
- `n₁ = 4`, `n₂ = 6`, `m = 3`: `n₁n₂/m = 8`, and the maximisers are `N = 7` and `N = 8`
  (`7 ≥ N₀ = 7`), both with likelihood `4/7`.
- `n₁ = n₂ = 5`, `m = 2`: `n₁n₂/m = 25/2`; the only maximiser is `12`.
- `n₁ = 2`, `n₂ = 5`, `m = 2`: `n₁n₂/m = 5 = N₀`; the only maximiser is `5`, with likelihood `1`
  (`N = 4 < N₀` has likelihood `0`), as the condition `n₁ + n₂ − m ≤ N` requires.
- The hypothesis `1 ≤ m` is needed: Lean's `n₁ * n₂ / m` for `m = 0` is `0`, and for `n₁ = n₂ = 1`
  the likelihood of `m = 0` is `0` at `N = 0` and `1/2` at `N = 2` (2.4).

### 2.4 No recapture

`petersenLikelihood_zero`: if `n₁, n₂ ≥ 1`, then `petersenLikelihood n₁ n₂ 0 N = 0` for
`N < n₁ + n₂`, the likelihood is strictly increasing on `N ≥ n₁ + n₂`, and it tends to `1` as
`N → ∞`. In particular it has no maximiser.

Route (proved here). As in 2.3 with `m = 0` and `N₀ = n₁ + n₂`: `L = 0` below `N₀` and positive from
`N₀` on, and for `N ≥ N₀ + 1` the difference `(N − n₁)(N − n₂) − N(N − n₁ − n₂) = n₁n₂ > 0` gives
`L(N) > L(N − 1)`. For the limit, `L(N) = C(N − n₁, n₂)/C(N, n₂) = ∏_{t < n₂} (N − n₁ − t)/(N − t)`
for `N ≥ n₁ + n₂` (Mathlib `Nat.descFactorial_eq_factorial_mul_choose`), a finite product of factors
each tending to `1`.

*Needs:* Tau Ceti `hypergeometricMeasure_real_singleton`,
`hypergeometricMeasure_eq_zero_of_invalid`; Mathlib `Nat.choose_mul_succ_eq`,
`Nat.descFactorial_eq_factorial_mul_choose`, `tendsto_finsetProd`.

**Checks.**
- `n₁ = n₂ = 1`: `L(0) = L(1) = 0` and `L(N) = (N − 1)/N` for `N ≥ 2`.
- `n₁ ≥ 1` is needed for strictness: for `n₁ = 0` the likelihood of `m = 0` is `1` for every
  `N ≥ n₂`.

### Examples

For `N = 6`, `n₁ = n₂ = 3` (`n₁ + n₂ = N`): `m` has masses `1/20, 9/20, 9/20, 1/20`, Chapman's
estimator takes `15, 7, 13/3, 3` with mean `6` and variance `31/5`, and Seber's estimator takes
`72, 16/3, 4/9, 0` with mean `31/5`.

### Dependencies

Layer 1; Tau Ceti (hypergeometric law); Mathlib (binomial coefficients, natural division, variance).

## Layer 3: several samples

### 3.1 The law of the capture histories

`multiSampleLaw_real_captureHistory`: let `u` assign a count to every finset `J` of samples, with
`u ∅ = 0` and `∑_{J ∋ i} u J = n i` for every sample `i`, and let `r = ∑_J u J`. Under
`multiSampleLaw α n`, the probability that exactly `u J` animals have capture history `J`, for every
nonempty `J`, is `darrochLikelihood n r N / ∏_J (u J)!` with `N = card α`.

As a function of `N` this is `N^{↓r}/∏ᵢ C(N, nᵢ)` times a factor free of `N`: the likelihood of `N`
depends on the data only through `r` and the sample sizes, and its maximisers are those of
`darrochLikelihood n r`.

Route (proved here; the formula is Darroch's (B) [DAR, §2.1]). If some `n i > N`, the law is the
zero measure (the uniform measure on the empty set of `n i`-subsets is `0`, and `Measure.pi_pi`
on `Set.univ` gives the product total mass `0`) and `C(N, n i) = 0` makes the right side `0` in
Lean, so no hypothesis `n i ≤ N` is needed; if `ι` is empty, the law is the
point mass at the empty family, the event is everything, and both sides are `1`. Otherwise the law
is a probability measure on a finite type giving mass `∏ᵢ C(N, nᵢ)⁻¹` to each family `S` with
`|Sᵢ| = nᵢ` for all `i` and `0` to the others (Mathlib `Measure.pi_pi`, `uniformOn` (the counting
measure conditioned on the set) with `ProbabilityTheory.cond_apply`, and `Set.ncard_powerset_ncard`:
an `N`-set has `C(N, k)` subsets of size `k`). Families `S` correspond bijectively to maps
`h : α → Finset ι` (`h a` the history of `a`, `Sᵢ = {a | i ∈ h a}`), and
`|Sᵢ| = ∑_{J ∋ i} |h⁻¹(J)|`; so when `u` satisfies the hypotheses, every `h` with `|h⁻¹(J)| = u J`
for all nonempty `J` (hence `|h⁻¹(∅)| = N − r`) yields a family with the right sizes. The number of
such maps is the multinomial coefficient `N!/((N − r)! ∏_J (u J)!) = N^{↓r}/∏_J (u J)!` when `r ≤ N`
(choose the `r` seen animals in order, then divide by the orderings inside each history class), and
`0 = N^{↓r}` when `r > N`. Multiply by `∏ᵢ C(N, nᵢ)⁻¹`.

*Needs:* Mathlib `Measure.pi_pi`, `ProbabilityTheory.uniformOn` with `cond_apply` and
`Measure.count_apply_finite`, `Set.ncard_powerset_ncard`, `Nat.multinomial`,
`Nat.factorial_mul_descFactorial`.

**Checks.**
- `N = 4`, two samples of size `2`, one animal in each of the histories `{1}`, `{2}`, `{1, 2}`
  (`r = 3`): probability `4·3·2/(6·6) = 2/3`.
- The hypothesis `∑_{J ∋ i} u J = n i` is needed: without it the event can have probability `0`
  while the right side is positive (`N = 2`, one sample of size `1`, `u {1} = 2`: the event is
  `{S | S₁ = univ}`, which contains no family with the prescribed size `1`, so its probability is
  `0`; right side `2/2 · 1/2 = 1/2`).

### 3.2 The expected number of unseen animals

`integral_ncard_compl_iUnion`: if `n i ≤ N` for every `i`, the expected number of animals never
caught is `E|(⋃ᵢ Sᵢ)ᶜ| = N ∏ᵢ (1 − nᵢ/N)`.

For `N ≥ 1` and at least one sample this is Darroch's `E[N − r] = ∏ᵢ (N − nᵢ)/N^{s−1}` [DAR, (2)];
the form here also covers `N = 0` and no samples.

Route (proved here; Darroch proves (2) from the normalisation of (B), a different argument). The
count is `∑_a 1[a ∉ Sᵢ for all i]`. Under the product law the events `a ∉ Sᵢ` are independent over
`i` (Mathlib `Measure.pi_pi` on the box `∏ᵢ {t | a ∉ t}`), and for `N ≥ 1` a uniform `nᵢ`-subset
misses `a` with probability `C(N − 1, nᵢ)/C(N, nᵢ) = 1 − nᵢ/N` (Mathlib `Nat.choose_mul_succ_eq`).
Sum over the `N` animals. If `N = 0`, both sides are `0`.

*Needs:* Mathlib `Measure.pi_pi`, `integral_finsetSum`, `ProbabilityTheory.uniformOn` with
`cond_apply` and `Measure.count_apply_finite`, `Nat.choose_mul_succ_eq`.

**Checks.**
- `N = 5`, sizes `(2, 3)`: `5 · (3/5)(2/5) = 6/5`. `N = 4`, sizes `(1, 1, 1, 1)`:
  `4 · (3/4)⁴ = 81/64`.
- `n i ≤ N` is needed: `N = 1`, one sample of size `2`: the law is the zero measure and the left
  side is `0`, the right side `1 · (1 − 2) = −1`.

### 3.3 The second factorial moment of the unseen count

`integral_ncard_compl_iUnion_mul_sub_one`: if `n i ≤ N` for every `i` and `U = |(⋃ᵢ Sᵢ)ᶜ|`, then
`E[U(U − 1)] = N(N − 1) ∏ᵢ (N − nᵢ)(N − nᵢ − 1)/(N(N − 1))` (real arithmetic).

With 3.2 this gives `Var r = E[U(U − 1)] + E U − (E U)²`. For `N ≥ 2` and `s ≥ 1` it is Darroch's
(3) [DAR, §3.1], stated there without proof.

Route (proved here). `U(U − 1) = ∑_{a ≠ b} 1[a, b ∉ Sᵢ for all i]` over ordered pairs. For `N ≥ 2` a
uniform `nᵢ`-subset misses two given animals with probability
`C(N − 2, nᵢ)/C(N, nᵢ) = (N − nᵢ)(N − nᵢ − 1)/(N(N − 1))`, which holds also for `nᵢ ∈ {N − 1, N}`
(both sides `0`); independence over `i` and the `N(N − 1)` ordered pairs give the formula. For
`N ≤ 1`, `U ∈ {0, 1}`, so the left side is `0`, and the right side has the factor `N(N − 1) = 0`.

*Needs:* as 3.2.

**Checks.**
- `N = 4`, sizes `(1, 1, 1, 1)`: `12 · (1/2)⁴ = 3/4`.

### 3.4 Darroch's maximum-likelihood estimate

`darrochLikelihood_isMax_iff`: if `nᵢ ≤ r` for every `i` and `r < ∑ᵢ nᵢ`, there is exactly one real
`x ≥ r` with `1 − r/x = ∏ᵢ (1 − nᵢ/x)`, and `N` maximises `darrochLikelihood n r` if and only if
`r ≤ N` and `N ≤ x ≤ N + 1`.

So the estimate is `⌊x⌋`, together with `x − 1` when `x` is an integer and `x > r`. When
`r = max nᵢ` (one sample contains all the animals seen), `x = r` and the estimate is `r`. For two
samples, `r = n₁ + n₂ − m` and the equation reads `x = n₁n₂/m`, in agreement with 2.3.

Route (proved here; [DAR, §3.1] states the root's uniqueness and the maximisation without proof).
Let `M = max nᵢ`; since `∑ nᵢ > r ≥ 0`, `M ≥ 1`, and `ι` is nonempty. (a) Likelihood ratio.
`darrochLikelihood n r N > 0` exactly for `N ≥ r` (`N^{↓r} > 0` iff `r ≤ N`, and `C(N, nᵢ) > 0` as
`nᵢ ≤ r ≤ N`). For `N ≥ r + 1`, `N^{↓r} (N − r) = (N − 1)^{↓r} N` and
`C(N, nᵢ)(N − nᵢ) = C(N − 1, nᵢ) N`, so `L(N)/L(N − 1) = (N/(N − r)) ∏ᵢ (N − nᵢ)/N`, and
`L(N) ≥ L(N − 1)` if and only if `∏ᵢ (1 − nᵢ/N) ≥ 1 − r/N`, with equality on both sides together.
With `f(u) = ∏ᵢ (1 − nᵢu)` and `ψ(u) = 1 − ru − f(u)`: `L(N) >, =, < L(N − 1)` according as
`ψ(1/N) <, =, > 0`. (b) Concavity. On `[0, 1/M]` each factor `1 − nᵢu` is nonnegative, nonincreasing
and affine. A product `gh` of two nonnegative, nonincreasing, convex polynomial functions is again
so: `(gh)' = g'h + gh' ≤ 0` and `(gh)'' = g''h + 2g'h' + gh'' ≥ 0` because `g'h' ≥ 0`. By induction
`f` is convex on `[0, 1/M]`, and `ψ` is concave there. (c) One zero. `ψ(0) = 0`,
`ψ'(0) = ∑ nᵢ − r > 0`, and `ψ(1/M) = 1 − r/M ≤ 0` since `f(1/M) = 0`. So `ψ > 0` on some `(0, δ)`,
and by the intermediate value theorem `ψ` has a zero in `[δ, 1/M]`; let `u*` be the least zero in
`(0, 1/M]` (the zero set in `[δ, 1/M]` is closed and nonempty, and `ψ > 0` on `(0, δ)`). For
`u* < u ≤ 1/M`, choose `c ∈ (0, u*)`, so `ψ(c) > 0`, and write `u* = λc + (1 − λ)u` with
`λ ∈ (0, 1)`; concavity gives `0 = ψ(u*) ≥ λψ(c) + (1 − λ)ψ(u)`, so `ψ(u) < 0`. Hence `ψ > 0` on
`(0, u*)`, `ψ(u*) = 0`, `ψ < 0` on `(u*, 1/M]`. (d) The root. For `y ≥ M` (so `y > 0`),
`1 − r/y = ∏ᵢ (1 − nᵢ/y)` iff `ψ(1/y) = 0` iff `y = x`, where `x = 1/u* ≥ M`. If `r = M`,
`ψ(1/r) = ψ(1/M) = 0`, so `x = r`. If `r > M`, `ψ(1/r) = −f(1/r) < 0` (each `1 − nᵢ/r > 0`), so
`1/r > u*` and `x > r`. In both cases `x ≥ r`, and `x` is the only root in `[r, ∞) ⊆ [M, ∞)`. (e)
Maximisers. By (a) and (c), for `N ≥ r + 1` (so `1/N ≤ 1/M`): `L(N) > L(N − 1)` iff `N < x`,
`L(N) = L(N − 1)` iff `N = x`, and `L(N) < L(N − 1)` iff `N > x`. With `L = 0` below `r` and
`L(r) > 0`, `L` increases strictly from `r` up to the largest integer below `x`, and decreases
strictly beyond `x`. So `N` is a maximiser iff `N ≥ r`, `N ≤ x` (no strict increase after `N`) and
`x ≤ N + 1` (no strict increase from `N` to `N + 1`).

*Needs:* 3.1 (for the meaning of the statement only); Mathlib `intermediate_value_Icc'`,
`ConcaveOn`, `Nat.descFactorial_succ`, `Nat.choose_mul_succ_eq`.

**Checks.**
- Sizes `(2, 3, 4)`, `r = 6`: clearing denominators, `(x − 2)(x − 3)(x − 4) = x²(x − 6)`, that is
  `3x² − 26x + 24 = 0`, with roots `(13 ± √97)/3`; the root `≥ 6` is `x = (13 + √97)/3`, which
  lies strictly between `7` and `8`, and the only
  maximiser is `7`, where the likelihood is `48/245` (it is `4/25` at `6` and `9/49` at `8`).
- Sizes `(3, 3)`, `r = 5` (`m = 1`): `x = 9 = n₁n₂/m`, and the maximisers are `8` and `9`.
- Sizes `(2, 3)`, `r = 3 = max nᵢ`: `x = 3`, and the only maximiser is `3`.
- The hypothesis `nᵢ ≤ r` is needed (every observed `r` satisfies it): for sizes `(2, 2)` and
  `r = 1`, the equation `1 − 1/x = (1 − 2/x)²` has the single root `x = 4/3 ≥ r`, but the likelihood
  `N/C(N, 2)²` is `0` at `N ≤ 1`, `2` at `N = 2` and `1/3` at `N = 3`, so its maximiser `2` does not
  satisfy `N ≤ x`.

### 3.5 No animal seen twice

`darrochLikelihood_sum`: if two different samples are nonempty and `r = ∑ᵢ nᵢ`, then
`darrochLikelihood n r N = 0` for `N < r`, it increases strictly on `N ≥ r`, and it tends to
`∏ᵢ nᵢ!` as `N → ∞`. In particular it has no maximiser. For two samples this is 2.4 up to the
constant factor of 3.1.

Route (proved here; [DAR, §3.1 (i)] states that the estimate is infinite). Zero below `r` and the
ratio as in 3.4 (a). For `N ≥ r + 1` put `aᵢ = nᵢ/N ∈ [0, 1)`; then `∏ᵢ (1 − aᵢ) > 1 − ∑ᵢ aᵢ`, by
induction over the samples: `(1 − a)P ≥ (1 − a)(1 − S) = 1 − a − S + aS ≥ 1 − a − S`, where
`P ≥ 1 − S` is the inequality for the samples already taken and `S` their sum, and the last step is
strict once `a > 0` and `S > 0`, which happens when the two nonempty samples have been taken, and
strictness is kept by the later steps because `1 − a > 0`. So `L(N) > L(N − 1)`. For the limit,
`L(N) = ∏ᵢ nᵢ! · N^{↓r}/∏ᵢ N^{↓nᵢ}` (Mathlib `Nat.descFactorial_eq_factorial_mul_choose`), and
`N^{↓r}/∏ᵢ N^{↓nᵢ}` is a ratio of two products of `r` linear factors `(N − c)/(N − c')`, each
tending to `1`.

*Needs:* Mathlib `Nat.descFactorial_eq_factorial_mul_choose`, `Nat.descFactorial_succ`,
`Nat.choose_mul_succ_eq`, `tendsto_finsetProd`.

**Checks.**
- Sizes `(1, 2)`, `r = 3`: `L(N) = N(N − 1)(N − 2)/(N · N(N − 1)/2) = 2(N − 2)/N`, that is
  `2/3, 1, 6/5, 4/3, …` for `N = 3, 4, 5, 6`, tending to `2 = 1! · 2!`.
- Two nonempty samples are needed: sizes `(3, 0)`, `r = 3`: `L(N) = N^{↓3}/C(N, 3) = 6` for every
  `N ≥ 3`.

### 3.6 Random sample sizes

`cond_pi_setBernoulli`: under Darroch's model A (sample `i` catches each animal independently with
probability `pᵢ`), conditioning on the event `E = {|Sᵢ| = nᵢ for all i}`, assumed of positive
probability, gives `multiSampleLaw α n`.

So the two models give the same likelihood for `N` once the sample sizes are observed (with `pᵢ`
eliminated), which is Darroch's reason for treating (B) as the basic model.

Route (proved here, following [DAR, §2.1]; [SEB, pp. 49–50] for two samples). All measures live on
the finite type `ι → Set α` with measurable singletons, so it suffices to compare masses of points
(Mathlib `Measure.ext_iff_singleton`). Under model A the family `T` has mass
`∏ᵢ pᵢ^{|Tᵢ|}(1 − pᵢ)^{N − |Tᵢ|}` (Mathlib `Measure.pi_pi`, `setBernoulli_singleton`), and `E` has
mass `∏ᵢ C(N, nᵢ) pᵢ^{nᵢ}(1 − pᵢ)^{N − nᵢ}` (`Measure.pi_pi` on the box `∏ᵢ {t | t.ncard = nᵢ}` and
`map_ncard_setBernoulli_singleton`). As this is positive, `nᵢ ≤ N` and each factor is positive. For
`T ∈ E` the conditional mass is the quotient `∏ᵢ C(N, nᵢ)⁻¹`, the mass of `T` under model B; for
`T ∉ E` both masses are `0`.

*Needs:* Mathlib `Measure.pi_pi`, `ProbabilityTheory.setBernoulli_singleton`,
`ProbabilityTheory.map_ncard_setBernoulli_singleton`, `ProbabilityTheory.cond_apply`,
`Measure.ext_iff_singleton`.

**Checks.**
- The positivity hypothesis is needed: with `p₁ = 0` and `n₁ = 1 ≤ N`, `E` is null, the conditional
  measure is `0`, and `multiSampleLaw α n` is a probability measure.

### Examples

Four animals, two samples of size `2` each, three distinct animals seen (`r = 3`, one recapture): by
3.1 the probability that exactly one animal has each of the histories `{1}`, `{2}`, `{1, 2}` is
`2/3`, and `darrochLikelihood (2, 2) 3 N = N(N − 1)(N − 2)/C(N, 2)²` takes the values
`2/3, 2/3, 3/5, 8/15` at `N = 3, 4, 5, 6`. Here `m = 1` and `n₁n₂/m = 4`: the maximisers are `3` and
`4`, as 2.3 and 3.4 both say.

### Dependencies

Layers 1–2 (comparison with 2.3, 2.4 only); Mathlib (product measures, uniform measures,
`setBernoulli`, conditional measures, concavity, intermediate values).

## Scope and ownership

- Owned here: the inverse rising-factorial moments of the hypergeometric law (1.1), Seber's
  variance estimator under the hypergeometric model (2.2), with Chapman's bias (2.1) as a route
  input credited below, the two-sample likelihood in `N` (2.3, 2.4), and Darroch's fixed-size
  multi-sample model with its likelihood (3.1–3.6).
- Already in the libraries and consumed: the hypergeometric law, its masses, normalisation
  and finite-sum integrals (Tau Ceti, StandardDistributions 3.10 on main describes
  this API); uniform measures on finite sets, product measures, Bernoulli random subsets
  (`setBernoulli`) and conditional measures (Mathlib). Tau Ceti's
  `Finset.map_card_inter_uniformOn_powersetCard`
  (`TauCeti/Probability/Distributions/Hypergeometric/Sampling.lean`) identifies the law of
  `|u ∩ t|` for `u` uniform among the `n`-element subsets of a `Finset`, the carrier being
  `Finset α`; the two-sample statements of Layers 1–2 are stated directly on the law. Layer 3
  samples are `Set α`, the carrier of Mathlib's `setBernoulli` used in 3.6, so that lemma does not
  apply to `multiSampleLaw` as it stands. The statement that `|S₁ ∩ S₂|` is hypergeometric under the
  two-sample `multiSampleLaw` (the lemma transferred between the two carriers) is not a target
  here: no route uses it, and the agreement of 3.4 with 2.3 and of 3.5 with 2.4 is a comparison of
  the likelihood formulas as functions of `N`.
- MathematicalStatisticsFoundations (on main) owns the general vocabulary of maximum-likelihood
  estimation; 2.3 and 3.4 are stated as explicit maximisers over `ℕ`, which needs none of it.
- Not treated: the Lincoln–Petersen estimator `n₁n₂/m` as a random variable (it is undefined at
  `m = 0`, which for `n₁, n₂ ≤ N` has probability `C(N − n₁, n₂)/C(N, n₂)`, positive exactly when
  `n₁ + n₂ ≤ N`, and then it has no expectation); every large-sample variance,
  confidence interval and "approximately unbiased" statement; Bailey's with-replacement estimator;
  inverse (Darroch §5) and sequential sampling; the Schnabel census, whose estimator is defined by
  an approximation and has no exact property in the sources read; open populations (Jolly–Seber);
  heterogeneous catchability and trap response; Bayesian estimates.

Related formal work, credited and not used. facebookresearch/atlas-lean (commit `9b10bd3`),
`Domains/Biology/Ecology/CaptureRecapture.lean`: `expectation_chapman` proves the exact expectation
of Chapman's estimator and `chapman_unbiased_iff` its unbiasedness when `N ≤ n₁ + n₂` and strict
negative bias otherwise, for `n₁, n₂ ≤ N`, with the expectation written as a finite sum against its
own hypergeometric mass function; `card_filter_inter_eq` identifies the law of the recapture count.
These are the statements of 2.1 in another form. lluiseriksson/frontier-knowledge-hub has
natural-number identities between the Lincoln–Petersen and Chapman numerators
(`t15_lp_minus_chapman_exact`, `t16_chapman_le_lp`), without a probability model. atlas-lean is not
a dependency of Tau Ceti, so 2.1, which the route of 2.2 needs, is stated here. No Lean statement of
1.1 for `j ≥ 2`, of 2.2, 2.3, 2.4 or of Layer 3 was found in pinned Mathlib or Tau Ceti, in the
roadmaps on main, or in the outside libraries searched.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.uniformOn s` (`Mathlib/Probability/UniformOn.lean`): the counting measure
  conditioned on `s`; with `cond_apply` and `Measure.count_apply_finite` (`count s = |s|` for finite
  `s`) it gives each point of a finite `s` mass `1/|s|`. `MeasureTheory.Measure.pi`, `Measure.pi_pi`
  (`Mathlib/MeasureTheory/Constructions/Pi.lean`): the product measure of σ-finite measures gives a
  box the product of the factor masses.
- `ProbabilityTheory.setBernoulli` (`Mathlib/Probability/Distributions/SetBernoulli.lean`):
  `setBernoulli_singleton` (for `s ⊆ u`, `u` finite: mass `p^{|s|}(1 − p)^{|u \ s|}`),
  `map_ncard_setBernoulli_singleton` (the size of the random subset is binomial).
- `ProbabilityTheory.cond` (`Mathlib/Probability/ConditionalProbability.lean`), `cond_apply`:
  `μ[t|s] = (μ s)⁻¹ μ (s ∩ t)` for measurable `s`.
- `ProbabilityTheory.variance_eq_sub` (`Mathlib/Probability/Moments/Variance.lean`): for `X ∈ L²` of
  a probability measure, `Var X = E X² − (E X)²`; `variance_sub_const`.
- `Nat.factorial_mul_ascFactorial`: `n! (n + 1)^(k) = (n + k)!`; `Nat.add_choose_eq` (Vandermonde);
  `Nat.choose_mul_succ_eq`: `C(n, k)(n + 1) = C(n + 1, k)(n + 1 − k)`;
  `Nat.descFactorial_eq_factorial_mul_choose`: `n^{↓k} = k! C(n, k)`; `Nat.descFactorial_succ`.
- `Nat.choose_eq_zero_of_lt`, `Nat.choose_pos`; `Nat.le_div_iff_mul_le`, `Nat.div_mul_le_self`,
  `Nat.lt_div_mul_add` (natural division); `Set.ncard_powerset_ncard` (an `N`-set has `C(N, k)`
  subsets of size `k`); `Nat.multinomial`, `Nat.factorial_mul_descFactorial`.
- `Measure.ext_iff_singleton` (measures on a countable type with measurable singletons agree iff
  they agree on points); `integral_finsetSum`; `memLp_two_iff_integrable_sq`.
- `intermediate_value_Icc'`; `ConcaveOn`; `tendsto_finsetProd`.

### From Tau Ceti

- `TauCeti.Probability.hypergeometricMeasure`
  (`TauCeti/Probability/Distributions/Hypergeometric/Basic.lean`): the law on `ℕ`, zero unless
  `K ≤ N ∧ n ≤ N`; `isProbabilityMeasure_hypergeometricMeasure` (`K, n ≤ N`);
  `hypergeometricMeasure_real_singleton` (`K, n ≤ N`: mass `C(K, k) C(N − K, n − k)/C(N, n)` at
  `k ≤ n`, `0` otherwise); `hypergeometricMeasure_eq_zero_of_invalid`;
  `integrable_hypergeometricMeasure` (every function); `integral_hypergeometricMeasure` (`K, n ≤ N`:
  the integral is `∑_{k ≤ n} w_k f(k)`).

## References

- [DAR] J. N. Darroch, *The multiple-recapture census I: estimation of a closed population*,
  Biometrika 45 (1958) 343–359, read in the reprint at
  https://open.uct.ac.za/bitstreams/78d58019-b157-462c-9e60-c034a4d8ba00/download, pp. 344–346: §2.1
  models (A) and (B), §3.1 the likelihood, equation (1), the expectation (2) with its proof, the
  second factorial moment (3).
- [SEB] G. A. F. Seber, *Some recent advances in the estimation of animal abundance*, Washington Sea
  Grant Technical Report WSG 80-1 (1980),
  https://repository.library.noaa.gov/view/noaa/39747/noaa_39747_DS1.pdf, pp. 48–50: the Petersen
  estimate and its hypergeometric model, Chapman's modification, the multinomial model and its
  reduction to the hypergeometric model for fixed sample sizes.
- [WK] A. J. Webster and R. Kemp, *Estimating omissions from searches*, The American Statistician 67
  (2013) 82–89, arXiv:1205.1150v3, https://arxiv.org/abs/1205.1150v3, §3.2, eq. (22): Seber's (1970)
  variance estimate for Chapman's estimator, displayed as an approximation.
