# Roadmap: multiple importance sampling

**Summary.** An integral `μ = ∫ f dν` against a reference measure `ν` is estimated from several
sampling techniques at once: technique `i` draws `nᵢ` independent points `Xᵢⱼ` from a probability
density `pᵢ` with respect to `ν`, and weighting functions `wᵢ` combine all the samples into the
multi-sample estimator `F_w = ∑ᵢ (1/nᵢ) ∑ⱼ wᵢ(Xᵢⱼ) f(Xᵢⱼ)/pᵢ(Xᵢⱼ)`. It is unbiased when the
weights sum to `1` wherever `f ≠ 0` and `wᵢ` vanishes wherever `nᵢ pᵢ` does. The integrand and
the weights may take both signs. The headline theorems are these.

- *Veach's bound.* The balance heuristic `ŵᵢ = nᵢpᵢ/∑ₖ nₖpₖ` is never much worse than any other
  admissible weighting `w` with `∫ wᵢ f dν ≥ 0` for every `i`:
  `Var F̂ ≤ Var F_w + (1/m − 1/N) μ²`, where `1 ≤ m ≤ nᵢ` for all `i` and `N = ∑ nᵢ`. The sign
  condition cannot be dropped. In the one-sample model, which picks technique `i` with probability
  `cᵢ` and draws one point, the balance heuristic has the least variance outright.
- *Sharper heuristics.* The power heuristic with exponent `2` and the cutoff heuristic with
  threshold `t ∈ [0, 1]` satisfy the same kind of bound, with an extra factor
  `c = (1 + √J)/2` or `c = 1 + t(J − 1)`, where `J` is the number of techniques.
- *Optimal weights and control variates.* If every `nᵢ ≥ 1` and the technique matrix `A` and
  the contribution vector `b` satisfy `Aβ = b` (a solution exists when `f²/∑ₖ nₖpₖ` is
  integrable), then `∑ βᵢ` plus the balance-heuristic estimate of `f − ∑ βₖpₖ` has the least
  variance among all multi-sample estimators with admissible weights, signed weights included
  (Kondapaneni et al.). For mixture sampling with the component densities as control variates,
  the coefficients `β = μ eᵢ` bring the variance to at most `σᵢ²/(N cᵢ)`, for every component
  `i` with `cᵢ > 0` whose density is positive wherever `f ≠ 0`, where `σᵢ²` is the variance of
  one importance sample from `pᵢ` (Owen and Zhou).

The roadmap continues ImportanceSamplingAndVarianceReduction, whose single-proposal estimator is
in the pinned Tau Ceti library and is related to the multi-sample estimator in Layer 1. It uses
Mathlib's variances of sums of independent variables, densities and finite-dimensional inner
product spaces.

Layer 1 defines the estimators and computes their means and variances. Layer 2 proves three
inequalities for the weights at a single point (power, cutoff, balance) and integrates the last.
Layer 3 compares variances: Veach's bound, equal allocation, the one-sample model and the two
sharper heuristics. Layer 4 treats the optimal signed weights and mixture sampling with control
variates.

## Conventions

- **Techniques.** `ι` is a finite type of techniques, `J` its cardinality, and `i`, `k` range over
  `ι`. `ν` is a measure on a measurable space `α`. Each `pᵢ : α → ℝ` is measurable and
  nonnegative, and technique `i` draws points of law `samplingLaw ν pᵢ`, the measure with density
  `pᵢ` against `ν`. In the multi-sample model every sample of technique `i` has this law, so
  `∫ pᵢ dν = 1`.
- **Samples.** In the multi-sample model, `nᵢ ∈ ℕ` is the number of samples of technique `i` and
  `N = ∑ nᵢ`; the points `Xᵢⱼ : Ω → α`, `j ∈ ℕ`, live on a probability space `(Ω, P)` and only
  `j < nᵢ` are used. Where a statement needs independence it asks for pairwise independence of the
  whole family `(Xᵢⱼ)`. In 3.1 and 3.4–3.6, `m ≥ 1` is a lower bound for every `nᵢ`.
