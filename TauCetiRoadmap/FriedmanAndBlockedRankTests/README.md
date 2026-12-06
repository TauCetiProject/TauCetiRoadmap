# Roadmap: Friedman's test and rank tests in blocks

**Summary.** In a complete block design, `k` treatments are each applied once in each of `n`
blocks, and the observations of a block are replaced by their ranks within that block. Friedman's
statistic `Q` measures how far the treatment rank sums `R_j` are from their common null value
`n(k + 1)/2`; Page's statistic `L`, the sum of the `R_j` weighted by the positions `1, …, k` of
the treatments in a specified order, measures agreement with that order; Kendall's coefficient of
concordance `W = Q/(n(k − 1))` measures agreement among the
blocks. The null hypothesis is that the blocks are independent and that within each block the law
of the `k` observations is exchangeable: unchanged when the treatments are permuted. Except in the
layer on ties, every block is also assumed to have distinct observations almost surely. No block
needs the same law as another, so additive block effects are allowed.

The headline theorems are these.

- *Exact null moments.* Under the null hypothesis, for `n ≥ 1` blocks and `k ≥ 1` treatments,
  `Q` has mean `k − 1` and variance `2(k − 1)(n − 1)/n`, and Page's statistic has mean
  `n k (k + 1)²/4` and variance `n k² (k + 1)(k² − 1)/144`.
- *Chi-squared limit.* For fixed `k ≥ 1`, as the number of blocks tends to infinity, `Q` converges
  in law to the chi-squared law with `k − 1` degrees of freedom, and for `k ≥ 2` Page's statistic,
  centred and divided by its standard deviation, converges in law to the standard normal law.
- *Concordance.* For `n ≥ 1`, `k ≥ 2` and blocks without ties, `W` lies in `[0, 1]`, equals `1`
  exactly when
  all blocks rank the treatments in the same order, and `n² W = n + 2 Σ_{b < b'} ρ(b, b')`, where
  `ρ(b, b')` is Spearman's rank correlation between blocks `b` and `b'`. For two treatments
  `Q = (2S − n)²/n`, with `S` the number of blocks where the second treatment is the larger, and
  `S` is binomial with parameters `n` and `1/2`: Friedman's test is the two-sided sign test.
- *Ties.* With tied observations each value receives its midrank, the average of the positions
  its tie group occupies. Let each block law be exchangeable, ties allowed, and let almost surely
  some block have two different observations. Then the tie-corrected statistic, whose denominator
  is `n k (k² − 1)/12 − (1/12) Σ (t³ − t)` summed over the tie groups of all blocks, has mean
  exactly `k − 1`.

The roadmap consumes MathematicalStatisticsNonparametric: its rank and Spearman's correlation are
copied, its rank permutation identity and its sign test are cited, and the chi-squared limit
follows the route of its Kruskal–Wallis limit, with the multivariate central limit theorem of
MathematicalStatisticsAsymptotic and Tau Ceti's chi-squared law of a projected standard Gaussian.

Layer 1 treats midranks, Layer 2 Friedman's statistic and `W`, Layer 3 Page's statistic and two
treatments, Layer 4 ties.

## Conventions

- **Namespace.** The prototypes live in `TauCetiRoadmap.FriedmanAndBlockedRankTests`.
- **Data.** `x : Fin n → Fin k → ℝ`: block `b` is the vector `x b`, and `x b j` is the
  observation on treatment `j`. Treatments are indexed from `0`.
- **Ranks.** `rank x i = #{j | x j ≤ x i}` for `x : Fin k → ℝ`, copied from
  MathematicalStatisticsNonparametric 3.1. For distinct entries it is the one-based position of
  `x i` in the sorted vector; a tie group receives its largest position, so with ties the ranks do
  not sum to `k (k + 1)/2` (`rank (1, 1, 2) = (2, 2, 3)`).
- **Midranks.** `midrank x i = rank x i − (t − 1)/2`, with `t = #{j | x j = x i}` the size of the
  tie group of `x i`; it is a real number, an integer or a half-integer.
- **Statistics.** `R_j = Σ_b rank (x b) j` and
  `Q = 12/(n k (k + 1)) Σ_j R_j² − 3 n (k + 1)`, Friedman's statistic in Skillings and Mack's
  computational form; `W = Q/(n (k − 1))`; Page's statistic `L = Σ_j (j + 1) R_j`, with treatment
  `j` in position `j + 1` of the hypothesized order. With midranks,
  `M_j = Σ_b midrank (x b) j` and the tie-corrected statistic is
  `Q_t = (k − 1) Σ_j (M_j − n(k + 1)/2)² / Σ_b Σ_j (midrank (x b) j − (k + 1)/2)²`.
  Lean's division by zero gives junk values: for `n = 0` or `k = 0` the factor
  `12/(n k (k + 1))` is `0`, so `Q = 0` for `n = 0` and `Q = −3n` for `k = 0`; `W = 0` when `n = 0`
  or `k = 1`; and `Q_t = 0` when every block is constant. Each theorem carries the hypotheses that
  exclude these values where they would make it false.
- **Null hypothesis.** A block law is a probability measure `P_b` on `Fin k → ℝ`. It is
  *exchangeable* when the coordinates form an exchangeable family in Tau Ceti's sense
  (`TauCeti.Probability.ExchangeableFamily (P b) (fun j x ↦ x j)`): for every permutation `τ` of
  the treatments the law of `x ∘ τ` is `P_b`. It has *no ties* when `x` is injective
  `P_b`-almost surely. The data have the product law `Measure.pi P` (independent blocks). The
  standard instance is `x b j = β_b + e_{bj}` with a constant block effect `β_b` and errors
  `e_{bj}`, `j < k`, independent with a common law without atoms that may depend on `b`.
