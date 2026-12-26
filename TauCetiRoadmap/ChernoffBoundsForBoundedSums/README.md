# Roadmap: Chernoff bounds for sums of bounded variables

**Summary.** This roadmap builds the multiplicative Chernoff bounds used throughout randomized
algorithms and statistics, for a sum `S` of variables with values in `[0, 1]`. Its organising
notion is a Poisson moment bound: `S` has the upper (lower) Poisson moment bound with parameter
`m` when `E exp(tS) ≤ exp(m(eᵗ - 1))` for every `t ≥ 0` (every `t ≤ 0`), with the exponential
moments finite. The right side is the moment generating function of the Poisson law with mean `m`.

Three sources of such bounds are proved. A sum of independent `[0, 1]`-valued variables with mean
`m` has both bounds with parameter `m`, and more precisely `E exp(tS) ≤ ∏ (1 + pᵢ(eᵗ - 1))` for
all real `t`, where `pᵢ` are the means. Variables that are not independent but satisfy the
Panconesi–Srinivasan condition `E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} qᵢ` for every set `T` of indices have
the upper bound with parameter `∑ qᵢ`. A sample drawn without replacement from a population of
numbers in `[0, 1]` has both bounds with parameter the mean of the sample sum. This last result
rests on Hoeffding's comparison theorem: for a population in a real vector space and every convex
`f`, the mean of `f` of a sample sum without replacement is at most the mean with replacement.

From a Poisson moment bound the tail bounds follow, with every constant explicit:

- for `δ ≥ 0`, `P(S ≥ (1 + δ)m) ≤ (e^δ/(1 + δ)^(1+δ))^m ≤ exp(-δ²m/(2 + δ))`, and
  `≤ exp(-δ²m/3)` for `δ ≤ 1`; for `R ≥ 6m`, `P(S ≥ R) ≤ 2^(-R)`;
- for `0 ≤ δ ≤ 1`, `P(S ≤ (1 - δ)m) ≤ (e^(-δ)/(1 - δ)^(1-δ))^m`, and `≤ exp(-δ²m/2)` for every
  `δ ≥ 0`.

For `n` independent `[0, 1]`-valued variables whose means sum to at most `np`, Hoeffding's
relative-entropy bound `P(S ≥ qn) ≤ exp(-n D(q‖p))` holds for `0 ≤ p ≤ q ≤ 1`, with `D` the
binary relative entropy; the lower tail is the mirror image. The upper tail also holds under the
Panconesi–Srinivasan condition. The roadmap ends with the set-balancing bound. Let `A` be an
`r × n` matrix with entries in `[-1, 1]` and `n ≥ 1`, and let the `Xⱼ` be independent, centred,
with values in `[-1, 1]` (independent fair signs, say). Then some row has
`|∑ⱼ Aᵢⱼ Xⱼ| ≥ √(4n log r)` with probability at most `2/r`.

