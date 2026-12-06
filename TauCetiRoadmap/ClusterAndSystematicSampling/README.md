# Roadmap: cluster and systematic sampling

**Summary.** A finite population is split into clusters. One-stage cluster sampling draws a simple
random sample of clusters and observes every unit in them; systematic sampling of `N = nk` units
in a fixed order takes a random start `i < k` and the units `i, i + k, …, i + (n − 1)k`, which is
the choice of one of `k` clusters. Textbooks state the precision of these designs through the
intracluster correlation `ρ` and often only "for large `N`". This roadmap states only exact
results, for every finite population and sample size its hypotheses allow. Population variances
`S²` divide by the number of units minus one, means by the number of units; cluster sizes may
differ in the definitions, and the theorems say when they must be equal.

The headline theorems are these.

- *Intracluster correlation.* For `N` clusters of `M` units each,
  `M · (between-cluster sum of squares) = (1 + (M − 1)ρ) · (total sum of squares)`; for `M ≥ 2`,
  `−1/(M − 1) ≤ ρ ≤ 1`, with the lower value exactly when the population is not constant and all
  cluster means agree, the upper value exactly when it is not constant and every cluster is
  constant. With unequal sizes the same formula is no longer a correlation and can exceed `1`.
- *Exact design effect.* For `1 ≤ n < N` clusters drawn and a population that is not constant,
  the variance of the cluster-sample mean divided by that of the mean of a simple random sample
  of `nM` units is `(NM − 1)/(M(N − 1)) · (1 + (M − 1)ρ)`, in place of the textbook
  `1 + (M − 1)ρ`; cluster sampling wins exactly when `ρ < −1/(NM − 1)`.
- *Systematic sampling.* For `N = nk`, the systematic sample mean is unbiased with variance
  `((N − 1)/(Nn))(1 + (n − 1)ρ_w) S²`, `ρ_w` the intracluster correlation of the `k` possible
  samples; it beats simple random sampling of `n` units exactly when `ρ_w < −1/(N − 1)` (for a
  population that is not constant), and it beats stratified sampling with one unit per row
  exactly when a correlation `ρ_wst` of deviations from the row means is negative (when the rows
  are not all constant).
- *Linear trend.* For `y = a + b u` on `N = nk` units with `n, k ≥ 1`, the variances of the
  simple random, systematic and stratified sample means are exactly `(k − 1)(nk + 1)b²/12`,
  `(k² − 1)b²/12` and `(k² − 1)b²/(12n)`.
- *No variance estimate.* For `n ≥ 1` and `k ≥ 2`, no function of one systematic sample is
  unbiased for the variance of the systematic sample mean for every population.
- *Random order.* A population put in a uniformly random order and then sampled systematically
  gives exactly a simple random sample.

The roadmap builds on MathematicalStatisticsFoundations 9.5 (the design of simple random
sampling), on GaussianLinearModels 4.1 (group means and the within/between sums of squares) and
on RatioAndRegressionEstimators (population and sample means and covariances, the covariance of
sample means and the unbiased sample covariance). Layer 1 is about the population alone. Layer 2
treats one-stage cluster sampling of clusters of equal size. Layer 3 gives the moments of
stratified simple random sampling. Layer 4 treats systematic sampling.

## Conventions

- The population is a finite type `U` with `N_U = Fintype.card U` units and `y : U → ℝ`. A map
  `c : U → κ` to a finite type `κ` (with decidable equality) assigns each unit to a cluster, or a
  stratum; `N = Fintype.card κ` is the number of clusters. Clusters may be empty and of different
  sizes; "clusters all of size `M`" is the hypothesis `∀ a, clusterSize c a = M`, and then
  `N_U = NM`.