- **Averages over rearrangements.** In Layer 4 a block `x b` is rearranged by a permutation `σ_b`
  into `x b ∘ σ_b`, and the average over the `(k!)ⁿ` arrays `σ` is written as the finite sum
  `((k!)ⁿ)⁻¹ Σ_σ`. When the block laws are exchangeable it is the conditional expectation given,
  in each block, the multiset of its `k` values: given these multisets, the blocks are distributed
  as independently and uniformly rearranged blocks.
- **Convergence.** Convergence in law is Mathlib's `TendstoInDistribution`; along `n → ∞` the law
  of the data with `n` blocks is `Measure.pi (fun b : Fin n ↦ P b)` for a sequence of block laws
  `P : ℕ → Measure (Fin k → ℝ)`. The chi-squared law with `m` degrees of freedom is Tau Ceti's
  `chiSquaredMeasure m`, the point mass at `0` for `m = 0`.
- **Moments.** Means are Bochner integrals and variances and covariances are Mathlib's `Var[·; ·]`
  and `cov[·, ·; ·]`; every statistic of this roadmap is a bounded measurable function of the data,
  so all moments are finite.

## Layer 1: Ranks and midranks within one block

### 1.1 Midranks

For `x : Fin k → ℝ`:

- `Σ_i midrank x i = k (k + 1)/2`;
- `midrank x i = (#{j | x j < x i} + 1 + rank x i)/2`, the average of the first and the last
  position of the tie group of `x i`;
- if `x` is injective, `midrank x i = rank x i` for every `i`.

Lean: `sum_midrank`. (Proved here.) Write `s_i = #{j | x j < x i}` and `t_i = #{j | x j = x i}`;
then `rank x i = s_i + t_i`, so `midrank x i = s_i + t_i − (t_i − 1)/2 = (s_i + 1 + rank x i)/2`.
Summing, `Σ_i s_i + Σ_i rank x i` counts the ordered pairs `(i, j)` with `x j < x i` plus those
with `x i ≤ x j` (exchange the names in the second sum), which is every pair exactly once: `k²`.
Hence `Σ_i midrank x i = (k² + k)/2`. If `x` is injective then `t_i = 1`.

*Needs:* nothing beyond the definitions.

**Checks.**

- `x = (1, 1, 2)`: `rank x = (2, 2, 3)`, `midrank x = (3/2, 3/2, 3)`, sum `6 = 3 · 4/2`; the ranks
  sum to `7`.
- `x = (5, 5, 5)`: every midrank is `3 − 1 = 2 = (k + 1)/2`.
- Negative control: the convention `1 + #{j | x j < x i}` (smallest position) gives `(1, 1, 3)` at
  `x = (1, 1, 2)`, sum `5`, so neither end of the tie group gives the sum `k (k + 1)/2`.

### 1.2 The sum of squares of midranks

For `x : Fin k → ℝ`, with the outer sum over the distinct values `v` of `x` and `t_v` the number
of entries equal to `v`,

`Σ_i (midrank x i − (k + 1)/2)² = (k³ − k)/12 − (1/12) Σ_v (t_v³ − t_v)`.

Lean: `sum_sq_midrank_sub`. (Proved here.) Let `a_v = #{j | x j < v}`. The entries equal to `v`
occupy the positions `a_v + 1, …, a_v + t_v` of the sorted vector, these blocks of positions
partition `{1, …, k}`, and each entry equal to `v` has midrank `a_v + (t_v + 1)/2`, the mean of its
block of positions (1.1). For `t` consecutive integers `p` with mean `m` and any `c`,
`Σ_p (p − c)² = t (m − c)² + (t³ − t)/12`, since `Σ_p (p − m)²` is the sum of the squares of
`−(t − 1)/2, −(t − 3)/2, …, (t − 1)/2`, which is `t (t² − 1)/12`. Summing over `v` with
`c = (k + 1)/2`, `Σ_{p=1}^k (p − c)² = Σ_v t_v (a_v + (t_v + 1)/2 − c)² + Σ_v (t_v³ − t_v)/12`,
and the left side is `(k³ − k)/12`.

*Needs:* 1.1.

**Checks.**

- `x = (1, 1, 2)`: `(3/2 − 2)² · 2 + (3 − 2)² = 3/2`, and `(27 − 3)/12 − (8 − 2)/12 = 3/2`.
- `x` constant, `k = 3`: `0 = 24/12 − 24/12`.
- Every `x ∈ {0, …, k − 1}^k` for `k ≤ 5` (all tie patterns), exactly; the same enumeration checks
  1.1.

### Examples

- The midranks of `(2, 7, 7, 7, 9)` are `(1, 3, 3, 3, 5)`; the tie group of `7` has `t = 3` and
  `(k³ − k)/12 − (27 − 3)/12 = 10 − 2 = 8 = 4 + 0 + 0 + 0 + 4`.

### Dependencies

MathematicalStatisticsNonparametric 3.1 (the definition `rank`, copied).

## Layer 2: Friedman's statistic and Kendall's coefficient of concordance

### 2.1 The null law of the rank matrix

Let the block laws `P_b`, `b < n`, be exchangeable without ties, and the blocks independent. Then:

- for every array `σ` of `n` permutations of `Fin k`, the probability that
  `rank (x b) j = σ_b(j) + 1` for all `b` and `j` is `(k!)^{−n}`: the rank matrix is uniform;
- each `rank (x b) j` has mean `(k + 1)/2` and variance `(k² − 1)/12`;
- for `j ≠ l`, `rank (x b) j` and `rank (x b) l` have covariance `−(k + 1)/12`.

Lean: `measure_rank_eq_perm_and_moments`. Source: Skillings and Mack, §2, p. 172, state the
variances
and covariances. (Proved here.) For injective `y`, `j ↦ rank y j − 1` is a permutation of `Fin k`
(MathematicalStatisticsNonparametric 3.1, its statement that `rank` equals `(Tuple.sort y).symm`
plus one). From the
definition, `rank (y ∘ τ) j = rank y (τ j)` for every permutation `τ`, so
`{y | rank (y ∘ τ) = π + 1} = {y | rank y = π ∘ τ⁻¹ + 1}`. By exchangeability the law of `y ∘ τ`
is `P_b`, so `{rank y = π + 1}` and `{rank y = π ∘ τ⁻¹ + 1}` have the same probability. Letting
`τ` vary, all `k!` events `{rank y = π + 1}` have one probability; they are disjoint and cover the
almost
sure event `{y injective}`, so each has probability `1/k!`. The product law gives `(k!)^{−n}` for
the
array (Mathlib `Measure.pi_pi`, the event being a box). The moments: `rank (x b) j` is uniform on
`{1, …, k}`, with mean `(k + 1)/2` and second moment `(k + 1)(2k + 1)/6`, hence variance
`(k² − 1)/12`; and `Σ_j rank (x b) j = k(k + 1)/2` almost surely, so
`0 = Var Σ_j rank = k · (k² − 1)/12 + k (k − 1) c` with `c` the common covariance of two distinct
coordinates (one value by exchangeability), giving `c = −(k + 1)/12` for `k ≥ 2`.

*Needs:* MathematicalStatisticsNonparametric 3.1 (ranks of distinct entries); Tau Ceti
`ExchangeableFamily`, `blockLaw`; Mathlib `Measure.pi_pi`, `variance_sum`.

**Checks.**

- `k = 3`: the ranks `1, 2, 3` have mean `2` and variance `2/3 = 8/12`; two distinct coordinates of
  a uniform permutation have covariance `−1/3 = −4/12`.
- `k = 1`: the rank is `1` almost surely, with variance `0 = 0/12`.
- Negative control: without the no-ties hypothesis, a block law putting mass `1` on `(0, 0)` gives
  `rank = (2, 2)`, which is not `σ + 1` for any permutation `σ`.

### 2.2 Friedman's statistic: exact null mean and variance

`friedmanStatistic x = 12/(n k (k + 1)) Σ_j R_j² − 3n(k + 1)`. Under the hypotheses of 2.1, for
`n ≥ 1` and `k ≥ 1`,

`E Q = k − 1` and `Var Q = 2(k − 1)(n − 1)/n`.

Lean: `integral_variance_friedmanStatistic`. Source: the statistic is Skillings and Mack's form,
§3, p. 173, and Borkowski, §9.1.3, p. 199. (Proved here.) Almost surely every block is injective,
so `Σ_j R_j = n k (k + 1)/2` and, expanding the square,
`Q = c Σ_j (R_j − n(k + 1)/2)²` with `c = 12/(n k (k + 1))`. Write `u_b` for the vector
`rank (x b) − (k + 1)/2`: the `u_b` are independent (Mathlib `iIndepFun_pi`), centred, with the
covariance matrix `Σ` of 2.1, and `‖u_b‖² = a := k (k² − 1)/12` almost surely (the ranks are a
permutation of `1, …, k`). With `U = Σ_b u_b`, `Q = c ‖U‖²` and
`‖U‖² = n a + 2T`, `T = Σ_{b < b'} ⟨u_b, u_{b'}⟩`. Each term of `T` is centred; for distinct pairs
the terms are uncorrelated, because a common block `b` gives
`E⟨u_b, u_{b'}⟩⟨u_b, u_{b''}⟩ = Σ_{j,l} E[u_{bj} u_{bl}] E u_{b'j} E u_{b''l} = 0` and disjoint
pairs are independent; and
`E⟨u_b, u_{b'}⟩² = Σ_{j,l} Σ_{jl}²`, which is
`k ((k² − 1)/12)² + k (k − 1)((k + 1)/12)² = k² (k + 1)² (k − 1)/144`. Hence `E Q = c n a = k − 1`
and
`Var Q = 4 c² · n (n − 1)/2 · k² (k + 1)² (k − 1)/144 = 2 (k − 1)(n − 1)/n`.

*Needs:* 2.1; Mathlib `iIndepFun_pi`, `variance_sum`.

**Checks.**

- Full enumeration of the `(k!)ⁿ` rank matrices for `(k, n)` with `k ≤ 4`, `n ≤ 3`: for instance
  `(3, 2)`: `E Q = 2`, `Var Q = 2`; `(3, 3)`: `Var Q = 8/3`; `(4, 2)`: `Var Q = 3`; `(4, 3)`:
  `Var Q = 4`.
- `n = 1`: `Q = 12/(k (k + 1)) · k (k + 1)(2k + 1)/6 − 3(k + 1) = k − 1` for every ranking, and
  `Var Q = 0`.
- `k = 1`: `R_1 = n` and `Q = 6n − 6n = 0 = k − 1`.
- Negative control: for `n = 0` the statistic is `0`, not `k − 1` (for `k ≥ 2`); for `k = 0` it is
  `−3n`.