The roadmap rests on Mathlib's moment generating functions, exponential Markov inequalities and
Hoeffding's lemma, and on Tau Ceti's laws of sampling with and without replacement, its
two-sided tail for linear forms and its binary relative entropy. It sits beside
EntropyMethodAndProductConcentration (Bennett and Bernstein), RandomMatrices (Hanson–Wright) and
LargeDeviations (Cramér's theorem). Consumers call the tail bounds of Layers 2 and 3 through the
predicates of the Conventions, whatever the source of the moment bound.

## How to read the build

Layer 1 proves the moment generating function bounds: independent sums and the
Panconesi–Srinivasan condition. Layers 2 and 3 turn a Poisson moment bound into upper and lower
tail bounds; they use nothing about the variables beyond the predicate. Layer 4 gives the
relative-entropy form. Layer 5 treats sampling without replacement, and Layer 6 is the
union-bound application. Each target ends with a *Needs:* line and a locator or "(Proved here.)"
with its complete route.

## Conventions

- **Probability.** Random variables are real functions on a measurable space `Ω` with a measure
  `μ`; `μ.real A` is the measure of `A` as a real number. Independence is Mathlib's `iIndepFun`,
  which forces `μ` to be a probability measure. "With probability at least `1 - η`" is written as
  an inequality `μ.real {bound fails} ≤ η`. Variables are assumed almost everywhere measurable,
  and "values in `[0, 1]`" means almost surely.
- **Moment generating functions.** Mathlib's `mgf S μ t` is `∫ exp(tS) dμ`, which is `0` when
  `exp(tS)` is not integrable; every bound on it below carries the integrability.
- **Poisson moment bounds.** `HasPoissonUpperMGF S m μ`: for every `t ≥ 0`, `exp(tS)` is
  integrable and `mgf S μ t ≤ exp(m(eᵗ - 1))`. `HasPoissonLowerMGF S m μ`: the same for every
  `t ≤ 0`. The upper predicate with parameter `m` implies it with any `m' ≥ m`, since
  `eᵗ - 1 ≥ 0` for `t ≥ 0`; the lower predicate with `m` implies it with any `m' ≤ m`. At `t = 0`
  either predicate gives `μ(Ω) ≤ 1`, so every tail bound below holds without a probability
  hypothesis; for `m < 0` the bounds of 2.1, 3.1 and 3.2 are at least `1` (2.2 treats `m ≤ 0`
  in its route).
- **Rate functions.** Mathlib's `klFun x = x log x + 1 - x`. For `δ ≥ 0`,
  `klFun (1 + δ) = (1 + δ) log(1 + δ) - δ`, so `exp(-m klFun(1 + δ)) = (e^δ/(1 + δ)^(1+δ))^m`; for
  `0 ≤ δ ≤ 1`, `klFun (1 - δ) = (1 - δ) log(1 - δ) + δ`, and `klFun 0 = 1` by `0 · log 0 = 0`.
- **Binary relative entropy.** `klBin a b = a log(a/b) + (1 - a) log((1 - a)/(1 - b))` is Tau
  Ceti's `TauCeti.klBin`. For `a ∈ [0, 1]` and `b ∈ (0, 1)` it is the relative entropy of the
  Bernoulli laws; at `b ∈ {0, 1}` it takes the value given by `log 0 = 0`
  (for instance `klBin 1 0 = 0`), and the theorems of Layer 4 are true there as stated.
- **Sampling.** A population is `x : κ → ℝ` with `κ` finite; a sample is indexed by a finite `ι`.
  Sampling without (with) replacement is Tau Ceti's `sampleWithoutReplacement`
  (`sampleWithReplacement`)
  applied to the Dirac mass at `x`: the law on `ι → ℝ` of `x ∘ k` for `k` uniform on the injective
  (on all) maps `ι → κ`. An embedding `ι ↪ κ`, that is `|ι| ≤ |κ|`, makes the first a probability
  measure.
- **Logarithms** are natural.

## Layer 1: moment generating functions of bounded sums

### 1.1 Independent sums

**Target** (`mgf_sum_le_prod_of_mem_Icc`). Let `Xᵢ`, `i ∈ s`, be independent with values in
`[0, 1]` and means `pᵢ`, and `S = ∑ Xᵢ`. Then for every real `t`, `exp(tS)` is integrable and
`E exp(tS) ≤ ∏ (1 + pᵢ(eᵗ - 1))`. Consequently `S` has the upper Poisson moment bound with every
parameter `m ≥ ∑ pᵢ` and the lower one with every parameter `m ≤ ∑ pᵢ`.

Source: Vershynin, HDP, Theorem 2.3.1 and its proof, pp. 18–19, for Bernoulli summands; Upfal's
slides for Mitzenmacher–Upfal Chapter 4, slides 14–15. The `[0, 1]`-valued case and all real `t`:
proved here.

**Route.** For `x ∈ [0, 1]` and real `t`, convexity of `y ↦ e^{ty}` on `[0, 1]` gives
`e^{tx} ≤ (1 - x) + x eᵗ = 1 + x(eᵗ - 1)`. So `0 < exp(t Xᵢ) ≤ 1 + Xᵢ(eᵗ - 1)` almost surely, which
is bounded; `exp(t Xᵢ)` is integrable and `E exp(t Xᵢ) ≤ 1 + pᵢ(eᵗ - 1)`. Restrict the family to
the indices in `s`, where measurability is assumed (`iIndepFun.precomp` along the inclusion of
`s`); then `iIndepFun.mgf_sum₀`, which needs only almost everywhere measurability, gives
`mgf S μ t = ∏ mgf Xᵢ μ t`, and the product of the bounds (all factors nonnegative) is the first
claim. Integrability of `exp(tS)`: it is bounded by `e^{|t| |s|}`
almost surely and almost everywhere measurable. With `1 + y ≤ e^y`,
`∏ (1 + pᵢ(eᵗ - 1)) ≤ exp((∑ pᵢ)(eᵗ - 1))`; the factors are nonnegative because `pᵢ ∈ [0, 1]`
and `eᵗ - 1 ≥ -1`. The monotonicity of the Conventions gives the two predicates.

*Needs:* Mathlib `iIndepFun.mgf_sum₀`, `iIndepFun.precomp`, `Real.add_one_le_exp`,
`iIndepFun.isProbabilityMeasure`.

**Checks.**

- One Bernoulli variable with `P(X = 1) = p`: `E e^{tX} = 1 + p(eᵗ - 1)`, equality in the first
  claim for every `t`.
- The constant `X = 1/2`: the first claim reads `e^{t/2} ≤ (1 + eᵗ)/2`, the
  arithmetic–geometric mean inequality for `1` and `eᵗ`.

### 1.2 The Panconesi–Srinivasan condition

**Target** (`mgf_sum_le_prod_of_cylinder`). Let `μ` be a probability measure and `Xᵢ`, `i ∈ s`,
variables with values in `[0, 1]`, not assumed independent, such that
`E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} qᵢ` for every `T ⊆ s`. Then for every `t ≥ 0`, `exp(tS)` is integrable
and `E exp(tS) ≤ ∏ (1 + qᵢ(eᵗ - 1))`; and `S` has the upper Poisson moment bound with parameter
`∑ qᵢ`.

Source: Impagliazzo–Kabanets, Theorem 1.1, p. 2, which states the resulting tail bound for
`{0, 1}`-valued variables and a common `qᵢ = δ` and attributes it to Panconesi and Srinivasan.
The moment generating function bound for `[0, 1]`-valued variables and unequal `qᵢ`: proved here.

**Route.** Put `u = eᵗ - 1 ≥ 0`. As in 1.1, `exp(t Xᵢ) ≤ 1 + u Xᵢ` almost surely, and all these
factors are at least `1`, so `exp(tS) ≤ ∏_{i ∈ s} (1 + u Xᵢ)` almost surely. Expand
(`Finset.prod_one_add`): `∏_{i ∈ s} (1 + u Xᵢ) = ∑_{T ⊆ s} u^{|T|} ∏_{i ∈ T} Xᵢ`. Each product is
bounded and measurable, so integrable; integrate and use the hypothesis with `u^{|T|} ≥ 0`:
`E exp(tS) ≤ ∑_{T ⊆ s} u^{|T|} ∏_{i ∈ T} qᵢ = ∏_{i ∈ s} (1 + u qᵢ)`. The hypothesis at `T = {i}`
gives `qᵢ ≥ E Xᵢ ≥ 0`, so the factors `1 + u qᵢ` are positive and `1 + y ≤ e^y` gives the
predicate with parameter `∑ qᵢ`. Integrability of `exp(tS)` is as in 1.1.

*Needs:* Mathlib `Finset.prod_one_add`, `Real.add_one_le_exp`.

**Checks.**

- Independent variables satisfy the hypothesis with `qᵢ = E Xᵢ`: the expectation of a product of
  independent bounded variables is the product of the expectations.
- Draw two balls without replacement from `{1, 1, 0, 0}` and let `X₁, X₂` be the labels. Then
  `E X₁X₂ = (1/2)(1/3) = 1/6 ≤ 1/4`, so the hypothesis holds with `q₁ = q₂ = 1/2`.
- Negative control: `X₁ = X₂` a fair coin has `E X₁X₂ = 1/2 > 1/4`, so the hypothesis fails with
  `qᵢ = 1/2`; the conclusion of 4.2 fails too (see there).

### Examples

- A Binomial count `Bin(n, p)` is a sum of `n` independent Bernoulli variables, so it has both
  Poisson moment bounds with parameter `np`.

### Dependencies

1.1: Mathlib only. 1.2: Mathlib only.

## Layer 2: upper tails

### 2.1 The multiplicative upper tail

**Target** (`measureReal_ge_le_of_hasPoissonUpperMGF`). If `S` has the upper Poisson moment bound
with parameter `m` and `δ ≥ 0`, then `P(S ≥ (1 + δ)m)` is at most each of
`exp(-m klFun(1 + δ)) = (e^δ/(1 + δ)^(1+δ))^m` and `exp(-δ²m/(2 + δ))`, and, when `δ ≤ 1`, at
most `exp(-δ²m/3)`.

Source: Mitzenmacher–Upfal, Chapter 4, as presented with proof in Upfal's slides 13–17; Goemans,
Theorem 4 (i) and its proof, pp. 3–5 (the `δ²/(2 + δ)` form). Stated here for any `S` with the
predicate, which covers 1.1, 1.2 and 5.2.

**Route.** At `t = 0` the predicate gives `μ(Ω) ≤ 1`, so `μ` is finite and every probability is
at most `1`. If `m < 0`, each bound is at least `1`: `klFun(1 + δ) ≥ 0` (`klFun_nonneg`) and
`δ²/(2 + δ) ≥ 0`. Let `m ≥ 0` and `t = log(1 + δ) ≥ 0`. The exponential Markov inequality
`measure_ge_le_exp_mul_mgf` with the predicate gives
`P(S ≥ (1 + δ)m) ≤ exp(-t(1 + δ)m) exp(m(eᵗ - 1)) = exp(-m((1 + δ) log(1 + δ) - δ))`, which is
`exp(-m klFun(1 + δ))`. Next, `log(1 + δ) ≥ 2δ/(2 + δ)` (`Real.le_log_one_add_of_nonneg`) gives
`klFun(1 + δ) ≥ 2δ(1 + δ)/(2 + δ) - δ = δ²/(2 + δ)`, and with `m ≥ 0` the second bound follows.
For `δ ≤ 1`, `2 + δ ≤ 3` gives `δ²/(2 + δ) ≥ δ²/3`.

*Needs:* Mathlib `measure_ge_le_exp_mul_mgf`, `InformationTheory.klFun`, `klFun_nonneg`,
`Real.le_log_one_add_of_nonneg`.

**Checks.**

- Two fair coins, `m = 1`, `δ = 1`: `P(S ≥ 2) = 1/4`, and `exp(-klFun 2) = e/4 > 1/4`.
- `δ = 0`: every bound is `1`.

### 2.2 The far upper tail

**Target** (`measureReal_ge_le_two_rpow_neg`). If `S` has the upper Poisson moment bound with
parameter `m` and `R ≥ 6m`, then `P(S ≥ R) ≤ 2^(-R)`.

Source: Mitzenmacher–Upfal, Chapter 4, with the one-line proof of Upfal's slide 18; the
route below completes it and treats `m ≤ 0`. (Proved here.)

**Route.** If `R ≤ 0`, the bound is at least `1`, and `μ(Ω) ≤ 1` as in 2.1. Let `R > 0`. If
`m ≤ 0`, the predicate gives `mgf S μ t ≤ 1` for all `t ≥ 0`, so
`P(S ≥ R) ≤ e^{-tR}` for every `t ≥ 0` (`measure_ge_le_exp_mul_mgf`), and letting `t → ∞` gives
`P(S ≥ R) = 0`. If `m > 0`, put `1 + δ = R/m ≥ 6`, so `δ ≥ 5` and `(1 + δ)m = R`. By 2.1,
`P(S ≥ R) ≤ exp(-m((1 + δ) log(1 + δ) - δ)) ≤ exp(-R log(R/m) + R)`, using
`mδ ≤ m(1 + δ) = R`. Hence `P(S ≥ R) ≤ (e m/R)^R ≤ (e/6)^R ≤ 2^(-R)`, the last two
steps because `R/m ≥ 6`, `R > 0` and `e/6 < 1/2` (`e < 2.72`).

*Needs:* 2.1; Mathlib `measure_ge_le_exp_mul_mgf`, `Real.exp_one_lt_d9`.

**Checks.**

- The Poisson law with mean `1` has the predicate with equality. At `R = 6`,
  `P(S ≥ 6) = 1 - e^{-1}(1 + 1 + 1/2 + 1/6 + 1/24 + 1/120) = 1 - (163/60)e^{-1}`, which is below
  `1/64` because `e < 2.72 < (163/60)(64/63)`.

### Examples

- For a Binomial count with mean `np`, 2.1 at `δ = 1` gives `P(S ≥ 2np) ≤ exp(-np/3)`.

### Dependencies

2.1: Mathlib only. 2.2: 2.1.

## Layer 3: lower tails

### 3.1 The multiplicative lower tail

**Target** (`measureReal_le_le_of_hasPoissonLowerMGF`). If `S` has the lower Poisson moment bound
with parameter `m` and `0 ≤ δ ≤ 1`, then
`P(S ≤ (1 - δ)m) ≤ exp(-m klFun(1 - δ)) = (e^(-δ)/(1 - δ)^(1-δ))^m`; at `δ = 1` this is
`P(S ≤ 0) ≤ e^(-m)`.

Source: Mitzenmacher–Upfal, Chapter 4, for `0 < δ < 1`, with proof in Upfal's slides 19–20;
Vershynin, HDP, Exercise 2.3.2. The endpoints `δ = 0` and `δ = 1`: proved here.

**Route.** As in 2.1, `μ(Ω) ≤ 1`, and for `m < 0` the bound is at least `1` (`klFun_nonneg`). Let
`m ≥ 0`. For `δ < 1` take `t = log(1 - δ) ≤ 0`; the exponential Markov inequality for lower tails
`measure_le_le_exp_mul_mgf` and the predicate give
`P(S ≤ (1 - δ)m) ≤ exp(-t(1 - δ)m + m(eᵗ - 1)) = exp(-m((1 - δ) log(1 - δ) + δ))`, which is
`exp(-m klFun(1 - δ))`. For `δ = 1`, the same inequality at any `t ≤ 0` reads
`P(S ≤ 0) ≤ exp(m(eᵗ - 1))`; letting `t → -∞` gives `e^{-m} = exp(-m klFun 0)`.

*Needs:* Mathlib `measure_le_le_exp_mul_mgf`, `InformationTheory.klFun`, `klFun_nonneg`.

**Checks.**

- Two fair coins, `m = 1`, `δ = 1`: `P(S ≤ 0) = 1/4 ≤ e^{-1}`, since `e < 4`.

### 3.2 The quadratic lower tail

**Target** (`measureReal_le_le_exp_sq_div_two`). If `S` has the lower Poisson moment bound with
parameter `m`, then `P(S ≤ (1 - δ)m) ≤ exp(-δ²m/2)` for every `δ ≥ 0`.

Source: Mitzenmacher–Upfal, Chapter 4, for `0 < δ < 1`, with proof in Upfal's slides 20–21;
Goemans, Theorem 4 (ii). The range `δ ≥ 1`: proved here.

**Route.** For `m < 0` the bound is at least `1`. For `m ≥ 0` and `δ ≤ 1`, use 3.1 and
`g(δ) = klFun(1 - δ) - δ²/2 ≥ 0` on `[0, 1]`: `g(0) = 0`, and on `[0, 1)`
`g'(δ) = -log(1 - δ) - δ ≥ 0` because `log(1 - δ) ≤ -δ`; at `δ = 1`, `g(1) = 1 - 1/2`. (Goemans
prints the needed inequality as `log(1 - δ) ≥ -δ + δ²/2`, which is false; the correct one is
`(1 - δ) log(1 - δ) ≥ -δ + δ²/2`, which is `g ≥ 0`.) For `m = 0` and `δ > 1` the bound is `1`.
For `m > 0` and `δ > 1`, the threshold `c = (1 - δ)m` is negative, and for every `t ≤ 0` the
exponential Markov inequality gives `P(S ≤ c) ≤ exp(-tc + m(eᵗ - 1)) ≤ exp(-tc)`, which tends to
`0` as `t → -∞` because `-tc = |t| c` and `c < 0`; so the probability is `0`.

*Needs:* 3.1; Mathlib `measure_le_le_exp_mul_mgf`, `Real.log_le_sub_one_of_pos`.

**Checks.**

- Under a probability measure the constant `S = -1` has the lower predicate for no `m`:
  `E e^{tS} = e^{-t}` is unbounded as `t → -∞`, while `exp(m(eᵗ - 1)) → e^{-m}`. The same
  argument shows that the predicate forces `S ≥ 0` almost surely; the route for `δ > 1` runs it.

### Examples

- Two fair coins with `m = 1` and `δ = 1/2`: `P(S ≤ 1/2) = 1/4 ≤ e^{-1/8}`, since `e^{1/8} < 4`.

### Dependencies

3.1: Mathlib only. 3.2: 3.1.

## Layer 4: the relative-entropy form

### 4.1 Hoeffding's relative-entropy bound

**Targets.** Let `Xᵢ`, `i ∈ s`, be independent with values in `[0, 1]`, `n = |s|`, and
`0 ≤ p, q ≤ 1`.

- **Upper tail** (`measureReal_sum_ge_le_exp_klBin`): if `∑ E Xᵢ ≤ np` and `p ≤ q`, then
  `P(∑ Xᵢ ≥ qn) ≤ exp(-n klBin q p)`.
- **Lower tail** (`measureReal_sum_le_le_exp_klBin`): if `∑ E Xᵢ ≥ np` and `q ≤ p`, then
  `P(∑ Xᵢ ≤ qn) ≤ exp(-n klBin q p)`.

Source: the bound is due to Hoeffding (1963), for means averaging to `p` and `p < q < 1`. (Proved
here, including the boundary values of `p` and `q` and a mean sum below `np`.)

**Route (upper tail).** If `n = 0` both sides are `1`. Let `n ≥ 1`, `p̄ = (∑ E Xᵢ)/n ≤ p` and
`u = eᵗ - 1 ≥ 0` for `t ≥ 0`. By 1.1, `E exp(tS) ≤ ∏ (1 + pᵢ u)`, and the arithmetic–geometric
mean inequality (`Real.geom_mean_le_arith_mean_weighted`, weights `1/n`) gives
`∏ (1 + pᵢ u) ≤ (1 + p̄u)^n ≤ (1 - p + p eᵗ)^n`. The exponential Markov inequality gives
`P(S ≥ qn) ≤ (e^{-tq}(1 - p + p eᵗ))^n` for every `t ≥ 0`. Cases:

- `q = p`: `klBin p p = 0` and the bound is `1`.
- `p = 0 < q`: `p̄ = 0`, so every `Xᵢ = 0` almost surely and the event is null;
  `klBin q 0 = (1 - q) log(1 - q) ≤ 0`, so the bound is at least `1` anyway.
- `0 < p < q < 1`: take `eᵗ = q(1 - p)/(p(1 - q)) ≥ 1`. Then `1 - p + p eᵗ = (1 - p)/(1 - q)` and
  `e^{-tq}(1 - p)/(1 - q) = (p/q)^q ((1 - p)/(1 - q))^{1-q} = exp(-klBin q p)`.
- `0 < p < q = 1`: `e^{-t}(1 - p + p eᵗ) = (1 - p)e^{-t} + p → p` as `t → ∞`, so
  `P(S ≥ n) ≤ pⁿ = exp(-n klBin 1 p)`, since `klBin 1 p = log(1/p)`.

**Route (lower tail).** Apply the upper tail to `1 - Xᵢ` with `1 - p ≤ 1 - q`; the hypothesis
becomes `∑ E(1 - Xᵢ) ≤ n(1 - p)`, the event `∑ Xᵢ ≤ qn` is `∑ (1 - Xᵢ) ≥ (1 - q)n`, and
`klBin (1 - q) (1 - p) = klBin q p` by the definition.

*Needs:* 1.1; Mathlib `measure_ge_le_exp_mul_mgf`, `Real.geom_mean_le_arith_mean_weighted`;
Tau Ceti `TauCeti.klBin`.

**Checks.**

- Two fair coins, `p = 1/2`, `q = 1`: `P(S ≥ 2) = 1/4 = exp(-2 log 2)`; the bound is attained.
- `klBin 1 0 = 0` by `log 0 = 0`, so for `p = 0`, `q = 1` the upper bound is `1`, which is true.

### 4.2 The relative-entropy bound for negatively dependent variables

**Target** (`measureReal_sum_ge_le_exp_klBin_of_cylinder`). Let `μ` be a probability measure,
`Xᵢ`, `i ∈ s`, variables with values in `[0, 1]` such that `E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} rᵢ` for
every `T ⊆ s`, `n = |s|`, `∑ rᵢ ≤ np` and `0 ≤ p ≤ q ≤ 1`. Then
`P(∑ Xᵢ ≥ qn) ≤ exp(-n klBin q p)`.

Source: Impagliazzo–Kabanets, Theorem 1.1, p. 2 (Panconesi–Srinivasan), for `{0, 1}`-valued
variables and `rᵢ = p`. The `[0, 1]`-valued case with unequal `rᵢ`: proved here.

**Route.** By 1.2, `E exp(tS) ≤ ∏ (1 + rᵢ u)` for `t ≥ 0`, with `rᵢ ≥ 0` (the hypothesis at
`T = {i}`). From here the route of 4.1 applies verbatim with `r̄ = (∑ rᵢ)/n ≤ p` in place of `p̄`;
in the case `p = 0`, the hypothesis at `T = {i}` gives `E Xᵢ ≤ 0`, so again the event is null for
`q > 0`.

*Needs:* 1.2; Mathlib `measure_ge_le_exp_mul_mgf`, `Real.geom_mean_le_arith_mean_weighted`;
Tau Ceti `TauCeti.klBin`.

**Checks.**

- Negative control: `X₁ = X₂` a fair coin (1.2, Checks), `r₁ = r₂ = p = 1/2`, `q = 1`: the
  conclusion would give `P(S ≥ 2) ≤ 1/4`, but `P(S ≥ 2) = 1/2`. The cylinder hypothesis is the
  one that fails.

### Examples

- For `p = 1/2` and `q = 3/4`, `klBin (3/4) (1/2) = (3/4) log(3/2) + (1/4) log(1/2)`, which is
  `log((27/16)^{1/4})`; so 4.1 gives `P(S ≥ 3n/4) ≤ (16/27)^{n/4}` for independent summands with
  means at most `1/2`.

### Dependencies

4.1: 1.1. 4.2: 1.2.

## Layer 5: sampling without replacement

### 5.1 Hoeffding's comparison theorem

**Target** (`integral_sum_sampleWithoutReplacement_le`). Let `E` be a real vector space with a
measurable structure in which points are measurable, `x : κ → E` a population on a finite `κ`,
`ι` finite with an embedding `ι ↪ κ`, and `f : E → ℝ` convex. Then the mean of `f(∑ᵢ yᵢ)` under
sampling without replacement is at most its mean under sampling with replacement.

Source: due to Hoeffding (1963); Gross–Nesme, arXiv:1001.2738v2, Section D, Lemma 2 and the
Jensen step, pp. 2–3, for samples from a set of distinct elements of a vector space. The version
for an index population with repeated values is proved here along the same lines.

**Route.** Write `N = |κ|`, `k = |ι|`, and fix an enumeration `ι ≃ Fin k`. At the Dirac
population, `samplePopulation_apply` and `Measure.map_apply` show that both laws are images of
uniform laws on index maps `ι → κ` under `j ↦ x ∘ j`; these are finite combinations of Dirac
masses on `ι → E`, whose points are measurable, so both integrals are finite averages
(`integral_sum_measure`, `integral_dirac`) and no measurability of `f` is needed. It suffices to
compare the averages of `F(j) = f(∑ᵢ x(j i))` over injective `j` and over all `j`. Given
injective `j`, build a random map `Z(j)` coordinate by coordinate: at step `l`, let `D` be the set
of values `j(i)` already drawn among `Z₁, …, Z_{l-1}` (as values of `κ`); with probability `|D|/N`
let `Z_l` be uniform on `D`, otherwise uniform on `{j(i)} \ D`, the values of `j` not yet drawn.
(The second set is nonempty whenever its probability is positive, because `|D| < l ≤ k`.)

- *Lemma 2.* If `j` is uniform on injective maps, `Z(j)` is uniform on all maps `ι → κ`. Given
  `j`, the probability of a history `z₁, …, z_{l-1}` is a product of factors that depend only on
  the sizes of the successive sets `D`, times the indicator that every newly drawn value lies in
  the range of `j`. So, given the history, `j` is uniform on the injective maps whose range
  contains its set `D`; the range of `j` minus `D` is then a uniform random subset of `κ \ D` of
  size `k - |D|`, and a uniform element of it is uniform on `κ \ D`. Hence a value in `D` has
  conditional probability `(|D|/N)(1/|D|) = 1/N`, and a value `v ∉ D` has
  `(1 - |D|/N)/(N - |D|) = 1/N`. The product of these conditional probabilities is `N^{-k}` for
  every map.
- *Mean.* For each fixed injective `j`, `E_Z[∑_l x(Z_l)] = ∑ᵢ x(j i)` in `E`: the recipe uses `j`
  only through its range and treats the points of the range symmetrically, so the expected number
  of `l` with `Z_l = j(i)` is the same for every `i`; these numbers sum to `k`, so each is `1`.
- *Jensen.* `E[F(uniform map)] = E_j E_Z[f(∑ x(Z_l))] ≥ E_j f(E_Z ∑ x(Z_l)) = E_j f(∑ x(j i))`,
  by Jensen's inequality for the finite law of `Z` given `j` (`ConvexOn.map_sum_le`).

If `k = 0` both sides are `f(0)`. The embedding is used: without it the law without replacement is
the zero measure (see Checks).

*Needs:* Tau Ceti `sampleWithoutReplacement`, `sampleWithReplacement`,
`sampleWithReplacement_eq_samplePopulation_uniformOn`, `samplePopulation_apply`,
`isProbabilityMeasure_sampleWithoutReplacement`; Mathlib `uniformOn`, `Measure.map_apply`,
`integral_sum_measure`, `integral_dirac`, `ConvexOn.map_sum_le`.

**Checks.**

- Population `(1, 1, 0)`, sample size `2`, `f(y) = y²`: without replacement the sum is `2` with
  probability `1/3` and `1` with probability `2/3`, so `E f = 2`; with replacement it is `2`, `1`,
  `0` with probabilities `4/9`, `4/9`, `1/9`, so `E f = 20/9 ≥ 2`.
- Negative control for the embedding: `|ι| = 2`, `|κ| = 1`, `f = -1`. The law without replacement
  is the zero measure, so the left side is `0`, while the right side is `-1`.
- Negative control for convexity: `f(y) = -y²` in the first Check reverses the inequality.

### 5.2 Chernoff bounds without replacement

**Target** (`hasPoissonMGF_sum_sampleWithoutReplacement`). Let `x : κ → [0, 1]` and let `ι` embed
in `κ`. Under sampling without replacement, the sample sum `∑ᵢ yᵢ` has the upper and the lower
Poisson moment bounds with parameter `m = |ι| (∑ₖ xₖ)/|κ|`, its mean.

Source: the transfer of bounds to sampling without replacement is due to Hoeffding (1963).
(Proved here.)

**Route.** If `κ` is empty, so is `ι`, the sum is `0`, `m = 0` and both predicates hold with
equality. Otherwise, for each real `t`, apply 5.1 to the convex `f(y) = e^{ty}`: the moment
generating function without replacement is at most the one with replacement (both integrands are
bounded on finite supports, so integrable). With replacement, the law at the Dirac population is
the image of the uniform law on all index maps (as in 5.1), which is the product of `|ι|` copies of
the empirical measure of `x` (`pi_empiricalMeasureOfFintype_eq_map_uniformOn`). So the
coordinates are independent (`iIndepFun_pi`), each with a law on `[0, 1]` with mean
`(∑ₖ xₖ)/|κ|`. By 1.1 the sum then has both predicates with parameter `m`.

*Needs:* 5.1; 1.1; Tau Ceti `sampleWithReplacement_eq_samplePopulation_uniformOn`,
`samplePopulation_apply`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`,
`empiricalMeasureOfFintype`; Mathlib `Measure.map_apply`, `iIndepFun_pi`.

**Checks.**

- Population `(1, 1, 0, 0)`, sample size `2`: `m = 1`, and `P(sum = 2) = 1/6`; 2.1 at `δ = 1`
  gives `1/6 ≤ e/4`.

### 5.3 Sampling without replacement in sub-Gaussian and permutation form

**Target** (`mgf_sum_sub_le_sampleWithoutReplacement`, `exists_perm_forall_mul_sum_sub_le`).

- (1) Let `κ` be finite and nonempty, `x : κ → [a, b]` a population with mean `μ = (∑ₖ xₖ)/|κ|`, and let `ι` embed in `κ`. Under sampling without replacement the sample sum `Y = ∑ᵢ yᵢ` satisfies `E exp(t(Y - |ι|μ)) ≤ exp(t²|ι|(b - a)²/8)` for every real `t`.
- (2) Let `I` be finite and nonempty, `K` finite, and for each `k ∈ K` let `x_k : I → [a, b]` have mean `μ_k = (∑ᵢ x_k(i))/|I|` and let `z_k ⊆ I`. For every real `t` and every real `v` with `|K| ≤ eᵛ`, some permutation `σ` of `I` has `t(∑_{i ∈ z_k} x_k(σ(i)) - |z_k|μ_k) ≤ v + t²|z_k|(b - a)²/8` for every `k`; as `|z_k| ≤ |I|`, the same `σ` satisfies the bound with `|I|` in place of `|z_k|`.

(Proved here.)

**Route.** (1) Apply 5.1 to the convex `f(y) = exp(t(y - |ι|μ))`: the left side is at most the same mean under sampling with replacement. With replacement, the law at the Dirac population is the product of `|ι|` copies of the empirical measure of `x` (`sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`), so the coordinates are independent (`iIndepFun_pi`) with values in `[a, b]` and mean `μ`. The moment generating function of the centred sum is the product of those of the centred coordinates (`iIndepFun.mgf_sum`), and Hoeffding's lemma (`hasSubgaussianMGF_of_mem_Icc`) bounds each factor by `exp(t²(b - a)²/8)`. (2) Under a uniform permutation `σ` of `I`, the values `x_k(σ(i))` for `i ∈ z_k`, read along an enumeration of `z_k`, are a sample of size `|z_k|` without replacement from `x_k` (`TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, after an enumeration of `I`). By (1) the mean over `σ` of `exp(t(∑_{i ∈ z_k} x_k(σ(i)) - |z_k|μ_k) - t²|z_k|(b - a)²/8)` is at most `1`. So the mean over `σ` of the sum over `k` of these exponentials is at most `|K| ≤ eᵛ`, and some `σ` has the sum, hence each term, at most `eᵛ`; take logarithms.