- Copied from RatioAndRegressionEstimators (byte for byte, in this roadmap's namespace):
  `popMean y = N_U⁻¹ ∑ᵢ yᵢ = Ȳ`; `popCov y x = (N_U − 1)⁻¹ ∑ᵢ (yᵢ − Ȳ)(xᵢ − X̄)` with `N_U − 1` in
  `ℝ`, and `S² = popCov y y`; `sampleMean y s = |s|⁻¹ ∑_{i ∈ s} yᵢ`; `sampleCov y x s` with
  divisor `|s| − 1` in `ℝ`. They apply to any finite type: on `κ` they give means and variances
  over clusters. With Lean's `0⁻¹ = 0`, `popCov` is `0` on a type with at most one element.
- Copied from GaussianLinearModels 4.1 (byte for byte): `groupMean c y a = ȳ_a`, the mean of the
  `yᵢ` with `c i = a` (`0` for an empty cluster); `withinSS c y = ∑ᵢ (yᵢ − ȳ_{c i})²`;
  `betweenSS c y = ∑ᵢ (ȳ_{c i} − Ȳ)²`.
- Defined here: `clusterSize c a = M_a`, the number of units in cluster `a`;
  `clusterTotal c y a = ∑_{c i = a} yᵢ`; `clusterVar c y a = S_a²`, the variance of cluster `a`
  with divisor `M_a − 1` in `ℝ`; `clusterSample c t`, the units of the clusters in `t`; and
  `intraclusterCorr c y = ρ`, the mean of `(yᵢ − Ȳ)(yⱼ − Ȳ)` over the ordered pairs `i ≠ j` in a
  common cluster, divided by `N_U⁻¹ ∑ᵢ (yᵢ − Ȳ)²`. Lean reads `ρ = 0` when there is no such pair
  (every cluster of size at most `1`, where `ρ` is undefined) and when `y` is constant. This is
  the textbook definition for clusters of equal size, which every theorem using `ρ` assumes;
  with unequal sizes pairs in large clusters weigh more and `ρ` can exceed `1` (Check of 1.2).
- Mean squares in the textbook notation: `S_b² = popCov (groupMean c y) (groupMean c y)` (over
  the `N` clusters, divisor `N − 1`) and `S_w² = popMean (clusterVar c y)`; the total sum of
  squares is `TSS = ∑ᵢ (yᵢ − Ȳ)² = (N_U − 1) S²`.
- Designs are measures on finsets with measurable singletons. Simple random sampling of size `n`
  is `uniformOn {s | s.card = n}` (MathematicalStatisticsFoundations 9.5), on `Finset U` for
  units and on `Finset κ` for clusters; for `n` above the size of the type it is the zero
  measure. The cluster-sample mean is `sampleMean y (clusterSample c t)`. `E`, `Var` and `Cov`
  are Mathlib's integral, `variance` and `covariance`.
- *Decomposition (D).* `TSS = betweenSS c y + withinSS c y` for every `c`. GaussianLinearModels
  4.1 states this in prose; the proof: write `yᵢ − Ȳ = (yᵢ − ȳ_{c i}) + (ȳ_{c i} − Ȳ)`; the cross
  term is `∑_a (ȳ_a − Ȳ) ∑_{c i = a} (yᵢ − ȳ_a) = 0` (Mathlib `Finset.sum_fiberwise`), since the
  deviations within a nonempty cluster sum to `0` and an empty cluster contributes nothing.
- *Averages (A).* For a finset `F` of finsets, integrals against `uniformOn (F : Set _)` are
  averages over `F` (Tau Ceti `Finset.integral_uniformOn_finset`), every function is integrable
  (`Finset.integrable_uniformOn_finset`), and for nonempty `F` the measure is a probability
  measure, so `Var X = E[X²] − (E X)²` (`variance_eq_sub`) and `Var X = E[(X − E X)²]`.
  `{s | s.card = n}` is `univ.powersetCard n` (`Finset.mem_powersetCard`).
- *Unbiasedness of the sample mean (U).* For `1 ≤ n ≤ N_U`, `E ȳ = Ȳ` under simple random
  sampling of `n` units: a unit lies in `C(N_U − 1, n − 1)` of the `C(N_U, n)` samples. This is
  written out in RatioAndRegressionEstimators, Conventions, and stated in prose in
  MathematicalStatisticsFoundations 9.5; it is used on `U`, on `κ` and on a stratum.
- Systematic sampling (Layer 4): the population is `Fin (n * k)`; unit `u = i + k j` (Mathlib's
  `finProdFinEquiv` of `(j, i)`) has row `sysRow u = j < n` and column `sysColumn u = i < k`,
  both zero-based. `systematicSample n k i` is column `i`, and `systematicDesign n k` is uniform
  on the set of columns. The population size is `N = nk` by construction: populations with
  `N ≠ nk` are not treated (see Scope).

## Layer 1: the intracluster correlation

### 1.1 Between-cluster sum of squares and `ρ`

`mul_betweenSS_eq_intraclusterCorr`: for clusters all of size `M`,
1. `M · betweenSS = (1 + (M − 1)ρ) · TSS`;
2. `(M − 1)ρ · TSS = (M − 1) · betweenSS − withinSS`;
3. `M²(N − 1) S_b² = (NM − 1)(1 + (M − 1)ρ) S²`.

No other hypothesis is needed: at `M = 1` each cluster is one unit, `betweenSS = TSS`,
`withinSS = 0`, and `(M − 1)ρ = 0`.

Route (proved here). If `M = 0` there are no units and every term is `0`. Let `M ≥ 1` and
`dᵢ = yᵢ − Ȳ`. In cluster `a`, `∑_{c i = a} dᵢ = M(ȳ_a − Ȳ)`, so
`∑_a (∑_{c i = a} dᵢ)² = M² ∑_a (ȳ_a − Ȳ)² = M · betweenSS` (each cluster contributes `M` equal
terms to `betweenSS`; the grand mean there is `Ȳ`). Expanding each square,
`∑_a (∑_{c i = a} dᵢ)² = TSS + P` with `P` the sum of `dᵢdⱼ` over ordered pairs `i ≠ j` in a
common cluster. There are `NM(M − 1)` such pairs, so for `M ≥ 2` and `TSS ≠ 0` the definition
gives `ρ = (P/(NM(M − 1)))/(TSS/(NM)) = P/((M − 1) TSS)`, that is `P = (M − 1)ρ · TSS`; if
`TSS = 0`, `y` is constant, `betweenSS = 0` and both sides of 1 are `0`; if `M = 1`, `P = 0`
and `(M − 1)ρ = 0`. This proves 1. Part 2 is 1 minus (D). For 3: the cluster means average to
`Ȳ` (equal sizes), so `M(N − 1) S_b² = betweenSS` when `N ≥ 2`, and both are `0` when `N = 1`;
likewise `(NM − 1) S² = TSS`. Multiply 1 by `M`. ([SH9], pp. 5–6, derives 3 for `M ≥ 2` and
`S² > 0`.)

*Needs:* (D); Mathlib `Finset.sum_fiberwise`.

**Checks.**
- `N = 4` clusters of `M = 3`, `y = (1, 4, 2 | 3, 3, 8 | 0, 5, 1 | 7, 2, 2)`: `Ȳ = 19/6`,
  `betweenSS = 41/3`, `withinSS = 52`, `TSS = 197/3`, `S² = 197/33`, `S_b² = 41/27` and
  `ρ = −37/197`; then `M · betweenSS = 41 = (1 − 74/197) · 197/3`.

### 1.2 The range of `ρ`

`intraclusterCorr_mem_Icc`: for clusters all of size `M ≥ 2`,
1. `−1/(M − 1) ≤ ρ ≤ 1`;
2. `ρ = −1/(M − 1)` if and only if `y` is not constant and all cluster means are equal;
3. `ρ = 1` if and only if `y` is not constant and `y` is constant on every cluster.

Route (proved here). If `y` is constant, `ρ = 0` (Lean) lies strictly between the bounds and
both conditions fail. Otherwise `TSS > 0`. Lower bound: `betweenSS ≥ 0`, so 1.1 part 1 gives
`1 + (M − 1)ρ ≥ 0`, with equality if and only if `betweenSS = 0`, that is every cluster mean
equals `Ȳ`; since the cluster means average to `Ȳ`, this holds exactly when they are all equal.
Upper bound: with `P` as in 1.1, within each cluster
`M ∑_{c i = a} dᵢ² − (∑_{c i = a} dᵢ)² = ½ ∑_{c i = c j = a} (dᵢ − dⱼ)² ≥ 0` (expand the right
side; this is the Cauchy–Schwarz inequality `Finset.sum_mul_sq_le_sq_mul_sq` with its equality
case). Summing over clusters, `TSS + P ≤ M · TSS`, so `P ≤ (M − 1) TSS` and `ρ ≤ 1`, with
equality exactly when `dᵢ = dⱼ`, i.e. `yᵢ = yⱼ`, whenever `c i = c j`. ([SH9], p. 6, states
`−1/(M − 1) ≤ ρ ≤ 1`.)

*Needs:* 1.1; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

**Checks.**
- Equal sizes are needed for `ρ ≤ 1`: with clusters `{1, 2}, {3}, {4}, {5}, {6}` and
  `y = (2, 2, −1, −1, −1, −1)`, `Ȳ = 0`, the pair sum is `8` over `2` pairs and
  `TSS/N_U = 12/6`, so `ρ = 4/2 = 2`.
- Attaining the lower bound: two clusters `{1, 3}`, `{2, 4}` of a population `y = (0, 1, 1, 0)`
  have equal means `1/2`, and `ρ = −1`.

### Examples

For `y ∈ {0, 1}` with cluster proportions `P_a`, `P = Ȳ` and `Q = 1 − P`, `0 < P < 1`,
`M ≥ 2`: `withinSS = M ∑_a P_a(1 − P_a)` and `TSS = NM P Q`, so 1.1 part 2 and (D) give
`ρ = 1 − M ∑_a P_a(1 − P_a)/((M − 1) N P Q)` ([SH9], pp. 9–10).

### Dependencies

GaussianLinearModels 4.1 (definitions; (D)); RatioAndRegressionEstimators (definitions);
Mathlib.

## Layer 2: one-stage cluster sampling

### 2.1 The cluster-sample mean

`moments_clusterSampleMean`: for clusters all of size `M` and `1 ≤ n ≤ N`, under simple random
sampling of `n` clusters,
1. on every sample `t` of `n` clusters, `sampleMean y (clusterSample c t)` is the mean of the
   chosen cluster means;
2. its expectation is `Ȳ`;
3. its variance is `(1 − n/N)/n · S_b²`;
4. its variance is `(1 − n/N)/n · (NM − 1)/(M²(N − 1)) · (1 + (M − 1)ρ) S²`.

Route (proved here). 1: the chosen clusters are disjoint, so `clusterSample c t` has `nM` units
with sum `∑_{a ∈ t} M ȳ_a`; divide by `nM` (if `M = 0` both sides are `0`). By 1 the estimator
equals `sampleMean (groupMean c y)` on every sample of the design, so its moments are those of
the sample mean of the `N` cluster means. 2: (U) on `κ`, and the cluster means average to `Ȳ`.
3: RatioAndRegressionEstimators 1.1 on `κ` with both variables the cluster means, and
`covariance_self`. 4: insert 1.1 part 3, divided by `M²(N − 1)` (if `N = 1` then `n = 1` and
the factor `1 − n/N` is `0`; if `M = 0` both sides are `0`). ([SH9], p. 4 for 2 and 3, p. 6
for 4.)

*Needs:* 1.1; (U); RatioAndRegressionEstimators 1.1; Mathlib `covariance_self`.

**Checks.**
- In the example of 1.1 with `n = 2`: over the `6` pairs of clusters the variance is
  `41/108 = (1/2)/2 · 41/27`.
- `1 ≤ n` is needed in 2: for clusters `{1, 2}`, `{3, 4}` of `y = (1, 2, 3, 4)` and `n = 0`, the
  only sample is empty, its mean is `0` and `Ȳ = 5/2`.

### 2.2 The exact design effect

`designEffect_clusterSampling`: for clusters all of size `M`, `1 ≤ n < N`, and `y` not constant,
let `deff` be the variance of the cluster-sample mean divided by the variance of the mean of a
simple random sample of `nM` units. Then
1. `deff = (NM − 1)/(M(N − 1)) · (1 + (M − 1)ρ)`;
2. `deff ≤ (NM − 1)/(N − 1)`;
3. `deff < 1` if and only if `ρ < −1/(NM − 1)`.

The textbook statement "for large `N`, the efficiency is `1/(1 + (M − 1)ρ)`" ([SH9], p. 7)
drops the factor `(NM − 1)/(M(N − 1))`, which exceeds `1` for `M ≥ 2` and tends to `1` as `N`
grows; and "cluster sampling is more efficient when `ρ < 0`" becomes 3. By 2, the loss is at
most the factor `(NM − 1)/(N − 1) = M + (M − 1)/(N − 1)`, attained when `M ≥ 2` and every
cluster is constant.

Route (proved here). `y` not constant forces `N_U = NM ≥ 2`, so `M ≥ 1`, and `N ≥ 2`. By
RatioAndRegressionEstimators 1.1 on `U` (with `covariance_self`), the simple random sample of
`nM ≤ NM` units has variance `(1 − n/N)/(nM) · S²`, which is positive since `n < N` and
`S² > 0`. Divide 2.1 part 4 by it: 1. For 2: if `M = 1`, `deff = 1 = (N − 1)/(N − 1)`; if
`M ≥ 2`, use `ρ ≤ 1` (1.2). For 3: `deff < 1` means
`(NM − 1)(M − 1)ρ < M(N − 1) − (NM − 1) = 1 − M`; for `M ≥ 2` divide by `(NM − 1)(M − 1)`; for
`M = 1` both sides of 3 are false (`deff = 1`, `ρ = 0`).

*Needs:* 1.2, 2.1; RatioAndRegressionEstimators 1.1; Mathlib `covariance_self`.

**Checks.**
- In the example of 1.1 with `n = 2`: the simple random sample of `6` of the `12` units has
  variance `197/396`, and `deff = (41/108)/(197/396) = 451/591 = (11/9)(123/197)`.
- `M = 1`: `deff = 1` for every `y` that is not constant.

### Examples

- For clusters all of size `M` and `2 ≤ n ≤ N`, let `s_w²` be the mean of the variances of the
  chosen clusters and `s_b²` the sample variance of the chosen cluster means. By (U) on `κ`,
  `E s_w² = S_w²`; by RatioAndRegressionEstimators 1.2 on `κ`, `E s_b² = S_b²`. Since
  `N(M − 1) S_w² = withinSS` (Lean's `S_a² = 0` when `M = 1`) and `M(N − 1) S_b² = betweenSS`,
  (D) shows that `(N(M − 1) s_w² + M(N − 1) s_b²)/(NM − 1)` has expectation `S²`, and by 2.1
  part 3 `(1 − n/N)/n · s_b²` has expectation the variance of the cluster-sample mean ([SH9],
  pp. 7–8). In the example of 1.1 with `n = 2` the first estimator averages to `197/33` over the
  `6` samples.
- Clusters of any sizes `M_a`, `1 ≤ n ≤ N`: by (U) on `κ`, the mean of the chosen cluster means has
  expectation the average `m̄` of the `N` cluster means, and for `N ≥ 2` and `N_U ≥ 1`
  `m̄ − Ȳ = −((N − 1)/N_U) S_MY`, with `S_MY` the population covariance, over the clusters, of
  the sizes and the means; this follows from `N_U Ȳ = ∑_a M_a ȳ_a` ([SH9], pp. 12–13). For
  clusters of sizes `1` and `3` with `y = (5 | 1, 1, 1)`: `m̄ = 3`, `Ȳ = 2`,
  `S_MY = (1 − 2)(5 − 3) + (3 − 2)(1 − 3) = −4`, and `−((2 − 1)/4)(−4) = 1 = m̄ − Ȳ`.
- The weighted estimator `(N/N_U) ∑_{a ∈ t} T_a / n` of [SH9], p. 13, is the sample mean of the
  values `N T_a/N_U` over the chosen clusters; its unbiasedness and variance are (U) and
  RatioAndRegressionEstimators 1.1 on `κ`, with no new statement.

### Dependencies

Layer 1; RatioAndRegressionEstimators (definitions, 1.1; 1.2 in Examples);
MathematicalStatisticsFoundations 9.5 (design); Mathlib; Tau Ceti.

## Layer 3: stratified simple random sampling

### 3.1 Moments of the stratified mean

With strata the fibres of `c`, `stratifiedDesign c m` is uniform on the sets of units that meet
each stratum `a` in exactly `m a` units, and `stratifiedMean c y s = ∑_a (M_a/N_U) ȳ_a(s)` with
`ȳ_a(s)` the mean of the sampled units of stratum `a`.

`moments_stratifiedMean`: if `1 ≤ m a ≤ M_a` for every stratum,
1. `E[stratifiedMean] = Ȳ`;
2. `Var[stratifiedMean] = ∑_a (M_a/N_U)² · (1 − m_a/M_a)/m_a · S_a²`;
3. if every `m a ≥ 2`, the same sum with each `S_a²` replaced by the sample variance of the units
   drawn in stratum `a` has expectation `Var[stratifiedMean]`.

Route (proved here). Write `U_a` for stratum `a`. The map `s ↦ (s ∩ U_a)_a` is a bijection from
the support of the design to the product of the sets `powersetCard (m a) U_a`, with inverse the
union (the strata are disjoint), so the support has `∏_a C(M_a, m_a)` elements (Mathlib
`Fintype.card_piFinset`). For a fixed `a` and `A ⊆ U_a` with `|A| = m_a`, the number of supported
`s` with `s ∩ U_a = A` is `∏_{b ≠ a} C(M_b, m_b)`, and for `a ≠ b` the number with `s ∩ U_a = A`,
`s ∩ U_b = B` is `∏_{e ≠ a, b} C(M_e, m_e)`. Hence a function of `s ∩ U_a` has the law it has
under simple random sampling of `m_a` units of the population `U_a` (the subtype of stratum
`a`), and for `a ≠ b`, `E[g(s ∩ U_a) h(s ∩ U_b)] = E g · E h`. On `U_a`, `popMean` of `y` is
the stratum mean `Ȳ_a = groupMean c y a` and `popCov y y` is `S_a²`. By (U) on `U_a`,
`E ȳ_a(s) = Ȳ_a`, and `∑_a (M_a/N_U) Ȳ_a = Ȳ`: 1. With `W_a = M_a/N_U`, expand
`(stratifiedMean − Ȳ)² = ∑_{a, b} W_a W_b (ȳ_a(s) − Ȳ_a)(ȳ_b(s) − Ȳ_b)`; the terms `a ≠ b`
have expectation `0` by the product rule, and the terms
`a = b` are the variances given by RatioAndRegressionEstimators 1.1 on `U_a`: 2. Part 3 is
RatioAndRegressionEstimators 1.2 on each `U_a`. ([SH4], pp. 4–6, where the strata are sampled
independently.)

*Needs:* (A); (U); RatioAndRegressionEstimators 1.1, 1.2; Mathlib `Fintype.card_piFinset`,
`variance_eq_sub`.

**Checks.**
- Strata of sizes `3, 1, 4` with `m = (2, 1, 3)`: the support has `3 · 1 · 4 = 12` sets, and for
  `y = (0, 3, 6 | 5 | 1, 1, 1, 9)`, `S_1² = 9`, `S_2² = 0`, `S_3² = 16`, the variance is
  `(3/8)²(1/3)(1/2)·9 + (4/8)²(1/4)(1/3)·16 = 27/128 + 1/3 = 209/384`.
- `1 ≤ m a` is needed in 1: for two strata of one unit each, `y = (1, 3)` and `m = (1, 0)`,
  every sample gives `(1/2)·1 + (1/2)·0 = 1/2`, while `Ȳ = 2`.

### Dependencies

Layer 2 (definitions); RatioAndRegressionEstimators 1.1, 1.2; Mathlib; Tau Ceti.

## Layer 4: systematic sampling

The `k` columns are the clusters of the map `sysColumn` and the `n` rows the strata of `sysRow`;
each column has `n` units and each row `k`. `S²_wsy = popMean (clusterVar sysColumn y)` is the
mean within-column variance, `ρ_w = intraclusterCorr sysColumn y`,
`S²_wst = popMean (clusterVar sysRow y)` the mean row variance, and `ρ_wst` the intracluster
correlation, over the columns, of the deviations `zᵤ = yᵤ − ȳ_{sysRow u}` from the row means.
The stratified design of this layer is `stratifiedDesign sysRow (fun _ ↦ 1)`: one unit from each
row.

### 4.1 Moments of the systematic sample mean

`moments_systematic`: with `N = nk`,
1. `E[ȳ_sy] = Ȳ`;
2. `Var[ȳ_sy] = ((N − 1)/N) S² − ((n − 1)/n) S²_wsy`;
3. `Var[ȳ_sy] = ((N − 1)/(Nn)) (1 + (n − 1)ρ_w) S²`;
4. for `n, k ≥ 1`, the variance of the mean of a simple random sample of `n` units exceeds
   `Var[ȳ_sy]` by exactly `((n − 1)/n)(S²_wsy − S²)`;
5. for `n, k ≥ 1` and `y` not constant, `Var[ȳ_sy]` is the smaller of the two if and only if
   `ρ_w < −1/(N − 1)`.

Parts 1–3 need no hypothesis: if `n = 0` or `k = 0` there are no units and both sides are `0`.

Route (proved here). Let `n, k ≥ 1`. The columns are `k` distinct sets of `n` units, so by (A)
the design averages over the starts `i < k`, exactly as simple random sampling of one of the `k`
clusters of `sysColumn` followed by `clusterSample`. So 2.1 with `k` clusters of size `n` and one
cluster drawn gives 1 and `Var = (1 − 1/k) S_b²`, which 2.1 part 4 turns into
`(1 − 1/k)(nk − 1)/(n²(k − 1)) (1 + (n − 1)ρ_w) S² = ((N − 1)/(Nn))(1 + (n − 1)ρ_w) S²` for
`k ≥ 2`; for `k = 1` the variance is `0`, and so is the right side, because 1.1 part 1 with one
cluster (`betweenSS = 0`) gives `(1 + (n − 1)ρ_w) TSS = 0`: 3. For 2: `Var = (1/k) ∑_i (ȳ_i − Ȳ)² =
betweenSS/N` and by (D) `betweenSS = TSS − withinSS = (N − 1) S² − k(n − 1) S²_wsy`. 4: by
RatioAndRegressionEstimators 1.1 the simple random sample has variance
`(1 − n/N)/n · S² = ((k − 1)/N) S²`; subtract 2 and use `(N − k)/N = (n − 1)/n`. 5: by 3 and the
same formula the difference is `(n − 1) S²/(Nn) · (−1 − (N − 1)ρ_w)`; for `n ≥ 2` it is positive
exactly when `ρ_w < −1/(N − 1)` (`S² > 0`); for `n = 1` both designs coincide, the difference
is `0`, and `ρ_w = 0 > −1/(N − 1)`. ([SH11], pp. 3–6.)

*Needs:* 2.1, 1.1; (A); (D); RatioAndRegressionEstimators 1.1.

**Checks.**
- `n = k = 2`, `y = (0, 1, 1, 0)` (columns `{0, 2}`, `{1, 3}`): both column means are `1/2`,
  `Var[ȳ_sy] = 0`, `ρ_w = −1`, and the simple random sample of `2` has variance
  `(1/2)/2 · 1/3 = 1/12`; `−1 < −1/3`.
- By 1.2, `ρ_w ≥ −1/(n − 1)`, and the example attains it; `ρ_w` can lie below
  `−1/(N − 1)` (here `−1 < −1/3`).

### 4.2 Systematic against stratified sampling

`systematic_vs_stratified`: for `n, k ≥ 1`,
1. `Var[ȳ_sy] = ((N − n)/(Nn)) S²_wst (1 + (n − 1)ρ_wst)`;
2. `Var[ȳ_sy] − Var[ȳ_st] = ((N − n)/(Nn)) (n − 1) ρ_wst S²_wst`, with `ȳ_st` the stratified
   mean under one unit per row;
3. if `S²_wst > 0`, `Var[ȳ_sy] < Var[ȳ_st]` if and only if `ρ_wst < 0`.

Route (proved here). The rows have `k` units each, so `Ȳ` is the mean of the row means and
`ȳ_i − Ȳ = (1/n) ∑_j z_{(j, i)}` for column `i`. Hence
`Var[ȳ_sy] = (1/(n²k)) ∑_i (∑_j z_{(j, i)})² = (1/(n²k)) (∑ z² + P_z)` (by (A)), `P_z` the
within-column pair sum of `z`. The mean of `z` is `0` and `∑ z² = ∑_j (k − 1) S_j² =
n(k − 1) S²_wst`. As in 1.1, `P_z = (n − 1)ρ_wst ∑ z²` (if `∑ z² = 0` then `z = 0`; if `n = 1`
there are no pairs). So `Var[ȳ_sy] = (n(k − 1)/(n²k)) S²_wst (1 + (n − 1)ρ_wst)` and
`n(k − 1)/(n²k) = (N − n)/(Nn)`: 1. By 3.1 with `m = 1`,
`Var[ȳ_st] = ∑_j (1/n)² (1 − 1/k) S_j² = ((N − n)/(Nn)) S²_wst`: 2. For 3, `S²_wst > 0` forces
`k ≥ 2`, so `(N − n)/(Nn) > 0`; if `n = 1` both sides are false (`P_z = 0`, so `ρ_wst = 0`).
([SH11], pp. 6–8; the denominator of `ρ_wst` printed there as `(N − 1)(n − 1) S²_wst` is
`(N − n)(n − 1) S²_wst` by its definition.)

*Needs:* 3.1; (A).

**Checks.**
- `n = k = 2`, `y = (0, 1, 1, 0)`: the rows `{0, 1}`, `{2, 3}` have variances `1/2` each, so
  `S²_wst = 1/2`; `z = (−1/2, 1/2, 1/2, −1/2)` gives `ρ_wst = −1`, and
  `Var[ȳ_st] = (2/8)(1/2) = 1/8 > 0 = Var[ȳ_sy]`.

### 4.3 Populations with a linear trend

`variance_linearTrend`: for `y_u = a + b u` on `Fin (n * k)` with `n, k ≥ 1`,
1. simple random sampling of `n` units: `Var = (k − 1)(nk + 1) b²/12`;
2. systematic sampling: `Var = (k² − 1) b²/12`;
3. stratified sampling with one unit per row: `Var = (k² − 1) b²/(12n)`.

So `Var_st ≤ Var_sy ≤ Var_SRS`, and all three agree when `n = 1`. The ratio
`1/n : 1 : n` of [SH11], p. 11, holds only in the limit `k → ∞`: exactly,
`Var_SRS/Var_sy = (nk + 1)/(k + 1)` for `k ≥ 2` and `b ≠ 0`.

Route (proved here). Use `∑_{i < m} (i − (m − 1)/2)² = m(m² − 1)/12`, from the sums of `i` and
`i²` over `i < m`. 1: `S² = b² N(N + 1)/12` (the case `m = N`, divided by `N − 1`, `N ≥ 2`; for
`N = 1`, `k = 1` and both sides are `0`), and RatioAndRegressionEstimators 1.1 gives
`((k − 1)/N) S²`. 2: column `i` has mean `a + b(i + k(n − 1)/2)` and `Ȳ = a + b(N − 1)/2`, so
`ȳ_i − Ȳ = b(i − (k − 1)/2)`; average the squares over `i < k` (4.1, (A)). 3: row `j` holds
`a + b(kj + i)`, `i < k`, with variance `S_j² = b² k(k + 1)/12` (for `k ≥ 2`; `0` for `k = 1`),
and 3.1 with `m = 1` gives `((k − 1)/(nk)) · b² k(k + 1)/12`. ([SH11], pp. 9–11, with units
numbered from `1`; the shift changes only `a`.)

*Needs:* 3.1, 4.1; (A); RatioAndRegressionEstimators 1.1.

**Checks.**
- `(n, k) = (3, 4)`, `a = 2`, `b = 3`: `117/4`, `45/4`, `15/4`; `(n, k) = (5, 2)`: `33/4`,
  `9/4`, `9/20`.
- `n ≥ 1` is needed in 1: for `n = 0` the simple random sample is empty and its variance is `0`,
  while `(k − 1) b²/12 ≠ 0` for `k ≥ 2`, `b ≠ 0`.

### 4.4 No unbiased variance estimator from one systematic sample

`not_exists_unbiased_variance_systematic`: for `n ≥ 1` and `k ≥ 2` there is no
`v : Finset (Fin (n * k)) → (Fin (n * k) → ℝ) → ℝ` such that `v s y` depends only on `s` and the
values of `y` on `s`, and `E[v(·, y)] = Var[ȳ_sy]` for every `y`.

[SH11], p. 12, says that the variance "cannot be estimated in principle" because there is only
one cluster; this target is that statement made precise.

Route (proved here). Suppose such a `v`. For `t, u ∈ ℝ` let `y^{t,u}` be `t` on column `0`, `u`
on column `1` and `0` elsewhere. The design gives mass `1/k` to each column `C_i` (`n ≥ 1`), so
`E v(·, y^{t,u}) = (1/k) ∑_i v(C_i, y^{t,u})`, and by locality `v(C_0, y^{t,u})` depends only on
`t`, `v(C_1, y^{t,u})` only on `u`, and `v(C_i, y^{t,u})` for `i ≥ 2` on neither. Hence
`φ(t, u) = E v(·, y^{t,u})` satisfies `φ(1, 1) − φ(1, 0) − φ(0, 1) + φ(0, 0) = 0`. The column
means of `y^{t,u}` are `t`, `u` and `0`, so by (A)
`Var[ȳ_sy] = (t² + u²)/k − ((t + u)/k)²`, whose same combination is `−2/k² ≠ 0`. Contradiction.

*Needs:* (A).

**Checks.**
- `k ≥ 2` is needed: for `k = 1` there is one sample, `Var[ȳ_sy] = 0` and `v = 0` is unbiased.
  `n ≥ 1` is needed: for `n = 0` every sample is empty and again `v = 0` works.

### 4.5 Systematic sampling of a randomly ordered population

`sum_perm_systematicSample`: for `k ≥ 1`,
1. for every `f`, the average of `f(σ(C_i))` over all permutations `σ` of the `N` units and all
   starts `i < k` equals the expectation of `f` under simple random sampling of `n` units;
2. the variance of `ȳ_sy` for the population `y ∘ σ`, averaged over all `σ`, is
   `(1 − n/N)/n · S²`.

Route (proved here). Each column `C_i` has `n` units. For a set `A` of `n` units, the
permutations with `σ(C_i) = A` are a bijection `C_i → A` together with a bijection of the
complements: `n!(N − n)!` of them. So
`∑_σ ∑_i f(σ(C_i)) = k · n!(N − n)! ∑_{|A| = n} f(A)`; divide by `N! · k` (`Fintype.card_perm`)
and use `C(N, n) = N!/(n!(N − n)!)` and (A): 1. For 2: if `n = 0` both sides are `0`. Otherwise
`sampleMean (y ∘ σ) C = sampleMean y (σ(C))` and `y ∘ σ` has mean `Ȳ`, so by 4.1 part 1 and (A)
its systematic variance is `(1/k) ∑_i (sampleMean y (σ(C_i)) − Ȳ)²`. Apply 1 with
`f(s) = (sampleMean y s − Ȳ)²`: the average is `E[(ȳ − Ȳ)²]` under simple random sampling, which
is `(1 − n/N)/n · S²` by (U) and RatioAndRegressionEstimators 1.1.

*Needs:* 4.1; (A); (U); RatioAndRegressionEstimators 1.1; Mathlib `Fintype.card_perm`,
`Finset.card_map`.

**Checks.**
- `N = 4`, `n = k = 2`, `y = (0, 1, 1, 0)`: the systematic variance is `0` in the given order,
  but its average over the `24` orders is `(1/2)/2 · 1/3 = 1/12`.

### Examples

For `(n, k) = (3, 4)` the systematic samples of `Fin 12` are `{0, 4, 8}`, `{1, 5, 9}`,
`{2, 6, 10}` and `{3, 7, 11}`.

### Dependencies

Layers 1–3; RatioAndRegressionEstimators 1.1; Mathlib; Tau Ceti.

## Scope and ownership

This roadmap owns the cluster vocabulary on a finite population with a cluster map (cluster
sizes, totals and variances, the element sample of a set of clusters, the intracluster
correlation), one-stage cluster sampling, the stratified design with fixed stratum counts and
its moments, and systematic sampling of `N = nk` units.

Taken from other roadmaps and not restated:

- MathematicalStatisticsFoundations 9.5: the design `uniformOn {s | s.card = n}` of simple random
  sampling and, in prose, the unbiasedness and variance of the sample mean. The shape is used on
  a finite type in place of `Fin N`.
- GaussianLinearModels 4.1: `groupMean`, `withinSS`, `betweenSS` (copied) and, in prose, the
  decomposition (D), whose short proof is written out in Conventions. Its `F` law is a Gaussian
  model statement; nothing here is distributional.
- RatioAndRegressionEstimators: `popMean`, `popCov`, `sampleMean`, `sampleCov` (copied), and its
  targets 1.1 (covariance of two sample means) and 1.2 (unbiased sample covariance), used here on
  units, clusters and strata.

Related on main and not used: ImportanceSamplingAndVarianceReduction, Layer 5, states the
mean and variance of a stratified Monte Carlo estimate built from independent draws from the
conditional law of each stratum (sampling with replacement from a probability measure); 3.1 is
about sampling without replacement from a finite population, with the finite-population
factors `1 − m_a/M_a`.

Already in the libraries and consumed: uniform measures on finite sets, integrals, variance and
covariance (Mathlib); integrals against a uniform law on a finite set as normalised sums (Tau
Ceti).

Related formal work, credited and not used. StatLean/Stat-Lean (commit `b972a08`, Apache-2.0),
`StatLean/ExperimentalDesign/Stratified/StratifiedEstimator.lean`, proves
`stratifiedSRS_mean_unbiased` and `stratifiedSRS_mean_variance`: parts 1 and 2 of 3.1 for its
product of per-stratum simple random sampling laws (`PMF`s on per-stratum finsets); it is not a
dependency of Tau Ceti, so 3.1, which the routes of 4.2 and 4.3 need, is stated here on the
design of fixed stratum counts. The same repository's
`StatLean/CausalInference/Randomized/Stratified.lean` has that design of fixed stratum counts
as a stratified randomized experiment on treatment assignments (its support
`stratifiedSupport`), with the inclusion probability `m_a/M_a` of a unit of stratum `a` and the
unbiasedness of the stratified difference in means (`stratifiedEstimator_unbiased`); it
states no variance. facebookresearch/atlas-lean (commit `9b10bd3`),
`MathlibExtTest/Probability/Sampling/SimpleRandomSampling.lean` (`cluster_unbiased`,
`cluster_variance`) and `MathlibExtTest/Probability/Sampling/HorvitzThompsonVariance.lean`
(`sysMass`, `sys_pi0`–`sys_pi3`) check a cluster design and the systematic design `{0, 2}`,
`{1, 3}` on one four-unit population. Model-based design effects `1 + (m − 1)ρ` for a
random-effects model, a different setting from the design-based statements here, are in
atlas-lean `Domains/Biology/Omics/Pseudobulk.lean` and in paulklemstine/Lean (commit `97c0b27`)
`Catalog/Physics/ClusterDesignEffect.lean` (`var_grandMean`, `designEffect_ge_one`). No
design-based intracluster correlation, cluster-sampling variance, design effect or systematic
sampling theorem of the kind stated here was found in these libraries.

Not treated:

- Populations with `N ≠ nk`: the column mean is then biased and the columns have different
  sizes ([SH11], pp. 12–13); circular systematic sampling and the scheme of Gupta and Kabe
  ([SH11], pp. 13–17); systematic samples in two dimensions.
- Approximate statements: the "large `N`" efficiencies of [SH9] and [SH11] (their exact forms are
  2.2 and 4.1), estimated efficiencies, and approximate variance estimators for systematic
  samples ([SH11], p. 12).
- The ratio-type estimator of unequal clusters ([SH9], pp. 14–16), whose bias and mean-square
  error are given only to second order, and probability-proportional-to-size selection of
  clusters ([SH9], pp. 18–20).
- Two-stage sampling, superpopulation models (autocorrelated or periodic populations), and
  optimal allocation in stratified sampling.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.uniformOn` (`Mathlib/Probability/UniformOn.lean`) and
  `isProbabilityMeasure_uniformOn`: for a finite nonempty set with measurable singletons, a
  probability measure.
- `Finset.mem_powersetCard`: `s ∈ t.powersetCard n ↔ s ⊆ t ∧ s.card = n`;
  `Finset.card_powersetCard`: `(t.powersetCard n).card = t.card.choose n`.
- `ProbabilityTheory.variance_eq_sub` (`Mathlib/Probability/Moments/Variance.lean`): for a
  probability measure and `X ∈ L²`, `Var X = E[X²] − (E X)²`. `covariance_self`
  (`Mathlib/Probability/Moments/Covariance.lean`): for `X` a.e.-measurable,
  `cov[X, X] = Var X`.
- `Finset.sum_fiberwise`: `∑_j ∑_{i ∈ s, g i = j} f i = ∑_{i ∈ s} f i`.
- `Finset.sum_mul_sq_le_sq_mul_sq`: `(∑ f g)² ≤ (∑ f²)(∑ g²)`.
- `Fintype.card_piFinset`: `(Fintype.piFinset s).card = ∏ i, (s i).card`.
- `Fintype.card_perm`: `Fintype.card (Equiv.Perm α) = (Fintype.card α)!`;
  `Finset.card_map`: `(s.map f).card = s.card`.
- `finProdFinEquiv : Fin m × Fin n ≃ Fin (m * n)`, `(j, i) ↦ i + n j`.

### From Tau Ceti

- `Finset.integral_uniformOn_finset` (`TauCeti/Probability/Distributions/Uniform/Finite.lean`):
  `∫ x, f x ∂uniformOn (s : Set α) = (s.card : ℝ)⁻¹ • ∑ x ∈ s, f x` for a finset `s` in a type
  with measurable singletons.
- `Finset.integrable_uniformOn_finset` (same file): every function is integrable against
  `uniformOn (s : Set α)`.

### From TauCetiRoadmap.RatioAndRegressionEstimators

- `popMean`, `popCov`, `sampleMean`, `sampleCov` (definitions, copied).
- `covariance_sampleMean_uniformOn` (1.1): for a finite type `U` and `n ≤ N`,
  `Cov(ȳ, x̄) = (1 − n/N)/n · S_YX` under `uniformOn {s : Finset U | s.card = n}`.
- `integral_sampleCov_uniformOn` (1.2): for `2 ≤ n ≤ N`, `E s_YX = S_YX`.

### From TauCetiRoadmap.GaussianLinearModels

- `groupMean`, `withinSS`, `betweenSS` (definitions of 4.1, copied).

## References

- [SH2] Shalabh, *Sampling Theory*, Chapter 2, "Simple Random Sampling", lecture notes, IIT
  Kanpur, http://home.iitk.ac.in/~shalab/sampling/chapter2-sampling-simple-random-sampling.pdf.
- [SH4] Shalabh, *Sampling Theory*, Chapter 4, "Stratified Sampling",
  http://home.iitk.ac.in/~shalab/sampling/chapter4-sampling-stratified-sampling.pdf, pp. 4–6.
- [SH9] Shalabh, *Sampling Theory*, Chapter 9, "Cluster Sampling",
  http://home.iitk.ac.in/~shalab/sampling/chapter9-sampling-cluster-sampling.pdf, pp. 2–17.
- [SH11] Shalabh, *Sampling Theory*, Chapter 11, "Systematic Sampling",
  http://home.iitk.ac.in/~shalab/sampling/chapter11-sampling-systematic-sampling.pdf,
  pp. 1–17.