### 2.3 Kendall's coefficient of concordance

`kendallW x = Q/(n (k − 1))`, and `spearmanRho` is Spearman's correlation
`1 − 6 Σ (R i − S i)²/(k (k² − 1))` of two vectors of length `k`, copied from
MathematicalStatisticsNonparametric 3.3. For `n ≥ 1`, `k ≥ 2` and `x` with every block injective:

- `0 ≤ W ≤ 1`;
- `W = 1` if and only if `rank (x b) = rank (x b')` for all blocks `b`, `b'`;
- `n² W = n + 2 Σ_{b < b'} spearmanRho (x b, x b')`, the sum over the `n (n − 1)/2` pairs of
  blocks; for `n ≥ 2` this is `W = ((n − 1) ρ̄ + 1)/n` with `ρ̄` the average pairwise Spearman
  correlation.

Lean: `kendallW_mem_Icc_and_spearman`. Source: Borkowski, §9.1.3, p. 199, defines
`W = χ²_F/(b (k − 1))`. (Proved here.) With `u_b`, `a`, `U` as in 2.2,
`W = ‖U‖²/(n² a)` (since `c/(n (k − 1)) = 1/(n² a)`). The identity
`n Σ_b ‖u_b‖² − ‖U‖² = n Σ_b ‖u_b − U/n‖²` gives `1 − W = Σ_b ‖u_b − U/n‖²/(n a) ≥ 0`, with
equality exactly when all `u_b` are equal, that is all `rank (x b)` are equal; and `W ≥ 0`. For
injective `y`, `y'`, `Σ_i (rank y i − rank y' i)² = 2a − 2⟨u, u'⟩` with `u`, `u'` the centred rank
vectors, so `spearmanRho (y, y') = ⟨u, u'⟩/a`; then `‖U‖² = n a + 2 Σ_{b<b'} ⟨u_b, u_{b'}⟩` gives
the last identity.

*Needs:* 2.2 (the algebra of `Q`); MathematicalStatisticsNonparametric 3.3 (the definition
`spearmanRho`, copied).

**Checks.**

- All rank matrices for `k ∈ {2, 3, 4}`, `n ≤ 3`: `0 ≤ W ≤ 1`, `W = 1` exactly for equal rows, and
  `n² W = n + 2 Σ ρ`.
- `n = 1`: `W = 1` and the sum over pairs is empty: `1 · 1 = 1 + 0`.
- `k = 3`, `n = 2`, rankings `(1, 2, 3)` and `(3, 2, 1)`: `R = (4, 4, 4)`, `Q = 0`, `W = 0`, and
  `ρ = −1`: `4 · 0 = 2 + 2 · (−1)`.
- Negative controls: for `k = 1`, `W = Q/0 = 0` although all rankings agree; for `n = 0`, `W = 0`
  while the condition "all rankings agree" holds vacuously.

### 2.4 Friedman's chi-squared limit

Fix `k ≥ 1` and a sequence of block laws `P_b`, `b ∈ ℕ`, each exchangeable without ties. Under
`Measure.pi (fun b : Fin n ↦ P b)`, Friedman's statistic converges in law, as `n → ∞`, to the
chi-squared law with `k − 1` degrees of freedom.

Lean: `tendstoInDistribution_friedmanStatistic`. Source: Skillings and Mack, Theorem, pp. 172–173,
state the limit; its proof is not given there. (Proved here.) By 2.1 the law of the rank matrix,
and so the law of `Q`, is the same for every choice of block laws; take every `P_b` equal to a
fixed reference law `P₀` without ties (for instance the uniform law on `[0, 1]^k`), so that the
blocks are the first `n` terms of an i.i.d. sequence (Mathlib `Measure.infinitePi_map_restrict`).
The centred rank vectors `u_b`, as points of `EuclideanSpace ℝ (Fin k)`, are i.i.d. and bounded
with covariance matrix `Σ = ((k + 1)/12)(k I − J) = s Π`, where `s = k (k + 1)/12`, `J` is the
matrix of ones and `Π = I − J/k` is the orthogonal projection onto the hyperplane
`H = {z | Σ_j z_j = 0}`, of dimension `k − 1` (Mathlib
`Submodule.finrank_orthogonal_span_singleton`). By the multivariate central limit theorem
(MathematicalStatisticsAsymptotic 1.2, `tendstoInDistribution_inv_sqrt_smul_sum_sub_euclidean`),
`Z_n = n^{−1/2} Σ_{b<n} u_b` converges in law to `N(0, s Π)`. Since `Π` is a positive
semidefinite idempotent, `CFC.sqrt (s Π) = √s Π` (Mathlib `CFC.sqrt_eq_iff`), so
`N(0, s Π)` is the image of the standard Gaussian `G` under `√s Π` (Tau Ceti
`multivariateGaussian_zero_eq_map_stdGaussian_sqrt`). The map `g(z) = ‖z‖²/s` is continuous and
`Q = g(Z_n)` almost surely (2.2, every block being injective almost surely), so by the continuous
mapping theorem (Mathlib
`TendstoInDistribution.continuous_comp`) `Q` converges in law to the law of
`g(√s Π G) = ‖Π G‖²`, which is `chiSquaredMeasure (k − 1)` (Tau Ceti
`map_norm_sq_starProjection_stdGaussian`). For `k = 1`, `Q = 0` and the limit is the point mass at
`0`.