*Needs:* 5.1; Tau Ceti `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`, `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`; Mathlib `hasSubgaussianMGF_of_mem_Icc`, `iIndepFun.mgf_sum`, `iIndepFun_pi`, `Equiv.Perm`.

**Checks.**

- Population `(1, 0)` and one draw: `Y - μ = ±1/2` with probability `1/2` each, so the left side of (1) is `cosh(t/2) ≤ exp(t²/8)`, the two agreeing to second order at `t = 0`; at `t = 1`, `1.1276 ≤ 1.1331`.
- For `ι` of the size of `κ` the sample sum is the constant `|κ|μ` and the left side of (1) is `1`: the bound holds, but it does not see the finite-population correction.
- Some permutation, not every one, in (2): for `I = {0, 1}`, one `k` with `x_k` the indicator of `{0}`, `z_k = {0}`, `a = 0`, `b = 1`, `v = 0` and `t = 1`, the identity gives `1 · (1 - 1/2) = 1/2 > 1/8 = v + t²|z_k|/8`, while the transposition gives `-1/2 ≤ 1/8`.

### Examples

- With 2.1 and 3.2, a sample of size `k` without replacement from `K` ones and `N - K` zeros
  (the hypergeometric count `H`) satisfies `P(H ≥ (1 + δ)kK/N) ≤ exp(-δ²(kK/N)/3)` for
  `0 ≤ δ ≤ 1`, and `P(H ≤ (1 - δ)kK/N) ≤ exp(-δ²(kK/N)/2)`.