- **Admissible weights.** For sampling densities `qᵢ` (here `qᵢ = nᵢpᵢ`, or `cᵢpᵢ` in the
  one-sample model), weights `w : ι → α → ℝ` are admissible when `∑ᵢ wᵢ(x) = 1` for `ν`-almost
  every `x` with `f(x) ≠ 0` (Veach's W1), and, for each `i`, `wᵢ(x) = 0` for `ν`-almost every `x`
  with `qᵢ(x) = 0` (his W2, in the form W2′ that allows `nᵢ = 0`). Weights may be negative.
- **Notation.** `μ = ∫ f dν`, `μᵢ = ∫ wᵢ f dν`, `S = ∑ₖ nₖpₖ`, and `F_w` is the multi-sample
  estimator with weights `w`. The estimator `F_w` is `misEstimator p f w n X`.
- **Heuristics.** The balance heuristic for coefficients `aᵢ` is `aᵢpᵢ/∑ₖ aₖpₖ`, the power
  heuristic with exponent `β ∈ ℕ` is `(aᵢpᵢ)^β/∑ₖ (aₖpₖ)^β`, and the cutoff heuristic with
  threshold `t` keeps the indices `i` with `t·aₖpₖ ≤ aᵢpᵢ` for all `k` and gives each kept index
  `aᵢpᵢ` divided by the sum over the kept indices, the others `0`. The maximum heuristic is the
  cutoff heuristic with `t = 1`.
- **Junk values.** Real division by `0` is `0`: a term `wᵢ f/pᵢ` vanishes where `pᵢ = 0`, every
  heuristic is `0` where its denominator vanishes, `(1/nᵢ)` is `0` for `nᵢ = 0`, so a technique
  with no samples contributes `0` to `F_w`. `Var` is Mathlib's variance, which is `0` for a
  function that is not square integrable; every variance statement carries hypotheses that make
  the estimators square integrable.

## Layer 1: the estimators and their first two moments

### 1.1 Unbiasedness

Define `samplingLaw`, `IsAdmissibleWeighting` and `misEstimator` as in the Conventions.
`integral_misEstimator`: if `w` is admissible for the densities `nᵢpᵢ`, every `wᵢf` is
integrable against `ν` and each `Xᵢⱼ` has law `samplingLaw ν pᵢ`, then `E F_w = ∫ f dν`. No
independence is needed and techniques with `nᵢ = 0` are allowed (Veach, Lemma 9.1, p. 261, and
the form (9.27) with condition W2′, p. 294; Owen, §9.12).

*Needs:* Mathlib `HasLaw.integral_comp`, `integral_withDensity_eq_integral_toReal_smul`.

**Checks.**
- W2 is needed. Let `ν` be counting measure on `{a, b}`, `p₁ = 1_a`, `p₂ = 1_b`, `n = (1, 1)`,
  `f = 1` and `w₁ = w₂ = 1/2`. W1 holds and W2 fails at `b` for `w₁`. Technique 1 always draws
  `a` and contributes `1/2`; technique 2 contributes `1/2`; so `F_w = 1` while `μ = 2`.

*Route.* For `nᵢ ≥ 1`, one sample of technique `i` has mean `∫ (wᵢ f/pᵢ) pᵢ dν = ∫ wᵢ f dν`: the
integrand is `wᵢ f` on `{pᵢ > 0}`, and `wᵢ = 0` almost everywhere on `{pᵢ = 0}` by W2′. Term `i` of
`F_w` averages `nᵢ` such samples, so its mean is `μᵢ`. For `nᵢ = 0` the term is `0`, and W2′ gives
`wᵢ = 0` almost everywhere, so `μᵢ = 0` as well. By W1, `∑ᵢ wᵢ f = f` almost everywhere, hence
`f` is integrable and `∑ μᵢ = μ`.

### 1.2 The variance

`variance_misEstimator`: if moreover the samples are pairwise independent, `f` and every `wᵢ`
are almost everywhere strongly measurable and every `(wᵢf)²/pᵢ` is integrable against `ν`, then
`Var F_w = ∑ᵢ (1/nᵢ)(∫ (wᵢf)²/pᵢ dν − μᵢ²)` (Veach, (9.16), Appendix 9.A, p. 288).

*Needs:* §1.1; Mathlib `IndepFun.variance_sum`, `variance_eq_sub`.

**Checks.**
- Let `ν` be counting measure on `{a, b}`, `f = (1, −1)`, `p₁ = (9/10, 1/10)`,
  `p₂ = (1/10, 9/10)`, `n = (1, 1)` and `w = (1_a, 1_b)`. The sample of technique 1 contributes
  `10/9` with probability `9/10` and `0` otherwise, so its variance is `10/9 − 1 = 1/9`; the same
  holds for technique 2, and `Var F_w = 2/9`, as the formula gives: `(10/9 − 1²) + (10/9 − 1²)`.
- With one technique and `w = 1`, the formula reads `(∫ f²/p dν − μ²)/n`, the variance of plain
  importance sampling from `p`.

*Route.* One sample `Y = wᵢf/pᵢ(Xᵢⱼ)` has `E Y² = ∫ (wᵢf)²/pᵢ dν` and `E Y = μᵢ` (1.1). The
product `wᵢf` is integrable: on `{pᵢ > 0}`, `|wᵢf| ≤ ((wᵢf)²/pᵢ + pᵢ)/2`, and `wᵢ = 0` almost
everywhere on `{pᵢ = 0}` when `nᵢ ≥ 1`. Pairwise independent square-integrable summands have
additive variances, and term `i` carries the factor `1/nᵢ²` on `nᵢ` equal variances.

### 1.3 One technique and the library estimator

`misEstimator_ae_eq_isEstimator`: for σ-finite `ν`, measurable `p` and points `Yⱼ` of law
`samplingLaw ν p`, the multi-sample estimator with one technique and the weight `1` agrees almost
surely with Tau Ceti's `TauCeti.isEstimator ν (samplingLaw ν p) f Y m`, the importance sampling
estimate of `∫ f dν` from the proposal `samplingLaw ν p`, for every `f` and `m`. (Proved here.)

*Needs:* Tau Ceti `TauCeti.isEstimator`, `TauCeti.isWeight`; Mathlib `Measure.rnDeriv_withDensity`,
`Measure.inv_rnDeriv`.

**Checks.**
- On `{a, b}` with counting measure, `p = 1_a`, `f = 1` and `m ≥ 1`: the proposal never draws `b`,
  Tau Ceti's weight is `1 = 1/p(a)` at `a`, and both estimators equal `1` almost surely, while
  `∫ f dν = 2`. The weight `1` violates W2 at `b`, and neither estimator sees `b`.

*Route.* The proposal `q = samplingLaw ν p` is absolutely continuous with respect to `ν` with
density `p` (`Measure.rnDeriv_withDensity`), so `ν.rnDeriv q` equals the reciprocal of that density
`q`-almost everywhere (`Measure.inv_rnDeriv`, both measures σ-finite). Read in `ℝ`, Tau Ceti's
weight is `1/p` `q`-almost everywhere, also where `p = 0`, since `∞` reads as `0`. Each `Yⱼ` has
law `q`, so each summand agrees almost surely, and there are countably many.

### Dependencies

§1.1 uses Mathlib only; §1.2 uses §1.1; §1.3 uses Tau Ceti and Mathlib only.

## Layer 2: inequalities for the weights

### 2.1 The power-two inequality

`sum_mul_sum_pow_three_le`: for nonnegative reals `qᵢ`, `i ∈ ι`,
`(∑ qᵢ)(∑ qᵢ³) ≤ ((1 + √J)/2)(∑ qᵢ²)²` (Veach, Appendix 9.A, pp. 290–291).

*Needs:* Mathlib `Real.sqrt`.

**Checks.**
- `J = 1`: both sides are `q⁴`, and the constant is `1`.
- Veach's example `q = (1 + √J, 1, …, 1)` has ratio `(3 + √J)/4`, below `(1 + √J)/2` for `J ≥ 2`:
  for `J = 4`, `q = (3, 1, 1, 1)` gives `6 · 30 = 180` against `(3/2) · 12² = 216`.

*Route.* If `∑ q² = 0` both sides vanish. Otherwise the inequality is homogeneous of degree `4`,
so scale to `∑ q² = ∑ q`. Then `∑ q³ ≤ M ∑ q²` with `M = max q`, and
`M² − M = ∑_{i ≠ i_M} (qᵢ − qᵢ²) ≤ (J − 1)/4`. Since `M ≥ 0`, `M ≤ (1 + √J)/2`, so the left side is
at most `M (∑ q²)²`.

### 2.2 The cutoff inequality

Define `cutoffWeight t q` and `cutoffHeuristic` as in the Conventions.
`sum_cutoffWeight_sq_div_le`: for a threshold `t ≥ 0` and nonnegative `qᵢ`, the cutoff weights
`wᵢ` satisfy `∑ wᵢ²/qᵢ ≤ (1 + t(J − 1))/∑ qᵢ` (Veach, Appendix 9.A, p. 290).

*Needs:* Mathlib `Finset.sum_filter_add_sum_filter_not`.

**Checks.**
- `q = (1, 2/5, 2/5)`, `t = 1/2`: only the first index is kept, the left side is `1` and the right
  side `2/(9/5) = 10/9`.
- `t ≥ 0` is needed: for `t = −1` and `q = (1, 1)` every index is kept, the left side is `1/2` and
  the right side `0`.
- The constant cannot be lowered (Veach, p. 293): for `0 < t ≤ 1`, `q = (1, t − ε, …, t − ε)`
  and `0 < ε < t` only the first index is kept and the ratio of the two sides is
  `(1 + (J − 1)(t − ε))/(1 + t(J − 1))`, which tends to `1` as `ε → 0`.

*Route.* Let `K` be the kept set and `S_K` its sum. If `K` is empty or `S_K = 0`, the left side is
`0`. Otherwise the left side is `1/S_K`. A kept index `i₀` has `t M ≤ q_{i₀}` for `M = max q`; if
`t ≤ 1`, the maximiser is kept, and if `t > 1`, `q_{i₀} ≥ M` forces `M = q_{i₀}` and then `M = 0`.
So `M ≤ S_K`. An index outside `K` has `qᵢ < t q_l ≤ t M` for some `l`, and at most `J − 1`
indices are outside `K`, so `∑ q ≤ S_K + t(J − 1) M ≤ (1 + t(J − 1)) S_K`.

### 2.3 The balance heuristic minimises the second-moment term

`integral_sq_div_sum_le`: for nonnegative coefficients `aᵢ`, measurable `f`, and weights `w`
admissible for the densities `aᵢpᵢ` with every `(wᵢf)²/(aᵢpᵢ)` integrable, the function
`f²/∑ₖ aₖpₖ` is integrable and
`∫ f²/∑ₖ aₖpₖ dν ≤ ∑ᵢ ∫ (wᵢf)²/(aᵢpᵢ) dν` (Veach, Appendix 9.A, pp. 288–289, where it is
obtained with Lagrange multipliers).

- With `aᵢ = nᵢ`, the right side is the first term of the variance in 1.2 and the left side is the
  same term for the balance heuristic; with `aᵢ = cᵢ` it is the second moment in the one-sample
  model.
- At a point with `qᵢ = aᵢpᵢ > 0` for `i ∈ K⁺` and `∑ wᵢ = 1`,
  `∑ wᵢ²/qᵢ − 1/∑ q = ∑_{K⁺} (wᵢ − qᵢ/∑ q)²/qᵢ`, so among weights summing to `1` and vanishing
  where `qᵢ = 0`, the balance heuristic is the unique pointwise minimiser there.

*Needs:* Mathlib `Finset.sq_sum_div_le_sum_sq_div`, `integral_mono_ae`.

**Checks.**
- `q = (2, 1)` at one point with `f = 1`: the maximum heuristic `w = (1, 0)` gives `1/2`, the
  balance heuristic `(2/3, 1/3)` gives `(4/9)/2 + (1/9)/1 = 1/3 = 1/∑ q`.

*Route.* At almost every `x` with `f(x) ≠ 0`, `∑ wᵢ = 1` and `wᵢ = 0` where `qᵢ = 0`, so the
indices with `qᵢ > 0` carry total weight `1`, `∑ q > 0`, and Cauchy–Schwarz in the form
`(∑ wᵢ)²/∑ qᵢ ≤ ∑ wᵢ²/qᵢ` gives `f²/∑ q ≤ ∑ (wᵢf)²/qᵢ`. Where `f = 0` the left side is `0` and the
right side is nonnegative. The left side is measurable and dominated by an integrable function.

### Dependencies

§§2.1–2.3 use Mathlib only.

## Layer 3: variance comparisons

### 3.1 Veach's bound for the balance heuristic

Define `balanceHeuristic a p`. `variance_balanceHeuristic_le`: in the setting of 1.2, if every
`nᵢ ≥ m ≥ 1` and `μᵢ = ∫ wᵢ f dν ≥ 0` for every `i`, then the balance heuristic `ŵ` for the
coefficients `nᵢ` satisfies `Var F_ŵ ≤ Var F_w + (1/m − 1/N) μ²` (Veach, Theorem 9.2, p. 264,
proof in Appendix 9.A, pp. 288–289).

- The hypothesis `μᵢ ≥ 0` holds when `f ≥ 0` and `w ≥ 0`. Veach's proof uses it ("all the `μᵢ`
  are non-negative"); Owen (Theorem 9.8) and He and Owen ((12), p. 9) state the bound for every
  partition of unity, and Kondapaneni et al. (§4.2) state the condition. The first Check shows it
  is needed.

*Needs:* §§1.1, 1.2, 2.3; Mathlib `Finset.sq_sum_div_le_sum_sq_div`.

**Checks.**
- The sign condition is needed. In the example of 1.2 (`f = (1, −1)`, `w = (1_a, 1_b)`, `μ = 0`)
  `μ₂ = −1`, the balance heuristic is `ŵ₁ = (9/10, 1/10)`, `ŵ₂ = (1/10, 9/10)`, each term of 1.2
  is `1 − (4/5)² = 9/25`, and `Var F_ŵ = 18/25 > 2/9 = Var F_w + 0`.
- It fails also for `f > 0` with signed weights: on `{a, b}` with counting measure,
  `p₁ = (1/6, 5/6)`, `p₂ = (3/7, 4/7)`, `n = (1, 1)` and `f = 6p₂ − 4p₁ = (40/21, 2/21)`, so
  `μ = 2`. The weights `wᵢ = βᵢpᵢ/f` with `β = (−4, 6)`, that is `w₁ = (−7/20, −35)` and
  `w₂ = (27/20, 36)`, are admissible with `μ₁ = −4`; each sample contributes the constant `βᵢ`,
  so `F_w = 2` almost surely and `Var F_w = 0`. But `Var F_ŵ = 327668/87025 ≈ 3.765`, which
  exceeds `0 + (1 − 1/2) · 2² = 2`.

*Route.* The balance heuristic is admissible: where `f ≠ 0`, some `wᵢ ≠ 0`, hence `nᵢpᵢ > 0` and
`S > 0` almost everywhere. Also `(ŵᵢf)²/pᵢ = nᵢ²pᵢf²/S² ≤ nᵢ f²/S`, integrable by 2.3 with
`aᵢ = nᵢ`, so 1.2 applies to `ŵ`, with first term `Â = ∫ f²/S dν`. By 1.2,
`Var F_w = A − ∑ μᵢ²/nᵢ` with `A = ∑ᵢ ∫ (wᵢf)²/(nᵢpᵢ) dν`, and `Â ≤ A` by 2.3. The `μ̂ᵢ = ∫ ŵᵢ f`
sum to `μ`, so `μ²/N ≤ ∑ μ̂ᵢ²/nᵢ` by Cauchy–Schwarz. With `μᵢ ≥ 0` and `nᵢ ≥ m`,
`∑ μᵢ²/nᵢ ≤ (∑ μᵢ²)/m ≤ (∑ μᵢ)²/m = μ²/m`. Hence
`Var F_ŵ ≤ A − μ²/N ≤ Var F_w + (1/m − 1/N) μ²`.

### 3.2 Equal allocation

`variance_balanceHeuristic_equal_le`: in the setting of 1.2, let `N = ∑ nᵢ = kJ` and `μᵢ ≥ 0` for
every `i`. The balance heuristic with `k` samples from every technique satisfies
`Var F_ŵ ≤ J Var F_w + ((J − 1)/N) μ²` (Veach, Theorem 9.5 and its proof, pp. 294–295).

*Needs:* §§1.2, 3.1.

**Checks.**
- `J = 1`: the bound reads `Var F_ŵ ≤ Var F_w`, and both estimators are the same.
- `ν` counting measure on `{a, b}`, `p₁ = (9/10, 1/10)`, `p₂ = (1/10, 9/10)`, `f = (1, 1)`,
  `n = (2, 0)`, `w = (1, 0)`: `Var F_w = (10/9 + 10 − 4)/2 = 32/9`, and with `k = 1` the balance
  heuristic estimator is `f/(p₁ + p₂)` summed over two points, the constant `2`, of variance `0`.

*Route.* Put `Bᵢ = ∫ (wᵢf)²/pᵢ dν − μᵢ²`, the variance of one sample of technique `i`, so
`Bᵢ ≥ 0`, and `Bᵢ = 0` when `nᵢ = 0` (then `wᵢ = 0` almost everywhere). By 1.2 and `nᵢ ≤ N`,
`Var F_w ≥ ∑ Bᵢ/N`. For `k ≥ 1` and `J ≥ 1`, the estimator `F⁺` with the same weights and `k`
samples per technique is admissible and has variance `∑ Bᵢ/k = (J/N) ∑ Bᵢ ≤ J Var F_w`. By 3.1
with `m = k`, `Var F_ŵ ≤ Var F⁺ + (1/k − 1/N) μ²`, and `1/k = J/N`. If `k = 0` or `J = 0`, every
`nᵢ = 0` and W1 forces `f = 0` almost everywhere; both sides are then `0`.

### 3.3 The one-sample model

Define `oneSampleLaw ν c p`, the law on `ι × α` of a technique `I` chosen with probability `cᵢ`
and a point of density `p_I`, and `oneSampleEstimator c p f w (I, X) = w_I(X) f(X)/(c_I p_I(X))`.
`variance_oneSampleEstimator_balanceHeuristic_le`: for nonnegative `cᵢ` such that the law of the
pair is a probability measure (for instance `∑ cᵢ = 1` and every `pᵢ` a probability density), and
weights admissible for the densities `cᵢpᵢ` with every `(wᵢf)²/(cᵢpᵢ)` integrable, the balance
heuristic `cᵢpᵢ/∑ₖ cₖpₖ` gives the one-sample estimator of least variance. No sign condition is
needed (Veach, Theorem 9.4, p. 276, proof p. 294).

*Needs:* §2.3; Mathlib `variance_eq_sub`, `Measure.map`.

**Checks.**
- `c = (1/2, 1/2)`, `p₁ = (9/10, 1/10)`, `p₂ = (1/10, 9/10)` on `{a, b}`, `f = 1`: the balance
  heuristic estimator is `f/∑ cₖpₖ = 2`, a constant; the indicator weights `w = (1_a, 1_b)` give
  `20/9` with probability `9/10` and `0` otherwise, of mean `2` and variance `40/9 − 4 = 4/9`.

*Route.* Under the law of the pair, `E F_w = ∑ᵢ ∫_{cᵢpᵢ>0} wᵢ f dν = μ` (W2 and W1) and
`E F_w² = ∑ᵢ ∫ (wᵢf)²/(cᵢpᵢ) dν`; for the balance heuristic `F = f/∑ₖ cₖpₖ` on the support and
`E F² = ∫ f²/∑ₖ cₖpₖ dν`. The variance is `E F² − μ²` for every admissible `w`, and 2.3 with
`aᵢ = cᵢ` compares the second moments.

### 3.4 A comparison principle

`variance_misEstimator_le_of_sum_sq_div_le`: in the setting of 1.2 with `nᵢ ≥ m ≥ 1` and
`μᵢ ≥ 0`, let `w'` be admissible weights with `∑ᵢ w'ᵢ²/(nᵢpᵢ) ≤ c/S` almost everywhere on
`{f ≠ 0}`. Then `Var F_w' ≤ c Var F_w + (c/m − 1/N) μ²`. (Proved here.)

- Veach's Theorem 9.3 (p. 274) states the bounds of 3.5 and 3.6 with `1/min nᵢ` in place of
  `c/m`. His proof (p. 290) establishes the pointwise inequality of the hypothesis and refers to
  the argument of Theorem 9.2, which gives the coefficient `c/m` stated here.

*Needs:* §§1.1, 1.2, 2.3; Mathlib `Finset.sq_sum_div_le_sum_sq_div`.

**Checks.**
- The maximum heuristic satisfies the hypothesis with `c = J` (2.2 with `t = 1`): at a point
  with `q = (2, 1)` it gives `1/2 ≤ 2/3`.
- `w' = ŵ` satisfies it with `c = 1`, and the conclusion is then 3.1.

*Route.* From the hypothesis, `(w'ᵢf)²/pᵢ ≤ nᵢ c f²/S`, integrable by 2.3, so 1.2 applies to
`w'`. If `f = 0` almost everywhere both sides vanish. Otherwise `c ≥ 1`, since `1/S ≤ ∑ w'ᵢ²/qᵢ`
by 2.3's pointwise inequality. With `A'`, `Â`, `A` the first terms of 1.2 for `w'`, `ŵ`, `w`:
`A' ≤ c Â ≤ c A` by the hypothesis and 2.3. The second term for `w'` is at least `μ²/N` by
Cauchy–Schwarz, and for `w` at most `μ²/m` because `μᵢ ≥ 0`. So
`Var F_w' ≤ c A − μ²/N ≤ c (Var F_w + μ²/m) − μ²/N`.

### 3.5 The power heuristic with exponent two

Define `powerHeuristic a p β`. `variance_powerHeuristic_two_le`: in the setting of 3.4, the power
heuristic with exponent `2` for the coefficients `nᵢ` satisfies
`Var F_power ≤ c Var F_w + (c/m − 1/N) μ²` with `c = (1 + √J)/2` (Veach, Theorem 9.3, p. 274, with
the coefficient of 3.4).

*Needs:* §§2.1, 3.4.

**Checks.**
- `J = 1`: the power and balance heuristics are both `1`, `c = 1`, and the bound is 3.1.

*Route.* The power heuristic is admissible (where `f ≠ 0` some `qᵢ > 0`, and `qᵢ = 0` gives weight
`0`). With `qᵢ = nᵢpᵢ`, `∑ w'ᵢ²/qᵢ = ∑ qᵢ³/(∑ q²)² ≤ c/∑ q` by 2.1; apply 3.4.

### 3.6 The cutoff heuristic

`variance_cutoffHeuristic_le`: in the setting of 3.4 and for `0 ≤ t ≤ 1`, the cutoff heuristic
with threshold `t` for the coefficients `nᵢ` satisfies
`Var F_cut ≤ c Var F_w + (c/m − 1/N) μ²` with `c = 1 + t(J − 1)` (Veach, Theorem 9.3, p. 274, with
the coefficient of 3.4). For `t = 0` it is the balance heuristic and for `t = 1` the maximum
heuristic. The range `t ≤ 1` is where the heuristic is admissible: for `t > 1` no index with
`qᵢ > 0` is kept, so all weights vanish wherever `S > 0` and W1 fails wherever `f ≠ 0`.

*Needs:* §§2.2, 3.4.

**Checks.**
- `t ≥ 0` is needed: for `t = −1` every index is kept, the heuristic is the balance heuristic
  and `c = 0`. On `{a, b}` with counting measure, `p₁ = (9/10, 1/10)`, `p₂ = (1/10, 9/10)`,
  `n = (1, 1)`, `f = 1_a` and `w = ŵ` (so `μ₁ = 9/10`, `μ₂ = 1/10`), the left side is
  `9/100 + 9/100 = 9/50` and the right side `0 + (0 − 1/2) · 1 = −1/2`.

*Route.* For `t ≤ 1` the maximiser is kept, so where `S > 0` the kept weights sum to `1`, and an
index with `qᵢ = 0` gets `0`: the heuristic is admissible. Apply 2.2 and 3.4.

### Dependencies

§3.1 uses §§1.1, 1.2, 2.3; §3.2 uses §§1.2, 3.1; §3.3 uses §2.3; §3.4 uses §§1.1, 1.2, 2.3;
§3.5 uses §§2.1, 3.4; §3.6 uses §§2.2, 3.4.

## Layer 4: control variates and signed weights

### 4.1 The technique matrix

Define `techniqueMatrix ν n p`, the matrix `A` with `aᵢₖ = ∫ pᵢpₖ/S dν`, and
`contributionVector ν n p f`, the vector `b` with `bᵢ = ∫ f pᵢ/S dν`.
`exists_techniqueMatrix_mulVec_eq`: if every `nᵢ ≥ 1`, every `pᵢ` is integrable, `f` is
measurable and `f²/S` is integrable, then `Aβ = b` has a solution `β` (Kondapaneni et al.,
Appendix C, where the solution set is described; proved here).

- `A` is symmetric and positive semidefinite: `γᵀAγ = ∫ (∑ γₖpₖ)²/S dν`.

*Needs:* Mathlib `Matrix.isSymmetric_toEuclideanLin_iff`, `LinearMap.IsSymmetric.orthogonal_range`,
`Submodule.orthogonal_orthogonal`.

**Checks.**
- Two equal techniques `p₁ = p₂ = p`, `n = (1, 1)` and `f = 0` where `p = 0`: `S = 2p`, every
  `aᵢₖ = 1/2` and every `bᵢ = μ/2`, so `A` is singular and the solutions are the line
  `β₁ + β₂ = μ`.

*Route.* The entries are finite: `pᵢpₖ/S ≤ pₖ/nᵢ` and `|f pᵢ|/S ≤ (f²/S + pᵢ²/S)/2`. If `Aγ = 0`
then `∫ (∑ γₖpₖ)²/S dν = 0`, so `∑ γₖpₖ = 0` almost everywhere on `{S > 0}`, and every `pₖ`
vanishes on `{S = 0}`; hence `γᵀb = ∫ f (∑ γₖpₖ)/S dν = 0`. So `b` is orthogonal to the kernel of
the symmetric map `A` on `EuclideanSpace ℝ ι`, which is the orthogonal complement of its range;
the range is finite-dimensional, so it equals its double orthogonal complement and contains `b`.

### 4.2 Optimal weights

`variance_optimal_le`: in the setting of 1.2 with every `nᵢ ≥ 1`, let `Aβ = b`. Then
`F° = ∑ βᵢ + F̂(f − ∑ₖ βₖpₖ)`, where `F̂(g)` is the balance-heuristic estimator of `∫ g dν`,
satisfies `Var F° ≤ Var F_w`, signed weights included (Kondapaneni et al., Theorem 5.2 and
Appendix B, which prove that the weights (13) make the variance stationary; global minimality is
proved here).

- `F°` has mean `μ` (1.1 for `g = f − ∑ βₖpₖ` and `∫ pₖ dν = 1`). Where `f ≠ 0` it is the
  multi-sample estimator with the weights `wᵢ = βᵢpᵢ/f + ŵᵢ(1 − ∑ₖ βₖpₖ/f)` of Kondapaneni et al.,
  which can be negative.

*Needs:* §§1.1, 1.2, 2.3, 4.1.

**Checks.**
- One technique: `A = 1/n`, `b = μ/n`, `β = μ`, and `F°` is the plain importance sampling
  estimator, the only admissible one.
- The second Check of 3.1: `f = 6p₂ − 4p₁` gives `b = A(−4, 6)`, so `β = (−4, 6)`; then
  `f − ∑ βₖpₖ = 0` and `F° = 2 = μ` almost surely. Here `F°` is the estimator `F_w` of that Check.

*Route.* Write `Cᵢ = wᵢf/(nᵢpᵢ)`, so `F_w = ∑ᵢ ∑_{j<nᵢ} Cᵢ(Xᵢⱼ)` almost surely,
`∑ᵢ nᵢpᵢCᵢ = f` almost everywhere, and `Var F_w = ∑ nᵢ Var_{pᵢ}(Cᵢ)` by 1.2. With
`g = f − ∑ βₖpₖ` and `C°ᵢ = βᵢ/nᵢ + g/S`, `F° = ∑ᵢ ∑ⱼ C°ᵢ(Xᵢⱼ)` and `∑ nᵢpᵢC°ᵢ = f`; the balance
heuristic is admissible for `g` and `g²/S` is integrable (from `f²/S`, integrable by 2.3, and
`pₖ²/S ≤ pₖ/nₖ`), so 1.2 gives `Var F° = ∑ nᵢ Var_{pᵢ}(C°ᵢ)`. Put `Dᵢ = Cᵢ − C°ᵢ`, so
`∑ nᵢpᵢDᵢ = 0`. The constants `βᵢ/nᵢ` do not affect covariances, and `∫ g pᵢ/S dν = bᵢ − (Aβ)ᵢ = 0`,
so `∑ nᵢ Cov_{pᵢ}(C°ᵢ, Dᵢ) = ∫ (g/S) ∑ nᵢpᵢDᵢ dν = 0`. Hence
`Var F_w = Var F° + ∑ nᵢ Var_{pᵢ}(Dᵢ) ≥ Var F°`.

### 4.3 Mixture sampling with control variates

Define `mixtureEstimator c p β f X N`, the average over `N` points `Xⱼ` of the mixture density
`q_c = ∑ cₖpₖ` of `(f − ∑ βₖpₖ)/q_c` plus `∑ βₖ`.
`variance_mixtureEstimator_le`: for nonnegative `cₖ`, a component `i₀` with `c_{i₀} > 0` whose
density `p_{i₀}` is a probability density vanishing only where `f` does, pairwise independent
points of law `samplingLaw ν q_c`, measurable `f` and `f²/p_{i₀}` integrable, the coefficients
`β = μ e_{i₀}` give `Var ≤ σ²/(N c_{i₀})`, where `σ² = ∫ f²/p_{i₀} dν − μ²` is the variance of one
importance sample from `p_{i₀}` (Owen, Theorem 9.6, p. 30, after Owen and Zhou; He and Owen,
Theorem 1, p. 7, with the proof in §7.1, p. 20).

- Any `β` minimising the variance does at least as well, for every component at once: its
  variance is at most `σᵢ²/(N cᵢ)` for every component `i` that satisfies the hypotheses above.

*Needs:* Mathlib `IndepFun.variance_sum`, `variance_eq_sub`.

**Checks.**
- If `f ≥ 0`, `μ > 0` and `p_{i₀} = f/μ`, then `σ² = μ · μ − μ² = 0` and the estimator is exact.
- `N = 0`: both sides are `0`.

*Route.* With `g = f − μp_{i₀}`, the estimate minus `μ` is the average of `g/q_c(Xⱼ)`. On
`{q_c = 0} ⊆ {p_{i₀} = 0}` we have `g = f = 0` almost everywhere, so `g/q_c` has mean
`∫ g dν = μ − μ = 0` and variance `∫ g²/q_c dν`. Since `q_c ≥ c_{i₀}p_{i₀}` and `g = 0` almost
everywhere on `{p_{i₀} = 0}`, `∫ g²/q_c ≤ (1/c_{i₀}) ∫ g²/p_{i₀} = (1/c_{i₀})(∫ f²/p_{i₀} − μ²)`.
Pairwise independence divides by `N`.

### Dependencies

§4.1 uses Mathlib only; §4.2 uses §§1.1, 1.2, 2.3, 4.1; §4.3 uses Mathlib only.

## Scope and ownership

This roadmap owns the multi-sample and one-sample estimators of multiple importance sampling,
admissible weightings, the balance, power and cutoff heuristics, Veach's variance bounds with the
sign condition, equal allocation, the comparison principle of 3.4, the technique matrix and the
optimal signed weights, and mixture sampling with component control variates.

Already in the library: the single-proposal importance sampling estimate, its mean and variance
(`TauCeti.isEstimator`, `TauCeti.integral_isEstimator`, `TauCeti.variance_isEstimator`), which 1.3
relates to the multi-sample estimator; Mathlib's variances of sums, densities and inner product
spaces.

Left to other roadmaps: ImportanceSamplingAndVarianceReduction owns importance sampling with one
proposal, the optimal proposal, defensive mixtures (its 1.4, the case `β = 0` of the mixture
estimator with a component equal to the target), self-normalized importance sampling and control
variates with estimated coefficients (its 3.2). This roadmap does not depend on it.

Narrowings: the power heuristic is treated for the exponent `2` only, and 3.5 and 3.6 carry the
coefficient `c/m` (see 3.4). Not treated: the general-exponent constant of Veach's Theorem 9.3,
estimated control coefficients, choices of the mixture weights, stratified mixture sampling, and
the light-transport algorithms that use these estimators.

Prior formalization: no Lean development of multiple importance sampling or of the balance
heuristic is known; the closest is Tau Ceti's single-proposal importance sampling above.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/HasLaw.lean`: `ProbabilityTheory.HasLaw`, `HasLaw.integral_comp` (the mean
  of `f ∘ X` is the integral of `f` against the law, for `f` a.e. strongly measurable).