*Needs:* 2.1, 2.2; MathematicalStatisticsAsymptotic 1.2; Tau Ceti
`multivariateGaussian_zero_eq_map_stdGaussian_sqrt`, `map_norm_sq_starProjection_stdGaussian`,
`isProbabilityMeasure_chiSquaredMeasure`, `covMatrix`; Mathlib
`TendstoInDistribution.continuous_comp`,
`Measure.infinitePi_map_restrict`, `CFC.sqrt_eq_iff`, `Submodule.finrank_orthogonal_span_singleton`.

**Checks.**

- `k = 3`: `Σ = (1/3)(3I − J)` has diagonal `2/3 = (k² − 1)/12` and off-diagonal
  `−1/3 = −(k + 1)/12`; `s = 1`, so `Q = ‖Z_n‖²` and `E‖Z_n‖² = tr Σ = 2 = k − 1` for every `n`.
- The limit has variance `2(k − 1)`, the limit of `2(k − 1)(n − 1)/n` (2.2).

### Examples

- `E W = 1/n` and `Var W = 2(n − 1)/(n³ (k − 1))` for `n ≥ 1`, `k ≥ 2`, by 2.2 and the scaling
  `W = Q/(n (k − 1))`; for `k = 3`, `n = 2`: `E W = 1/2`, `Var W = 2/16 = 1/8`.
- Kendall's `W` and Friedman's `Q` define the same test, since one is a positive multiple of the
  other for `n ≥ 1`, `k ≥ 2`.
- For `k ≥ 2` the chi-squared law with `k − 1` degrees of freedom has a continuous distribution
  function, so by 2.4 and the portmanteau theorem, for `0 < α < 1`, the test rejecting when `Q`
  exceeds its upper `α`-quantile has rejection probability tending to `α` under the null hypothesis.

### Dependencies

Layer 1 (for `rank`); MathematicalStatisticsNonparametric 3.1, 3.3 (definitions `rank`,
`spearmanRho`, copied; ranks of distinct entries); MathematicalStatisticsAsymptotic 1.2; Tau
Ceti exchangeability, multivariate Gaussian and chi-squared laws; Mathlib.

## Layer 3: Page's trend statistic and two treatments

### 3.1 Page's statistic: exact null mean and variance

`pageStatistic x = Σ_j (j + 1) R_j`. Under the hypotheses of 2.1, for all `n` and `k`,

`E L = n k (k + 1)²/4` and `Var L = n k² (k + 1)(k² − 1)/144`.

Lean: `integral_variance_pageStatistic`. (Proved here.) `L = Σ_b L_b` with
`L_b = Σ_j (j + 1) rank (x b) j`, independent over `b`. With `c_j = j + 1`,
`E L_b = ((k + 1)/2) Σ_j c_j = k (k + 1)²/4`, and by 2.1
`Var L_b = ((k² − 1)/12) Σ_j c_j² − ((k + 1)/12)((Σ_j c_j)² − Σ_j c_j²)
= ((k + 1)/12) (k Σ_j c_j² − (Σ_j c_j)²) = ((k + 1)/12) · k · k (k² − 1)/12`, because
`Σ_j (c_j − c̄)² = k (k² − 1)/12`. Sum over the independent blocks (Mathlib
`IndepFun.variance_sum`).

*Needs:* 2.1; Mathlib `iIndepFun_pi`, `IndepFun.variance_sum`.

**Checks.**

- Full enumeration: `(k, n) = (3, 2)`: `E L = 24`, `Var L = 4`; `(3, 3)`: `36`, `6`; `(4, 2)`:
  `50`, `50/3`; `(2, 3)`: `27/2`, `3/4`.
- `k = 1`: `L = R_1 = n`, with variance `0`.
- Indexing control: with treatment weights `j` instead of `j + 1` the mean drops by
  `Σ_j E R_j = n k (k + 1)/2` and the variance is unchanged.

### 3.2 Page's normal limit

For fixed `k ≥ 2` and a sequence of block laws exchangeable without ties,
`(L − n k (k + 1)²/4)/√(n k² (k + 1)(k² − 1)/144)` converges in law to `N(0, 1)` as `n → ∞`.

Lean: `tendstoInDistribution_pageStatistic`. (Proved here.) As in 2.4, reduce to i.i.d. blocks with
a reference law; the `L_b` are then i.i.d., bounded, with mean `k (k + 1)²/4` and variance
`v = k² (k + 1)(k² − 1)/144 > 0` for `k ≥ 2` (3.1). Mathlib's central limit theorem
`tendstoInDistribution_inv_sqrt_mul_sum_sub` gives `n^{−1/2}(L − n E L_0) ⇝ N(0, v)`, and the
continuous map `z ↦ z/√v` (Mathlib `TendstoInDistribution.continuous_comp`,
`gaussianReal_map_const_mul`)
gives the statement, whose left side is `n^{−1/2}(L − n E L_0)/√v`.

*Needs:* 3.1; Mathlib `tendstoInDistribution_inv_sqrt_mul_sum_sub`,
`TendstoInDistribution.continuous_comp`, `gaussianReal_map_const_mul`,
`Measure.infinitePi_map_restrict`.

**Checks.**

- Negative control: for `k = 1` the variance is `0`, the standardized statistic is Lean's `0/0 = 0`
  for every `n`, and the limit is the point mass at `0`, not `N(0, 1)`.

### 3.3 Two treatments and the sign test

For `k = 2` let `S x = #{b | x b 0 < x b 1}`.