### Dependencies

5.1: Tau Ceti and Mathlib only. 5.2: 5.1, 1.1.

## Layer 6: a union-bound application

### 6.1 Set balancing

**Target** (`measureReal_exists_abs_sum_ge_le`). Let `A` be an `r × n` real matrix with
`|Aᵢⱼ| ≤ 1`, with `n ≥ 1`, and let `Xⱼ` be independent with values in `[-1, 1]` and mean `0`.
Then `P(some row i has |∑ⱼ Aᵢⱼ Xⱼ| ≥ √(4n log r)) ≤ 2/r`.

Source: Mitzenmacher–Upfal, 2nd ed., §4.4, Theorem 4.11, p. 76, for a rectangular zero-one
matrix and fair signs; Upfal's slides 25–34 present it with proof for a square zero-one matrix.
Real entries in `[-1, 1]` and centred `[-1, 1]` variables: proved here.

**Route.** If `r = 0` the event is empty and the bound is `2/0 = 0`. If `r = 1` the bound is
`2 ≥ 1`. Let `r ≥ 2`, so the threshold `a = √(4n log r)` is positive. By Hoeffding's lemma
(`hasSubgaussianMGF_of_mem_Icc`) each `Xⱼ`, being centred with values in `[-1, 1]`, is
sub-Gaussian with variance proxy `1`. Let `vᵢ = ∑ⱼ Aᵢⱼ² ≤ n`. If `vᵢ = 0` the row sum is `0` and
the row's event is empty. Otherwise the two-sided tail of a linear form in independent
coordinates (`iIndepFun.measureReal_abs_sum_mul_ge_le_of_iIndepFun_const`, proxy `1`) gives
`P(|∑ⱼ Aᵢⱼ Xⱼ| ≥ a) ≤ 2 exp(-a²/(2vᵢ)) ≤ 2 exp(-a²/(2n)) = 2 exp(-2 log r) = 2/r²`. The union over
the `r` rows (`measureReal_biUnion_finset_le`) gives `2/r`.