- `Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean`:
  `integral_withDensity_eq_integral_toReal_smul` (for a measurable density, finite a.e.).
- `Mathlib/Probability/Moments/Variance.lean`: `variance_eq_sub` (probability measure, `L²`),
  `IndepFun.variance_sum` (pairwise independent `L²` summands).
- `Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`: `Measure.rnDeriv_withDensity`
  (σ-finite `ν`, measurable density).
  `Mathlib/MeasureTheory/Measure/Decomposition/RadonNikodym.lean`: `Measure.inv_rnDeriv`
  (σ-finite measures, `μ ≪ ν`).
- `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`: `Finset.sq_sum_div_le_sum_sq_div`
  (positive denominators). `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`:
  `Finset.sum_filter_add_sum_filter_not`.
- `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`: `integral_mono_ae`.
- `Mathlib/Analysis/Matrix/Hermitian.lean`: `Matrix.isSymmetric_toEuclideanLin_iff`.
  `Mathlib/Analysis/InnerProductSpace/Symmetric.lean`: `LinearMap.IsSymmetric.orthogonal_range`.
  `Mathlib/Analysis/InnerProductSpace/Projection/Submodule.lean`: `Submodule.orthogonal_orthogonal`
  (for a subspace with an orthogonal projection, which every finite-dimensional one has).