- If `x b 0 ≠ x b 1` for every block, `Q = (2S − n)²/n` (both sides `0` for `n = 0`).
- Under the hypotheses of 2.1 with `k = 2`, for every `m`,
  `P(S ≥ m) = Σ_{m ≤ j ≤ n} C(n, j)/2ⁿ`: `S` is binomial with parameters `n` and `1/2`.

So Friedman's test for two treatments rejects for large `|2S − n|`, the two-sided sign test.

Lean: `friedmanStatistic_two_and_signCount`. (Proved here.) In block `b` the second treatment has
rank `2` if `x b 0 < x b 1` and `1` otherwise, so `R_1 = n + S` and `R_0 = 2n − S`;
`Q = (2/n)((2n − S)² + (n + S)²) − 9n = n − 4S + 4S²/n = (2S − n)²/n`. For the law, the
differences `d_b = x b 1 − x b 0` are independent with laws `(P b).map d` (Mathlib
`Measure.pi_map_pi`); exchangeability under the transposition of the two treatments gives
`P_b(d > 0) = P_b(d < 0)`, and no ties gives `P_b(d = 0) = 0`, so `P_b(d > 0) = 1/2`. The sign test
of MathematicalStatisticsNonparametric 3.3 (`measure_card_gt_ge`, with `θ₀ = 0`) gives the binomial
tail.

*Needs:* 2.1; MathematicalStatisticsNonparametric 3.3 (`measure_card_gt_ge`); Mathlib
`Measure.pi_map_pi`.

**Checks.**

- Every sign pattern for `n ≤ 5`: `Q = (2S − n)²/n` exactly; for `n = 4`, `S = 1`: `Q = 1`.
- Negative control: a tied block breaks the identity. For `n = 1` and `x 0 = (0, 0)`,
  `rank = (2, 2)`, `Q = (12/6) · 8 − 9 = 7`, while `S = 0` and `(2S − n)²/n = 1`.
- Page's statistic for `k = 2` is `R_0 + 2 R_1 = 4n + S`, so Page's test for two treatments is the
  one-sided sign test.
- `2S − n` is a sum of `n` independent signs `±1`, with second moment `n` and fourth moment
  `3n² − 2n`, so `E Q = 1 = k − 1` and `Var Q = (3n² − 2n − n²)/n² = 2(n − 1)/n`, as in 2.2.

### Examples

- `k = 3`, `n = 2`, both blocks ranked `(1, 2, 3)`: `R = (2, 4, 6)`, `L = 2 + 8 + 18 = 28`,
  `E L = 24`, `Var L = 4`, standardized value `2`; `Q = (12/24) · 56 − 24 = 4`, `W = 1`.

### Dependencies

Layer 2; MathematicalStatisticsNonparametric 3.3; Mathlib.

## Layer 4: Ties

### 4.1 The tie-corrected statistic without ties

`tieCorrectedFriedman x = (k − 1) Σ_j (M_j − n(k + 1)/2)² / Σ_b Σ_j (midrank (x b) j − (k + 1)/2)²`.
For `k ≥ 1` and every block injective, `tieCorrectedFriedman x = friedmanStatistic x`.

Lean: `tieCorrectedFriedman_eq_friedmanStatistic`. Source: Borkowski, p. 200, gives the
tie-corrected denominator of `W`. (Proved here.) By 1.1 the midranks are the ranks; by 1.2 the
denominator is `n (k³ − k)/12`. For `n ≥ 1`, `k ≥ 2` it is positive and
`(k − 1) · 12/(n k (k² − 1)) = 12/(n k (k + 1))`, so `Q_t` is the centred form of `Q` in 2.2. For
`n = 0` both statistics are `0`; for `k = 1` the numerator factor `k − 1` and `Q` are both `0`.

*Needs:* 1.1, 1.2, the algebra of 2.2.

**Checks.**

- Every rank matrix for `k ≤ 4`, `n ≤ 3`: `Q_t = Q`.
- Negative control: for `k = 0`, `Q_t = 0` and `Q = −3n`.

### 4.2 Moments given the values in each block

Fix `x : Fin n → Fin k → ℝ`, ties allowed, and rearrange each block by an independent uniform
permutation `σ_b`. Averaging over the `(k!)ⁿ` arrays `σ`:

- `M_j` has mean `n (k + 1)/2`;
- `M_j` has variance `(n k (k² − 1) − Σ_b Σ_v (t_{bv}³ − t_{bv}))/(12 k)`, with `v` running over
  the distinct values of block `b` and `t_{bv}` the number of entries of block `b` equal to `v`;
- if some block is not constant, `Q_t` has mean `k − 1`.

Lean: `sum_perm_midrankSum_tieCorrectedFriedman`. (Proved here.) From the definition,
`midrank (y ∘ τ) j = midrank y (τ j)`, and the multiset of values of a block, hence the denominator
`D = Σ_b D_b` of `Q_t` with `D_b = Σ_j (midrank (x b) j − (k + 1)/2)²`, does not depend on `σ`.
For uniform `σ_b`, `midrank (x b) (σ_b j)` is a uniform draw from the midranks of block `b`, whose
mean is `(k + 1)/2` (1.1) and whose variance is `D_b/k`; the blocks are independent, so `M_j` has
mean `n (k + 1)/2` and variance `D/k`, and 1.2 evaluates `D`. Then
`E Σ_j (M_j − n(k + 1)/2)² = k · D/k = D`. If some block is not constant, its midranks are not all
equal (by 1.1, `midrank x i < midrank x j` when `x i < x j`) while their mean is `(k + 1)/2`, so
`D_b > 0`, `D > 0` and `E Q_t = (k − 1) D/D = k − 1`.