*Needs:* Mathlib `hasSubgaussianMGF_of_mem_Icc`, `measureReal_biUnion_finset_le`; Tau Ceti
`iIndepFun.measureReal_abs_sum_mul_ge_le_of_iIndepFun_const`.

**Checks.**

- Negative control for `n ≥ 1`: with `n = 0` and `r = 3` the threshold is `0`, every row sum is
  `0`, the event is everything and has probability `1 > 2/3`.
- `r = 2`, `n = 1`, `A = (1, 1)ᵀ` and a fair sign: the threshold is `√(4 log 2) > 1`, the event is
  empty, and `0 ≤ 1`.

### Examples

- For a `100 × 100` matrix of zeros and ones and fair signs, outside an event of probability at
  most `1/50` every row sum is below `√(400 log 100) < 43` in absolute value.

### Dependencies

6.1: Mathlib and Tau Ceti only.

## Scope and ownership

- **Owned here.** The Poisson moment predicates; the independent and Panconesi–Srinivasan moment
  generating function bounds; the multiplicative upper and lower tails in exact and simplified
  form; Hoeffding's relative-entropy bound; Hoeffding's comparison theorem for real populations and
  the resulting bounds without replacement; set balancing.
- **Owned elsewhere and not restated.** Hoeffding's inequality for sub-Gaussian sums is Mathlib's
  `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`. Bernstein's inequality for bounded
  summands is in the pinned Tau Ceti (`iIndepFun.measureReal_sum_ge_le_of_ae_le`), and so is
  Bennett's inequality (`iIndepFun.measureReal_sum_sub_ge_le_bennett`).
  EntropyMethodAndProductConcentration (Layer 1, 1.2) states Bennett's inequality, which for
  `[0, 1]`-valued summands with `b = 1` and `v` the mean sum gives the exact form of 2.1 for
  independent sums; 2.1 is stated here for any variable with the upper Poisson moment bound, which
  also covers 1.2 and 5.2. RandomMatrices (Layer 2, 2.3) owns the Hanson–Wright inequality for
  quadratic forms in independent sub-Gaussian variables, and RandomProjectionsAndSketching
  (Layer 3, 3.1) owns Hutchinson's trace estimator; neither is restated. LargeDeviations owns
  Cramér's theorem and the Chernoff bound for sample means of one law. The binary relative entropy
  is Tau Ceti's `TauCeti.klBin`.
