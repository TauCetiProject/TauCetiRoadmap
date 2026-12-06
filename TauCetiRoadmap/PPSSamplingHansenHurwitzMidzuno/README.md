# Roadmap: unequal-probability sampling: Hansen–Hurwitz, Des Raj, Murthy and Midzuno–Sen

**Summary.** A finite population of `N` units carries a study variable `y` with total
`Y = ∑ᵢ yᵢ`, and each unit has a selection probability `pᵢ`, the `pᵢ` summing to `1` (in
practice proportional to a known measure of size). This roadmap gives the exact theory of the
classical schemes that select units with unequal probabilities. Every statement is exact, for
every finite population allowed by its hypotheses; nothing is asymptotic.

The headline theorems are these.

- *Hansen–Hurwitz.* For `n ≥ 1` independent draws with probabilities `pᵢ`, every unit with
  `pᵢ = 0` having `yᵢ = 0`, the estimator
  `n⁻¹ ∑_r y_{(r)}/p_{(r)}` is unbiased for `Y`, its variance is `n⁻¹ ∑ᵢ pᵢ (yᵢ/pᵢ − Y)²`, which
  vanishes exactly when `y` is proportional to `p`, and for `n ≥ 2` it has an explicit unbiased
  variance estimator.
- *Des Raj.* For `n ≤ N` draws without replacement, each draw proportional to `p` among the units
  not yet drawn (all `pᵢ > 0`), Des Raj's terms `z_r` are each unbiased for `Y` and pairwise
  uncorrelated; their mean is unbiased for `n ≥ 1` and has an unbiased variance estimator for
  `n ≥ 2`; for two draws its variance is given in closed form.
- *Murthy.* For every law of ordered samples and every estimator of the ordered sample, averaging
  the estimator over the orderings of the same set of units keeps the mean and lowers the variance
  by exactly the mean squared difference of the two estimators. For two successive draws with all
  `pᵢ > 0` (and `N ≥ 2`), the average of Des Raj's estimator has an explicit form, variance and
  unbiased variance estimator.
- *Midzuno–Sen.* For `1 ≤ n ≤ N`, drawing one unit with probabilities `p` and then `n − 1` of the
  others uniformly gives a set of `n` units probability proportional to `∑_{i ∈ s} pᵢ`, explicit
  `πᵢ` and `πᵢⱼ`, and `πᵢπⱼ − πᵢⱼ ≥ 0` for distinct units, so the Sen–Yates–Grundy estimator is
  never negative. With `pᵢ` proportional to positive sizes `xᵢ`, the ratio estimator `(ȳ/x̄) X̄` is
  exactly unbiased for the mean `Ȳ`. Prescribed inclusion probabilities `πᵢ` summing to `n` are
  attained by such a design if and only if no `πᵢ` is below `(n − 1)/(N − 1)`.

Layer 1 is the foundation that Layer 5 uses: a design is a probability measure on the subsets of
the population, with first- and second-order inclusion probabilities `πᵢ` and `πᵢⱼ`, and the
mean and variance of the Horvitz–Thompson estimator `∑_{i ∈ s} yᵢ/πᵢ`, with its Sen–Yates–Grundy
form, are stated for every design, units of inclusion probability `0` included. These classical
identities are proved, with every `πᵢ > 0`, in outside libraries, credited in Scope. Layer 2 treats sampling with replacement, Layer 3 successive sampling
without replacement, Layer 4 the passage from ordered to unordered estimators, and Layer 5 the
Midzuno–Sen design. The ratio estimator is the one of RatioAndRegressionEstimators; the draws with
replacement use Tau Ceti's categorical law.

## Conventions