*Needs:* 1.1, 1.2.

**Checks.**

- Blocks `(1, 1, 2)`, `(3, 1, 2)`, `(5, 5, 5)` (`k = 3`, `n = 3`): `E Q_t = 2`, and `M_j` has
  variance `(3 · 3 · 8 − (6 + 0 + 24))/36 = 7/6`.
- Thirty more layouts with `k ≤ 4`, `n ≤ 3` and values in `{0, 1, 2}`, by enumeration of all
  arrays `σ`: the mean, variance and `E Q_t = k − 1`.
- Negative control: for the same three blocks, the uncorrected `Q` computed with midranks in place
  of ranks has mean `7/6 < 2`.
- Negative control: all blocks constant, `D = 0` and `Q_t = 0` for every `σ`.

### 4.3 The mean of the tie-corrected statistic

If the blocks are independent, every block law is exchangeable (ties allowed), and almost surely
some block is not constant, then `E Q_t = k − 1`.

Lean: `integral_tieCorrectedFriedman`. (Proved here.) For each array `σ`, the map
`x ↦ (b ↦ x b ∘ σ_b)` preserves `Measure.pi P` (exchangeability of each `P_b` and Mathlib
`Measure.pi_map_pi`), so `E Q_t(x) = E Q_t(x ∘ σ)`. Average over the `(k!)ⁿ` arrays and exchange
the finite sum with the integral; by 4.2 the average of `Q_t(x ∘ σ)` is `k − 1` at almost every
`x`. `Q_t` is measurable and bounded, `0 ≤ Q_t ≤ n (k − 1)` for `k ≥ 1`, since
`n Σ_b w_{bj}² − (Σ_b w_{bj})² = n Σ_b (w_{bj} − w̄_j)² ≥ 0` for the centred midranks `w`, with
`w̄_j` their average over the blocks.

*Needs:* 4.2; Tau Ceti `ExchangeableFamily`, `blockLaw`; Mathlib `Measure.pi_map_pi`.

**Checks.**

- Negative control: if every block is almost surely constant, `Q_t = 0` almost surely, not
  `k − 1` for `k ≥ 2`.
- The hypothesis cannot hold for `k = 1`, where every block is constant.

### Examples

- With no ties, `n ≥ 1` and `k ≥ 2`, 4.3 together with 4.1 gives the mean statement of 2.2.

### Dependencies

Layer 1; Tau Ceti exchangeability; Mathlib.

## Scope and ownership

**Owned here.** Midranks and their sum and sum of squares (Layer 1), the null law of the rank
matrix of a block design under exchangeability, Friedman's statistic and its exact moments and
chi-squared limit, Kendall's `W`, Page's statistic, the two-treatment reduction, and the
tie-corrected statistic (Layers 2–4).

**Used from MathematicalStatisticsNonparametric.** The definitions `rank` (3.1) and `spearmanRho`
(3.3) are copied verbatim; the identity of ranks of distinct entries with the inverse of
`Tuple.sort` (3.1) and the sign
test `measure_card_gt_ge` (3.3) are cited in routes. That roadmap treats ranks of one sample under
an i.i.d. law without atoms; here blocks need not be identically distributed and the within-block
law need only be exchangeable, so 2.1 is proved from exchangeability rather than from its 3.1. Its
Kruskal–Wallis statistic (3.3, 4.2) is the one-way analogue of `Q`; 2.4 follows the same route.

**Carriers.** Blocks are indexed by `Fin n` so that `n` can grow; treatments are indexed by `Fin k`
because `rank` is defined on `Fin k → ℝ`. Every exact statement holds with blocks indexed by any
finite type, by reindexing.

**Not treated.** Exact null tables and recursions for `Q` and `L` (computations); the asymptotic
relative efficiency of Friedman's test against the two-way analysis of variance; the
Iman–Davenport approximation; Cochran's `Q` for binary responses (on data with values in `{0, 1}` it
coincides with the
tie-corrected statistic, an identity not stated here, so that Layer 4 then gives its conditional
mean); the Skillings–Mack statistic for incomplete
designs, which needs a generalized inverse of a singular covariance and whose limit Skillings and
Mack state without proof; Quade's test; multiple comparisons; the chi-squared limit of the
tie-corrected statistic. The parametric counterpart, the balanced two-way additive layout, is
GaussianLinearModels 4.4.

**Related formal work.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`,
Apache-2.0), without `sorry`, proves properties of midranks in other shapes:
`ProbabilityTheory.sum_midrank_univ` and `ProbabilityTheory.midrank_eq_add_one_of_injective` in
`PaperLib/Statistics/Nonparametric/RankSum/Basic.lean` (doubled-count definition `midrankTwo`,
any finite index type), and `PaperLib.ProbabilityTheory.sum_sampleMidrank` in
`PaperLib/Statistics/Dependence/SampleSpearman.lean`. google-deepmind/formal-papers-2026 (commit
`b24c22670`), without `sorry`, proves the sum of midranks as
`Papers.arxiv_2609_19986.sum_midrank` in
`arxiv/2609.19986/Papers/arxiv_2609_19986/MidranksAndMannWhitney.lean`, for a midrank defined
through the Heaviside function on any finite index type. Those cover the first part of 1.1, and
PaperLib also the third, for their definitions; neither library is a dependency of Tau Ceti, so
1.1 is a target here, for a midrank defined from the `rank` of
MathematicalStatisticsNonparametric. Neither has the tie-corrected sum of squares 1.2 (PaperLib has
the injective case, `sum_midrank_sq_of_injective`) or a statistic of block designs. No formalization
of Friedman's statistic, Kendall's `W` or Page's statistic was found.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Constructions/Pi.lean`: `MeasureTheory.Measure.pi_pi` (the product
  measure of a box is the product of the measures, σ-finite factors);
  `MeasureTheory.Measure.pi_map_pi` (the image of `Measure.pi μ` under a coordinatewise map is the
  product of the images, for a.e.-measurable maps with σ-finite images).