- **Also in the pinned Tau Ceti.** The Hanson–Wright inequality with constant `1/3200`
  (`TauCeti/Probability/Moments/HansonWright.lean`) and the binomial case of 2.2
  (`TauCeti.Probability.binomial_real_Ici_le_half_pow`,
  `TauCeti/Probability/Distributions/Binomial/Chernoff.lean`).
- **Not treated.** The transfer of matrix moment generating functions to sampling without
  replacement, which Gross and Nesme obtain from 5.1 through the convexity of `c ↦ tr exp(λc)` on
  Hermitian matrices, is not treated; matrix Chernoff bounds are left to RandomMatrices. Negative
  association in the sense of Joag-Dev and Proschan implies the condition of 1.2 for
  `[0, 1]`-valued variables; the notion itself is not defined here.
- **Discrepancy.** CombinatorialDiscrepancy (1.2) bounds the discrepancy of a
  real matrix by `√(2s log 2m)` through Hoeffding's inequality for fair signs and the union bound,
  an existence statement. 6.1 here is the probability statement for centred `[-1, 1]` variables
  with the threshold `√(4n log r)`; neither statement is the other.
- **Prior formalization.** The roadmap restates for Tau Ceti results that the PaperLib library of
  google-deepmind/formal-papers (Apache-2.0, commit `91adefe`) proves in Lean, in our own shape.
  In `PaperLib/Probability/Concentration/`:

  - 1.1: `ProbabilityTheory.iIndepFun.mgf_sum_le_exp_mul_exp_sub_one`
    (`MultiplicativeChernoff.lean`), the exponential form for independent sums;
  - 1.2: `ProbabilityTheory.IsNegativelyCorrelatedBool.mgf_sum_le_exp_mul_exp_sub_one`
    (`NegativeCorrelation.lean`), for `{0, 1}`-valued variables whose cylinder probabilities of
    ones and of zeros are at most the products of the marginals (`qᵢ = P(Xᵢ = 1)`); the tails
    `IsNegativelyCorrelatedBool.panconesi_srinivasan_chernoff` there are the forms of 2.1 and 3.2
    for `0 < δ < 1`; no relative-entropy form (4.2) is proved there;
  - negative association: `ProbabilityTheory.IsNegAssociated.mgf_sum_le_exp_mul_exp_sub_one`
    (`NegAssocChernoff.lean`), the exponential bound for all real `t`;
  - 2.1, 3.1, 3.2: in the namespace `ProbabilityTheory.iIndepFun`,
    `measureReal_sum_ge_one_add_mul_le_exp_bennettRate`, `measureReal_sum_ge_one_add_mul_le_exp`,
    `measureReal_sum_ge_one_add_mul_le_exp_div_three`,
    `measureReal_sum_le_one_sub_mul_le_exp_bennettRate` (`δ < 1`),
    `measureReal_sum_le_zero_le_exp_neg` (`δ = 1`) and `measureReal_sum_le_one_sub_mul_le_exp`
    (every `δ ≥ 0`) (`MultiplicativeChernoff.lean`), for independent sums rather than the
    predicates; beside 2.2, `measureReal_sum_ge_le_exp_neg_of_seven_mul_le` there bounds
    `P(S ≥ x)` by `e^{-x}` for `x ≥ 7m`;
  - 4.1: `PaperLib.ProbabilityTheory.iIndepFun.measureReal_sum_ge_le_exp_neg_card_mul_binaryKLDiv`
    and `…measureReal_sum_le_le_exp_neg_card_mul_binaryKLDiv` (`ChernoffKL.lean`), for
    `0 < p < 1`, with the step `…mgf_sum_le_pow_one_add_mul_exp_sub_one` of its route;
  - 5.1: `ProbabilityTheory.hoeffding_convex_sum_le` (`HoeffdingSubsampling.lean`), as finite
    averages over `Fin N` with values in a real vector space, and
    `PaperLib.ProbabilityTheory.sum_perm_convex_le_sum_pi` (`HypergeometricConvex.lean`), over
    permutations of real scores;
  - 5.2 for `{0, 1}` populations: `PaperLib.Probability.Concentration.hypergeometricMGF_le_binomial`
    (`WithoutReplacement.lean`), the moment generating function of the hypergeometric law.

  In cslib-frontier (commit `25d6133`), `Cslib.Probability.PMF.pi_sum_ge_one_add_mul_le_exp_log`,
  `pi_sum_ge_one_add_mul` and `pi_sum_le_one_sub_mul` (`CslibFrontier/Probability/Chernoff.lean`)
  prove 2.1 and 3.2 for independent `[0, 1]` scores on finite product laws, and
  `Cslib.Hypergeometric.without_replacement_chernoff`
  (`CslibFrontier/Foundations/Combinatorics/Hypergeometric/Chernoff.lean`) proves the upper tail
  of 5.2 with the `δ²/(2 + δ)` exponent for `{0, 1}` populations, as a count of subsets. Special
  cases are also in vasnesterov/formal_podc (commit `0670488`,
  `Podc.DemandAwareThroughput.negCorrChernoff`, the `δ²/2` lower tail for weighted Boolean sums
  under the condition of 1.2 on zeros, on finite spaces) and fly31415926/overfull-lean (commit
  `bb24ffb`, `Overfull.Hypergeometric.chernoff_upper` and `chernoff_lower`, the `δ²/3` tails of a
  uniform fixed-size subset for `δ ≤ 1`).