- The population is a finite type `U` with `N = Fintype.card U` units, `y : U → ℝ` and
  `Y = ∑ᵢ yᵢ`. Selection probabilities are a point `p` of Mathlib's standard simplex
  `StdSimplex ℝ≥0 U`, read in `ℝ` as `pᵢ`: `pᵢ ≥ 0` and `∑ᵢ pᵢ = 1`; so `N ≥ 1`. We write
  `aᵢ = yᵢ/pᵢ`, which is `0` when `pᵢ = 0` (Lean's `x/0 = 0`); Layer 2 assumes `yᵢ = 0` wherever
  `pᵢ = 0`, Layers 3 and 4 assume every `pᵢ > 0`.
- All estimators estimate the population total `Y`, except the ratio estimator of 5.2, which
  estimates the mean `Ȳ = Y/N`. Shalabh's notes [SH7] estimate `Ȳ` and divide the Hansen–Hurwitz,
  Des Raj and Murthy estimators by `N` (variances by `N²`).
- A design is a probability measure `D` on `Finset U`, with a measurable space on `Finset U` in
  which singletons are measurable (then every set of samples is measurable).
  `πᵢ = inclusionProb D i = D{s | i ∈ s}` and `πᵢⱼ = pairInclusionProb D i j = D{s | i ∈ s ∧ j ∈ s}`
  (so `πᵢᵢ = πᵢ`). A design has fixed size `n` if almost every sample has `n` units.
- `horvitzThompson D y s = ∑_{i ∈ s} yᵢ/πᵢ`, and `zᵢ = yᵢ/πᵢ`. With Lean's `x/0 = 0`, `zᵢ = 0`
  when `πᵢ = 0`. The Sen–Yates–Grundy estimator is
  `sygEstimator D y s = ½ ∑_{i ∈ s} ∑_{j ∈ s} (zᵢ − zⱼ)² (πᵢπⱼ − πᵢⱼ)/πᵢⱼ`; the terms with `i = j`
  vanish.
- Ordered samples are words `w : Fin n → U`, with the product measurable space of a measurable
  space on `U` in which singletons are measurable. `w r` is the unit drawn at draw `r`, counted
  from `0`.
- Draws with replacement have the law `ppsWithReplacement p n`, the product of `n` copies of Tau
  Ceti's `categoricalMeasure p`. `hansenHurwitz p y w = n⁻¹ ∑_r a_{w r}`.
- Successive sampling: `successiveProb p w = ∏_r p_{w r}/(1 − ∑_{t < r} p_{w t})` if `w` is
  injective, `0` otherwise, and `successiveLaw p n = ∑_w successiveProb p w · δ_w`. Des Raj's
  terms are `z_r(w) = ∑_{t < r} y_{w t} + y_{w r} (1 − ∑_{t < r} p_{w t})/p_{w r}` (`desRajTerm`),
  and `desRaj p y w = z̄ = n⁻¹ ∑_r z_r`. For `n = 0` both estimators are `0`.
- `unorderedEstimator μ t w` is the `μ`-weighted average of `t` over the words `v` with the same
  set of units as `w` (`Finset.univ.image v = Finset.univ.image w`); it is `0` when those words
  have `μ`-mass `0`.
- `midzunoDesign p n = ∑ᵢ pᵢ · (insert i)_* uniformOn {t | |t| = n − 1, i ∉ t}`: a first unit `i`
  drawn with probability `pᵢ`, then `n − 1` of the other units uniformly; `n − 1` is natural
  subtraction, and the theorems assume `1 ≤ n ≤ N`.
- `popMean`, `sampleMean` and `ratioEstimator y x s = (ȳ(s)/x̄(s)) X̄` are copied verbatim from
  RatioAndRegressionEstimators (Conventions and 3.1); `X̄ = popMean x`.

## Layer 1: designs and the Horvitz–Thompson estimator

### 1.1 Unbiasedness

`integral_horvitzThompson_eq_sum`: for every design,
`E[horvitzThompson D y] = ∑_{i : πᵢ ≠ 0} yᵢ`, the total over the units that some sample of
positive probability contains. In particular, if every `πᵢ > 0`, the estimator is unbiased for
`Y` (Horvitz and Thompson); its bias is in general `−∑_{i : πᵢ = 0} yᵢ`.

Route (proved here). Integrals against `D` are finite sums (`integral_fintype`, every function
being integrable by `Integrable.of_finite`). Exchanging the sums,
`E ∑_{i ∈ s} zᵢ = ∑ᵢ zᵢ ∑_{s ∋ i} D{s} = ∑ᵢ zᵢ πᵢ` (`sum_measureReal_singleton`), and
`zᵢ πᵢ = yᵢ` if `πᵢ ≠ 0`, `0` if `πᵢ = 0`. ([SH7], p. 25, for every `πᵢ > 0`.)

*Needs:* Mathlib `integral_fintype`, `Integrable.of_finite`, `sum_measureReal_singleton`.

**Checks.**
- For `N = 2`, `D = δ_{{0}}` and `y = (1, 3)`: `π = (1, 0)` and `E[horvitzThompson] = 1`, not
  `Y = 4`; unit `1` is never sampled.
- For the simple random sampling design `uniformOn {s | |s| = n}`, `n ≤ N`, the inclusion
  probabilities are `πᵢ = n/N` and `πᵢⱼ = n(n − 1)/(N(N − 1))` for `i ≠ j`, the values stated in
  MathematicalStatisticsFoundations 9.5; for `n ≥ 1` the estimator is `(N/n) ∑_{i ∈ s} yᵢ`.

### 1.2 Variance

`variance_horvitzThompson_eq_sum_sum`: for every design,
`Var[horvitzThompson D y] = ∑ᵢ ∑ⱼ (πᵢⱼ − πᵢπⱼ) zᵢ zⱼ`.

No positivity is needed: a unit with `πᵢ = 0` lies in almost no sample and has `zᵢ = 0`, and it
contributes to neither side. The usual statement assumes every `πᵢ > 0`.

Route (proved here). `horvitzThompson D y s = ∑ᵢ 1[i ∈ s] zᵢ`. Squaring and integrating as in 1.1,
`E[(∑_{i ∈ s} zᵢ)²] = ∑ᵢ ∑ⱼ zᵢ zⱼ D{s | i ∈ s ∧ j ∈ s} = ∑ᵢ ∑ⱼ πᵢⱼ zᵢ zⱼ`, and by 1.1's computation
`(E ∑_{i ∈ s} zᵢ)² = ∑ᵢ ∑ⱼ πᵢπⱼ zᵢ zⱼ`. Conclude with `variance_eq_sub` (every function is in `L²`,
`MemLp.of_discrete`). ([SH7], pp. 25–26.)

*Needs:* 1.1 (its route); Mathlib `variance_eq_sub`, `MemLp.of_discrete`.

### 1.3 The Sen–Yates–Grundy form

`variance_horvitzThompson_of_fixedSize`: for a design of fixed size `n`,
1. `Var[horvitzThompson D y] = ½ ∑ᵢ ∑ⱼ (πᵢπⱼ − πᵢⱼ)(zᵢ − zⱼ)²`;
2. if `πᵢⱼ > 0` for all `i ≠ j`, then `E[sygEstimator D y] = Var[horvitzThompson D y]`.

Route (proved here). 1: almost every sample has `n` units, so for each `i`,
`∑ⱼ πᵢⱼ = E[1[i ∈ s] |s|] = n πᵢ` and `∑ⱼ πⱼ = E|s| = n`; hence `∑ⱼ (πᵢⱼ − πᵢπⱼ) = 0`, the sum
running over all `j`, `j = i` included. Expanding `(zᵢ − zⱼ)² = zᵢ² + zⱼ² − 2zᵢzⱼ`, the squared
terms sum to `0` by this identity and its mirror in `i`, and what is left is
`∑ᵢ ∑ⱼ (πᵢⱼ − πᵢπⱼ) zᵢ zⱼ`, which is 1.2. 2: exchanging sums as in 1.1,
`E[sygEstimator D y] = ½ ∑ᵢ ∑ⱼ πᵢⱼ (zᵢ − zⱼ)² (πᵢπⱼ − πᵢⱼ)/πᵢⱼ`; the terms `i = j` vanish and for
`i ≠ j`, `πᵢⱼ > 0` cancels, which gives part 1. ([SH7], pp. 27–28 for part 1; p. 29 states the
estimator.)

*Needs:* 1.2; 1.1 (its route).

**Checks.**
- Fixed size is needed in 1: for `N = 2`, `D = ½ δ_∅ + ½ δ_{U}` and `y = (1, 3)`, the variance is
  `16` and the right side is `−4`.
- `πᵢⱼ > 0` is needed in 2: for `N = 2`, `D = ½ δ_{{0}} + ½ δ_{{1}}` (size `1`) and `y = (1, 3)`,
  the estimator is `0` on every sample while the variance is `4`.

### Examples

For simple random sampling of `n` from `N ≥ 2` units, `1 ≤ n ≤ N`, part 1 of 1.3 reads
`(N²/n)(1 − n/N) S_Y²` with `S_Y²` the population variance of divisor `N − 1`: the classical
variance of `N ȳ`.

### Dependencies

Mathlib.

## Layer 2: sampling with replacement

### 2.1 The Hansen–Hurwitz estimator

`moments_hansenHurwitz`: if `yᵢ = 0` for every unit with `pᵢ = 0`, and `n ≥ 1`, then under
`ppsWithReplacement p n`,
1. `E[hansenHurwitz p y] = Y`;
2. `Var[hansenHurwitz p y] = n⁻¹ ∑ᵢ pᵢ (aᵢ − Y)²`;
3. `Var[hansenHurwitz p y] = n⁻¹ (∑ᵢ yᵢ²/pᵢ − Y²)`;
4. `Var[hansenHurwitz p y] = 0` if and only if `yᵢ = Y pᵢ` for every unit;
5. if `n ≥ 2`, `(n(n − 1))⁻¹ ∑_r (a_{w r} − hansenHurwitz p y w)²` has expectation
   `Var[hansenHurwitz p y]`.

Route (proved here). The coordinates `w ↦ w r` are independent under the product measure
(`iIndepFun_pi`) and each has law `categoricalMeasure p` (`Measure.pi_map_eval`). So the
`a_{w r}` are independent, each with mean `∑ᵢ pᵢ aᵢ = Y` (`pᵢ aᵢ = yᵢ`: for `pᵢ = 0` both are
`0` by the hypothesis) and variance `σ² = ∑ᵢ pᵢ (aᵢ − Y)² = ∑ᵢ yᵢ²/pᵢ − Y²`
(`integral_categoricalMeasure`; `pᵢ aᵢ² = yᵢ²/pᵢ`, both `0` when `pᵢ = 0`). 1: linearity. 2 and 3:
`Var(∑_r a_{w r}) = n σ²` (`IndepFun.variance_sum`), divided by `n²`. 4: by 2, `σ² = 0` if and
only if `pᵢ (aᵢ − Y)² = 0` for every `i`, that is, `yᵢ = pᵢ aᵢ = Y pᵢ` where `pᵢ > 0`; where
`pᵢ = 0`, `yᵢ = 0 = Y pᵢ` by the hypothesis. 5: `E a_{w r}² = σ² + Y²` and
`E[hansenHurwitz²] = σ²/n + Y²`, so
`E ∑_r (a_{w r} − hansenHurwitz)² = nσ² + nY² − σ² − nY² = (n − 1)σ²`; divide by
`n(n − 1)`. ([SH7], pp. 6–8.)

*Needs:* Tau Ceti `categoricalMeasure`, `integral_categoricalMeasure`; Mathlib `iIndepFun_pi`,
`Measure.pi_map_eval`, `IndepFun.variance_sum`, `variance_eq_sub`, `MemLp.of_discrete`.

**Checks.**
- `n ≥ 2` is needed in 5: for `n = 1`, `p = (1/4, 3/4)` and `y = (1, 1)`, the estimate is `0` on
  every sample (divisor `0`) while the variance is `4/3`.
- `n ≥ 1` is needed in 1: for `n = 0` the estimator is `0`.
- The hypothesis on units with `pᵢ = 0` is needed in 1: for `p = (1, 0)` and `y = (1, 3)` the
  estimator is `1` on every sample, while `Y = 4`.
- Equal probabilities `pᵢ = 1/N`: the estimator is `N ȳ` with `ȳ` the mean of the `n` draws, and
  the variance is `N² σ_y²/n` with `σ_y²` the population variance of divisor `N`. For
  `y = (1, 2, 4, 9)` and `n = 2` both are `76`.

### Examples

For `N = 4`, `p = (1/10, 2/10, 3/10, 4/10)` and `y = (3, 1, 4, 6)` (`Y = 14`, `a = (30, 5, 40/3,
15)`), two draws with replacement give `Var[hansenHurwitz] = 127/6`.

### Dependencies

Mathlib; Tau Ceti (`categoricalMeasure`).

## Layer 3: successive sampling without replacement

### 3.1 The successive-sampling law

`successiveLaw_isProbabilityMeasure_and_map`: if every `pᵢ > 0` and `n ≤ N`, then
`successiveLaw p n` is a probability measure, and for `m ≤ n` its image under `w ↦ w ∘ Fin.castLE`
(the first `m` draws) is `successiveLaw p m`.

Route (proved here). For an injective word `w`, each factor `p_{w r}/(1 − ∑_{t < r} p_{w t})` is
positive: the units `w 0, …, w r` are distinct, so `∑_{t < r} p_{w t} ≤ 1 − p_{w r} < 1`. Let `v`
be an injective word of length `m < N` and `P_v = ∑_t p_{v t}`. The units outside the range of `v`
exist and have total probability `1 − P_v > 0`, so the masses `p_u/(1 − P_v)`, `u` outside the
range, sum to `1`. Appending `u` to `v` gives
`successiveProb p (Fin.snoc v u) = successiveProb p v · p_u/(1 − P_v)` for `u` outside the range
(`Fin.prod_univ_castSucc`) and `0` otherwise (the word is not injective); appending to a
non-injective word gives `0`. Hence for `m + 1 ≤ N` the sum of `successiveProb p` over the words
of length `m + 1` with first `m` draws `v` is `successiveProb p v`, which is the map statement for
dropping one draw (`Measure.map_dirac`, `measurable_of_countable`); compose for `m ≤ n`. The law of
length `0` is the point mass at the empty word (empty product `1`); taking `m = 0` gives total mass
`1`. ([SH7], pp. 9, 15, for the draw probabilities.)

*Needs:* Mathlib `Fin.prod_univ_castSucc`, `Measure.map_dirac`, `measurable_of_countable`,
`Pi.instMeasurableSingletonClass`.

**Checks.**
- `n ≤ N` is needed: for `n = N + 1` no word is injective and the law is the zero measure.

### 3.2 Des Raj's ordered estimator

`moments_desRaj`: if every `pᵢ > 0` and `n ≤ N`, then under `successiveLaw p n`,
1. `E z_r = Y` for every draw `r`;
2. `Cov(z_r, z_{r'}) = 0` for `r ≠ r'`;
3. if `n ≥ 1`, `E[desRaj p y] = Y`;
4. if `n ≥ 2`, `(n(n − 1))⁻¹ ∑_r (z_r − z̄)²` has expectation `Var[desRaj p y]`.

Route (proved here). 1: `z_r` depends only on the first `r + 1` draws; by 3.1 its expectation is
taken under `successiveLaw p (r + 1)`, whose words are `Fin.snoc v u` with `v` of length `r`.
For fixed injective `v`, with `P_v = ∑_t p_{v t}`, the sum
`∑_{u ∉ range v} (p_u/(1 − P_v)) (∑_t y_{v t} + y_u (1 − P_v)/p_u)` equals
`∑_t y_{v t} + ∑_{u ∉ range v} y_u = Y`, because the masses `p_u/(1 − P_v)` sum to `1` (3.1's
route); averaging over `v` gives `Y`.
2: for `r < r'`, compute under `successiveLaw p (r' + 1)`: `z_r` is a function of the first
`r' ` draws `v`, and the inner sum over the last draw `u` gives `E[z_r z_{r'}] = E[z_r · Y] = Y²`;
with 1 and `covariance_eq_sub`, the covariance is `0`. 3: linearity. 4: by 2,
`E[z_r z_{r'}] = Y²` for the `n(n − 1)` ordered pairs `r ≠ r'`, so
`E[z̄² − (n(n − 1))⁻¹ ∑_{r ≠ r'} z_r z_{r'}] = E z̄² − Y² = Var z̄`, and since
`(∑_r z_r)² = ∑_r z_r² + ∑_{r ≠ r'} z_r z_{r'}`, the bracket equals `(n(n − 1))⁻¹ ∑_r (z_r − z̄)²`.
([SH7], pp. 10–11 and 14–17.)

*Needs:* 3.1; Mathlib `covariance_eq_sub`, `variance_eq_sub`, `MemLp.of_discrete`,
`integral_fintype`.

**Checks.**
- The plain `a_{w 1}` of the second draw is biased ([SH7], p. 9): for `N = 4`,
  `p = (1/10, 2/10, 3/10, 4/10)`, `y = (3, 1, 4, 6)` and two draws, `E a_{w 1} = 3551/252`, while
  `Y = 14`; `z_1 = y_{w 0} + (1 − p_{w 0}) a_{w 1}` has mean `14`.
- For `n = 2` the estimate of part 4 is `(1 − p_{w 0})² (a_{w 0} − a_{w 1})²/4`.

### 3.3 The variance for two draws

`variance_desRaj_two`: if every `pᵢ > 0` and `N ≥ 2`, then under `successiveLaw p 2`,
`Var[desRaj p y] = (1 − ½ ∑ᵢ pᵢ²) · ½ ∑ᵢ pᵢ (aᵢ − Y)² − ¼ ∑ᵢ pᵢ² (aᵢ − Y)²`.

The first term is the variance of the Hansen–Hurwitz estimator with two draws times
`1 − ½ ∑ᵢ pᵢ²`, and the second term is a further reduction.

Route (proved here; [SH7], pp. 12–13, reaches the same formula by direct expansion). By 3.2 part
2, `Var z̄ = ¼ (Var z_0 + Var z_1)`. `z_0 = a_{w 0}` has variance `∑ᵢ pᵢ (aᵢ − Y)²`. Given the
first draw `i`, `z_1 − Y = (1 − pᵢ) a_{w 1} − (Y − yᵢ)`, and `(1 − pᵢ) a_{w 1}` has conditional
mean `∑_{j ≠ i} pⱼ aⱼ = Y − yᵢ`; so `E[(z_1 − Y)² | i] = (1 − pᵢ) ∑_{j ≠ i} pⱼ aⱼ² − (Y − yᵢ)²`.
Write `Q = ∑ᵢ pᵢ²` and `S = ∑ᵢ pᵢ aᵢ²`. Averaging over `i` with weights `pᵢ`,
`Var z_1 = S(1 − Q) − ∑ᵢ pᵢ²(1 − pᵢ) aᵢ² − Y² + 2Y ∑ᵢ pᵢ² aᵢ − ∑ᵢ pᵢ³ aᵢ²
= S(1 − Q) − Y² − ∑ᵢ pᵢ² aᵢ² + 2Y ∑ᵢ pᵢ² aᵢ`, using `∑ᵢ pᵢ yᵢ = ∑ᵢ pᵢ² aᵢ`. Expanding the
claimed right side `(1 − Q) ∑ᵢ pᵢ (aᵢ − Y)² − ∑ᵢ pᵢ² (aᵢ − Y)²` with `∑ᵢ pᵢ (aᵢ − Y)² = S − Y²`
gives the same expression for `Var z_1`; add `Var z_0` and divide by `4`.

*Needs:* 3.1, 3.2; Mathlib `variance_eq_sub`, `integral_fintype`.

**Checks.**
- `N = 2`, `p = (1/4, 3/4)`, `y = (1, 2)`: two draws take both units, but the estimator still
  depends on the order, `z̄ = 7/2` on `(0, 1)` and `17/6` on `(1, 0)`; both sides equal `1/12`.
- `N = 4`, `p = (1/10, 2/10, 3/10, 4/10)`, `y = (3, 1, 4, 6)`: both sides equal `1979/120`, below
  the Hansen–Hurwitz value `127/6` of Layer 2.

### Examples

Dividing by `N² = 16`, the value `1979/120` of the last Check becomes `1979/1920`, the variance of
Des Raj's estimator of the mean `Ȳ`.

### Dependencies

Mathlib.

## Layer 4: ordered and unordered estimators

### 4.1 Averaging over orderings

`integral_and_variance_unorderedEstimator`: for every probability measure `μ` on words of length
`n` and every `t`, with `t_u = unorderedEstimator μ t`,
1. `E t_u = E t`;
2. `Var t = Var t_u + E[(t − t_u)²]`.

So `Var t_u ≤ Var t`, with equality exactly when `t = t_u` on every word of positive mass, that
is, when `t` does not depend on the order of its units there.

This is the law of total variance (Mathlib `integral_condVar_add_variance_condExp`) for the
σ-algebra of events that depend only on the set of units, `t_u` being the conditional
expectation of `t` given that set; the route proves the finite identity directly, without
identifying the conditional expectation.

Route (proved here; [SH7], pp. 18–20). Group the words by their set of units `S`: on the class
`C_S`, of mass `m_S`, `t_u = m_S⁻¹ ∑_{v ∈ C_S} μ{v} t(v)`; classes of mass `0` contribute to no
expectation. 1: `E t_u = ∑_S m_S t_u(S) = ∑_S ∑_{v ∈ C_S} μ{v} t(v) = E t`. 2: in the same way
`E[t t_u] = ∑_S t_u(S) ∑_{v ∈ C_S} μ{v} t(v) = ∑_S m_S t_u(S)² = E t_u²`, so
`E[(t − t_u)²] = E t² − E t_u²`, which by 1 and `variance_eq_sub` is `Var t − Var t_u`.

*Needs:* Mathlib `integral_fintype`, `variance_eq_sub`, `MemLp.of_discrete`.

### 4.2 Murthy's estimator for two draws

`murthy_two`: if every `pᵢ > 0` and `N ≥ 2`, then with `μ = successiveLaw p 2` and
`m = unorderedEstimator μ (desRaj p y)`,
1. `m(w) = ((1 − pⱼ) aᵢ + (1 − pᵢ) aⱼ)/(2 − pᵢ − pⱼ)` for every word `w = (i, j)` with `i ≠ j`;
2. `Var m = ½ ∑ᵢ ∑ⱼ pᵢpⱼ (1 − pᵢ − pⱼ)/(2 − pᵢ − pⱼ) · (aᵢ − aⱼ)²`;
3. with `i = w 0` and `j = w 1`, the estimate
   `(1 − pᵢ − pⱼ)(1 − pᵢ)(1 − pⱼ)/(2 − pᵢ − pⱼ)² · (aᵢ − aⱼ)²` has expectation `Var m`.

By 4.1 and 3.2, `m` is unbiased for `Y` and `Var m ≤ Var[desRaj p y]`.

Route (proved here). 1: the words with units `{i, j}` are `(i, j)` and `(j, i)`, of masses
`pᵢpⱼ/(1 − pᵢ)` and `pⱼpᵢ/(1 − pⱼ)` (positive since `N ≥ 2` and all `p > 0` give `pᵢ < 1`). Des
Raj's estimator is `½((1 + pᵢ) aᵢ + (1 − pᵢ) aⱼ)` on `(i, j)` and `½((1 + pⱼ) aⱼ + (1 − pⱼ) aᵢ)`
on `(j, i)`; their average with weights proportional to `1 − pⱼ` and `1 − pᵢ` is the stated
expression ([SH7], pp. 21–22). 2: write `m(s) = ∑_{k ∈ s} b_{s,k} y_k` with
`b_{s,i} = (1 − pⱼ)/(pᵢ (2 − pᵢ − pⱼ))` on `s = {i, j}`; let
`q(s) = pᵢpⱼ(2 − pᵢ − pⱼ)/((1 − pᵢ)(1 − pⱼ))` be the probability of the set `s`, and
`e_{kl} = ∑_{s ∋ k, l} q(s) b_{s,k} b_{s,l}`. Since `m` is unbiased
for every `y`, `∑_{s ∋ k} q(s) b_{s,k} = 1`, and `Var m = ∑_k ∑_l (e_{kl} − 1) y_k y_l`. On every
sample `∑_{l ∈ s} b_{s,l} p_l = 1`, so `∑_l e_{kl} p_l = 1` and `∑_l (e_{kl} − 1) p_l = 0`.
For a symmetric `d` with `∑_l d_{kl} p_l = 0`,
`∑_k ∑_l d_{kl} y_k y_l = −½ ∑_k ∑_l d_{kl} p_k p_l (a_k − a_l)²` (expand the square). For
`k ≠ l` and `s = {k, l}`, `e_{kl} = q(s) b_{s,k} b_{s,l} = 1/(2 − p_k − p_l)`, so
`d_{kl} = −(1 − p_k − p_l)/(2 − p_k − p_l)`; the diagonal terms vanish. 3: the integrand is
symmetric in the two draws, so its expectation is the sum over `i < j` of `q({i, j})` times its
value at `(i, j)`, which is the sum over `i < j` of the summand of 2 times `2`, the right side
of 2. ([SH7], p. 24, states 2 and 3.)

*Needs:* 4.1, 3.2 (part 3), 3.1; Mathlib `integral_fintype`, `variance_eq_sub`.

**Checks.**
- `N = 4`, `p = (1/10, 2/10, 3/10, 4/10)`, `y = (3, 1, 4, 6)`: `Var m = 1673387/111384`, Des Raj's
  variance is `1979/120`, and their difference `204401/139230` is `E[(desRaj − m)²]`, as 4.1 says.
- `N = 2`: `1 − p₀ − p₁ = 0`, so `Var m = 0`: both units are always drawn and `m = Y`.

### Examples

For `p = (1/3, 1/3, 1/3)` the masses of the two orders agree, `m` is the plain average of Des Raj's
estimator over the two orders, `(a_i + a_j)/2 = (3/2)(yᵢ + yⱼ)`, the usual estimator `N ȳ` of
simple random sampling of two units.

### Dependencies

Layer 3. Mathlib.

## Layer 5: the Midzuno–Sen design

### 5.1 Selection and inclusion probabilities

`midzunoDesign_inclusionProb`: for `1 ≤ n ≤ N`,
1. `midzunoDesign p n` is a probability measure;
2. a set `s` of `n` units has probability `(∑_{i ∈ s} pᵢ)/C(N − 1, n − 1)`;
3. `πᵢ = pᵢ + (1 − pᵢ)(n − 1)/(N − 1)`;
4. for `i ≠ j`, `πᵢⱼ = (n − 1)/(N − 1) · (pᵢ + pⱼ) + (1 − pᵢ − pⱼ)(n − 1)(n − 2)/((N − 1)(N − 2))`;
5. for `i ≠ j`, `πᵢπⱼ − πᵢⱼ = (N − n)/(N − 1)² · ((N − n) pᵢpⱼ + (n − 1)/(N − 2) · (1 − pᵢ − pⱼ))`.

The formulas are read with Lean's `x/0 = 0`. They need no `N ≥ 2` or `N ≥ 3`: for `N = 1` part 3
reads `πᵢ = pᵢ = 1`, and for `N = 2` the terms with `N − 2` in a denominator are multiplied by
`1 − pᵢ − pⱼ = 0`.

Route (proved here; [SH7], pp. 29–31, for 3, 4 and 5 with `N ≥ 3`). 1: each
`uniformOn {t | |t| = n − 1, i ∉ t}` is a probability measure (the set is finite and nonempty
since `n − 1 ≤ N − 1`; `isProbabilityMeasure_uniformOn`), its image under the measurable map
`insert i` (`measurable_of_countable`) is one, and `∑ᵢ pᵢ = 1`. 2: by `Measure.map_apply` and
`uniformOn_apply_finset`, the `i`-th summand gives `s` mass `pᵢ/C(N − 1, n − 1)` if `i ∈ s` (the
only `t` is `s \ {i}`) and `0` otherwise. 3 and 4: every sample has `n` units. If `n = 1` the
samples are singletons, `πᵢ = pᵢ` and `πᵢⱼ = 0`, as the formulas say. If `n ≥ 2` (so `N ≥ 2`),
sum 2 over the samples containing `i` (respectively `i` and `j`): a unit `k ≠ i` lies in
`C(N − 2, n − 2)` of the `C(N − 1, n − 1)` samples of size `n` containing `i`, a fraction
`(n − 1)/(N − 1)`; for `N ≥ 3`, a unit `k ∉ {i, j}` lies in `C(N − 3, n − 3)` of the
`C(N − 2, n − 2)` samples containing `i` and `j`, a fraction `(n − 2)/(N − 2)`, and the units
outside `{i, j}` have total `1 − pᵢ − pⱼ`; for `N = 2`, `n = 2` the only sample is `U`. 5: with
`A = (n − 1)/(N − 1)` and `B = (n − 2)/(N − 2)`, 3 is `πᵢ = A + (1 − A) pᵢ` and 4 is
`πᵢⱼ = A(pᵢ + pⱼ) + AB(1 − pᵢ − pⱼ)`, so
`πᵢπⱼ − πᵢⱼ = (1 − A)² pᵢpⱼ + A(A − B)(1 − pᵢ − pⱼ)`, and for `N ≥ 3`, `1 − A = (N − n)/(N − 1)`
and `A − B = (N − n)/((N − 1)(N − 2))`. For `N = 2`: `n = 1` gives `pᵢpⱼ` on both sides and
`n = 2` gives `0`.

*Needs:* Mathlib `isProbabilityMeasure_uniformOn`, `uniformOn_apply_finset`, `Measure.map_apply`,
`measurable_of_countable`, `Finset.card_powersetCard`.

**Checks.**
- `N = 5`, `n = 3`, `p = (1/10, 2/10, 3/10, 1/10, 3/10)`: the sample `{0, 1, 2}` has probability
  `(6/10)/6 = 1/10`; `π = (11/20, 3/5, 13/20, 11/20, 13/20)` (sum `3`); `π₀₁ = 4/15` and
  `π₀π₁ − π₀₁ = 19/300`.
- `n = 1` is ordinary selection of one unit with probabilities `p`; `n = N` is the census,
  `πᵢ = 1`.

### 5.2 The ratio estimator is unbiased

`integral_ratioEstimator_midzunoDesign`: if every `xᵢ > 0`, `pᵢ = xᵢ/∑ⱼ xⱼ` for every unit and
`1 ≤ n ≤ N`, then `E[ratioEstimator y x] = Ȳ` under `midzunoDesign p n`.

Route (proved here; [SH7], p. 30, gives the selection probability 5.1 part 2, and the
unbiasedness is its consequence). Write `X = ∑ⱼ xⱼ`, `C = C(N − 1, n − 1)`, `x_s = ∑_{i ∈ s} xᵢ`,
`y_s = ∑_{i ∈ s} yᵢ`. On a sample of `n` units, `ratioEstimator y x s = (y_s/x_s)(X/N)` (the
factors `1/n` cancel, `x_s > 0`), and by 5.1 part 2 the sample has probability `x_s/(X C)`. So
`E[ratioEstimator y x] = ∑_{|s| = n} (x_s/(XC))(y_s/x_s)(X/N) = (1/(NC)) ∑_{|s| = n} y_s`. Each unit
lies in `C` of the samples of size `n`, so the last sum is `C Y`, and the expectation is `Y/N`.

*Needs:* 5.1; RatioAndRegressionEstimators (`ratioEstimator`, `sampleMean`, `popMean`).

**Checks.**
- `xᵢ > 0` is needed: for `N = 3`, `x = (1, 0, 2)`, `y = (1, 4, 2)` and `n = 1`, the unit with
  `x = 0` is never drawn and the expectation is `1`, while `Ȳ = 7/3`.
- Under simple random sampling the ratio estimator is biased: for `N = 2`, `n = 1`, `x = (1, 3)`,
  `y = (2, 2)`, its mean is `8/3 ≠ 2`; under the Midzuno–Sen design with `p = (1/4, 3/4)` it is `2`.
- `N = 5`, `n = 3`, `x = (1, 2, 3, 1, 3)`, `y = (2, 3, 7, 1, 9)`: the mean is `22/5 = Ȳ` under the
  Midzuno–Sen design and `2593/600` under simple random sampling.

### 5.3 The Sen–Yates–Grundy estimator is nonnegative

`sygEstimator_midzunoDesign`: for `1 ≤ n ≤ N`,
1. `sygEstimator (midzunoDesign p n) y s ≥ 0` for every sample `s`;
2. if moreover every `pᵢ > 0` and `n ≥ 2`, its expectation is the variance of the
   Horvitz–Thompson estimator under `midzunoDesign p n`.

Route (proved here; [SH7], p. 31, states 1 through 5.1 part 5). 1: in each term the factor
`(zᵢ − zⱼ)²` is `≥ 0`, `πᵢⱼ ≥ 0`, and for `i ≠ j`, `πᵢπⱼ − πᵢⱼ ≥ 0` by 5.1 part 5: `N − n ≥ 0`,
`(n − 1)/(N − 2) ≥ 0`, and `1 − pᵢ − pⱼ ≥ 0` because `i ≠ j`. 2: the design has fixed size `n`
(every sample in the support of a summand is `insert i t` with `|t| = n − 1` and `i ∉ t`), and
for `i ≠ j` part 4 of 5.1 gives `πᵢⱼ ≥ (n − 1)/(N − 1) · (pᵢ + pⱼ) > 0`; apply 1.3.

*Needs:* 5.1, 1.3.

**Checks.**
- `pᵢ > 0` is needed in 2: for `N = 3`, `n = 2`, `p = (1, 0, 0)` and `y = (0, 1, 5)`,
  `π₁₂ = 0`, the estimator is `0` on every sample, and the variance is `16`.
- `n ≥ 2` is needed in 2: for `n = 1`, `N = 3`, `p = (1/2, 1/4, 1/4)` and `y = (1, 1, 1)`, every
  `πᵢⱼ = 0`, the estimator is `0`, and the variance is `1`.

### 5.4 Prescribed inclusion probabilities

`exists_midzunoDesign_inclusionProb_eq_iff`: let `1 ≤ n ≤ N` and `π : U → ℝ` with `∑ᵢ πᵢ = n`.
1. Some `p` gives `midzunoDesign p n` the inclusion probabilities `π` if and only if
   `πᵢ ≥ (n − 1)/(N − 1)` for every unit.
2. If `n < N` and `midzunoDesign p n` has inclusion probabilities `π`, then
   `pᵢ = ((N − 1) πᵢ − (n − 1))/(N − n)` for every unit.

[SH7], p. 31, says that revised probabilities can be computed so that the inclusion
probabilities are proportional to given sizes; 1 adds the condition under which this is
possible.

Route (proved here). Write `A = (n − 1)/(N − 1)` (`0` when `N = 1`); by 5.1 part 3,
`πᵢ = A + (1 − A) pᵢ` with `0 ≤ A ≤ 1`. Only if: `(1 − A) pᵢ ≥ 0`. If, for `n < N`: then
`A < 1`; set `Pᵢ = ((N − 1) πᵢ − (n − 1))/(N − n)`, which is `≥ 0` by the condition, and
`∑ᵢ Pᵢ = ((N − 1) n − N(n − 1))/(N − n) = 1`; so `P` is a point of the simplex, and
`A + (1 − A) Pᵢ = πᵢ`. If, for `n = N`: the condition and `∑ᵢ πᵢ = N` force `πᵢ = 1` for every
unit (for `N = 1` by the sum alone), and every `p` gives `πᵢ = 1`. 2: solve
`πᵢ = A + (1 − A) pᵢ` with `1 − A = (N − n)/(N − 1) ≠ 0`.

*Needs:* 5.1.

**Checks.**
- `N = 5`, `n = 3`, `π = (1/10, 4/10, 9/10, 8/10, 8/10)` (sum `3`): `π₀ < 1/2`, and the formula
  of 2 gives `P = (−4/5, −1/5, 4/5, 3/5, 3/5)`, not a probability vector.
- `N = 5`, `n = 3`, `π = (1/2, 1/2, 7/10, 1/2, 4/5)`: `P = (0, 0, 2/5, 0, 3/5)`, and the design
  with these `P` has inclusion probabilities `π`; the units with `πᵢ = 1/2` enter only through
  the uniform part.

### Examples

In the example of 5.1, every `πᵢ ≥ 1/2 = (n − 1)/(N − 1)`, as 5.4 requires, and the
Sen–Yates–Grundy estimator is nonnegative on each of the ten samples.

### Dependencies

Layer 1. Mathlib. RatioAndRegressionEstimators (definitions).

## Scope and ownership

This roadmap owns the general vocabulary of design-based sampling on a finite type: a design as a
probability measure on `Finset U`, first- and second-order inclusion probabilities, the
Horvitz–Thompson estimator and the Sen–Yates–Grundy estimator (Layer 1); the Hansen–Hurwitz
estimator (Layer 2); the successive-sampling law and Des Raj's ordered estimator (Layer 3); the
unordered estimator of an ordered one and Murthy's estimator (Layer 4); and the Midzuno–Sen design
(Layer 5).

Taken from other roadmaps and not restated:

- RatioAndRegressionEstimators owns `popMean`, `sampleMean` and `ratioEstimator`, copied verbatim
  here for 5.2, and the exact theory of the ratio estimator under simple random sampling.
- MathematicalStatisticsFoundations 9.5 defines simple random sampling as
  `uniformOn {s : Finset (Fin N) | s.card = n}` and states, in prose, its inclusion probabilities
  `n/N` and `n(n − 1)/(N(N − 1))`; with the definitions of Layer 1 these are `πᵢ` and `πᵢⱼ` of
  that design (Check of 1.1). Its 4.2 (Rao–Blackwell) improves an estimator by conditioning on a
  sufficient statistic; 4.1 here is the exact finite identity for conditioning on the set of
  units, proved directly.

Already in the libraries and consumed: the categorical law on a finite type with its integrals
(Tau Ceti `categoricalMeasure`); product measures and independence of coordinates, finite-sum
integrals, variance and covariance, the uniform measure on a finite set (Mathlib). Mathlib's law
of total variance is the abstract form of 4.1 (see 4.1).

Related formal work, credited and not used. The Horvitz–Thompson identities of Layer 1 are proved,
with every `πᵢ > 0`, in four outside libraries, none a dependency of Tau Ceti; Layer 1 states them
here, for every design and in its own shape (1.1 as the mean `∑_{i : πᵢ ≠ 0} yᵢ`, 1.2 in the
`zᵢ`, 1.3 with the estimator), because Layer 5 needs them. bjbraams/lean-CKSD (commit `4034e12`, Apache-2.0),
`CKSD/LinearModels/SurveySampling.lean`: `CKSD.integral_horvitzThompson`,
`CKSD.variance_horvitzThompson` and `CKSD.variance_horvitzThompson_eq_sen_yates_grundy`, for a
probability measure on `Finset (Fin N)` with every `πᵢ > 0`, and
`CKSD.integral_horvitzThompsonVarianceEstimator` (the Horvitz–Thompson variance estimator, every
`πᵢⱼ > 0`). Its `CKSD.inclusionProb`, `CKSD.jointInclusionProb` and `CKSD.horvitzThompson`
(on `Finset (Fin N)`) have the same bodies as `inclusionProb`, `pairInclusionProb` and
`horvitzThompson` here, and Stat-Lean's `horvitzThompson` (below) has the same body on its own
design type: `D{s | i ∈ s}`, `D{s | i ∈ s ∧ j ∈ s}` and `∑_{i ∈ s} yᵢ/πᵢ` are the definitions of
Horvitz and Thompson, and a design as a measure on `Finset U` is the model in which
RatioAndRegressionEstimators and MathematicalStatisticsFoundations take simple random sampling to
be `uniformOn {s | s.card = n}`, so that it is an instance of Layer 1. facebookresearch/atlas-lean (commit `9b10bd3`),
`MathlibExt/Probability/Sampling/HorvitzThompson.lean` and `HorvitzThompsonVariance.lean` in the
same folder, namespace `MathlibExt.Probability.Sampling`: `integral_horvitzThompsonTotal`,
`variance_horvitzThompsonTotal`, `variance_horvitzThompsonTotal_fixed` and
`integral_senYatesGrundyEstimate_eq_variance`, for a `PMF` on finsets with every `πᵢ > 0`.
google-deepmind/formal-papers (commit `91adefe`),
`PaperLib/Statistics/SurveySampling/HorvitzThompsonNeyman/HorvitzThompsonAllocation.lean`:
`Statistics.KrigingHorvitzResolution.horvitzThompson_unbiased`,
`Statistics.KrigingHorvitzResolution.horvitzThompson_variance`,
`Statistics.KrigingHorvitzResolution.senYatesGrundy_variance` and
`Statistics.KrigingHorvitzResolution.sygVarianceEstimator_unbiased`. StatLean/Stat-Lean (commit
`b972a08`, Apache-2.0), `StatLean/ExperimentalDesign/SurveySampling/HorvitzThompson.lean`:
`StatLean.ExperimentalDesign.horvitzThompson_unbiased` and
`StatLean.ExperimentalDesign.horvitzThompson_variance`. No Hansen–Hurwitz, successive-sampling, Des Raj, Murthy or
Midzuno–Sen result was found in these libraries; pmaronow/llm-audit-lean (commit `46b3e3f`) has a
Des Raj difference estimator for cluster-randomised experiments
(`AronowAudit/P020/P020_Design.lean`, `des_raj_unbiased`), a
different estimator. Tau Ceti at commit `9704c2d`, later than the pin, has the inclusion
probabilities of uniform samples (`TauCeti/Probability/Distributions/Uniform/Finite/Inclusion.lean`)
and nothing on unequal-probability designs.

Not treated:

- Sampford's and Brewer's fixed-size designs with inclusion probabilities proportional to size,
  the Rao–Hartley–Cochran scheme, and the existence of a fixed-size design for arbitrary
  prescribed inclusion probabilities; 5.4 gives it for the Midzuno–Sen design under its condition.
- The selection procedures (cumulative totals, Lahiri's acceptance–rejection method), which are
  algorithms.
- The variance of Des Raj's estimator for more than two draws, and Murthy's estimator in closed
  form for more than two draws.
- Comparisons of sampling with and without replacement beyond Layers 3 and 4, and the
  Horvitz–Thompson variance estimator `∑∑ (πᵢⱼ − πᵢπⱼ)/πᵢⱼ · zᵢzⱼ`.
- Selection of clusters with probabilities proportional to their sizes: it is 2.1 applied to the
  cluster totals.
- Asymptotic statements (central limit theorems for these estimators).

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.integral_fintype` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): on a
  finite type with measurable singletons, for integrable `f`, `∫ f dμ = ∑ₓ μ.real {x} • f x`.
  `MeasureTheory.Integrable.of_finite`: on a finite type with measurable singletons and a finite
  measure, every function is integrable. `MeasureTheory.MemLp.of_discrete`: on a finite discrete
  measurable space with a finite measure, every function is in `Lᵖ`.
- `MeasureTheory.sum_measureReal_singleton`: with measurable singletons and a σ-finite measure,
  `∑_{b ∈ s} μ.real {b} = μ.real s`.
- `ProbabilityTheory.variance_eq_sub`: for a probability measure and `X ∈ L²`,
  `Var X = E[X²] − (E X)²`. `ProbabilityTheory.covariance_eq_sub`: for a probability measure and
  `X, Y ∈ L²`, `cov[X, Y] = E[X Y] − E X E Y`. `ProbabilityTheory.IndepFun.variance_sum`: for
  pairwise independent `L²` variables, the variance of the sum is the sum of the variances.
- `ProbabilityTheory.iIndepFun_pi`: for probability measures `μᵢ` and a.e.-measurable `Xᵢ`, the
  functions `ω ↦ Xᵢ (ω i)` are independent under `Measure.pi μ`.
  `MeasureTheory.Measure.pi_map_eval`: the image of `Measure.pi μ` under evaluation at `i` is
  `(∏_{j ≠ i} μⱼ univ) • μᵢ`.
- `ProbabilityTheory.isProbabilityMeasure_uniformOn`: for a finite nonempty set and measurable
  singletons, `uniformOn s` is a probability measure. `ProbabilityTheory.uniformOn_apply_finset`:
  `uniformOn s t = |s ∩ t|/|s|` for finsets.
- `MeasureTheory.Measure.map_apply`: for measurable `f` and measurable `s`,
  `(map f μ) s = μ (f⁻¹ s)`. `MeasureTheory.Measure.map_dirac`: with measurable singletons,
  `map f δ_a = δ_{f a}`. `measurable_of_countable`: every function on a countable type with
  measurable singletons is measurable. `Pi.instMeasurableSingletonClass`: a countable product of
  spaces with measurable singletons has measurable singletons.
- `Fin.prod_univ_castSucc`: `∏_{i : Fin (n + 1)} f i = (∏_{i : Fin n} f i.castSucc) · f (last n)`.
  `Finset.card_powersetCard`: `(s.powersetCard n).card = s.card.choose n`.

### From Tau Ceti

- `TauCeti.Probability.categoricalMeasure` (`TauCeti/Probability/Distributions/Categorical.lean`):
  for `p : StdSimplex ℝ≥0 I` on a finite type, `∑ᵢ pᵢ · δᵢ`; it is a probability measure
  (`isProbabilityMeasure_categoricalMeasure`). `integral_categoricalMeasure`: with measurable
  singletons, `∫ g d(categoricalMeasure p) = ∑ᵢ pᵢ • g i`.

### From TauCetiRoadmap.RatioAndRegressionEstimators

- Definitions `popMean`, `sampleMean` (Conventions) and `ratioEstimator` (3.1), copied verbatim.

## References

- [SH7] Shalabh, *Sampling Theory*, Chapter 7, "Varying Probability Sampling", lecture notes, IIT
  Kanpur,
  https://home.iitk.ac.in/~shalab/sampling/chapter7-sampling-varying-probability-sampling.pdf,
  pp. 6–31.