- `Mathlib/Probability/Independence/Basic.lean`: `ProbabilityTheory.iIndepFun_pi`
  (coordinate functions of a product of probability measures are independent, a.e.-measurable
  coordinatewise maps).
- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.IndepFun.variance_sum`
  (pairwise independent `L²` summands), `ProbabilityTheory.variance_sum` (variance of a finite sum
  as the double sum of covariances, finite measure, `L²` summands).
- `Mathlib/Probability/CentralLimitTheorem.lean`:
  `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub` (i.i.d. `L²` real variables:
  `n^{−1/2}(Σ_{i<n} X_i − n E X_0)` converges in law to `N(0, Var X_0)`).
- `Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`:
  `MeasureTheory.TendstoInDistribution` and `TendstoInDistribution.continuous_comp` (continuous
  mapping theorem).
- `Mathlib/Probability/ProductMeasure.lean`: `MeasureTheory.Measure.infinitePi_map_restrict` (the
  law of finitely many coordinates of an infinite product of probability measures).
- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `gaussianReal`,
  `ProbabilityTheory.gaussianReal_map_const_mul`.
- `Mathlib/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean`:
  `CFC.sqrt_eq_iff` (for `0 ≤ a` and `0 ≤ b`, `CFC.sqrt a = b ↔ b * b = a`).
- `Mathlib/Analysis/InnerProductSpace/Projection/FiniteDimensional.lean`:
  `Submodule.finrank_orthogonal_span_singleton` (the orthogonal complement of a nonzero vector in
  a space of dimension `m + 1` has dimension `m`).

### From Tau Ceti

- `TauCeti/Probability/Exchangeability/Family.lean`: `TauCeti.Probability.ExchangeableFamily μ X`
  (the law of `(X (k i))_i` is the same for any two injective selections `k`), with
  `TauCeti.Probability.blockLaw μ X k = μ.map (fun ω i ↦ X (k i) ω)` from
  `TauCeti/Probability/Process/PathLaw/Basic.lean`.
- `TauCeti/Probability/Distributions/ChiSquared/Basic.lean`:
  `TauCeti.Probability.chiSquaredMeasure` (the point mass at `0` for `0` degrees of freedom) and
  `TauCeti.Probability.isProbabilityMeasure_chiSquaredMeasure` (nonnegative degrees of freedom).
- `TauCeti/Probability/Distributions/Gaussian/Projection.lean`:
  `Submodule.map_norm_sq_starProjection_stdGaussian` (for a subspace `K` of a finite-dimensional
  real inner product space, `‖K.starProjection G‖²` under the standard Gaussian has the law
  `chiSquaredMeasure (finrank K)`).
- `TauCeti/Probability/Distributions/Gaussian/Multivariate.lean`:
  `TauCeti.Probability.multivariateGaussian_zero_eq_map_stdGaussian_sqrt` (`N(0, S)` is the image
  of the standard Gaussian under `CFC.sqrt S`, for every matrix `S`).
- `TauCeti/Probability/Moments/Covariance.lean`: `TauCeti.covMatrix` (the covariance matrix of a
  law on `EuclideanSpace ℝ ι`).

### From TauCetiRoadmap.MathematicalStatisticsNonparametric

- 3.1: the definition `rank` (copied verbatim); its statement on ranks of distinct entries (for
  injective `x : Fin n → ℝ`, `rank x i = (Tuple.sort x).symm i + 1`).
- 3.3: the definition `spearmanRho` (copied verbatim); `measure_card_gt_ge` (for independent
  `X i` with laws `P i` and `P i (Ioi θ₀) = 1/2`, the number of `i` with `θ₀ < X i` is at least `k`
  with probability `Σ_{k ≤ j ≤ n} C(n, j)/2ⁿ`).

### From TauCetiRoadmap.MathematicalStatisticsAsymptotic

- 1.2: `tendstoInDistribution_inv_sqrt_smul_sum_sub_euclidean` (for an i.i.d. sequence in
  `EuclideanSpace ℝ (Fin k)` with finite second moment, `n^{−1/2} Σ_{i<n} (X_i − E X_0)` converges
  in
  law to `multivariateGaussian 0 (covMatrix (law of X_0))`).

## References

- J. H. Skillings and G. A. Mack, *On the use of a Friedman-type statistic in balanced and
  unbalanced block designs*, Technometrics 23 (1981), 171–177,
  https://www.stat.cmu.edu/technometrics/80-89/VOL-23-02/v2302171.pdf (§2, p. 172: null variances
  and covariances of within-block ranks and the limit theorem, stated without proof; §3, p. 173:
  the complete-block statistic is Friedman's).
- J. Borkowski, lecture notes, §9.1 "Friedman's Test",
  https://math.montana.edu/jobo/thainp/ksampa.pdf (pp. 199–200: the statistic, its computational
  form, `W = χ²_F/(b (k − 1))` and the tie-corrected denominator `b² k (k² − 1) − b Σ (t³ − t)`).