- **Relation to PaperLib.** PaperLib's `binaryKLDiv` and `bennettRate` play the roles of `klBin`
  and `klFun (1 + ·)` here. `klBin` is Tau Ceti's `TauCeti.klBin`; `klFun` is Mathlib's.
  PaperLib's tails are stated for independent sums and its Hoeffding comparison for index maps of
  `Fin N`; here the tails are stated once for the predicates of the Conventions and
  the comparison on Tau Ceti's sampling laws, so that 1.2 and 5.2 feed the same tail bounds. 4.1
  here also covers `p ∈ {0, 1}`.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (`Probability/Moments/Basic.lean`): for a finite
  measure, `0 ≤ t` and `exp(tX)` integrable, `μ.real {ε ≤ X} ≤ exp(-tε) mgf X μ t`.
- `ProbabilityTheory.measure_le_le_exp_mul_mgf`: the same for `t ≤ 0` and `{X ≤ ε}`.
- `ProbabilityTheory.iIndepFun.mgf_sum₀`: for independent almost everywhere measurable `Xᵢ`, the
  moment generating function of a finite sum is the product.
- `ProbabilityTheory.iIndepFun.precomp`,
  `ProbabilityTheory.iIndepFun.isProbabilityMeasure`, `ProbabilityTheory.iIndepFun_pi`.