- `Real.sqrt`, `Measure.map`, `Measure.withDensity`, `Matrix.mulVec`.

### From Tau Ceti

- `TauCeti/Probability/ImportanceSampling/Basic.lean`: `TauCeti.isWeight` (`(p.rnDeriv q x).toReal`)
  and `TauCeti.isEstimator` (the average of `f(Xᵢ) · isWeight p q (Xᵢ)` over `i < n`), used in 1.3.

## References

- Eric Veach, *Robust Monte Carlo Methods for Light Transport Simulation*, PhD thesis, Stanford
  University, 1997, https://graphics.stanford.edu/papers/veach_thesis/thesis.pdf: §9.2,
  pp. 259–276 (Lemma 9.1, Theorems 9.2, 9.3, 9.4, (9.4), (9.12)–(9.16), (9.27)) and Appendix 9.A,
  pp. 288–295 (proofs and Theorem 9.5).
- Art B. Owen, *Monte Carlo theory, methods and examples*, chapter 9 (Importance sampling), chapter
  file `Ch-var-is.pdf` at https://artowen.su.domains/mc/: §9.11, pp. 27–31 (Theorems 9.6 and 9.7,
  (9.25)), §9.12, pp. 31–32 (Theorem 9.8).
- Hera Y. He and Art B. Owen, *Optimal mixture weights in multiple importance sampling*,
  arXiv:1411.3954v1 (2014): Theorem 1, p. 7, its proof in §7.1, p. 20, and (12), p. 9.
- Ivo Kondapaneni, Petr Vévoda, Pascal Grittmann, Tomáš Skřivan, Philipp Slusallek and Jaroslav
  Křivánek, *Optimal multiple importance sampling*, ACM Trans. Graph. 38(4), Article 37 (2019),
  author copy at https://cgg.mff.cuni.cz/~ivo/papers/2019-optmis/: §4.2, Theorem 5.2 with (13),
  Appendices B and C.
- Art B. Owen and Yi Zhou, *Safe and effective importance sampling*, J. Amer. Statist. Assoc. 95
  (2000), 135–143, cited through Owen, Theorem 9.6, and He and Owen.