- `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Hoeffding's lemma: for values in `[a, b]`
  the centred variable has proxy `((b - a)/2)²`) (`Probability/Moments/SubGaussian.lean`).
- `InformationTheory.klFun`, `InformationTheory.klFun_nonneg`
  (`InformationTheory/KullbackLeibler/KLFun.lean`).
- `Finset.prod_one_add`, `Real.add_one_le_exp`, `Real.le_log_one_add_of_nonneg`,
  `Real.log_le_sub_one_of_pos`, `Real.exp_one_lt_d9`, `Real.geom_mean_le_arith_mean_weighted`,
  `ConvexOn.map_sum_le`, `MeasureTheory.measureReal_biUnion_finset_le`,
  `MeasureTheory.Measure.map_apply`, `MeasureTheory.integral_sum_measure`,
  `MeasureTheory.integral_dirac` (measurable singletons), `ProbabilityTheory.uniformOn`.

### From Tau Ceti

- `TauCeti.Probability.sampleWithoutReplacement`, `TauCeti.Probability.sampleWithReplacement`,
  `TauCeti.Probability.sampleWithReplacement_eq_samplePopulation_uniformOn`,
  `TauCeti.Probability.isProbabilityMeasure_sampleWithoutReplacement` (needs an embedding
  `ι ↪ κ`), `TauCeti.Probability.pi_empiricalMeasureOfFintype_eq_map_uniformOn` (needs `κ`
  nonempty), `TauCeti.Probability.empiricalMeasureOfFintype`
  (`TauCeti/Probability/PopulationSampling/Finite.lean`);
  `TauCeti.Probability.samplePopulation_apply`
  (`TauCeti/Probability/PopulationSampling/Basic.lean`).
- `TauCeti.klBin` (`TauCeti/InformationTheory/KullbackLeibler/Bernoulli.lean`).
- `ProbabilityTheory.iIndepFun.measureReal_abs_sum_mul_ge_le_of_iIndepFun_const`
  (`TauCeti/Probability/Concentration/SubgaussianTail.lean`): for independent `Xⱼ`, each
  sub-Gaussian with proxy `c`, real coefficients `aⱼ` over a finite index type and `t ≥ 0`,
  `μ.real {t ≤ |∑ⱼ aⱼ Xⱼ|} ≤ 2 exp(-t²/(2c ∑ⱼ aⱼ²))`.

## References

- W. Hoeffding, *Probability inequalities for sums of bounded random variables*, J. Amer. Statist.
  Assoc. 58 (1963), 13–30.
- R. Vershynin, *High-Dimensional Probability*, Cambridge University Press (2018), Section 2.3,
  Theorem 2.3.1 and Exercise 2.3.2; author's copy
  `https://www.math.uci.edu/~rvershyn/papers/HDP-book/HDP-1.pdf`.
- M. Mitzenmacher and E. Upfal, *Probability and Computing*, 2nd ed., Cambridge University Press
  (2017), Chapter 4; read through E. Upfal's slides *Chapter 4.1: Large Deviation
  Bounds*, Brown CS155 (2025), `https://cs.brown.edu/courses/cs155/slides25/Chapter-4.1%202025.pdf`.
- M. Goemans, *Chernoff bounds, and some applications*, MIT 18.310 lecture notes (2015),
  `https://math.mit.edu/~goemans/18310S15/chernoff-notes.pdf`.
- D. Gross and V. Nesme, *Note on sampling without replacing from a finite collection of
  matrices*, arXiv:1001.2738v2 (2010).
- R. Impagliazzo and V. Kabanets, *Constructive proofs of concentration bounds*, APPROX-RANDOM
  2010, LNCS 6302, 617–631; author's copy `https://www2.cs.sfu.ca/~kabanets/papers/RANDOM2010.pdf`.
- A. Panconesi and A. Srinivasan, *Randomized distributed edge coloring via an extension of the
  Chernoff–Hoeffding bounds*, SIAM J. Comput. 26 (1997), 350–368.
